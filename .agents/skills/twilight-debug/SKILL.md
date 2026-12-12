---
name: twilight-debug
description: Debug live TwilightMC desktop app via its localhost HTTP/HTTPS debug protocol and MCP-over-HTTPS endpoint. Use when diagnosing UI, IPC, launch, download, crash, or settings issues in a running TwilightMC dev instance.
---

# TwilightMC Debug Protocol Skill

## When to use

Use this skill when TwilightMC is running in **Developer Mode** and the user has enabled the debug HTTP/HTTPS endpoint and/or MCP endpoint in **Settings → Developer → Debug protocol**. It gives live, redacted diagnostics: health/state, trace events, logs, redacted instances, and redacted config.

Do **not** use it for normal source-only analysis when the app is not running. Do not expose or persist debug API keys in repo files, commit messages, or logs.

## Preconditions / safety

- Endpoints bind to `127.0.0.1` only (loopback). Never tunnel them publicly.
- Respect user-granted scopes. `401` (or MCP `-32001`) means missing/invalid API key; `403` means scope not granted or forbidden core/secret field; `-32003` is MCP scope denial.
- **Mandatory API Key for Privileged Scopes:** `write_settings`, `write_instances`, `write_servers`, and `control_gui` ALWAYS require a non-empty configured `debug_api_key` and valid `Authorization: Bearer <key>` / `X-Twilight-Debug-Key: <key>` header — even if `debug_require_api_key` is disabled for reads.
- **Forbidden Core & Secret Fields:** Even with `write_*` granted, core security/engine fields (`dev_mode`, `debug_*`, `accounts.json`, tokens/passwords, `curseforge_api_key`, `modrinth_token`, `pastebin_api_token`, `technic_api_key`, `Minecraft2Shell`, `Modgrade` malware blocks, Zip-Slip guards, raw `twilight-cas` store, shell execution) are strictly off-limits.
- API key is configured in app settings; pass it via env var:

```bash
export TWILIGHT_DEBUG_KEY="twdbg_..."
```

- Default ports: HTTP/HTTPS `28445`, MCP `28446` (user-configurable).
- TLS is enabled by default. The app generates a local self-signed cert at `<app-data>/debug-tls/cert.pem`. Show/copy path from Settings.

## HTTPS (default)

Use cert verification when possible:

```bash
curl --cacert "<CERT_PEM_PATH>" \
  -H "Authorization: Bearer $TWILIGHT_DEBUG_KEY" \
  "https://127.0.0.1:28445/health"
```

Loopback self-signed fallback (only if cert path unavailable):

```bash
curl -k -H "Authorization: Bearer $TWILIGHT_DEBUG_KEY" "https://127.0.0.1:28445/health"
```

## Plain HTTP fallback (only when user disabled TLS)

```bash
curl -H "Authorization: Bearer $TWILIGHT_DEBUG_KEY" "http://127.0.0.1:28445/health"
```

Only use when the user explicitly enabled plain HTTP mode; warn that loopback traffic is unencrypted.

## Endpoints and scopes

Required scope in parentheses. All `write_*` and `control_gui` calls default to disabled (`false`), require `dev_mode == true`, require a configured valid `debug_api_key`, and log redacted `[DEV WRITE]` / `[DEV GUI]` trace events.

| Endpoint | Scope | Purpose |
|---|---|---|
| `GET /health` | `read_state` | Liveness/service check |
| `GET /state` | `read_state` | Dev mode, endpoint config, cert path, granted scopes |
| `GET /events?since=<seq>&kind=<kind>&limit=<n>` | `read_events` | Incremental trace events |
| `GET /logs?tail=<n>` | `read_logs` | Recent trace events/tail |
| `GET /instances` | `read_instances` | Redacted instance metadata |
| `GET /config` | `read_config` | Redacted `settings.json` |
| `POST /settings` | `write_settings` | Update GUI-editable settings (appearance, locale, Java/memory/GC, folders/CAS, accessibility, crash prompt, Modgrade toggles, non-secret service URLs) |
| `POST /instances/{id}/settings` | `write_instances` | Rename instance & update per-instance settings (`InstanceSettings`: Java/memory/GC, JVM args, window, env vars, notes) |
| `POST /instances/{id}/content/toggle` | `write_instances` | Enable/disable an existing mod, resource pack, or shader pack |
| `POST /servers/{id}/settings` | `write_servers` | Rename server, update `server.properties`/`pumpkin.toml` GUI properties, startup memory/JVM args, auto-EULA, schedules, or enable/disable existing plugins/mods |
| `GET /gui/snapshot` | `control_gui` | Inspect active view/route, modal state, visible interactive elements (`data-debug-id`, `aria-label`, text, disabled), errors, and toasts (password inputs `[REDACTED]`) |
| `POST /gui/action` | `control_gui` | Execute a finite typed UI action (`snapshot`, `navigate`, `click`, `fill`, `press_key`); zero `eval()` / arbitrary JS, 10s bounded timeout |

