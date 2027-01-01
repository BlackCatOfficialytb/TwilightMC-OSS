// Prevents an extra console window on Windows in release builds.
#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]

mod accounts;
mod atlauncher;
mod cas;
mod components;
mod content_updates;
mod crash_report;
mod curseforge;
mod debug_protocol;
mod devmode;
mod downloads;
mod export;
mod ftb;
mod horizon;
mod icon_fetch;
mod import;
mod instance;
mod instances;
mod java;
mod launch;
pub mod malware_detector;
pub mod modgrade;
mod modpack;
mod modrinth;
mod modrinth_proj_check;
mod mods;
mod net;
mod oneclient;
mod pastebin;
mod prefs;
mod provenance;
mod scrubber;
mod serde_id;
mod servers;
mod shortcut;
mod storage;
mod tasks;
mod technic;
mod twpack;
mod update;
mod versions;
mod worlds;

// Single source of truth for the header badge; falls out of the workspace
// version and auto-bumps with the milestone train.
use tauri::Manager;
#[tauri::command]
fn get_version() -> &'static str {
    env!("CARGO_PKG_VERSION")
}

/// Dynamic build-time release identity (channel, tag, label, badge, commit).
#[tauri::command]
fn get_build_info() -> twilight_launch::BuildInfo {
    twilight_launch::BuildInfo::current()
}

/// Opens the WebView inspector. The UI only exposes this while App Developer
/// Mode is on; the Tauri `devtools` feature must be enabled for the binary.
#[tauri::command]
async fn open_devtools(app: tauri::AppHandle, window: tauri::WebviewWindow) -> Result<(), String> {
    let settings_path = crate::accounts::settings_path(&app).await?;
    if !crate::accounts::load_settings(&settings_path)
        .await
        .dev_mode
    {
        return Err("Developer Mode is not enabled".to_owned());
    }
    window.open_devtools();
    Ok(())
}

/// Injects a one-time webview keyboard listener for F12 / Ctrl+Shift+I /
/// Cmd+Option+I. It invokes `open_devtools` only after checking the persisted
/// setting, so a normal user never gets a debug shortcut.
fn install_devtools_shortcut() -> tauri::Builder<tauri::Wry> {
    tauri::Builder::default().on_page_load(|webview, _payload| {
        let script = r#"
          (() => {
            if (window.__twilightDevShortcut) return;
            window.__twilightDevShortcut = true;
            window.addEventListener('keydown', async (e) => {
              const chord = e.key === 'F12' ||
                ((e.ctrlKey || e.metaKey) && e.shiftKey && (e.key === 'i' || e.key === 'I')) ||
                ((e.metaKey || e.ctrlKey) && e.altKey && (e.key === 'i' || e.key === 'I'));
              if (!chord) return;
              try {
                const prefs = await window.__TAURI__.core.invoke('get_dev_settings');
                if (!prefs.devMode) return;
                e.preventDefault();
                await window.__TAURI__.core.invoke('open_devtools');
              } catch (_) { /* plain web build */ }
            });
          })();
        "#;
        let _ = webview.eval(script);
    })
}

/// Reveals a filesystem path in the platform file browser.
#[tauri::command]
fn open_path(path: String) -> Result<(), String> {
    spawn_open(&path)
}

/// Normalizes a Windows path for the `explorer` single-argument invocation:
/// the `\\?\` verbatim prefix is stripped, forward slashes become
/// backslashes, and when the path exists it is resolved to its canonical
/// real path (again without the verbatim prefix). Non-existent paths keep
/// the normalized form.
#[cfg(windows)]
pub(crate) fn normalize_windows_path(path: &str) -> String {
    let trimmed = path.trim();
    // Strip the Win32-verbatim prefix, including the UNC form
    // (`\\?\UNC\server\share` -> `\\server\share`).
    let without_verbatim = if let Some(rest) = trimmed.strip_prefix(r"\\?\") {
        if let Some(rest) = rest.strip_prefix("UNC\\") {
            format!(r"\\{rest}")
        } else {
            rest.to_owned()
        }
    } else {
        trimmed.to_owned()
    };
    // Convert forward slashes to backslashes.
    let normalized = without_verbatim.replace('/', "\\");
    // Existence check: resolve to the canonical real path when it exists.
    if let Ok(canonical) = std::fs::canonicalize(&normalized) {
        let text = canonical.to_string_lossy();
        if let Some(rest) = text.strip_prefix(r"\\?\") {
            return rest.to_string();
        }
        return text.into_owned();
    }
    normalized
}

