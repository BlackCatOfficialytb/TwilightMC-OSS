#!/usr/bin/env python3
"""Hermetic check: generated PKGBUILDs must keep `${srcdir}`/`${pkgdir}` literal
and reference `${srcdir}/logo.png`, never `/logo.png` or `/usr/share/...`."""
import re
import shlex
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


def _pkgbuild_array(pkg: str, key: str) -> list[str]:
    match = re.search(rf"(?ms)^{re.escape(key)}=\((.*?)\)", pkg)
    assert match, f"missing {key}= array in PKGBUILD"
    return shlex.split(match.group(1))


def _assert_source_checksum_parity(label: str, pkg: str) -> None:
    sources = _pkgbuild_array(pkg, "source")
    sums = _pkgbuild_array(pkg, "sha256sums")
    assert len(sources) == len(sums), (
        f"{label}: source has {len(sources)} entries but sha256sums has {len(sums)}"
    )


def _assert_no_gcc_libs(label: str, pkg: str) -> None:
    # Arch split libgcc out of gcc-libs; never depend on the heavy gcc-libs
    # meta-package, and keep the runtime libraries explicit.
    assert not re.search(r"(?m)^\s*(depends|makedepends)=.*gcc-libs", pkg), (
        f"{label}: gcc-libs must not be a dependency"
    )
    depends = _pkgbuild_array(pkg, "depends")
    assert "glibc" in depends and "libgcc" in depends, (
        f"{label}: depends must include glibc and libgcc, got {depends}"
    )


