const e=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Abbrechen\r
\r
common-save = Speichern\r
\r
common-close = Schließen\r
\r
common-open = Öffnen\r
\r
common-reset = Zurücksetzen\r
\r
common-restore = Wiederherstellen\r
\r
common-delete = Löschen\r
\r
common-clear = Leeren\r
\r
common-copy = Kopieren\r
\r
common-rename = Umbenennen\r
\r
common-back = Zurück\r
\r
common-next = Weiter\r
\r
common-add = Hinzufügen\r
\r
common-retry = Wiederholen\r
\r
common-refresh = Aktualisieren\r
\r
common-loading = Laden...\r
\r
common-unknown = unbekannt\r
\r
common-none = nichts\r
\r
common-on = an\r
\r
common-off = aus\r
\r
common-active = Aktiv\r
\r
common-default = Standard\r
\r
common-custom = individuell\r
\r
common-ok = OK\r
\r
backend-unavailable = Tauri Backend in dieser Vorschau nicht verfügbar.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Warnung\r
\r
alert-cancel = Abbrechen\r
\r
alert-ok = OK\r
\r
toast-dismiss = Zum Verwerfen klicken\r
\r
toast-region-label = Benachrichtigungen\r
\r
toast-logs-copied = Protokolle in die Zwischenablage kopiert.\r
\r
toast-copy-failed = Kopieren fehlgeschlagen: { $error}\r
\r
toast-launch-failed = Start fehlgeschlagen: { $error}\r
\r
toast-renamed = Umbenannt in { $name}.\r
\r
toast-rename-failed = Umbenennen fehlgeschlagen: { $error}\r
\r
toast-exported-twpack = Exportiert { $name } als .twpack.\r
\r
toast-export-failed = Export fehlgeschlagen: { $error}\r
\r
toast-shortcut-created = Verknüpfung erstellt: { $path}\r
\r
toast-shortcut-failed = Verknüpfung fehlgeschlagen: { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Instanzen\r
\r
nav-servers = Server & P2P\r
\r
nav-downloads = Downloads\r
\r
nav-settings = Einstellungen\r
\r
nav-accounts = Konten\r
\r
nav-add-instance = Instanz hinzufügen\r
\r
nav-manage-accounts = Konten verwalten\r
\r
nav-manage-signin = verwalten & anmelden\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Seitenleiste einklappen\r
\r
nav-back-instances-title = Zurück zur Instanzbibliothek\r
\r
mode-launcher = Launcher\r
\r
mode-client = Client\r
\r
status-ready = Bereit\r
\r
status-launching = Läuft { $name }…\r
\r
status-launching-server = Führe { $name } → { $server }…\r
\r
status-launching-world = Führe { $name } → Welt "{ $world }"…\r
\r
status-launch-failed = Start fehlgeschlagen\r
\r
status-modpack-installed = Modpack installiert.\r
\r
status-instance-trash = Instanz in den Papierkorb verschoben.\r
\r
status-instance-deleted = Instanz gelöscht.\r
\r
status-moved-group = { $name } nach { $group } verschoben.\r
\r
status-ungrouped = { $name } ist ungrouted.\r
\r
status-copied = { $name } kopiert.\r
\r
status-copy-failed = Kopieren fehlgeschlagen: { $error}\r
\r
status-renamed = Benannt { $name } in { $newName}.\r
\r
status-exported = Exportiert nach { $path}.\r
\r
status-packing = Verpackung mit 7z…\r
\r
status-shortcut-created = Verknüpfung erstellt: { $path}\r
\r
status-instance-created = Instanz { $name } erstellt.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Dateiauswahl in diesem Build nicht verfügbar.\r
\r
status-java-saved = Java-Einstellungen gespeichert.\r
\r
status-folders-updated = Ordner aktualisiert.\r
\r
status-staging-cleaned = Staging bereinigt.\r
\r
page-instances-title = Instanzen\r
\r
page-instances-subtitle = Deine Bibliothek — öffne den Assistenten oder lege ein Päckchen.\r
\r
page-servers-title = Server & P2P\r
\r
page-servers-subtitle = Erstelle und führe lokale Server mit dem Minekube Connect Tunnel.\r
\r
page-downloads-title = Downloads\r
\r
page-downloads-subtitle = Direkte Downloads landen in einem späteren Meilenstein.\r
\r
header-back-instances = Zurück zu den Instanzen\r
\r
action-add-instance = Instanz hinzufügen\r
\r
action-instance-folder = Instanzordner\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Einstellungen\r
\r
filter-instances = Filterinstanzen…\r
\r
console-title = Konsolen-Drawer (Echtzeit-Protokolle)\r
\r
console-running = läuft\r
\r
console-clear = Leeren\r
\r
console-copy = Kopieren\r
\r
console-kill = Beenden\r
\r
console-hide = Verstecken\r
\r
console-collapse = Konsole einklappen\r
\r
console-expand = Konsole ausklappen\r
\r
console-collapse-short = Einklappen\r
\r
console-kill-title = Beende den Spielprozess\r
\r
console-empty = Die Ausgabe des Spiels erscheint hier, sobald du startest.\r
\r
console-kill-requested = töten angefordert\r
\r
console-exit-code = Launcher entdeckte, dass der Prozess mit dem Exit-Code { $code }, oder 0x{ $hex } beendet wurde.\r
\r
## Instance grid and card\r
\r
grid-aria = Instanzen\r
\r
grid-no-match = Keine Instanzen stimmen mit "{ $query }" überein.\r
\r
grid-empty-title = Noch keine Instanzen\r
\r
grid-empty-body = Erstellen Sie eine aus einer Versionsliste oder legen Sie eine .mrpack / .twpack in den Assistenten.\r
\r
grid-add = Instanz hinzufügen\r
\r
instance-never-played = Nie gespielt\r
\r
instance-menu = Menü\r
\r
instance-play = Spielen\r
\r
instance-edit = Instanz bearbeiten\r
\r
instance-open-folder = Ordner öffnen\r
\r
instance-view-logs = Logs einsehen\r
\r
instance-delete = Löschen\r
\r
instance-meta-never = Minecraft { $version }\r
\r
instance-meta-played = Minecraft { $version }, { $date } das letzte mal gespielt, insgesamt { $duration } gespielt\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] Mods\r
    } installiert\r
\r
instance-name = Name der Instanz\r
\r
## Instance context panel\r
\r
ctx-aria = Ausgewählte Instanzdetails\r
\r
ctx-close-title = Panel schließen (Esc)\r
\r
ctx-close-aria = Auswahl löschen und die Instanzleiste schließen\r
\r
ctx-change-icon-title = Instanz-Symbol ändern\r
\r
ctx-change-icon-aria = Symbol für diese Instanz ändern\r
\r
ctx-rename-title = Instanz umbenennen\r
\r
ctx-rename-aria = Instanz umbenennen\r
\r
ctx-group = Gruppe\r
\r
ctx-launch-title = { $name } starten\r
\r
ctx-launch-running = Ein Spiel läuft bereits\r
\r
ctx-kill-title = Laufendes Spiel stoppen\r
\r
ctx-change-group-title = Diese Instanz in eine andere Gruppe verschieben\r
\r
ctx-group-none = Keine Gruppe\r
\r
ctx-new-group = Neue Gruppe…\r
\r
ctx-add-group = Hinzufügen\r
\r
ctx-folder-title = Öffnet den Instanzordner\r
\r
ctx-folder-unknown = Speicher unbekannt\r
\r
ctx-export-zip-title = Diese Instanz als .zip exportieren\r
\r
ctx-export-twpack-title = Exportiere diese Instanz als komprimierte .twpack (7z)\r
\r
ctx-copy-title = Diese Instanz klonen\r
\r
ctx-shortcut-title = Erstellen Sie eine Desktop-Verknüpfung, die diese Instanz startet\r
\r
action-launch = Starten\r
\r
action-kill = Beenden\r
\r
action-edit = Bearbeiten\r
\r
action-change-group = Gruppe ändern\r
\r
action-folder = Ordner\r
\r
action-export = Exportieren\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Kopieren\r
\r
action-delete = Löschen\r
\r
action-shortcut = Verknüpfung erstellen\r
\r
action-rename = Umbenennen\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [one] { $hours } Stunde\r
       *[other] { $hours } Stunden\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [one] { $minutes } Minute\r
       *[other] { $minutes } Minuten\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } Sekunde\r
       *[other] { $seconds } Sekunden\r
    }\r