/// Spawns the platform opener for a local path (folder or file); shared by
/// the file-browser command. Never used for URLs — see [`open_url`].
pub(crate) fn spawn_open(target: &str) -> Result<(), String> {
    // Windows: normalize the target (strip the `\\?\` verbatim prefix,
    // convert `/` to `\`, resolve an existing path to its canonical real
    // path) so the opener receives the real directory as a single argument.
    #[cfg(windows)]
    let target = normalize_windows_path(target);
    #[cfg(not(windows))]
    let target = target.to_owned();
    #[cfg(windows)]
    let mut cmd = {
        use std::os::windows::process::CommandExt as _;
        let mut c = std::process::Command::new("explorer");
        c.arg(target);
        c.creation_flags(0x0800_0000); // CREATE_NO_WINDOW
        c
    };
    #[cfg(target_os = "macos")]
    let mut cmd = {
        let mut c = std::process::Command::new("open");
        c.arg(target);
        c
    };
    #[cfg(all(unix, not(target_os = "macos")))]
    let mut cmd = {
        let mut c = std::process::Command::new("xdg-open");
        c.arg(target);
        c
    };
    cmd.spawn().map_err(|e| e.to_string())?;
    Ok(())
}

/// Validates an absolute http(s) URL before it may reach the OS opener.
/// Anything else is rejected: local paths go through [`spawn_open`], and
/// foreign schemes (`file:`, `ftp:`, `javascript:`…) must never be handed
/// to a shell.
pub(crate) fn validate_http_url(url: &str) -> Result<(), String> {
    let url = url.trim();
    if url.is_empty() {
        return Err("empty URL".into());
    }
    if !(url.starts_with("https://") || url.starts_with("http://")) {
        // Static message (P3-22): never echo a caller URL (it may carry
        // credentials/query secrets) into errors or logs.
        return Err("not an http(s) URL".into());
    }
    if url.chars().any(|c| c.is_whitespace() || c.is_control()) {
        return Err("URL contains whitespace or control characters".into());
    }
    Ok(())
}

/// The PowerShell argument vector that opens `url` in the default browser.
/// A single-quoted `-Command` payload keeps `&` and `?` query parameters
/// literal (no `cmd` mangling), with `'` doubled per PowerShell quoting.
/// Windows-only: non-Windows runners open URLs through `open`/`xdg-open`.
#[cfg(windows)]
pub(crate) fn powershell_start_process_args(url: &str) -> Vec<String> {
    let escaped = url.replace('\'', "''");
    vec![
        "-NoProfile".to_owned(),
        "-NonInteractive".to_owned(),
        "-Command".to_owned(),
        format!("Start-Process '{escaped}'"),
    ]
}

/// Opens an http(s) URL in the user's default web browser. Deliberately
/// separate from [`spawn_open`]: handing an OAuth2 URL (which carries `?`
/// and `&` query parameters) to a file/folder opener such as `explorer`
/// makes Windows fall back to File Explorer instead of the browser.
#[tauri::command]
fn open_external_url(url: String) -> Result<(), String> {
    open_url(&url)
}

/// [`open_external_url`] core, isolated from tauri for reuse and tests.
pub(crate) fn open_url(url: &str) -> Result<(), String> {
    // trim once, up front: the trimmed form is both what gets validated and
    // what reaches the OS, so stray newlines can never ride along into the
    // shell payload
    let url = url.trim();
    validate_http_url(url)?;
    #[cfg(windows)]
    {
        use std::os::windows::process::CommandExt as _;
        let mut cmd = std::process::Command::new("powershell");
        cmd.args(powershell_start_process_args(url));
        cmd.creation_flags(0x0800_0000); // CREATE_NO_WINDOW
        cmd.spawn().map_err(|e| e.to_string())?;
    }
    #[cfg(target_os = "macos")]
    {
        std::process::Command::new("open")
            .arg(url)
            .spawn()
            .map_err(|e| e.to_string())?;
    }
    #[cfg(all(unix, not(target_os = "macos")))]
    {
        std::process::Command::new("xdg-open")
            .arg(url)
            .spawn()
            .map_err(|e| e.to_string())?;
    }
    Ok(())
}

