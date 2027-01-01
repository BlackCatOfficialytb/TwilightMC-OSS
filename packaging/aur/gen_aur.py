#!/usr/bin/env python3
from __future__ import annotations

import argparse
import hashlib
import os
import time
import json
import re
import sys
from pathlib import Path
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen
from urllib.parse import urlparse

REPO = "BlackCatOfficialytb/TwilightMC-OSS"
# 100 is GitHub's maximum page size. The workflow fetches once per attempt and
# hands the file to this script, so later releases cannot fall off page 1.
API = f"https://api.github.com/repos/{REPO}/releases?per_page=100"
UA = "TwilightMC-AUR-Generator/1.0"
ICON_URL = "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/blob/main/crates/twilight-ui/ui/public/logo.png?raw=true"
PKGBUILD_LICENSE = "('AGPL-3.0-or-later' 'Apache-2.0')"
LOGO_PATH = Path(__file__).resolve().parents[2] / "crates" / "twilight-ui" / "ui" / "public" / "logo.png"

def logo_sha256() -> str:
    """Real SHA-256 of logo.png for the icon source's sha256sums entry."""
    try:
        return hashlib.sha256(LOGO_PATH.read_bytes()).hexdigest()
    except OSError:
        return "SKIP"
LICENSES = ["AGPL-3.0-or-later", "Apache-2.0"]


def aur_quote(value: str) -> str:
    """Single-quote a PKGBUILD value without allowing glob/tilde expansion."""
    return "'" + value.replace("'", "'\\''") + "'"


def unescape_brackets(value: str) -> str:
    """Turn URL-escaped `[~]` artifacts back into literal local filenames.

    Release assets sometimes arrive with backslash-escaped brackets or tildes
    from upstream tooling; makepkg must see the real filename in `source` and
    in `tar -xf`, never a shell glob or tilde expansion.
    """
    for escaped, literal in (("\\~", "~"), ("\\[", "["), ("\\]", "]")):
        value = value.replace(escaped, literal)
    return value


def github_token() -> str:
    """GITHUB_TOKEN / GH_TOKEN for api.github.com (CI provides GITHUB_TOKEN)."""
    return os.environ.get("GITHUB_TOKEN") or os.environ.get("GH_TOKEN") or ""

def is_github_api(url: str) -> bool:
    """Auth only `api.github.com`, NEVER downloads / `objects.githubusercontent.com`."""
    return urlparse(url).hostname == "api.github.com"

def _retry_after(e: HTTPError) -> float:
    for header in ("Retry-After", "X-RateLimit-Reset"):
        raw = e.headers.get(header) if e.headers else None
        if not raw:
            continue
        try:
            val = float(raw)
        except ValueError:
            continue
        if header == "X-RateLimit-Reset":
            return max(0.0, min(60.0, val - time.time()))
        return max(0.0, min(60.0, val))
    return 1.0

def _rate_limit_diag(url: str, e: HTTPError, body: bytes) -> str:
    rem = e.headers.get("X-RateLimit-Remaining") if e.headers else None
    msg = f"HTTP {e.code} while fetching {url}"
    if e.code == 429 or e.code == 403:
        msg += " (rate limit exceeded)"
        if rem is not None:
            msg += f"; X-RateLimit-Remaining={rem}"
        if not github_token() and is_github_api(url):
            msg += "; set GITHUB_TOKEN or GH_TOKEN to raise the api.github.com limit"
        if body:
            snippet = body.decode("utf-8", "replace").strip()[:300]
            if snippet:
                msg += f"; {snippet}"
    return msg