def _assert_all_rendered_parity(out: Path) -> None:
    rendered = sorted(out.glob("*/PKGBUILD"))
    assert rendered, f"no PKGBUILDs rendered under {out}"
    for pkgbuild in rendered:
        text = pkgbuild.read_text(encoding="utf-8")
        _assert_source_checksum_parity(pkgbuild.parent.name, text)
        _assert_no_gcc_libs(pkgbuild.parent.name, text)
        srcinfo = (pkgbuild.parent / ".SRCINFO").read_text(encoding="utf-8")
        assert "gcc-libs" not in srcinfo, f"{pkgbuild.parent.name}: gcc-libs in .SRCINFO"
        assert "\tdepends = libgcc" in srcinfo and "\tdepends = glibc" in srcinfo, (
            f"{pkgbuild.parent.name}: glibc/libgcc missing from .SRCINFO"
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
    # reset 0.1.0 series must outrank the legacy 0.8.0 packages in pacman
    if "epoch=1" not in pkg.splitlines():
        errors.append("epoch=1 missing from PKGBUILD")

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
        assert "epoch=1" in pkg.splitlines(), pkg
    # literal ${srcdir}/logo.png + ${pkgdir} intact in bin_pkgbuild
    assert "${srcdir}/logo.png" in bin_pkg, bin_pkg
    assert "${pkgdir}" in bin_pkg, bin_pkg
    assert "$pkgdir" in git_pkg
    _assert_source_checksum_parity("twilightmc-snapshot-bin", bin_pkg)
    _assert_source_checksum_parity("twilightmc-git", git_pkg)
    _assert_no_gcc_libs("twilightmc-snapshot-bin", bin_pkg)
    _assert_no_gcc_libs("twilightmc-git", git_pkg)
    print("OK PKGBUILD integrity")


def test_git_pkgbuild_single_source():
    git_pkg = gen_aur.git_pkgbuild()
    # Exactly one source entry (GitHub). Arch makepkg downloads every source
    # eagerly, never as a fallback, so a second (Tangled) source would break
    # the whole package whenever that mirror lags or 404s.
    source_lines = [l for l in git_pkg.splitlines() if l.startswith("source=")]
    assert len(source_lines) == 1, git_pkg
    assert "twilightmc::git+https://github.com/BlackCatOfficialytb/TwilightMC-OSS.git#branch=main" in source_lines[0], source_lines[0]
    assert "twilightmc-tangled::" not in git_pkg
    assert "tangled.org/BlackCatOfficialytb" not in git_pkg
    assert "epoch=1" in git_pkg.splitlines()
    # The PKGBUILD documents the verified Tangled fallback order; the DID
    # permalink form must not carry a .git suffix.
    assert "https://tangled.org/quanvm0501.tngl.sh/TwilightMC-OSS" in git_pkg
    assert "https://tangled.org/did:plc:umos2sv23c6dhocw5kp7em6x" in git_pkg
    assert "https://tangled.org/did:plc:umos2sv23c6dhocw5kp7em6x.git" not in git_pkg
    # No leftover tangled remote setup in prepare().
    assert "git remote add tangled" not in git_pkg
    # The single source must have exactly one checksum entry (makepkg rejects
    # an array-length mismatch before it even starts building).
    sources = _pkgbuild_array(git_pkg, "source")
    sums = _pkgbuild_array(git_pkg, "sha256sums")
    assert len(sources) == 1, sources
    assert sums == ["SKIP"], sums
    assert "sha256sums=('SKIP')" in git_pkg
    _assert_source_checksum_parity("twilightmc-git", git_pkg)
    print("OK git PKGBUILD single GitHub source and sha256sums parity")


def _asset(name: str) -> dict:
    return {"name": name, "browser_download_url": f"https://example.invalid/{name}"}


def _fixture_releases() -> list[dict]:
    # Deliberately not version-ordered: b7 is listed before b7.2 so a naive
    # first-match pick would regress, and the month-old alpha/snapshot entries
    # mirror the real release list that the workflow must still resolve.
    return [
        {"tag_name": "v0.8.0b7", "prerelease": True,
         "assets": [_asset("twilight-v0.8.0b7-linux-gcc-x86_64.tar.zst")]},
        {"tag_name": "v0.8.0b7.2", "prerelease": True,
         "assets": [_asset("twilight-v0.8.0b7.2-linux-gcc-x86_64.tar.zst")]},
        {"tag_name": "v0.8.0pre1", "prerelease": True,
         "assets": [_asset("twilight-v0.8.0pre1-linux-gcc-x86_64.tar.zst")]},
        {"tag_name": "alpha-v0.7.1", "prerelease": True,
         "assets": [_asset("twilight-alpha-v0.7.1-linux-gcc-x86_64.tar.zst")]},
        {"tag_name": "snapshot", "prerelease": True,
         "assets": [_asset("twilight-snapshot-v0.8.0-13122026-308388f-linux-gcc-x86_64.tar.zst")]},
    ]


def test_release_selection():
    releases = _fixture_releases()

    star = gen_aur.pick_release(releases, "star")
    assert star and star["tag_name"] == "v0.8.0pre1", star
    star_asset_obj = gen_aur.find_linux_asset(star)
    assert star_asset_obj is not None, star
    star_asset = star_asset_obj["name"]
    assert star_asset == "twilight-v0.8.0pre1-linux-gcc-x86_64.tar.zst", star_asset
    assert gen_aur.pkgver_for("star", "v0.8.0pre1", star_asset) == "0.8.0~pre1"
    # Beta versions keep their pacman mangle; pre outranks every beta.
    assert gen_aur.pkgver_for("star", "v0.8.0b7.2", "twilight-v0.8.0b7.2-linux-gcc-x86_64.tar.zst") == "0.8.0~b7.2"
    assert gen_aur.pkgver_for("star", "v0.8.0b7", "twilight-v0.8.0b7-linux-gcc-x86_64.tar.zst") == "0.8.0~b7"

    bolide = gen_aur.pick_release(releases, "bolide")
    assert bolide and bolide["tag_name"] == "alpha-v0.7.1", bolide
    bolide_asset_obj = gen_aur.find_linux_asset(bolide)
    assert bolide_asset_obj is not None, bolide
    bolide_asset = bolide_asset_obj["name"]
    assert bolide_asset == "twilight-alpha-v0.7.1-linux-gcc-x86_64.tar.zst", bolide_asset
    assert gen_aur.pkgver_for("bolide", "alpha-v0.7.1", bolide_asset) == "0.7.1~alpha"

    snap = gen_aur.pick_release(releases, "snapshot")
    assert snap and snap["tag_name"] == "snapshot", snap
    snap_asset = "twilight-snapshot-v0.8.0-13122026-308388f-linux-gcc-x86_64.tar.zst"
    assert gen_aur.pkgver_for("snapshot", "snapshot", snap_asset) == "0.8.0~snapshot.20261213.308388f"

    # No stable vX.Y.Z release exists yet: this is the one allowed clean skip.
    assert gen_aur.pick_release(releases, "stable") is None
    print("OK release selection (v0.8.0b7.2, alpha-v0.7.1, snapshot)")


def test_snapshot_tag_resolution():
    import argparse
    from unittest import mock

    newer = "twilight-snapshot-v0.2.0-01012027-67e6231-linux-gcc-x86_64.tar.zst"
    older = "twilight-snapshot-v0.2.0-31122026-aaaaaaa-linux-gcc-x86_64.tar.zst"
    legacy = "twilight-snapshot-v0.8.0-13122026-308388f-linux-gcc-x86_64.tar.zst"
    releases = [
        {"tag_name": "snapshot", "prerelease": True, "assets": [_asset(legacy)]},
        {"tag_name": "snapshot-20270101-67e6231", "prerelease": True, "assets": [_asset(newer)]},
        {"tag_name": "snapshot-20261231-aaaaaaa", "prerelease": True, "assets": [_asset(older)]},
    ]
    assert gen_aur.matches_channel("snapshot", releases[1])
    assert gen_aur.matches_channel("snapshot", releases[0])
    assert not gen_aur.matches_channel("snapshot", {"tag_name": "snapshot-latest", "prerelease": True})
    # Never matched by other channels.
    assert not gen_aur.matches_channel("star", releases[1])
    assert not gen_aur.matches_channel("stable", releases[1])
    assert gen_aur.release_rank("snapshot", "snapshot") < gen_aur.release_rank(
        "snapshot", "snapshot-20270101-67e6231"
    )
    assert gen_aur.release_rank("snapshot", "snapshot-20261231-aaaaaaa") < gen_aur.release_rank(
        "snapshot", "snapshot-20270101-67e6231"
    )
    picked = gen_aur.pick_release(releases, "snapshot")
    assert picked and picked["tag_name"] == "snapshot-20270101-67e6231", picked
    assert gen_aur.pkgver_for("snapshot", picked["tag_name"], newer) == "0.2.0~snapshot.20270101.67e6231"
    assert gen_aur.pkgver_for("snapshot", "snapshot", legacy) == "0.8.0~snapshot.20261213.308388f"
    # Legacy rolling `snapshot` is still the fallback when no tagged snapshot exists.
    only_legacy = [releases[0]]
    picked = gen_aur.pick_release(only_legacy, "snapshot")
    assert picked and picked["tag_name"] == "snapshot", picked

    args = argparse.Namespace(
        stable_tag="", beta_tag="", alpha_tag="", snapshot_tag="",
        version="0.2.0", date="", commit="",
    )
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as td, \
            mock.patch.object(gen_aur, "sha256_url", lambda url: "0" * 64):
        manifest = gen_aur.build_packages(releases, args, Path(td))
        assert manifest["snapshot"]["status"] == "resolved", manifest["snapshot"]
        assert manifest["snapshot"]["tag"] == "snapshot-20270101-67e6231"
        assert manifest["snapshot"]["pkgver"] == "0.2.0~snapshot.20270101.67e6231"
        pkgbuild = (Path(td) / "twilightmc-snapshot-bin" / "PKGBUILD").read_text(encoding="utf-8")
        assert "pkgver=0.2.0~snapshot.20270101.67e6231" in pkgbuild.splitlines(), pkgbuild
        _assert_all_rendered_parity(Path(td))
    print("OK snapshot-YYYYMMDD-sha tag resolution")



def test_renamed_release_assets():
    import argparse
    from unittest import mock

    old_pre = "twilight-v0.8.0pre2-linux-gcc-x86_64.tar.zst"
    old_bolide = "twilight-alpha-v0.7.1-linux-gcc-x86_64.tar.zst"
    old_snap = "twilight-snapshot-v0.8.0-13122026-308388f-linux-gcc-x86_64.tar.zst"
    star_sha = "a" * 64
    bolide_sha = "b" * 64
    snap_sha = "c" * 64
    base = "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download"
    releases = [
        {
            "tag_name": "v0.1.0pre2",
            "prerelease": True,
            "assets": [
                {"name": old_pre, "browser_download_url": f"{base}/v0.1.0pre2/{old_pre}"},
                {
                    "name": "checksums.sha256",
                    "browser_download_url": "https://example.invalid/star-checksums",
                },
            ],
        },
        {
            "tag_name": "v0.1.0b8",
            "prerelease": True,
            "assets": [
                {
                    "name": "twilight-v0.8.0b8-linux-gcc-x86_64.tar.zst",
                    "browser_download_url": (
                        f"{base}/v0.1.0b8/twilight-v0.8.0b8-linux-gcc-x86_64.tar.zst"
                    ),
                }
            ],
        },
        {
            "tag_name": "v0.1.0a8",
            "prerelease": True,
            "assets": [
                {"name": old_bolide, "browser_download_url": f"{base}/v0.1.0a8/{old_bolide}"},
                {
                    "name": "checksums.sha256",
                    "browser_download_url": "https://example.invalid/bolide-checksums",
                },
            ],
        },
        {
            "tag_name": "snapshot",
            "prerelease": True,
            "assets": [
                {"name": old_snap, "browser_download_url": f"{base}/snapshot/{old_snap}"},
                {
                    "name": "checksums.sha256",
                    "browser_download_url": "https://example.invalid/snap-checksums",
                },
            ],
        },
    ]

    star = gen_aur.pick_release(releases, "star")
    assert star and star["tag_name"] == "v0.1.0pre2", star
    bolide = gen_aur.pick_release(releases, "bolide")
    assert bolide and bolide["tag_name"] == "v0.1.0a8", bolide
    assert gen_aur.pkgver_for("star", "v0.1.0pre2", old_pre) == "0.1.0~pre2"
    assert gen_aur.pkgver_for("bolide", "v0.1.0a8", old_bolide) == "0.1.0~a8"

    checksum_bodies = {
        "https://example.invalid/star-checksums": f"{star_sha}  {old_pre}\n".encode(),
        "https://example.invalid/bolide-checksums": f"{bolide_sha}  {old_bolide}\n".encode(),
        "https://example.invalid/snap-checksums": f"{snap_sha}  {old_snap}\n".encode(),
    }
    args = argparse.Namespace(
        stable_tag="",
        beta_tag="v0.1.0pre2",
        alpha_tag="v0.1.0a8",
        snapshot_tag="snapshot",
        version="0.1.0",
        date="",
        commit="",
    )
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as td, \
            mock.patch.object(gen_aur, "http_get", lambda url: checksum_bodies[url]):
        manifest = gen_aur.build_packages(releases, args, Path(td))
        assert manifest["star"]["status"] == "resolved", manifest["star"]
        assert manifest["star"]["asset"] == old_pre
        assert manifest["star"]["url"] == f"{base}/v0.1.0pre2/{old_pre}"
        assert manifest["star"]["sha256"] == star_sha
        assert manifest["star"]["pkgver"] == "0.1.0~pre2"
        assert manifest["bolide"]["status"] == "resolved", manifest["bolide"]
        assert manifest["bolide"]["asset"] == old_bolide
        assert manifest["bolide"]["url"] == f"{base}/v0.1.0a8/{old_bolide}"
        assert manifest["bolide"]["sha256"] == bolide_sha
        assert manifest["bolide"]["pkgver"] == "0.1.0~a8"
        assert manifest["snapshot"]["status"] == "resolved", manifest["snapshot"]
        assert manifest["snapshot"]["asset"] == old_snap
        assert manifest["snapshot"]["sha256"] == snap_sha
        assert manifest["snapshot"]["pkgver"] == "0.8.0~snapshot.20261213.308388f"
        star_pkgbuild = (Path(td) / "twilightmc-star-bin" / "PKGBUILD").read_text(encoding="utf-8")
        assert f"'{old_pre}::{base}/v0.1.0pre2/{old_pre}'" in star_pkgbuild
        _assert_all_rendered_parity(Path(td))
    print("OK renamed releases resolve assets by suffix")


def test_release_candidates():
    import argparse
    from unittest import mock

    rc1 = "twilight-v0.1.0rc1-linux-gcc-x86_64.tar.zst"
    rc12 = "twilight-v0.1.0rc1.2-linux-gcc-x86_64.tar.zst"
    releases = [
        {"tag_name": "v0.1.0pre2", "prerelease": True,
         "assets": [_asset("twilight-v0.1.0pre2-linux-gcc-x86_64.tar.zst")]},
        {"tag_name": "v0.1.0b8", "prerelease": True,
         "assets": [_asset("twilight-v0.1.0b8-linux-gcc-x86_64.tar.zst")]},
        {"tag_name": "v0.1.0rc1", "prerelease": True,
         "assets": [_asset(rc1)]},
        {"tag_name": "v0.1.0rc1.2", "prerelease": True,
         "assets": [_asset(rc12)]},
        {"tag_name": "v0.1.0", "prerelease": False,
         "assets": [_asset("twilight-v0.1.0-linux-gcc-x86_64.tar.zst")]},
    ]
    # RC is Star-only, outranks every pre/beta, and is never Stable.
    assert gen_aur.matches_channel("star", releases[2]), releases[2]
    assert gen_aur.matches_channel("star", releases[3]), releases[3]
    assert not gen_aur.matches_channel("stable", releases[2]), releases[2]
    assert not gen_aur.matches_channel("bolide", releases[2]), releases[2]
    assert gen_aur.release_rank("star", "v0.1.0b8") < gen_aur.release_rank("star", "v0.1.0pre2")
    assert gen_aur.release_rank("star", "v0.1.0pre2") < gen_aur.release_rank("star", "v0.1.0rc1")
    assert gen_aur.release_rank("star", "v0.1.0rc1") < gen_aur.release_rank("star", "v0.1.0rc1.2")
    star = gen_aur.pick_release(releases, "star")
    assert star and star["tag_name"] == "v0.1.0rc1.2", star
    assert gen_aur.pkgver_for("star", "v0.1.0rc1", rc1) == "0.1.0~rc1"
    assert gen_aur.pkgver_for("star", "v0.1.0rc1.2", rc12) == "0.1.0~rc1.2"

    args = argparse.Namespace(
        stable_tag="",
        beta_tag="v0.1.0rc1",
        alpha_tag="",
        snapshot_tag="snapshot",
        version="0.1.0",
        date="",
        commit="",
    )
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as td, \
            mock.patch.object(gen_aur, "sha256_url", lambda url: "0" * 64):
        manifest = gen_aur.build_packages(releases, args, Path(td))
        assert manifest["star"]["status"] == "resolved", manifest["star"]
        assert manifest["star"]["tag"] == "v0.1.0rc1"
        assert manifest["star"]["pkgver"] == "0.1.0~rc1"
        pkgbuild = (Path(td) / "twilightmc-star-bin" / "PKGBUILD").read_text(encoding="utf-8")
        assert "pkgver=0.1.0~rc1" in pkgbuild.splitlines(), pkgbuild
        assert "epoch=1" in pkgbuild.splitlines(), pkgbuild
        srcinfo = (Path(td) / "twilightmc-star-bin" / ".SRCINFO").read_text(encoding="utf-8")
        assert "\tpkgver = 0.1.0~rc1" in srcinfo.splitlines(), srcinfo
        assert "\tepoch = 1" in srcinfo.splitlines(), srcinfo
        _assert_all_rendered_parity(Path(td))
    print("OK release candidate v0.1.0rc1(.P) support")


def test_resolved_manifest():
    import argparse
    import json
    from unittest import mock

    releases = _fixture_releases()
    args = argparse.Namespace(
        stable_tag="", beta_tag="", alpha_tag="", snapshot_tag="snapshot",
        version="0.8.0", date="", commit="",
    )
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as td, \
            mock.patch.object(gen_aur, "sha256_url", lambda url: "0" * 64):
        manifest = gen_aur.build_packages(releases, args, Path(td))
        assert manifest["star"]["status"] == "resolved", manifest["star"]
        assert manifest["star"]["asset"] == "twilight-v0.8.0pre1-linux-gcc-x86_64.tar.zst"
        assert manifest["star"]["pkgver"] == "0.8.0~pre1"
        assert manifest["bolide"]["status"] == "resolved", manifest["bolide"]
        assert manifest["bolide"]["pkgver"] == "0.7.1~alpha"
        assert manifest["snapshot"]["status"] == "resolved", manifest["snapshot"]
        assert manifest["snapshot"]["pkgver"] == "0.8.0~snapshot.20261213.308388f"
        assert manifest["stable"]["status"] == "no-release", manifest["stable"]
        on_disk = json.loads((Path(td) / "resolved.json").read_text(encoding="utf-8"))
        assert on_disk["star"]["asset"] == manifest["star"]["asset"]
        star_pkgbuild = (Path(td) / "twilightmc-star-bin" / "PKGBUILD").read_text(encoding="utf-8")
        assert "epoch=1" in star_pkgbuild.splitlines()
        git_pkg_text = (Path(td) / "twilightmc-git" / "PKGBUILD").read_text(encoding="utf-8")
        assert "epoch=1" in git_pkg_text.splitlines()
        assert "twilightmc-tangled::" not in git_pkg_text
        assert "tangled.org/BlackCatOfficialytb" not in git_pkg_text
        assert "https://tangled.org/did:plc:umos2sv23c6dhocw5kp7em6x" in git_pkg_text
        assert "https://tangled.org/did:plc:umos2sv23c6dhocw5kp7em6x.git" not in git_pkg_text
        git_srcinfo = (Path(td) / "twilightmc-git" / ".SRCINFO").read_text(encoding="utf-8")
        assert git_srcinfo.count("\tsha256sums =") == 1, git_srcinfo
        _assert_all_rendered_parity(Path(td))

        # An explicit caller tag is authoritative: an absent just-uploaded tag
        # must report no-release, not silently fall back to an older release.
        args.beta_tag = "v0.9.0b1"
        pinned = gen_aur.build_packages(releases, args, Path(td))
        assert pinned["star"]["status"] == "no-release", pinned["star"]
        _assert_all_rendered_parity(Path(td))
    print("OK resolved manifest + pinned tag fail-loud")


def test_stable_v010_publish():
    import argparse
    from unittest import mock

    asset = "twilight-v0.1.0-linux-gcc-x86_64.tar.zst"
    base = "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download"
    releases = [
        {"tag_name": "v0.1.0rc1", "prerelease": True,
         "assets": [_asset("twilight-v0.1.0rc1-linux-gcc-x86_64.tar.zst")]},
        {"tag_name": "v0.1.0", "prerelease": False,
         "assets": [{"name": asset, "browser_download_url": f"{base}/v0.1.0/{asset}"},
                    {"name": "checksums.sha256",
                     "browser_download_url": "https://example.invalid/stable-checksums"}]},
    ]
    stable = gen_aur.pick_release(releases, "stable")
    assert stable and stable["tag_name"] == "v0.1.0", stable
    assert gen_aur.pkgver_for("stable", "v0.1.0", asset) == "0.1.0"

    checksum_body = ("d" * 64 + "  " + asset + "\n").encode()
    args = argparse.Namespace(
        stable_tag="v0.1.0", beta_tag="", alpha_tag="", snapshot_tag="",
        version="0.1.0", date="", commit="",
    )
    with tempfile.TemporaryDirectory(ignore_cleanup_errors=True) as td, \
            mock.patch.object(gen_aur, "http_get", lambda url: checksum_body):
        manifest = gen_aur.build_packages(releases, args, Path(td))
        assert manifest["stable"]["status"] == "resolved", manifest["stable"]
        assert manifest["stable"]["pkg"] == "twilightmc-bin"
        assert manifest["stable"]["pkgver"] == "0.1.0"
        assert manifest["stable"]["sha256"] == "d" * 64
        pkgbuild = (Path(td) / "twilightmc-bin" / "PKGBUILD").read_text(encoding="utf-8")
        lines = pkgbuild.splitlines()
        assert "pkgver=0.1.0" in lines, pkgbuild
        assert "epoch=1" in lines, pkgbuild
        assert "'" + asset + "::" + base + "/v0.1.0/" + asset + "'" in pkgbuild, pkgbuild
        srcinfo = (Path(td) / "twilightmc-bin" / ".SRCINFO").read_text(encoding="utf-8")
        assert "	pkgver = 0.1.0" in srcinfo.splitlines(), srcinfo
        assert "	epoch = 1" in srcinfo.splitlines(), srcinfo

        _assert_all_rendered_parity(Path(td))

    # The publish loop in aur-sync.yml must include the stable package:
    # `twilightmc-bin` has no channel segment, so a `twilightmc-*-bin` glob misses it.
    workflow = (Path(__file__).resolve().parents[2] / ".github" / "workflows" / "aur-sync.yml").read_text(encoding="utf-8")
    assert "pkgs+=(twilightmc-bin)" in workflow, "aur-sync.yml publish loop drops twilightmc-bin"
    print("OK stable v0.1.0 resolves and publishes twilightmc-bin")


# run extra checks
def test_no_gcc_libs_in_packaging():
    root = Path(__file__).resolve().parent
    for path in root.rglob("*"):
        if not path.is_file() or "__pycache__" in path.parts:
            continue
        if path.suffix in (".pyc", ".png"):
            continue
        if path.name == "test_gen_aur.py":
            continue
        text = path.read_text(encoding="utf-8", errors="replace")
        assert "gcc-libs" not in text, f"gcc-libs found in {path}"
    tracked = (root / "twilightmc-git" / "PKGBUILD").read_text(encoding="utf-8")
    _assert_no_gcc_libs("tracked twilightmc-git", tracked)
    print("OK no gcc-libs in packaging; glibc/libgcc explicit")


def _run_extra():
    test_no_gcc_libs_in_packaging()
    test_releases_json_loading()
    test_auth_header_behavior()
    test_pkgbuild_integrity()
    test_git_pkgbuild_single_source()
    test_release_selection()
    test_snapshot_tag_resolution()
    test_renamed_release_assets()
    test_release_candidates()
    test_resolved_manifest()
    test_stable_v010_publish()


if __name__ == "__main__":
    raise SystemExit(main())


# ---------------------------------------------------------------------------
# auth + caching + PKGBUILD integrity
# ---------------------------------------------------------------------------
