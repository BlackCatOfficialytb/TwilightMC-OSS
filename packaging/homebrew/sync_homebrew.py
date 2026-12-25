#!/usr/bin/env python3
"""Synchronize the TwilightMC Homebrew tap (Cask + Formula) via GitHub REST API."""

from __future__ import annotations

import argparse
import base64
from datetime import datetime, timezone
from email.utils import parsedate_to_datetime
import json
import os
from pathlib import Path
import re
import sys
import time
from typing import Any, Callable
from urllib.error import HTTPError, URLError
from urllib.parse import quote, urlparse
from urllib.request import HTTPRedirectHandler, Request, build_opener

SOURCE_REPO = "BlackCatOfficialytb/TwilightMC-OSS"
DEFAULT_TARGET_REPO = "BlackCatOfficialytb/homebrew-twilightmc"
DEFAULT_API_BASE = "https://api.github.com"
USER_AGENT = "TwilightMC-Homebrew-Sync/1.0"

STAR_TAG_RE = re.compile(
    r"^v([0-9]+\.[0-9]+\.[0-9]+(?:b[0-9]+(?:\.[0-9]+)?|pre[0-9]+(?:\.[0-9]+)?|rc[0-9]+(?:\.[0-9]+)?))$"
)
STABLE_TAG_RE = re.compile(r"^v([0-9]+\.[0-9]+\.[0-9]+)$")
CHECKSUM_LINE_RE = re.compile(r"^([0-9a-fA-F]{64})\s+\*?(?:\./)?(.+?)\s*$")

CHECKSUMS_ASSET = "checksums.sha256"

# Tauri bundle identifier; macOS stores settings/caches under this name.
BUNDLE_ID = "io.github.blackcatofficialytb.twilightmc"
HOMEPAGE = f"https://github.com/{SOURCE_REPO}"
DESCRIPTION = "Clean-room Rust Minecraft launcher and server manager"


class _StripAuthRedirectHandler(HTTPRedirectHandler):
    """Strip API credentials when GitHub redirects to an external asset CDN."""

    def redirect_request(
        self,
        req: Request,
        fp: Any,
        code: int,
        msg: str,
        headers: Any,
        newurl: str,
    ) -> Request | None:
        redirected = super().redirect_request(req, fp, code, msg, headers, newurl)
        if redirected is None:
            return None
        if urlparse(newurl).netloc != urlparse(req.full_url).netloc:
            for hdr in ("Authorization", "X-GitHub-Api-Version"):
                redirected.remove_header(hdr)
        return redirected


_OPENER = build_opener(_StripAuthRedirectHandler())


class HttpRequestError(RuntimeError):
    """HTTP failure carrying the status code so callers can handle 404s."""

    def __init__(self, message: str, *, status: int | None = None):
        super().__init__(message)
        self.status = status


def classify_tag(tag: str) -> tuple[str, str, str, str] | None:
    """Return ``(package, version, cask_path, formula_path)`` or ``None``."""
    cleaned = tag.strip()
    if m := STAR_TAG_RE.match(cleaned):
        return (
            "twilightmc-star",
            m.group(1),
            "Casks/twilightmc-star.rb",
            "Formula/twilightmc-star.rb",
        )
    if m := STABLE_TAG_RE.match(cleaned):
        return (
            "twilightmc",
            m.group(1),
            "Casks/twilightmc.rb",
            "Formula/twilightmc.rb",
        )
    return None


def resolve_token(cli_token: str | None = None) -> str:
    """Resolve the tap token from CLI flag or supported environment variables."""
    if cli_token and cli_token.strip():
        return cli_token.strip()
    for key in ("HOMEBREW_TAP_PAT", "DIST_SYNC_TOKEN", "GITHUB_TOKEN", "GH_TOKEN"):
        val = os.environ.get(key, "").strip()
        if val:
            return val
    return ""