\r
## Client mode\r
\r
client-no-account = Kein Konto ausgewählt\r
\r
client-no-account-body = Wähle oder erstelle einen Account, um deinen Charakter hier zu sehen.\r
\r
client-open-accounts = Kontoverwaltung öffnen\r
\r
client-skin-title = Skin PNG tauschen\r
\r
client-cape-title = Tausche das Kap PNG\r
\r
client-reset-title = Zurück zum Standard-Look\r
\r
client-skin = Skin…\r
\r
client-cape = Kap…\r
\r
client-reset = Zurücksetzen\r
\r
client-quick-launch = Schnellstart\r
\r
client-no-instances = Noch keine Instanzen\r
\r
client-console-title = Konsolen-Schublade öffnen\r
\r
client-console = Konsole\r
\r
client-launch = SPIEL LAUNCHEN\r
\r
client-game-running = SPIELER…\r
\r
client-no-instance = keine Instanz ausgewählt\r
\r
client-my-servers = Meine Server\r
\r
client-servers-note = nur du entscheidest, was hier lebt\r
\r
client-join = Beitreten\r
\r
client-join-title = Schließe dich { $address } mit { $instance } an\r
\r
client-remove-pin = Von meinen Servern entfernen\r
\r
client-no-pins = Noch keine angehefteten Server — füge einen unten hinzu.\r
\r
client-pin-name = Name\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = Pin\r
\r
client-pin-invalid = Adresse muss ein Hostname sein (optional host:port).\r
\r
accounts-overview = Übersicht\r
\r
accounts-add = Konto hinzufügen\r
\r
accounts-saved = Gespeicherte Konten\r
\r
accounts-sections-aria = Accounts Sektionen\r
\r
accounts-overview-title = Kontoübersicht\r
\r
accounts-overview-desc = Das Zeichen startet mit der äußeren Schicht des Hütes/der Jacke.\r
\r
accounts-preview-title = Vorschau { $name}\r
\r
accounts-active-badge = AKTIV\r
\r
accounts-uuid = Profil-UUID\r
\r
accounts-skin-source = Skin-Quelle\r
\r
accounts-cape = Kap\r
\r
accounts-renewable = Erneuerbares Token\r
\r
accounts-skin-default = Standard (Steve/Alex)\r
\r
accounts-skin-custom = benutzerdefinierter Skin\r
\r
accounts-cape-custom = eigenes Kap\r
\r
accounts-none = nichts\r
\r
accounts-token-yes = ja — Lautlose Aktualisierung verfügbar\r
\r
accounts-token-no = o\r
\r
accounts-empty-title = Noch keine Konten\r
\r
accounts-empty-body = Fügen Sie ein Offline-Profil hinzu, melden Sie sich mit Ely.by oder Microsoft an oder weisen Sie auf einen beliebigen Yggdrasil-Server — alles lebt im Abschnitt Konto hinzufügen.\r
\r
accounts-add-one = Konto hinzufügen\r
\r
accounts-add-title = Konto hinzufügen\r
\r
accounts-add-desc = Offline-Profile, Ely.by (Browser oder Gerätecode), Microsoft und benutzerdefinierte Yggdrasil-Server.\r
\r
accounts-saved-title = Gespeicherte Konten\r
\r
accounts-saved-desc = Legen Sie das aktive Profil fest, erneuern Sie Token leise und bearbeiten Sie Skins — oder entfernen Sie Konten.\r
\r
account-type-offline = Offline\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.von\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Skin & Cap\r
\r
account-refresh-title = Token dieses Kontos stillschweigend erneuern\r
\r
account-refreshing = Aktualisiere…\r
\r
account-refresh = Token aktualisieren\r
\r
account-set-active = Aktiv setzen\r
\r
account-remove = Entfernen\r
\r
accounts-remove-confirm-title = { $name}?\r
\r
accounts-remove-confirm = Dieses Konto und seine gespeicherten Skin-Daten werden aus dem Launcher entfernt. Sie können es später erneut hinzufügen.\r
\r
accounts-removed = Konto entfernt\r
\r
account-no-accounts = Noch keine Konten — füge einen oben hinzu.\r
\r
account-skin-label = Skin:\r
\r
account-cape-label = Kap:\r
\r
account-editor-save = Speichern\r
\r
account-editor-clear = Leeren\r
\r
choose-skin = Wähle ein Skin PNG\r
\r
choose-cape = Wählen Sie ein Bild PNG\r
\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = Offline\r
\r
signin-tab-elyby = Ely.von\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Eigene\r
\r
signin-offline-placeholder = Offline-Benutzername (3-16 Buchstaben, Ziffern, _)\r
\r
signin-offline-uuid = JVM UUID v3 Vorschau:\r
\r
signin-offline-note = Kein Passwort, keine Überprüfung — das Spiel läuft als dieser Benutzername mit einer deterministischen Offline-UUID.\r
\r
signin-add = Hinzufügen\r
\r
signin-ms = Mit Microsoft anmelden\r
\r
signin-ms-note = Ein Gerätecode öffnet das Anmeldeformular unter microsoft.com/link — kein Passwort wird jemals in den Launcher eingegeben.\r
\r
signin-requesting = Gerätecode… wird angefordert\r
\r
signin-enter-code = Geben Sie diesen Code an\r
\r
signin-device-code = Gerätecode\r
\r
signin-copied = Kopiert\r
\r
signin-copy-code = Code kopieren\r
\r
signin-restart = Neustart\r
\r
signin-waiting = Warten auf das Abschließen der Anmeldung in…\r
\r
signin-signed-in = Eingeloggt - Konto gespeichert.\r
\r
signin-ely-done = Eingeloggt - das Ely.by Konto wird gespeichert und aktiv.\r
\r
signin-another = Ein anderes Konto anmelden\r
\r
signin-ely-title = Mit Ely.by anmelden\r
\r
signin-ely-browser = Mit Browser anmelden (empfohlen)\r
\r
signin-ely-waiting = Warte auf den Browser…\r
\r
signin-ely-browser-note = Öffnet account.ely.by in Ihrem Browser und gibt automatisch zurück — kein Passwort gibt jemals den Launcher ein.\r
\r
signin-ely-device = Gerätecode verwenden\r
\r
signin-ely-open = Seite öffnen\r
\r
signin-ely-classic = Klassischer Login (Fallback) — Benutzername & Passwort\r
\r
signin-ely-classic-note = Deine Haut, Cap und UUID kommen direkt von Ely.by. Startet den SHA-256 verifizierten authlib-injector Agent mit dem Ziel authserver.ely.by — keine URL zur Konfiguration.\r
\r
signin-username-email = Ely.by Benutzername oder E-Mail\r
\r
signin-password = Passwort\r
\r
signin-signing-in = Anmelden…\r
\r
signin-sign-in = Anmelden\r
\r
signin-custom-url = Server-URL (authlib-injector)\r
\r
signin-custom-username = Benutzername (3-16 Buchstaben, Ziffern, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Kap-PNG:\r
\r
signin-add-custom = Benutzerdefiniertes Konto hinzufügen\r
\r
signin-custom-note = Der Launcher holt den SHA-256 verifizierten authlib-injector Agent automatisch in <shared>/libraries/ beim nächsten Start dieses Kontos ab.\r
\r
## Settings\r
\r
settings-sections-aria = Einstellungsbereiche\r
\r
settings-back-title = Zurück zur Instanzbibliothek\r
\r
settings-appearance = Erscheinung\r
\r
settings-java = Java & Speicher\r
\r
settings-horizon = Horizon-Motor\r
\r
settings-storage = Ordner\r
\r
settings-api = Dienste\r
\r
settings-accessibility = Bedienungshilfen\r
\r
settings-about = Über & Updates\r
\r
settings-accounts-title = Öffne die eigene Account-Seite\r
\r
settings-appearance-title = Erscheinung\r
\r
settings-appearance-desc = Theme-Modus und der Akzent, der den gesamten Launcher neu einfärbt.\r
\r
settings-theme = Thema\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Dunkler Boden\r
\r
settings-light-ground = Heller Boden\r
\r
settings-accent = Akzentfarbe\r
\r
settings-icon-pack = Icon-Paket\r
\r
settings-icon-pack-desc = Die Glyph, die im Launcher verwendet wird. Fluent (Auto) folgt dem Theme.\r
\r
pack-hint-fluent-auto = Freesm-Fluent · folgt dem Theme\r
\r
pack-hint-fluent = Freesm fließend · leichte Tinte\r
\r
pack-hint-fluent_dark = Freesm Flüssigkeit · weiße Tinte\r
\r
pack-hint-breeze_dark = Prism · KDE Breeze dunkel\r
\r
pack-hint-breeze_light = Prism · KDE-Brise Licht\r
\r
pack-hint-pe_colored = Prism · Vollfarbige PE\r
\r
pack-hint-twemoji = Emoji Glyphen · der klassische Look\r
\r
theme-preset-twilight-dark = Twilight dunkel\r
\r
theme-preset-twilight-light = Twilight hell\r
\r
theme-preset-catppuccin-latte = Catppuccin Latte\r
\r
theme-preset-catppuccin-frappe = Catppuccin Frappé\r
\r
theme-preset-catppuccin-macchiato = Catppuccin Macchiato\r
\r
theme-preset-catppuccin-mocha = Catppuccin Mocha\r
\r
theme-preset-nord = Nord\r
\r
theme-preset-tokyo-night = Tokyo Night\r
\r
theme-preset-gruvbox-dark = Gruvbox Dunkel\r
\r
theme-preset-gruvbox-light = Gruvbox Licht\r
\r
theme-preset-high-contrast = Hoher Kontrast\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Flüssiges Licht\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Brise dunkel\r
\r
icon-pack-breeze_light = Brise Licht\r
\r
icon-pack-pe_colored = Prism PE farbig\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Benutzerdefiniertes Theme erstellen\r
\r
settings-custom-theme-desc = Erstelle deine eigene Palette; sie lebt in diesem Browser und tritt dem Raster oben bei.\r
\r
settings-theme-name = Theme-Name\r
\r
settings-ground-type = Bodentyp\r
\r
settings-dark = Dunkel\r
\r
settings-light = Hell\r
\r
settings-token-bg1 = Leinwand\r
\r
settings-token-bg2 = Oberfläche\r
\r
settings-token-bg3 = Subtil\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Text\r
\r
settings-token-fg2 = Text stumm\r
\r
settings-token-accent1 = Akzent\r
\r
settings-token-accent2 = Stern-Akzent\r
\r
settings-token-color-label = { $label } Farbe\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Aktives Theme klonen\r
\r
settings-save-theme = Theme speichern\r
\r
settings-import-export = Import / Export\r
\r
settings-theme-json = Ein exportiertes Theme JSON hier einfügen\r
\r
settings-export-draft = Entwurf exportieren\r
\r
settings-import-json = Aus JSON importieren\r
\r
settings-clone-title = Farben des aktiven Themes in den Builder kopieren\r
\r
settings-export-title = Schreibt den Builder Entwurf in das Feld\r
\r
settings-import-title = Speichert JSON als benutzerdefiniertes Theme im Feld und wendet es an\r
\r
settings-custom-loaded = Die Token des aktiven Themes wurden geladen — optimieren und speichern.\r
\r
settings-theme-saved = „{ $name}“.\r
\r
settings-theme-deleted = Theme gelöscht.\r
\r
settings-theme-exported = Theme JSON geschrieben unten — kopieren Sie es zum Teilen.\r
\r
settings-theme-expected = Ein Theme-Objekt erwartet.\r
\r
settings-theme-imported = Importiert “{ $name}”.\r
\r
settings-theme-import-failed = Import fehlgeschlagen: { $error}\r
\r
settings-delete-theme = Löschen { $name}\r
\r
settings-language = Sprache\r
\r
settings-language-desc = Wähle die Launcher-Sprache. Änderungen gelten sofort.\r
\r
language-en-US = Englisch (USA)\r
\r
language-vi-VN = Tie<unk> <unk> ng Vie<unk> <unk> t (In Bearbeitung)\r
\r
settings-language-translations-title = Hilf dabei, TwilightMC zu übersetzen\r
\r
settings-language-fluent-desc = Alle Zeichenketten sind Projektflöte .ftl Dateien in locales/<lang>/main.ftl. Übersetzungen sind Community-basierend auf Crowdin — fehlende Sprachen fallen zurück auf Englisch.\r
\r
settings-crowdin = Auf Crowdin übersetzen\r
\r
settings-java-title = Java & Speicher\r
\r
settings-java-desc = Welche JVM läuft das Spiel und wie viel Speicher es erhält.\r
\r
settings-java-runtime = Java Laufzeit\r
\r
settings-java-auto = Auto-Entdeckung (empfohlen)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Benutzerdefiniert — { $path}\r
\r
settings-java-probing = Probede Systemwurzel…\r
\r
settings-java-none = Keine Laufzeiten erkannt.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Benutzerdefiniertes Java… durchsuchen / hinzufügen\r
\r
settings-java-checking = Überprüfe…\r
\r
settings-java-apply = Anwenden\r
\r
settings-java-active = Aktive Laufzeit:\r
\r
settings-java-auto-lower = Auto-Entdeckung\r
\r
settings-java-not-applied = (Auswahl noch nicht angewendet)\r
\r
settings-java-added = Java { $major } hinzugefügt ({ $version})\r
\r
settings-java-applied = Angewendet. Start wird diese Laufzeit verwenden.\r
\r
settings-java-reverted = Zurückgesetzt auf Auto-Entdeckung.\r
\r
settings-java-active-badge = aktiv\r
\r
settings-memory-title = Speicherzuordnung\r
\r
settings-memory-hint = 0 = Launcher Standard. Empfohlen: 2048–4096.\r
\r
settings-save-java = Java-Einstellungen speichern\r
\r
settings-gc-preset = Müllsammler-Voreinstellung\r
\r
settings-gc-default = Standard (JVM Standard)\r
\r
settings-gc-auto = Auto (intelligent)\r
\r
settings-gc-zgc = Generatives ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = Aikars G1GC\r
\r
settings-gc-custom = Eigene\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Live-JVM-Flags Vorschau\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Wählen Sie eine Java ausführbare Datei\r
\r
filter-java = Jalta\r
\r
settings-horizon-title = Horizon-Motor\r
\r
settings-horizon-desc = Die einheimische Rust Engine. Instanzen, die mit dem Horizon Loader erstellt wurden, führen Vanille-Welten ohne JVM aus; der Launcher lädt und verifiziert Mojangs Assets vor jedem Start in den Shared Store. Die Binärdatei ist nie gebündelt – zeigen Sie den Launcher auf Ihren eigenen Build.\r
\r
settings-horizon-store = horizon-resources/ + assets/objects/…\r
\r
settings-horizon-binary = Horizon Binärdatei\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (leer = nicht konfiguriert)\r
\r
settings-horizon-browse = Durchsuchen…\r
\r
settings-horizon-save = Speichern\r
\r
settings-horizon-configured = Konfiguriert\r
\r
settings-horizon-not-configured = Nicht konfiguriert\r
\r
settings-horizon-missing = (Datei nicht gefunden)\r
\r
settings-horizon-saved = Gespeichert. Horizon-Instanzen werden mit diesem Programm gestartet.\r
\r
settings-horizon-cleared = geleert. Horizon-Instanzen können erst gestartet werden, wenn ein Binärprogramm gesetzt ist.\r
\r
settings-horizon-contract = Vertrag starten:\r
\r
settings-horizon-contract-note = Horizon Output-Streams in die Konsolen-Schublade; das Stoppen der Engine verwendet den gleichen Prozessbaum wie Java-Instanzen.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Installierte erkennen\r
\r
settings-horizon-detected = Erkannte Builds\r
\r
settings-horizon-none-detected = Keine lokale Version gefunden.\r
\r
settings-horizon-use = Benutzen\r
\r
settings-horizon-releases = Verfügbare Versionen\r
\r
settings-horizon-latest = Neueste stabil\r
\r
settings-horizon-install = Version installieren\r
\r
settings-horizon-installed = Installiert { $tag }. Es ist nun das aktive Horizon Binär.\r
\r
settings-horizon-no-platform = Für diese Plattform existiert kein veröffentlichtes Build.\r
\r
dev-mode-unlocked = Entwicklermodus freigeschaltet.\r
\r
settings-dev-title = Entwickler\r
\r
settings-dev-desc = Erweiterte Diagnose- und Debugging-Tools für Launcher und Mod-Entwickler. Änderungen betreffen jeden JVM-Start.\r
\r
settings-dev-hint = TwilightMC Version\r
\r
settings-dev-mode = Entwicklermodus\r
\r
settings-dev-mode-desc = Enthält Entwicklerwerkzeuge und ermöglicht den WebView-Inspector Shortcut (F12 / Strg+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modding & Debugging\r
\r
settings-dev-jdwp = JDWP Debugger (JVM starts)\r
\r
settings-dev-jdwp-port = JDWP-Port\r
\r
settings-dev-mixin = Mixin Debug-Export + ausführliche Protokollierung\r
\r
settings-dev-filesystem = Dateisystem & CAS-Diagnose\r
\r
settings-dev-symlinks = Unprivilegierte Symlinks\r
\r
settings-dev-symlinks-na = Nicht anwendbar auf dieser Plattform\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Link-Strategie\r
\r
settings-dev-refresh = Diagnose aktualisieren\r
\r
settings-dev-storage = Speicher & Staging\r
\r
settings-dev-inspect-config = Überprüfe twilight_config.json\r
\r
settings-dev-config-title = Rohe Launcher-Konfiguration\r
\r
settings-dev-close = Schließen\r
\r
dev-actions-title = Entwickleraktionen\r
\r
dev-copy-command = Rohes Start-Kommando kopieren\r
\r
dev-copy-id = Instanz ID / Slug kopieren\r
\r
dev-copy-path = Kopiere Speicherpfad\r
\r
dev-copied-command = Raw-Start-Befehl kopiert.\r
\r
dev-copied-id = Instanz ID kopiert.\r
\r
dev-copied-path = Speicherpfad kopiert.\r
\r
settings-choose-horizon = Wählen Sie die Binärdatei der Horizon Engine\r
\r
filter-executable = Ausführbar\r
\r
settings-folders-title = Ordner\r
\r
settings-folders-desc = Wo Instanzen, Bibliotheken, Mods und Downloads leben. Leere Eingaben halten die Standardeingabe im Anwendungsdatenordner.\r
\r
cas-title = Globale CAS & Kopieren Links\r
\r
cas-desc = Ein gemeinsam genutzter Content adressierter Store (uv-Stil) dedupliziert Mod Jars während des Starts während des Laufens – Mods Link aus dem CAS statt Duplizieren.\r
\r
cas-enable = CAS Hardlinks/Symlinks/Konjunktionen verwenden\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = CAS Größe: { $size}\r
\r
cas-refresh = Aktualisieren\r
\r
cas-optimize = Optimieren & Deduplicate Instanzen\r
\r
cas-done-deduplicate = Optimierte { $files } Datei(en) — zurückgeholt { $size}.\r
\r
cas-gc = Unbenutzten Cache bereinigen (GC)\r
\r
cas-done-gc = Entfernte { $count } ungenutzte CAS blob(s) ({ $size } zurückgefordert).\r
\r
settings-app-data = App-Datenordner\r
\r
settings-open-app-data = Öffnen Sie den App-Datenordner im Datei-Explorer\r
\r
settings-folder-default = (Standard)\r
\r
settings-folder-custom = (Brauch)\r
\r
settings-folder-reset-title = Zurück zum Standard-app-data Unterverzeichnis\r
\r
settings-folder-pick = Wähle ein Verzeichnis\r
\r
settings-folder-open = Diesen Ordner im Datei-Explorer öffnen\r
\r
settings-staging = Staging: { $path}\r
\r
settings-purge = Staging löschen\r
\r
settings-purge-title = Löscht den Staging-Bereich\r
\r
settings-purge-running = Nicht verfügbar, während ein Spiel läuft\r
\r
settings-folder-instances = Instanzen\r
\r
settings-folder-instances-hint = Instanz-Bibliothek; Übernahme eines bestehenden Prisms oder FreesmLauncher Shops, wenn vorhanden\r
\r
settings-folder-shared = Gemeinsame Bibliotheken & Assets\r
\r
settings-folder-shared-hint = Die Artefaktbibliothek startet Remis von\r
\r
settings-folder-versions = Versionen\r
\r
settings-folder-versions-hint = Versionsmetadaten & -gläser\r
\r
settings-folder-mods = Mods\r
\r
settings-folder-mods-hint = Zentraler Mods Ordner / Cache\r
\r
settings-folder-icons = Icons\r
\r
settings-folder-icons-hint = Eigene Instanz-Symbole\r
\r
settings-folder-java = Java Laufzeiten\r
\r
settings-folder-java-hint = Automatisch heruntergeladen Java\r
\r
settings-folder-skins = Skins\r
\r
settings-folder-skins-hint = Lokale Skins & kostenlose Capes Store\r
\r
settings-folder-downloads = Downloads\r
\r
settings-folder-downloads-hint = Downloads & temporäre Inszenierung\r
\r
settings-folder-servers = Server\r
\r
settings-folder-servers-hint = Server-Manager-Root (ein Ordner pro Server)\r
\r
settings-api-title = Dienste\r
\r
settings-api-desc = Optionale Schlüssel für Drittanbieter-APIs. Der Launcher arbeitet voll ohne sie — jeder Standardfluss ist ohne Schlüssel.\r
\r
settings-cf-key = CurseForge API-Schlüssel\r
\r
settings-cf-configured = (konfiguriert)\r
\r
settings-cf-not-set = (nicht gesetzt)\r
\r
settings-cf-desc = Optional: Holen Sie sich Ihren eigenen Schlüssel bei CurseForge for Studios, oder erhalten Sie einen über Freesm Launcher wenn Sie es bevorzugen. Wird vom in-app CurseForge Mod Browser verwendet und um Mods aus importierten CurseForge Paketen automatisch herunterzuladen; lokal gespeichert und nie gebündelt.\r
\r
settings-cf-enabled = CurseForge Integration aktivieren\r
\r
settings-cf-enabled-hint = Schaltet jeden Aufruf der CurseForge API aus. Keyless-Importe und Modrinth-Downloads funktionieren weiter.\r
\r
settings-cf-get-key = Holen Sie sich Ihren CurseForge API-Schlüssel auf console.curseforge.com\r
\r
settings-cf-placeholder-saved = •••••••••••• (gespeichert — Fügen Sie einen neuen Schlüssel zum Ersetzen ein)\r
\r
settings-cf-placeholder = CurseForge API-Schlüssel einfügen\r
\r
settings-cf-save-title = Speichere den CurseForge API-Schlüssel (leert ihn)\r
\r
settings-cf-saved = Gespeichert. Importierte CurseForge-Pakete lösen ihre Mod-Downloads.\r
\r
settings-cf-cleared = Entfernt. Der Null-Tastenfluss (Modrinth Core Mods + manueller Import) bleibt aktiv.\r
\r
settings-a11y-title = Bedienungshilfen\r
\r
settings-a11y-desc = Unterstützende Profile zur Anpassung von Vorschlägen, Installationen und Installation vor dem Start für Bildschirm-Leser und Bildunterschriftenbenutzer.\r
\r
settings-blind-title = Blind-Modus\r
\r
settings-blind-desc = Screen Reader & Audio Navigation. Vorschläge für Minecraft Access und Raum-Audio Mods auf Fabric; Fabric wird dringend über Vanilla oder Horizon empfohlen.\r
\r
settings-blind-aria = Blind-Modus (Bildschirmleser und Audio-Navigation): schlägt Minecraft Zugriff auf den Stoff vor und empfiehlt Stoffe über Vanilla oder Horizon\r
\r
settings-blind-toggle = Blind-Modus umschalten\r
\r
settings-deaf-title = Gehörloser Modus\r
\r
settings-deaf-desc = Closed captions & visual sound cues. Erzwingt showSubtitles:true in options.txt vor jedem Start und schlägt visual-sound Fabric Modi vor.\r
\r
settings-deaf-aria = Gehörloser Modus (geschlossene Bildunterschriften und visuelle Tonspues): Erzwingen Sie Subtitles in options.txt vor dem Start wahr und schlagen Sie vor, Visual-Sound Stoffmods zu verwenden\r
\r
settings-deaf-toggle = Gehörlos-Modus umschalten\r
\r
settings-a11y-status = Blind-Modus ist { $blind }. Taubmodus ist { $deaf}.\r
\r
settings-about-title = Über & Updates\r
\r
settings-about-desc = Erstelle Informationen und Projektverknüpfungen.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Releases (stable builds)\r
\r
settings-report = Ein Problem melden\r
\r
settings-kofi = Unterstützung für Ko-fi\r
\r
settings-about-footer = Ein Open-Source Minecraft-Launcher. Vanilla, Fabric und Quilt heute; mehr Lader landen in späteren Meilensteine.\r
\r
## Edit instance\r
\r
edit-sections-aria = Instanz-Abschnitte\r
\r
edit-back = Zurück zur Startseite\r
\r
edit-components = Versionskomponenten\r
\r
edit-mods = Mods\r
\r
edit-screenshots = Screenshots\r
\r
edit-logs = Logs\r
\r
edit-settings = Einstellungen\r
\r
edit-components-title = Versionskomponenten\r
\r
edit-components-desc = Der Versionsstapel mit dem diese Instanz gestartet wird.\r
\r
edit-components-mc = Minecraft { $version }\r
\r
edit-components-loader = Lader: { $loader}\r
\r
edit-components-last = Zuletzt gespielt: { $date}\r
\r
edit-components-never = nie\r
\r
edit-components-future = Das Umschalten der Versionskomponenten (up/downgrade mit Progression) landet in einem späteren Meilenstein.\r
\r
edit-mods-desc = Jeder .jar in diesem Mods Ordner umbenennt ihn an der Stelle um.\r
\r
edit-mods-installed = Installiert ({ $count})\r
\r
edit-filter-mods = Installierte Mods… filtern\r
\r
edit-get-more-mods-title = Durchsuchen und installieren Sie Mods direkt von Modrinth\r
\r
edit-get-more-mods = Hol dir mehr Mods\r
\r
edit-enable = Aktivieren\r
\r
edit-disable = Deaktivieren\r
\r
edit-delete-mod = Löschen { $name}\r
\r
edit-mods-loading = Mods… laden\r
\r
edit-mods-empty = Keine Mods installiert — Benutzen Sie Add Mod um .jar Dateien auszuwählen, oder Get More Mods.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Mods Ordner öffnen\r
\r
edit-open-mods-title = Öffnet den Instanz Mods Ordner\r
\r
edit-worlds = Welten\r
\r
edit-worlds-title = Welten\r
\r
edit-worlds-desc = Einzelspieler-Welten in minecraft/saves. Backups sind Zip-Archive im Ordner der Instanz-Backups.\r
\r
worlds-installed = Welten ({ $count})\r
\r
worlds-launch = Spielen\r
\r
worlds-launch-title = Startet das Spiel direkt in { $name}\r
\r
worlds-backup = Sichern\r
\r
worlds-backup-title = Zips { $name } in den Sicherungsordner\r
\r
worlds-backup-done = Gespeichert { $name } → { $path}\r
\r
worlds-loading = Lade Welten…\r
\r
worlds-empty = Noch keine Welten — erstelle eine im Spiel und es taucht hier auf.\r
\r
worlds-backups = Sicherungen ({ $count})\r
\r
worlds-backups-empty = Noch keine Sicherungen — verwenden Sie Backup, um eine Welt zu komprimieren.\r
\r
worlds-open-backups = Sicherungsordner öffnen\r
\r
worlds-open-backups-title = Öffnet den Ordner für Instanz-Backups\r
\r
worlds-restore-title = Stellt die Welt in { $name } wieder in den Speicherordner zurück\r
\r
worlds-restore-confirm-title = Sicherungskopie wiederherstellen?\r
\r
worlds-restore-confirm = Wiederherstellen der Welt innerhalb { $name } ersetzt den aktuellen Weltordner mit dem gleichen Namen. Das Spiel sollte nicht ausgeführt werden.\r
\r
worlds-restore-done = Die Welt wurde von { $name } wiederhergestellt.\r
\r
edit-resourcepacks = Ressourcenpakete\r
\r
edit-resourcepacks-title = Ressourcenpakete\r
\r
edit-resourcepacks-desc = Pack-Archive in minecraft/resourcepacks, neueste zuerst.\r
\r
edit-shaderpacks = Shader-Pakete\r
\r
edit-shaderpacks-title = Shader-Pakete\r
\r
edit-shaderpacks-desc = Shader-Archive in minecraft/shaderpacks, neueste zuerst.\r
\r
packs-installed = Installiert ({ $count})\r
\r
packs-loading = Lade Pakete…\r
\r
packs-empty = Noch keine Pakete — laden Sie eines von Modrinth herunter oder importieren Sie eine .zip.\r
\r
packs-browse-packs = Ressourcenpakete auf Modrinth durchsuchen\r
\r
packs-browse-shaders = Shader Packs auf Modrinth durchsuchen\r
\r
packs-browse-title = Sucht Modrinth nach Paketen, die mit diesem Build kompatibel sind\r
\r
packs-add = Importiere .zip…\r
\r
packs-add-title = Zu importierende Paketarchive auswählen\r
\r
packs-open-packs = Ressourcenpakete-Ordner öffnen\r
\r
packs-open-packs-title = Öffnet den Ressourcenordner\r
\r
packs-open-shaders = Shader Packs Ordner öffnen\r
\r
packs-open-shaders-title = Öffnet den Ordner der Shaderpacks\r
\r
packs-download = Download\r
\r
packs-download-title = Lädt das ausgewählte Paket in den Paketordner\r
\r
packs-downloaded = { $name}.\r
\r
packs-delete-confirm-title = Dieses Paket löschen?\r
\r
packs-delete-confirm = Entfernt { $name } endgültig aus dem Packs-Ordner.\r
\r
packs-fonts-confirm-title = Ressourcenpaket enthält Schriften\r
\r
packs-fonts-confirm =\r
    { $name } enthält { $count } { $count ->\r
        [eine] Schriftartdatei\r
       *[weitere] Schriftartdateien\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 und neuere Versionen können Code aus einer bösartigen .ttf-Schriftart in einem Ressourcenpaket ausführen (Minecraft2Shell). Importiere nur Pakete, denen du vertraust.\r
\r
packs-fonts-confirm-action = Trotzdem importieren\r
\r
packs-fonts-cancelled = Import abgebrochen: { $name } enthält Schriftarten und wurde nicht kopiert.\r
\r
screenshots-copy-image = Bild kopieren\r
\r
screenshots-copy-path = Pfad kopieren\r
\r
screenshots-copied-image = Bild in die Zwischenablage kopiert.\r
\r
screenshots-copied-path = Pfad in die Zwischenablage kopiert.\r
\r
screenshots-open-folder = Ordner öffnen\r
\r
screenshots-copy-image-error = Screenshot ist noch nicht geladen.\r
\r
screenshots-preview-unavailable = Vorschau nicht verfügbar\r
\r
logs-copy-log = Log kopieren\r
\r
logs-copied-log = Log in die Zwischenablage kopiert.\r
\r
logs-empty-content = (leere Logdatei)\r
\r
logs-select-hint = Wählen Sie einen Log- oder Absturzbericht, um dessen Inhalt anzuzeigen.\r
\r
screenshots-delete-confirm-title = Diesen Screenshot löschen?\r
\r
screenshots-delete-confirm = Entfernt { $name } aus dem Screenshot-Ordner für immer.\r
\r
screenshots-deleted = Screenshot gelöscht.\r
\r
edit-screenshots-title = Screenshots\r
\r
edit-screenshots-desc = Jedes PNG in Minecraft/Screenshots, neueste zuerst.\r
\r
edit-screenshots-loading = Lade Screenshots…\r
\r
edit-screenshots-empty = Noch keine Screenshots — drücken Sie F2 im Spiel, um einen einzunehmen.\r
\r
edit-open-screenshots = Screenshots Ordner öffnen\r
\r
edit-open-screenshots-title = Öffnet den Screenshot-Ordner\r
\r
edit-logs-title = Logs\r
\r
edit-logs-desc = Logge Dateien in minecraft/logs, neueste zuerst. Live-Spielausgabe Rendert in der Konsolenschublade.\r
\r
edit-logs-loading = Lade Logs…\r
\r
edit-logs-empty = Noch keine Logdateien – Logs erscheinen nach dem ersten Start.\r
\r
edit-open-log-title = Öffnet diese Protokolldatei\r
\r
edit-open-console = Konsole öffnen\r
\r
edit-open-logs = Logs Ordner öffnen\r
\r
edit-open-logs-title = Öffnet den Log-Ordner\r
\r
edit-open-crash-reports = Absturzberichte\r
\r
edit-open-crash-reports-title = Öffnet den Ordner "Absturzberichte"\r
\r
edit-settings-title = Instanzeinstellungen\r
\r
edit-settings-desc = On-Disk-Layout dieser Instanz.\r
\r
edit-name = Name der Instanz\r
\r
edit-name-desc = Der Anzeigename im Raster und im Kontextfeld; die Ordner-ID bleibt erhalten.\r
\r
edit-game-folder = Spielordner: { $path}\r
\r
edit-mods-folder = Mods Ordner: { $path}\r
\r
edit-icon-title = Instanz-Symbol\r
\r
edit-icon-desc = Wähle ein gebündeltes Launcher-Icon, ein Twemoji oder ein benutzerdefiniertes Bild.\r
\r
edit-change-icon = Symbol… ändern\r
\r
edit-export-title = Exportieren\r
\r
edit-export-desc = Eine .zip speichert jede Datei wörtlich: A . wpack ist ein 7z-Paket von Mods, Konfigurationen, Resource und Shader Packs — Protokolle, Absturzberichte und Einheimische werden übersprungen.\r
\r
edit-export-zip = .zip exportieren\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Warnung (Fortgeschrittene Benutzer)\r
\r
edit-cleanroom-body = CleanroomMC läuft 1.12.2 auf modernem Java (21+). Benutze es NICHT wenn du nicht verstehst, wie es funktioniert — es ist anfällig für Abstürze und nur eine begrenzte Untermenge von Forge Mods unterstützt es.\r
\r
edit-future = Umbenennung, Laderumschaltung, und pro Instanz Java überschreibt Land in einem späteren Meilenstein. Benutzen Sie das Kontextfeld für Gruppen und Kopien.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] ist\r
       *[other] sind\r
    } noch nicht installiert — empfohlen für Ihr Zugangsprofil. Benötigte Abhängigkeiten (z.B. Fabric API) automatisch installieren.\r
\r
edit-assist-install = Empfohlene Barrierefreiheits-Mods installieren\r
\r
edit-assist-installing = Installiere…\r
\r
edit-assist-installed = Accessibility Mods installiert.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Veröffentlichungen\r
\r
wizard-type-snapshots = Schnappschüsse\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Experimente\r
\r
wizard-loader-none = Keine\r
\r
wizard-choose-icon = Instanz-Symbol auswählen\r
\r
wizard-change = Ändern\r
\r
wizard-icon = Symbol\r
\r
wizard-instance-name-version = Instanzname ({ $version})\r
\r
wizard-instance-name = Name der Instanz\r
\r
wizard-group = Gruppe\r
\r
wizard-no-group = Keine Gruppe\r
\r
wizard-loading-versions = Lade Versionsliste…\r
\r
wizard-retry = Wiederholen\r
\r
wizard-type-release = Freigabe\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Alpha\r
\r
wizard-type-experiment = Experiment\r
\r
wizard-version = Version\r
\r
wizard-released = Veröffentlicht\r
\r
wizard-type = Typ\r
\r
wizard-latest = neueste\r
\r
wizard-no-versions = Keine Versionen stimmen diesem Filter zu.\r
\r
wizard-search = Versionen… durchsuchen\r
\r
wizard-shown = { $count } angezeigt\r
\r
wizard-types = Typen\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Dieser Mod-Lader wird noch nicht unterstützt.\r
\r
wizard-no-loader = Kein Mod-Lader ausgewählt.\r
\r
wizard-horizon-note = Native Rust engine: startet Vanille-Welten ohne Java, mit dem verifizierten Asset-Store. Legen Sie den Binärpfad von Horizon unter Einstellungen > Horizon Engine vor dem ersten Start fest.\r
\r
wizard-cleanroom-title = Warnung (Fortgeschrittene Benutzer)\r
\r
wizard-cleanroom-body = CleanroomMC läuft 1.12.2 auf modernem Java (21+). Benutze es NICHT wenn du nicht verstehst, wie es funktioniert — es ist anfällig für Abstürze und nur eine begrenzte Untermenge von Forge Mods unterstützt es.\r
\r
wizard-cleanroom-version = Cleanroom läuft nur mit Minecraft 1.12.2 — wähle diese Version aus, um fortzufahren.\r
\r
wizard-legacy-warning = Legacy Fabric richtet sich gegen Minecraft { $version } und älter; neuere Versionen sollten regulären Stoff verwenden.\r
\r
wizard-legacy-recommended = Minecraft { $version } predates modern Fabric — Legacy Fabric ist der empfohlene Lader.\r
\r
wizard-blind-notice = Blind Mode Hinweis: Vanilla Minecraft's eingebauter Narrator fehlt es an 3D-Weltnavigation und Blockprüfung. Wir empfehlen dringend, Stoffe oder Quilt mit Minecraft Access auszuwählen.\r
\r
wizard-a11y-mods = Bedienungshilfen Mods\r
\r
wizard-a11y-installed = Installiert direkt nachdem die Instanz erstellt wurde.\r
\r
wizard-a11y-qfapi = Abhängigkeiten lösen durch QFAPI.\r
\r
wizard-loader-version = Laderversion\r
\r
wizard-loading-builds = Lade Builds…\r
\r
wizard-build-placeholder = version (leer = neueste Stable)\r
\r
wizard-build-unavailable = Build-Liste nicht verfügbar — geben Sie eine Version ein.\r
\r
wizard-latest-stable = Neueste stabil\r
\r
wizard-unstable = (instabil)\r
\r
wizard-help = Hilfe\r
\r
wizard-help-title = Öffnet das Projekt README\r
\r
wizard-selected = Minecraft ausgewählt { $version}\r
\r
wizard-pick = Wähle eine Version um fortzufahren\r
\r
wizard-create-title = Instanz erstellen\r
\r
wizard-creating = Erstelle…\r
\r
wizard-warning-icon = Instanz erstellt, aber das Icon konnte nicht angewendet werden: { $error}\r
\r
wizard-warning-group = Instanz erstellt, aber die Gruppe konnte nicht gesetzt werden: { $error}\r
\r
wizard-warning-group-append = Die Gruppe konnte nicht gesetzt werden: { $error}\r
\r
wizard-warning-mod = Instanz erstellt, aber { $mod } konnte nicht installiert werden: { $error}\r
\r
wizard-warning-mod-append = { $mod } konnte nicht installiert werden: { $error}\r
\r
wizard-platforms-aria = Instanzquellen\r
\r
wizard-custom = Eigene\r
\r
wizard-import = Importieren\r
\r
wizard-import-title = Instanz-Archiv importieren\r
\r
wizard-import-filter = Instanz-Archiv\r
\r
wizard-import-note = Prüfen Sie eine Prism/MultiMC oder CurseForge .zip, oder ein .mrpack / .twpack, dann wählen Sie den Instanznamen und die Gruppe.\r
\r
wizard-import-url = Archivpfad oder URL\r
\r
wizard-import-inspect = Prüfen\r
\r
wizard-import-inspecting = Prüfe…\r
\r
wizard-import-browse = Durchsuchen…\r
\r
wizard-import-source-required = Wählen Sie ein Archiv oder fügen Sie zuerst eine URL ein.\r
\r
wizard-import-preview-hint = Prüfe ein Archiv um eine Vorschau auf sein Format, die Minecraft-Version und den Mod-Loader anzuzeigen.\r
\r
wizard-import-format-prism = Prisma / MultiMC\r
\r
wizard-import-format-curseforge = CurseForge\r
\r
wizard-import-format-modrinth = Jörg\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Stoff\r
\r
wizard-import-loader-quilt = Quilt\r
\r
wizard-import-loader-forge = Schmieden\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Altes Stoff\r
\r
wizard-import-loader-cleanroom = Reinigungsraum\r
\r
wizard-import-loader-horizon = Horizont\r
\r
wizard-import-entries = { $count } Dateien\r
\r
wizard-import-overrides = { $count } Überschreibungen\r
\r
wizard-import-missing-title = Mods, die einen manuellen Download benötigen\r
\r
wizard-import-missing-hint = Es ist kein CurseForge API-Schlüssel konfiguriert oder der Autor blockiert Downloads von Drittanbietern. Öffnen Sie jedes Projekt in Ihrem Browser und legen Sie die Gläser im Mods Ordner der Instanz.\r
\r
wizard-import-open-mod = Projekt öffnen { $id}\r
\r
wizard-import-required = benötigt\r
\r
wizard-import-success = Importiert “{ $name}”.\r
\r
wizard-import-missing-status = { $count } Mod(s) benötigen noch einen manuellen Download.\r
\r
wizard-import-finish = Beenden\r
\r
wizard-import-install = Importiere Instanz\r
\r
wizard-import-installing = Importiere…\r
\r
wizard-coming-soon = Demnächst\r
\r
wizard-soon = Bald\r
\r
wizard-refresh = Aktualisieren\r
\r
wizard-refresh-versions-title = Lade die Minecraft-Versionsliste neu\r
\r
wizard-refresh-loaders-title = Mod-Loader-Builds neu laden\r
\r
wizard-loader-none-label = Keine\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Horizont (Rost)\r
\r
wizard-unsupported-short = nicht unterstützt\r
\r
assist-minecraft-access-hint = Kern: Screenreader & 3D Raumnavigation\r
\r
assist-sound-physics-hint = Optional: räumliche Akustik & richtungsweisende Echos\r
\r
assist-echosight-hint = Richtungsradar & Priorität Untertitel\r
\r
assist-subtitles-hint = Untertitel-Marker in der Welt\r
\r
assist-visible-sound-hint = In-World-Block/Entitäts-Sound-Highlights\r
\r
assist-soundsight-hint = Visueller Bedrohungsring & erweiterte Untertitel\r
\r
## Modrinth browser\r
\r
modrinth-title = Mods durchsuchen & herunterladen\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Kategorien\r
\r
modrinth-sort = Sortieren\r
\r
modrinth-sort-relevance = Relevanz\r
\r
modrinth-sort-downloads = Meist heruntergeladen\r
\r
modrinth-sort-updated = Kürzlich aktualisiert\r
\r
modrinth-sort-newest = Neueste\r
\r
modrinth-search = Suche Modrinth Mods…\r
\r
browser-search-modrinth-mod = Suche Modrinth Mods…\r
\r
browser-search-modrinth-resourcepack = Suche Modrinth Resource Packs…\r
\r
browser-search-modrinth-shader = Suche Modrinth Shader…\r
\r
browser-search-curseforge-mod = Suche CurseForge Mods…\r
\r
browser-search-curseforge-resourcepack = Suche CurseForge Resource Packs…\r
\r
browser-search-curseforge-shader = Suche CurseForge Shader…\r
\r
modrinth-searching = Suche Modrinth…\r
\r
modrinth-type-to-search = Zum Suchen eingeben.\r
\r
modrinth-no-results = Keine Mods für MC { $version }{ $loader } passen “{ $query}”.\r
\r
modrinth-installed = installiert\r
\r
modrinth-queued = in der Warteschlange\r
\r
modrinth-by = von { $author } · { $downloads } Downloads\r
\r
modrinth-by-author = von { $author}\r
\r
modrinth-download-count = { $downloads } Downloads\r
\r
modrinth-unknown-author = unbekannt\r
\r
modrinth-select = Wähle einen Mod um ihn zu inspizieren.\r
\r
modrinth-version = Version\r
\r
modrinth-loading-versions = Lade Versionen…\r
\r
modrinth-latest = Neueste ({ $version})\r
\r
modrinth-latest-compatible = Neueste Kompatibilität\r
\r
modrinth-no-mods = Keine Mods ausgewählt\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] Mods\r
    } ausgewählt\r