/// Decides whether the WebKitGTK DMABUF renderer must be turned off.
///
/// KDE Plasma on Wayland composites the webview through DMABUF, and that path
/// often presents a blank or flickering window. The launcher therefore falls
/// back to the simpler renderer, but only on a Wayland session with a KDE
/// desktop, and never when the user already set the variable themselves.
#[cfg_attr(not(target_os = "linux"), allow(dead_code))]
fn should_disable_webkit_dmabuf(
    session_type: Option<&str>,
    wayland_display: Option<&str>,
    current_desktop: Option<&str>,
    existing_override: Option<&str>,
) -> bool {
    if existing_override.is_some() {
        return false;
    }
    let on_wayland = session_type.is_some_and(|value| value.eq_ignore_ascii_case("wayland"))
        || wayland_display.is_some();
    let on_kde = current_desktop.is_some_and(|value| {
        let value = value.to_ascii_lowercase();
        value.contains("kde") || value.contains("plasma")
    });
    on_wayland && on_kde
}

/// Sets `WEBKIT_DISABLE_DMABUF_RENDERER=1` for a KDE Wayland session.
///
/// Must run before Tokio or Tauri spawn any worker thread, so the process-wide
/// environment is still owned by one thread.
#[cfg(target_os = "linux")]
fn apply_webkit_dmabuf_workaround() {
    let session_type = std::env::var("XDG_SESSION_TYPE").ok();
    let wayland_display = std::env::var("WAYLAND_DISPLAY").ok();
    let current_desktop = std::env::var("XDG_CURRENT_DESKTOP").ok();
    let existing_override = std::env::var("WEBKIT_DISABLE_DMABUF_RENDERER").ok();
    if should_disable_webkit_dmabuf(
        session_type.as_deref(),
        wayland_display.as_deref(),
        current_desktop.as_deref(),
        existing_override.as_deref(),
    ) {
        // SAFETY: called single-threaded at the start of main before Tokio or
        // Tauri spawn threads, so no other thread can touch the environment.
        unsafe { std::env::set_var("WEBKIT_DISABLE_DMABUF_RENDERER", "1") };
    }
}

