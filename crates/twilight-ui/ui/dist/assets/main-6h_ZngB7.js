const e=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Abbrechen\r
common-save = Speichern\r
common-close = Schließen\r
common-open = Öffnen\r
common-reset = Zurücksetzen\r
common-restore = Wiederherstellen\r
common-delete = Löschen\r
common-clear = Leeren\r
common-copy = Kopieren\r
common-rename = Umbenennen\r
common-back = Zurück\r
common-next = Weiter\r
common-add = Hinzufügen\r
common-retry = Wiederholen\r
common-refresh = Aktualisieren\r
common-loading = Laden...\r
common-unknown = unbekannt\r
common-none = nichts\r
common-on = an\r
common-off = aus\r
common-active = Aktiv\r
common-default = Standard\r
common-custom = individuell\r
common-ok = OK\r
backend-unavailable = Tauri backend unavailable in this preview.\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Alert\r
alert-cancel = Abbrechen\r
alert-ok = OK\r
toast-dismiss = Zum Verwerfen klicken\r
toast-region-label = Benachrichtigungen\r
toast-logs-copied = Logs copied to clipboard.\r
toast-copy-failed = Copy failed: { $error }\r
toast-launch-failed = Launch failed: { $error }\r
toast-renamed = Renamed to { $name }.\r
toast-rename-failed = Rename failed: { $error }\r
toast-exported-twpack = Exported { $name } as .twpack.\r
toast-export-failed = Export failed: { $error }\r
toast-shortcut-created = Shortcut created: { $path }\r
toast-shortcut-failed = Shortcut failed: { $error }\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
app-channel = Beta\r
app-version = TwilightMC { $version }\r
nav-instances = Instances\r
nav-servers = Servers & P2P\r
nav-downloads = Downloads\r
nav-settings = Einstellungen\r
nav-accounts = Konten\r
nav-add-instance = Instanz hinzufügen\r
nav-manage-accounts = Konten verwalten\r
nav-manage-signin = manage & sign in\r
nav-expand-sidebar = Expand sidebar\r
nav-collapse-sidebar = Collapse sidebar\r
nav-back-instances-title = Back to the instance library\r
mode-launcher = Launcher\r
mode-client = Client\r
status-ready = Ready\r
status-launching = Running { $name }…\r
status-launching-server = Running { $name } → { $server }…\r
status-launching-world = Running { $name } → world "{ $world }"…\r
status-launch-failed = Launch failed\r
status-modpack-installed = Modpack installed.\r
status-instance-trash = Instance moved to trash.\r
status-instance-deleted = Instance deleted.\r
status-moved-group = Moved { $name } to { $group }.\r
status-ungrouped = { $name } is ungrouped.\r
status-copied = Copied { $name }.\r
status-copy-failed = Copy failed: { $error }\r
status-renamed = Renamed { $name } to { $newName }.\r
status-exported = Exported to { $path }.\r
status-packing = Packing with 7z…\r
status-shortcut-created = Shortcut created: { $path }\r
status-instance-created = Instance { $name } created.\r
status-twpack-imported = .twpack imported.\r
status-file-picker-unavailable = File picker unavailable in this build.\r
status-java-saved = Java settings saved.\r
status-folders-updated = Folders updated.\r
status-staging-cleaned = Staging cleaned.\r
page-instances-title = Instances\r
page-instances-subtitle = Your library — open the wizard or drop a pack.\r
page-servers-title = Servers & P2P\r
page-servers-subtitle = Create and run local servers with the Minekube Connect tunnel.\r
page-downloads-title = Downloads\r
page-downloads-subtitle = Direct downloads land in a later milestone.\r
header-back-instances = Zurück zu den Instanzen\r
action-add-instance = Instanz hinzufügen\r
action-instance-folder = Instance Folder\r
action-install-mrpack = Install .mrpack\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
action-settings = Einstellungen\r
filter-instances = Filter instances…\r
console-title = Console Drawer (Real-time logs)\r
console-running = running\r
console-clear = Leeren\r
console-copy = Kopieren\r
console-kill = Beenden\r
console-hide = Verstecken\r
console-collapse = Konsole einklappen\r
console-expand = Konsole ausklappen\r
console-collapse-short = Einklappen\r
console-kill-title = Beende den Spielprozess\r
console-empty = Die Ausgabe des Spiels erscheint hier, sobald du startest.\r
console-kill-requested = kill requested\r
console-exit-code = Launcher discovered that the process had terminated, with exit code { $code }, or 0x{ $hex }.\r
\r
## Instance grid and card\r
\r
grid-aria = Instanzen\r
grid-no-match = No instances match "{ $query }".\r
grid-empty-title = Noch keine Instanzen\r
grid-empty-body = Create one from a version list, or drop a .mrpack / .twpack into the wizard.\r
grid-add = Instanz hinzufügen\r
instance-never-played = Nie gespielt\r
instance-menu = Menü\r
instance-play = Spielen\r
instance-edit = Instanz bearbeiten\r
instance-open-folder = Ordner öffnen\r
instance-view-logs = Logs einsehen\r
instance-delete = Löschen\r
instance-meta-never = Minecraft { $version }\r
instance-meta-played = Minecraft { $version }, { $date } das letzte mal gespielt, insgesamt { $duration } gespielt\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } installed\r
instance-name = Name der Instanz\r
\r
## Instance context panel\r
\r
ctx-aria = Ausgewählte Instanzdetails\r
ctx-close-title = Panel schließen (Esc)\r
ctx-close-aria = Clear selection and close the instance panel\r
ctx-change-icon-title = Instanz-Symbol ändern\r
ctx-change-icon-aria = Change the icon for this instance\r
ctx-rename-title = Instanz umbenennen\r
ctx-rename-aria = Instanz umbenennen\r
ctx-group = Gruppe\r
ctx-launch-title = { $name } starten\r
ctx-launch-running = A game is already running\r
ctx-kill-title = Stop the running game\r
ctx-change-group-title = Move this instance to another group\r
ctx-group-none = No group\r
ctx-new-group = New group…\r
ctx-add-group = Add\r
ctx-folder-title = Opens the instance folder\r
ctx-folder-unknown = Storage unknown\r
ctx-export-zip-title = Export this instance as a .zip\r
ctx-export-twpack-title = Export this instance as a compressed .twpack (7z)\r
ctx-copy-title = Clone this instance\r
ctx-shortcut-title = Create a desktop shortcut that launches this instance\r
action-launch = Launch\r
action-kill = Kill\r
action-edit = Edit\r
action-change-group = Change Group\r
action-folder = Folder\r
action-export = Export\r
action-export-twpack = Export .twpack\r
action-copy = Copy\r
action-delete = Delete\r
action-shortcut = Create Shortcut\r
action-rename = Rename\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [one] { $hours } hour\r
       *[other] { $hours } hours\r
    }\r
duration-minutes =\r
    { $minutes ->\r
        [one] { $minutes } minute\r
       *[other] { $minutes } minutes\r
    }\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } second\r
       *[other] { $seconds } seconds\r
    }\r