def parse_retry_after(header_value: str | None, *, default: float = 1.0) -> float:
    """Parse HTTP Retry-After (seconds or HTTP-date), bounded to [0, 60]s."""
    if not header_value:
        return default
    raw = header_value.strip()
    if not raw:
        return default
    try:
        return max(0.0, min(60.0, float(raw)))
    except ValueError:
        pass
    try:
        dt = parsedate_to_datetime(raw)
        if dt.tzinfo is None:
            dt = dt.replace(tzinfo=timezone.utc)
        delta = (dt - datetime.now(timezone.utc)).total_seconds()
        return max(0.0, min(60.0, delta))
    except (TypeError, ValueError):
        return default


def http_request(
    url: str,
    *,
    method: str = "GET",
    token: str = "",
    api_base: str = DEFAULT_API_BASE,
    json_body: dict[str, Any] | None = None,
    accept: str = "application/vnd.github+json",
    max_retries: int = 3,
    sleep_fn: Callable[[float], None] = time.sleep,
) -> bytes:
    """Perform an HTTP request with token isolation and 429/503 retries."""
    target_netloc = urlparse(url).netloc
    api_netloc = urlparse(api_base).netloc
    is_api_call = bool(api_netloc) and target_netloc == api_netloc

    data: bytes | None = None
    headers = {"User-Agent": USER_AGENT, "Accept": accept}
    if is_api_call:
        headers["X-GitHub-Api-Version"] = "2022-11-28"
        if token:
            headers["Authorization"] = f"Bearer {token}"
    if json_body is not None:
        data = json.dumps(json_body).encode("utf-8")
        headers["Content-Type"] = "application/json"

    attempt = 0
    while True:
        req = Request(url, data=data, headers=headers, method=method)
        try:
            with _OPENER.open(req, timeout=60) as resp:
                return resp.read()
        except HTTPError as err:
            body = b""
            retry_header = err.headers.get("Retry-After") if err.headers else None
            code = err.code
            try:
                body = err.read()
            except OSError:
                pass
            finally:
                err.close()
            transient = code in (429, 503) or (500 <= code < 600)
            if transient and attempt < max_retries:
                delay = parse_retry_after(
                    retry_header,
                    default=min(8.0, float(2**attempt)),
                )
                sleep_fn(delay)
                attempt += 1
                continue
            detail = body.decode("utf-8", "replace").strip()[:300]
            raise HttpRequestError(
                f"GitHub API {method} {url} failed with HTTP {code}"
                + (f": {detail}" if detail else ""),
                status=code,
            ) from err
        except URLError as err:
            if attempt < max_retries:
                sleep_fn(min(8.0, float(2**attempt)))
                attempt += 1
                continue
            raise RuntimeError(f"HTTP {method} {url} failed: {err.reason}") from err


def load_release(
    tag: str,
    *,
    source_repo: str = SOURCE_REPO,
    token: str = "",
    api_base: str = DEFAULT_API_BASE,
    releases_json: Path | None = None,
    sleep_fn: Callable[[float], None] = time.sleep,
) -> dict[str, Any]:
    """Load release metadata from pre-fetched JSON or the GitHub Releases API."""
    if releases_json is not None:
        payload = json.loads(releases_json.read_text(encoding="utf-8"))
        if isinstance(payload, dict):
            rel_tag = str(payload.get("tag_name") or "").strip()
            if rel_tag and rel_tag != tag:
                raise RuntimeError(
                    f"Releases JSON contains tag '{rel_tag}', expected '{tag}'."
                )
            return payload
        if isinstance(payload, list):
            for entry in payload:
                if isinstance(entry, dict) and entry.get("tag_name") == tag:
                    return entry
            raise RuntimeError(f"Tag '{tag}' not found in {releases_json}.")
        raise RuntimeError(f"Unsupported releases JSON format in {releases_json}.")

    url = f"{api_base.rstrip('/')}/repos/{source_repo}/releases/tags/{quote(tag, safe='')}"
    raw = http_request(url, token=token, api_base=api_base, sleep_fn=sleep_fn)
    release = json.loads(raw.decode("utf-8"))
    if not isinstance(release, dict):
        raise RuntimeError(f"Unexpected release API payload for tag '{tag}'.")
    return release