def http_get(url: str, max_retries: int = 3) -> bytes:
    """Fetch `url`. Auth + `X-GitHub-Api-Version` ONLY for api.github.com;
    downloads / `objects.githubusercontent.com` redirects never carry a token.
    Bounded retry/backoff on transient 429/5xx with rate-limit diagnostics."""
    headers = {"User-Agent": UA, "Accept": "application/vnd.github+json"}
    if is_github_api(url):
        headers["X-GitHub-Api-Version"] = "2022-11-28"
        token = github_token()
        if token:
            headers["Authorization"] = f"Bearer {token}"
    attempt = 0
    while True:
        try:
            with urlopen(Request(url, headers=headers), timeout=60) as resp:
                return resp.read()
        except HTTPError as e:
            body = b""
            try:
                body = e.read()
            except Exception:
                body = b""
            transient = e.code == 429 or (500 <= e.code < 600)
            if transient and attempt < max_retries:
                time.sleep(min(8.0, _retry_after(e) * (2 ** attempt)))
                attempt += 1
                continue
            msg = _rate_limit_diag(url, e, body)
            print(msg, file=sys.stderr)
            raise RuntimeError(msg) from e
        except URLError as e:
            if attempt < max_retries:
                time.sleep(min(8.0, 1.0 * (2 ** attempt)))
                attempt += 1
                continue
            msg = f"URL error while fetching {url}: {e}"
            print(msg, file=sys.stderr)
            raise RuntimeError(msg) from e

def sha256_url(url: str) -> str:
    data = http_get(url)
    return hashlib.sha256(data).hexdigest()


def load_releases(releases_json: str | None = None) -> list[dict]:
    """Single fetch per run; `--releases-json <path>` reuses a pre-fetched list
    (e.g. `gh api repos/.../releases?per_page=100`) and avoids extra API calls.

    Accepts either a flat release array or the array-of-pages shape produced by
    `gh api --paginate --slurp`."""
    if releases_json:
        with open(releases_json, encoding="utf-8") as fh:
            data = json.load(fh)
    else:
        data = json.loads(http_get(API).decode("utf-8"))
    if isinstance(data, list) and data and all(isinstance(page, list) for page in data):
        data = [rel for page in data for rel in page]
    return data


def checksums_map(release: dict) -> dict[str, str]:
    for a in release.get("assets", []):
        if a.get("name") == "checksums.sha256":
            url = a.get("browser_download_url")
            if not url:
                continue
            text = http_get(url).decode("utf-8", errors="replace")
            out: dict[str, str] = {}
            for line in text.splitlines():
                line = line.strip()
                if not line:
                    continue
                parts = line.split()
                if len(parts) >= 2:
                    digest = parts[0].lower()
                    name = parts[-1].lstrip("*")
                    if re.fullmatch(r"[0-9a-f]{64}", digest):
                        out[name] = digest
            return out
    return {}


LINUX_ASSET_SUFFIX = "-linux-gcc-x86_64.tar.zst"


def find_linux_asset(release: dict) -> dict | None:
    """Resolve the Linux x86_64 archive by its real asset-name suffix.

    Renamed releases keep the filenames that were uploaded for their legacy
    tag, so matching must never depend on a ``twilight-<tag>`` prefix.
    """
    assets = release.get("assets")
    if not isinstance(assets, list):
        return None
    matches = [
        a
        for a in assets
        if isinstance(a, dict)
        and str(a.get("name") or "").endswith(LINUX_ASSET_SUFFIX)
        and not str(a.get("name") or "").endswith(".sig")
    ]
    if not matches:
        return None
    return matches[0]