\r
## Client mode\r
\r
client-no-account = No account selected\r
client-no-account-body = Pick or create an account to see your character here.\r
client-open-accounts = Open account manager\r
client-skin-title = Swap the skin PNG\r
client-cape-title = Swap the cape PNG\r
client-reset-title = Back to the default look\r
client-skin = Skin…\r
client-cape = Cape…\r
client-reset = Reset\r
client-quick-launch = Quick launch\r
client-no-instances = No instances yet\r
client-console-title = Open the console drawer\r
client-console = Console\r
client-launch = LAUNCH GAME\r
client-game-running = GAME RUNNING…\r
client-no-instance = no instance selected\r
client-my-servers = My servers\r
client-servers-note = only you decide what lives here\r
client-join = Join\r
client-join-title = Join { $address } with { $instance }\r
client-remove-pin = Remove from my servers\r
client-no-pins = No pinned servers yet — add one below.\r
client-pin-name = Name\r
client-pin-address = host.or.ip[:port]\r
client-pin = Pin\r
client-pin-invalid = Address must be a hostname (optionally host:port).\r
\r
## Accounts\r
\r
accounts-overview = Overview\r
accounts-add = Add Account\r
accounts-saved = Saved Accounts\r
accounts-sections-aria = Accounts sections\r
accounts-overview-title = Account overview\r
accounts-overview-desc = The character launches use, with the hat/jacket outer layer included.\r
accounts-preview-title = Preview { $name }\r
accounts-active-badge = ACTIVE\r
accounts-uuid = Profile UUID\r
accounts-skin-source = Skin source\r
accounts-cape = Cape\r
accounts-renewable = Renewable token\r
accounts-skin-default = default (Steve/Alex)\r
accounts-skin-custom = custom skin\r
accounts-cape-custom = custom cape\r
accounts-none = none\r
accounts-token-yes = yes — silent refresh available\r
accounts-token-no = no\r
accounts-empty-title = No accounts yet\r
accounts-empty-body = Add an offline profile, sign in with Ely.by or Microsoft, or point at any custom Yggdrasil server — everything lives in the Add Account section.\r
accounts-add-one = Add an account\r
accounts-add-title = Add account\r
accounts-add-desc = Offline profiles, Ely.by (browser or device code), Microsoft and custom Yggdrasil servers.\r
accounts-saved-title = Saved accounts\r
accounts-saved-desc = Set the active profile, renew tokens silently, edit skins — or remove accounts.\r
account-type-offline = Offline\r
account-type-microsoft = Microsoft\r
account-type-elyby = Ely.by\r
account-type-yggdrasil = Yggdrasil\r
account-skin-cape-title = Skin & cape\r
account-refresh-title = Silently renew this account's token\r
account-refreshing = Refreshing…\r
account-refresh = Refresh token\r
account-set-active = Set active\r
account-remove = Remove\r
accounts-remove-confirm-title = Remove { $name }?\r
accounts-remove-confirm = This account and its saved skin data will be removed from the launcher. You can add it again later.\r
accounts-removed = Account removed\r
account-no-accounts = No accounts yet — add one above.\r
account-skin-label = Skin:\r
account-cape-label = Cape:\r
account-editor-save = Save\r
account-editor-clear = Clear\r
choose-skin = Choose a skin PNG\r
choose-cape = Choose a cape PNG\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = Offline\r
signin-tab-elyby = Ely.by\r
signin-tab-microsoft = Microsoft\r
signin-tab-custom = Custom\r
signin-offline-placeholder = Offline username (3-16 letters, digits, _)\r
signin-offline-uuid = JVM UUID v3 preview:\r
signin-offline-note = No password, no validation — the game runs as this username with a deterministic offline UUID.\r
signin-add = Add\r
signin-ms = Sign in with Microsoft\r
signin-ms-note = A device code opens the sign-in at microsoft.com/link — no password ever enters the launcher.\r
signin-requesting = Requesting a device code…\r
signin-enter-code = Enter this code at\r
signin-device-code = Device code\r
signin-copied = Copied\r
signin-copy-code = Copy code\r
signin-restart = Restart\r
signin-waiting = Waiting for you to finish signing in…\r
signin-signed-in = Signed in - account saved.\r
signin-ely-done = Signed in - the Ely.by account is saved and active.\r
signin-another = Sign in another account\r
signin-ely-title = Sign in with Ely.by\r
signin-ely-browser = Sign in with browser (recommended)\r
signin-ely-waiting = Waiting for the browser…\r
signin-ely-browser-note = Opens account.ely.by in your browser and returns automatically — no password ever enters the launcher.\r
signin-ely-device = Use a device code instead\r
signin-ely-open = Open page\r
signin-ely-classic = Classic login (fallback) — username & password\r
signin-ely-classic-note = Your skin, cape and UUID come straight from Ely.by. Launches inject the SHA-256 verified authlib-injector agent aimed at authserver.ely.by — no URL to configure.\r
signin-username-email = Ely.by username or email\r
signin-password = Password\r
signin-signing-in = Signing in…\r
signin-sign-in = Sign in\r
signin-custom-url = Server URL (authlib-injector)\r
signin-custom-username = Username (3-16 letters, digits, _)\r
signin-skin-png = Skin PNG:\r
signin-cape-png = Cape PNG:\r
signin-add-custom = Add custom account\r
signin-custom-note = The launcher auto-fetches the SHA-256 verified authlib-injector agent into <shared>/libraries/ on the next launch of this account.\r
\r
## Settings\r
\r
settings-sections-aria = Settings sections\r
settings-back-title = Back to the instance library\r
settings-appearance = Appearance\r
settings-java = Java & Memory\r
settings-horizon = Horizon Engine\r
settings-storage = Folders\r
settings-api = API Keys\r
settings-accessibility = Accessibility\r
settings-about = About & Updates\r
settings-accounts-title = Open the dedicated Accounts page\r
settings-appearance-title = Appearance\r
settings-appearance-desc = Theme mode and the accent that recolors the entire launcher.\r
settings-theme = Theme\r
settings-theme-ground-title = { $name }: { $ground }\r
settings-dark-ground = Dark ground\r
settings-light-ground = Light ground\r
settings-accent = Accent color\r
settings-icon-pack = Icon pack\r
settings-icon-pack-desc = The glyph set used across the launcher. Fluent (Auto) follows the theme.\r
pack-hint-fluent-auto = Freesm Fluent · follows the theme\r
pack-hint-fluent = Freesm Fluent · light ink\r
pack-hint-fluent_dark = Freesm Fluent · white ink\r
pack-hint-breeze_dark = Prism · KDE Breeze dark\r
pack-hint-breeze_light = Prism · KDE Breeze light\r
pack-hint-pe_colored = Prism · full-color PE\r
pack-hint-twemoji = Emoji glyphs · the classic look\r
theme-preset-twilight-dark = Twilight Dark\r
theme-preset-twilight-light = Twilight Light\r
theme-preset-catppuccin-latte = Catppuccin Latte\r
theme-preset-catppuccin-frappe = Catppuccin Frappé\r
theme-preset-catppuccin-macchiato = Catppuccin Macchiato\r
theme-preset-catppuccin-mocha = Catppuccin Mocha\r
theme-preset-nord = Nord\r
theme-preset-tokyo-night = Tokyo Night\r
theme-preset-gruvbox-dark = Gruvbox Dark\r
theme-preset-gruvbox-light = Gruvbox Light\r
theme-preset-high-contrast = High Contrast\r
icon-pack-fluent-auto = Fluent (Auto)\r
icon-pack-fluent = Fluent Light\r
icon-pack-fluent_dark = Fluent Dark\r
icon-pack-breeze_dark = Breeze Dark\r
icon-pack-breeze_light = Breeze Light\r
icon-pack-pe_colored = Prism PE Colored\r
icon-pack-twemoji = Twemoji\r
settings-custom-theme = Create a custom theme\r
settings-custom-theme-desc = Build your own palette; it lives in this browser and joins the grid above.\r
settings-theme-name = Theme name\r
settings-ground-type = Ground type\r
settings-dark = Dark\r
settings-light = Light\r
settings-token-bg1 = Canvas\r
settings-token-bg2 = Surface\r
settings-token-bg3 = Subtle\r
settings-token-border1 = Border\r
settings-token-fg1 = Text\r
settings-token-fg2 = Muted text\r
settings-token-accent1 = Accent\r
settings-token-accent2 = Star accent\r
settings-token-color-label = { $label } color\r
settings-token-hex-label = { $label } hex\r
settings-clone-theme = Clone active theme\r
settings-save-theme = Save theme\r
settings-import-export = Import / export\r
settings-theme-json = Paste an exported theme JSON here\r
settings-export-draft = Export draft\r
settings-import-json = Import from JSON\r
settings-clone-title = Copy the active theme's colors into the builder\r
settings-export-title = Writes the builder draft into the field\r
settings-import-title = Saves the JSON in the field as a custom theme and applies it\r
settings-custom-loaded = Loaded the active theme’s tokens — tweak and save.\r
settings-theme-saved = Saved “{ $name }”.\r
settings-theme-deleted = Theme deleted.\r
settings-theme-exported = Theme JSON written below — copy it to share.\r
settings-theme-expected = Expected a theme object.\r
settings-theme-imported = Imported “{ $name }”.\r
settings-theme-import-failed = Import failed: { $error }\r
settings-delete-theme = Delete { $name }\r
settings-language = Language\r
settings-language-desc = Choose the launcher language. Changes apply immediately.\r
language-en-US = English (US)\r
language-vi-VN = Tiếng Việt (In progress)\r
settings-language-translations-title = Help translate TwilightMC\r
settings-language-fluent-desc = All strings are Project Fluent .ftl files in locales/<lang>/main.ftl. Translations are community-driven on Crowdin — missing languages fall back to English.\r
settings-crowdin = Translate on Crowdin\r
settings-java-title = Java & Memory\r
settings-java-desc = Which JVM runs the game and how much memory it gets.\r
settings-java-runtime = Java runtime\r
settings-java-auto = Auto-discovery (recommended)\r
settings-java-option = Java { $major } — { $home }\r
settings-java-custom-option = Custom — { $path }\r
settings-java-probing = Probing system roots…\r
settings-java-none = No runtimes detected.\r
settings-java-rescan = Rescan JREs\r
settings-java-browse = Browse / Add Custom Java…\r
settings-java-checking = Checking…\r
settings-java-apply = Apply\r
settings-java-active = Active runtime:\r
settings-java-auto-lower = auto-discovery\r
settings-java-not-applied = (selection not applied yet)\r
settings-java-added = Added Java { $major } ({ $version })\r
settings-java-applied = Applied. Launches will use this runtime.\r
settings-java-reverted = Reverted to auto-discovery.\r
settings-java-active-badge = active\r
settings-memory-title = Memory allocation\r
settings-memory-hint = 0 = launcher default. Recommended: 2048–4096.\r
settings-save-java = Save Java settings\r
settings-gc-preset = Garbage Collector Preset\r
settings-gc-default = Default (JVM default)\r
settings-gc-auto = Auto (smart)\r
settings-gc-zgc = Generational ZGC\r
settings-gc-shenandoah = Shenandoah GC\r
settings-gc-aikar = Aikar's G1GC\r
settings-gc-custom = Custom\r
settings-gc-extra = Extra JVM arguments\r
settings-gc-preview = Live JVM flags preview\r
settings-gc-badge-15plus = Java 15+\r
settings-gc-badge-21to23 = Java 21-23\r
settings-gc-badge-8to25 = Java 8-25\r
settings-gc-badge-8u20 = Java 8u20+\r
settings-choose-java = Select a Java executable\r
filter-java = Java\r
settings-horizon-title = Horizon Engine\r
settings-horizon-desc = The native Rust engine. Instances created with the Horizon loader run vanilla worlds without a JVM; the launcher downloads and verifies Mojang's assets into the shared store before every launch. The binary is never bundled — point the launcher at your own build.\r
settings-horizon-store = horizon-resources/ + assets/objects/…\r
settings-horizon-binary = Horizon binary\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (empty = not configured)\r
settings-horizon-browse = Browse…\r
settings-horizon-save = Save\r
settings-horizon-configured = Configured\r
settings-horizon-not-configured = Not configured\r
settings-horizon-missing = (file not found)\r
settings-horizon-saved = Saved. Horizon instances will launch with this binary.\r
settings-horizon-cleared = Cleared. Horizon instances cannot launch until a binary is set.\r
settings-horizon-contract = Launch contract:\r
settings-horizon-contract-note = Horizon output streams into the console drawer; stopping the engine uses the same process-tree kill as Java instances.\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
settings-horizon-detect = Detect installed\r
settings-horizon-detected = Detected builds\r
settings-horizon-none-detected = No local build found.\r
settings-horizon-use = Use\r
settings-horizon-releases = Available releases\r
settings-horizon-latest = Latest stable\r
settings-horizon-install = Install release\r
settings-horizon-installed = Installed { $tag }. It is now the active Horizon binary.\r
settings-horizon-no-platform = No published build exists for this platform.\r
dev-mode-unlocked = Developer Mode unlocked. \r
settings-dev-title = Developer\r
settings-dev-desc = Advanced diagnostics and debugging tools for launcher and mod developers. Changes here affect every JVM launch.\r
settings-dev-hint = TwilightMC version\r
settings-dev-mode = Developer Mode\r
settings-dev-mode-desc = Reveals developer tools and enables the WebView inspector shortcut (F12 / Ctrl+Shift+I).\r
settings-dev-open-devtools = Open Webview DevTools\r
settings-dev-debugging = Modding & Debugging\r
settings-dev-jdwp = JDWP debugger (JVM launches)\r
settings-dev-jdwp-port = JDWP port\r
settings-dev-mixin = Mixin debug export + verbose logging\r
settings-dev-filesystem = Filesystem & CAS diagnostics\r
settings-dev-symlinks = Unprivileged symlinks\r
settings-dev-symlinks-na = Not applicable on this platform\r
settings-dev-cas-root = CAS blob root\r
settings-dev-link-strategy = Link strategy\r
settings-dev-refresh = Refresh diagnostics\r
settings-dev-storage = Storage & staging\r
settings-dev-inspect-config = Inspect twilight_config.json\r
settings-dev-config-title = Raw launcher configuration\r
settings-dev-close = Close\r
dev-actions-title = Developer actions\r
dev-copy-command = Copy Raw Launch Command\r
dev-copy-id = Copy Instance ID / Slug\r
dev-copy-path = Copy Storage Path\r
dev-copied-command = Raw launch command copied.\r
dev-copied-id = Instance ID copied.\r
dev-copied-path = Storage path copied.\r
settings-choose-horizon = Select the Horizon engine binary\r
filter-executable = Executable\r
settings-folders-title = Folders\r
settings-folders-desc = Where instances, libraries, mods and downloads live. Blank inputs keep the default under the app data folder.\r
cas-title = Global CAS & Zero-Copy Links\r
cas-desc = A shared content-addressed store (uv-style) deduplicates mod jars across instances while launch keeps working — mods link in from the CAS instead of duplicating.\r
cas-enable = Use CAS hardlinks/symlinks/junctions\r
cas-stats-blobs = CAS blobs: { $count }\r
cas-stats-size = CAS size: { $size }\r
cas-refresh = Refresh\r
cas-optimize = Optimize & Deduplicate Instances\r
cas-done-deduplicate = Optimized { $files } file(s) — reclaimed { $size }.\r
cas-gc = Clean Unused Cache (GC)\r
cas-done-gc = Removed { $count } unused CAS blob(s) ({ $size } reclaimed).\r
settings-app-data = App data folder\r
settings-open-app-data = Open the app data folder in the file explorer\r
settings-folder-default = (default)\r
settings-folder-custom = (custom)\r
settings-folder-reset-title = Back to the default app-data subdirectory\r
settings-folder-pick = Pick a directory\r
settings-folder-open = Open this folder in the file explorer\r
settings-staging = Staging: { $path }\r
settings-purge = Purge staging\r
settings-purge-title = Purges the staging area\r
settings-purge-running = Unavailable while a game is running\r
settings-folder-instances = Instances\r
settings-folder-instances-hint = Instance library; adopts an existing Prism or FreesmLauncher store when present\r
settings-folder-shared = Shared Libraries & Assets\r
settings-folder-shared-hint = The artifact library launches draw from\r
settings-folder-versions = Versions\r
settings-folder-versions-hint = Version metadata & jars\r
settings-folder-mods = Mods\r
settings-folder-mods-hint = Central mods folder / cache\r
settings-folder-icons = Icons\r
settings-folder-icons-hint = Custom instance icons\r
settings-folder-java = Java Runtimes\r
settings-folder-java-hint = Auto-downloaded Java\r
settings-folder-skins = Skins\r
settings-folder-skins-hint = Local skins & free capes store\r
settings-folder-downloads = Downloads\r
settings-folder-downloads-hint = Downloads & temporary staging\r
settings-folder-servers = Servers\r
settings-folder-servers-hint = Server manager root (one folder per server)\r
settings-api-title = API Keys\r
settings-api-desc = Optional keys for third-party APIs. The launcher works fully without them — every default flow is keyless.\r
settings-cf-key = CurseForge API key\r
settings-cf-configured = (configured)\r
settings-cf-not-set = (not set)\r
settings-cf-desc = Used by the in-app CurseForge mod browser and to auto-download mods from imported CurseForge packs. Your key is yours - paste it here, it is saved locally and never bundled with the launcher.\r
settings-cf-enabled = Enable CurseForge integration\r
settings-cf-enabled-hint = Turns off every CurseForge API call. Keyless imports and Modrinth downloads keep working.\r
settings-cf-get-key = Get your CurseForge API key at console.curseforge.com\r
settings-cf-placeholder-saved = •••••••••••• (saved — paste a new key to replace)\r
settings-cf-placeholder = Paste your CurseForge API key\r
settings-cf-save-title = Save the CurseForge API key (blank clears it)\r
settings-cf-saved = Saved. Imported CurseForge packs will resolve their mod downloads.\r
settings-cf-cleared = Cleared. The zero-key flow (Modrinth core mods + manual import) stays active.\r
settings-a11y-title = Accessibility\r
settings-a11y-desc = Assistive profiles that adapt suggestions, installs and pre-launch setup for screen-reader and caption users.\r
settings-blind-title = Blind Mode\r
settings-blind-desc = Screen reader & audio navigation. Suggests Minecraft Access and spatial-audio mods on Fabric; Fabric is strongly recommended over Vanilla or Horizon.\r
settings-blind-aria = Blind Mode (screen reader and audio navigation): suggests Minecraft Access on Fabric and recommends Fabric over Vanilla or Horizon\r
settings-blind-toggle = Toggle Blind Mode\r
settings-deaf-title = Deaf Mode\r
settings-deaf-desc = Closed captions & visual sound cues. Enforces showSubtitles:true in options.txt before every launch and suggests visual-sound Fabric mods.\r
settings-deaf-aria = Deaf Mode (closed captions and visual sound cues): enforces showSubtitles true in options.txt before launch and suggests visual-sound Fabric mods\r
settings-deaf-toggle = Toggle Deaf Mode\r
settings-a11y-status = Blind Mode is { $blind }. Deaf Mode is { $deaf }.\r
settings-about-title = About & Updates\r
settings-about-desc = Build info and project links.\r
settings-about-version = TwilightMC { $version }\r
settings-about-channel = Beta\r
settings-github = GitHub repository\r
settings-releases = Releases (stable builds)\r
settings-report = Report an issue\r
settings-kofi = Support on Ko-fi\r
settings-about-footer = An open-source Minecraft launcher. Vanilla, Fabric and Quilt today; more loaders land in later milestones.\r
\r
## Edit instance\r
\r
edit-sections-aria = Instance sections\r
edit-back = Back to Instances\r
edit-components = Version Components\r
edit-mods = Mods\r
edit-screenshots = Screenshots\r
edit-logs = Logs\r
edit-settings = Settings\r
edit-components-title = Version Components\r
edit-components-desc = The version stack this instance launches with.\r
edit-components-mc = Minecraft { $version }\r
edit-components-loader = Loader: { $loader }\r
edit-components-last = Last played: { $date }\r
edit-components-never = never\r
edit-components-future = Version component switching (up/downgrade with progression) lands in a later milestone.\r
edit-mods-desc = Every .jar in this instance's mods folder; toggling renames it in place.\r
edit-mods-installed = Installed ({ $count })\r
edit-filter-mods = Filter installed mods…\r
edit-get-more-mods-title = Browse and install mods straight from Modrinth\r
edit-get-more-mods = Get More Mods\r
edit-enable = Enable\r
edit-disable = Disable\r
edit-delete-mod = Delete { $name }\r
edit-mods-loading = Loading mods…\r
edit-mods-empty = No mods installed — use Add Mod to pick .jar files, or Get More Mods.\r
edit-add-mod = Add Mod\r
edit-open-mods = Open Mods Folder\r
edit-open-mods-title = Opens the instance mods folder\r
edit-worlds = Worlds\r
edit-worlds-title = Worlds\r
edit-worlds-desc = Singleplayer worlds in minecraft/saves. Backups are zip archives in the instance backups folder.\r
worlds-installed = Worlds ({ $count })\r
worlds-launch = Play\r
worlds-launch-title = Launches the game straight into { $name }\r
worlds-backup = Backup\r
worlds-backup-title = Zips { $name } into the backups folder\r
worlds-backup-done = Backed up { $name } → { $path }\r
worlds-loading = Loading worlds…\r
worlds-empty = No worlds yet — create one in game and it shows up here.\r
worlds-backups = Backups ({ $count })\r
worlds-backups-empty = No backups yet — use Backup to zip a world.\r
worlds-open-backups = Open Backups Folder\r
worlds-open-backups-title = Opens the instance backups folder\r
worlds-restore-title = Restores the world inside { $name } back into the saves folder\r
worlds-restore-confirm-title = Restore this backup?\r
worlds-restore-confirm = Restoring the world inside { $name } replaces the current world folder of the same name. The game should not be running.\r
worlds-restore-done = Restored the world from { $name }.\r
edit-resourcepacks = Resource Packs\r
edit-resourcepacks-title = Resource Packs\r
edit-resourcepacks-desc = Pack archives in minecraft/resourcepacks, newest first.\r
edit-shaderpacks = Shader Packs\r
edit-shaderpacks-title = Shader Packs\r
edit-shaderpacks-desc = Shader archives in minecraft/shaderpacks, newest first.\r
packs-installed = Installed ({ $count })\r
packs-loading = Loading packs…\r
packs-empty = No packs yet — download one from Modrinth or import a .zip.\r
packs-browse-packs = Browse Resource Packs on Modrinth\r
packs-browse-shaders = Browse Shader Packs on Modrinth\r
packs-browse-title = Searches Modrinth for packs compatible with this build\r
packs-add = Import .zip…\r
packs-add-title = Pick pack archives to import\r
packs-open-packs = Open Resource Packs Folder\r
packs-open-packs-title = Opens the resourcepacks folder\r
packs-open-shaders = Open Shader Packs Folder\r
packs-open-shaders-title = Opens the shaderpacks folder\r
packs-download = Download\r
packs-download-title = Downloads the selected pack into the packs folder\r
packs-downloaded = Downloaded { $name }.\r
packs-delete-confirm-title = Delete this pack?\r
packs-delete-confirm = Removes { $name } from the packs folder for good.\r
packs-fonts-confirm-title = Resource pack contains fonts\r
packs-fonts-confirm =\r
    { $name } contains { $count } { $count ->\r
        [one] font file\r
       *[other] font files\r
    }: { $fonts }.\r
    \r
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.\r
packs-fonts-confirm-action = Import anyway\r
packs-fonts-cancelled = Import cancelled: { $name } contains fonts and was not copied.\r
screenshots-copy-image = Copy Image\r
screenshots-copy-path = Copy Path\r
screenshots-copied-image = Image copied to the clipboard.\r
screenshots-copied-path = Path copied to the clipboard.\r
screenshots-open-folder = Open Folder\r
screenshots-copy-image-error = Screenshot is not loaded yet.\r
screenshots-preview-unavailable = Preview unavailable\r
logs-copy-log = Copy Log\r
logs-copied-log = Log copied to the clipboard.\r
logs-empty-content = (empty log file)\r
logs-select-hint = Select a log or crash report to view its contents.\r
screenshots-delete-confirm-title = Delete this screenshot?\r
screenshots-delete-confirm = Removes { $name } from the screenshots folder for good.\r
screenshots-deleted = Screenshot deleted.\r
edit-screenshots-title = Screenshots\r
edit-screenshots-desc = Every PNG in minecraft/screenshots, newest first.\r
edit-screenshots-loading = Loading screenshots…\r
edit-screenshots-empty = No screenshots yet — press F2 in game to capture one.\r
edit-open-screenshots = Open Screenshots Folder\r
edit-open-screenshots-title = Opens the screenshots folder\r
edit-logs-title = Logs\r
edit-logs-desc = Log files in minecraft/logs, newest first. Live game output renders in the console drawer.\r
edit-logs-loading = Loading logs…\r
edit-logs-empty = No log files yet — logs appear after the first launch.\r
edit-open-log-title = Opens this log file\r
edit-open-console = Open console\r
edit-open-logs = Open Logs Folder\r
edit-open-logs-title = Opens the logs folder\r
edit-open-crash-reports = Crash Reports\r
edit-open-crash-reports-title = Opens the crash-reports folder\r
edit-settings-title = Instance Settings\r
edit-settings-desc = On-disk layout of this instance.\r
edit-name = Instance name\r
edit-name-desc = The display name across the grid and context panel; the folder id stays put.\r
edit-game-folder = Game folder: { $path }\r
edit-mods-folder = Mods folder: { $path }\r
edit-icon-title = Instance icon\r
edit-icon-desc = Pick a bundled launcher icon, a Twemoji, or a custom image.\r
edit-change-icon = Change icon…\r
edit-export-title = Export\r
edit-export-desc = A .zip keeps every file verbatim. A .twpack is a 7z pack of mods, configs, resource and shader packs — logs, crash reports and natives are skipped.\r
edit-export-zip = Export .zip\r
edit-export-twpack = Export .twpack\r
edit-cleanroom-title = Warning (Advanced Users)\r
edit-cleanroom-body = CleanroomMC runs 1.12.2 on modern Java (21+). Do NOT use it unless you understand how it works — it is prone to crashes and only a limited subset of Forge mods support it.\r
edit-future = Renaming, loader switching and per-instance java overrides land in a later milestone; use the context panel for groups and copies.\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] is\r
       *[other] are\r
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.\r
edit-assist-install = Install Recommended Accessibility Mods\r
edit-assist-installing = Installing…\r
edit-assist-installed = Accessibility mods installed.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Releases\r
wizard-type-snapshots = Snapshots\r
wizard-type-betas = Betas\r
wizard-type-alphas = Alphas\r
wizard-type-experiments = Experiments\r
wizard-loader-none = None\r
wizard-choose-icon = Choose an instance icon\r
wizard-change = Change\r
wizard-icon = Icon\r
wizard-instance-name-version = Instance name ({ $version })\r
wizard-instance-name = Instance name\r
wizard-group = Group\r
wizard-no-group = No group\r
wizard-loading-versions = Loading version list…\r
wizard-retry = Retry\r
wizard-type-release = Release\r
wizard-type-snapshot = Snapshot\r
wizard-type-beta = Beta\r
wizard-type-alpha = Alpha\r
wizard-type-experiment = Experiment\r
wizard-version = Version\r
wizard-released = Released\r
wizard-type = Type\r
wizard-latest = latest\r
wizard-no-versions = No versions match this filter.\r
wizard-search = Search versions…\r
wizard-shown = { $count } shown\r
wizard-types = Types\r
wizard-mod-loader = Mod loader\r
wizard-unsupported = This mod loader is not supported yet.\r
wizard-no-loader = No mod loader is selected.\r
wizard-horizon-note = Native Rust engine: launches vanilla worlds without Java, using the verified asset store. Set the Horizon binary path in Settings > Horizon Engine before the first launch.\r
wizard-cleanroom-title = Warning (Advanced Users)\r
wizard-cleanroom-body = CleanroomMC runs 1.12.2 on modern Java (21+). Do NOT use it unless you understand how it works — it is prone to crashes and only a limited subset of Forge mods support it.\r
wizard-cleanroom-version = Cleanroom only runs Minecraft 1.12.2 — select that version to continue.\r
wizard-legacy-warning = Legacy Fabric targets Minecraft { $version } and older; newer versions should use regular Fabric.\r
wizard-legacy-recommended = Minecraft { $version } predates modern Fabric — Legacy Fabric is the recommended loader for it.\r
wizard-blind-notice = Blind Mode Notice: Vanilla Minecraft's built-in Narrator lacks 3D world navigation and block inspection. We strongly recommend selecting Fabric or Quilt with Minecraft Access.\r
wizard-a11y-mods = Accessibility mods\r
wizard-a11y-installed = Installed right after the instance is created.\r
wizard-a11y-qfapi = Dependencies resolve through QFAPI.\r
wizard-loader-version = Loader version\r
wizard-loading-builds = Loading builds…\r
wizard-build-placeholder = version (empty = latest stable)\r
wizard-build-unavailable = Build list unavailable — type a version.\r
wizard-latest-stable = Latest stable\r
wizard-unstable = (unstable)\r
wizard-help = Help\r
wizard-help-title = Opens the project README\r
wizard-selected = Selected Minecraft { $version }\r
wizard-pick = Pick a version to continue\r
wizard-create-title = Create the instance\r
wizard-creating = Creating…\r
wizard-warning-icon = Instance created, but the icon could not be applied: { $error }\r
wizard-warning-group = Instance created, but the group could not be set: { $error }\r
wizard-warning-group-append = The group could not be set: { $error }\r
wizard-warning-mod = Instance created, but { $mod } could not be installed: { $error }\r
wizard-warning-mod-append = { $mod } could not be installed: { $error }\r
wizard-platforms-aria = Instance sources\r
wizard-custom = Custom\r
wizard-import = Import\r
wizard-import-title = Import an instance archive\r
wizard-import-filter = Instance archives\r
wizard-import-note = Inspect a Prism/MultiMC or CurseForge .zip, or a .mrpack / .twpack, then choose the instance name and group.\r
wizard-import-url = Archive path or URL\r
wizard-import-inspect = Inspect\r
wizard-import-inspecting = Inspecting…\r
wizard-import-browse = Browse…\r
wizard-import-source-required = Choose an archive or paste a URL first.\r
wizard-import-preview-hint = Inspect an archive to preview its format, Minecraft version and mod loader.\r
wizard-import-format-prism = Prism / MultiMC\r
wizard-import-format-curseforge = CurseForge\r
wizard-import-format-modrinth = Modrinth\r
wizard-import-format-twpack = TwilightPack\r
wizard-import-loader-none = Vanilla\r
wizard-import-loader-fabric = Fabric\r
wizard-import-loader-quilt = Quilt\r
wizard-import-loader-forge = Forge\r
wizard-import-loader-neoforge = NeoForge\r
wizard-import-loader-legacyfabric = Legacy Fabric\r
wizard-import-loader-cleanroom = Cleanroom\r
wizard-import-loader-horizon = Horizon\r
wizard-import-entries = { $count } files\r
wizard-import-overrides = { $count } overrides\r
wizard-import-missing-title = Mods that need a manual download\r
wizard-import-missing-hint = No CurseForge API key is configured, or the author blocks third-party downloads. Open each project in your browser and place the jars in the instance's mods folder.\r
wizard-import-open-mod = Open project { $id }\r
wizard-import-required = required\r
wizard-import-success = Imported “{ $name }”.\r
wizard-import-missing-status = { $count } mod(s) still need a manual download.\r
wizard-import-finish = Finish\r
wizard-import-install = Import instance\r
wizard-import-installing = Importing…\r
wizard-coming-soon = Coming soon\r
wizard-soon = Soon\r
wizard-refresh = Refresh\r
wizard-refresh-versions-title = Reload the Minecraft version list\r
wizard-refresh-loaders-title = Reload the mod loader builds\r
wizard-loader-none-label = None\r
wizard-loader-neoforge = NeoForge\r
wizard-loader-horizon = Horizon (Rust)\r
wizard-unsupported-short = unsupported\r
assist-minecraft-access-hint = Core: screen reader & 3D spatial navigation\r
assist-sound-physics-hint = Optional: spatial acoustics & directional echoes\r
assist-echosight-hint = Directional sound radar & priority subtitles\r
assist-subtitles-hint = In-world directional subtitle markers\r
assist-visible-sound-hint = In-world block/entity sound highlights\r
assist-soundsight-hint = Visual threat ring & enhanced subtitles\r
\r
## Modrinth browser\r
\r
modrinth-title = Browse & Download Mods\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }\r
modrinth-categories = Categories\r
modrinth-sort = Sort\r
modrinth-sort-relevance = Relevance\r
modrinth-sort-downloads = Most downloaded\r
modrinth-sort-updated = Recently updated\r
modrinth-sort-newest = Newest\r
modrinth-search = Search Modrinth mods…\r
browser-search-modrinth-mod = Search Modrinth mods…\r
browser-search-modrinth-resourcepack = Search Modrinth resource packs…\r
browser-search-modrinth-shader = Search Modrinth shaders…\r
browser-search-curseforge-mod = Search CurseForge mods…\r
browser-search-curseforge-resourcepack = Search CurseForge resource packs…\r
browser-search-curseforge-shader = Search CurseForge shaders…\r
modrinth-searching = Searching Modrinth…\r
modrinth-type-to-search = Type to search.\r
modrinth-no-results = No mods for MC { $version }{ $loader } match “{ $query }”.\r
modrinth-installed = installed\r
modrinth-queued = queued\r
modrinth-by = by { $author } · { $downloads } downloads\r
modrinth-by-author = by { $author }\r
modrinth-download-count = { $downloads } downloads\r
modrinth-unknown-author = unknown\r
modrinth-select = Select a mod to inspect it.\r
modrinth-version = Version\r
modrinth-loading-versions = Loading versions…\r
modrinth-latest = Latest ({ $version })\r
modrinth-latest-compatible = Latest compatible\r
modrinth-no-mods = No mods selected\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } selected\r
modrinth-clear = Clear\r
modrinth-review = Review and Confirm…\r
modrinth-review-title = Stages every queued mod plus its required dependencies for confirmation\r
modrinth-filters = Filters\r
modrinth-selected-version = Selected version\r
modrinth-select-for-download = Select for download\r
modrinth-remove-from-queue = Remove from Queue\r
curseforge-key-required = CurseForge search needs your personal API key.\r
curseforge-key-hint = Add it in Settings → API Keys, or install mods manually: download the .jar in your browser, then use Add in the Mods tab.\r
curseforge-install = Install\r
curseforge-installed = Installed { $name }.\r
curseforge-imported = Imported { $name } into the mods folder.\r
curseforge-blocked = Blocked download\r
curseforge-fallback-title = Manual download required\r
curseforge-fallback-desc = { $name } is blocked for direct distribution, so the launcher cannot download it. Open it in your browser to download, then import the downloaded .jar.\r
curseforge-open-browser = Open in Browser\r
curseforge-import-jar = Import Downloaded .jar…\r
modrinth-category-optimization = Optimization\r
modrinth-category-utility = Utility\r
modrinth-category-library = Library\r
modrinth-category-worldgen = World generation\r
modrinth-category-accessibility = Accessibility\r
modrinth-category-technology = Technology\r
modrinth-category-adventure = Adventure\r
modrinth-category-decoration = Decoration\r
modrinth-category-mobs = Mobs\r
modrinth-category-equipment = Equipment\r
modrinth-category-food = Food\r
modrinth-category-storage = Storage\r
modrinth-category-transportation = Transportation\r
modrinth-category-game-mechanics = Game mechanics\r
\r
## Mod download review\r
\r
review-title = Confirm download\r
review-desc = You're about to download the following mods — only rows with a check will be downloaded.\r
review-resolving = Resolving mods and their dependencies…\r
review-mod = Mod\r
review-version = Version\r
review-file = File\r
review-source = Source\r
review-size = Size\r
review-required-by = required by { $mods }\r
review-already-installed = already installed\r
review-selection = your selection\r
review-advisory = Skipped: { $note }\r
review-empty = The queue is empty.\r
review-downloading =\r
    Downloading { $count } { $count ->\r
        [one] file\r
       *[other] files\r
    }…\r
