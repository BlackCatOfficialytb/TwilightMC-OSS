#!/usr/bin/env python3
"""Unit tests for packaging/scoop/sync_scoop.py."""

from __future__ import annotations

import base64
from contextlib import redirect_stdout
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import io
import json
import os
from pathlib import Path
import sys
import tempfile
import threading
from typing import Any
import unittest
from unittest import mock

sys.path.insert(0, str(Path(__file__).resolve().parent))
import sync_scoop  # noqa: E402

SAMPLE_CHECKSUMS = """\
aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa  twilight-v0.8.0b5-linux-gcc-x86_64.tar.zst
bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb  twilight-v0.8.0b5-windows-clang-x86_64.zip
0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef  *twilight-v0.8.0b5-windows-msvc-x86_64.zip
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc  twilight-v0.8.0b5-windows-mingw-w64.zip
"""

STABLE_CHECKSUM = "fedcba9876543210fedcba9876543210fedcba9876543210fedcba9876543210"
RENAMED_WINDOWS_ASSET = "twilight-v0.8.0pre1-windows-msvc-x86_64.zip"
RENAMED_WINDOWS_SHA = "2222222222222222222222222222222222222222222222222222222222222222"
RENAMED_CHECKSUMS = f"""\
1111111111111111111111111111111111111111111111111111111111111111  twilight-v0.8.0pre1-linux-gcc-x86_64.tar.zst
{RENAMED_WINDOWS_SHA}  *{RENAMED_WINDOWS_ASSET}
cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc  twilight-v0.8.0pre1-windows-mingw-w64.zip
"""

SAMPLE_MANIFEST = {
    "version": "0.8.0b4",
    "description": "TwilightMC Star beta launcher",
    "homepage": "https://github.com/BlackCatOfficialytb/TwilightMC-OSS",
    "license": "AGPL-3.0-or-later",
    "architecture": {
        "64bit": {
            "url": "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v0.8.0b4/twilight-v0.8.0b4-windows-msvc-x86_64.zip",
            "hash": "0000000000000000000000000000000000000000000000000000000000000000",
        }
    },
    "bin": [["twilight.exe", "twilight"]],
    "shortcuts": [["twilight-ui.exe", "TwilightMC"]],
    "checkver": {"github": "https://github.com/BlackCatOfficialytb/TwilightMC-OSS"},
    "autoupdate": {
        "architecture": {
            "64bit": {
                "url": "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v$version/twilight-v$version-windows-msvc-x86_64.zip"
            }
        }
    },
}