ASSET_SUFFIXES = {
    "macos_dmg": "-macos-aarch64.dmg",
    "macos_zip": "-macos-aarch64.zip",
    "linux_x86_64": "-linux-gcc-x86_64.tar.zst",
    "linux_aarch64": "-linux-aarch64.tar.zst",
}


def _select_asset(
    assets: list[dict[str, Any]],
    *,
    suffix: str,
    tag: str,
    role: str,
) -> dict[str, Any]:
    """Pick the asset whose real name ends with ``suffix``.

    Renamed releases keep the filenames they were uploaded with, so asset names
    must be discovered from the release payload rather than rebuilt from tag.
    """
    matches = [
        asset
        for asset in assets
        if isinstance(asset, dict)
        and str(asset.get("name") or "").endswith(suffix)
    ]
    if not matches:
        available = ", ".join(
            sorted(
                str(asset.get("name") or "")
                for asset in assets
                if isinstance(asset, dict) and asset.get("name")
            )
        ) or "(none)"
        raise RuntimeError(
            f"Release '{tag}' is missing required asset for {role} "
            f"(suffix '{suffix}'). Available assets: {available}"
        )
    if len(matches) > 1:
        exact_name = f"twilight-{tag}{suffix}"
        for asset in matches:
            if asset.get("name") == exact_name:
                return asset
        names = ", ".join(sorted(str(asset.get("name") or "") for asset in matches))
        raise RuntimeError(
            f"Release '{tag}' contains multiple assets for {role} "
            f"(suffix '{suffix}'): {names}"
        )
    return matches[0]


def find_release_assets(release: dict[str, Any], tag: str) -> dict[str, dict[str, Any]]:
    """Resolve required Cask/Formula assets by real filename suffix."""
    assets = release.get("assets")
    if not isinstance(assets, list):
        raise RuntimeError(f"Release '{tag}' has no assets list.")

    selected = {
        role: _select_asset(assets, suffix=suffix, tag=tag, role=role)
        for role, suffix in ASSET_SUFFIXES.items()
    }
    checksum_matches = [
        asset
        for asset in assets
        if isinstance(asset, dict) and asset.get("name") == CHECKSUMS_ASSET
    ]
    if not checksum_matches:
        raise RuntimeError(
            f"Release '{tag}' is missing required '{CHECKSUMS_ASSET}' asset."
        )
    if len(checksum_matches) > 1:
        raise RuntimeError(
            f"Release '{tag}' contains duplicate '{CHECKSUMS_ASSET}' assets."
        )
    selected["checksums"] = checksum_matches[0]
    return selected


def asset_download_url(
    asset: dict[str, Any],
    *,
    source_repo: str = SOURCE_REPO,
    tag: str = "",
) -> str:
    """Return the asset's real download URL without guessing its filename."""
    download_url = str(asset.get("browser_download_url") or "").strip()
    if download_url:
        return download_url
    name = str(asset.get("name") or "").strip()
    if name and tag:
        return asset_url(source_repo, tag, name)
    return ""


def parse_checksums(checksums_text: str) -> dict[str, str]:
    """Parse ``sha256sum`` output into ``{filename: lowercase digest}``."""
    parsed: dict[str, str] = {}
    for line in checksums_text.splitlines():
        stripped = line.strip()
        if not stripped:
            continue
        match = CHECKSUM_LINE_RE.match(stripped)
        if match:
            parsed[match.group(2)] = match.group(1).lower()
    return parsed


def parse_checksum(checksums_text: str, asset_name: str) -> str:
    """Extract the 64-char lowercase SHA-256 hex digest for ``asset_name``."""
    try:
        return parse_checksums(checksums_text)[asset_name]
    except KeyError as err:
        raise ValueError(
            f"Checksum entry for '{asset_name}' not found in checksums.sha256."
        ) from err


