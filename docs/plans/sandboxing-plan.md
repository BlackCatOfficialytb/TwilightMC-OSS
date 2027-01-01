# Plan: Three-Layer Minecraft Instance Sandboxing

Status: planned, not implemented. This document defines the architecture,
threat model and licensing for optional Minecraft instance sandboxing. No
sandbox code is shipped in the current tree.

Reference material: [`upstream/pandora`](../../upstream/pandora)
(PandoraLauncher, MIT, read-only submodule) is studied for sandboxing and
credential-handling ideas only. **Zero code is copied from it**; `upstream/`
submodules are never modified, compiled or linked.

## Goals and threat model

TwilightMC launches third-party mods with the same user privileges as the
launcher today. A malicious or compromised mod can read the user's home
directory, browser profiles, SSH keys, launcher tokens, other instances and
the network. The sandbox is **defense in depth**, not an anti-cheat and not an
offensive trap for consenting users:

| Threat | Mitigation layer |
| --- | --- |
| Mod reads host credentials / files outside its instance | Layer 1: OS sandbox (filesystem, device, IPC restrictions) |
| Mod probes fake credentials or tries to exfiltrate them | Layer 2: Deception-Based Dynamic Sandbox (canary + sinkhole + local alerts) |
| Mod reads the real Minecraft access token from args/memory | Layer 3: OS Keyring + Session Token Proxy + log redaction |
| Kernel/OS sandbox escape | Out of scope; report vulnerabilities upstream |
| Server-side anti-cheat detection | Out of scope; the sandbox never touches game traffic semantics |

Design constraints:

- **User control:** once stable, sandboxing is enabled by default with an
  explicit per-instance disable toggle (matching the existing TODO wording);
  the deception layer is experimental and opt-in.
- **No data exfiltration:** all telemetry stays local. The sinkhole never
  forwards decoy credentials or captured payloads anywhere.
- **No interference:** a sandboxed instance must still launch, render, play
  multiplayer (through the session proxy) and access only its own instance
  directory, Java runtime, shared libraries/assets and required OS devices.
- **Fail closed for real credentials, fail open with a clear warning for
  unsupported OS setups** (user is told the sandbox is unavailable and can
  choose to launch unsandboxed).

## Layer 1 — Passive OS Sandboxing

Passive process isolation around the Minecraft JVM, implemented in the
launcher and enabled per instance (disable toggle in Settings → Instances).
The launcher itself stays unsandboxed so it can manage files and accounts.

### Linux

- `bubblewrap` (`bwrap`) user namespace with a minimal read-only `/usr`,
  `/lib`, `/lib64`, `/etc` subset and private `/tmp`.
- Bind-mount only:
  - the instance directory read-write (`minecraft/`, logs, saves, options);
  - the selected Java runtime read-only;
  - shared asset/library caches read-only where known safe;
  - required devices (`/dev/dri`, `/dev/nvidia*`, `/dev/shm` with size cap,
    `/dev/snd`, X11/Wayland/PulseAudio sockets) via explicit allowlist.
- `--unshare-all` except what the session proxy needs; expose only loopback
  for the session proxy and optional multiplayer proxy. Hide the host home,
  keyrings, session bus secrets, SSH agent and other instances.
- Fallback: `landlock` + seccomp profile when user namespaces are disabled;
  if neither is available, report sandbox unavailable instead of silently
  running unsandboxed.

### Windows

- AppContainer or Restricted Token / low-integrity token for the JVM child
  process, plus a Job Object for resource limits (process count, memory,
  breakaway disabled).
- ACL grants only for the instance directory, Java runtime, shared caches and
  required system paths; `twilight-cas` hardlink/junction handling must grant
  access to the target blob path when an instance file is CAS-linked and
  revoke it when the instance is removed.
- No inherited handles to launcher secrets; credential storage lives outside
  the instance tree and is never granted to the AppContainer SID.
- Network isolation for the JVM uses Windows Filtering Platform rules or a
  loopback-only proxy path; outbound multiplayer goes through the launcher's
  session/network proxy where enabled.

### macOS

