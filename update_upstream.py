#!/usr/bin/env python3
"""Fast-forward the vendored upstream submodules to their latest remote commits.

Cross-platform, dependency-free (Python 3.8+).

Usage:
    python update_upstream.py [--dry-run] [--no-recursive] [--quiet]

The vendored submodules declared in .gitmodules are updated:

    upstream/prism              origin/master (falls back to main, then origin/HEAD/develop)
    upstream/freesm             origin/develop
    upstream/modrinth-code      origin/main
    upstream/catppuccin-palette origin/main
    upstream/horizon            origin/main (https://github.com/horizon-rust/horizon)
    upstream/horizon-mods       origin/main (MIT; read-only mod-registry reference)
    upstream/onelauncher        origin/main (read-only clean-room; `upstream/onelauncher` is GPL-3.0-only)
    upstream/pandora            origin/master (MIT; read-only sandboxing/credential-handling reference)

Behavior:
* fetches `origin` in each submodule and prunes stale remote branches,
* refuses to touch a submodule that has tracked local modifications (nothing is
  overwritten; the submodule is reported as SKIPPED),
* checks out the newest preferred remote branch in detached-HEAD mode (the
  parent repository records the new gitlink; no local branch is created),
* recursively syncs nested submodules to their recorded pins,
* handles dubious-ownership git safety by scoping `safe.directory` per call,
* prints a summary table of old/new commit hashes and verifies every checkout
  is clean (no tracked local files were corrupted, HEAD matches the remote).

It does NOT commit anything. Review `git status` and commit the updated
gitlinks yourself. `upstream/` is otherwise read-only; only this script (or
`git submodule update --init --remote`) should move submodule pins.
"""

from __future__ import annotations

import argparse
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent

# (submodule path, preferred remote branch order). The first preferred branch
# that exists on `origin` wins; `origin/HEAD` is the final fallback.
SUBMODULES: list[tuple[str, tuple[str, ...]]] = [
    ("upstream/prism", ("master", "main", "develop")),
    ("upstream/freesm", ("develop", "main", "master")),
    ("upstream/modrinth-code", ("main", "master")),
    ("upstream/catppuccin-palette", ("main", "master")),
    ("upstream/horizon", ("main", "master")),
    ("upstream/horizon-mods", ("main", "master")),
    ("upstream/onelauncher", ("main", "master")),
    ("upstream/pandora", ("master", "main")),
]

GIT = "git"
SAFE = ["-c", "safe.directory=*"]


def run(cmd: list[str], cwd: Path, check: bool = True) -> subprocess.CompletedProcess:
    """Run a command, capturing output. `check` raises on non-zero exit."""
    try:
        proc = subprocess.run(
            cmd,
            cwd=str(cwd),
            text=True,
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
        )
    except OSError as e:
        raise RuntimeError(f"failed to start `{cmd[0]}`: {e}") from e
    if check and proc.returncode != 0:
        msg = (proc.stderr or proc.stdout or "").strip()
        raise RuntimeError(f"command failed ({proc.returncode}): {' '.join(cmd)}\n{msg}")
    return proc


def git(repo: Path, *args: str, check: bool = True) -> subprocess.CompletedProcess:
    return run([GIT, *SAFE, "-C", str(repo), *args], cwd=repo, check=check)


def git_out(repo: Path, *args: str) -> str:
    proc = git(repo, *args, check=True)
    return proc.stdout.strip()


def git_ok(repo: Path, *args: str) -> bool:
    return git(repo, *args, check=False).returncode == 0


def is_initialized(path: Path) -> bool:
    return (path / ".git").exists()


def tracked_dirty(path: Path) -> list[str]:
    """Tracked (non-untracked) changes in `path`, empty means clean."""
    out = git_out(path, "status", "--porcelain", "--untracked-files=no")
    return [line for line in out.splitlines() if line.strip()]


def init_submodule(root: Path, rel: str) -> None:
    run([GIT, *SAFE, "submodule", "update", "--init", "--", rel], cwd=root, check=True)


def pick_branch(repo: Path, preferred: tuple[str, ...]) -> str | None:
    """Remote ref (e.g. `origin/develop`) to check out, or None if unknown."""
    for branch in preferred:
        ref = f"origin/{branch}"
        if git_ok(repo, "rev-parse", "--verify", "--quiet", ref):
            return ref
    proc = git(repo, "symbolic-ref", "--short", "refs/remotes/origin/HEAD", check=False)
    if proc.returncode == 0 and proc.stdout.strip():
        return proc.stdout.strip()  # `origin/<default-branch>`
    return None