review-will-download = { $selected } of { $total } rows will download\r
review-back = Back\r
review-confirm = Confirm & Download\r
review-confirm-button = Downloading…\r
review-confirm-title = Downloads every checked file (SHA-1 verified) into this instance's mods folder\r
review-downloaded =\r
    Downloaded { $count } { $count ->\r
        [one] mod file\r
       *[other] mod files\r
    }.\r
review-download-failed = Download failed: { $error }\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
install-reading = Reading pack…\r
install-instance-name = Instance name\r
install-busy = Installing…\r
install-confirm = Install Modpack\r
install-title-attr = Stages the pack's downloads and overrides into a new instance\r
install-files = { $count } files\r
install-downloaded-title = { $downloads } downloaded, { $overrides } overrides extracted\r
install-vanilla = Vanilla\r
install-latest-stable = (latest stable)\r
twpack-title = Import .twpack\r
twpack-reading = Reading pack…\r
twpack-desc = The pack ships mods, configs, resource packs and shader packs — never logs, crash reports or natives. Every archive path is validated before extraction.\r
twpack-import-busy = Importing…\r
twpack-import = Import .twpack\r
twpack-import-title = Validates every archive path, then extracts into a new instance\r
twpack-entries = { $count } entries\r
\r
## Icon picker\r
\r
icons-title = Instance icon\r
icons-close = Close\r
icons-close-aria = Close icon picker\r
icons-sources-aria = Icon sources\r
icons-tab-prism = Prism / Freesm\r
icons-tab-legacy = Classic (Freesm 32×32)\r
icons-tab-twemoji = Twemoji\r
icons-tab-custom = Custom image…\r
icons-choose-aria = Choose an instance icon\r
icons-custom-desc = Pick a PNG, JPG, SVG, WEBP or ICO from disk. The file is copied into the instance directory, so the instance stays self-contained.\r
icons-copying = Copying…\r
icons-choose-file = Choose file…\r
\r
## Accent picker\r
\r
accent-builtin = built-in\r
accent-preset-title = { $name } accent\r
accent-preset-aria = { $name } accent color\r
accent-custom = Custom accent color\r
accent-hex = Accent hex value\r
accent-invalid = invalid hex\r
accent-live = live preview\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = 3D preview unavailable\r
skin-outer-toggle = Toggle the hat/jacket outer layer\r
skin-outer = Outer layer: { $state }\r
\r
## Servers\r
\r
servers-title = Servers & P2P\r
servers-new = New Server\r
servers-scanning = Scanning servers…\r
servers-empty-title = No local servers yet\r
servers-empty-body = Create one with the wizard — Vanilla, Paper, Purpur, Fabric or the Rust-native PumpkinMC.\r
server-state-running = Running\r
server-state-starting = Starting\r
server-state-stopping = Stopping\r
server-state-stopped = Stopped\r
server-connect = Minekube Connect\r
server-tunnel-active = Tunnel active\r
server-waiting-endpoint = Waiting for endpoint…\r
server-offline = Offline\r
server-copy-share = Copy Share Link\r
server-start-tunnel = Start to activate the tunnel\r
server-reinstall-connect = (Re)install Connect plugin\r
server-offline-notice = Offline Server Notice: With online-mode=false, anyone can connect using any username or spoof administrator UUIDs.\r
server-install-authme = Install AuthMeReloaded (Recommended for Offline Servers)\r
server-graceful-stop = Graceful Stop\r
server-start = Start\r
server-restart = Restart\r
server-open-folder = Open Folder\r
server-edit-properties = Edit Properties\r
server-delete = Delete\r
server-no-output = No output yet — start the server.\r
server-console-running = console command…\r
server-console-stopped = start the server first\r
server-props-aria = Edit server properties\r
server-props-title = server.properties — { $id }\r
server-props-saved = Properties saved — restart the server to apply.\r
server-action-failed = Server action failed\r
server-save-failed = Save failed\r
server-authme-installed = AuthMeReloaded installed into plugins/.\r
server-connect-installed = Minekube Connect plugin installed into plugins/.\r
server-share-copied = Share address copied — send it to your friends!\r
server-share-copy-failed = Copy failed — select the address manually.\r
server-delete-title = Delete server?\r
server-delete-message = This removes the server directory and every file inside it.\r
server-created = Server { $name } created.\r
server-orphaned-badge = Orphaned (Running)\r
server-kill-orphaned = Kill Orphaned Process\r
server-connect-status-disabled = Disabled\r
server-connect-instructions = Friends join over the internet via the share address while the server runs — no port forwarding. The address looks like yourname.connect.minekube.net.\r
server-connect-enable = Enable Connect\r
server-connect-disable = Disable Connect\r
server-connect-install = Install Plugin\r
server-connect-remove = Remove Connect\r
server-connect-enabled-toast = Minekube Connect enabled — the plugin installs on the next server start.\r
server-connect-disabled-toast = Minekube Connect disabled.\r
server-connect-removed = Minekube Connect plugin removed.\r
# server control panel\r
servers-manage = Manage\r
server-tab-console = Console\r
server-tab-files = Files\r
server-tab-properties = Properties\r
server-tab-startup = Startup\r
server-tab-backups = Backups\r
server-tab-network = Network\r
server-metric-cpu = CPU\r
server-metric-memory = Memory\r
server-metric-disk = Disk\r
server-metric-uptime = Uptime\r
server-metric-state = State\r
server-metric-disk-hint = Total size of the server folder.\r
server-address-label = Server Address\r
server-address-copied = Server address copied.\r
server-copy-address = Copy server address\r
server-props-native-hint = Native servers keep their port in Pumpkin.toml — only server-port is applied here.\r
server-startup-preview = Startup command\r
server-startup-memory-min = Min memory (MiB)\r
server-startup-memory-max = Max memory (MiB)\r
server-startup-port = Port\r
server-startup-jvm-flags = Custom JVM flags\r
server-startup-jvm-hint = Space-separated; inserted before the memory flags.\r
server-startup-java = Java runtime\r
server-startup-java-hint = Blank picks the best auto-detected runtime for the server version.\r
server-startup-eula = Auto-accept the EULA\r
server-startup-eula-hint = Writes eula=true on start; off keeps acceptance pending until you edit eula.txt.\r
server-startup-running-block = Stop the server before editing its startup.\r
server-startup-saved = Startup saved — applied on the next start.\r
server-files-name = Name\r
server-files-size = Size\r
server-files-modified = Modified\r
server-files-new-folder = New Folder\r
server-files-folder-name = Folder name\r
server-files-folder-created = Folder created.\r
server-files-upload = Upload Files\r
server-files-uploaded = { $count } file(s) uploaded.\r
server-files-archive = Archive Selected\r
server-files-archived = Archived to { $name }\r
server-files-delete-selected = Delete Selected\r
server-files-delete-confirm = Delete { $count } selected entries?\r
server-files-deleted = { $count } item(s) deleted.\r
server-files-not-editable = Only text configs can be edited here — use Open Folder for other files.\r
server-files-empty = This folder is empty.\r
server-files-editor-title = Text editor\r
server-files-unsaved = Unsaved changes\r
server-files-discard = Discard\r
server-files-saved = File saved.\r
server-backups-desc = Backups zip the world and identity configs into the server's backups folder.\r
server-backups-create = Create Backup\r
server-backups-created = Created\r
server-backups-created-toast = Backup created.\r
server-backups-empty = No backups yet.\r
server-backups-restore = Restore backup?\r
server-backups-restore-confirm = Restore { $name } over the current server files?\r
server-backups-restored = Backup restored — restart the server to apply.\r
server-backups-delete-confirm = Delete { $name }?\r
server-network-connect-desc = Minekube Connect gives this server a public share address. Enable it in the creation wizard.\r
\r
## New server wizard\r
\r
newserver-title = New Server\r
newserver-aria = New server\r
newserver-step1 = Pick the server software.\r
newserver-checking = Checking available versions…\r
newserver-cpu = Host CPU target: { $target } — native builds are matched to it ({ $label }).\r
newserver-step2 = Pick the version for { $software }.\r
newserver-fetching = Fetching versions…\r
newserver-step3 = Name, port and memory.\r
newserver-name = Server name\r
newserver-name-placeholder = My Server\r
newserver-port = Port\r
newserver-memory = Memory: { $min }-{ $max } MiB\r
newserver-max-below-min = Max memory is below min — the flag is skipped.\r
newserver-step4 = Who can reach the server?\r
newserver-local = Local Only\r
newserver-local-desc = LAN and localhost — no tunnel.\r
newserver-connect = Enable Minekube Connect Tunnel\r
newserver-connect-desc = Friends join over the internet without port forwarding (connect.minekube.com).\r
newserver-offline = Offline Mode (online-mode=false)\r
newserver-offline-desc = Allows cracked / third-party clients. TwilightMC recommends AuthMeReloaded for these servers.\r
newserver-offline-warning = Offline Server Notice: With online-mode=false, anyone can connect using any username or spoof administrator UUIDs. You can 1-click install AuthMeReloaded from the server card afterwards.\r
newserver-create = Create Server\r
newserver-creating = Creating…\r
newserver-next-networking = Next: Networking\r
newserver-next = Next\r
newserver-back = Back\r
software-paper-note = High-performance Bukkit server\r
software-purpur-note = Paper fork, maximum configurability\r
software-vanilla-note = Official Mojang server\r
software-fabric-note = Lightweight mod loader\r
software-pumpkin-note = Multithreaded native server\r
software-velocity-note = Modern proxy (no world)\r
software-forge-note = Mod loader — auto-installer\r
software-neoforge-note = Mod loader, auto-installer\r
software-steel-note = Native server, auto-download\r
\r
## BareBones gate\r
\r
barebones-title = BareBones Template required\r
barebones-aria = BareBones Template required\r
barebones-message = CleanroomMC requires the BareBones Template (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) to boot 1.12.2 safely.\r
barebones-install = Install core mods from Modrinth — no key needed\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime for 1.12.2 (forge)\r
barebones-import = Import Downloaded .zip…\r
barebones-import-note = CurseForge pack zip (manifest.json + overrides/)\r
barebones-open = Open BareBones Template on CurseForge\r
barebones-open-note = Download the zip there, then import it above\r
barebones-scalar = Scalar Legacy is CurseForge-only: the 1-click install covers the other three and the gate passes without it.\r
barebones-close = Close\r
barebones-launch = Launch 1.12.2\r
barebones-installed =\r
    Installed { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
barebones-scalar-note = Scalar Legacy is CurseForge-only and was skipped — the gate is satisfied without it. Import the full BareBones zip if you want it too.\r
barebones-imported =\r
    Imported { $name } { $version }: { $count } { $count ->\r
        [one] override file\r
       *[other] override files\r
    }.\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] listed mod file was\r
       *[other] listed mod files were\r
    } not downloaded — add a CurseForge API key in Settings > API Keys to fetch them automatically.\r