- `sandbox-exec` (Seatbelt) profile restricting file read/write to the
  instance directory, Java runtime, shared caches and required system
  frameworks; deny `file-read*` on the user home except explicitly granted
  subpaths; deny mach-lookup services unrelated to graphics/audio.
- Network rules permit loopback to the session proxy and game connections;
  optional network-deny mode for single-player with an explicit warning.
- Re-evaluate when Apple replaces `sandbox-exec`; keep the profile policy in a
  platform-neutral module.

### Shared policy model

```text
SandboxPolicy {
  instance_id,
  writable_paths,          // instance dir, logs, saves
  read_only_paths,         // Java, libraries, assets, CAS blobs
  device_allowlist,        // GPU, audio, display, input
  exposed_ports,           // loopback session proxy (+ multiplayer proxy)
  deny_host_paths,         // home, browser profiles, ~/.ssh, keyring dirs
  disabled: bool,          // explicit user opt-out
}
```

Tests: platform-free policy compilation tests plus integration tests guarded
behind OS availability (bwrap/sandbox-exec present, Windows AppContainer API)
that verify a child process cannot read a planted host-side secret file and
can still write its instance directory.

## Layer 2 — Deception-Based Dynamic Sandbox (`twilightmc-sandbox`, MPL-2.0)

A standalone crate (and only that crate) licensed **MPL-2.0**. It is a
defense-in-depth and detection layer that runs *inside* the Layer 1 OS sandbox
view. Its goal is to make credential probing and exfiltration attempts
observable and harmless instead of succeeding silently.

### 2.1 Honeytokens and fake credentials

- Per-launch, per-instance **canary strings** generated with the OS CSPRNG and
  deterministic fake formats that look plausible to credential scrapers:
  - fake `.env` / JSON / YAML config secrets;
  - decoy `~/.aws/credentials`, `~/.config/gh/hosts.yml`, `~/.npmrc`;
  - decoy SSH private key / `id_ed25519` (never a real key);
  - fake launcher session files, fake Microsoft/Mojang refresh tokens and a
    fake Minecraft access token with the same JWT-shaped layout;
  - decoy browser cookie/login SQLite facades;
  - decoy OS keyring entries exposed only through a virtualized view.
- Every decoy carries a unique canary ID. Fake credentials are syntactically
  valid-looking but **inert**: generated locally, never registered with any
  real service, never valid against any real endpoint, and never written to
  the real home directory or real keyring.
- Access is observed with OS file-access hooks (Linux inotify/fanotify,
  Windows ReadDirectoryChangesW/USN or minifilter-free polling watch,
  macOS FSEvents) and lazily resolved decoy files (FUSE/ProjFS/virtual
  overlay in a later phase; Phase 1 uses a per-launch read-only decoy home
  bind-mounted over the view).

### 2.2 Synthetic filesystem markers

- A generated decoy directory tree (for example `~/.ssh`, `~/.aws`, browser
  profile folders, other launcher configs) is mounted into the sandbox view
  in place of the real host directories. All entries are synthetic: marker
  files, decoy configs and canary-tagged files.
- Marker files have stable names and canary content (JSON/plain text) so
  accidental or malicious reads are attributable to one instance and one
  launch session. Writes to decoy paths are captured in an in-memory overlay
  (or a discardable temp overlay) and never touch the host.
- Optional **marker tripwires**: decoy symlinks/pointers referencing other
  synthetic locations to map what a malicious mod is searching for. No real
  paths are ever linked.
- All decoy content is destroyed at instance exit; the launcher keeps only
  redacted event metadata (canary ID, accessing PID/process name, relative
  decoy path, timestamp).

### 2.3 Outbound network sinkhole and logging

- A local loopback DNS/HTTP(S) sinkhole for decoy-only destinations:
  - decoy domains (canary subdomains) resolve to `127.0.0.1`;
  - loopback HTTP proxy intercepts requests to decoy endpoints and common
    exfiltration shapes (Discord webhook paths, pastebin/form endpoints,
    analytics beacons) **only when they contain a canary token**;
  - TLS: the sinkhole terminates with a per-launch generated local CA
    delivered only to the sandboxed JVM truststore, or falls back to logging
    SNI/hostname + byte counts and DNS queries when interception is not
    possible; it never forwards decoy traffic to the real internet.
