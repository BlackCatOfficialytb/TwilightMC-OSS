#!/usr/bin/env python3
"""One-click development launcher for TwilightMC.

Cross-platform, dependency-free Python 3 helper. From any working directory:

    python launch.py [--rebuild] [--skip-build] [--release] [--cli] [--tauri]
                     [--rebuild-cargo] [--] [args...]

Behavior:
* Rebuilds the frontend (`npm run build` in `crates/twilight-ui/ui`) when
  `crates/twilight-ui/ui/dist` is missing or stale, or when `--rebuild` is
  passed. Pass `--skip-build` to skip. `--cli` skips the UI check entirely.
* Runs `cargo run -p twilight-ui` (or `cargo run --release -p twilight-ui`).
* `--cli` instead runs `cargo run -p twilight-cli`.
* `--tauri` runs `cargo tauri dev` if the `cargo-tauri` subcommand is present.
* `--release` builds in release mode for the `cargo run` paths.
* Extra `args` (unknown flags / positional args, optionally after `--`) are
  forwarded to the launched app/CLI after a `--` separator (`cargo tauri dev`
  receives them directly).

Examples:
    python launch.py --rebuild
    python launch.py --release
    python launch.py --cli search minecraft
    python launch.py -- --instance myworld
"""

from __future__ import annotations

import argparse
import os
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
UI = ROOT / "crates" / "twilight-ui" / "ui"
DIST_INDEX = UI / "dist" / "index.html"

# frontend inputs that, when newer than dist/index.html, mean a rebuild
WATCH = [
    "src",
    "public",
    "package.json",
    "package-lock.json",
    "vite.config.ts",
    "vite.config.js",
    "svelte.config.js",
    "tsconfig.json",
]


def which(name: str) -> str:
    return shutil.which(name) or name


def npm() -> str:
    # npm.cmd on Windows; PATHEXT is honored by shutil.which
    return shutil.which("npm") or shutil.which("npm.cmd") or "npm"


def cargo() -> str:
    return shutil.which("cargo") or shutil.which("cargo.exe") or "cargo"


def run(cmd: list[str], cwd: Path) -> int:
    printable = " ".join(shlex_quote(c) for c in cmd)
    print(f"$ {printable}", flush=True)
    try:
        return subprocess.call(cmd, cwd=str(cwd))
    except OSError as e:
        print(f"error: failed to start `{cmd[0]}`: {e}", file=sys.stderr)
        return 127


def shlex_quote(arg: str) -> str:
    if arg == "":
        return "''"
    safe = "-._/:=@"
    if all(ch.isalnum() or ch in safe for ch in arg):
        return arg
    return "'" + arg.replace("'", "'\\''") + "'"


def newest_mtime(paths: list[Path]) -> float:
    latest = 0.0
    for p in paths:
        if not p.exists():
            continue
        if p.is_file():
            latest = max(latest, p.stat().st_mtime)
            continue
        for f in p.rglob("*"):
            if f.is_file():
                try:
                    latest = max(latest, f.stat().st_mtime)
                except OSError:
                    pass
    return latest


def ui_needs_build(force: bool) -> tuple[bool, str]:
    if force:
        return True, "--rebuild passed"
    if not DIST_INDEX.is_file():
        return True, "dist/index.html is missing"
    watch_paths = [UI / w for w in WATCH]
    newest = newest_mtime(watch_paths)
    dist_mtime = DIST_INDEX.stat().st_mtime
    if newest > dist_mtime:
        return True, "frontend sources are newer than dist"
    return False, "dist is up to date"


def build_ui() -> int:
    if not (UI / "package.json").is_file():
        print(f"error: {UI / 'package.json'} not found", file=sys.stderr)
        return 2
    # ensure we don't inherit a poisoned PATH; npm resolves node itself
    env = os.environ.copy()
    print(f"building frontend in {UI}...", flush=True)
    try:
        return subprocess.call([npm(), "run", "build"], cwd=str(UI), env=env)
    except OSError as e:
        print(f"error: failed to start npm: {e}", file=sys.stderr)
        return 127


def cargo_tauri_available() -> bool:
    try:
        proc = subprocess.run(
            [cargo(), "tauri", "--version"],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
        )
        return proc.returncode == 0
    except OSError:
        return False


def main() -> int:
    parser = argparse.ArgumentParser(
        prog="launch.py",
        description="Rebuild UI if stale, then run the TwilightMC app/CLI in development.",
        epilog="Unknown trailing args are forwarded to the launched app.",
    )
    parser.add_argument("--rebuild", action="store_true", help="force `npm run build` before launching")
    parser.add_argument("--skip-build", action="store_true", help="do not check/rebuild the UI dist")
    parser.add_argument("--release", action="store_true", help="cargo run --release")
    parser.add_argument("--cli", action="store_true", help="run twilight-cli instead of twilight-ui (skips UI build)")
    parser.add_argument("--tauri", action="store_true", help="run `cargo tauri dev` instead of `cargo run -p twilight-ui`")
    parser.add_argument("app_args", nargs=argparse.REMAINDER, help=argparse.SUPPRESS)

    args = parser.parse_args()

    app_args = list(args.app_args)
    # argparse.REMAINDER keeps a leading `--`; strip one separator
    if app_args and app_args[0] == "--":
        app_args = app_args[1:]

    if not (ROOT / "Cargo.toml").is_file():
        print(f"error: {ROOT / 'Cargo.toml'} not found; run from a TwilightMC checkout", file=sys.stderr)
        return 2

    cargo_bin = cargo()

    # ---- frontend build check ----
    if not args.cli and not args.skip_build:
        need, reason = ui_needs_build(args.rebuild)
        if need:
            print(f"frontend rebuild: {reason}", flush=True)
            code = build_ui()
            if code != 0:
                print(f"error: frontend build failed with exit code {code}", file=sys.stderr)
                return code
        else:
            print(f"frontend rebuild: {reason}", flush=True)

    # ---- launch ----
    if args.tauri:
        if not cargo_tauri_available():
            print("error: `cargo tauri` is not installed; `cargo install tauri-cli`", file=sys.stderr)
            return 127
        cmd = [cargo_bin, "tauri", "dev"]
        if args.release:
            cmd.append("--release")
        cmd += app_args
        return run(cmd, ROOT)

    if args.cli:
        cmd = [cargo_bin, "run"]
        if args.release:
            cmd.append("--release")
        cmd += ["-p", "twilight-cli"]
        if app_args:
            cmd.append("--")
            cmd += app_args
        return run(cmd, ROOT)

    cmd = [cargo_bin, "run"]
    if args.release:
        cmd.append("--release")
    cmd += ["-p", "twilight-ui"]
    if app_args:
        cmd.append("--")
        cmd += app_args
    return run(cmd, ROOT)


if __name__ == "__main__":
    sys.exit(main())