STABLE_RE = re.compile(r"^v(\d+)\.(\d+)\.(\d+)$")
STAR_RE = re.compile(r"^v(\d+)\.(\d+)\.(\d+)b(\d+)(?:\.(\d+))?$")
# Feature-frozen Star pre-releases (VERSION.md §2): `vX.Y.ZpreN[.P]`, ranked
# above every beta of the same milestone (`0.8.0~b7.2 < 0.8.0~pre1 < 0.8.0`).
PRE_RE = re.compile(r"^v(\d+)\.(\d+)\.(\d+)pre(\d+)(?:\.(\d+))?$")
# Star release candidates: `vX.Y.ZrcN[.P]`, ranked above pre-releases and
# below Stable (`0.8.0~pre1 < 0.8.0~rc1 < 0.8.0`).
RC_RE = re.compile(r"^v(\d+)\.(\d+)\.(\d+)rc(\d+)(?:\.(\d+))?$")
STAR_LEGACY_RE = re.compile(r"^beta-v(\d+)\.(\d+)\.(\d+)-b(\d+)$")
BOLIDE_RE = re.compile(r"^v(\d+)\.(\d+)\.(\d+)a(\d+)$")
BOLIDE_LEGACY_RE = re.compile(r"^alpha-v(\d+)\.(\d+)\.(\d+)(?:-a(\d+))?$")
# Stockfish-style snapshot tags: `snapshot-YYYYMMDD-<sha>`.
SNAPSHOT_TAG_RE = re.compile(r"^snapshot-(\d{8})-([0-9a-f]+)$")


def release_rank(channel: str, tag: str) -> tuple[int, ...]:
    """Semver-like ordering key within one channel; larger is newer.

    The Releases API returns creation order, which is not version order (a
    re-run or backport can be created later than a newer patch). Sorting the
    candidates keeps "latest" honest, including `b7.2` vs `b7`."""
    if channel == "stable":
        m = STABLE_RE.match(tag)
        return tuple(int(x) for x in m.groups()) if m else ()
    if channel == "star":
        # Stage rank inside the tuple: beta (1) < pre (2) < rc (3), so RC
        # outranks every pre-release/beta of a milestone, and both sit below
        # Stable. Patched forms sort by their trailing hotfix number.
        m = RC_RE.match(tag)
        if m:
            major, minor, patch, rc, hotfix = m.groups()
            return (int(major), int(minor), int(patch), 3, int(rc), int(hotfix or 0))
        m = PRE_RE.match(tag)
        if m:
            major, minor, patch, pre, hotfix = m.groups()
            return (int(major), int(minor), int(patch), 2, int(pre), int(hotfix or 0))
        m = STAR_RE.match(tag)
        if m:
            major, minor, patch, beta, hotfix = m.groups()
            return (int(major), int(minor), int(patch), 1, int(beta), int(hotfix or 0))
        m = STAR_LEGACY_RE.match(tag)
        if m:
            major, minor, patch, beta = m.groups()
            return (int(major), int(minor), int(patch), 1, int(beta), 0)
        return ()
    if channel == "snapshot":
        m = SNAPSHOT_TAG_RE.match(tag)
        if m:
            return (int(m.group(1)), int(m.group(2), 16))
        return ()
    if channel == "bolide":
        m = BOLIDE_RE.match(tag)
        if m:
            major, minor, patch, alpha = m.groups()
            return (int(major), int(minor), int(patch), int(alpha))
        m = BOLIDE_LEGACY_RE.match(tag)
        if m:
            major, minor, patch, alpha = m.groups()
            return (int(major), int(minor), int(patch), int(alpha or 0))
        return ()
    return ()


def matches_channel(channel: str, release: dict) -> bool:
    tag = release.get("tag_name", "")
    if channel == "stable":
        # Stable must be a published, non-prerelease vX.Y.Z.
        return not release.get("prerelease") and bool(STABLE_RE.match(tag))
    if channel == "star":
        return bool(
            RC_RE.match(tag)
            or PRE_RE.match(tag)
            or STAR_RE.match(tag)
            or STAR_LEGACY_RE.match(tag)
        )
    if channel == "bolide":
        legacy_backport = tag.startswith("alpha-v0.0.")
        return bool(BOLIDE_RE.match(tag) or BOLIDE_LEGACY_RE.match(tag)) and not legacy_backport
    if channel == "snapshot":
        # Stockfish-style timestamped tags, plus the legacy rolling `snapshot`.
        return tag == "snapshot" or bool(SNAPSHOT_TAG_RE.match(tag))
    return False