- Captured requests are parsed locally: method, host, path (query strings
  containing canary tokens redacted except for the canary ID), body size and
  a short redacted snippet. Event metadata feeds the local Security report
  and can surface a non-blocking warning in the UI ("A mod tried to read a
  decoy credential and contact an external host").
- No captured data leaves the machine by default. Any future opt-in report
  must require explicit user confirmation and exclude raw bodies and secrets.

### 2.4 Crate architecture (planned)

```text
twilightmc-sandbox
├── policy      // DecoyPlan, SandboxSessionConfig, license: MPL-2.0
├── tokens      // CSPRNG canary generation, inert credential formats
├── decoys      // synthetic filesystem tree + synthetic marker manifests
├── watch       // file-access event adapters (Linux/Windows/macOS)
├── sinkhole    // loopback DNS + HTTP(S) server, canary detection, redaction
├── telemetry   // local-only event log + UI-agnostic SecurityEvent stream
└── adapters    // optional integration helpers (never depends on tauri)
```

- Pure Rust library with no Tauri dependency; `twilight-ui` integrates it
  behind a command/event bridge.
- Unit tests: canary uniqueness/entropy, inert-token format validation, no
  real host path writes, synthetic tree generation, sinkhole capture and
  redaction, no outbound forwarding (hermetic loopback tests only).
- Phase 1 ships decoy tree + watching + local alert UI; phase 2 adds
  virtualized overlay and TLS interception; each phase is opt-in.

### 2.5 Non-goals and safety

- Not an offensive "honeypot" against other users or servers; no reverse
  hacking, no attacking back, no real credentials or real exfiltration
  endpoints involved.
- Never blocks legitimate mod downloads or game traffic; only decoy traffic
  is sinkholed.
- Clearly labeled "Deception Sandbox (experimental)" in Settings; disabling
  it returns to the Layer 1 sandbox alone.

## Layer 3 — Credential Isolation and Session Token Proxy

Complements the two sandbox layers (existing TODO item):

- **OS Keyring:** store Microsoft and CurseForge tokens in the OS keyring
  (`keyring` crate: Windows Credential Manager / macOS Keychain / Linux
  Secret Service) instead of plaintext files; automatic redaction of tokens
  in game logs and console output remains mandatory.
- **Session Token Proxy (Fake Access Token):** pass a dummy access token to
  the sandboxed JVM and swap in the real Mojang/Ely.by session inside a local
  loopback proxy only when the game connects to authentication/multiplayer
  endpoints. Malicious mods cannot recover real session credentials from JVM
  arguments or process memory.
- The proxy binds loopback only, enforces an allowlist of official auth/
  session endpoints, never logs tokens, and is required for online play when
  Layer 1 network isolation is active.

## License tiers

| Component | License | Scope |
| --- | --- | --- |
| Core libraries (`twilight-manifest`, `twilight-downloader`, `twilight-launch`, `twilight-auth`, `twilight-horizon`, `twilight-cas`, `twilightmc-pack`, `twilightmc-packwiz`, etc.) | `Apache-2.0` | Existing crates; unchanged |
| Application crates (`twilight-ui`, `twilight-cli`, engine binaries) | `AGPL-3.0-or-later` | Existing crates; unchanged |
| Planned `twilightmc-sandbox` (Layer 2) | `MPL-2.0` | Only this standalone crate; file-level copyleft so sandbox improvements stay open while remaining compatible with the existing tiers |
| `upstream/pandora` snapshot | `MIT` | Read-only reference submodule; zero code copied, not compiled/linked/shipped |

No existing crate is relicensed. The `MPL-2.0` license applies strictly to
the future `twilightmc-sandbox` crate and files created in it; it does not
alter the `Apache-2.0` / `AGPL-3.0-or-later` split elsewhere. Any code moved
between tiers requires explicit maintainer review and updated `CREDITS.md` /
license notices.
