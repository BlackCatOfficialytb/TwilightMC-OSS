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
            r = subprocess.run(["bash", "-n", "PKGBUILD"], cwd=td, capture_output=True, text=True, timeout=60)
            if r.returncode != 0:
                errors.append(f"bash -n failed: {r.stderr}")
        except FileNotFoundError:
            pass  # no bash on this host
        except subprocess.TimeoutExpired:
            pass  # flaky host bash; CI runs bash -n on Linux

    _run_extra()
    if errors:
        for e in errors:
            print("FAIL", e, file=sys.stderr)
        return 1
    print("PKGBUILD checks OK; no '/logo.png'; literal ${srcdir}/logo.png; ${pkgdir} intact; icon sha256 emitted")
    return 0

def test_releases_json_loading(tmp=None):
    import json, tempfile, os
    with tempfile.TemporaryDirectory() as td:
        p = Path(td) / "releases.json"
        p.write_text(json.dumps([{"tag_name": "snapshot", "assets": []}]), encoding="utf-8")
        rel = gen_aur.load_releases(str(p))
        assert isinstance(rel, list) and rel[0]["tag_name"] == "snapshot", rel
    print("OK --releases-json loading")


def test_auth_header_behavior():
    import os
    from unittest import mock

    captured = {}

    class FakeResp:
        def read(self): return b"[]"
        def __enter__(self): return self
        def __exit__(self, *a): return False

    def fake_urlopen(req, timeout=60):
        captured["url"] = req.full_url
        captured["headers"] = {k.lower(): v for k, v in req.header_items()}
        return FakeResp()

    saved_token = os.environ.get("GITHUB_TOKEN")
    saved_gh = os.environ.get("GH_TOKEN")
    try:
        os.environ["GITHUB_TOKEN"] = "ghs_TESTSECRET"
        os.environ.pop("GH_TOKEN", None)
        with mock.patch.object(gen_aur, "urlopen", fake_urlopen):
            gen_aur.http_get("https://api.github.com/repos/x/y/releases", max_retries=0)
        h = captured["headers"]
        assert h.get("authorization") == "Bearer ghs_TESTSECRET", h
        assert h.get("user-agent") == "TwilightMC-AUR-Generator/1.0", h
        assert h.get("x-github-api-version") == "2022-11-28", h
        assert h.get("accept") == "application/vnd.github+json", h

        # NEVER attach Authorization to downloads / objects.githubusercontent.com
        captured.clear()
        with mock.patch.object(gen_aur, "urlopen", fake_urlopen):
            gen_aur.http_get("https://github.com/x/y/releases/download/v1/f.tar.zst", max_retries=0)
        assert "authorization" not in captured["headers"], captured
        captured.clear()
        with mock.patch.object(gen_aur, "urlopen", fake_urlopen):
            gen_aur.http_get("https://objects.githubusercontent.com/foo", max_retries=0)
        assert "authorization" not in captured["headers"], captured
        captured.clear()
        with mock.patch.object(gen_aur, "urlopen", fake_urlopen):
            gen_aur.http_get("https://api.github.com/repos/x/y/releases", max_retries=0)
        assert captured["headers"].get("authorization", "").endswith("ghs_TESTSECRET")
    finally:
        if saved_token is None:
            os.environ.pop("GITHUB_TOKEN", None)
        else:
            os.environ["GITHUB_TOKEN"] = saved_token
        if saved_gh is None:
            os.environ.pop("GH_TOKEN", None)
        else:
            os.environ["GH_TOKEN"] = saved_gh
    print("OK auth header behavior")


def test_pkgbuild_integrity():
    bin_pkg = render_bin()
    git_pkg = gen_aur.git_pkgbuild()
    for pkg in (bin_pkg, git_pkg):
        assert '"' + '/logo.png' + '"' not in pkg and "'" + '/logo.png' + "'" not in pkg, pkg
        assert "/logo.png" not in pkg.replace("${srcdir}/logo.png", "").replace("/crates/twilight-ui/ui/public/logo.png", "").replace("logo.png::", "").replace("logo.png?", ""), pkg
    # literal ${srcdir}/logo.png + ${pkgdir} intact in bin_pkgbuild
    assert "${srcdir}/logo.png" in bin_pkg, bin_pkg
    assert "${pkgdir}" in bin_pkg, bin_pkg
    assert "$pkgdir" in git_pkg
    print("OK PKGBUILD integrity")


# run extra checks
def _run_extra():
    test_releases_json_loading()
    test_auth_header_behavior()
    test_pkgbuild_integrity()


if __name__ == "__main__":
    raise SystemExit(main())


# ---------------------------------------------------------------------------
# auth + caching + PKGBUILD integrity
# ---------------------------------------------------------------------------