Auth headers accepted: `Authorization: Bearer <key>` or `X-Twilight-Debug-Key: <key>`.

## MCP over HTTPS

MCP endpoint is **HTTPS-only** at `https://127.0.0.1:<mcp_port>/mcp`. It supports JSON-RPC 2.0 methods used by MCP clients:

- `initialize`, `notifications/initialized`
- `tools/list`, `tools/call`
- `resources/list`, `resources/read`
- `server/discover` (modern header/body compatible)

Tools (scope-gated):
- **Read:** `twilight_health`, `twilight_state`, `twilight_events`, `twilight_logs`, `twilight_instances`, `twilight_config`
- **Scoped Write:** `twilight_update_settings`, `twilight_update_instance_settings`, `twilight_toggle_instance_content`, `twilight_update_server_settings`
- **GUI Control:** `twilight_gui_snapshot`, `twilight_gui_navigate`, `twilight_gui_click`, `twilight_gui_fill`, `twilight_gui_press_key`

Example initialize:

```bash
curl --cacert "<CERT_PEM_PATH>" \
  -H "Authorization: Bearer $TWILIGHT_DEBUG_KEY" \
  -H "Content-Type: application/json" \
  -d '{"jsonrpc":"2.0","id":1,"method":"initialize","params":{"protocolVersion":"2025-11-25","capabilities":{},"clientInfo":{"name":"debug-agent","version":"1.0"}}}' \
  "https://127.0.0.1:28446/mcp"
```

## Live Bug Reproduction Workflow

1. **Check health/state**: call `GET /state` (or `twilight_state`) to confirm effective endpoints, TLS, cert path, and granted scopes (`write_*`, `control_gui`).
2. **Pull baseline events & GUI state**: call `GET /events?since=0&limit=200` (`twilight_events`) and `GET /gui/snapshot` (`twilight_gui_snapshot`) to inspect active route, modals, and visible controls.
3. **Drive UI reproducibly**:
   - Navigate with `twilight_gui_navigate` (e.g. `target: "settings:folders"` or `"instances"`).
   - Interact with `twilight_gui_click` (`debugId`, `selector`, `label`, or `text`) and `twilight_gui_fill` (`value`), or `twilight_gui_press_key` (`Escape` / `Enter`).
   - Re-run `twilight_gui_snapshot` to verify DOM changes, validation errors, and rendered toasts.
4. **Poll trace & logs incrementally**: `GET /events?since=<last_seq>`; inspect `ipc_ok`, `ipc_err`, `ui_error`, `launch_event`, `download`, `[DEV WRITE]`, and `[DEV GUI]` entries.
5. **Correlate with code**: map `source`/`summary` to Rust commands in `crates/twilight-ui/src/` and frontend callers in `crates/twilight-ui/ui/src/`.
6. **Fix minimally**; rerun quality gates and reproduce.
7. **Export trace** from Settings if needed for local evidence; keep redacted.

## Troubleshooting

- **401 Unauthorized**: missing/wrong key, or key required but not configured.
- **403 Forbidden / -32003**: scope not granted in Settings.
- **Connection refused**: endpoint disabled, dev mode off, wrong port, or app not running.
- **TLS cert error**: use app cert path via `--cacert`; fallback `-k` only on loopback for local debugging.
- **No events**: debug capture endpoint not enabled, or reproduction not performed after enabling.
