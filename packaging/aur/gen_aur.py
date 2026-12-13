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
TANGLED = "https://tangled.org/BlackCatOfficialytb/TwilightMC-OSS"
API = f"https://api.github.com/repos/{REPO}/releases?per_page=30"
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
    (e.g. `gh api repos/.../releases?per_page=30`) and avoids extra API calls."""
    if releases_json:
        with open(releases_json, encoding="utf-8") as fh:
            return json.load(fh)
    return json.loads(http_get(API).decode("utf-8"))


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


def expected_asset_name(channel: str, tag: str, args: argparse.Namespace) -> str:
    if channel == "stable":
        return f"twilight-{tag}-linux-gcc-x86_64.tar.zst"
    if channel == "star":
        return f"twilight-{tag}-linux-gcc-x86_64.tar.zst"
    if channel == "bolide":
        return f"twilight-{tag}-linux-gcc-x86_64.tar.zst"
    if channel == "snapshot":
        date = args.date or ""
        commit = args.commit or ""
        version = args.version or ""
        if date and commit and version:
            return f"twilight-snapshot-v{version}-{date}-{commit}-linux-gcc-x86_64.tar.zst"
    return ""


def pick_release(releases: list[dict], channel: str) -> dict | None:
    stable_re = re.compile(r"^v\d+\.\d+\.\d+$")
    star_re = re.compile(r"^(v\d+\.\d+\.\d+b\d+|beta-)")
    bolide_re = re.compile(r"^(v\d+\.\d+\.\d+a\d+|alpha-)")
    for rel in releases:
        tag = rel.get("tag_name", "")
        if channel == "stable":
            if not rel.get("prerelease") and stable_re.match(tag):
                return rel
        elif channel == "star":
            if star_re.match(tag):
                return rel
        elif channel == "bolide":
            if bolide_re.match(tag) and not re.match(r"^alpha-v0\.0\.", tag):
                return rel
        elif channel == "snapshot":
            if tag == "snapshot":
                return rel
    return None


def asset_for(release: dict, name: str) -> dict | None:
    for a in release.get("assets", []):
        if a.get("name") == name:
            return a
    return None


def pkgver_for(channel: str, tag: str, asset_name: str) -> str:
    if channel == "stable":
        m = re.match(r"^v(\d+\.\d+\.\d+)$", tag)
        return m.group(1) if m else tag.lstrip("v")
    if channel == "star":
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
pkgdesc="{pkgdesc}"
arch=('x86_64')
url="https://github.com/{REPO}"
license={PKGBUILD_LICENSE}
depends=('webkit2gtk-4.1' 'gtk3' 'openssl' 'alsa-lib' 'dbus')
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
    source_gh = aur_quote(f"twilightmc::git+https://github.com/{REPO}.git")
    source_tangled = aur_quote(f"twilightmc-tangled::git+{TANGLED}.git")
    return f"""# Maintainer: TwilightMC OSS <https://github.com/{REPO}>
pkgname=twilightmc-git
pkgver=r0.0.0
pkgrel=1
pkgdesc="TwilightMC launcher (git)"
arch=('x86_64')
url="https://github.com/{REPO}"
license={PKGBUILD_LICENSE}
depends=('webkit2gtk-4.1' 'gtk3' 'openssl' 'alsa-lib' 'dbus')
makedepends=('cargo' 'rust' 'npm' 'git')
provides=('twilightmc')
conflicts=('twilightmc' 'twilightmc-bin')
options=('!strip' '!debug')
source=({source_gh}
        {source_tangled})
sha256sums=('SKIP' 'SKIP')

pkgver() {{
  cd "$srcdir/twilightmc" || return 1
  printf "r%s.%s" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"
}}

prepare() {{
  cd "$srcdir/twilightmc" || cd "$srcdir/twilightmc-tangled" || return 1
  git remote set-url origin https://github.com/{REPO}.git || true
  git remote add tangled {TANGLED}.git 2>/dev/null || git remote set-url tangled {TANGLED}.git || true
}}

build() {{
  cd "$srcdir/twilightmc" || cd "$srcdir/twilightmc-tangled" || return 1
  npm --prefix crates/twilight-ui/ui ci --ignore-scripts
  npm --prefix crates/twilight-ui/ui rebuild esbuild || true
  npm --prefix crates/twilight-ui/ui run build
  cargo build --release -p twilight-cli -p twilight-ui
}}

package() {{
  cd "$srcdir/twilightmc" || cd "$srcdir/twilightmc-tangled" || return 1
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


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="packaging/aur")
    ap.add_argument("--stable-tag", default="")
    ap.add_argument("--beta-tag", default="")
    ap.add_argument("--alpha-tag", default="")
    ap.add_argument("--snapshot-tag", default="snapshot")
    ap.add_argument("--version", default="")
    ap.add_argument("--date", default="")
    ap.add_argument("--commit", default="")
    ap.add_argument("--releases-json", default="")
    args = ap.parse_args()

    out = Path(args.out)
    releases = load_releases(args.releases_json or None)

    channels = [
        ("stable", "twilightmc-bin", "TwilightMC launcher (stable)", args.stable_tag),
        ("star", "twilightmc-star-bin", "TwilightMC launcher (Star beta)", args.beta_tag),
        ("bolide", "twilightmc-bolide-bin", "TwilightMC launcher (Bolide alpha)", args.alpha_tag),
        ("snapshot", "twilightmc-snapshot-bin", "TwilightMC launcher (snapshot)", args.snapshot_tag),
    ]
    depends = ["webkit2gtk-4.1", "gtk3", "openssl", "alsa-lib", "dbus"]
    options = ["!strip", "!debug"]

    for channel, pkgname, desc, explicit_tag in channels:
        rel = None
        if explicit_tag:
            rel = next((r for r in releases if r.get("tag_name") == explicit_tag), None)
        if rel is None:
            rel = pick_release(releases, channel)
        if rel is None:
            print(f"warning: no release found for {channel}; skipping {pkgname}", file=sys.stderr)
            continue
        tag = rel.get("tag_name", explicit_tag)

        asset_name = expected_asset_name(channel, tag, args)
        asset = asset_for(rel, asset_name) if asset_name else None
        if asset is None:
            for a in rel.get("assets", []):
                n = a.get("name", "")
                if n.endswith("linux-gcc-x86_64.tar.zst") and not n.endswith(".sig"):
                    asset = a
                    asset_name = n
                    break
        if asset is None or not asset_name:
            print(f"warning: no linux-gcc-x86_64.tar.zst asset for {pkgname} in {tag}; skipping", file=sys.stderr)
            continue

        download_url = asset.get("browser_download_url")
        if not download_url:
            print(f"warning: missing browser_download_url for {asset_name} in {tag}; skipping {pkgname}", file=sys.stderr)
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
        print(f"generated {pkgname} from {tag} -> {asset_name}", file=sys.stderr)

    git_desc = "TwilightMC launcher (git)"
    write(out / "twilightmc-git" / "PKGBUILD", git_pkgbuild())
    write(out / "twilightmc-git" / ".SRCINFO", srcinfo(
        "twilightmc-git", git_desc, "r0.0.0", depends, ["cargo", "rust", "npm", "git"],
        ["twilightmc"], ["twilightmc", "twilightmc-bin"],
        [f"twilightmc::git+https://github.com/{REPO}.git", f"twilightmc-tangled::git+{TANGLED}.git"],
        ["SKIP", "SKIP"], options=options,
    ))
    print("generated twilightmc-git", file=sys.stderr)


if __name__ == "__main__":
    main()