barebones-import-filter = CurseForge modpack\r
barebones-import-title = Import a CurseForge modpack zip\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
install-modpack-drop = Drop an .mrpack or .twpack here\r
install-modpack-or-paste = or paste its path / URL below\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack  |  https://modrinth.com/…\r
install-modpack-installing = Installing…\r
install-modpack-install = Install .mrpack\r
delete-title = Delete instance\r
delete-body = Delete { $name } and all of its game files?\r
delete-move-trash = Move to Trash\r
delete-move-trash-title = Moves the folder into .twilight-trash next to the instances root\r
delete-permanently = Delete Permanently\r
delete-permanently-title = Removes this instance directory permanently\r
prompt-rename-title = Rename instance\r
prompt-rename-message = Choose a new display name for { $name }.\r
prompt-rename-placeholder = Instance name\r
prompt-rename-confirm = Rename\r
dialog-export-instance = Export instance\r
dialog-export-twpack = Export instance as .twpack\r
dialog-export-zip = Export instance as .zip\r
filter-zip-archive = Zip archive\r
filter-twilight-pack = Twilight pack\r
filter-images = Images\r
filter-mods = Mods\r
edit-add-mods-title = Add mods\r
dev-warning-banner = Unsupported / Developer Mode: Unsigned developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, and --developer-single-player are unsupported and may corrupt worlds or break saves.\r
dev-copy-command-unredacted = Copy Unredacted Launch Command (contains tokens)\r
dev-copied-command-unredacted = Unredacted launch command copied — keep it private.\r
dev-unredacted-warning = This command contains live session tokens. Copy it only for local debugging and never share it.\r
dev-provenance = Provenance\r
settings-dev-horizon = Horizon developer flags\r
settings-dev-horizon-desc = These flags affect Horizon (native Rust) launches only, and are injected only while Developer Mode is enabled.\r
settings-dev-horizon-offline = Set HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)\r
settings-dev-horizon-single-player = Pass --developer-single-player\r
settings-dev-horizon-allow-unsigned = Allow unsigned or local build-from-source Horizon binaries\r
settings-dev-rss = Launcher process RSS\r
settings-dev-cas-blobs = CAS blobs\r
settings-dev-cas-size = CAS size\r
settings-dev-last-launch = Last launch phases\r
settings-dev-phase-preflight = Preflight\r
settings-dev-phase-assets = Assets\r
settings-dev-phase-natives = Natives\r
settings-dev-phase-spawn = Spawn\r
settings-dev-phase-total = Total\r
settings-dev-ms = { $value } ms\r
settings-dev-no-launch = No launch measured yet.\r
settings-dev-history = Developer launch history\r
settings-dev-history-desc = Bounded provenance log for launches made in Developer Mode.\r
settings-dev-history-clear = Clear history\r
settings-dev-history-clear-confirm = Clear all recorded developer launches?\r
settings-dev-history-cleared = Developer launch history cleared.\r
settings-dev-history-empty = No developer launches recorded.\r
settings-dev-history-flags = Flags\r
settings-dev-config-redacted = Sensitive keys and tokens are redacted automatically.\r
dev-mode-tap-hint = Tap { $remaining } more times to unlock Developer Mode.\r
dev-mode-disabled = Developer Mode disabled.\r
dev-mode-active = Developer Mode\r
dev-mode-badge = Developer\r
settings-dev-master = Enable App Developer Mode\r
settings-dev-master-desc = Master switch for diagnostics, debug flags and Horizon developer provenance. Turning it off hides every developer tool immediately.\r
about-brand-title = TwilightMC { $channel } v{ $version }\r
about-workspace = Workspace v{ $version }\r
about-host = Host { $os } / { $arch }\r
about-updates-title = Updates\r
about-updates-desc = Updates are always your choice: TwilightMC never polls a server in the background or installs anything without your click.\r
about-updates-deferred = A manual, channel-aware "Check for Updates" button is on the pre-Beta roadmap. Until then, use the releases page to review tags and checksums.\r
about-update-channel = Update channel\r
about-update-check = Check for Updates\r
about-update-checking = Checking GitHub Releases…\r
about-update-current = Current version: { $version }\r
about-update-latest = Latest on { $channel }: { $tag }\r
about-update-newer = A newer release is available.\r
about-update-current-ok = You are up to date on this channel.\r
about-update-open = Open Release Page\r
about-update-notes = Release notes\r
about-update-error = Update check failed: { $error }\r
about-update-checksums = Verify checksums.sha256 before running any downloaded build.\r
about-channels-title = Channel overview\r
about-channel-stable = Stable\r
about-channel-stable-desc = Fully supported releases; bug fixes land only on the latest Stable minor.\r
about-channel-star = Star (Beta)\r
about-channel-star-desc = Feature-complete freeze from the beta branch; only bug fixes and polish land there.\r
about-channel-bolide = Bolide (Alpha)\r
about-channel-bolide-desc = Fast-moving preview builds; formats and flags may change between versions.\r
about-channel-snapshot = Snapshot\r
about-channel-snapshot-desc = Rolling build from main, replaced on every push; never patched.\r
about-ecosystem-title = Ecosystem & support\r
about-link-issues = Report a bug\r
about-link-crowdin = Crowdin translations\r
about-link-cas = twilight-cas on crates.io\r
about-link-discord = Discord community\r
about-support-title = Voluntary support\r
about-support-desc = TwilightMC is free, ad-free and telemetry-free: cosmetics are never sold. Ko-fi contributions are voluntary and go toward future code-signing costs.\r
about-security-title = Security & licensing\r
about-security-desc = Binaries are unsigned. Verify downloads against checksums.sha256 and reproduce them from the public GitHub Actions workflows before running.\r
about-license-desc = Multi-tier licensing: utility crates (including twilight-cas) are Apache-2.0; the launcher and app crates are AGPL-3.0-or-later.\r
about-credits-desc = Credits: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin and Twitter Twemoji (CC-BY 4.0); thanks to cheryy_on_top and mimoji for the Blind/Deaf accessibility inspiration.\r
about-credits-discord = Sabatank Discord\r
\r
## Java auto-download (Adoptium)\r
\r
settings-java-autodownload-title = Auto-Download Java (Adoptium)\r
settings-java-autodownload-desc = Install a Temurin JRE (JDK fallback) from Adoptium into the configured Java Runtimes folder. The published SHA-256 checksum is verified before the archive is unpacked.\r
java-download-major = Java major\r
java-download-action = Download & Install\r
java-download-working = Downloading Java { $major }…\r
java-download-done = Installed Java { $major }: { $path }\r
java-download-error = Download failed: { $error }\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-crash-title = Anonymized crash reports\r
settings-crash-desc = Off by default. Nothing is ever collected or sent in the background: a crash opens a preview of the scrubbed report and you decide whether to copy it, open an issue or send it.\r
settings-crash-enabled = Enable sending (still requires an explicit click)\r
settings-crash-prompt = Show the crash preview after a game crash\r
settings-crash-endpoint = Custom crash-report endpoint (optional)\r
settings-crash-endpoint-hint = Leave blank for copy-only: the launcher never makes a network request on its own.\r
settings-crash-saved = Crash report settings saved.\r
crash-title = Crash report (anonymized)\r
crash-warning = Review every line below. Nothing is sent unless you click Send.\r
crash-no-endpoint = No endpoint configured — copy the report and open a GitHub issue instead.\r
crash-disable = Do not ask again\r
crash-copy = Copy Anonymized Report\r
crash-copied = Copied to clipboard.\r
crash-issues = Open GitHub Issues\r
crash-send = Send Anonymized Report\r
crash-sending = Sending…\r
crash-sent = Report sent.\r
crash-error = Could not send report: { $error }\r
crash-close = Close\r
`;export{e as default};