def pick_release(releases: list[dict], channel: str) -> dict | None:
    candidates = [rel for rel in releases if matches_channel(channel, rel)]
    if not candidates:
        return None
    return max(candidates, key=lambda rel: release_rank(channel, rel.get("tag_name", "")))


def pkgver_for(channel: str, tag: str, asset_name: str) -> str:
    if channel == "stable":
        m = re.match(r"^v(\d+\.\d+\.\d+)$", tag)
        return m.group(1) if m else tag.lstrip("v")
    if channel == "star":
        m = re.match(r"^v(\d+\.\d+\.\d+)rc(\d+(?:\.\d+)?)$", tag)
        if m:
            return f"{m.group(1)}~rc{m.group(2)}"
        m = re.match(r"^v(\d+\.\d+\.\d+)pre(\d+(?:\.\d+)?)$", tag)
        if m:
            return f"{m.group(1)}~pre{m.group(2)}"
        m = re.match(r"^v(\d+\.\d+\.\d+)b(\d+(?:\.\d+)?)$", tag)
        if m:
            return f"{m.group(1)}~b{m.group(2)}"
        m = re.match(r"^beta-v(\d+\.\d+\.\d+)-b(\d+)$", tag)
        if m:
            return f"{m.group(1)}~b{m.group(2)}"
        return tag.lstrip("v").replace("-", "~")
    if channel == "bolide":
        m = re.match(r"^v(\d+\.\d+\.\d+)a(\d+)$", tag)
        if m:
            return f"{m.group(1)}~a{m.group(2)}"
        m = re.match(r"^alpha-v(\d+\.\d+\.\d+)(?:-a(\d+))?$", tag)
        if m:
            suffix = f"a{m.group(2)}" if m.group(2) else "alpha"
            return f"{m.group(1)}~{suffix}"
        return tag.lstrip("v").replace("-", "~")
    if channel == "snapshot":
        m = SNAPSHOT_TAG_RE.match(tag)
        if m:
            yyyymmdd, commit = m.group(1), m.group(2)
            mv = re.search(r"-v(\d+\.\d+\.\d+)-", asset_name)
            ver = mv.group(1) if mv else "0.0.0"
            return f"{ver}~snapshot.{yyyymmdd}.{commit}"
        m = re.search(r"-v(\d+\.\d+\.\d+)-(\d{8})-([0-9a-f]+)-linux-gcc-x86_64\.tar\.zst$", asset_name)
        if m:
            ver, ddmmyyyy, commit = m.group(1), m.group(2), m.group(3)
            yyyymmdd = ddmmyyyy[4:8] + ddmmyyyy[2:4] + ddmmyyyy[0:2]
            return f"{ver}~snapshot.{yyyymmdd}.{commit}"
        return tag.lstrip("v")
    return tag.lstrip("v")