def fetch_checksums(
    checksum_asset: dict[str, Any],
    *,
    token: str = "",
    api_base: str = DEFAULT_API_BASE,
    sleep_fn: Callable[[float], None] = time.sleep,
) -> dict[str, str]:
    """Download ``checksums.sha256`` without forwarding API auth to a CDN."""
    download_url = str(
        checksum_asset.get("browser_download_url") or checksum_asset.get("url") or ""
    ).strip()
    if not download_url:
        raise RuntimeError("checksums.sha256 asset has no download URL.")
    raw = http_request(
        download_url,
        token=token,
        api_base=api_base,
        accept="application/octet-stream",
        sleep_fn=sleep_fn,
    )
    return parse_checksums(raw.decode("utf-8"))


def checksum_for(checksums: dict[str, str], asset_name: str) -> str:
    try:
        return checksums[asset_name]
    except KeyError as err:
        raise ValueError(
            f"Checksum entry for '{asset_name}' not found in checksums.sha256."
        ) from err


def asset_url(source_repo: str, tag: str, asset_name: str) -> str:
    return f"https://github.com/{source_repo}/releases/download/{tag}/{asset_name}"


def render_cask(
    *,
    package: str,
    version: str,
    tag: str,
    sha256: str,
    dmg_name: str,
    dmg_url: str | None = None,
    source_repo: str = SOURCE_REPO,
) -> str:
    """Render a Homebrew Cask for the macOS DMG."""
    display = "TwilightMC Star" if package.endswith("-star") else "TwilightMC"
    url = dmg_url or asset_url(source_repo, tag, dmg_name)
    return f'''cask "{package}" do
  version "{version}"
  sha256 "{sha256}"

  url "{url}",
      verified: "github.com/{source_repo}/"
  name "{display}"
  desc "{DESCRIPTION}"
  homepage "{HOMEPAGE}"
  license "AGPL-3.0-or-later"

  app "TwilightMC.app"
  binary "#{{appdir}}/TwilightMC.app/Contents/MacOS/twilight-ui", target: "twilightmc"

  caveats <<~EOS
    TwilightMC is unsigned and not notarized. If macOS refuses to open it,
    clear the quarantine flag once:
      xattr -cr /Applications/TwilightMC.app
    This build targets Apple Silicon (arm64) only.
  EOS

  zap trash: [
    "~/Library/Application Support/{BUNDLE_ID}",
    "~/Library/Caches/{BUNDLE_ID}",
    "~/Library/Preferences/{BUNDLE_ID}.plist",
    "~/Library/Saved Application State/{BUNDLE_ID}.savedState",
    "~/Library/WebKit/{BUNDLE_ID}",
  ]
end
'''


def render_formula(
    *,
    package: str,
    version: str,
    tag: str,
    macos_sha256: str,
    linux_x86_64_sha256: str,
    linux_aarch64_sha256: str,
    macos_zip: str,
    linux_x86_64_archive: str,
    linux_aarch64_archive: str,
    macos_url: str | None = None,
    linux_x86_64_url: str | None = None,
    linux_aarch64_url: str | None = None,
    source_repo: str = SOURCE_REPO,
) -> str:
    """Render a Homebrew Formula installing the CLI and GUI on macOS/Linux."""
    class_name = "".join(part.capitalize() for part in package.split("-"))
    display = "TwilightMC Star" if package.endswith("-star") else "TwilightMC"
    macos_url = macos_url or asset_url(source_repo, tag, macos_zip)
    linux_x86_64_url = linux_x86_64_url or asset_url(
        source_repo, tag, linux_x86_64_archive
    )
    linux_aarch64_url = linux_aarch64_url or asset_url(
        source_repo, tag, linux_aarch64_archive
    )
    return f'''class {class_name} < Formula
  desc "{DESCRIPTION}"
  homepage "{HOMEPAGE}"
  version "{version}"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "{macos_url}"
      sha256 "{macos_sha256}"
    end
  end

  on_linux do
    on_intel do
      url "{linux_x86_64_url}"
      sha256 "{linux_x86_64_sha256}"
    end
    on_arm do
      url "{linux_aarch64_url}"
      sha256 "{linux_aarch64_sha256}"
    end
  end

  def install
    bin.install Dir["*/twilight"].first
    bin.install Dir["*/twilight-ui"].first
  end

  test do
    system "#{{bin}}/twilight", "--help"
  end
end
'''


