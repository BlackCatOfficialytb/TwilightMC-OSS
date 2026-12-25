#!/usr/bin/env python3
"""Unit tests for packaging/homebrew/sync_homebrew.py."""

from __future__ import annotations

import base64
from contextlib import redirect_stdout
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import io
import json
from pathlib import Path
import sys
import tempfile
import threading
from typing import Any
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parent))
import sync_homebrew  # noqa: E402

MACOS_DMG_SHA = "a" * 64
MACOS_ZIP_SHA = "b" * 64
LINUX_X86_64_SHA = "c" * 64
LINUX_AARCH64_SHA = "d" * 64

SAMPLE_CHECKSUMS = f"""\
{MACOS_DMG_SHA}  twilight-v0.8.0b5-macos-aarch64.dmg
{MACOS_ZIP_SHA}  twilight-v0.8.0b5-macos-aarch64.zip
{LINUX_X86_64_SHA}  *twilight-v0.8.0b5-linux-gcc-x86_64.tar.zst
{LINUX_AARCH64_SHA}  ./twilight-v0.8.0b5-linux-aarch64.tar.zst
{'e' * 64}  twilight-v0.8.0b5-windows-msvc-x86_64.zip
"""

RENAMED_CHECKSUMS = f"""\
{MACOS_DMG_SHA}  twilight-v0.8.0pre1-macos-aarch64.dmg
{MACOS_ZIP_SHA}  twilight-v0.8.0pre1-macos-aarch64.zip
{LINUX_X86_64_SHA}  *twilight-v0.8.0pre1-linux-gcc-x86_64.tar.zst
{LINUX_AARCH64_SHA}  ./twilight-v0.8.0pre1-linux-aarch64.tar.zst
{'e' * 64}  twilight-v0.8.0pre1-windows-msvc-x86_64.zip
"""

RENAMED_ASSETS = {
    "macos_dmg": "twilight-v0.8.0pre1-macos-aarch64.dmg",
    "macos_zip": "twilight-v0.8.0pre1-macos-aarch64.zip",
    "linux_x86_64": "twilight-v0.8.0pre1-linux-gcc-x86_64.tar.zst",
    "linux_aarch64": "twilight-v0.8.0pre1-linux-aarch64.tar.zst",
}