fn main() {
    // KDE Wayland needs the plain WebKit renderer; set this before any
    // worker thread starts (see `apply_webkit_dmabuf_workaround`).
    #[cfg(target_os = "linux")]
    apply_webkit_dmabuf_workaround();

    // Both reqwest and tokio-rustls are in this binary. Pin the process-wide
    // provider explicitly: the dependency tree now enables only `ring`, and
    // this keeps TLS working even if a future transitive crate adds aws-lc-rs.
    let _ = rustls::crypto::ring::default_provider().install_default();

    // Desktop-shortcut boot: `--launch <id>` / `--launch=<id>` decides the
    // auto-launch target before Tauri takes over the event loop.
    shortcut::init_startup_launch(&std::env::args().collect::<Vec<_>>());

    let result = install_devtools_shortcut()
        .manage(debug_protocol::DebugTrace::default())
        .manage(debug_protocol::DebugServer::default())
        .manage(debug_protocol::GuiActionState::default())
        .manage(tasks::TaskRegistry::default())
        .setup(|app| {
            // dynamic window title from build-time release identity
            let build_info = twilight_launch::BuildInfo::current();
            for window in app.webview_windows().values() {
                let _ = window.set_title(&build_info.window_title);
            }
            let handle = app.handle().clone();
            let task_registry = app.state::<tasks::TaskRegistry>().inner().clone();
            tasks::attach_app_events(&task_registry, handle.clone());
            tauri::async_runtime::spawn(async move {
                // apply configured custom User-Agent override process-wide
                let settings = crate::accounts::load_settings(
                    &crate::accounts::settings_path(&handle)
                        .await
                        .unwrap_or_default(),
                )
                .await;
                crate::prefs::apply_user_agent_override(settings.user_agent.clone());
                // Asset protocol is scoped to app-data roots in tauri.conf
                // (P2-6); resolved library roots that live elsewhere (custom
                // instances/shared dirs, adopted Prism stores) are allowed
                // explicitly at runtime.
                {
                    let scope = handle.asset_protocol_scope();
                    let mut roots: Vec<std::path::PathBuf> = Vec::new();
                    if let Ok(root) = crate::instances::instances_root(&handle).await {
                        roots.push(root);
                    }
                    if let Ok(root) = crate::storage::shared_root(&handle).await {
                        roots.push(root);
                    }
                    for configured in [
                        settings.instances_dir.as_deref(),
                        settings.shared_dir.as_deref(),
                        settings.servers_dir.as_deref(),
                        settings.versions_dir.as_deref(),
                        settings.mods_dir.as_deref(),
                        settings.icons_dir.as_deref(),
                        settings.skins_dir.as_deref(),
                        settings.downloads_dir.as_deref(),
                    ]
                    .into_iter()
                    .flatten()
                    .map(str::trim)
                    .filter(|s| !s.is_empty())
                    {
                        roots.push(std::path::PathBuf::from(configured));
                    }
                    for root in roots {
                        if root.is_dir() {
                            let _ = scope.allow_directory(&root, true);
                        } else if root.is_file() {
                            let _ = scope.allow_file(&root);
                        }
                    }
                }
                twilight_modloader::set_meta_base_override(settings.meta_base_url.clone());
                twilight_modloader::set_legacy_fml_libraries_base_override(
                    settings.legacy_fml_libraries_base_url.clone(),
                );
                twilight_modloader::set_liteloader_mirror_override(
                    settings.liteloader_mirror_url.clone(),
                );
                debug_protocol::sync_server(&handle).await;
            });
            Ok(())
        })
        .plugin(tauri_plugin_dialog::init())
        // Normal window close must exit cleanly (code 0), not a -1/0xffffffff
        // runtime teardown. Tauri otherwise returns before `main` can reset.
        .on_window_event(|window, event| {
            if matches!(event, tauri::WindowEvent::CloseRequested { .. }) {
                // graceful shutdown: stop the event loop with exit code 0
                window.app_handle().exit(0);
            }
        })
        .invoke_handler(tauri::generate_handler![
            get_version,
            get_build_info,
            open_devtools,
            open_path,
            open_external_url,
            accounts::get_accounts,
            accounts::refresh_elyby_account,
            accounts::add_offline_account,
            accounts::remove_account,
            accounts::set_active_account,
            accounts::get_active_account,
            accounts::offline_uuid,
            accounts::add_custom_yggdrasil_account,
            accounts::add_elyby_account,
            accounts::start_elyby_device_code,
            accounts::poll_elyby_device_code,
            accounts::elyby_browser_login,
            accounts::proxy_skin_png,
            accounts::start_microsoft_device_code,
            accounts::poll_microsoft_device_code,
            accounts::refresh_microsoft_account,
            accounts::set_account_textures,
            java::discover_java_installations,
            java::list_java,
            java::probe_java_path,
            java::download_java_runtime,
            java::download_adoptium_java,
            versions::fetch_vanilla_versions,
            versions::fetch_loader_versions,
            servers::list_servers,
            servers::open_server_folder,
            servers::create_server,
            servers::delete_server,
            servers::start_server,
            servers::stop_server,
            servers::kill_server,
            servers::kill_orphaned_server,
            servers::set_connect_enabled,
            servers::remove_connect,
            servers::restart_server,
            servers::send_server_command,
            servers::get_server_properties,
            servers::update_server_properties,
            servers::install_authme,
            servers::install_connect,
            servers::get_connect_status,
            servers::fetch_server_versions,
            servers::get_cpu_target,
            servers::get_server_metrics,
            servers::list_server_files,
            servers::read_server_text_file,
            servers::write_server_text_file,
            servers::create_server_dir,
            servers::delete_server_entry,
            servers::rename_server_entry,
            servers::upload_server_files,
            servers::archive_server_entries,
            servers::set_server_startup,
            servers::list_server_backups,
            servers::open_server_backup,
            servers::download_server_backup,
            servers::list_server_snapshots,
            servers::create_server_snapshot,
            servers::restore_server_snapshot,
            servers::delete_server_snapshot,
            servers::server_snapshot_diff,
            servers::get_server_software,
            servers::list_server_software_versions,
            servers::set_server_software,
            servers::list_server_plugins,
            servers::set_server_plugin_enabled,
            servers::delete_server_plugin,
            servers::add_server_plugin,
            servers::search_server_plugins_modrinth,
            servers::install_server_plugin_modrinth,
            servers::create_server_backup,
            servers::restore_server_backup,
            servers::delete_server_backup,
            servers::list_server_schedules,
            servers::upsert_server_schedule,
            servers::delete_server_schedule,
            servers::run_server_schedule,
            servers::list_server_activity,
            servers::list_server_content,
            servers::toggle_server_content,
            servers::rename_server,
            servers::set_server_auto_eula,
            modrinth::search_modrinth_mods,
            modrinth::install_modrinth_modpack,
            modrinth::install_modrinth_mod,
            modrinth::install_mod_with_deps,
            modrinth::download_modrinth_pack,
            modrinth::suggest_accessibility_mods,
            modrinth::preview_mod_download_queue,
            modrinth::get_modrinth_project_details,
            modrinth::install_modrinth_batch,
            modrinth::install_cleanroom_core_mods,
            curseforge::search_curseforge_mods,
            curseforge::install_curseforge_mod,
            curseforge::install_curseforge_pack,
            worlds::list_instance_worlds,
            worlds::backup_instance_world,
            worlds::list_world_backups,
            worlds::restore_world_backup,
            launch::launch_instance,
            launch::kill_instance,
            launch::get_raw_launch_command,
            instances::get_instances,
            instances::create_instance,
            instances::duplicate_instance,
            instances::rename_instance,
            instances::set_instance_icon,
            instances::set_instance_icon_key,
            instances::set_instance_mod_loader,
            instances::get_instance_settings,
            instances::set_instance_settings,
            instances::reset_instance_settings,
            components::list_instance_components,
            components::reload_instance_components,
            components::list_component_loaders,
            components::set_instance_component_enabled,
            components::move_instance_component,
            components::remove_instance_component,
            components::set_instance_component_version,
            components::add_instance_component,
            components::install_instance_loader,
            components::customize_instance_component,
            components::revert_instance_component,
            components::read_instance_component_patch,
            components::write_instance_component_patch,
            components::add_instance_empty_component,
            components::add_instance_jarmod,
            components::list_component_versions,
            components::download_instance_components,
            instance::scan_instances,
            instance::set_instance_group,
            instances::delete_instance,
            instances::list_screenshots,
            instances::delete_screenshot,
            instances::read_instance_screenshot,
            instances::list_logs,
            instances::read_instance_log,
            instances::open_instance_game_folder,
            instances::instance_game_path,
            shortcut::create_desktop_shortcut,
            shortcut::get_startup_launch,
            export::export_instance_zip,
            export::export_instance_mrpack,
            twpack::export_instance_twpack,
            twpack::export_instance_packwiz,
            twpack::check_sevenz_cli,
            twpack::list_instance_override_paths,
            twpack::inspect_twpack,
            twpack::install_twpack,
            mods::list_instance_mods,
            mods::toggle_mod,
            mods::delete_mod,
            mods::import_mod,
            mods::list_instance_packs,
            mods::delete_pack,
            mods::import_pack,
            modpack::inspect_modpack,
            modpack::install_mrpack,
            modpack::install_modpack,
            modpack::import_curseforge_pack,
            modpack::scan_downloads_and_install_tauri,
            modgrade::modgrade_malware_feed,
            modgrade::modgrade_check_installed,
            modgrade::modgrade_projects,
            malware_detector::security_check_file,
            malware_detector::security_check_files,
            malware_detector::security_check_folder,
            malware_detector::security_check_modpack,
            malware_detector::modgrade_project_lookup_items,
            malware_detector::modgrade_project_lookup_folder,
            oneclient::list_oneclient_versions,
            oneclient::install_oneclient_instance,
            import::inspect_instance_import,
            import::import_instance_archive,
            tasks::list_tasks,
            tasks::cancel_task,
            tasks::retry_failed_task,
            tasks::clear_completed_tasks,
            tasks::get_background_tasks_corner,
            tasks::set_background_tasks_corner,
            prefs::get_dev_settings,
            prefs::set_dev_settings,
            debug_protocol::get_debug_protocol_config,
            debug_protocol::set_debug_protocol_config,
            debug_protocol::generate_debug_api_key,
            debug_protocol::clear_debug_api_key,
            debug_protocol::list_debug_trace,
            debug_protocol::export_debug_trace,
            debug_protocol::report_ui_error,
            debug_protocol::submit_debug_gui_result,
            prefs::get_raw_config_json,
            prefs::get_dev_diagnostics,
            devmode::list_dev_launch_records,
            devmode::clear_dev_launch_records,
            prefs::get_java_prefs,
            prefs::set_java_prefs,
            prefs::add_custom_java,
            prefs::remove_custom_java,
            prefs::apply_java_runtime,
            prefs::get_theme_config,
            prefs::set_theme_config,
            prefs::get_mode_config,
            prefs::set_mode_config,
            prefs::get_accessibility_config,
            prefs::set_accessibility_config,
            prefs::get_gc_prefs,
            prefs::set_gc_prefs,
            prefs::get_profiler_prefs,
            prefs::set_profiler_prefs,
            prefs::set_launch_profiler,
            prefs::get_curseforge_api_key,
            prefs::set_curseforge_api_key,
            technic::search_technic,
            technic::discover_technic,
            technic::get_technic_pack,
            technic::get_technic_versions,
            technic::install_technic_pack,
            atlauncher::discover_atlauncher,
            atlauncher::get_atlauncher_pack,
            atlauncher::install_atlauncher_pack,
            ftb::discover_ftb,
            ftb::search_ftb,
            ftb::get_ftb_pack,
            ftb::install_ftb_pack,
            pastebin::upload_to_pastebin,
            curseforge::search_curseforge_modpacks,
            curseforge::search_curseforge_worlds,
            curseforge::list_curseforge_files,
            curseforge::install_curseforge_modpack,
            curseforge::install_curseforge_world,
            prefs::get_services_settings,
            prefs::set_services_settings,
            prefs::set_modrinth_token,
            prefs::set_technic_api_key,
            prefs::set_pastebin_api_token,
            prefs::get_locale_config,
            prefs::set_locale_config,
            prefs::get_curseforge_enabled,
            prefs::set_curseforge_enabled,
            prefs::get_modgrade_settings,
            prefs::set_modgrade_malware_feed_enabled,
            prefs::set_modgrade_live_lookup_enabled,
            prefs::set_modrinth_hash_check_enabled,
            prefs::get_update_channel,
            prefs::set_update_channel,
            prefs::get_crash_report_config,
            prefs::set_crash_report_config,
            crash_report::prepare_crash_report,
            crash_report::send_crash_report,
            update::check_for_updates,
            update::get_update_prefs,
            update::set_auto_check_updates,
            update::dismiss_update_banner,
            update::auto_check_for_updates,
            prefs::get_horizon_prefs,
            prefs::set_horizon_prefs,
            prefs::set_horizon_sdk_base,
            horizon::detect_horizon,
            horizon::list_horizon_releases,
            horizon::fetch_horizon_releases,
            horizon::install_horizon_release,
            prefs::get_cas_stats,
            prefs::set_cas_links,
            prefs::set_auto_deduplicate_cas,
            prefs::run_cas_deduplicate,
            prefs::run_cas_gc,
            cas::link_shared_folder,
            cas::unlink_shared_folder,
            cas::materialize_instance_mods,
            content_updates::check_content_updates,
            content_updates::apply_content_updates,
            storage::get_storage,
            storage::set_folder_dir,
            storage::set_instances_source,
            storage::clean_staging
        ])
        .run(tauri::generate_context!());
    if let Err(err) = result {
        eprintln!("TwilightMC UI failed to start: {err}");
        std::process::exit(1);
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn webkit_dmabuf_workaround_targets_kde_wayland_only() {
        // KDE Plasma on Wayland: the DMABUF renderer is turned off.
        assert!(should_disable_webkit_dmabuf(
            Some("wayland"),
            None,
            Some("KDE"),
            None
        ));
        assert!(should_disable_webkit_dmabuf(
            None,
            Some("wayland-0"),
            Some("plasma"),
            None
        ));
        // GNOME on Wayland keeps the DMABUF renderer.
        assert!(!should_disable_webkit_dmabuf(
            Some("wayland"),
            Some("wayland-0"),
            Some("GNOME"),
            None
        ));
        // KDE on X11 keeps it too.
        assert!(!should_disable_webkit_dmabuf(
            Some("x11"),
            None,
            Some("KDE"),
            None
        ));
        // An explicit user value always wins, whatever it is.
        assert!(!should_disable_webkit_dmabuf(
            Some("wayland"),
            None,
            Some("KDE"),
            Some("0")
        ));
        assert!(!should_disable_webkit_dmabuf(
            Some("wayland"),
            Some("wayland-0"),
            Some("plasma"),
            Some("1")
        ));
        // A Wayland session without a KDE desktop is left alone.
        assert!(!should_disable_webkit_dmabuf(None, None, Some("KDE"), None));
    }

    #[test]
    fn version_sources_match_the_crate_version() {
        let version = env!("CARGO_PKG_VERSION");
        // The header badge, About page and console identity line all read this
        // command; keep every packaged manifest on the same milestone.
        assert_eq!(get_version(), version);

        let tauri: serde_json::Value =
            serde_json::from_str(include_str!("../tauri.conf.json")).expect("tauri.conf.json");
        assert_eq!(tauri["version"], version);

        let package: serde_json::Value =
            serde_json::from_str(include_str!("../ui/package.json")).expect("ui/package.json");
        assert_eq!(package["version"], version);
    }

    #[test]
    fn http_urls_validate_and_foreign_schemes_reject() {
        assert!(validate_http_url("https://account.ely.by/oauth2/v1?x=1&y=2").is_ok());
        assert!(validate_http_url("http://localhost:1234/?code=abc").is_ok());
        assert!(validate_http_url("  https://github.com/BlackCatOfficialytb  ").is_ok());

        for bad in [
            "",
            "   ",
            "ftp://example.com/file",
            "file:///C:/Windows",
            "javascript:alert(1)",
            "C:\\Users\\Admin",
            "/etc/passwd",
        ] {
            assert!(validate_http_url(bad).is_err(), "{bad:?} must be rejected");
        }
        // whitespace and control characters never reach the shell (open_url
        // trims the ends first, so only inner ones can smuggle through)
        assert!(validate_http_url("https://a.b/path with space").is_err());
        assert!(validate_http_url("https://a.b/?x=\u{7}y").is_err());
        assert!(validate_http_url("https://a.b\u{0}").is_err());
    }

    #[test]
    #[cfg(windows)]
    fn powershell_command_keeps_query_parameters_literal() {
        let args = powershell_start_process_args(
            "https://account.ely.by/oauth2/v1?response_type=code&scope=a+b",
        );
        assert_eq!(args[0], "-NoProfile");
        assert_eq!(args[1], "-NonInteractive");
        assert_eq!(args[2], "-Command");
        // `&` survives unescaped inside the single-quoted payload
        assert_eq!(
            args[3],
            "Start-Process 'https://account.ely.by/oauth2/v1?response_type=code&scope=a+b'"
        );
    }

    #[test]
    #[cfg(windows)]
    fn powershell_command_escapes_single_quotes_by_doubling() {
        let args = powershell_start_process_args("https://a.b/?x=it's");
        assert_eq!(args[3], "Start-Process 'https://a.b/?x=it''s'");
        assert_eq!(
            powershell_start_process_args("it's a 'test'")[3],
            "Start-Process 'it''s a ''test'''"
        );
    }

    #[test]
    #[cfg(windows)]
    fn normalize_windows_path_converts_slashes_and_strips_verbatim() {
        // forward slashes become backslashes
        assert_eq!(
            normalize_windows_path("D:/temp/instances/1-12-2"),
            "D:\\temp\\instances\\1-12-2"
        );
        // the \\?\ verbatim prefix is stripped, slashes inside are converted
        assert_eq!(
            normalize_windows_path(r"\\?\D:\temp/instances/1-12-2"),
            "D:\\temp\\instances\\1-12-2"
        );
        // a plain backslash path is left alone (after trimming)
        assert_eq!(
            normalize_windows_path("D:\\temp\\instances\\1-12-2"),
            "D:\\temp\\instances\\1-12-2"
        );
    }

    #[test]
    #[cfg(windows)]
    fn normalize_windows_path_resolves_an_existing_dir() {
        let dir = std::env::temp_dir().join("twilight-open-path-test");
        std::fs::create_dir_all(dir.join("sub")).expect("create temp dir");
        // forward-slash form of an existing directory resolves to the
        // canonical real path (backslashes, no verbatim prefix)
        let normalized = normalize_windows_path(&format!("{}/sub", dir.display()));
        assert_eq!(
            normalized,
            dir.join("sub").to_string_lossy().replace('/', "\\")
        );
    }
}