def short(sha: str) -> str:
    return sha[:12] if sha else "-"


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Update all vendored upstream submodules to their latest remote commits."
    )
    parser.add_argument("--dry-run", action="store_true", help="show what would change without checking out")
    parser.add_argument("--no-recursive", action="store_true", help="do not sync nested submodules")
    parser.add_argument("--quiet", action="store_true", help="less per-step output")
    args = parser.parse_args()

    if not (ROOT / ".gitmodules").exists():
        print(f"error: no .gitmodules in {ROOT}", file=sys.stderr)
        return 2

    rows: list[tuple[str, str, str, str, str]] = []  # submodule, branch, old, new, status
    failures: list[str] = []

    for rel, preferred in SUBMODULES:
        repo = ROOT / rel
        print(f"== {rel} ==")
        try:
            if not repo.is_dir():
                print(f"  submodule directory missing; initializing {rel}")
                init_submodule(ROOT, rel)
            elif not is_initialized(repo):
                print(f"  submodule not initialized; initializing {rel}")
                init_submodule(ROOT, rel)

            old = git_out(repo, "rev-parse", "HEAD")

            dirty = tracked_dirty(repo)
            if dirty:
                msg = "; ".join(dirty[:5])
                print(f"  SKIPPED: tracked local changes present (not overwriting): {msg}")
                rows.append((rel, "-", short(old), short(old), "SKIPPED (dirty)"))
                failures.append(f"{rel}: tracked local changes; left untouched")
                print()
                continue

            if not args.quiet:
                print(f"  old HEAD {short(old)}; fetching origin...")
            # fetch + prune; --tags is omitted (we pin branch commits, not tags)
            git(repo, "fetch", "origin", "--prune", check=True)

            branch = pick_branch(repo, preferred)
            if not branch:
                print("  FAILED: could not resolve a remote branch")
                rows.append((rel, "-", short(old), short(old), "FAILED (no branch)"))
                failures.append(f"{rel}: no remote branch found")
                print()
                continue

            new = git_out(repo, "rev-parse", branch)
            branch_name = branch[len("origin/"):] if branch.startswith("origin/") else branch
            changed = old != new
            print(f"  remote {branch} -> {short(new)}" + (" (unchanged)" if not changed else ""))

            if args.dry_run:
                rows.append((rel, branch_name, short(old), short(new), "WOULD UPDATE" if changed else "UP TO DATE"))
                print()
                continue

            if changed:
                # detach HEAD at the remote tip; nothing local to lose (tree is clean)
                git(repo, "checkout", "--detach", new, check=True)
            else:
                # ensure working tree matches the remote tip even if already at HEAD
                git(repo, "checkout", "--detach", new, check=True)

            if not args.no_recursive:
                # nested submodules are pinned by the checked-out parent commit
                proc = git(repo, "submodule", "update", "--init", "--recursive", check=False)
                if proc.returncode != 0:
                    print("  WARNING: nested `git submodule update --init --recursive` failed")
                    print("    " + (proc.stderr or proc.stdout or "").strip().replace("\n", "\n    "))
                    failures.append(f"{rel}: nested submodule update failed")
                    status = "UPDATED (nested failed)" if changed else "UP TO DATE (nested failed)"
                    rows.append((rel, branch_name, short(old), short(new), status))
                    print()
                    continue

            # --- verify no local files were corrupted and HEAD matches remote ---
            dirty_after = tracked_dirty(repo)
            head_after = git_out(repo, "rev-parse", "HEAD")
            problems = []
            if dirty_after:
                problems.append("tracked working tree not clean: " + "; ".join(dirty_after[:5]))
            if head_after != new:
                problems.append(f"HEAD {short(head_after)} != remote {short(new)}")

            if problems:
                print("  FAILED verification: " + "; ".join(problems))
                failures.append(f"{rel}: " + "; ".join(problems))
                rows.append((rel, branch_name, short(old), short(head_after), "FAILED (dirty)"))
            else:
                status = "UPDATED" if changed else "UP TO DATE"
                print(f"  ok {status}; tracked tree clean")
                rows.append((rel, branch_name, short(old), short(new), status))

        except (RuntimeError, OSError) as e:
            print(f"  FAILED: {e}")
            failures.append(f"{rel}: {e}")
            try:
                old = git_out(repo, "rev-parse", "HEAD")
            except RuntimeError:
                old = "-"
            rows.append((rel, "-", short(old), short(old), "FAILED"))

        print()

    # ---- summary table ----
    headers = ("SUBMODULE", "BRANCH", "OLD", "NEW", "STATUS")
    widths = [
        max(len(headers[i]), max((len(r[i]) for r in rows), default=0)) for i in range(5)
    ]

    def fmt_row(row: tuple[str, str, str, str, str]) -> str:
        return "  ".join(cell.ljust(widths[i]) for i, cell in enumerate(row))

    print("==== summary ====")
    print(fmt_row(headers))
    print("  ".join("-" * w for w in widths))
    for row in rows:
        print(fmt_row(row))
    print()

    if failures:
        print("issues:", file=sys.stderr)
        for f in failures:
            print(f"  - {f}", file=sys.stderr)
        print("\nNo submodule working tree was overwritten; fix the issues above and re-run.", file=sys.stderr)
        return 1

    if args.dry_run:
        print("dry-run complete; re-run without --dry-run to apply.")
        return 0

    print("done. Review `git status upstream` and commit updated gitlinks; `upstream/` working trees remain read-only.")
    return 0


if __name__ == "__main__":
    # Windows consoles can mangle UTF-8; keep output ASCII-safe but not fatal.
    try:
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")  # type: ignore[attr-defined]
        sys.stderr.reconfigure(encoding="utf-8", errors="replace")  # type: ignore[attr-defined]
    except Exception:
        pass
    sys.exit(main())