class HomebrewSyncTests(unittest.TestCase):
    def test_classify_tag(self) -> None:
        self.assertEqual(
            sync_homebrew.classify_tag("v0.8.0b5"),
            (
                "twilightmc-star",
                "0.8.0b5",
                "Casks/twilightmc-star.rb",
                "Formula/twilightmc-star.rb",
            ),
        )
        self.assertEqual(
            sync_homebrew.classify_tag("v1.0.0"),
            (
                "twilightmc",
                "1.0.0",
                "Casks/twilightmc.rb",
                "Formula/twilightmc.rb",
            ),
        )
        self.assertEqual(
            sync_homebrew.classify_tag("v0.8.0pre1"),
            (
                "twilightmc-star",
                "0.8.0pre1",
                "Casks/twilightmc-star.rb",
                "Formula/twilightmc-star.rb",
            ),
        )
        self.assertEqual(
            sync_homebrew.classify_tag("v0.1.0rc1"),
            (
                "twilightmc-star",
                "0.1.0rc1",
                "Casks/twilightmc-star.rb",
                "Formula/twilightmc-star.rb",
            ),
        )
        self.assertEqual(
            sync_homebrew.classify_tag("v0.1.0rc1.2"),
            (
                "twilightmc-star",
                "0.1.0rc1.2",
                "Casks/twilightmc-star.rb",
                "Formula/twilightmc-star.rb",
            ),
        )
        for skipped in ("snapshot", "v0.8.0a1", "alpha-v0.0.1", "beta-v0.6.0-b1", "latest"):
            self.assertIsNone(sync_homebrew.classify_tag(skipped), skipped)

    def test_parse_checksums(self) -> None:
        checksums = sync_homebrew.parse_checksums(SAMPLE_CHECKSUMS)
        self.assertEqual(
            checksums["twilight-v0.8.0b5-macos-aarch64.dmg"], MACOS_DMG_SHA
        )
        self.assertEqual(
            checksums["twilight-v0.8.0b5-linux-gcc-x86_64.tar.zst"],
            LINUX_X86_64_SHA,
        )
        self.assertEqual(
            sync_homebrew.parse_checksum(
                SAMPLE_CHECKSUMS, "twilight-v0.8.0b5-macos-aarch64.zip"
            ),
            MACOS_ZIP_SHA,
        )
        with self.assertRaises(ValueError):
            sync_homebrew.parse_checksum(SAMPLE_CHECKSUMS, "missing-asset.zip")

    def test_render_star_cask(self) -> None:
        cask = sync_homebrew.render_cask(
            package="twilightmc-star",
            version="0.8.0b5",
            tag="v0.8.0b5",
            sha256=MACOS_DMG_SHA,
            dmg_name="twilight-v0.8.0b5-macos-aarch64.dmg",
        )
        self.assertIn('cask "twilightmc-star" do', cask)
        self.assertIn('version "0.8.0b5"', cask)
        self.assertNotIn('version "v0.8.0b5"', cask)
        self.assertIn(f'sha256 "{MACOS_DMG_SHA}"', cask)
        self.assertIn(
            "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/"
            "v0.8.0b5/twilight-v0.8.0b5-macos-aarch64.dmg",
            cask,
        )
        self.assertIn('verified: "github.com/BlackCatOfficialytb/TwilightMC-OSS/"', cask)
        self.assertIn('app "TwilightMC.app"', cask)
        self.assertIn("binary \"#{appdir}/TwilightMC.app/Contents/MacOS/twilight-ui\"", cask)
        self.assertIn("xattr -cr /Applications/TwilightMC.app", cask)
        self.assertIn("zap trash: [", cask)
        self.assertTrue(cask.endswith("end\n"))

    def test_render_formula_with_all_platforms(self) -> None:
        formula = sync_homebrew.render_formula(
            package="twilightmc-star",
            version="0.8.0b5",
            tag="v0.8.0b5",
            macos_sha256=MACOS_ZIP_SHA,
            linux_x86_64_sha256=LINUX_X86_64_SHA,
            linux_aarch64_sha256=LINUX_AARCH64_SHA,
            macos_zip="twilight-v0.8.0b5-macos-aarch64.zip",
            linux_x86_64_archive="twilight-v0.8.0b5-linux-gcc-x86_64.tar.zst",
            linux_aarch64_archive="twilight-v0.8.0b5-linux-aarch64.tar.zst",
        )
        self.assertIn("class TwilightmcStar < Formula", formula)
        self.assertIn("on_macos do", formula)
        self.assertIn("on_arm do", formula)
        self.assertIn("on_linux do", formula)
        self.assertIn("on_intel do", formula)
        for digest in (MACOS_ZIP_SHA, LINUX_X86_64_SHA, LINUX_AARCH64_SHA):
            self.assertIn(f'sha256 "{digest}"', formula)
        for archive in (
            "twilight-v0.8.0b5-macos-aarch64.zip",
            "twilight-v0.8.0b5-linux-gcc-x86_64.tar.zst",
            "twilight-v0.8.0b5-linux-aarch64.tar.zst",
        ):
            self.assertIn(archive, formula)
        self.assertIn('bin.install Dir["*/twilight"].first', formula)
        self.assertIn('bin.install Dir["*/twilight-ui"].first', formula)
        self.assertIn('system "#{bin}/twilight", "--help"', formula)
        self.assertTrue(formula.endswith("end\n"))

    def test_find_release_assets_matches_suffix_for_renamed_release(self) -> None:
        release = {
            "tag_name": "v0.1.0pre1",
            "assets": [
                {
                    "name": name,
                    "browser_download_url": (
                        "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/"
                        f"releases/download/v0.1.0pre1/{name}"
                    ),
                }
                for name in (
                    RENAMED_ASSETS["macos_dmg"],
                    RENAMED_ASSETS["macos_zip"],
                    RENAMED_ASSETS["linux_x86_64"],
                    RENAMED_ASSETS["linux_aarch64"],
                    "twilight-v0.8.0pre1-windows-msvc-x86_64.zip",
                )
            ]
            + [
                {
                    "name": "checksums.sha256",
                    "browser_download_url": "https://example.invalid/checksums.sha256",
                }
            ],
        }
        selected = sync_homebrew.find_release_assets(release, "v0.1.0pre1")
        for role, expected_name in RENAMED_ASSETS.items():
            self.assertEqual(selected[role]["name"], expected_name)
            self.assertEqual(
                sync_homebrew.asset_download_url(
                    selected[role],
                    source_repo="BlackCatOfficialytb/TwilightMC-OSS",
                    tag="v0.1.0pre1",
                ),
                "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/"
                f"v0.1.0pre1/{expected_name}",
            )
        self.assertEqual(selected["checksums"]["name"], "checksums.sha256")

    def test_dry_run_and_creation_put_without_sha_and_429_retry(self) -> None:
        state: dict[str, Any] = {
            "put_calls": [],
            "checksum_calls": 0,
            "fail_once_429": True,
        }

        class Handler(BaseHTTPRequestHandler):
            def log_message(self, format: str, *args: object) -> None:
                return

            def do_GET(self) -> None:
                if self.path == "/checksums.sha256":
                    state["checksum_calls"] += 1
                    if state["fail_once_429"]:
                        state["fail_once_429"] = False
                        self.send_response(429)
                        self.send_header("Retry-After", "0")
                        self.end_headers()
                        return
                    data = RENAMED_CHECKSUMS.encode("utf-8")
                    self.send_response(200)
                    self.send_header("Content-Length", str(len(data)))
                    self.end_headers()
                    self.wfile.write(data)
                    return
                # Both Cask and Formula are new files in this tap.
                self.send_response(404)
                self.end_headers()

            def do_PUT(self) -> None:
                length = int(self.headers.get("Content-Length") or "0")
                raw = self.rfile.read(length)
                state["put_calls"].append(
                    {
                        "path": self.path,
                        "auth": self.headers.get("Authorization"),
                        "accept": self.headers.get("Accept"),
                        "body": json.loads(raw.decode("utf-8")),
                    }
                )
                resp = json.dumps({"content": {"sha": "newsha456"}}).encode("utf-8")
                self.send_response(200)
                self.send_header("Content-Type", "application/json")
                self.send_header("Content-Length", str(len(resp)))
                self.end_headers()
                self.wfile.write(resp)

        server = ThreadingHTTPServer(("127.0.0.1", 0), Handler)
        port = server.server_address[1]
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()

        try:
            with tempfile.TemporaryDirectory() as tmp:
                releases_path = Path(tmp) / "release.json"
                releases_path.write_text(
                    json.dumps(
                        {
                            "tag_name": "v0.1.0pre1",
                            "assets": [
                                {
                                    "name": name,
                                    "browser_download_url": (
                                        "https://github.com/BlackCatOfficialytb/"
                                        "TwilightMC-OSS/releases/download/v0.1.0pre1/"
                                        f"{name}"
                                    ),
                                }
                                for name in (
                                    RENAMED_ASSETS["macos_dmg"],
                                    RENAMED_ASSETS["macos_zip"],
                                    RENAMED_ASSETS["linux_x86_64"],
                                    RENAMED_ASSETS["linux_aarch64"],
                                    "twilight-v0.8.0pre1-windows-msvc-x86_64.zip",
                                )
                            ]
                            + [
                                {
                                    "name": "checksums.sha256",
                                    "browser_download_url": (
                                        f"http://127.0.0.1:{port}/checksums.sha256"
                                    ),
                                }
                            ],
                        }
                    ),
                    encoding="utf-8",
                )

                buf = io.StringIO()
                with redirect_stdout(buf):
                    rc = sync_homebrew.main(
                        [
                            "--tag",
                            "v0.1.0pre1",
                            "--releases-json",
                            str(releases_path),
                            "--api-base",
                            f"http://127.0.0.1:{port}",
                            "--dry-run",
                        ]
                    )
                self.assertEqual(rc, 0)
                self.assertEqual(len(state["put_calls"]), 0)
                dry = buf.getvalue()
                self.assertIn("===== Casks/twilightmc-star.rb =====", dry)
                self.assertIn("===== Formula/twilightmc-star.rb =====", dry)
                self.assertIn('version "0.1.0pre1"', dry)
                self.assertIn(f'sha256 "{MACOS_DMG_SHA}"', dry)
                self.assertIn(f'sha256 "{LINUX_X86_64_SHA}"', dry)
                for asset_name in RENAMED_ASSETS.values():
                    self.assertIn(
                        "releases/download/v0.1.0pre1/" + asset_name, dry
                    )

                rc_live = sync_homebrew.main(
                    [
                        "--tag",
                        "v0.1.0pre1",
                        "--releases-json",
                        str(releases_path),
                        "--api-base",
                        f"http://127.0.0.1:{port}",
                        "--repo-token",
                        "pat_test_secret",
                    ]
                )
                self.assertEqual(rc_live, 0)
                # Two fetches for the dry run (429 then success) and one live.
                self.assertEqual(state["checksum_calls"], 3)
                self.assertEqual(len(state["put_calls"]), 2)
                by_path = {put["path"]: put for put in state["put_calls"]}
                self.assertIn(
                    "/repos/BlackCatOfficialytb/homebrew-twilightmc/contents/"
                    "Formula/twilightmc-star.rb",
                    by_path,
                )
                for put in state["put_calls"]:
                    self.assertEqual(put["auth"], "Bearer pat_test_secret")
                    self.assertEqual(put["accept"], "application/vnd.github+json")
                    self.assertNotIn("sha", put["body"])
                    self.assertEqual(
                        put["body"]["message"],
                        "chore(release): bump twilightmc-star to 0.1.0pre1",
                    )
                cask_body = base64.b64decode(
                    by_path[
                        "/repos/BlackCatOfficialytb/homebrew-twilightmc/contents/"
                        "Casks/twilightmc-star.rb"
                    ]["body"]["content"]
                ).decode("utf-8")
                formula_body = base64.b64decode(
                    by_path[
                        "/repos/BlackCatOfficialytb/homebrew-twilightmc/contents/"
                        "Formula/twilightmc-star.rb"
                    ]["body"]["content"]
                ).decode("utf-8")
                self.assertIn('version "0.1.0pre1"', cask_body)
                self.assertIn(f'sha256 "{MACOS_DMG_SHA}"', cask_body)
                self.assertIn(
                    "releases/download/v0.1.0pre1/"
                    + RENAMED_ASSETS["macos_dmg"],
                    cask_body,
                )
                self.assertIn(f'sha256 "{MACOS_ZIP_SHA}"', formula_body)
                self.assertIn(f'sha256 "{LINUX_X86_64_SHA}"', formula_body)
                self.assertIn(f'sha256 "{LINUX_AARCH64_SHA}"', formula_body)
                for asset_name in (
                    RENAMED_ASSETS["macos_zip"],
                    RENAMED_ASSETS["linux_x86_64"],
                    RENAMED_ASSETS["linux_aarch64"],
                ):
                    self.assertIn(
                        "releases/download/v0.1.0pre1/" + asset_name,
                        formula_body,
                    )
        finally:
            server.shutdown()
            server.server_close()
            thread.join(timeout=2)

    def test_checksum_redirect_drops_api_auth(self) -> None:
        state: dict[str, Any] = {"real_checksum_auth": "sentinel"}

        class Handler(BaseHTTPRequestHandler):
            def log_message(self, format: str, *args: object) -> None:
                return

            def do_GET(self) -> None:
                if self.path == "/checksums.sha256":
                    self.send_response(302)
                    self.send_header(
                        "Location", f"http://localhost:{self.server.server_address[1]}/real"
                    )
                    self.end_headers()
                    return
                if self.path == "/real":
                    state["real_checksum_auth"] = self.headers.get("Authorization")
                    data = SAMPLE_CHECKSUMS.encode("utf-8")
                    self.send_response(200)
                    self.send_header("Content-Length", str(len(data)))
                    self.end_headers()
                    self.wfile.write(data)
                    return
                self.send_response(404)
                self.end_headers()

        server = ThreadingHTTPServer(("127.0.0.1", 0), Handler)
        port = server.server_address[1]
        thread = threading.Thread(target=server.serve_forever, daemon=True)
        thread.start()

        try:
            checksums = sync_homebrew.fetch_checksums(
                {
                    "name": "checksums.sha256",
                    "browser_download_url": f"http://127.0.0.1:{port}/checksums.sha256",
                },
                token="pat_must_not_leak",
                api_base=f"http://127.0.0.1:{port}",
            )
            self.assertEqual(checksums["twilight-v0.8.0b5-macos-aarch64.zip"], MACOS_ZIP_SHA)
            self.assertIsNone(state["real_checksum_auth"])
        finally:
            server.shutdown()
            server.server_close()
            thread.join(timeout=2)


if __name__ == "__main__":
    unittest.main()
