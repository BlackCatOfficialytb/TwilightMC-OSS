#!/usr/bin/env python3
"""Synchronize Scoop bucket manifests for TwilightMC releases via GitHub REST API."""

from __future__ import annotations

import argparse
import base64
import copy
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
DEFAULT_TARGET_REPO = "BlackCatOfficialytb/scoop-twilightmc"
DEFAULT_API_BASE = "https://api.github.com"
USER_AGENT = "TwilightMC-Scoop-Sync/1.0"

STAR_TAG_RE = re.compile(
    r"^v([0-9]+\.[0-9]+\.[0-9]+(?:b[0-9]+(?:\.[0-9]+)?|pre[0-9]+(?:\.[0-9]+)?|rc[0-9]+(?:\.[0-9]+)?))$"
)
STABLE_TAG_RE = re.compile(r"^v([0-9]+\.[0-9]+\.[0-9]+)$")
LEGACY_STAR_CHECKVER_REGEX = r"releases/tag/v([\d.]+b\d+)"
PREVIOUS_STAR_CHECKVER_REGEX = (
    r"releases/tag/v([0-9]+\.[0-9]+\.[0-9]+"
    r"(?:b[0-9]+(?:\.[0-9]+)?|pre[0-9]+(?:\.[0-9]+)?))"
)
STAR_CHECKVER_REGEX = (
    r"releases/tag/v([0-9]+\.[0-9]+\.[0-9]+"
    r"(?:b[0-9]+(?:\.[0-9]+)?|pre[0-9]+(?:\.[0-9]+)?|rc[0-9]+(?:\.[0-9]+)?))"
)
CHECKSUM_LINE_RE = re.compile(r"^([0-9a-fA-F]{64})\s+\*?(?:\./)?(.+?)\s*$")


class _StripAuthRedirectHandler(HTTPRedirectHandler):
    """Strip Authorization when GitHub API redirects to external asset CDNs."""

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


def classify_tag(tag: str) -> tuple[str, str, str] | None:
    """Return ``(package, version, manifest_path)`` or ``None`` if unsupported."""
    cleaned = tag.strip()
    if m := STAR_TAG_RE.match(cleaned):
        return ("twilightmc-star", m.group(1), "bucket/twilightmc-star.json")
    if m := STABLE_TAG_RE.match(cleaned):
        return ("twilightmc", m.group(1), "bucket/twilightmc.json")
    return None


def resolve_token(cli_token: str | None = None) -> str:
    """Resolve GitHub token from CLI flag or supported environment variables."""
    if cli_token and cli_token.strip():
        return cli_token.strip()
    for key in ("SCOOP_BUCKET_PAT", "DIST_SYNC_TOKEN", "GITHUB_TOKEN", "GH_TOKEN"):
        val = os.environ.get(key, "").strip()
        if val:
            return val
    return ""


def parse_retry_after(header_value: str | None, *, default: float = 1.0) -> float:
    """Parse HTTP Retry-After header (seconds or HTTP-date), bounded to [0, 60]s."""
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
    """Perform an HTTP request with token isolation and 429/503 Retry-After retries."""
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
    """Load release metadata from pre-fetched JSON or GitHub Releases API."""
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


CHECKSUMS_ASSET = "checksums.sha256"
WINDOWS_ZIP_SUFFIX = "-windows-msvc-x86_64.zip"