def fetch_remote_file(
    target_repo: str,
    path: str,
    *,
    token: str = "",
    api_base: str = DEFAULT_API_BASE,
    sleep_fn: Callable[[float], None] = time.sleep,
) -> tuple[str, str]:
    """Read an existing tap file and its blob SHA via the Contents API.

    A 404 means the file does not exist yet; return empty state so the caller
    can create it with a PUT that omits ``sha``.
    """
    url = f"{api_base.rstrip('/')}/repos/{target_repo}/contents/{path.lstrip('/')}"
    try:
        raw = http_request(url, token=token, api_base=api_base, sleep_fn=sleep_fn)
    except HttpRequestError as err:
        if err.status == 404:
            return "", ""
        raise
    payload = json.loads(raw.decode("utf-8"))
    if not isinstance(payload, dict):
        raise RuntimeError(f"Unexpected Contents API response for {path}.")

    sha = str(payload.get("sha") or "").strip()
    encoded = str(payload.get("content") or "")
    if not sha or not encoded:
        raise RuntimeError(
            f"Missing 'sha' or 'content' in Contents API response for {path}."
        )
    return base64.b64decode(encoded).decode("utf-8"), sha


def commit_remote_file(
    target_repo: str,
    path: str,
    *,
    package: str,
    version: str,
    rendered: str,
    file_sha: str,
    token: str,
    api_base: str = DEFAULT_API_BASE,
    sleep_fn: Callable[[float], None] = time.sleep,
) -> bytes:
    """Commit a Cask/Formula back to the Homebrew tap repository."""
    if not token:
        raise RuntimeError(
            "A GitHub token (--repo-token, HOMEBREW_TAP_PAT, DIST_SYNC_TOKEN, "
            "GITHUB_TOKEN, or GH_TOKEN) with contents:write access to the target "
            "Homebrew tap is required."
        )
    url = f"{api_base.rstrip('/')}/repos/{target_repo}/contents/{path.lstrip('/')}"
    body: dict[str, Any] = {
        "message": f"chore(release): bump {package} to {version}",
        "content": base64.b64encode(rendered.encode("utf-8")).decode("ascii"),
    }
    # The Contents API rejects a PUT with an empty ``sha``; omitting the field
    # is what creates a brand-new Cask/Formula file.
    if file_sha:
        body["sha"] = file_sha
    return http_request(
        url,
        method="PUT",
        token=token,
        api_base=api_base,
        json_body=body,
        sleep_fn=sleep_fn,
    )


def parse_args(argv: list[str] | None = None) -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Update the TwilightMC Homebrew tap via the GitHub REST API."
    )
    parser.add_argument("--tag", required=True, help="Release tag (e.g. v0.8.0b5 or v1.0.0)")
    parser.add_argument(
        "--repo-token",
        default="",
        help=(
            "GitHub token/PAT for the Homebrew tap (defaults to HOMEBREW_TAP_PAT / "
            "DIST_SYNC_TOKEN / GITHUB_TOKEN / GH_TOKEN)"
        ),
    )
    parser.add_argument(
        "--target-repo",
        default=DEFAULT_TARGET_REPO,
        help=f"Target Homebrew tap repo (default: {DEFAULT_TARGET_REPO})",
    )
    parser.add_argument(
        "--source-repo",
        default=SOURCE_REPO,
        help=f"Source TwilightMC repo (default: {SOURCE_REPO})",
    )
    parser.add_argument(
        "--releases-json",
        type=Path,
        default=None,
        help="Optional pre-fetched GitHub release JSON file",
    )
    parser.add_argument(
        "--api-base",
        default=os.environ.get("GITHUB_API_URL", DEFAULT_API_BASE),
        help=f"GitHub REST API base URL (default: {DEFAULT_API_BASE})",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Print the rendered Cask/Formula without pushing to the tap repository",
    )
    return parser.parse_args(argv)


