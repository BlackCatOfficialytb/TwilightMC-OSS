#!/usr/bin/env python3
"""Hermetic check: generated PKGBUILDs must keep `${srcdir}`/`${pkgdir}` literal
and reference `${srcdir}/logo.png`, never `/logo.png` or `/usr/share/...`."""
import subprocess
import sys
import tempfile
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gen_aur  # noqa: E402


def render_bin() -> str:
    return gen_aur.bin_pkgbuild(
        "twilightmc-snapshot-bin", "snap", "0.8.0",
        "twilight-snapshot.tar.zst", "https://example.invalid/t.tar.zst", "0" * 64,
    )


def main() -> int:
    pkg = render_bin()
    errors = []
    # literal ${srcdir}/logo.png source
    if "${srcdir}/logo.png" not in pkg:
        errors.append("missing literal ${srcdir}/logo.png")
    # never a bare /logo.png (quoted or not)
    for bad in ('"/logo.png"', "'/logo.png'", " /logo.png", "\t/logo.png"):
        if bad in pkg:
            errors.append(f"forbidden {bad!r}")
    if 'install -Dm644 "/logo.png"' in pkg or "install -Dm644 '/logo.png'" in pkg:
        errors.append("install from /logo.png")
    # `$srcdir`/`${srcdir}` and `$pkgdir`/`${pkgdir}` not expanded at generation time
    if "${srcdir}" not in pkg:
        errors.append("${srcdir} missing")
    if "${pkgdir}" not in pkg:
        errors.append("${pkgdir} missing")
    if "{srcdir}" in pkg.replace("${srcdir}", ""):
        errors.append("{srcdir} would be expanded")
    if "{pkgdir}" in pkg.replace("${pkgdir}", ""):
        errors.append("{pkgdir} would be expanded")
    # icon installed into pkgdir, not system root
    if '"${pkgdir}/usr/share/icons/hicolor/512x512/apps/twilightmc.png"' not in pkg:
        errors.append("icon not installed into ${pkgdir}/usr/share/icons/...")
    if '"${pkgdir}/usr/share/pixmaps/twilightmc.png"' not in pkg:
        errors.append("pixmap not installed into ${pkgdir}/usr/share/pixmaps")
    if 'install -dm755 "/usr/share/applications"' in pkg or '"/usr/share/applications' in pkg and "${pkgdir}/usr/share/applications" not in pkg:
        errors.append("applications dir not under ${pkgdir}")
    # real sha256 of logo.png used (not SKIP for the icon)
    if f"'{gen_aur.logo_sha256()}'" not in pkg:
        errors.append("icon sha256 not emitted")

    # bash syntax check if bash is available
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as td:
        p = Path(td) / "PKGBUILD"
        with p.open("w", encoding="utf-8", newline="\n") as fh:
            fh.write(pkg)
        try:
            r = subprocess.run(["bash", "-n", "PKGBUILD"], cwd=td, capture_output=True, text=True, timeout=30)
            if r.returncode != 0:
                errors.append(f"bash -n failed: {r.stderr}")
        except FileNotFoundError:
            pass  # no bash on this host

    if errors:
        for e in errors:
            print("FAIL", e, file=sys.stderr)
        return 1
    print("PKGBUILD checks OK; no '/logo.png'; literal ${srcdir}/logo.png; ${pkgdir} intact; icon sha256 emitted")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