def _select_asset(
    assets: list[dict[str, Any]],
    *,
    suffix: str,
    tag: str,
    required_description: str,
) -> dict[str, Any]:
    """Pick the asset whose real name ends with ``suffix``.

    Renamed releases keep the asset filenames uploaded for the old tag, so the
    filename prefix must never be derived from the release tag.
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
            f"Release '{tag}' does not contain {required_description} "
            f"(suffix '{suffix}'). Available assets: {available}"
        )
    if len(matches) > 1:
        exact_name = f"twilight-{tag}{suffix}"
        for asset in matches:
            if asset.get("name") == exact_name:
                return asset
        names = ", ".join(sorted(str(asset.get("name") or "") for asset in matches))
        raise RuntimeError(
            f"Release '{tag}' contains multiple assets for suffix '{suffix}': {names}"
        )
    return matches[0]


def find_release_assets(
    release: dict[str, Any], tag: str
) -> tuple[dict[str, Any], dict[str, Any]]:
    """Locate the Windows MSVC zip and checksums.sha256 by real asset name."""
    assets = release.get("assets")
    if not isinstance(assets, list):
        raise RuntimeError(f"Release '{tag}' has no assets list.")

    zip_asset = _select_asset(
        assets,
        suffix=WINDOWS_ZIP_SUFFIX,
        tag=tag,
        required_description="a Windows MSVC zip asset",
    )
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
    return zip_asset, checksum_matches[0]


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
    asset_name = str(asset.get("name") or "").strip()
    if asset_name and tag:
        return f"https://github.com/{source_repo}/releases/download/{tag}/{asset_name}"
    return ""


def parse_checksum(checksums_text: str, asset_name: str) -> str:
    """Extract the 64-char lowercase SHA-256 hex digest for ``asset_name``."""
    for line in checksums_text.splitlines():
        stripped = line.strip()
        if not stripped:
            continue
        match = CHECKSUM_LINE_RE.match(stripped)
        if match and match.group(2) == asset_name:
            return match.group(1).lower()
    raise ValueError(
        f"Checksum entry for '{asset_name}' not found in checksums.sha256."
    )


def fetch_checksum(
    checksum_asset: dict[str, Any],
    *,
    asset_name: str,
    token: str = "",
    api_base: str = DEFAULT_API_BASE,
    sleep_fn: Callable[[float], None] = time.sleep,
) -> str:
    """Download ``checksums.sha256`` and parse the digest for ``asset_name``."""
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
    return parse_checksum(raw.decode("utf-8"), asset_name)


def fetch_remote_manifest(
    target_repo: str,
    manifest_path: str,
    *,
    token: str = "",
    api_base: str = DEFAULT_API_BASE,
    sleep_fn: Callable[[float], None] = time.sleep,
) -> tuple[dict[str, Any], str, str]:
    """Read an existing Scoop manifest and its blob SHA via GitHub Contents API.

    A 404 means the manifest does not exist yet; return empty state so the
    caller can create it with a PUT that omits ``sha``.
    """
    url = f"{api_base.rstrip('/')}/repos/{target_repo}/contents/{manifest_path.lstrip('/')}"
    try:
        raw = http_request(url, token=token, api_base=api_base, sleep_fn=sleep_fn)
    except HttpRequestError as err:
        if err.status == 404:
            return {}, "", ""
        raise
    payload = json.loads(raw.decode("utf-8"))
    if not isinstance(payload, dict):
        raise RuntimeError(f"Unexpected Contents API response for {manifest_path}.")

    sha = str(payload.get("sha") or "").strip()
    encoded = str(payload.get("content") or "")
    if not sha or not encoded:
        raise RuntimeError(
            f"Missing 'sha' or 'content' in Contents API response for {manifest_path}."
        )
    text = base64.b64decode(encoded).decode("utf-8")
    manifest = json.loads(text)
    if not isinstance(manifest, dict):
        raise RuntimeError(f"Manifest {manifest_path} is not a JSON object.")
    return manifest, text, sha


def update_manifest(
    manifest: dict[str, Any],
    *,
    tag: str = "",
    version: str,
    sha256: str,
    asset_name: str,
    download_url: str,
    source_repo: str = SOURCE_REPO,
) -> dict[str, Any]:
    """Return an updated copy of ``manifest`` preserving all non-release metadata."""
    updated = copy.deepcopy(manifest)
    updated["version"] = version

    arch = updated.setdefault("architecture", {})
    if not isinstance(arch, dict):
        raise RuntimeError("Manifest field 'architecture' must be a JSON object.")
    bit64 = arch.setdefault("64bit", {})
    if not isinstance(bit64, dict):
        raise RuntimeError("Manifest field 'architecture.64bit' must be a JSON object.")

    resolved_name = asset_name.strip()
    if not resolved_name:
        raise RuntimeError("Release asset name is required to update the Scoop manifest.")
    resolved_url = download_url.strip()
    if not resolved_url:
        resolved_url = (
            f"https://github.com/{source_repo}/releases/download/{tag}/{resolved_name}"
        )
    bit64["url"] = resolved_url
    bit64["hash"] = sha256.lower()

    # The bucket's original checkver regex only matched beta tags (`bN`) and
    # the previous update only added pre-releases (`preN`), so both miss
    # Release Candidates (`v0.1.0rc1`). Upgrade those known patterns in place;
    # leave any custom checkver untouched.
    checkver = updated.get("checkver")
    if (
        isinstance(checkver, dict)
        and checkver.get("regex")
        in (LEGACY_STAR_CHECKVER_REGEX, PREVIOUS_STAR_CHECKVER_REGEX)
    ):
        checkver["regex"] = STAR_CHECKVER_REGEX
    return updated


def commit_remote_manifest(
    target_repo: str,
    manifest_path: str,
    *,
    package: str,
    version: str,
    rendered_json: str,
    file_sha: str,
    token: str,
    api_base: str = DEFAULT_API_BASE,
    sleep_fn: Callable[[float], None] = time.sleep,
) -> bytes:
    """Commit updated manifest JSON back to the Scoop bucket repository."""
    if not token:
        raise RuntimeError(
            "A GitHub token (--repo-token, SCOOP_BUCKET_PAT, DIST_SYNC_TOKEN, or GITHUB_TOKEN) "
            "with contents:write access to the target Scoop bucket is required."
        )
    url = f"{api_base.rstrip('/')}/repos/{target_repo}/contents/{manifest_path.lstrip('/')}"
    body: dict[str, Any] = {
        "message": f"chore(release): bump {package} to {version}",
        "content": base64.b64encode(rendered_json.encode("utf-8")).decode("ascii"),
    }
    # The Contents API rejects a PUT with an empty ``sha``; omitting the field
    # is what creates a brand-new file.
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
        description="Update TwilightMC Scoop manifests via the GitHub REST API."
    )
    parser.add_argument("--tag", required=True, help="Release tag (e.g. v0.8.0b5 or v1.0.0)")
    parser.add_argument(
        "--repo-token",
        default="",
        help=(
            "GitHub token/PAT for the Scoop bucket (defaults to SCOOP_BUCKET_PAT / "
            "DIST_SYNC_TOKEN / GITHUB_TOKEN / GH_TOKEN)"
        ),
    )
    parser.add_argument(
        "--target-repo",
        default=DEFAULT_TARGET_REPO,
        help=f"Target Scoop bucket repo (default: {DEFAULT_TARGET_REPO})",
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
        "--manifest-json",
        type=Path,
        default=None,
        help="Optional local Scoop manifest JSON file (for offline/dry-run validation)",
    )
    parser.add_argument(
        "--api-base",
        default=os.environ.get("GITHUB_API_URL", DEFAULT_API_BASE),
        help=f"GitHub REST API base URL (default: {DEFAULT_API_BASE})",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Print the updated manifest JSON without pushing to the target repository",
    )
    return parser.parse_args(argv)


def run(args: argparse.Namespace) -> int:
    classified = classify_tag(args.tag)
    if classified is None:
        print(
            f"Skipping tag '{args.tag}': only Star pre/beta/RC tags "
            "(vX.Y.ZpreN / vX.Y.ZrcN / vX.Y.ZbN) and Stable tags (vX.Y.Z) map to Scoop manifests."
        )
        return 0

    package, version, manifest_path = classified
    token = resolve_token(args.repo_token)

    release = load_release(
        args.tag,
        source_repo=args.source_repo,
        token=token,
        api_base=args.api_base,
        releases_json=args.releases_json,
    )
    zip_asset, checksum_asset = find_release_assets(release, args.tag)
    zip_name = str(zip_asset.get("name") or "")
    download_url = asset_download_url(
        zip_asset,
        source_repo=args.source_repo,
        tag=args.tag,
    )
    if not download_url:
        raise RuntimeError(
            f"Release '{args.tag}' asset '{zip_name}' has no browser_download_url."
        )
    sha256 = fetch_checksum(
        checksum_asset,
        asset_name=zip_name,
        token=token,
        api_base=args.api_base,
    )

    if args.manifest_json is not None:
        existing_raw = args.manifest_json.read_text(encoding="utf-8")
        manifest = json.loads(existing_raw)
        file_sha = ""
    else:
        manifest, existing_raw, file_sha = fetch_remote_manifest(
            args.target_repo,
            manifest_path,
            token=token,
            api_base=args.api_base,
        )

    updated = update_manifest(
        manifest,
        tag=args.tag,
        version=version,
        sha256=sha256,
        asset_name=zip_name,
        download_url=download_url,
        source_repo=args.source_repo,
    )
    rendered = json.dumps(updated, indent=4, ensure_ascii=False) + "\n"

    if args.dry_run:
        print(rendered, end="")
        return 0

    if rendered == existing_raw:
        print(f"{manifest_path} in {args.target_repo} is already at {version}.")
        return 0

    commit_remote_manifest(
        args.target_repo,
        manifest_path,
        package=package,
        version=version,
        rendered_json=rendered,
        file_sha=file_sha,
        token=token,
        api_base=args.api_base,
    )
    print(f"Updated {manifest_path} in {args.target_repo} to {version} ({sha256}).")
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