def write(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8", newline="\n")


def srcinfo(pkgname: str, pkgdesc: str, pkgver: str, depends: list[str], makedepends: list[str], provides: list[str], conflicts: list[str], source: list[str], sha256sums: list[str], options: list[str] | None = None) -> str:
    lines = [
        f"pkgbase = {pkgname}",
        f"\tpkgdesc = {pkgdesc}",
        f"\tpkgver = {pkgver}",
        "\tpkgrel = 1",
        "\tepoch = 1",
        f"\turl = https://github.com/{REPO}",
        "\tarch = x86_64",
    ]
    lines += [f"\tlicense = {license}" for license in LICENSES]
    for opt in options or []:
        lines.append(f"\toptions = {opt}")
    lines += [f"\tdepends = {d}" for d in depends]
    lines += [f"\tmakedepends = {d}" for d in makedepends]
    lines += [f"\tprovides = {p}" for p in provides]
    lines += [f"\tconflicts = {c}" for c in conflicts]
    lines += [f"\tsource = {s}" for s in source]
    lines += [f"\tsha256sums = {h}" for h in sha256sums]
    lines += ["", f"pkgname = {pkgname}", ""]
    return "\n".join(lines)


def bin_pkgbuild(pkgname: str, pkgdesc: str, pkgver: str, asset_name: str, download_url: str, sha: str) -> str:
    provides_conflicts = "('twilightmc')"
    if pkgname != "twilightmc-bin":
        provides_conflicts = "('twilightmc' 'twilightmc-bin')"
    asset = unescape_brackets(asset_name)
    asset_q = aur_quote(asset)
    source_q = aur_quote(f"{asset}::{download_url}")
    icon_q = aur_quote(f"logo.png::{ICON_URL}")
    icon_sha = logo_sha256()
    # NOTE: inside this Python f-string, `${{...}}` renders a literal `${...}`
    # for bash. `$srcdir`/`$pkgdir`/`${srcdir}`/`${pkgdir}` are NEVER expanded
    # at generation time; makepkg expands them at build time. The icon source
    # `logo.png` installs from `${srcdir}/logo.png`, never `/logo.png`.
    return f"""# Maintainer: TwilightMC OSS <https://github.com/{REPO}>
pkgname={pkgname}
pkgver={pkgver}
pkgrel=1
epoch=1
pkgdesc="{pkgdesc}"
arch=('x86_64')
url="https://github.com/{REPO}"
license={PKGBUILD_LICENSE}
depends=('glibc' 'libgcc' 'webkit2gtk-4.1' 'gtk3' 'openssl' 'alsa-lib' 'dbus')
provides={provides_conflicts}
conflicts={provides_conflicts}
options=('!strip' '!debug')
source=({source_q}
        {icon_q})
sha256sums=('{sha}'
            '{icon_sha}')

package() {{
  cd "${{srcdir}}" || return 1
  tar -xf {asset_q}
  local bin
  bin="$(find "${{srcdir}}" -maxdepth 4 -type f -name 'twilight' -perm -u+x -print -quit)"
  if [ -z "$bin" ]; then
    bin="$(find "${{srcdir}}" -maxdepth 4 -type f -name 'twilight' -print -quit)"
  fi
  [ -n "$bin" ] || {{ echo "twilight binary not found" >&2; return 1; }}
  install -Dm755 "$bin" "${{pkgdir}}/usr/bin/twilight"
  local ui
  ui="$(find "${{srcdir}}" -maxdepth 4 -type f -name 'twilight-ui' -perm -u+x -print -quit)"
  if [ -n "$ui" ]; then install -Dm755 "$ui" "${{pkgdir}}/usr/bin/twilight-ui"; fi

  # application icon from the bundled logo (real source path, into pkgdir)
  install -Dm644 "${{srcdir}}/logo.png" "${{pkgdir}}/usr/share/icons/hicolor/512x512/apps/twilightmc.png"
  install -Dm644 "${{srcdir}}/logo.png" "${{pkgdir}}/usr/share/pixmaps/twilightmc.png"

  install -dm755 "${{pkgdir}}/usr/share/applications"
  cat > "${{pkgdir}}/usr/share/applications/twilightmc.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=TwilightMC
GenericName=Minecraft Launcher
Comment=TwilightMC launcher
Exec=twilight-ui
TryExec=twilight-ui
Icon=twilightmc
Categories=Game;PackageManager;
Terminal=false
StartupNotify=true
StartupWMClass=twilight-ui
Keywords=Minecraft;Launcher;Mods;
DESKTOP
  chmod 644 "${{pkgdir}}/usr/share/applications/twilightmc.desktop"

  local readme lic
  readme="$(find "${{srcdir}}" -maxdepth 4 -type f -name 'README.md' -print -quit)"
  lic="$(find "${{srcdir}}" -maxdepth 4 -type f -name 'LICENSE.md' -print -quit)"
  if [ -n "$readme" ]; then install -Dm644 "$readme" "${{pkgdir}}/usr/share/doc/${{pkgname}}/README.md"; fi
  if [ -n "$lic" ]; then install -Dm644 "$lic" "${{pkgdir}}/usr/share/licenses/${{pkgname}}/LICENSE.md"; fi
}}
"""

def git_pkgbuild() -> str:
    source_gh = aur_quote(f"twilightmc::git+https://github.com/{REPO}.git#branch=main")
    return f"""# Maintainer: TwilightMC OSS <https://github.com/{REPO}>
pkgname=twilightmc-git
pkgver=r0.0.0
pkgrel=1
epoch=1
pkgdesc="TwilightMC launcher (git)"
arch=('x86_64')
url="https://github.com/{REPO}"
license={PKGBUILD_LICENSE}
depends=('glibc' 'libgcc' 'webkit2gtk-4.1' 'gtk3' 'openssl' 'alsa-lib' 'dbus')
makedepends=('cargo' 'rust' 'npm' 'git')
provides=('twilightmc')
conflicts=('twilightmc' 'twilightmc-bin')
options=('!strip' '!debug')
# Official mirrors if GitHub is unavailable:
#   Named:     https://tangled.org/quanvm0501.tngl.sh/TwilightMC-OSS
#   Permalink: https://tangled.org/did:plc:umos2sv23c6dhocw5kp7em6x  (no .git suffix)
source=({source_gh})
sha256sums=('SKIP')

pkgver() {{
  cd "$srcdir/twilightmc" || return 1
  printf "r%s.%s" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"
}}

prepare() {{
  cd "$srcdir/twilightmc"
}}

build() {{
  cd "$srcdir/twilightmc"
  npm --prefix crates/twilight-ui/ui ci --ignore-scripts
  npm --prefix crates/twilight-ui/ui rebuild esbuild || true
  npm --prefix crates/twilight-ui/ui run build
  cargo build --release -p twilight-cli -p twilight-ui
}}

package() {{
  cd "$srcdir/twilightmc"
  local bin
  bin="$(find "$srcdir" -maxdepth 5 -type f -path '*/target/release/twilight' -perm -u+x -print -quit)"
  [ -n "$bin" ] || {{ echo "twilight binary not found" >&2; return 1; }}
  install -Dm755 "$bin" "$pkgdir/usr/bin/twilight"
  local ui
  ui="$(find "$srcdir" -maxdepth 5 -type f -path '*/target/release/twilight-ui' -perm -u+x -print -quit)"
  if [ -n "$ui" ]; then install -Dm755 "$ui" "$pkgdir/usr/bin/twilight-ui"; fi
  install -Dm644 "$srcdir/twilightmc/crates/twilight-ui/ui/public/logo.png" "$pkgdir/usr/share/pixmaps/twilightmc.png" || true
  if [ -f README.md ]; then install -Dm644 README.md "$pkgdir/usr/share/doc/$pkgname/README.md"; fi
  if [ -f LICENSE.md ]; then install -Dm644 LICENSE.md "$pkgdir/usr/share/licenses/$pkgname/LICENSE.md"; fi
}}
"""


def build_packages(releases: list[dict], args: argparse.Namespace, out: Path) -> dict[str, dict]:
    """Generate every resolvable channel and a `resolved.json` manifest.

    A manifest entry is one of:
      resolved    package generated, PKGBUILD is on disk
      no-release  no release matched the channel (or the explicit tag was absent)
      no-asset    release exists but has no linux-gcc asset
      no-url      asset exists but has no browser_download_url

    The workflow uses this manifest to retry API propagation and to fail loudly
    for the channel that triggered the sync instead of silently skipping it."""
    channels = [
        ("stable", "twilightmc-bin", "TwilightMC launcher (stable)", args.stable_tag),
        ("star", "twilightmc-star-bin", "TwilightMC launcher (Star beta)", args.beta_tag),
        ("bolide", "twilightmc-bolide-bin", "TwilightMC launcher (Bolide alpha)", args.alpha_tag),
        ("snapshot", "twilightmc-snapshot-bin", "TwilightMC launcher (snapshot)", args.snapshot_tag),
    ]
    depends = ["glibc", "libgcc", "webkit2gtk-4.1", "gtk3", "openssl", "alsa-lib", "dbus"]
    options = ["!strip", "!debug"]
    manifest: dict[str, dict] = {}

    for channel, pkgname, desc, explicit_tag in channels:
        entry: dict[str, str] = {"channel": channel, "pkg": pkgname, "status": "no-release", "tag": explicit_tag or ""}
        if explicit_tag:
            # A caller-named tag is authoritative. Never fall back to an older
            # release while the just-uploaded tag propagates: that would push a
            # stale package and hide the missing asset.
            rel = next((r for r in releases if r.get("tag_name") == explicit_tag), None)
        else:
            rel = pick_release(releases, channel)
        if rel is None:
            print(f"warning: no release found for {channel}; skipping {pkgname}", file=sys.stderr)
            manifest[channel] = entry
            continue
        tag = rel.get("tag_name", explicit_tag)
        entry["tag"] = tag

        asset = find_linux_asset(rel)
        asset_name = str(asset.get("name") or "") if asset is not None else ""
        if asset is None or not asset_name:
            entry["status"] = "no-asset"
            print(f"warning: no linux-gcc-x86_64.tar.zst asset for {pkgname} in {tag}; skipping", file=sys.stderr)
            manifest[channel] = entry
            continue

        download_url = str(asset.get("browser_download_url") or "").strip()
        if not download_url:
            entry["status"] = "no-url"
            print(f"warning: missing browser_download_url for {asset_name} in {tag}; skipping {pkgname}", file=sys.stderr)
            manifest[channel] = entry
            continue

        checksums = checksums_map(rel)
        sha = checksums.get(asset_name)
        if not sha:
            print(f"info: checksums.sha256 missing entry for {asset_name}; downloading asset", file=sys.stderr)
            sha = sha256_url(download_url)

        pkgver = pkgver_for(channel, tag, asset_name)
        provides = ["twilightmc"] if pkgname == "twilightmc-bin" else ["twilightmc", "twilightmc-bin"]
        conflicts = provides
        write(out / pkgname / "PKGBUILD", bin_pkgbuild(pkgname, desc, pkgver, asset_name, download_url, sha))
        source = [f"{unescape_brackets(asset_name)}::{download_url}", f"logo.png::{ICON_URL}"]
        write(out / pkgname / ".SRCINFO", srcinfo(pkgname, desc, pkgver, depends, [], provides, conflicts, source, [sha, "SKIP"], options=options))
        entry.update(status="resolved", asset=asset_name, pkgver=pkgver, url=download_url, sha256=sha)
        manifest[channel] = entry
        print(f"generated {pkgname} from {tag} -> {asset_name} ({pkgver})", file=sys.stderr)

    git_desc = "TwilightMC launcher (git)"
    write(out / "twilightmc-git" / "PKGBUILD", git_pkgbuild())
    write(out / "twilightmc-git" / ".SRCINFO", srcinfo(
        "twilightmc-git", git_desc, "r0.0.0", depends, ["cargo", "rust", "npm", "git"],
        ["twilightmc"], ["twilightmc", "twilightmc-bin"],
        [f"twilightmc::git+https://github.com/{REPO}.git#branch=main"],
        ["SKIP"], options=options,
    ))
    print("generated twilightmc-git", file=sys.stderr)

    write(out / "resolved.json", json.dumps(manifest, indent=2, sort_keys=True) + "\n")
    return manifest


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="packaging/aur")
    ap.add_argument("--stable-tag", default="")
    ap.add_argument("--beta-tag", default="")
    ap.add_argument("--alpha-tag", default="")
    ap.add_argument("--snapshot-tag", default="")
    ap.add_argument("--version", default="")
    ap.add_argument("--date", default="")
    ap.add_argument("--commit", default="")
    ap.add_argument("--releases-json", default="")
    args = ap.parse_args()

    releases = load_releases(args.releases_json or None)
    build_packages(releases, args, Path(args.out))


if __name__ == "__main__":
    main()