class SyncScoopTests(unittest.TestCase):
    def test_classify_tag(self) -> None:
        self.assertEqual(
            sync_scoop.classify_tag("v0.8.0b5"),
            ("twilightmc-star", "0.8.0b5", "bucket/twilightmc-star.json"),
        )
        self.assertEqual(
            sync_scoop.classify_tag("v1.0.0"),
            ("twilightmc", "1.0.0", "bucket/twilightmc.json"),
        )
        self.assertEqual(
            sync_scoop.classify_tag("v0.8.0pre1"),
            ("twilightmc-star", "0.8.0pre1", "bucket/twilightmc-star.json"),
        )
        self.assertEqual(
            sync_scoop.classify_tag("v0.8.0pre1.2"),
            ("twilightmc-star", "0.8.0pre1.2", "bucket/twilightmc-star.json"),
        )
        self.assertEqual(
            sync_scoop.classify_tag("v0.1.0rc1"),
            ("twilightmc-star", "0.1.0rc1", "bucket/twilightmc-star.json"),
        )
        self.assertEqual(
            sync_scoop.classify_tag("v0.1.0rc1.2"),
            ("twilightmc-star", "0.1.0rc1.2", "bucket/twilightmc-star.json"),
        )
        for skipped in ("snapshot", "v0.8.0a1", "alpha-v0.0.1", "beta-v0.6.0-b1", "latest"):
            self.assertIsNone(sync_scoop.classify_tag(skipped), skipped)

    def test_parse_checksum_handles_star_prefix_and_missing_asset(self) -> None:
        digest = sync_scoop.parse_checksum(
            SAMPLE_CHECKSUMS, "twilight-v0.8.0b5-windows-msvc-x86_64.zip"
        )
        self.assertEqual(
            digest,
            "0123456789abcdef0123456789abcdef0123456789abcdef0123456789abcdef",
        )
        with self.assertRaises(ValueError):
            sync_scoop.parse_checksum(SAMPLE_CHECKSUMS, "missing-asset.zip")

    def test_update_manifest_preserves_existing_metadata(self) -> None:
        updated = sync_scoop.update_manifest(
            SAMPLE_MANIFEST,
            tag="v1.0.0",
            version="1.0.0",
            sha256=STABLE_CHECKSUM,
            asset_name="twilight-v1.0.0-windows-msvc-x86_64.zip",
            download_url=(
                "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/"
                "releases/download/v1.0.0/twilight-v1.0.0-windows-msvc-x86_64.zip"
            ),
        )
        self.assertEqual(updated["version"], "1.0.0")
        self.assertEqual(
            updated["architecture"]["64bit"]["url"],
            "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/v1.0.0/twilight-v1.0.0-windows-msvc-x86_64.zip",
        )
        self.assertEqual(updated["architecture"]["64bit"]["hash"], STABLE_CHECKSUM)
        self.assertEqual(updated["bin"], SAMPLE_MANIFEST["bin"])
        self.assertEqual(updated["shortcuts"], SAMPLE_MANIFEST["shortcuts"])
        self.assertEqual(updated["checkver"], SAMPLE_MANIFEST["checkver"])
        self.assertEqual(updated["autoupdate"], SAMPLE_MANIFEST["autoupdate"])
        self.assertEqual(SAMPLE_MANIFEST["version"], "0.8.0b4")

    def test_update_manifest_uses_renamed_release_asset_name_and_url(self) -> None:
        updated = sync_scoop.update_manifest(
            SAMPLE_MANIFEST,
            tag="v0.1.0pre1",
            version="0.1.0pre1",
            sha256=RENAMED_WINDOWS_SHA,
            asset_name=RENAMED_WINDOWS_ASSET,
            download_url=(
                "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/"
                "releases/download/v0.1.0pre1/"
                f"{RENAMED_WINDOWS_ASSET}"
            ),
        )
        self.assertEqual(updated["version"], "0.1.0pre1")
        self.assertEqual(
            updated["architecture"]["64bit"]["url"],
            "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/"
            f"v0.1.0pre1/{RENAMED_WINDOWS_ASSET}",
        )
        self.assertEqual(updated["architecture"]["64bit"]["hash"], RENAMED_WINDOWS_SHA)

    def test_find_release_assets_matches_suffix_for_renamed_release(self) -> None:
        release = {
            "tag_name": "v0.1.0pre1",
            "assets": [
                {
                    "name": "twilight-v0.8.0pre1-windows-clang-x86_64.zip",
                    "browser_download_url": "https://example.invalid/windows-clang.zip",
                },
                {
                    "name": RENAMED_WINDOWS_ASSET,
                    "browser_download_url": (
                        "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/"
                        f"releases/download/v0.1.0pre1/{RENAMED_WINDOWS_ASSET}"
                    ),
                },
                {
                    "name": "checksums.sha256",
                    "browser_download_url": "https://example.invalid/checksums.sha256",
                },
            ],
        }
        zip_asset, checksum_asset = sync_scoop.find_release_assets(
            release, "v0.1.0pre1"
        )
        self.assertEqual(zip_asset["name"], RENAMED_WINDOWS_ASSET)
        self.assertEqual(
            sync_scoop.asset_download_url(
                zip_asset,
                source_repo="BlackCatOfficialytb/TwilightMC-OSS",
                tag="v0.1.0pre1",
            ),
            "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/releases/download/"
            f"v0.1.0pre1/{RENAMED_WINDOWS_ASSET}",
        )
        self.assertEqual(checksum_asset["name"], "checksums.sha256")

    def test_update_manifest_upgrades_legacy_star_checkver_regex(self) -> None:
        legacy = json.loads(json.dumps(SAMPLE_MANIFEST))
        legacy["checkver"]["regex"] = r"releases/tag/v([\d.]+b\d+)"
        updated = sync_scoop.update_manifest(
            legacy,
            tag="v0.8.0pre1",
            version="0.8.0pre1",
            sha256=STABLE_CHECKSUM,
            asset_name="twilight-v0.8.0pre1-windows-msvc-x86_64.zip",
            download_url=(
                "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/"
                "releases/download/v0.8.0pre1/twilight-v0.8.0pre1-windows-msvc-x86_64.zip"
            ),
        )
        regex = updated["checkver"]["regex"]
        self.assertEqual(regex, sync_scoop.STAR_CHECKVER_REGEX)
        self.assertRegex("releases/tag/v0.8.0pre1", regex)
        self.assertRegex("releases/tag/v0.8.0pre1.2", regex)
        self.assertRegex("releases/tag/v0.8.0b5", regex)
        self.assertRegex("releases/tag/v0.1.0rc1", regex)
        self.assertRegex("releases/tag/v0.1.0rc1.2", regex)
        # input manifest remains untouched
        self.assertEqual(legacy["checkver"]["regex"], r"releases/tag/v([\d.]+b\d+)")

        # The previous pre-only regex upgrades in place too, so existing
        # bucket manifests pick up RC support on the next sync.
        pre_only = json.loads(json.dumps(SAMPLE_MANIFEST))
        pre_only["checkver"]["regex"] = sync_scoop.PREVIOUS_STAR_CHECKVER_REGEX
        upgraded = sync_scoop.update_manifest(
            pre_only,
            tag="v0.1.0rc1",
            version="0.1.0rc1",
            sha256=STABLE_CHECKSUM,
            asset_name="twilight-v0.1.0rc1-windows-msvc-x86_64.zip",
            download_url=(
                "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/"
                "releases/download/v0.1.0rc1/twilight-v0.1.0rc1-windows-msvc-x86_64.zip"
            ),
        )
        self.assertEqual(upgraded["checkver"]["regex"], sync_scoop.STAR_CHECKVER_REGEX)
        self.assertEqual(upgraded["version"], "0.1.0rc1")

        # custom checkver regexes are preserved verbatim
        custom = json.loads(json.dumps(SAMPLE_MANIFEST))
        custom["checkver"]["regex"] = r"releases/tag/v(.+)"
        preserved = sync_scoop.update_manifest(
            custom,
            tag="v0.8.0pre1",
            version="0.8.0pre1",
            sha256=STABLE_CHECKSUM,
            asset_name="twilight-v0.8.0pre1-windows-msvc-x86_64.zip",
            download_url=(
                "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/"
                "releases/download/v0.8.0pre1/twilight-v0.8.0pre1-windows-msvc-x86_64.zip"
            ),
        )
        self.assertEqual(preserved["checkver"]["regex"], r"releases/tag/v(.+)")

    def test_missing_manifest_is_created_without_sha(self) -> None:
        with mock.patch.object(
            sync_scoop,
            "http_request",
            side_effect=sync_scoop.HttpRequestError("missing", status=404),
        ):
            self.assertEqual(
                sync_scoop.fetch_remote_manifest("owner/bucket", "bucket/twilightmc.json"),
                ({}, "", ""),
            )

        with mock.patch.object(sync_scoop, "http_request") as request:
            request.return_value = b"{}"
            sync_scoop.commit_remote_manifest(
                "owner/bucket",
                "bucket/twilightmc.json",
                package="twilightmc",
                version="1.0.0",
                rendered_json="{}\n",
                file_sha="",
                token="pat_test_secret",
            )
            body = request.call_args.kwargs["json_body"]
            self.assertNotIn("sha", body)
            self.assertIn("content", body)

    def test_dist_sync_token_is_a_repo_token_fallback(self) -> None:
        with mock.patch.dict(
            os.environ,
            {"DIST_SYNC_TOKEN": "dist_secret"},
            clear=False,
        ):
            for key in ("SCOOP_BUCKET_PAT", "GITHUB_TOKEN", "GH_TOKEN"):
                os.environ.pop(key, None)
            self.assertEqual(sync_scoop.resolve_token(), "dist_secret")

    def test_dry_run_and_remote_put_with_retry_after(self) -> None:
        state: dict[str, Any] = {
            "put_calls": [],
            "get_calls": [],
            "fail_once_429": True,
        }
        manifest_bytes = json.dumps(SAMPLE_MANIFEST, indent=4).encode("utf-8") + b"\n"

        class Handler(BaseHTTPRequestHandler):
            def log_message(self, format: str, *args: object) -> None:
                return

            def do_GET(self) -> None:
                state["get_calls"].append(self.path)
                if self.path == "/checksums.sha256":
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

                if self.path == "/repos/BlackCatOfficialytb/scoop-twilightmc/contents/bucket/twilightmc-star.json":
                    payload = json.dumps(
                        {
                            "sha": "oldblobsha123",
                            "content": base64.b64encode(manifest_bytes).decode("ascii"),
                        }
                    ).encode("utf-8")
                    self.send_response(200)
                    self.send_header("Content-Type", "application/json")
                    self.send_header("Content-Length", str(len(payload)))
                    self.end_headers()
                    self.wfile.write(payload)
                    return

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
                                    "name": RENAMED_WINDOWS_ASSET,
                                    "browser_download_url": (
                                        "https://github.com/BlackCatOfficialytb/"
                                        "TwilightMC-OSS/releases/download/v0.1.0pre1/"
                                        f"{RENAMED_WINDOWS_ASSET}"
                                    ),
                                },
                                {
                                    "name": "checksums.sha256",
                                    "browser_download_url": f"http://127.0.0.1:{port}/checksums.sha256",
                                },
                            ],
                        }
                    ),
                    encoding="utf-8",
                )

                buf = io.StringIO()
                with redirect_stdout(buf):
                    rc = sync_scoop.main(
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
                dry_manifest = json.loads(buf.getvalue())
                self.assertEqual(dry_manifest["version"], "0.1.0pre1")
                self.assertEqual(
                    dry_manifest["architecture"]["64bit"]["url"],
                    "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/"
                    "releases/download/v0.1.0pre1/"
                    f"{RENAMED_WINDOWS_ASSET}",
                )
                self.assertEqual(
                    dry_manifest["architecture"]["64bit"]["hash"],
                    RENAMED_WINDOWS_SHA,
                )
                self.assertEqual(dry_manifest["bin"], SAMPLE_MANIFEST["bin"])

                rc_live = sync_scoop.main(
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
                self.assertEqual(len(state["put_calls"]), 1)
                put = state["put_calls"][0]
                self.assertEqual(put["auth"], "Bearer pat_test_secret")
                self.assertEqual(put["accept"], "application/vnd.github+json")
                self.assertEqual(
                    put["body"]["message"],
                    "chore(release): bump twilightmc-star to 0.1.0pre1",
                )
                self.assertEqual(put["body"]["sha"], "oldblobsha123")
                committed = json.loads(
                    base64.b64decode(put["body"]["content"]).decode("utf-8")
                )
                self.assertEqual(committed["version"], "0.1.0pre1")
                self.assertEqual(
                    committed["architecture"]["64bit"]["url"],
                    "https://github.com/BlackCatOfficialytb/TwilightMC-OSS/"
                    "releases/download/v0.1.0pre1/"
                    f"{RENAMED_WINDOWS_ASSET}",
                )
                self.assertEqual(committed["checkver"], SAMPLE_MANIFEST["checkver"])
        finally:
            server.shutdown()
            server.server_close()
            thread.join(timeout=2)


if __name__ == "__main__":
    unittest.main()
