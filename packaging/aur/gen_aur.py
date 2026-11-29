#!/usr/bin/env python3
from __future__ import annotations

import argparse
import hashlib
import os
from pathlib import Path
from urllib.request import urlopen

REPO = "BlackCatOfficialytb/TwilightMC-OSS"
TANGLED = "https://tangled.org/BlackCatOfficialytb/TwilightMC-OSS"


def sha256_url(url: str) -> str:
    with urlopen(url) as resp:
        data = resp.read()
    return hashlib.sha256(data).hexdigest()


def write(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8", newline="\n")


def srcinfo(pkgname: str, pkgdesc: str, pkgver: str, depends: list[str], makedepends: list[str], provides: list[str], conflicts: list[str], source: list[str], sha256sums: list[str]) -> str:
    lines = [
        f"pkgbase = {pkgname}",
        f"\tpkgdesc = {pkgdesc}",
        f"\tpkgver = {pkgver}",
        "\tpkgrel = 1",
        f"\turl = https://github.com/{REPO}",
        "\tarch = x86_64",
        "\tlicense = AGPL-3.0-only",
        "\tlicense = Apache-2.0",
    ]
    lines += [f"\tdepends = {d}" for d in depends]
    lines += [f"\tmakedepends = {d}" for d in makedepends]
    lines += [f"\tprovides = {p}" for p in provides]
    lines += [f"\tconflicts = {c}" for c in conflicts]
    lines += [f"\tsource = {s}" for s in source]
    lines += [f"\tsha256sums = {h}" for h in sha256sums]
    lines += ["", f"pkgname = {pkgname}", ""]
    return "\n".join(lines)


def bin_pkgbuild(pkgbase: str, pkgname: str, pkgdesc: str, tag: str, asset: str) -> str:
    url = f"https://github.com/{REPO}/releases/download/{tag}/{asset}"
    sha = sha256_url(url)
    provides_conflicts = "('twilightmc')"
    if pkgname != "twilightmc-bin":
        provides_conflicts = "('twilightmc' 'twilightmc-bin')"
    return f"""# Maintainer: TwilightMC OSS <https://github.com/{REPO}>
pkgname={pkgname}
pkgver={tag.lstrip('v')}
pkgrel=1
pkgdesc="{pkgdesc}"
arch=('x86_64')
url="https://github.com/{REPO}"
license=('AGPL-3.0-only' 'Apache-2.0')
depends=('webkit2gtk-4.1' 'gtk3' 'openssl' 'alsa-lib')
provides={provides_conflicts}
conflicts={provides_conflicts}
options=('!strip')
source=("{pkgname}-{tag}.tar.zst::{url}")
sha256sums=('{sha}')

package() {{
  cd "$srcdir"
  tar -xf "{pkgname}-{tag}.tar.zst"
  install -Dm755 */twilight "$pkgdir/usr/bin/twilight"
  install -Dm755 */twilight-ui "$pkgdir/usr/bin/twilight-ui"
  if [ -f */README.md ]; then install -Dm644 */README.md "$pkgdir/usr/share/doc/{pkgname}/README.md"; fi
  if [ -f */LICENSE.md ]; then install -Dm644 */LICENSE.md "$pkgdir/usr/share/licenses/{pkgname}/LICENSE.md"; fi
}}
"""


def git_pkgbuild() -> str:
    return f"""# Maintainer: TwilightMC OSS <https://github.com/{REPO}>
pkgname=twilightmc-git
pkgver=r0.0.0
pkgrel=1
pkgdesc="TwilightMC launcher (git)"
arch=('x86_64')
url="https://github.com/{REPO}"
license=('AGPL-3.0-only' 'Apache-2.0')
depends=('webkit2gtk-4.1' 'gtk3' 'openssl' 'alsa-lib')
makedepends=('cargo' 'rust' 'npm' 'git')
provides=('twilightmc')
conflicts=('twilightmc' 'twilightmc-bin')
source=("twilightmc::git+https://github.com/{REPO}.git" "twilightmc-tangled::git+{TANGLED}.git")
sha256sums=('SKIP' 'SKIP')

pkgver() {{
  cd "$srcdir/twilightmc"
  printf "r%s.%s" "$(git rev-list --count HEAD)" "$(git rev-parse --short HEAD)"
}}

prepare() {{
  cd "$srcdir/twilightmc" || cd "$srcdir/twilightmc-tangled"
  git remote set-url origin https://github.com/{REPO}.git || true
  git remote add tangled {TANGLED}.git 2>/dev/null || git remote set-url tangled {TANGLED}.git || true
}}

build() {{
  cd "$srcdir/twilightmc" || cd "$srcdir/twilightmc-tangled"
  npm --prefix crates/twilight-ui/ui ci --ignore-scripts
  npm --prefix crates/twilight-ui/ui rebuild esbuild || true
  npm --prefix crates/twilight-ui/ui run build
  cargo build --release -p twilight-cli -p twilight-ui
}}

package() {{
  cd "$srcdir/twilightmc" || cd "$srcdir/twilightmc-tangled"
  install -Dm755 target/release/twilight "$pkgdir/usr/bin/twilight"
  install -Dm755 target/release/twilight-ui "$pkgdir/usr/bin/twilight-ui"
  if [ -f README.md ]; then install -Dm644 README.md "$pkgdir/usr/share/doc/$pkgname/README.md"; fi
  if [ -f LICENSE.md ]; then install -Dm644 LICENSE.md "$pkgdir/usr/share/licenses/$pkgname/LICENSE.md"; fi
}}
"""


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", default="packaging/aur")
    ap.add_argument("--stable-tag", required=True)
    ap.add_argument("--beta-tag", required=True)
    ap.add_argument("--alpha-tag", required=True)
    ap.add_argument("--snapshot-tag", default="snapshot")
    ap.add_argument("--version", required=True)
    ap.add_argument("--date", required=True)
    ap.add_argument("--commit", required=True)
    args = ap.parse_args()
    out = Path(args.out)
    targets = [
        ("twilightmc-bin", "TwilightMC launcher (stable)", args.stable_tag, f"twilight-{args.stable_tag}-linux-gcc-x86_64.tar.zst"),
        ("twilightmc-star-bin", "TwilightMC launcher (Star beta)", args.beta_tag, f"twilight-{args.beta_tag}-linux-gcc-x86_64.tar.zst"),
        ("twilightmc-bolide-bin", "TwilightMC launcher (Bolide alpha)", args.alpha_tag, f"twilight-{args.alpha_tag}-linux-gcc-x86_64.tar.zst"),
        ("twilightmc-snapshot-bin", "TwilightMC launcher (snapshot)", args.snapshot_tag, f"twilight-snapshot-v{args.version}-{args.date}-{args.commit}-linux-gcc-x86_64.tar.zst"),
    ]
    depends = ["webkit2gtk-4.1", "gtk3", "openssl", "alsa-lib"]
    for pkgname, desc, tag, asset in targets:
        url = f"https://github.com/{REPO}/releases/download/{tag}/{asset}"
        write(out / pkgname / "PKGBUILD", bin_pkgbuild(pkgname, pkgname, desc, tag, asset))
        pkgver = tag.lstrip("v")
        provides = ["twilightmc"] if pkgname == "twilightmc-bin" else ["twilightmc", "twilightmc-bin"]
        conflicts = provides
        sha = sha256_url(url)
        write(out / pkgname / ".SRCINFO", srcinfo(pkgname, desc, pkgver, depends, [], provides, conflicts, [f"{pkgname}-{tag}.tar.zst::{url}"], [sha]))
    git_desc = "TwilightMC launcher (git)"
    write(out / "twilightmc-git" / "PKGBUILD", git_pkgbuild())
    write(out / "twilightmc-git" / ".SRCINFO", srcinfo(
        "twilightmc-git", git_desc, "r0.0.0", depends, ["cargo", "rust", "npm", "git"],
        ["twilightmc"], ["twilightmc", "twilightmc-bin"],
        [f"twilightmc::git+https://github.com/{REPO}.git", f"twilightmc-tangled::git+{TANGLED}.git"],
        ["SKIP", "SKIP"],
    ))

if __name__ == "__main__":
    main()