def run(args: argparse.Namespace) -> int:
    classified = classify_tag(args.tag)
    if classified is None:
        print(
            f"Skipping tag '{args.tag}': only Star pre/beta/RC tags "
            "(vX.Y.ZpreN / vX.Y.ZrcN / vX.Y.ZbN) and Stable tags (vX.Y.Z) map to Homebrew files."
        )
        return 0

    package, version, cask_path, formula_path = classified
    token = resolve_token(args.repo_token)

    release = load_release(
        args.tag,
        source_repo=args.source_repo,
        token=token,
        api_base=args.api_base,
        releases_json=args.releases_json,
    )
    assets = find_release_assets(release, args.tag)
    checksums = fetch_checksums(
        assets["checksums"],
        token=token,
        api_base=args.api_base,
    )

    macos_dmg = str(assets["macos_dmg"]["name"])
    macos_zip = str(assets["macos_zip"]["name"])
    linux_x86_64 = str(assets["linux_x86_64"]["name"])
    linux_aarch64 = str(assets["linux_aarch64"]["name"])

    urls = {
        role: asset_download_url(assets[role], source_repo=args.source_repo, tag=args.tag)
        for role in ASSET_SUFFIXES
    }
    missing_urls = [role for role, url in urls.items() if not url]
    if missing_urls:
        raise RuntimeError(
            f"Release '{args.tag}' assets missing download URLs: "
            + ", ".join(missing_urls)
        )

    cask = render_cask(
        package=package,
        version=version,
        tag=args.tag,
        sha256=checksum_for(checksums, macos_dmg),
        dmg_name=macos_dmg,
        dmg_url=urls["macos_dmg"],
        source_repo=args.source_repo,
    )
    formula = render_formula(
        package=package,
        version=version,
        tag=args.tag,
        macos_sha256=checksum_for(checksums, macos_zip),
        linux_x86_64_sha256=checksum_for(checksums, linux_x86_64),
        linux_aarch64_sha256=checksum_for(checksums, linux_aarch64),
        macos_zip=macos_zip,
        linux_x86_64_archive=linux_x86_64,
        linux_aarch64_archive=linux_aarch64,
        macos_url=urls["macos_zip"],
        linux_x86_64_url=urls["linux_x86_64"],
        linux_aarch64_url=urls["linux_aarch64"],
        source_repo=args.source_repo,
    )

    if args.dry_run:
        print(f"===== {cask_path} =====")
        print(cask, end="")
        print(f"===== {formula_path} =====")
        print(formula, end="")
        return 0

    for path, rendered in ((cask_path, cask), (formula_path, formula)):
        existing, file_sha = fetch_remote_file(
            args.target_repo,
            path,
            token=token,
            api_base=args.api_base,
        )
        if existing == rendered:
            print(f"{path} in {args.target_repo} is already at {version}.")
            continue
        commit_remote_file(
            args.target_repo,
            path,
            package=package,
            version=version,
            rendered=rendered,
            file_sha=file_sha,
            token=token,
            api_base=args.api_base,
        )
        action = "Created" if not file_sha else "Updated"
        print(f"{action} {path} in {args.target_repo} for {version}.")
    return 0


def main(argv: list[str] | None = None) -> int:
    args = parse_args(argv)
    try:
        return run(args)
    except Exception as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