\r
modrinth-clear = Leeren\r
\r
modrinth-review = Überprüfen und bestätigen…\r
\r
modrinth-review-title = Stöbert jede in der Warteschlange befindliche Mod plus ihre erforderlichen Abhängigkeiten zur Bestätigung\r
\r
modrinth-filters = Filter\r
\r
modrinth-selected-version = Ausgewählte Version\r
\r
modrinth-select-for-download = Zum Download auswählen\r
\r
modrinth-remove-from-queue = Aus der Warteschlange entfernen\r
\r
curseforge-key-required = CurseForge Suche benötigt Ihren persönlichen API-Schlüssel.\r
\r
curseforge-key-hint = Fügen Sie es in Einstellungen → API-Schlüssel hinzu oder installieren Sie Mods manuell: Laden Sie das .jar in Ihrem Browser herunter und benutzen Sie dann Hinzufügen in der Mods Registerkarte.\r
\r
curseforge-install = Installieren\r
\r
curseforge-installed = Installiert { $name}.\r
\r
curseforge-imported = Importiert { $name } in den Mods Ordner.\r
\r
curseforge-blocked = Gesperrter Download\r
\r
curseforge-fallback-title = Manueller Download erforderlich\r
\r
curseforge-fallback-desc = { $name } ist für die direkte Distribution blockiert, so dass der Launcher sie nicht herunterladen kann. Öffnen Sie es in Ihrem Browser zum Download, dann importieren Sie die heruntergeladene .jar.\r
\r
curseforge-open-browser = Im Browser öffnen\r
\r
curseforge-import-jar = Heruntergeladene .jar… importieren\r
\r
modrinth-category-optimization = Optimierung\r
\r
modrinth-category-utility = Hilfsmittel\r
\r
modrinth-category-library = Bibliothek\r
\r
modrinth-category-worldgen = Weltgenerierung\r
\r
modrinth-category-accessibility = Bedienungshilfen\r
\r
modrinth-category-technology = Technik\r
\r
modrinth-category-adventure = Abenteuer\r
\r
modrinth-category-decoration = Dekoration\r
\r
modrinth-category-mobs = Mobs\r
\r
modrinth-category-equipment = Ausrüstung\r
\r
modrinth-category-food = Nahrung\r
\r
modrinth-category-storage = Speicher\r
\r
modrinth-category-transportation = Transport\r
\r
modrinth-category-game-mechanics = Spielmechanik\r
\r
## Mod download review\r
\r
review-title = Download bestätigen\r
\r
review-desc = Sie sind dabei, die folgenden Mods herunterzuladen – es werden nur Zeilen mit einer Überprüfung heruntergeladen.\r
\r
review-resolving = Mods und ihre Abhängigkeiten auflösen…\r
\r
review-mod = Mod\r
\r
review-version = Version\r
\r
review-file = Datei\r
\r
review-source = Quelle\r
\r
review-size = Größe\r
\r
review-required-by = benötigt von { $mods}\r
\r
review-already-installed = bereits installiert\r
\r
review-selection = deine Auswahl\r
\r
review-advisory = Übersprungen: { $note}\r
\r
review-empty = Die Warteschlange ist leer.\r
\r
review-downloading =\r
    Lade { $count } { $count ->\r
        [one] Datei\r
       *[other] Dateien\r
    }…\r
\r
review-will-download = { $selected } von { $total } Zeilen werden heruntergeladen\r
\r
review-back = Zurück\r
\r
review-confirm = Bestätigen & herunterladen\r
\r
review-confirm-button = Herunterladen…\r
\r
review-confirm-title = Lädt jede ausgewählte Datei (SHA-1 überprüft) in den Mods Ordner dieser Instanz herunter\r
\r
review-downloaded =\r
    { $count } { $count ->\r
        [one] Mod Datei\r
       *[other] Mod Dateien\r
    }.\r
\r
review-download-failed = Download fehlgeschlagen: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Lesepaket…\r
\r
install-instance-name = Name der Instanz\r
\r
install-busy = Installiere…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Stoppt die Downloads des Pakets und überschreibt eine neue Instanz\r
\r
install-files = { $count } Dateien\r
\r
install-downloaded-title = { $downloads } heruntergeladen, { $overrides } Overrides extrahiert\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (neueste Stable)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Lesepaket…\r
\r
twpack-desc = Das Paket liefert Mods, Konfigurationen, Resource Packs und Shader Packs — loggt niemals Absturzberichte oder Einheimische. Jeder Archivpfad wird vor dem Extrahieren validiert.\r
\r
twpack-import-busy = Importiere…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Überprüft jeden Archivpfad, extrahiert dann in eine neue Instanz\r
\r
twpack-entries = { $count } Einträge\r
\r
## Icon picker\r
\r
icons-title = Instanz-Symbol\r
\r
icons-close = Schließen\r
\r
icons-close-aria = Symbolauswahl schließen\r
\r
icons-sources-aria = Icon-Quellen\r
\r
icons-tab-prism = Prisma / Freesm\r
\r
icons-tab-legacy = Klassisch (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Benutzerdefiniertes Bild…\r
\r
icons-choose-aria = Instanz-Symbol auswählen\r
\r
icons-custom-desc = Wählen Sie ein PNG, JPG, SVG, WEBP oder ICO von der Festplatte.\r
\r
icons-copying = Kopiere…\r
\r
icons-choose-file = Datei… auswählen\r
\r
## Accent picker\r
\r
accent-builtin = eingebaut\r
\r
accent-preset-title = { $name } Akzent\r
\r
accent-preset-aria = { $name } Akzentfarbe\r
\r
accent-custom = Eigene Akzentfarbe\r
\r
accent-hex = Hex-Wert hervorheben\r
\r
accent-invalid = ungültige Hexe\r
\r
accent-live = live Vorschau\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = 3D-Vorschau nicht verfügbar\r
\r
skin-outer-toggle = Schalte die äußere Schicht des Hütes/der Jacke\r
\r
skin-outer = Äußere Ebene: { $state}\r
\r
## Servers\r
\r
servers-title = Server & P2P\r
\r
servers-new = Neuer Server\r
\r
servers-scanning = Scanne Server…\r
\r
servers-empty-title = Noch keine lokalen Server\r
\r
servers-empty-body = Erstellen Sie einen mit dem Assistenten – Vanilla, Papier, Purpur, Stoff oder dem rostnativen PumpkinMC.\r
\r
server-state-running = Laufend\r
\r
server-state-starting = Start\r
\r
server-state-stopping = Stoppen\r
\r
server-state-stopped = Stoppt\r
\r
server-connect = Minekube verbinden\r
\r
server-tunnel-active = Tunnel aktiv\r
\r
server-waiting-endpoint = Warte auf Endpunkt…\r
\r
server-offline = Offline\r
\r
server-copy-share = Link kopieren\r
\r
server-start-tunnel = Den Tunnel aktivieren\r
\r
server-reinstall-connect = (Re)Connect Plugin installieren\r
\r
server-offline-notice = Offline Server Hinweis: Mit online-mode=false, kann sich jeder mit jedem Benutzernamen oder Spoof Administrator UUIDs verbinden.\r
\r
server-install-authme = AuthMeReloaded installieren (empfohlen für Offline-Server)\r
\r
server-graceful-stop = Anmut Stopp\r
\r
server-start = Start\r
\r
server-restart = Neustart\r
\r
server-open-folder = Ordner öffnen\r
\r
server-edit-properties = Eigenschaften bearbeiten\r
\r
server-delete = Löschen\r
\r
server-no-output = Noch keine Ausgabe — Starten Sie den Server.\r
\r
server-console-running = konsolen-Befehl…\r
\r
server-console-stopped = starte zuerst den Server\r
\r
server-props-aria = Servereigenschaften bearbeiten\r
\r
server-props-title = server.properties — { $id}\r
\r
server-props-saved = Eigenschaften gespeichert — Starten Sie den Server neu, um ihn anzuwenden.\r
\r
server-action-failed = Server-Aktion fehlgeschlagen\r
\r
server-save-failed = Speichern fehlgeschlagen\r
\r
server-authme-installed = AuthMeReloaded installiert in Plugins/.\r
\r
server-connect-installed = Minekube Connect Plugin installiert in Plugins/.\r
\r
server-share-copied = Adresse kopiert – senden Sie sie an Ihre Freunde!\r
\r
server-share-copy-failed = Kopieren fehlgeschlagen — Wählen Sie die Adresse manuell.\r
\r
server-delete-title = Server löschen?\r
\r
server-delete-message = Dies entfernt das Serververzeichnis und jede darin enthaltene Datei.\r
\r
server-created = Server { $name } erstellt.\r
\r
server-orphaned-badge = Verwaiste (Laufend)\r
\r
server-kill-orphaned = Verwaisten Prozess beenden\r
\r
server-connect-status-disabled = Deaktiviert\r
\r
server-connect-instructions = Freunde treten über das Internet über die Freigabeadresse bei, während der Server läuft — keine Portweiterleitung. Die Adresse sieht aus wie yourname.connect.minekube.net.\r
\r
server-connect-enable = Verbindung aktivieren\r
\r
server-connect-disable = Verbindung deaktivieren\r
\r
server-connect-install = Plugin installieren\r
\r
server-connect-remove = Verbindung entfernen\r
\r
server-connect-enabled-toast = Minekube Connect aktiviert — das Plugin installiert sich beim nächsten Serverstart.\r
\r
server-connect-disabled-toast = Minekube Connect deaktiviert.\r
\r
server-connect-removed = Minekube Connect Plugin entfernt.\r
# server control panel\r
\r
servers-manage = Verwalten\r
\r
server-tab-console = Konsole\r
\r
server-tab-files = Dateien\r
\r
server-tab-properties = Eigenschaften\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Sicherungen\r
\r
server-tab-network = Netzwerk\r
\r
server-metric-cpu = CPU\r
\r
server-metric-memory = Speicher\r
\r
server-metric-disk = Platte\r
\r
server-metric-uptime = Laufzeit\r
\r
server-metric-state = Bundesland\r
\r
server-metric-disk-hint = Gesamtgröße des Serverordners.\r
\r
server-address-label = Serveradresse\r
\r
server-address-copied = Serveradresse kopiert.\r
\r
server-copy-address = Serveradresse kopieren\r
\r
server-props-native-hint = Native Server behalten ihren Port in Pumpkin.toml — hier wird nur Serverport angewandt.\r
\r
server-startup-preview = Start-Befehl\r
\r
server-startup-memory-min = Min. Speicher (MiB)\r
\r
server-startup-memory-max = Maximaler Speicher (MiB)\r
\r
server-startup-port = Port\r
\r
server-startup-jvm-flags = Eigene JVM-Flags\r
\r
server-startup-jvm-hint = Leerzeichen getrennt; eingefügt vor den Memory-Flags.\r
\r
server-startup-java = Java Laufzeit\r
\r
server-startup-java-hint = Leer wählt die beste automatisch erkannte Laufzeit für die Server-Version.\r
\r
server-startup-eula = EULA automatisch akzeptieren\r
\r
server-startup-eula-hint = Schreibt eula=true beim Start; aus hält die Akzeptanz wartend bis Sie eula.txt bearbeiten.\r
\r
server-startup-running-block = Stoppen Sie den Server, bevor Sie den Start bearbeiten.\r
\r
server-startup-saved = Start gespeichert — beim nächsten Start angewendet.\r
\r
server-files-name = Name\r
\r
server-files-size = Größe\r
\r
server-files-modified = Geändert\r
\r
server-files-new-folder = Neuer Ordner\r
\r
server-files-folder-name = Ordnername\r
\r
server-files-folder-created = Ordner erstellt.\r
\r
server-files-upload = Dateien hochladen\r
\r
server-files-uploaded = { $count } Datei(en) hochgeladen.\r
\r
server-files-archive = Archiv ausgewählt\r
\r
server-files-archived = Archiviert an { $name}\r
\r
server-files-delete-selected = Ausgewählte löschen\r
\r
server-files-delete-confirm = Ausgewählte Einträge von { $count } löschen?\r
\r
server-files-deleted = { $count } Element(e) gelöscht.\r
\r
server-files-not-editable = Nur Textkonfigurationen können hier bearbeitet werden — verwenden Sie Open Folder für andere Dateien.\r
\r
server-files-empty = Dieser Ordner ist leer.\r
\r
server-files-editor-title = Texteditor\r
\r
server-files-unsaved = Ungespeicherte Änderungen\r
\r
server-files-discard = Verwerfen\r
\r
server-files-saved = Datei gespeichert.\r
\r
server-backups-desc = Sicherungen komprimieren die Welt und Identität konfigurieren in den Sicherungsordner des Servers.\r
\r
server-backups-create = Backup erstellen\r
\r
server-backups-created = Erstellt\r
\r
server-backups-created-toast = Sicherung erstellt.\r
\r
server-backups-empty = Noch keine Sicherungen.\r
\r
server-backups-restore = Sicherung wiederherstellen?\r
\r
server-backups-restore-confirm = { $name } über die aktuellen Server-Dateien wiederherstellen?\r
\r
server-backups-restored = Backup wiederhergestellt — Starten Sie den Server neu, um ihn anzuwenden.\r
\r
server-backups-delete-confirm = { $name}?\r
\r
server-network-connect-desc = Minekube Connect gibt diesem Server eine öffentliche Freigabeadresse. Aktivieren Sie es im Erstellungsassistenten.\r
\r
## New server wizard\r
\r
newserver-title = Neuer Server\r
\r
newserver-aria = Neuer Server\r
\r
newserver-step1 = Wählen Sie die Server-Software.\r
\r
newserver-checking = Überprüfe verfügbare Versionen…\r
\r
newserver-cpu = Host CPU Target: { $target } — native Builds werden darauf abgestimmt ({ $label}).\r
\r
newserver-step2 = Wähle die Version für { $software}.\r
\r
newserver-fetching = Abrufen der Versionen…\r
\r
newserver-step3 = Name, Port und Speicher.\r
\r
newserver-name = Servername\r
\r
newserver-name-placeholder = Mein Server\r
\r
newserver-port = Port\r
\r
newserver-memory = Speicher: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = Maximaler Speicher ist unter min — die Markierung wird übersprungen.\r
\r
newserver-step4 = Wer kann den Server erreichen?\r
\r
newserver-local = Nur lokal\r
\r
newserver-local-desc = LAN und localhost — kein Tunnel.\r
\r
newserver-connect = Minekube Verbindungstunnel aktivieren\r
\r
newserver-connect-desc = Freunde verbinden sich über das Internet ohne Port-Weiterleitung (connect.minekube.com).\r
\r
newserver-offline = Offline-Modus (Online-Modus=false)\r
\r
newserver-offline-desc = Ermöglicht gecrackte / externe Clients. TwilightMC empfiehlt AuthMeReloaded für diese Server.\r
\r
newserver-offline-warning = Offline Server Notice: Mit online-mode=false, kann sich jeder mit jedem Benutzernamen oder Spoof-Administrator UUIDs verbinden. Sie können anschließend auf AuthMeReloaded installieren klicken.\r
\r
newserver-create = Server erstellen\r
\r
newserver-creating = Erstelle…\r
\r
newserver-next-networking = Weiter: Vernetzung\r
\r
newserver-next = Weiter\r
\r
newserver-back = Zurück\r
\r
software-paper-note = Hochleistungs-Bukkit Server\r
\r
software-purpur-note = Papierabgabe, maximale Konfigurierbarkeit\r
\r
software-vanilla-note = Offizielle Mojang-Server\r
\r
software-fabric-note = Leichtgewichtiger Mod-Lader\r
\r
software-pumpkin-note = Multithreaded nativer Server\r
\r
software-velocity-note = Moderner Proxy (keine Welt)\r
\r
software-forge-note = Mod-Loader — Auto-Installer\r
\r
software-neoforge-note = Mod-Loader, Auto-Installer\r
\r
software-steel-note = Nativer Server, Auto-Download\r
\r
## BareBones gate\r
\r
barebones-title = BareKnochenvorlage erforderlich\r
\r
barebones-aria = BareKnochenvorlage erforderlich\r
\r
barebones-message = CleanroomMC benötigt die BareBones Template (Cleanroom) Mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) um 1.12.2 sicher zu booten.\r
\r
barebones-install = Installiere Kernmods von Modrinth — kein Schlüssel benötigt\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime für 1.12.2 (Schmiede)\r
\r
barebones-import = Heruntergeladene .zip… importieren\r
\r
barebones-import-note = CurseForge Pack zip (manifest.json + overrides/)\r
\r
barebones-open = BareBones Template auf CurseForge öffnen\r
\r
barebones-open-note = Zip-Datei herunterladen und oben importieren\r
\r
barebones-scalar = Scalar Legacy ist nur CurseForge-Version: Die 1-Klick-Installation deckt die anderen drei ab und das Tor verläuft ohne ihn.\r
\r
barebones-close = Schließen\r
\r
barebones-launch = Starte 1.12.2\r
\r
barebones-installed =\r
    Installierte { $count } { $count ->\r
        [one] Kernmod\r
       *[other] Kernmods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy ist nur CurseForge-und wurde übersprungen — das Tor ist ohne es zufrieden. Importieren Sie den gesamten BareKnochen-Zip, wenn Sie es auch wollen.\r
\r
barebones-imported =\r
    Importiert { $name } { $version }: { $count } { $count ->\r
        [one] Datei\r
       *[other] überschreiben die Dateien\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] gelistete Mod-Datei war\r
       *[other] gelistete Mod-Dateien wurden\r
    } nicht heruntergeladen — Fügen Sie einen CurseForge API-Schlüssel in Einstellungen > API-Schlüssel hinzu, um sie automatisch zu holen.\r
\r
barebones-import-filter = CurseForge Modpack\r
\r
barebones-import-title = CurseForge modpack zip importieren\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Ein .mrpack oder .twpack hier ablegen\r
\r
install-modpack-or-paste = oder fügen Sie den Pfad / die URL unten ein\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack | https://modrinth.com/…\r
\r
install-modpack-installing = Installiere…\r
\r
install-modpack-install = .mrpack installieren\r
\r
delete-title = Instanz löschen\r
\r
delete-body = { $name } und alle seine Spieldateien löschen?\r
\r
delete-move-trash = In Papierkorb verschieben\r
\r
delete-move-trash-title = Verschiebt den Ordner in .twilight-trash neben dem Instanzen-Root\r
\r
delete-permanently = Dauerhaft löschen\r
\r
delete-permanently-title = Entfernt dieses Instanzverzeichnis dauerhaft\r
\r
prompt-rename-title = Instanz umbenennen\r
\r
prompt-rename-message = Wählen Sie einen neuen Anzeigenamen für { $name}.\r
\r
prompt-rename-placeholder = Name der Instanz\r
\r
prompt-rename-confirm = Umbenennen\r
\r
dialog-export-instance = Exportiere Instanz\r
\r
dialog-export-twpack = Instanz als .twpack exportieren\r
\r
dialog-export-zip = Instanz als .zip exportieren\r
\r
filter-zip-archive = Zip-Archiv\r
\r
filter-twilight-pack = Twilight-Paket\r
\r
filter-images = Bilder\r
\r
filter-mods = Mods\r
\r
edit-add-mods-title = Mods hinzufügen\r
\r
dev-warning-banner = Nicht unterstützt / Entwicklermodus: Unsigned developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 und --developer-single player sind nicht unterstützt und könnten Welten beschädigen oder Speicherstände zerstören.\r
\r
dev-copy-command-unredacted = Kopiere ungeänderten Start-Befehl (enthält Tokens)\r
\r
dev-copied-command-unredacted = Unredacted start Befehl kopiert — behalte ihn privat.\r
\r
dev-unredacted-warning = Dieser Befehl enthält Live-Sitzungstoken. Kopieren Sie ihn nur für lokale Debugging und teilen Sie ihn nie weiter.\r
\r
dev-provenance = Herkunft\r
\r
settings-dev-horizon = Horizon Entwickler Flags\r
\r
settings-dev-horizon-desc = Diese Flaggen beeinflussen Horizon (native Rust) nur und werden nur injiziert, wenn der Entwicklermodus aktiviert ist.\r
\r
settings-dev-horizon-offline = HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (Build-from-source / unsigniert)\r
\r
settings-dev-horizon-single-player = Weitergabe --developer-Singleplayer\r
\r
settings-dev-horizon-allow-unsigned = Erlaube unsignierte oder lokale Build-from-source Horizon-Binärdateien\r
\r
settings-dev-rss = Launcher Prozess RSS\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Letzte Start-Phasen\r
\r
settings-dev-phase-preflight = Vorflug\r
\r
settings-dev-phase-assets = Assets\r
\r
settings-dev-phase-natives = Einheimische\r
\r
settings-dev-phase-spawn = Erschaffen\r
\r
settings-dev-phase-total = Gesamt\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Noch kein Start gemessen.\r
\r
settings-dev-history = Entwicklerstartverlauf\r
\r
settings-dev-history-desc = Begrenztes Ursprungsprotokoll für Starts, die im Entwicklermodus erstellt wurden.\r
\r
settings-dev-history-clear = Verlauf löschen\r
\r
settings-dev-history-clear-confirm = Alle aufgezeichneten Entwicklerstarts löschen?\r
\r
settings-dev-history-cleared = Entwicklerstartverlauf gelöscht.\r
\r
settings-dev-history-empty = Kein Entwickler startet aufgezeichnet.\r
\r
settings-dev-history-flags = Flaggen\r
\r
settings-dev-config-redacted = Sensitive Schlüssel und Token werden automatisch gerettet.\r
\r
dev-mode-tap-hint = Drücke { $remaining } noch einmal, um den Entwicklermodus zu entsperren.\r
\r
dev-mode-disabled = Entwicklermodus deaktiviert.\r
\r
dev-mode-active = Entwicklermodus\r
\r
dev-mode-badge = Entwickler\r
\r
settings-dev-master = App-Entwickler-Modus aktivieren\r
\r
settings-dev-master-desc = Master-Schalter für Diagnostik, Debug-Flags und Horizon-Entwicklerprovenzalen. Deaktivieren versteckt sofort jedes Entwicklerwerkzeug.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Arbeitsbereich v{ $version}\r
\r
about-host = Host { $os } / { $arch}\r
\r
about-updates-title = Updates\r
\r
about-updates-desc = Updates sind immer Ihre Wahl: TwilightMC wählt niemals einen Server im Hintergrund oder installiert irgendetwas ohne Klick.\r
\r
about-updates-deferred = Auf der Pre-Beta-Roadmap befindet sich eine manuelle, kanalbewusste "Suche nach Updates" Schaltfläche. Bis dahin verwenden Sie die Release-Seite, um Tags und Prüfsummen zu überprüfen.\r
\r
about-update-channel = Kanal aktualisieren\r
\r
about-update-check = Nach Updates suchen\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Aktuelle Version: { $version}\r
\r
about-update-latest = Letzte am { $channel }: { $tag}\r
\r
about-update-newer = Eine neuere Version ist verfügbar.\r
\r
about-update-current-ok = Du bist auf diesem Kanal auf dem neuesten Stand.\r
\r
about-update-open = Release-Seite öffnen\r
\r
about-update-notes = Versionshinweise\r
\r
about-update-error = Updateprüfung fehlgeschlagen: { $error}\r
\r
about-update-checksums = Überprüfen Sie checksummen.sha256, bevor Sie eine heruntergeladene Version ausführen.\r
\r
about-channels-title = Kanalübersicht\r
\r
about-channel-stable = Stall\r
\r
about-channel-stable-desc = Voll unterstützte Releases; Bug behebt Land nur auf dem neuesten Stable Minor.\r
\r
about-channel-star = Stern (Beta)\r
\r
about-channel-star-desc = Feature-komplettes Einfrieren aus dem Beta-Zweig, nur Bugfixes und polieren Land dort.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Schnell-Verschiebende Vorschau-Builds; Formate und Flags können sich zwischen den Versionen ändern.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Rolling Build aus dem Haupt; ersetzt bei jeder Push; nie gepatscht.\r
\r
about-ecosystem-title = Ökosystem & Unterstützung\r
\r
about-link-issues = Bug melden\r
\r
about-link-crowdin = Crowdin-Übersetzungen\r
\r
about-link-cas = Dämmerlicht-cas auf krates.io\r
\r
about-link-discord = Discord Community\r
\r
about-support-title = Freiwillige Unterstützung\r
\r
about-support-desc = TwilightMC ist kostenlos, werbefrei und telemetrisch: Kosmetika werden nie verkauft. Ko-Fi-Beiträge sind freiwillig und gehen zu zukünftigen Code-Signierungskosten.\r
\r
about-security-title = Sicherheit & Lizenzierung\r
\r
about-security-desc = Binärdateien sind unsigniert. Überprüfen Sie Downloads gegen Checksummen.sha256 und reproduzieren sie aus den öffentlichen GitHub Actions Workflows, bevor sie ausgeführt werden.\r
\r
about-license-desc = Mehrstufige Lizenz: Utility-Kisten (einschließlich Dämmerklasse) sind Apache-2.0; die Launcher und App-Kisten sind AGPL-3.0-oder später.\r
\r
about-credits-desc = Credits: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin und Twitter Twemoji (CC-BY 4.0); thanks to cheryyy_on_top and mimoji for the Blind/Deaf accessibility inspiration.\r
\r
about-credits-discord = Sabatank-Discord\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Java automatisch herunterladen\r
\r
settings-java-autodownload-desc = Laden Sie eine verifizierte JDK/JRE von offiziellen Anbietern in den konfigurierten Java Runtimes Ordner herunter. Veröffentlichte Prüfsummen werden vor dem Extrahieren überprüft.\r
\r
java-download-major = Java-Version\r
\r
java-download-action = Herunterladen & installieren\r
\r
java-download-working = Java wird heruntergeladen { $major}.\r
\r
java-download-done = Installierte Java { $major }: { $path}\r
\r
java-download-error = Download fehlgeschlagen: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Anonyme Absturzberichte\r
\r
settings-crash-desc = Standardmäßig aus. Nichts wird gesammelt oder im Hintergrund versendet. Ein Absturz öffnet eine Vorschau des geretteten Berichts und Sie entscheiden, ob Sie ihn kopieren, ein Problem öffnen oder senden möchten.\r
\r
settings-crash-enabled = Absturzbericht Vorschau aktivieren\r
\r
settings-crash-prompt = Vor dem Senden eines Absturzberichts fragen\r
\r
settings-crash-endpoint = Endpunkt melden\r
\r
settings-crash-endpoint-hint = Optionaler HTTPS-Endpunkt, der von der Schaltfläche Senden verwendet wird.\r
\r
settings-crash-saved = Absturzberichteinstellungen gespeichert.\r
\r
crash-title = Absturzbericht (anonymisiert)\r
\r
crash-warning = Überprüfen Sie jede Zeile unten. Nichts wird gesendet, wenn Sie nicht auf "Senden" klicken.\r
\r
crash-no-endpoint = Kein Endpunkt konfiguriert — den Bericht kopieren oder stattdessen ein Problem öffnen.\r
\r
crash-disable = Nicht mehr fragen\r
\r
crash-copy = Bericht kopieren\r
\r
crash-copied = In die Zwischenablage kopiert.\r
\r
crash-issues = Issue-Tracker öffnen\r
\r
crash-send = Bericht senden\r
\r
## Developer debug protocol\r
\r
crash-sending = Senden…\r
\r
crash-sent = Bericht gesendet.\r
\r
crash-error = Senden fehlgeschlagen: { $error}\r
\r
crash-close = Schließen\r
\r
header-back-home = Zurück zur Startseite\r
\r
nav-back-home-title = Zurück nach Hause\r
\r
client-oneclient-attribution = Community Modpack von Polyfrost • Über Modrinth abgeholt\r
\r
client-oneclient-attribution-polyfrost = Community Modpack von Polyfrost • Von Polyfrost CDN geholt\r
\r
client-oneclient-mc-version = Minecraft-Version\r
\r
client-oneclient-fetching = Lade OneClient-Versionen…\r
\r
client-oneclient-fetching-detail = Lese den signierten Katalog von Modrinth\r
\r
client-oneclient-refresh = OneClient-Katalog aktualisieren\r
\r
client-oneclient-empty = Momentan sind keine OneClient-Versionen verfügbar.\r
\r
client-oneclient-install = Installieren & Starten\r
\r
client-oneclient-installing = Installiere…\r
\r
client-oneclient-update = Aktualisieren & Starten\r
\r
client-oneclient-installed = Installiert { $name}\r
\r
client-twilightmc-client-title = TwilightMC Client Modpack\r
\r
client-twilightmc-client-desc = Offizielle Vanilla+ Optimierung & HUD Suite\r
\r
client-twilightmc-client-coming-soon = Demnächst\r
\r
## Accounts\r
\r
settings-wallpaper = Hintergrundbild\r
\r
settings-wallpaper-desc = Hintergrund hinter dem Launcher anzeigen: Wählen Sie eine gebündelte Szene oder verwenden Sie Ihr eigenes Bild.\r
\r
settings-wallpaper-none = Kein Hintergrund\r
\r
settings-wallpaper-custom = Benutzerdefiniertes Bild\r
\r
settings-wallpaper-choose-image = Bild auswählen\r
\r
settings-wallpaper-remove = Hintergrund entfernen\r
\r
settings-wallpaper-dim = Overlay-Stärke\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Dämmerung\r
\r
settings-wallpaper-preset-ocean = Ozean\r
\r
settings-wallpaper-preset-forest = Wald\r
\r
settings-emoji-pack = Emoji-Paket\r
\r
settings-emoji-pack-desc = Das Kunstwerk, das für Emoji im Launcher verwendet wird. Fehlende Glyphen fallen zurück zu Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Twitter Artwork · die Standardeinstellung\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google Artwork · flache Farbe\r
\r
emoji-pack-fluent-3d = Flüssiges 3D\r
\r
emoji-pack-hint-fluent-3d = Microsoft-Grafik · Hochglanz 3D\r
\r
emoji-pack-fluent-color = Flüssige Farbe\r
\r
emoji-pack-hint-fluent-color = Microsoft-Grafik · flache Farbe\r
\r
emoji-pack-fluent-flat = Flüssiges Flat\r
\r
emoji-pack-hint-fluent-flat = Microsoft-Artwork · minimal flach\r
\r
emoji-pack-fluent-high-contrast = Flüssiger hoher Kontrast\r
\r
emoji-pack-hint-fluent-high-contrast = Microsoft-Artwork · fett Kontrast\r
\r
cas-stats-reflinks = Reflinks: { $count}\r
\r
cas-stats-hardlinks = Hardlinks: { $count}\r
\r
cas-stats-junctions = Abzweigungen: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Kopien: { $count}\r
\r
server-tab-overview = Übersicht\r
\r
server-tab-analytics = Analytik\r
\r
server-tab-filesystem = Dateisystem\r
\r
server-tab-snapshots = Schnappschüsse\r
\r
server-tab-schedules = Zeitpläne\r
\r
server-tab-resources = Ressourcen\r
\r
server-tab-settings = Einstellungen\r
\r
server-tab-activity = Aktivität\r
\r
server-overview-loader = Lader\r
\r
server-overview-software = Software\r
\r
server-overview-version = Version\r
\r
server-overview-java = Java Laufzeit\r
\r
server-overview-java-auto = Automatisch erkannt\r
\r
server-overview-port = Port\r
\r
server-overview-disk-of = von { $total}\r
\r
server-overview-recent = Neueste Aktivitäten\r
\r
server-overview-no-activity = Noch keine Aktivität aufgezeichnet.\r
\r
server-analytics-desc = Live-Proben während der Server läuft; die Historie wird für diese Sitzung aufbewahrt.\r
\r
server-analytics-cpu = CPU\r
\r
server-analytics-memory = Speicher (MiB)\r
\r
server-analytics-disk = Platte\r
\r
server-analytics-uptime = Laufzeit\r
\r
server-analytics-samples = { $count } Beispiele\r
\r
server-analytics-avg = avg\r
\r
server-analytics-peak = spitzen\r
\r
server-analytics-session = tagung\r
\r
server-analytics-empty-title = Noch keine Beispiele\r
\r
server-analytics-empty = Starten Sie den Server, um Live-CPU, Speicher, Festplatten- und Uptime-Samples zu sammeln.\r
\r
server-snapshots-desc = Leichte \`snapshots/\` Punkt-in-time Snapshots (Version, Größe, Zeitstempel, Notiz, diff); unterscheiden sich von \`backups/\`.\r
\r
server-snapshots-create = Snapshot erstellen\r
\r
server-snapshots-created-toast = Momentaufnahme erstellt.\r
\r
server-snapshots-empty = Noch keine Snapshots.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = { $name } über die aktuellen Server-Dateien wiederherstellen?\r
\r
server-snapshots-restored = Snapshot wiederhergestellt — Starten Sie den Server neu, um ihn anzuwenden.\r
\r
server-snapshots-delete-confirm = { $name}?\r
\r
server-schedules-desc = Wiederkehrende Aufgaben, die der Launcher ausführt, während der Server läuft.\r
\r
server-schedules-add = Zeitplan hinzufügen\r
\r
server-schedules-empty = Noch keine Zeitpläne.\r
\r
server-schedules-action = Aktion\r
\r
server-schedules-command = Konsolen-Befehl senden\r
\r
server-schedules-snapshot = Schnappschuss erstellen\r
\r
server-schedules-restart = Server neu starten\r
\r
server-schedules-command-label = Konsolen-Befehl\r
\r
server-schedules-interval = Alle (Sekunden)\r
\r
server-schedules-interval-hint = Mindestens 10 Sekunden.\r
\r
server-schedules-enabled = Aktiviert\r
\r
server-schedules-run-now = Jetzt ausführen\r
\r
server-schedules-executed = Zeitplan ausgeführt.\r
\r
server-schedules-created = Zeitplan hinzugefügt.\r
\r
server-schedules-deleted = Zeitplan entfernt.\r
\r
server-schedules-needs-command = Geben Sie den zu sendenden Konsolenbefehl ein.\r
\r
server-schedules-never = Nie\r
\r
server-schedules-on = An\r
\r
server-schedules-off = Aus\r
\r
server-schedules-toggle = Zeitplan umschalten\r
\r
server-schedules-delete-confirm = Zeitplan für { $action } löschen?\r
\r
server-schedules-col-action = Aktion\r
\r
server-schedules-col-interval = Intervall\r
\r
server-schedules-col-last = Letzter Lauf\r
\r
server-schedules-col-state = Bundesland\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Zeitpläne feuern nur, wenn der Server läuft.\r
\r
server-resources-desc = Visuelle Server-Konfiguration und die installierten Plugins/Mods.\r
\r
server-resources-config = Serverkonfiguration\r
\r
server-resources-port = Port\r
\r
server-resources-max-players = Max. Spieler\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Schwierigkeit\r
\r
server-resources-gamemode = Spielmodus\r
\r
server-resources-online-mode = Online-Modus\r
\r
server-resources-online-hint = Der Online-Modus lehnt nicht authentifizierte Clients ab. Um ihn auszuschalten, benötigt AuthMeReloaded.\r
\r
server-resources-saved = Konfiguration gespeichert — Starten Sie den Server neu, um ihn anzuwenden.\r
\r
server-resources-content = Plugins & Mods\r
\r
server-resources-content-empty = Noch keine .jar-Dateien installiert.\r
\r
server-resources-content-hint = Schalten Sie ein jar ein, um es zu aktivieren oder zu deaktivieren; importieren Sie echte Tränen, um Inhalte hinzuzufügen.\r
\r
server-resources-import = Importiere .jar\r
\r
server-resources-imported = { $count } jar(s) importiert.\r
\r
server-resources-enabled = Aktiviert\r
\r
server-resources-disabled = Deaktiviert\r
\r
server-resources-folder = Ordner\r
\r
server-settings-identity = Server-Identität\r
\r
server-settings-name = Servername\r
\r
server-settings-name-hint = Umbenennen bewegt den Serverordner — stoppt den Server zuerst.\r
\r
server-settings-rename = Umbenennen\r
\r
server-settings-renamed = Server umbenannt.\r
\r
server-settings-maintenance = Wartung\r
\r
server-settings-auto-eula = EULA automatisch akzeptieren\r
\r
server-settings-auto-eula-hint = Schreibt eula=true bei jedem Start.\r
\r
server-settings-orphan-none = Kein verwaister Prozess.\r
\r
server-settings-orphan-clean = Waisen bereinigen\r
\r
server-settings-danger = Gefahrenzone\r
\r
server-settings-delete-hint = Entfernt das Serververzeichnis und jede darin enthaltene Datei.\r
\r
server-activity-desc = Audit-Log der Launcher-Aktionen für diesen Server (letzte 200 Einträge).\r
\r
server-activity-empty = Noch keine Aktivität aufgezeichnet.\r
\r
server-activity-col-time = Zeit\r
\r
server-activity-col-event = Ereignis\r
\r
server-activity-col-detail = Details\r
\r
server-activity-refresh = Aktualisieren\r
\r
server-activity-started = Server gestartet\r
\r
server-activity-stopped = Server angehalten\r
\r
server-activity-killed = Server getötet\r
\r
server-activity-orphan_cleaned = Waisen bereinigt\r
\r
server-activity-command = Befehl gesendet\r
\r
server-activity-snapshot_created = Schnappschuss erstellt\r
\r
server-activity-snapshot_restored = Schnappschuss wiederhergestellt\r
\r
server-activity-file_modified = Datei geändert\r
\r
server-activity-file_uploaded = Datei hochgeladen\r
\r
server-activity-schedule_executed = Zeitplan ausgeführt\r
\r
server-activity-schedule_failed = Zeitplan fehlgeschlagen\r
\r
server-activity-renamed = Server umbenannt\r
\r
server-activity-eula = EULA Einstellung geändert\r
\r
about-link-tangled = Verwickelter Spiegel (schreibgeschützt)\r
\r
about-credits-emoji = Emoji Artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) und Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Java automatisch herunterladen...\r
\r
java-download-vendor = Lieferant\r
\r
java-download-image-type = Pakettyp\r
\r
nav-home = Zuhause\r
\r
page-home-title = Zuhause\r
\r
page-home-subtitle = Ihre Bibliothek auf einen Blick\r
\r
home-eyebrow = TwilightMC Launcher\r
\r
home-welcome = Willkommen zurück, { $name}\r
\r
home-welcome-guest = Willkommen bei TwilightMC\r
\r
home-resume-hint = Deine letzte Sitzung: { $name}\r
\r
home-resume-empty = Wähle eine Instanz um mit dem Spielen zu beginnen\r
\r
home-resume-title = Starte die zuletzt gespielte Instanz\r
\r
home-resume = Zuletzt gespielt fortsetzen\r
\r
home-recent = Zurück in\r
\r
home-open-library = Bibliothek öffnen\r
\r
home-play = Spielen\r
\r
home-open = Öffnen\r
\r
home-open-title = Instanzordner öffnen\r
\r
home-never-played = Nie gespielt\r
\r
home-playtime-minutes = { $count } Min. gespielt\r
\r
home-playtime-hours = { $count } h gespielt\r
\r
home-no-recent = Noch keine kürzlich gespielten Instanzen vorhanden. Füge eine aus der Bibliothek hinzu, um loszulegen.\r
\r
home-discover = Auf Modrinth entdecken\r
\r
home-discover-desc = Interessante Community-Projekte wurden bei Bedarf abgerufen. Keine Werbung, keine Sponsoren.\r
\r
home-filter-mods = Mods\r
\r
home-filter-modpacks = Modpacks\r
\r
home-discover-loading = Lade Projekte…\r
\r
home-discover-offline = Offline — Modrinth konnte nicht erreicht werden.\r
\r
home-discover-empty = Momentan ist nichts angesagt.\r
\r
home-retry = Wiederholen\r
\r
home-install = Installieren\r
\r
home-installed = Installiert { $name}\r
\r
home-need-instance = Erstelle zuerst eine Instanz und installiere dann Mods von Home.\r
\r
home-view-project = Ansicht\r
\r
home-system = System Schnappschuss\r
\r
home-servers-card = Server & P2P\r
\r
home-servers-card-desc = Verwalten Sie Ihre Server und Peer-Verbindungen\r
\r
home-cas-card = CAS Speicherplatz gespeichert\r
\r
home-cas-card-desc = { $size } im gemeinsamen Link-Shop\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Nur für den Entwicklermodus. Diese Endpunkte zeigen den lokalen Launcher-Status an — binden sie an localhost und benötigen einen API-Schlüssel, bevor sie ihn irgendwo aufdecken.\r
\r
settings-dev-debug-http-plain-warning = Plain HTTP: Traffic ist nicht verschlüsselt.\r
\r
settings-dev-debug-no-auth-warning = Kein API-Schlüssel gesetzt: jedem lokalen Anrufer wird vertraut.\r
\r
settings-dev-debug-http-enabled = HTTP-Debug-Endpunkt aktivieren\r
\r
settings-dev-debug-protocol-port = Port\r
\r
settings-dev-debug-http-tls = TLS verwenden\r
\r
settings-dev-debug-http-bind = Standardmäßig auf 127.0.0.1 gebunden.\r
\r
settings-dev-debug-mcp-enabled = MCP-Endpunkt aktivieren\r
\r
settings-dev-debug-mcp-port = MCP-Port\r
\r
settings-dev-debug-mcp-bind = Standardmäßig auf 127.0.0.1 gebunden.\r
\r
settings-dev-debug-require-key = API-Schlüssel erforderlich\r
\r
settings-dev-debug-no-key = Kein Schlüssel generiert\r
\r
settings-dev-debug-generate-key = Schlüssel generieren\r
\r
settings-dev-debug-clear-key = Leeren\r
\r
settings-dev-debug-copy-key = Kopieren\r
\r
settings-dev-debug-cert = Zertifikat\r
\r
settings-dev-debug-cert-pending = noch nicht generiert\r
\r
settings-dev-debug-copy-cert = Pfad kopieren\r
\r
settings-dev-debug-scopes = Bereiche lesen\r
\r
settings-dev-debug-copy-mcp = MCP-Konfiguration kopieren\r
\r
settings-dev-debug-protocol-refresh = Aktualisieren\r
\r
settings-dev-debug-protocol-export = Trace exportieren\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Noch keine Debug-Ereignisse erfasst.\r
\r
settings-dev-debug-key-generated = API-Schlüssel generiert.\r
\r
settings-dev-debug-copied = In die Zwischenablage kopiert.\r
\r
## Packs\r
\r
packs-delete-title = Entferne { $name}\r
\r
wizard-modrinth-packs = Modrinth Modpacks\r
\r
wizard-modrinth-search = Suche Modrinth Modpacks…\r
\r
wizard-technic-packs = Technische Modpacks\r
\r
wizard-technic-search = Technische Modpacks… durchsuchen\r
\r
wizard-atlauncher-packs = ATLauncher Modpacks\r
\r
wizard-atlauncher-search = Suche ATLauncher Modpacks…\r
\r
wizard-atlauncher-loading = Lade ATLauncher Modpacks…\r
\r
wizard-atlauncher-empty = Keine ATLauncher Modpacks stimmen dieser Suche zu.\r
\r
wizard-atlauncher-mc = Minecraft { $version }\r
\r
wizard-ftb-title = Füttere das Biest\r
\r
wizard-ftb-import-only = FTB-Pakete sind nur importiert. Laden Sie das Paket mit der FTB-App oder von feed-the-beast herunter. om, dann importieren Sie das Archiv hier. TwilightMC verwendet keinen FTB-API-Schlüssel.\r
\r
wizard-ftb-import-action = FTB-Paket importieren\r
\r
wizard-pack-version = Version\r
\r
wizard-pack-install = Installieren\r
\r
wizard-pack-installing = Installiere…\r
\r
settings-services-pastebin = Pastebin-Service\r
\r
settings-services-pastebin-desc = Optionales Log / Absturz Upload & Freigabe. Typ, Basis-URL und Token bleiben bestehen; leere Basis-URL verwendet den Service Standard.\r
\r
settings-pastebin-type = Service-Typ einfügen\r
\r
settings-pastebin-base-url = Basis-URL\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = optional\r
\r
settings-services-servers = Service-Server\r
\r
settings-metadata-server = Metadaten-Server\r
\r
settings-metadata-server-desc = Benutzerdefinierte Meta v1 Basis-URL; leer = Standard Mojang/Prism/Freesm Failover Kette.\r
\r
settings-assets-server = Assets Server\r
\r
settings-fml-libraries-server = Legacy-FML Bibliotheken Server\r
\r
settings-fml-libraries-server-desc = Benutzerdefinierte Legacy Forge/FML Bibliotheken Basis-URL (Minecraft 1.5.2 und früher); leer = default.\r
\r
settings-user-agent = User-Agent\r
\r
settings-use-default = Standard verwenden\r
\r
settings-services-api-keys = API-Schlüssel\r
\r
settings-msa-client-id = Microsoft-Authentifizierung (MSA-Client-ID)\r
\r
settings-msa-client-id-desc = Benutzerdefiniertes Überschreiben; leer = eingebauter Standard.\r
\r
settings-modrinth-token = Modrinth (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = optionales persönliches Token\r
\r
settings-modrinth-token-desc = Optionales persönliches Token über Autorisierung angehängt wenn konfiguriert; leer = Schlüssellos. Wird nach dem Speichern nie wieder angezeigt.\r
\r
settings-technic-key = Technisch (Technische API / Plattformschlüssel)\r
\r
settings-technic-api-base = Technische API Basis-URL\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Dienste gespeichert.\r
\r
wizard-curseforge-packs = CurseForge Modpacks\r
\r
wizard-curseforge-search = Suche CurseForge Modpacks…\r
\r
wizard-curseforge-keyless = CurseForge benötigt einen API-Schlüssel und die aktivierte Integration. Konfigurieren Sie ihn unter Einstellungen -> Dienste -> API-Keys -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Im Browser öffnen, um manuell herunterzuladen\r
\r
worlds-browse-curseforge = FluseForge Welten durchsuchen\r
\r
worlds-curseforge-title = FluseForge Welten\r
\r
worlds-curseforge-notice = CurseForge Welten benötigen CurseForge aktiviert + einen API-Schlüssel. Wenn eine Welt zur Verteilung gesperrt ist, öffnen Sie sie in Ihrem Browser und importieren sie manuell.\r
\r
worlds-curseforge-install = Installieren\r
\r
worlds-curseforge-blocked = Zur Verteilung gesperrt\r
\r
worlds-curseforge-installed = CurseForge world installiert.\r
\r
settings-pastebin-type-custom = Eigene\r
\r
platform-custom = Eigene\r
\r
platform-import = Importieren\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = CurseForge\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Jörg\r
\r
platform-technic = Technisch\r
\r
loader-none = Keine\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Schmieden\r
\r
loader-fabric = Stoff\r
\r
loader-quilt = Quilt\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Reinigungsraum\r
\r
loader-legacy-fabric = Altes Stoff\r
\r
loader-horizon = Horizont (Rost)\r
\r
browse-search-worlds-curseforge = Suche CurseForge Welten.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Nur Downloadbar\r
\r
browse-worlds-no-downloadable = Keine herunterladbaren Welten entsprechen diesem Filter.\r
\r
browse-worlds-searching = Suche CurseForge.\r
\r
browse-worlds-files-loading = Lade Weltdateien.\r
\r
browse-worlds-select = Wähle eine Welt aus, um sie zu inspizieren.\r
\r
browse-worlds-files-empty = Keine Dateien für diese Welt gelistet.\r
\r
browse-worlds-file-version = Weltdatei\r
\r
browse-worlds-download-install = Welt herunterladen & installieren\r
\r
browse-worlds-installing = Welt wird installiert.\r
\r
browse-worlds-blocked-fallback = Diese Welt ist für den Vertrieb gesperrt. Öffne die CurseForge-Seite in deinem Browser, um sie manuell herunterzuladen.\r
\r
browse-worlds-open-page = CurseForge Seite öffnen\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Zur Verteilung gesperrt\r
\r
download-stage-downloading = Herunterladen\r
\r
download-stage-installing = Installiere\r
\r
download-stage-resolving = Lösen\r
\r
download-stage-extracting = Extrahieren\r
\r
edit-components-loader-version = Ladeversion: { $version}\r
\r
edit-components-loader-latest = neueste Stable\r
\r
edit-loader-title = Mod-Lader ändern\r
\r
edit-loader-desc = Aktualisiert die Metadaten dieser Instanz. Loader-Artefakte werden beim Start heruntergeladen; jetzt werden keine Dateien kopiert.\r
\r
edit-loader-horizon-note = Horizon ist ein einheimischer Rust-Motor und kann nicht von hier aus umgeschaltet werden.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Loader-Version (leer = neueste Stable)\r
\r
edit-loader-save = Lader anwenden\r
\r
edit-loader-saving = Anwendung.\r
\r
edit-loader-saved = Mod-Lader aktualisiert.\r
\r
edit-vanilla-title = Kein Mod-Loader installiert\r
\r
edit-vanilla-desc = Vanilla und Horizon Instanzen können keine Mods ausführen. Installieren Sie Fabric, Quilt, Forge, NeoForge oder einen anderen unterstützten Loader in Version Components, dann kommen Sie zurück um Mods hinzuzufügen.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Installieren Sie einen Mod-Lader, bevor Sie Mods herunterladen.\r
\r
edit-show-incompatible = Inkompatible anzeigen\r
\r
edit-sort-enabled = Aktiviert\r
\r
edit-sort-name = Name\r
\r
edit-sort-version = Version\r
\r
edit-sort-size = Größe\r
\r
edit-sort-modified = Geändert\r
\r
edit-mods-no-match = Keine installierten Mods entsprechen diesem Filter.\r
\r
edit-mod-actions = Aktionen\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Aktiviert\r
\r
edit-mod-disabled = Deaktiviert\r
\r
edit-mod-description-empty = Die Metadaten dieses Mods enthalten keine Beschreibung.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Datei\r
\r
edit-mod-incompatible-badge = Inkompatibel\r
\r
edit-mod-incompatible-version = Diese Mod wurde nicht für Minecraft { $version } gebaut.\r
\r
edit-select-mod-hint = Wähle eine Mod aus, um seine Metadaten zu untersuchen und sie zu aktivieren, zu deaktivieren oder zu löschen.\r
\r
edit-view-configs = Einstellungen anzeigen\r
\r
edit-view-configs-title = Öffnet den Instanz-Konfigurationsordner\r
\r
mod-show-incompatible = Inkompatible anzeigen\r
\r
mod-incompatible = Inkompatibel\r
\r
mod-incompatible-title = Inkompatible Version\r
\r
mod-incompatible-confirm = Diese Version entspricht nicht der Minecraft-Version oder -Loader. Trotzdem installieren?\r
\r
mod-install-anyway = Trotzdem installieren\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Einige Mods konnten nicht automatisch heruntergeladen werden\r
\r
curse-blocked-explain = Diese CurseForge Mods werden für die Verteilung von Drittanbietern blockiert oder konnten nicht gelöst werden. Laden Sie sie in Ihrem Browser herunter und installieren Sie TwilightMC automatisch die passenden Gläser in minecraft/mods.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Öffnen\r
\r
curse-blocked-open-all = Alle öffnen\r
\r
curse-blocked-downloads-watcher = Ihren Download-Ordner für passende .jar-Dateien ansehen\r
\r
curse-blocked-watching = Downloads werden angesehen\r
\r
curse-blocked-installed = Installiert\r
\r
curse-blocked-still-missing = Noch fehlt\r
\r
curse-blocked-exact-url = Exakte Download-URL\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Sicherheitsdaten von Modgrade\r
\r
modgrade-view-page = Auf Modgrade anzeigen\r
\r
modgrade-confirmed-malware = Bestätigte Malware\r
\r
modgrade-warning = Sicherheitswarnung\r
\r
modgrade-blocked-download = Download blockiert: Malware auf dieser Plattform bestätigt\r
\r
modgrade-not-checked = Nicht geprüft\r
\r
modgrade-offline = Offline: Verwendung von zwischengespeicherten Sicherheitsdaten\r
\r
modgrade-feed-enabled = Modgrade Malware-Feed (offline, Null-Telemetrie)\r
\r
modgrade-live-lookup-enabled = Modgrade Live-Projekt-Suche (opt-in)\r
\r
modgrade-settings-section = Modgrade Sicherheit\r
\r
settings-instances-source = Instanzverzeichnisquelle\r
\r
settings-instances-source-twilightmc = TwilightMC Verzeichnis\r
\r
settings-instances-source-prism = Prisma / MultiMC Verzeichnis\r
\r
settings-instances-source-freesm = Freesm-Verzeichnis\r
\r
settings-instances-source-auto = Auto (bevorzugen Prismen/Freis)\r
\r
dialog-export-mrpack = Modrinth-Paket exportieren\r
\r
filter-mrpack = Modrinth Pack (.mrpack)\r
\r
edit-export-mrpack = .mrpack exportieren\r
\r
settings-unlocked-secrets = Gesperrte Geheimnisse\r
\r
settings-unlocked-secrets-desc = Geheime Themes, die du entdeckt hast.\r
\r
settings-secret-theme = Geheimes Theme\r
\r
easter-egg-unlocked = Geheimes Theme entsperrt: { $name}\r
\r
badapple-title = Falsches Apple!!\r
\r
badapple-play = Spielen\r
\r
badapple-pause = Pause\r
\r
badapple-reset = Zurücksetzen\r
\r
badapple-close = Schließen\r
\r
badapple-canvas-label = Falsche Apple Silhouette Animation\r
\r
badapple-note = Eine monochrome Silhouette Tribut. Kein Audio ist gebündelt.\r
\r
theme-preset-christmas-dark = Weihnachten dunkel\r
\r
theme-preset-christmas-light = Weihnachtslicht\r
\r
settings-seasonal-theme = Saisonthema (Auto-Weihnachten im Dezember)\r
\r
settings-seasonal-theme-desc = Wechseln Sie im Dezember automatisch zu Weihnachten Dunkel oder Licht.\r
\r
settings-seasonal-enabled = Saisonales Theme aktiviert.\r
\r
settings-seasonal-disabled = Saisonales Theme deaktiviert.\r
\r
settings-december-banner = Es ist Dezember — versuchen Weihnachten Dunkel/Licht?\r
\r
settings-december-apply = Weihnachts-Theme anwenden\r
\r
settings-december-dismiss = Verwerfen\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Lade Komponenten.\r
\r
vc-filter-placeholder = Komponenten filtern.\r
\r
vc-col-name = Name\r
\r
vc-col-version = Version\r
\r
vc-col-type = Typ\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Mittlere Zuordnungen\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Eigene\r
\r
vc-badge-custom = Eigene\r
\r
vc-badge-disabled = Deaktiviert\r
\r
vc-toggle-enabled = Umschalten aktiviert\r
\r
vc-saved = Komponente gespeichert.\r
\r
vc-removed = Komponente entfernt.\r
\r
vc-customized = Komponente angepasst an einen lokalen Patch.\r
\r
vc-reverted = Lokaler Patch zurückgesetzt.\r
\r
vc-version-changed = Version gesetzt auf { $version}.\r
\r
vc-patch-saved = Patch gespeichert.\r
\r
vc-added = Komponente hinzugefügt.\r
\r
vc-jarmod-added = Jar Mod hinzugefügt.\r
\r
vc-install-loader = Laden installieren...\r
\r
vc-change-version = Version ändern...\r
\r
vc-move-up = Nach oben\r
\r
vc-move-down = Nach unten\r
\r
vc-remove = Entfernen\r
\r
vc-customize = Anpassen\r
\r
vc-revert = Zurücksetzen\r
\r
vc-edit-json = JSON bearbeiten...\r
\r
vc-add-empty = Leer hinzufügen...\r
\r
vc-add-jarmod = Zu Minecraft.jar...\r
\r
vc-download-all = Alle herunterladen\r
\r
vc-reload = Reload\r
\r
vc-apply = Anwenden\r
\r
vc-add = Hinzufügen\r
\r
vc-loader-installed = Lader installiert.\r
\r
vc-loader-note = Passende Zwischenabbildungen und LWJGL werden bei Bedarf automatisch hinzugefügt.\r
\r
vc-mapping-version = Zwischenversion (leer = Minecraft)\r
\r
vc-mapping-version-hint = passend Minecraft\r
\r
vc-change-version-title = Version ändern: { $name}\r
\r
vc-version-search = Versionen durchsuchen.\r
\r
vc-version-manual = Oder geben Sie eine Version manuell ein.\r
\r
vc-no-versions = Keine Versionen gefunden.\r
\r
vc-type-release = Freigabe\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Alte Beta\r
\r
vc-type-old-alpha = Alte Alpha\r
\r
vc-recommended = empfohlen\r
\r
vc-detail-kind = Art\r
\r
vc-detail-local-patch = Lokaler Patch\r
\r
vc-detail-requires = Benötigt\r
\r
vc-edit-json-hint = Lokale Patches/<uid>.json überschreiben. UID kann nicht geändert werden.\r
\r
vc-empty-name = Komponentenname\r
\r
vc-download-all-done = Abgerufen { $count } Komponenten.\r
\r
vc-detail-provenance = Herkunft\r
\r
vc-provenance-upstream = Upstream-Meta\r
\r
vc-detail-conflicts = Konflikte\r
\r
common-copied = Kopiert\r
\r
server-copy-failed = Konnte nicht kopieren\r
\r
server-state-crashed = Abgestürzt\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Software\r
\r
server-tab-plugins = Plugins\r
\r
server-address = Serveradresse\r
\r
server-backups-open = Öffnen\r
\r
server-snapshots-note = Notiz\r
\r
server-snapshots-meta = Version / Dateien\r
\r
server-snapshots-created = Momentaufnahme erstellt.\r
\r
server-software-desc = Wechseln, aktualisieren, downgraden oder Server-Software und Minecraft-Version neu installieren. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\` und \`eula.txt\` werden beibehalten.\r
\r
server-software-current = Aktuell\r
\r
server-software-label = Server-Software\r
\r
server-software-version = Minecraft-Version\r
\r
server-software-loader-version = Loader Version (optional)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` werden beibehalten; das alte Artefakt wird erneut aufgelöst.\r
\r
server-software-blocked-running = Stoppen Sie den Server, bevor Sie die Software ändern.\r
\r
server-software-applying = Anwendung.\r
\r
server-software-apply = Software anwenden\r
\r
server-software-updated = Server-Software aktualisiert.\r
\r
server-plugins-desc = Verwalte \`.jar\`s in \`plugins/\` (Paper/Purpur/Velocity) oder \`mods/\` (Fabric/Forge/NeoForge); enable/deaktivieren (\`.jar.disabled\`), upload, delete and 1-click install from Modrinth. Modgrade safety checked.\r
\r
server-plugins-add-local = .jar hochladen\r
\r
server-plugins-empty = Keine Plugins/Mods installiert.\r
\r
server-plugins-added = Plugin hinzugefügt.\r
\r
server-plugins-installed = Plugin installiert.\r
\r
server-plugins-delete-confirm = { $name}?\r
\r
server-plugins-enable = Aktivieren\r
\r
server-plugins-disable = Deaktivieren\r
\r
server-plugins-search-placeholder = Modrinth Plugins / Mods suchen...\r
\r
server-plugins-no-results = Keine Ergebnisse.\r
\r
server-plugins-install = Installieren\r
\r
server-stop = Stoppen\r
\r
security-passed = Sicher / Übergeben\r
\r
security-warning = Warnung\r
\r
security-confirmed-malware = Bestätigte Malware\r
\r
security-unverified = Unverifiziert / bereinigt\r
\r
security-not-checked = Nicht geprüft\r
\r
security-scan-safety = Scan-Sicherheit\r
\r
security-scan-plugins-safety = Scanne die Sicherheit der Plugins\r
\r
security-scanning = Scannen.\r
\r
security-scanned = Sicherheits-Scan abgeschlossen.\r
\r
security-scan-failed = Scan fehlgeschlagen.\r
\r
security-attribution = Sicherheitsdaten von Modgrad.\r
\r
security-section = Sicherheit & Malware-Suche\r
\r
security-offline-note = Offline malware.json Feed verwendet Null pro mod Telemetrie; Live-Suche nur öffentliche Modrinth/CurseForge IDs oder ausgewählte Datei-Hashes wenn sie ausgelöst werden.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Modrinth Hash-Verifizierung (version_file SHA-1)\r
\r
security-block-malware = Bestätigte Malware kann nicht heruntergeladen werden.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & Speicher\r
\r
inst-settings-tab-window = Fenster & Konsole\r
\r
inst-settings-tab-env = Umgebung & Befehle\r
\r
inst-settings-tab-notes = Notizen\r
\r
inst-settings-override = Globale Einstellungen überschreiben\r
\r
inst-settings-reset = Auf globale Standardwerte zurücksetzen\r
\r
inst-settings-save = Einstellungen speichern\r
\r
inst-settings-saved = Instanz-Einstellungen gespeichert.\r
\r
inst-settings-reset-done = Instanz überschreibt das Zurücksetzen auf globale Standards.\r
\r
inst-settings-loading = Instanz-Einstellungen werden geladen...\r
\r
inst-settings-save-failed = Instanz-Einstellungen konnten nicht gespeichert werden.\r
\r
inst-settings-using-global = Globale Launcher-Einstellungen verwenden.\r
\r
inst-settings-java-title = Java-Installation\r
\r
inst-settings-java-select = Entdeckte Java Laufzeit\r
\r
inst-settings-java-auto = Auto-Erkennung / Globaler Standard\r
\r
inst-settings-java-path = Eigene Java-Ausführung\r
\r
inst-settings-java-path-placeholder = Pfad zu javaw / java ausführbar\r
\r
inst-settings-java-browse = Durchsuchen...\r
\r
inst-settings-java-skip-compat = Java-Kompatibilitätsprüfung überspringen\r
\r
inst-settings-memory-title = Speicher- & Müllsammler\r
\r
inst-settings-memory-min = Minimaler Speicher (MiB)\r
\r
inst-settings-memory-max = Maximaler Speicher (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Standard\r
\r
inst-settings-gc-auto = Auto\r
\r
inst-settings-gc-zgc = Generatives ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = Aikars G1GC\r
\r
inst-settings-gc-custom = Eigene\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Argument-Anwendung\r
\r
inst-settings-jvm-mode-replace = Ersetze globale JVM-Args\r
\r
inst-settings-jvm-mode-append = An globale JVM-Args anhängen\r
\r
inst-settings-jvm-args-placeholder = z. B. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Spielfenster\r
\r
inst-settings-window-maximized = Maximiert starten / Vollbild\r
\r
inst-settings-window-width = Fensterbreite (px)\r
\r
inst-settings-window-height = Fensterhöhe (px)\r
\r
inst-settings-console-title = Konsole & Konto\r
\r
inst-settings-console-inherit = Erben global\r
\r
inst-settings-console-yes = Ja\r
\r
inst-settings-console-no = Nein\r
\r
inst-settings-show-console = Konsole beim Ausführen anzeigen\r
\r
inst-settings-auto-close-console = Konsole automatisch schließen, wenn das Spiel sauber beendet wird\r
\r
inst-settings-account-label = Bevorzugtes Konto\r
\r
inst-settings-account-global = Aktives globales Konto verwenden\r
\r
inst-settings-env-title = Umgebungsvariablen\r
\r
inst-settings-env-desc = Benutzerdefinierte Umgebungsvariablen, die an den Minecraft-Kindprozess übergeben werden.\r
\r
inst-settings-env-key = Variablenname\r
\r
inst-settings-env-value = Wert\r
\r
inst-settings-env-add = Variable hinzufügen\r
\r
inst-settings-env-empty = Keine Umgebungsvariablen pro Instanz definiert.\r
\r
inst-settings-commands-title = Befehle & Hooks starten\r
\r
inst-settings-commands-warning = Sicherheitshinweis: Wrapper, Vorstart und Post-Exit-Befehle führen direkt mit Ihren lokalen Benutzerberechtigungen aus. Geben Sie nur Befehle ein, denen Sie vertrauen.\r
\r
inst-settings-wrapper-cmd = Wrapper Befehl\r
\r
inst-settings-wrapper-placeholder = z.B. gamemoderun oder mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Befehl vor dem Start\r
\r
inst-settings-prelaunch-placeholder = Läuft vor dem Start von Minecraft (ohne Beenden bricht den Start ab)\r
\r
inst-settings-postexit-cmd = Kommando nach Beenden\r
\r
inst-settings-postexit-placeholder = Läuft nach Minecraft-Beenden\r
\r
inst-settings-commands-vars-hint = Verfügbare Variablen: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Instanznotizen\r
\r
inst-settings-notes-desc = Persönliche Notizen, modpack Erinnerungen oder Serveradressen für diese Instanz.\r
\r
inst-settings-notes-placeholder = Notizen für diese Instanz schreiben...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Automatisch nach der Installation optimieren und duplizieren\r
\r
cas-auto-deduplicate-desc = Führt die nicht-blockierte Hintergrunddeduplizierung von Mods/, Ressourcepacks/, und shaderpacks/ in den globalen CAS Store aus, wenn das Null-Kopieren-Verlinken aktiviert ist.\r
\r
security-partly-checked = Teilweise überprüft\r
\r
security-modgrade-lookup = Modgrade Suche\r
\r
security-modgrade-lookup-title = Modgrade Project Lookup API prüfen\r
\r
security-modgrade-looking-up = Sucht auf...\r
\r
security-modgrade-lookup-done = Modgrad-Suche abgeschlossen ({ $count } Element(e) überprüft.\r
\r
security-modgrade-lookup-failed = Modgrade Suche fehlgeschlagen.\r
\r
security-modgrade-view-page = Auf Modgrade anzeigen\r
`;export{e as default};
