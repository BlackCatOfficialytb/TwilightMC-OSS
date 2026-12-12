# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Abbrechen

common-save = Speichern

common-close = Schließen

common-open = Öffnen

common-reset = Zurücksetzen

common-restore = Wiederherstellen

common-delete = Löschen

common-clear = Leeren

common-copy = Kopieren

common-rename = Umbenennen

common-back = Zurück

common-next = Weiter

common-add = Hinzufügen

common-retry = Wiederholen

common-refresh = Aktualisieren

common-loading = Laden...

common-unknown = unbekannt

common-none = nichts

common-on = an

common-off = aus

common-active = Aktiv

common-default = Standard

common-custom = individuell

common-ok = OK

backend-unavailable = Tauri Backend in dieser Vorschau nicht verfügbar.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Warnung

alert-cancel = Abbrechen

alert-ok = OK

toast-dismiss = Zum Verwerfen klicken

toast-region-label = Benachrichtigungen

toast-logs-copied = Protokolle in die Zwischenablage kopiert.

toast-copy-failed = Kopieren fehlgeschlagen: { $error}

toast-launch-failed = Start fehlgeschlagen: { $error}

toast-renamed = Umbenannt in { $name}.

toast-rename-failed = Umbenennen fehlgeschlagen: { $error}

toast-exported-twpack = Exportiert { $name } als .twpack.

toast-export-failed = Export fehlgeschlagen: { $error}

toast-shortcut-created = Verknüpfung erstellt: { $path}

toast-shortcut-failed = Verknüpfung fehlgeschlagen: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Instanzen

nav-servers = Server & P2P

nav-downloads = Downloads

nav-settings = Einstellungen

nav-accounts = Konten

nav-add-instance = Instanz hinzufügen

nav-manage-accounts = Konten verwalten

nav-manage-signin = verwalten & anmelden

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Seitenleiste einklappen

nav-back-instances-title = Zurück zur Instanzbibliothek

mode-launcher = Launcher

mode-client = Client

status-ready = Bereit

status-launching = Läuft { $name }…

status-launching-server = Führe { $name } → { $server }…

status-launching-world = Führe { $name } → Welt "{ $world }"…

status-launch-failed = Start fehlgeschlagen

status-modpack-installed = Modpack installiert.

status-instance-trash = Instanz in den Papierkorb verschoben.

status-instance-deleted = Instanz gelöscht.

status-moved-group = { $name } nach { $group } verschoben.

status-ungrouped = { $name } ist ungrouted.

status-copied = { $name } kopiert.

status-copy-failed = Kopieren fehlgeschlagen: { $error}

status-renamed = Benannt { $name } in { $newName}.

status-exported = Exportiert nach { $path}.

status-packing = Verpackung mit 7z…

status-shortcut-created = Verknüpfung erstellt: { $path}

status-instance-created = Instanz { $name } erstellt.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Dateiauswahl in diesem Build nicht verfügbar.

status-java-saved = Java-Einstellungen gespeichert.

status-folders-updated = Ordner aktualisiert.

status-staging-cleaned = Staging bereinigt.

page-instances-title = Instanzen

page-instances-subtitle = Deine Bibliothek — öffne den Assistenten oder lege ein Päckchen.

page-servers-title = Server & P2P

page-servers-subtitle = Erstelle und führe lokale Server mit dem Minekube Connect Tunnel.

page-downloads-title = Downloads

page-downloads-subtitle = Direkte Downloads landen in einem späteren Meilenstein.

header-back-instances = Zurück zu den Instanzen

action-add-instance = Instanz hinzufügen

action-instance-folder = Instanzordner

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Einstellungen

filter-instances = Filterinstanzen…

console-title = Konsolen-Drawer (Echtzeit-Protokolle)

console-running = läuft

console-clear = Leeren

console-copy = Kopieren

console-kill = Beenden

console-hide = Verstecken

console-collapse = Konsole einklappen

console-expand = Konsole ausklappen

console-collapse-short = Einklappen

console-kill-title = Beende den Spielprozess

console-empty = Die Ausgabe des Spiels erscheint hier, sobald du startest.

console-kill-requested = töten angefordert

console-exit-code = Launcher entdeckte, dass der Prozess mit dem Exit-Code { $code }, oder 0x{ $hex } beendet wurde.

## Instance grid and card

grid-aria = Instanzen

grid-no-match = Keine Instanzen stimmen mit "{ $query }" überein.

grid-empty-title = Noch keine Instanzen

grid-empty-body = Erstellen Sie eine aus einer Versionsliste oder legen Sie eine .mrpack / .twpack in den Assistenten.

grid-add = Instanz hinzufügen

instance-never-played = Nie gespielt

instance-menu = Menü

instance-play = Spielen

instance-edit = Instanz bearbeiten

instance-open-folder = Ordner öffnen

instance-view-logs = Logs einsehen

instance-delete = Löschen

instance-meta-never = Minecraft { $version }

instance-meta-played = Minecraft { $version }, { $date } das letzte mal gespielt, insgesamt { $duration } gespielt

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] Mods
    } installiert

instance-name = Name der Instanz

## Instance context panel

ctx-aria = Ausgewählte Instanzdetails

ctx-close-title = Panel schließen (Esc)

ctx-close-aria = Auswahl löschen und die Instanzleiste schließen

ctx-change-icon-title = Instanz-Symbol ändern

ctx-change-icon-aria = Symbol für diese Instanz ändern

ctx-rename-title = Instanz umbenennen

ctx-rename-aria = Instanz umbenennen

ctx-group = Gruppe

ctx-launch-title = { $name } starten

ctx-launch-running = Ein Spiel läuft bereits

ctx-kill-title = Laufendes Spiel stoppen

ctx-change-group-title = Diese Instanz in eine andere Gruppe verschieben

ctx-group-none = Keine Gruppe

ctx-new-group = Neue Gruppe…

ctx-add-group = Hinzufügen

ctx-folder-title = Öffnet den Instanzordner

ctx-folder-unknown = Speicher unbekannt

ctx-export-zip-title = Diese Instanz als .zip exportieren

ctx-export-twpack-title = Exportiere diese Instanz als komprimierte .twpack (7z)

ctx-copy-title = Diese Instanz klonen

ctx-shortcut-title = Erstellen Sie eine Desktop-Verknüpfung, die diese Instanz startet

action-launch = Starten

action-kill = Beenden

action-edit = Bearbeiten

action-change-group = Gruppe ändern

action-folder = Ordner

action-export = Exportieren

action-export-twpack = Export .twpack

action-copy = Kopieren

action-delete = Löschen

action-shortcut = Verknüpfung erstellen

action-rename = Umbenennen

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } Stunde
       *[other] { $hours } Stunden
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } Minute
       *[other] { $minutes } Minuten
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } Sekunde
       *[other] { $seconds } Sekunden
    }

## Client mode

client-no-account = Kein Konto ausgewählt

client-no-account-body = Wähle oder erstelle einen Account, um deinen Charakter hier zu sehen.

client-open-accounts = Kontoverwaltung öffnen

client-skin-title = Skin PNG tauschen

client-cape-title = Tausche das Kap PNG

client-reset-title = Zurück zum Standard-Look

client-skin = Skin…

client-cape = Kap…

client-reset = Zurücksetzen

client-quick-launch = Schnellstart

client-no-instances = Noch keine Instanzen

client-console-title = Konsolen-Schublade öffnen

client-console = Konsole

client-launch = SPIEL LAUNCHEN

client-game-running = SPIELER…

client-no-instance = keine Instanz ausgewählt

client-my-servers = Meine Server

client-servers-note = nur du entscheidest, was hier lebt

client-join = Beitreten

client-join-title = Schließe dich { $address } mit { $instance } an

client-remove-pin = Von meinen Servern entfernen

client-no-pins = Noch keine angehefteten Server — füge einen unten hinzu.

client-pin-name = Name

client-pin-address = host.or.ip[:port]

client-pin = Pin

client-pin-invalid = Adresse muss ein Hostname sein (optional host:port).

accounts-overview = Übersicht

accounts-add = Konto hinzufügen

accounts-saved = Gespeicherte Konten

accounts-sections-aria = Accounts Sektionen

accounts-overview-title = Kontoübersicht

accounts-overview-desc = Das Zeichen startet mit der äußeren Schicht des Hütes/der Jacke.

accounts-preview-title = Vorschau { $name}

accounts-active-badge = AKTIV

accounts-uuid = Profil-UUID

accounts-skin-source = Skin-Quelle

accounts-cape = Kap

accounts-renewable = Erneuerbares Token

accounts-skin-default = Standard (Steve/Alex)

accounts-skin-custom = benutzerdefinierter Skin

accounts-cape-custom = eigenes Kap

accounts-none = nichts

accounts-token-yes = ja — Lautlose Aktualisierung verfügbar

accounts-token-no = o

accounts-empty-title = Noch keine Konten

accounts-empty-body = Fügen Sie ein Offline-Profil hinzu, melden Sie sich mit Ely.by oder Microsoft an oder weisen Sie auf einen beliebigen Yggdrasil-Server — alles lebt im Abschnitt Konto hinzufügen.

accounts-add-one = Konto hinzufügen

accounts-add-title = Konto hinzufügen

accounts-add-desc = Offline-Profile, Ely.by (Browser oder Gerätecode), Microsoft und benutzerdefinierte Yggdrasil-Server.

accounts-saved-title = Gespeicherte Konten

accounts-saved-desc = Legen Sie das aktive Profil fest, erneuern Sie Token leise und bearbeiten Sie Skins — oder entfernen Sie Konten.

account-type-offline = Offline

account-type-microsoft = Microsoft

account-type-elyby = Ely.von

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Skin & Cap

account-refresh-title = Token dieses Kontos stillschweigend erneuern

account-refreshing = Aktualisiere…

account-refresh = Token aktualisieren

account-set-active = Aktiv setzen

account-remove = Entfernen

accounts-remove-confirm-title = { $name}?

accounts-remove-confirm = Dieses Konto und seine gespeicherten Skin-Daten werden aus dem Launcher entfernt. Sie können es später erneut hinzufügen.

accounts-removed = Konto entfernt

account-no-accounts = Noch keine Konten — füge einen oben hinzu.

account-skin-label = Skin:

account-cape-label = Kap:

account-editor-save = Speichern

account-editor-clear = Leeren

choose-skin = Wähle ein Skin PNG

choose-cape = Wählen Sie ein Bild PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Offline

signin-tab-elyby = Ely.von

signin-tab-microsoft = Microsoft

signin-tab-custom = Eigene

signin-offline-placeholder = Offline-Benutzername (3-16 Buchstaben, Ziffern, _)

signin-offline-uuid = JVM UUID v3 Vorschau:

signin-offline-note = Kein Passwort, keine Überprüfung — das Spiel läuft als dieser Benutzername mit einer deterministischen Offline-UUID.

signin-add = Hinzufügen

signin-ms = Mit Microsoft anmelden

signin-ms-note = Ein Gerätecode öffnet das Anmeldeformular unter microsoft.com/link — kein Passwort wird jemals in den Launcher eingegeben.

signin-requesting = Gerätecode… wird angefordert

signin-enter-code = Geben Sie diesen Code an

signin-device-code = Gerätecode

signin-copied = Kopiert

signin-copy-code = Code kopieren

signin-restart = Neustart

signin-waiting = Warten auf das Abschließen der Anmeldung in…

signin-signed-in = Eingeloggt - Konto gespeichert.

signin-ely-done = Eingeloggt - das Ely.by Konto wird gespeichert und aktiv.

signin-another = Ein anderes Konto anmelden

signin-ely-title = Mit Ely.by anmelden

signin-ely-browser = Mit Browser anmelden (empfohlen)

signin-ely-waiting = Warte auf den Browser…

signin-ely-browser-note = Öffnet account.ely.by in Ihrem Browser und gibt automatisch zurück — kein Passwort gibt jemals den Launcher ein.

signin-ely-device = Gerätecode verwenden

signin-ely-open = Seite öffnen

signin-ely-classic = Klassischer Login (Fallback) — Benutzername & Passwort

signin-ely-classic-note = Deine Haut, Cap und UUID kommen direkt von Ely.by. Startet den SHA-256 verifizierten authlib-injector Agent mit dem Ziel authserver.ely.by — keine URL zur Konfiguration.

signin-username-email = Ely.by Benutzername oder E-Mail

signin-password = Passwort

signin-signing-in = Anmelden…

signin-sign-in = Anmelden

signin-custom-url = Server-URL (authlib-injector)

signin-custom-username = Benutzername (3-16 Buchstaben, Ziffern, _)

signin-skin-png = Skin PNG:

signin-cape-png = Kap-PNG:

signin-add-custom = Benutzerdefiniertes Konto hinzufügen

signin-custom-note = Der Launcher holt den SHA-256 verifizierten authlib-injector Agent automatisch in <shared>/libraries/ beim nächsten Start dieses Kontos ab.

## Settings

settings-sections-aria = Einstellungsbereiche

settings-back-title = Zurück zur Instanzbibliothek

settings-appearance = Erscheinung

settings-java = Java & Speicher

settings-horizon = Horizon-Motor

settings-storage = Ordner

settings-api = Dienste

settings-accessibility = Bedienungshilfen

settings-about = Über & Updates

settings-accounts-title = Öffne die eigene Account-Seite

settings-appearance-title = Erscheinung

settings-appearance-desc = Theme-Modus und der Akzent, der den gesamten Launcher neu einfärbt.

settings-theme = Thema

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Dunkler Boden

settings-light-ground = Heller Boden

settings-accent = Akzentfarbe

settings-icon-pack = Icon-Paket

settings-icon-pack-desc = Die Glyph, die im Launcher verwendet wird. Fluent (Auto) folgt dem Theme.

pack-hint-fluent-auto = Freesm-Fluent · folgt dem Theme

pack-hint-fluent = Freesm fließend · leichte Tinte

pack-hint-fluent_dark = Freesm Flüssigkeit · weiße Tinte

pack-hint-breeze_dark = Prism · KDE Breeze dunkel

pack-hint-breeze_light = Prism · KDE-Brise Licht

pack-hint-pe_colored = Prism · Vollfarbige PE

pack-hint-twemoji = Emoji Glyphen · der klassische Look

theme-preset-twilight-dark = Twilight dunkel

theme-preset-twilight-light = Twilight hell

theme-preset-catppuccin-latte = Catppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox Dunkel

theme-preset-gruvbox-light = Gruvbox Licht

theme-preset-high-contrast = Hoher Kontrast

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Flüssiges Licht

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Brise dunkel

icon-pack-breeze_light = Brise Licht

icon-pack-pe_colored = Prism PE farbig

icon-pack-twemoji = Twemoji

settings-custom-theme = Benutzerdefiniertes Theme erstellen

settings-custom-theme-desc = Erstelle deine eigene Palette; sie lebt in diesem Browser und tritt dem Raster oben bei.

settings-theme-name = Theme-Name

settings-ground-type = Bodentyp

settings-dark = Dunkel

settings-light = Hell

settings-token-bg1 = Leinwand

settings-token-bg2 = Oberfläche

settings-token-bg3 = Subtil

settings-token-border1 = Border

settings-token-fg1 = Text

settings-token-fg2 = Text stumm

settings-token-accent1 = Akzent

settings-token-accent2 = Stern-Akzent

settings-token-color-label = { $label } Farbe

settings-token-hex-label = { $label } hex

settings-clone-theme = Aktives Theme klonen

settings-save-theme = Theme speichern

settings-import-export = Import / Export

settings-theme-json = Ein exportiertes Theme JSON hier einfügen

settings-export-draft = Entwurf exportieren

settings-import-json = Aus JSON importieren

settings-clone-title = Farben des aktiven Themes in den Builder kopieren

settings-export-title = Schreibt den Builder Entwurf in das Feld

settings-import-title = Speichert JSON als benutzerdefiniertes Theme im Feld und wendet es an

settings-custom-loaded = Die Token des aktiven Themes wurden geladen — optimieren und speichern.

settings-theme-saved = „{ $name}“.

settings-theme-deleted = Theme gelöscht.

settings-theme-exported = Theme JSON geschrieben unten — kopieren Sie es zum Teilen.

settings-theme-expected = Ein Theme-Objekt erwartet.

settings-theme-imported = Importiert “{ $name}”.

settings-theme-import-failed = Import fehlgeschlagen: { $error}

settings-delete-theme = Löschen { $name}

settings-language = Sprache

settings-language-desc = Wähle die Launcher-Sprache. Änderungen gelten sofort.

language-en-US = Englisch (USA)

language-vi-VN = Tie<unk> <unk> ng Vie<unk> <unk> t (In Bearbeitung)

settings-language-translations-title = Hilf dabei, TwilightMC zu übersetzen

settings-language-fluent-desc = Alle Zeichenketten sind Projektflöte .ftl Dateien in locales/<lang>/main.ftl. Übersetzungen sind Community-basierend auf Crowdin — fehlende Sprachen fallen zurück auf Englisch.

settings-crowdin = Auf Crowdin übersetzen

settings-java-title = Java & Speicher

settings-java-desc = Welche JVM läuft das Spiel und wie viel Speicher es erhält.

settings-java-runtime = Java Laufzeit

settings-java-auto = Auto-Entdeckung (empfohlen)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Benutzerdefiniert — { $path}

settings-java-probing = Probede Systemwurzel…

settings-java-none = Keine Laufzeiten erkannt.

settings-java-rescan = Rescan JREs

settings-java-browse = Benutzerdefiniertes Java… durchsuchen / hinzufügen

settings-java-checking = Überprüfe…

settings-java-apply = Anwenden

settings-java-active = Aktive Laufzeit:

settings-java-auto-lower = Auto-Entdeckung

settings-java-not-applied = (Auswahl noch nicht angewendet)

settings-java-added = Java { $major } hinzugefügt ({ $version})

settings-java-applied = Angewendet. Start wird diese Laufzeit verwenden.

settings-java-reverted = Zurückgesetzt auf Auto-Entdeckung.

settings-java-active-badge = aktiv

settings-memory-title = Speicherzuordnung

settings-memory-hint = 0 = Launcher Standard. Empfohlen: 2048–4096.

settings-save-java = Java-Einstellungen speichern

settings-gc-preset = Müllsammler-Voreinstellung

settings-gc-default = Standard (JVM Standard)

settings-gc-auto = Auto (intelligent)

settings-gc-zgc = Generatives ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikars G1GC

settings-gc-custom = Eigene

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Live-JVM-Flags Vorschau

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Wählen Sie eine Java ausführbare Datei

filter-java = Jalta

settings-horizon-title = Horizon-Motor

settings-horizon-desc = Die einheimische Rust Engine. Instanzen, die mit dem Horizon Loader erstellt wurden, führen Vanille-Welten ohne JVM aus; der Launcher lädt und verifiziert Mojangs Assets vor jedem Start in den Shared Store. Die Binärdatei ist nie gebündelt – zeigen Sie den Launcher auf Ihren eigenen Build.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Horizon Binärdatei

settings-horizon-placeholder = C:\Horizon\horizon.exe (leer = nicht konfiguriert)

settings-horizon-browse = Durchsuchen…

settings-horizon-save = Speichern

settings-horizon-configured = Konfiguriert

settings-horizon-not-configured = Nicht konfiguriert

settings-horizon-missing = (Datei nicht gefunden)

settings-horizon-saved = Gespeichert. Horizon-Instanzen werden mit diesem Programm gestartet.

settings-horizon-cleared = geleert. Horizon-Instanzen können erst gestartet werden, wenn ein Binärprogramm gesetzt ist.

settings-horizon-contract = Vertrag starten:

settings-horizon-contract-note = Horizon Output-Streams in die Konsolen-Schublade; das Stoppen der Engine verwendet den gleichen Prozessbaum wie Java-Instanzen.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Installierte erkennen

settings-horizon-detected = Erkannte Builds

settings-horizon-none-detected = Keine lokale Version gefunden.

settings-horizon-use = Benutzen

settings-horizon-releases = Verfügbare Versionen

settings-horizon-latest = Neueste stabil

settings-horizon-install = Version installieren

settings-horizon-installed = Installiert { $tag }. Es ist nun das aktive Horizon Binär.

settings-horizon-no-platform = Für diese Plattform existiert kein veröffentlichtes Build.

dev-mode-unlocked = Entwicklermodus freigeschaltet.

settings-dev-title = Entwickler

settings-dev-desc = Erweiterte Diagnose- und Debugging-Tools für Launcher und Mod-Entwickler. Änderungen betreffen jeden JVM-Start.

settings-dev-hint = TwilightMC Version

settings-dev-mode = Entwicklermodus

settings-dev-mode-desc = Enthält Entwicklerwerkzeuge und ermöglicht den WebView-Inspector Shortcut (F12 / Strg+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modding & Debugging

settings-dev-jdwp = JDWP Debugger (JVM starts)

settings-dev-jdwp-port = JDWP-Port

settings-dev-mixin = Mixin Debug-Export + ausführliche Protokollierung

settings-dev-filesystem = Dateisystem & CAS-Diagnose

settings-dev-symlinks = Unprivilegierte Symlinks

settings-dev-symlinks-na = Nicht anwendbar auf dieser Plattform

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Link-Strategie

settings-dev-refresh = Diagnose aktualisieren

settings-dev-storage = Speicher & Staging

settings-dev-inspect-config = Überprüfe twilight_config.json

settings-dev-config-title = Rohe Launcher-Konfiguration

settings-dev-close = Schließen

dev-actions-title = Entwickleraktionen

dev-copy-command = Rohes Start-Kommando kopieren

dev-copy-id = Instanz ID / Slug kopieren

dev-copy-path = Kopiere Speicherpfad

dev-copied-command = Raw-Start-Befehl kopiert.

dev-copied-id = Instanz ID kopiert.

dev-copied-path = Speicherpfad kopiert.

settings-choose-horizon = Wählen Sie die Binärdatei der Horizon Engine

filter-executable = Ausführbar

settings-folders-title = Ordner

settings-folders-desc = Wo Instanzen, Bibliotheken, Mods und Downloads leben. Leere Eingaben halten die Standardeingabe im Anwendungsdatenordner.

cas-title = Globale CAS & Kopieren Links

cas-desc = Ein gemeinsam genutzter Content adressierter Store (uv-Stil) dedupliziert Mod Jars während des Starts während des Laufens – Mods Link aus dem CAS statt Duplizieren.

cas-enable = CAS Hardlinks/Symlinks/Konjunktionen verwenden

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = CAS Größe: { $size}

cas-refresh = Aktualisieren

cas-optimize = Optimieren & Deduplicate Instanzen

cas-done-deduplicate = Optimierte { $files } Datei(en) — zurückgeholt { $size}.

cas-gc = Unbenutzten Cache bereinigen (GC)

cas-done-gc = Entfernte { $count } ungenutzte CAS blob(s) ({ $size } zurückgefordert).

settings-app-data = App-Datenordner

settings-open-app-data = Öffnen Sie den App-Datenordner im Datei-Explorer

settings-folder-default = (Standard)

settings-folder-custom = (Brauch)

settings-folder-reset-title = Zurück zum Standard-app-data Unterverzeichnis

settings-folder-pick = Wähle ein Verzeichnis

settings-folder-open = Diesen Ordner im Datei-Explorer öffnen

settings-staging = Staging: { $path}

settings-purge = Staging löschen

settings-purge-title = Löscht den Staging-Bereich

settings-purge-running = Nicht verfügbar, während ein Spiel läuft

settings-folder-instances = Instanzen

settings-folder-instances-hint = Instanz-Bibliothek; Übernahme eines bestehenden Prisms oder FreesmLauncher Shops, wenn vorhanden

settings-folder-shared = Gemeinsame Bibliotheken & Assets

settings-folder-shared-hint = Die Artefaktbibliothek startet Remis von

settings-folder-versions = Versionen

settings-folder-versions-hint = Versionsmetadaten & -gläser

settings-folder-mods = Mods

settings-folder-mods-hint = Zentraler Mods Ordner / Cache

settings-folder-icons = Icons

settings-folder-icons-hint = Eigene Instanz-Symbole

settings-folder-java = Java Laufzeiten

settings-folder-java-hint = Automatisch heruntergeladen Java

settings-folder-skins = Skins

settings-folder-skins-hint = Lokale Skins & kostenlose Capes Store

settings-folder-downloads = Downloads

settings-folder-downloads-hint = Downloads & temporäre Inszenierung

settings-folder-servers = Server

settings-folder-servers-hint = Server-Manager-Root (ein Ordner pro Server)

settings-api-title = Dienste

settings-api-desc = Optionale Schlüssel für Drittanbieter-APIs. Der Launcher arbeitet voll ohne sie — jeder Standardfluss ist ohne Schlüssel.

settings-cf-key = CurseForge API-Schlüssel

settings-cf-configured = (konfiguriert)

settings-cf-not-set = (nicht gesetzt)

settings-cf-desc = Optional: Holen Sie sich Ihren eigenen Schlüssel bei CurseForge for Studios, oder erhalten Sie einen über Freesm Launcher wenn Sie es bevorzugen. Wird vom in-app CurseForge Mod Browser verwendet und um Mods aus importierten CurseForge Paketen automatisch herunterzuladen; lokal gespeichert und nie gebündelt.

settings-cf-enabled = CurseForge Integration aktivieren

settings-cf-enabled-hint = Schaltet jeden Aufruf der CurseForge API aus. Keyless-Importe und Modrinth-Downloads funktionieren weiter.

settings-cf-get-key = Holen Sie sich Ihren CurseForge API-Schlüssel auf console.curseforge.com

settings-cf-placeholder-saved = •••••••••••• (gespeichert — Fügen Sie einen neuen Schlüssel zum Ersetzen ein)

settings-cf-placeholder = CurseForge API-Schlüssel einfügen

settings-cf-save-title = Speichere den CurseForge API-Schlüssel (leert ihn)

settings-cf-saved = Gespeichert. Importierte CurseForge-Pakete lösen ihre Mod-Downloads.

settings-cf-cleared = Entfernt. Der Null-Tastenfluss (Modrinth Core Mods + manueller Import) bleibt aktiv.

settings-a11y-title = Bedienungshilfen

settings-a11y-desc = Unterstützende Profile zur Anpassung von Vorschlägen, Installationen und Installation vor dem Start für Bildschirm-Leser und Bildunterschriftenbenutzer.

settings-blind-title = Blind-Modus

settings-blind-desc = Screen Reader & Audio Navigation. Vorschläge für Minecraft Access und Raum-Audio Mods auf Fabric; Fabric wird dringend über Vanilla oder Horizon empfohlen.

settings-blind-aria = Blind-Modus (Bildschirmleser und Audio-Navigation): schlägt Minecraft Zugriff auf den Stoff vor und empfiehlt Stoffe über Vanilla oder Horizon

settings-blind-toggle = Blind-Modus umschalten

settings-deaf-title = Gehörloser Modus

settings-deaf-desc = Closed captions & visual sound cues. Erzwingt showSubtitles:true in options.txt vor jedem Start und schlägt visual-sound Fabric Modi vor.

settings-deaf-aria = Gehörloser Modus (geschlossene Bildunterschriften und visuelle Tonspues): Erzwingen Sie Subtitles in options.txt vor dem Start wahr und schlagen Sie vor, Visual-Sound Stoffmods zu verwenden

settings-deaf-toggle = Gehörlos-Modus umschalten

settings-a11y-status = Blind-Modus ist { $blind }. Taubmodus ist { $deaf}.

settings-about-title = Über & Updates

settings-about-desc = Erstelle Informationen und Projektverknüpfungen.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = GitHub repository

settings-releases = Releases (stable builds)

settings-report = Ein Problem melden

settings-kofi = Unterstützung für Ko-fi

settings-about-footer = Ein Open-Source Minecraft-Launcher. Vanilla, Fabric und Quilt heute; mehr Lader landen in späteren Meilensteine.

## Edit instance

edit-sections-aria = Instanz-Abschnitte

edit-back = Zurück zur Startseite

edit-components = Versionskomponenten

edit-mods = Mods

edit-screenshots = Screenshots

edit-logs = Logs

edit-settings = Einstellungen

edit-components-title = Versionskomponenten

edit-components-desc = Der Versionsstapel mit dem diese Instanz gestartet wird.

edit-components-mc = Minecraft { $version }

edit-components-loader = Lader: { $loader}

edit-components-last = Zuletzt gespielt: { $date}

edit-components-never = nie

edit-components-future = Das Umschalten der Versionskomponenten (up/downgrade mit Progression) landet in einem späteren Meilenstein.

edit-mods-desc = Jeder .jar in diesem Mods Ordner umbenennt ihn an der Stelle um.

edit-mods-installed = Installiert ({ $count})

edit-filter-mods = Installierte Mods… filtern

edit-get-more-mods-title = Durchsuchen und installieren Sie Mods direkt von Modrinth

edit-get-more-mods = Hol dir mehr Mods

edit-enable = Aktivieren

edit-disable = Deaktivieren

edit-delete-mod = Löschen { $name}

edit-mods-loading = Mods… laden

edit-mods-empty = Keine Mods installiert — Benutzen Sie Add Mod um .jar Dateien auszuwählen, oder Get More Mods.

edit-add-mod = Add Mod

edit-open-mods = Mods Ordner öffnen

edit-open-mods-title = Öffnet den Instanz Mods Ordner

edit-worlds = Welten

edit-worlds-title = Welten

edit-worlds-desc = Einzelspieler-Welten in minecraft/saves. Backups sind Zip-Archive im Ordner der Instanz-Backups.

worlds-installed = Welten ({ $count})

worlds-launch = Spielen

worlds-launch-title = Startet das Spiel direkt in { $name}

worlds-backup = Sichern

worlds-backup-title = Zips { $name } in den Sicherungsordner

worlds-backup-done = Gespeichert { $name } → { $path}

worlds-loading = Lade Welten…

worlds-empty = Noch keine Welten — erstelle eine im Spiel und es taucht hier auf.

worlds-backups = Sicherungen ({ $count})

worlds-backups-empty = Noch keine Sicherungen — verwenden Sie Backup, um eine Welt zu komprimieren.

worlds-open-backups = Sicherungsordner öffnen

worlds-open-backups-title = Öffnet den Ordner für Instanz-Backups

worlds-restore-title = Stellt die Welt in { $name } wieder in den Speicherordner zurück

worlds-restore-confirm-title = Sicherungskopie wiederherstellen?

worlds-restore-confirm = Wiederherstellen der Welt innerhalb { $name } ersetzt den aktuellen Weltordner mit dem gleichen Namen. Das Spiel sollte nicht ausgeführt werden.

worlds-restore-done = Die Welt wurde von { $name } wiederhergestellt.

edit-resourcepacks = Ressourcenpakete

edit-resourcepacks-title = Ressourcenpakete

edit-resourcepacks-desc = Pack-Archive in minecraft/resourcepacks, neueste zuerst.

edit-shaderpacks = Shader-Pakete

edit-shaderpacks-title = Shader-Pakete

edit-shaderpacks-desc = Shader-Archive in minecraft/shaderpacks, neueste zuerst.

packs-installed = Installiert ({ $count})

packs-loading = Lade Pakete…

packs-empty = Noch keine Pakete — laden Sie eines von Modrinth herunter oder importieren Sie eine .zip.

packs-browse-packs = Ressourcenpakete auf Modrinth durchsuchen

packs-browse-shaders = Shader Packs auf Modrinth durchsuchen

packs-browse-title = Sucht Modrinth nach Paketen, die mit diesem Build kompatibel sind

packs-add = Importiere .zip…

packs-add-title = Zu importierende Paketarchive auswählen

packs-open-packs = Ressourcenpakete-Ordner öffnen

packs-open-packs-title = Öffnet den Ressourcenordner

packs-open-shaders = Shader Packs Ordner öffnen

packs-open-shaders-title = Öffnet den Ordner der Shaderpacks

packs-download = Download

packs-download-title = Lädt das ausgewählte Paket in den Paketordner

packs-downloaded = { $name}.

packs-delete-confirm-title = Dieses Paket löschen?

packs-delete-confirm = Entfernt { $name } endgültig aus dem Packs-Ordner.

packs-fonts-confirm-title = Ressourcenpaket enthält Schriften

packs-fonts-confirm =
    { $name } enthält { $count } { $count ->
        [eine] Schriftartdatei
       *[weitere] Schriftartdateien
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 und neuere Versionen können Code aus einer bösartigen .ttf-Schriftart in einem Ressourcenpaket ausführen (Minecraft2Shell). Importiere nur Pakete, denen du vertraust.

packs-fonts-confirm-action = Trotzdem importieren

packs-fonts-cancelled = Import abgebrochen: { $name } enthält Schriftarten und wurde nicht kopiert.

screenshots-copy-image = Bild kopieren

screenshots-copy-path = Pfad kopieren

screenshots-copied-image = Bild in die Zwischenablage kopiert.

screenshots-copied-path = Pfad in die Zwischenablage kopiert.

screenshots-open-folder = Ordner öffnen

screenshots-copy-image-error = Screenshot ist noch nicht geladen.

screenshots-preview-unavailable = Vorschau nicht verfügbar

logs-copy-log = Log kopieren

logs-copied-log = Log in die Zwischenablage kopiert.

logs-empty-content = (leere Logdatei)

logs-select-hint = Wählen Sie einen Log- oder Absturzbericht, um dessen Inhalt anzuzeigen.

screenshots-delete-confirm-title = Diesen Screenshot löschen?

screenshots-delete-confirm = Entfernt { $name } aus dem Screenshot-Ordner für immer.

screenshots-deleted = Screenshot gelöscht.

edit-screenshots-title = Screenshots

edit-screenshots-desc = Jedes PNG in Minecraft/Screenshots, neueste zuerst.

edit-screenshots-loading = Lade Screenshots…

edit-screenshots-empty = Noch keine Screenshots — drücken Sie F2 im Spiel, um einen einzunehmen.

edit-open-screenshots = Screenshots Ordner öffnen

edit-open-screenshots-title = Öffnet den Screenshot-Ordner

edit-logs-title = Logs

edit-logs-desc = Logge Dateien in minecraft/logs, neueste zuerst. Live-Spielausgabe Rendert in der Konsolenschublade.

edit-logs-loading = Lade Logs…

edit-logs-empty = Noch keine Logdateien – Logs erscheinen nach dem ersten Start.

edit-open-log-title = Öffnet diese Protokolldatei

edit-open-console = Konsole öffnen

edit-open-logs = Logs Ordner öffnen

edit-open-logs-title = Öffnet den Log-Ordner

edit-open-crash-reports = Absturzberichte

edit-open-crash-reports-title = Öffnet den Ordner "Absturzberichte"

edit-settings-title = Instanzeinstellungen

edit-settings-desc = On-Disk-Layout dieser Instanz.

edit-name = Name der Instanz

edit-name-desc = Der Anzeigename im Raster und im Kontextfeld; die Ordner-ID bleibt erhalten.

edit-game-folder = Spielordner: { $path}

edit-mods-folder = Mods Ordner: { $path}

edit-icon-title = Instanz-Symbol

edit-icon-desc = Wähle ein gebündeltes Launcher-Icon, ein Twemoji oder ein benutzerdefiniertes Bild.

edit-change-icon = Symbol… ändern

edit-export-title = Exportieren

edit-export-desc = Eine .zip speichert jede Datei wörtlich: A . wpack ist ein 7z-Paket von Mods, Konfigurationen, Resource und Shader Packs — Protokolle, Absturzberichte und Einheimische werden übersprungen.

edit-export-zip = .zip exportieren

edit-export-twpack = Export .twpack

edit-cleanroom-title = Warnung (Fortgeschrittene Benutzer)

edit-cleanroom-body = CleanroomMC läuft 1.12.2 auf modernem Java (21+). Benutze es NICHT wenn du nicht verstehst, wie es funktioniert — es ist anfällig für Abstürze und nur eine begrenzte Untermenge von Forge Mods unterstützt es.

edit-future = Umbenennung, Laderumschaltung, und pro Instanz Java überschreibt Land in einem späteren Meilenstein. Benutzen Sie das Kontextfeld für Gruppen und Kopien.

edit-assist-missing =
    { $mods } { $count ->
        [one] ist
       *[other] sind
    } noch nicht installiert — empfohlen für Ihr Zugangsprofil. Benötigte Abhängigkeiten (z.B. Fabric API) automatisch installieren.

edit-assist-install = Empfohlene Barrierefreiheits-Mods installieren

edit-assist-installing = Installiere…

edit-assist-installed = Accessibility Mods installiert.

## New instance wizard

wizard-type-releases = Veröffentlichungen

wizard-type-snapshots = Schnappschüsse

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Experimente

wizard-loader-none = Keine

wizard-choose-icon = Instanz-Symbol auswählen

wizard-change = Ändern

wizard-icon = Symbol

wizard-instance-name-version = Instanzname ({ $version})

wizard-instance-name = Name der Instanz

wizard-group = Gruppe

wizard-no-group = Keine Gruppe

wizard-loading-versions = Lade Versionsliste…

wizard-retry = Wiederholen

wizard-type-release = Freigabe

wizard-type-snapshot = Snapshot

wizard-type-beta = Beta

wizard-type-alpha = Alpha

wizard-type-experiment = Experiment

wizard-version = Version

wizard-released = Veröffentlicht

wizard-type = Typ

wizard-latest = neueste

wizard-no-versions = Keine Versionen stimmen diesem Filter zu.

wizard-search = Versionen… durchsuchen

wizard-shown = { $count } angezeigt

wizard-types = Typen

wizard-mod-loader = Mod loader

wizard-unsupported = Dieser Mod-Lader wird noch nicht unterstützt.

wizard-no-loader = Kein Mod-Lader ausgewählt.

wizard-horizon-note = Native Rust engine: startet Vanille-Welten ohne Java, mit dem verifizierten Asset-Store. Legen Sie den Binärpfad von Horizon unter Einstellungen > Horizon Engine vor dem ersten Start fest.

wizard-cleanroom-title = Warnung (Fortgeschrittene Benutzer)

wizard-cleanroom-body = CleanroomMC läuft 1.12.2 auf modernem Java (21+). Benutze es NICHT wenn du nicht verstehst, wie es funktioniert — es ist anfällig für Abstürze und nur eine begrenzte Untermenge von Forge Mods unterstützt es.

wizard-cleanroom-version = Cleanroom läuft nur mit Minecraft 1.12.2 — wähle diese Version aus, um fortzufahren.

wizard-legacy-warning = Legacy Fabric richtet sich gegen Minecraft { $version } und älter; neuere Versionen sollten regulären Stoff verwenden.

wizard-legacy-recommended = Minecraft { $version } predates modern Fabric — Legacy Fabric ist der empfohlene Lader.

wizard-blind-notice = Blind Mode Hinweis: Vanilla Minecraft's eingebauter Narrator fehlt es an 3D-Weltnavigation und Blockprüfung. Wir empfehlen dringend, Stoffe oder Quilt mit Minecraft Access auszuwählen.

wizard-a11y-mods = Bedienungshilfen Mods

wizard-a11y-installed = Installiert direkt nachdem die Instanz erstellt wurde.

wizard-a11y-qfapi = Abhängigkeiten lösen durch QFAPI.

wizard-loader-version = Laderversion

wizard-loading-builds = Lade Builds…

wizard-build-placeholder = version (leer = neueste Stable)

wizard-build-unavailable = Build-Liste nicht verfügbar — geben Sie eine Version ein.

wizard-latest-stable = Neueste stabil

wizard-unstable = (instabil)

wizard-help = Hilfe

wizard-help-title = Öffnet das Projekt README

wizard-selected = Minecraft ausgewählt { $version}

wizard-pick = Wähle eine Version um fortzufahren

wizard-create-title = Instanz erstellen

wizard-creating = Erstelle…

wizard-warning-icon = Instanz erstellt, aber das Icon konnte nicht angewendet werden: { $error}

wizard-warning-group = Instanz erstellt, aber die Gruppe konnte nicht gesetzt werden: { $error}

wizard-warning-group-append = Die Gruppe konnte nicht gesetzt werden: { $error}

wizard-warning-mod = Instanz erstellt, aber { $mod } konnte nicht installiert werden: { $error}

wizard-warning-mod-append = { $mod } konnte nicht installiert werden: { $error}

wizard-platforms-aria = Instanzquellen

wizard-custom = Eigene

wizard-import = Importieren

wizard-import-title = Instanz-Archiv importieren

wizard-import-filter = Instanz-Archiv

wizard-import-note = Prüfen Sie eine Prism/MultiMC oder CurseForge .zip, oder ein .mrpack / .twpack, dann wählen Sie den Instanznamen und die Gruppe.

wizard-import-url = Archivpfad oder URL

wizard-import-inspect = Prüfen

wizard-import-inspecting = Prüfe…

wizard-import-browse = Durchsuchen…

wizard-import-source-required = Wählen Sie ein Archiv oder fügen Sie zuerst eine URL ein.

wizard-import-preview-hint = Prüfe ein Archiv um eine Vorschau auf sein Format, die Minecraft-Version und den Mod-Loader anzuzeigen.

wizard-import-format-prism = Prisma / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Jörg

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Stoff

wizard-import-loader-quilt = Quilt

wizard-import-loader-forge = Schmieden

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Altes Stoff

wizard-import-loader-cleanroom = Reinigungsraum

wizard-import-loader-horizon = Horizont

wizard-import-entries = { $count } Dateien

wizard-import-overrides = { $count } Überschreibungen

wizard-import-missing-title = Mods, die einen manuellen Download benötigen

wizard-import-missing-hint = Es ist kein CurseForge API-Schlüssel konfiguriert oder der Autor blockiert Downloads von Drittanbietern. Öffnen Sie jedes Projekt in Ihrem Browser und legen Sie die Gläser im Mods Ordner der Instanz.

wizard-import-open-mod = Projekt öffnen { $id}

wizard-import-required = benötigt

wizard-import-success = Importiert “{ $name}”.

wizard-import-missing-status = { $count } Mod(s) benötigen noch einen manuellen Download.

wizard-import-finish = Beenden

wizard-import-install = Importiere Instanz

wizard-import-installing = Importiere…

wizard-coming-soon = Demnächst

wizard-soon = Bald

wizard-refresh = Aktualisieren

wizard-refresh-versions-title = Lade die Minecraft-Versionsliste neu

wizard-refresh-loaders-title = Mod-Loader-Builds neu laden

wizard-loader-none-label = Keine

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horizont (Rost)

wizard-unsupported-short = nicht unterstützt

assist-minecraft-access-hint = Kern: Screenreader & 3D Raumnavigation

assist-sound-physics-hint = Optional: räumliche Akustik & richtungsweisende Echos

assist-echosight-hint = Richtungsradar & Priorität Untertitel

assist-subtitles-hint = Untertitel-Marker in der Welt

assist-visible-sound-hint = In-World-Block/Entitäts-Sound-Highlights

assist-soundsight-hint = Visueller Bedrohungsring & erweiterte Untertitel

## Modrinth browser

modrinth-title = Mods durchsuchen & herunterladen

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Kategorien

modrinth-sort = Sortieren

modrinth-sort-relevance = Relevanz

modrinth-sort-downloads = Meist heruntergeladen

modrinth-sort-updated = Kürzlich aktualisiert

modrinth-sort-newest = Neueste

modrinth-search = Suche Modrinth Mods…

browser-search-modrinth-mod = Suche Modrinth Mods…

browser-search-modrinth-resourcepack = Suche Modrinth Resource Packs…

browser-search-modrinth-shader = Suche Modrinth Shader…

browser-search-curseforge-mod = Suche CurseForge Mods…

browser-search-curseforge-resourcepack = Suche CurseForge Resource Packs…

browser-search-curseforge-shader = Suche CurseForge Shader…

modrinth-searching = Suche Modrinth…

modrinth-type-to-search = Zum Suchen eingeben.

modrinth-no-results = Keine Mods für MC { $version }{ $loader } passen “{ $query}”.

modrinth-installed = installiert

modrinth-queued = in der Warteschlange

modrinth-by = von { $author } · { $downloads } Downloads

modrinth-by-author = von { $author}

modrinth-download-count = { $downloads } Downloads

modrinth-unknown-author = unbekannt

modrinth-select = Wähle einen Mod um ihn zu inspizieren.

modrinth-version = Version

modrinth-loading-versions = Lade Versionen…

modrinth-latest = Neueste ({ $version})

modrinth-latest-compatible = Neueste Kompatibilität

modrinth-no-mods = Keine Mods ausgewählt

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] Mods
    } ausgewählt

modrinth-clear = Leeren

modrinth-review = Überprüfen und bestätigen…

modrinth-review-title = Stöbert jede in der Warteschlange befindliche Mod plus ihre erforderlichen Abhängigkeiten zur Bestätigung

modrinth-filters = Filter

modrinth-selected-version = Ausgewählte Version

modrinth-select-for-download = Zum Download auswählen

modrinth-remove-from-queue = Aus der Warteschlange entfernen

curseforge-key-required = CurseForge Suche benötigt Ihren persönlichen API-Schlüssel.

curseforge-key-hint = Fügen Sie es in Einstellungen → API-Schlüssel hinzu oder installieren Sie Mods manuell: Laden Sie das .jar in Ihrem Browser herunter und benutzen Sie dann Hinzufügen in der Mods Registerkarte.

curseforge-install = Installieren

curseforge-installed = Installiert { $name}.

curseforge-imported = Importiert { $name } in den Mods Ordner.

curseforge-blocked = Gesperrter Download

curseforge-fallback-title = Manueller Download erforderlich

curseforge-fallback-desc = { $name } ist für die direkte Distribution blockiert, so dass der Launcher sie nicht herunterladen kann. Öffnen Sie es in Ihrem Browser zum Download, dann importieren Sie die heruntergeladene .jar.

curseforge-open-browser = Im Browser öffnen

curseforge-import-jar = Heruntergeladene .jar… importieren

modrinth-category-optimization = Optimierung

modrinth-category-utility = Hilfsmittel

modrinth-category-library = Bibliothek

modrinth-category-worldgen = Weltgenerierung

modrinth-category-accessibility = Bedienungshilfen

modrinth-category-technology = Technik

modrinth-category-adventure = Abenteuer

modrinth-category-decoration = Dekoration

modrinth-category-mobs = Mobs

modrinth-category-equipment = Ausrüstung

modrinth-category-food = Nahrung

modrinth-category-storage = Speicher

modrinth-category-transportation = Transport

modrinth-category-game-mechanics = Spielmechanik

## Mod download review

review-title = Download bestätigen

review-desc = Sie sind dabei, die folgenden Mods herunterzuladen – es werden nur Zeilen mit einer Überprüfung heruntergeladen.

review-resolving = Mods und ihre Abhängigkeiten auflösen…

review-mod = Mod

review-version = Version

review-file = Datei

review-source = Quelle

review-size = Größe

review-required-by = benötigt von { $mods}

review-already-installed = bereits installiert

review-selection = deine Auswahl

review-advisory = Übersprungen: { $note}

review-empty = Die Warteschlange ist leer.

review-downloading =
    Lade { $count } { $count ->
        [one] Datei
       *[other] Dateien
    }…

review-will-download = { $selected } von { $total } Zeilen werden heruntergeladen

review-back = Zurück

review-confirm = Bestätigen & herunterladen

review-confirm-button = Herunterladen…

review-confirm-title = Lädt jede ausgewählte Datei (SHA-1 überprüft) in den Mods Ordner dieser Instanz herunter

review-downloaded =
    { $count } { $count ->
        [one] Mod Datei
       *[other] Mod Dateien
    }.

review-download-failed = Download fehlgeschlagen: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Lesepaket…

install-instance-name = Name der Instanz

install-busy = Installiere…

install-confirm = Install Modpack

install-title-attr = Stoppt die Downloads des Pakets und überschreibt eine neue Instanz

install-files = { $count } Dateien

install-downloaded-title = { $downloads } heruntergeladen, { $overrides } Overrides extrahiert

install-vanilla = Vanilla

install-latest-stable = (neueste Stable)

twpack-title = Import .twpack

twpack-reading = Lesepaket…

twpack-desc = Das Paket liefert Mods, Konfigurationen, Resource Packs und Shader Packs — loggt niemals Absturzberichte oder Einheimische. Jeder Archivpfad wird vor dem Extrahieren validiert.

twpack-import-busy = Importiere…

twpack-import = Import .twpack

twpack-import-title = Überprüft jeden Archivpfad, extrahiert dann in eine neue Instanz

twpack-entries = { $count } Einträge

## Icon picker

icons-title = Instanz-Symbol

icons-close = Schließen

icons-close-aria = Symbolauswahl schließen

icons-sources-aria = Icon-Quellen

icons-tab-prism = Prisma / Freesm

icons-tab-legacy = Klassisch (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Benutzerdefiniertes Bild…

icons-choose-aria = Instanz-Symbol auswählen

icons-custom-desc = Wählen Sie ein PNG, JPG, SVG, WEBP oder ICO von der Festplatte.

icons-copying = Kopiere…

icons-choose-file = Datei… auswählen

## Accent picker

accent-builtin = eingebaut

accent-preset-title = { $name } Akzent

accent-preset-aria = { $name } Akzentfarbe

accent-custom = Eigene Akzentfarbe

accent-hex = Hex-Wert hervorheben

accent-invalid = ungültige Hexe

accent-live = live Vorschau

## 3D skin viewer

skin-3d-unavailable = 3D-Vorschau nicht verfügbar

skin-outer-toggle = Schalte die äußere Schicht des Hütes/der Jacke

skin-outer = Äußere Ebene: { $state}

## Servers

servers-title = Server & P2P

servers-new = Neuer Server

servers-scanning = Scanne Server…

servers-empty-title = Noch keine lokalen Server

servers-empty-body = Erstellen Sie einen mit dem Assistenten – Vanilla, Papier, Purpur, Stoff oder dem rostnativen PumpkinMC.

server-state-running = Laufend

server-state-starting = Start

server-state-stopping = Stoppen

server-state-stopped = Stoppt

server-connect = Minekube verbinden

server-tunnel-active = Tunnel aktiv

server-waiting-endpoint = Warte auf Endpunkt…

server-offline = Offline

server-copy-share = Link kopieren

server-start-tunnel = Den Tunnel aktivieren

server-reinstall-connect = (Re)Connect Plugin installieren

server-offline-notice = Offline Server Hinweis: Mit online-mode=false, kann sich jeder mit jedem Benutzernamen oder Spoof Administrator UUIDs verbinden.

server-install-authme = AuthMeReloaded installieren (empfohlen für Offline-Server)

server-graceful-stop = Anmut Stopp

server-start = Start

server-restart = Neustart

server-open-folder = Ordner öffnen

server-edit-properties = Eigenschaften bearbeiten

server-delete = Löschen

server-no-output = Noch keine Ausgabe — Starten Sie den Server.

server-console-running = konsolen-Befehl…

server-console-stopped = starte zuerst den Server

server-props-aria = Servereigenschaften bearbeiten

server-props-title = server.properties — { $id}

server-props-saved = Eigenschaften gespeichert — Starten Sie den Server neu, um ihn anzuwenden.

server-action-failed = Server-Aktion fehlgeschlagen

server-save-failed = Speichern fehlgeschlagen

server-authme-installed = AuthMeReloaded installiert in Plugins/.

server-connect-installed = Minekube Connect Plugin installiert in Plugins/.

server-share-copied = Adresse kopiert – senden Sie sie an Ihre Freunde!

server-share-copy-failed = Kopieren fehlgeschlagen — Wählen Sie die Adresse manuell.

server-delete-title = Server löschen?

server-delete-message = Dies entfernt das Serververzeichnis und jede darin enthaltene Datei.

server-created = Server { $name } erstellt.

server-orphaned-badge = Verwaiste (Laufend)

server-kill-orphaned = Verwaisten Prozess beenden

server-connect-status-disabled = Deaktiviert

server-connect-instructions = Freunde treten über das Internet über die Freigabeadresse bei, während der Server läuft — keine Portweiterleitung. Die Adresse sieht aus wie yourname.connect.minekube.net.

server-connect-enable = Verbindung aktivieren

server-connect-disable = Verbindung deaktivieren

server-connect-install = Plugin installieren

server-connect-remove = Verbindung entfernen

server-connect-enabled-toast = Minekube Connect aktiviert — das Plugin installiert sich beim nächsten Serverstart.

server-connect-disabled-toast = Minekube Connect deaktiviert.

server-connect-removed = Minekube Connect Plugin entfernt.
# server control panel

servers-manage = Verwalten

server-tab-console = Konsole

server-tab-files = Dateien

server-tab-properties = Eigenschaften

server-tab-startup = Startup

server-tab-backups = Sicherungen

server-tab-network = Netzwerk

server-metric-cpu = CPU

server-metric-memory = Speicher

server-metric-disk = Platte

server-metric-uptime = Laufzeit

server-metric-state = Bundesland

server-metric-disk-hint = Gesamtgröße des Serverordners.

server-address-label = Serveradresse

server-address-copied = Serveradresse kopiert.

server-copy-address = Serveradresse kopieren

server-props-native-hint = Native Server behalten ihren Port in Pumpkin.toml — hier wird nur Serverport angewandt.

server-startup-preview = Start-Befehl

server-startup-memory-min = Min. Speicher (MiB)

server-startup-memory-max = Maximaler Speicher (MiB)

server-startup-port = Port

server-startup-jvm-flags = Eigene JVM-Flags

server-startup-jvm-hint = Leerzeichen getrennt; eingefügt vor den Memory-Flags.

server-startup-java = Java Laufzeit

server-startup-java-hint = Leer wählt die beste automatisch erkannte Laufzeit für die Server-Version.

server-startup-eula = EULA automatisch akzeptieren

server-startup-eula-hint = Schreibt eula=true beim Start; aus hält die Akzeptanz wartend bis Sie eula.txt bearbeiten.

server-startup-running-block = Stoppen Sie den Server, bevor Sie den Start bearbeiten.

server-startup-saved = Start gespeichert — beim nächsten Start angewendet.

server-files-name = Name

server-files-size = Größe

server-files-modified = Geändert

server-files-new-folder = Neuer Ordner

server-files-folder-name = Ordnername

server-files-folder-created = Ordner erstellt.

server-files-upload = Dateien hochladen

server-files-uploaded = { $count } Datei(en) hochgeladen.

server-files-archive = Archiv ausgewählt

server-files-archived = Archiviert an { $name}

server-files-delete-selected = Ausgewählte löschen

server-files-delete-confirm = Ausgewählte Einträge von { $count } löschen?

server-files-deleted = { $count } Element(e) gelöscht.

server-files-not-editable = Nur Textkonfigurationen können hier bearbeitet werden — verwenden Sie Open Folder für andere Dateien.

server-files-empty = Dieser Ordner ist leer.

server-files-editor-title = Texteditor

server-files-unsaved = Ungespeicherte Änderungen

server-files-discard = Verwerfen

server-files-saved = Datei gespeichert.

server-backups-desc = Sicherungen komprimieren die Welt und Identität konfigurieren in den Sicherungsordner des Servers.

server-backups-create = Backup erstellen

server-backups-created = Erstellt

server-backups-created-toast = Sicherung erstellt.

server-backups-empty = Noch keine Sicherungen.

server-backups-restore = Sicherung wiederherstellen?

server-backups-restore-confirm = { $name } über die aktuellen Server-Dateien wiederherstellen?

server-backups-restored = Backup wiederhergestellt — Starten Sie den Server neu, um ihn anzuwenden.

server-backups-delete-confirm = { $name}?

server-network-connect-desc = Minekube Connect gibt diesem Server eine öffentliche Freigabeadresse. Aktivieren Sie es im Erstellungsassistenten.

## New server wizard

newserver-title = Neuer Server

newserver-aria = Neuer Server

newserver-step1 = Wählen Sie die Server-Software.

newserver-checking = Überprüfe verfügbare Versionen…

newserver-cpu = Host CPU Target: { $target } — native Builds werden darauf abgestimmt ({ $label}).

newserver-step2 = Wähle die Version für { $software}.

newserver-fetching = Abrufen der Versionen…

newserver-step3 = Name, Port und Speicher.

newserver-name = Servername

newserver-name-placeholder = Mein Server

newserver-port = Port

newserver-memory = Speicher: { $min }-{ $max } MiB

newserver-max-below-min = Maximaler Speicher ist unter min — die Markierung wird übersprungen.

newserver-step4 = Wer kann den Server erreichen?

newserver-local = Nur lokal

newserver-local-desc = LAN und localhost — kein Tunnel.

newserver-connect = Minekube Verbindungstunnel aktivieren

newserver-connect-desc = Freunde verbinden sich über das Internet ohne Port-Weiterleitung (connect.minekube.com).

newserver-offline = Offline-Modus (Online-Modus=false)

newserver-offline-desc = Ermöglicht gecrackte / externe Clients. TwilightMC empfiehlt AuthMeReloaded für diese Server.

newserver-offline-warning = Offline Server Notice: Mit online-mode=false, kann sich jeder mit jedem Benutzernamen oder Spoof-Administrator UUIDs verbinden. Sie können anschließend auf AuthMeReloaded installieren klicken.

newserver-create = Server erstellen

newserver-creating = Erstelle…

newserver-next-networking = Weiter: Vernetzung

newserver-next = Weiter

newserver-back = Zurück

software-paper-note = Hochleistungs-Bukkit Server

software-purpur-note = Papierabgabe, maximale Konfigurierbarkeit

software-vanilla-note = Offizielle Mojang-Server

software-fabric-note = Leichtgewichtiger Mod-Lader

software-pumpkin-note = Multithreaded nativer Server

software-velocity-note = Moderner Proxy (keine Welt)

software-forge-note = Mod-Loader — Auto-Installer

software-neoforge-note = Mod-Loader, Auto-Installer

software-steel-note = Nativer Server, Auto-Download

## BareBones gate

barebones-title = BareKnochenvorlage erforderlich

barebones-aria = BareKnochenvorlage erforderlich

barebones-message = CleanroomMC benötigt die BareBones Template (Cleanroom) Mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) um 1.12.2 sicher zu booten.

barebones-install = Installiere Kernmods von Modrinth — kein Schlüssel benötigt

barebones-install-note = Fugue, MixinBooter, ConfigAnytime für 1.12.2 (Schmiede)

barebones-import = Heruntergeladene .zip… importieren

barebones-import-note = CurseForge Pack zip (manifest.json + overrides/)

barebones-open = BareBones Template auf CurseForge öffnen

barebones-open-note = Zip-Datei herunterladen und oben importieren

barebones-scalar = Scalar Legacy ist nur CurseForge-Version: Die 1-Klick-Installation deckt die anderen drei ab und das Tor verläuft ohne ihn.

barebones-close = Schließen

barebones-launch = Starte 1.12.2

barebones-installed =
    Installierte { $count } { $count ->
        [one] Kernmod
       *[other] Kernmods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy ist nur CurseForge-und wurde übersprungen — das Tor ist ohne es zufrieden. Importieren Sie den gesamten BareKnochen-Zip, wenn Sie es auch wollen.

barebones-imported =
    Importiert { $name } { $version }: { $count } { $count ->
        [one] Datei
       *[other] überschreiben die Dateien
    }.

barebones-skipped =
    { $count } { $count ->
        [one] gelistete Mod-Datei war
       *[other] gelistete Mod-Dateien wurden
    } nicht heruntergeladen — Fügen Sie einen CurseForge API-Schlüssel in Einstellungen > API-Schlüssel hinzu, um sie automatisch zu holen.

barebones-import-filter = CurseForge Modpack

barebones-import-title = CurseForge modpack zip importieren

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Ein .mrpack oder .twpack hier ablegen

install-modpack-or-paste = oder fügen Sie den Pfad / die URL unten ein

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = Installiere…

install-modpack-install = .mrpack installieren

delete-title = Instanz löschen

delete-body = { $name } und alle seine Spieldateien löschen?

delete-move-trash = In Papierkorb verschieben

delete-move-trash-title = Verschiebt den Ordner in .twilight-trash neben dem Instanzen-Root

delete-permanently = Dauerhaft löschen

delete-permanently-title = Entfernt dieses Instanzverzeichnis dauerhaft

prompt-rename-title = Instanz umbenennen

prompt-rename-message = Wählen Sie einen neuen Anzeigenamen für { $name}.

prompt-rename-placeholder = Name der Instanz

prompt-rename-confirm = Umbenennen

dialog-export-instance = Exportiere Instanz

dialog-export-twpack = Instanz als .twpack exportieren

dialog-export-zip = Instanz als .zip exportieren

filter-zip-archive = Zip-Archiv

filter-twilight-pack = Twilight-Paket

filter-images = Bilder

filter-mods = Mods

edit-add-mods-title = Mods hinzufügen

dev-warning-banner = Nicht unterstützt / Entwicklermodus: Unsigned developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 und --developer-single player sind nicht unterstützt und könnten Welten beschädigen oder Speicherstände zerstören.

dev-copy-command-unredacted = Kopiere ungeänderten Start-Befehl (enthält Tokens)

dev-copied-command-unredacted = Unredacted start Befehl kopiert — behalte ihn privat.

dev-unredacted-warning = Dieser Befehl enthält Live-Sitzungstoken. Kopieren Sie ihn nur für lokale Debugging und teilen Sie ihn nie weiter.

dev-provenance = Herkunft

settings-dev-horizon = Horizon Entwickler Flags

settings-dev-horizon-desc = Diese Flaggen beeinflussen Horizon (native Rust) nur und werden nur injiziert, wenn der Entwicklermodus aktiviert ist.

settings-dev-horizon-offline = HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (Build-from-source / unsigniert)

settings-dev-horizon-single-player = Weitergabe --developer-Singleplayer

settings-dev-horizon-allow-unsigned = Erlaube unsignierte oder lokale Build-from-source Horizon-Binärdateien

settings-dev-rss = Launcher Prozess RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Letzte Start-Phasen

settings-dev-phase-preflight = Vorflug

settings-dev-phase-assets = Assets

settings-dev-phase-natives = Einheimische

settings-dev-phase-spawn = Erschaffen

settings-dev-phase-total = Gesamt

settings-dev-ms = { $value } ms

settings-dev-no-launch = Noch kein Start gemessen.

settings-dev-history = Entwicklerstartverlauf

settings-dev-history-desc = Begrenztes Ursprungsprotokoll für Starts, die im Entwicklermodus erstellt wurden.

settings-dev-history-clear = Verlauf löschen

settings-dev-history-clear-confirm = Alle aufgezeichneten Entwicklerstarts löschen?

settings-dev-history-cleared = Entwicklerstartverlauf gelöscht.

settings-dev-history-empty = Kein Entwickler startet aufgezeichnet.

settings-dev-history-flags = Flaggen

settings-dev-config-redacted = Sensitive Schlüssel und Token werden automatisch gerettet.

dev-mode-tap-hint = Drücke { $remaining } noch einmal, um den Entwicklermodus zu entsperren.

dev-mode-disabled = Entwicklermodus deaktiviert.

dev-mode-active = Entwicklermodus

dev-mode-badge = Entwickler

settings-dev-master = App-Entwickler-Modus aktivieren

settings-dev-master-desc = Master-Schalter für Diagnostik, Debug-Flags und Horizon-Entwicklerprovenzalen. Deaktivieren versteckt sofort jedes Entwicklerwerkzeug.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Arbeitsbereich v{ $version}

about-host = Host { $os } / { $arch}

about-updates-title = Updates

about-updates-desc = Updates sind immer Ihre Wahl: TwilightMC wählt niemals einen Server im Hintergrund oder installiert irgendetwas ohne Klick.

about-updates-deferred = Auf der Pre-Beta-Roadmap befindet sich eine manuelle, kanalbewusste "Suche nach Updates" Schaltfläche. Bis dahin verwenden Sie die Release-Seite, um Tags und Prüfsummen zu überprüfen.

about-update-channel = Kanal aktualisieren

about-update-check = Nach Updates suchen

about-update-checking = Checking GitHub Releases…

about-update-current = Aktuelle Version: { $version}

about-update-latest = Letzte am { $channel }: { $tag}

about-update-newer = Eine neuere Version ist verfügbar.

about-update-current-ok = Du bist auf diesem Kanal auf dem neuesten Stand.

about-update-open = Release-Seite öffnen

about-update-notes = Versionshinweise

about-update-error = Updateprüfung fehlgeschlagen: { $error}

about-update-checksums = Überprüfen Sie checksummen.sha256, bevor Sie eine heruntergeladene Version ausführen.

about-channels-title = Kanalübersicht

about-channel-stable = Stall

about-channel-stable-desc = Voll unterstützte Releases; Bug behebt Land nur auf dem neuesten Stable Minor.

about-channel-star = Stern (Beta)

about-channel-star-desc = Feature-komplettes Einfrieren aus dem Beta-Zweig, nur Bugfixes und polieren Land dort.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Schnell-Verschiebende Vorschau-Builds; Formate und Flags können sich zwischen den Versionen ändern.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Rolling Build aus dem Haupt; ersetzt bei jeder Push; nie gepatscht.

about-ecosystem-title = Ökosystem & Unterstützung

about-link-issues = Bug melden

about-link-crowdin = Crowdin-Übersetzungen

about-link-cas = Dämmerlicht-cas auf krates.io

about-link-discord = Discord Community

about-support-title = Freiwillige Unterstützung

about-support-desc = TwilightMC ist kostenlos, werbefrei und telemetrisch: Kosmetika werden nie verkauft. Ko-Fi-Beiträge sind freiwillig und gehen zu zukünftigen Code-Signierungskosten.

about-security-title = Sicherheit & Lizenzierung

about-security-desc = Binärdateien sind unsigniert. Überprüfen Sie Downloads gegen Checksummen.sha256 und reproduzieren sie aus den öffentlichen GitHub Actions Workflows, bevor sie ausgeführt werden.

about-license-desc = Mehrstufige Lizenz: Utility-Kisten (einschließlich Dämmerklasse) sind Apache-2.0; die Launcher und App-Kisten sind AGPL-3.0-oder später.

about-credits-desc = Credits: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin und Twitter Twemoji (CC-BY 4.0); thanks to cheryyy_on_top and mimoji for the Blind/Deaf accessibility inspiration.

about-credits-discord = Sabatank-Discord

## Java auto-download

settings-java-autodownload-title = Java automatisch herunterladen

settings-java-autodownload-desc = Laden Sie eine verifizierte JDK/JRE von offiziellen Anbietern in den konfigurierten Java Runtimes Ordner herunter. Veröffentlichte Prüfsummen werden vor dem Extrahieren überprüft.

java-download-major = Java-Version

java-download-action = Herunterladen & installieren

java-download-working = Java wird heruntergeladen { $major}.

java-download-done = Installierte Java { $major }: { $path}

java-download-error = Download fehlgeschlagen: { $error}

## Launcher Home

settings-crash-title = Anonyme Absturzberichte

settings-crash-desc = Standardmäßig aus. Nichts wird gesammelt oder im Hintergrund versendet. Ein Absturz öffnet eine Vorschau des geretteten Berichts und Sie entscheiden, ob Sie ihn kopieren, ein Problem öffnen oder senden möchten.

settings-crash-enabled = Absturzbericht Vorschau aktivieren

settings-crash-prompt = Vor dem Senden eines Absturzberichts fragen

settings-crash-endpoint = Endpunkt melden

settings-crash-endpoint-hint = Optionaler HTTPS-Endpunkt, der von der Schaltfläche Senden verwendet wird.

settings-crash-saved = Absturzberichteinstellungen gespeichert.

crash-title = Absturzbericht (anonymisiert)

crash-warning = Überprüfen Sie jede Zeile unten. Nichts wird gesendet, wenn Sie nicht auf "Senden" klicken.

crash-no-endpoint = Kein Endpunkt konfiguriert — den Bericht kopieren oder stattdessen ein Problem öffnen.

crash-disable = Nicht mehr fragen

crash-copy = Bericht kopieren

crash-copied = In die Zwischenablage kopiert.

crash-issues = Issue-Tracker öffnen

crash-send = Bericht senden

## Developer debug protocol

crash-sending = Senden…

crash-sent = Bericht gesendet.

crash-error = Senden fehlgeschlagen: { $error}

crash-close = Schließen

header-back-home = Zurück zur Startseite

nav-back-home-title = Zurück nach Hause

client-oneclient-attribution = Community Modpack von Polyfrost • Über Modrinth abgeholt

client-oneclient-attribution-polyfrost = Community Modpack von Polyfrost • Von Polyfrost CDN geholt

client-oneclient-mc-version = Minecraft-Version

client-oneclient-fetching = Lade OneClient-Versionen…

client-oneclient-fetching-detail = Lese den signierten Katalog von Modrinth

client-oneclient-refresh = OneClient-Katalog aktualisieren

client-oneclient-empty = Momentan sind keine OneClient-Versionen verfügbar.

client-oneclient-install = Installieren & Starten

client-oneclient-installing = Installiere…

client-oneclient-update = Aktualisieren & Starten

client-oneclient-installed = Installiert { $name}

client-twilightmc-client-title = TwilightMC Client Modpack

client-twilightmc-client-desc = Offizielle Vanilla+ Optimierung & HUD Suite

client-twilightmc-client-coming-soon = Demnächst

## Accounts

settings-wallpaper = Hintergrundbild

settings-wallpaper-desc = Hintergrund hinter dem Launcher anzeigen: Wählen Sie eine gebündelte Szene oder verwenden Sie Ihr eigenes Bild.

settings-wallpaper-none = Kein Hintergrund

settings-wallpaper-custom = Benutzerdefiniertes Bild

settings-wallpaper-choose-image = Bild auswählen

settings-wallpaper-remove = Hintergrund entfernen

settings-wallpaper-dim = Overlay-Stärke

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Dämmerung

settings-wallpaper-preset-ocean = Ozean

settings-wallpaper-preset-forest = Wald

settings-emoji-pack = Emoji-Paket

settings-emoji-pack-desc = Das Kunstwerk, das für Emoji im Launcher verwendet wird. Fehlende Glyphen fallen zurück zu Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter Artwork · die Standardeinstellung

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google Artwork · flache Farbe

emoji-pack-fluent-3d = Flüssiges 3D

emoji-pack-hint-fluent-3d = Microsoft-Grafik · Hochglanz 3D

emoji-pack-fluent-color = Flüssige Farbe

emoji-pack-hint-fluent-color = Microsoft-Grafik · flache Farbe

emoji-pack-fluent-flat = Flüssiges Flat

emoji-pack-hint-fluent-flat = Microsoft-Artwork · minimal flach

emoji-pack-fluent-high-contrast = Flüssiger hoher Kontrast

emoji-pack-hint-fluent-high-contrast = Microsoft-Artwork · fett Kontrast

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Abzweigungen: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Kopien: { $count}

server-tab-overview = Übersicht

server-tab-analytics = Analytik

server-tab-filesystem = Dateisystem

server-tab-snapshots = Schnappschüsse

server-tab-schedules = Zeitpläne

server-tab-resources = Ressourcen

server-tab-settings = Einstellungen

server-tab-activity = Aktivität

server-overview-loader = Lader

server-overview-software = Software

server-overview-version = Version

server-overview-java = Java Laufzeit

server-overview-java-auto = Automatisch erkannt

server-overview-port = Port

server-overview-disk-of = von { $total}

server-overview-recent = Neueste Aktivitäten

server-overview-no-activity = Noch keine Aktivität aufgezeichnet.

server-analytics-desc = Live-Proben während der Server läuft; die Historie wird für diese Sitzung aufbewahrt.

server-analytics-cpu = CPU

server-analytics-memory = Speicher (MiB)

server-analytics-disk = Platte

server-analytics-uptime = Laufzeit

server-analytics-samples = { $count } Beispiele

server-analytics-avg = avg

server-analytics-peak = spitzen

server-analytics-session = tagung

server-analytics-empty-title = Noch keine Beispiele

server-analytics-empty = Starten Sie den Server, um Live-CPU, Speicher, Festplatten- und Uptime-Samples zu sammeln.

server-snapshots-desc = Leichte `snapshots/` Punkt-in-time Snapshots (Version, Größe, Zeitstempel, Notiz, diff); unterscheiden sich von `backups/`.

server-snapshots-create = Snapshot erstellen

server-snapshots-created-toast = Momentaufnahme erstellt.

server-snapshots-empty = Noch keine Snapshots.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = { $name } über die aktuellen Server-Dateien wiederherstellen?

server-snapshots-restored = Snapshot wiederhergestellt — Starten Sie den Server neu, um ihn anzuwenden.

server-snapshots-delete-confirm = { $name}?

server-schedules-desc = Wiederkehrende Aufgaben, die der Launcher ausführt, während der Server läuft.

server-schedules-add = Zeitplan hinzufügen

server-schedules-empty = Noch keine Zeitpläne.

server-schedules-action = Aktion

server-schedules-command = Konsolen-Befehl senden

server-schedules-snapshot = Schnappschuss erstellen

server-schedules-restart = Server neu starten

server-schedules-command-label = Konsolen-Befehl

server-schedules-interval = Alle (Sekunden)

server-schedules-interval-hint = Mindestens 10 Sekunden.

server-schedules-enabled = Aktiviert

server-schedules-run-now = Jetzt ausführen

server-schedules-executed = Zeitplan ausgeführt.

server-schedules-created = Zeitplan hinzugefügt.

server-schedules-deleted = Zeitplan entfernt.

server-schedules-needs-command = Geben Sie den zu sendenden Konsolenbefehl ein.

server-schedules-never = Nie

server-schedules-on = An

server-schedules-off = Aus

server-schedules-toggle = Zeitplan umschalten

server-schedules-delete-confirm = Zeitplan für { $action } löschen?

server-schedules-col-action = Aktion

server-schedules-col-interval = Intervall

server-schedules-col-last = Letzter Lauf

server-schedules-col-state = Bundesland

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Zeitpläne feuern nur, wenn der Server läuft.

server-resources-desc = Visuelle Server-Konfiguration und die installierten Plugins/Mods.

server-resources-config = Serverkonfiguration

server-resources-port = Port

server-resources-max-players = Max. Spieler

server-resources-motd = MOTD

server-resources-difficulty = Schwierigkeit

server-resources-gamemode = Spielmodus

server-resources-online-mode = Online-Modus

server-resources-online-hint = Der Online-Modus lehnt nicht authentifizierte Clients ab. Um ihn auszuschalten, benötigt AuthMeReloaded.

server-resources-saved = Konfiguration gespeichert — Starten Sie den Server neu, um ihn anzuwenden.

server-resources-content = Plugins & Mods

server-resources-content-empty = Noch keine .jar-Dateien installiert.

server-resources-content-hint = Schalten Sie ein jar ein, um es zu aktivieren oder zu deaktivieren; importieren Sie echte Tränen, um Inhalte hinzuzufügen.

server-resources-import = Importiere .jar

server-resources-imported = { $count } jar(s) importiert.

server-resources-enabled = Aktiviert

server-resources-disabled = Deaktiviert

server-resources-folder = Ordner

server-settings-identity = Server-Identität

server-settings-name = Servername

server-settings-name-hint = Umbenennen bewegt den Serverordner — stoppt den Server zuerst.

server-settings-rename = Umbenennen

server-settings-renamed = Server umbenannt.

server-settings-maintenance = Wartung

server-settings-auto-eula = EULA automatisch akzeptieren

server-settings-auto-eula-hint = Schreibt eula=true bei jedem Start.

server-settings-orphan-none = Kein verwaister Prozess.

server-settings-orphan-clean = Waisen bereinigen

server-settings-danger = Gefahrenzone

server-settings-delete-hint = Entfernt das Serververzeichnis und jede darin enthaltene Datei.

server-activity-desc = Audit-Log der Launcher-Aktionen für diesen Server (letzte 200 Einträge).

server-activity-empty = Noch keine Aktivität aufgezeichnet.

server-activity-col-time = Zeit

server-activity-col-event = Ereignis

server-activity-col-detail = Details

server-activity-refresh = Aktualisieren

server-activity-started = Server gestartet

server-activity-stopped = Server angehalten

server-activity-killed = Server getötet

server-activity-orphan_cleaned = Waisen bereinigt

server-activity-command = Befehl gesendet

server-activity-snapshot_created = Schnappschuss erstellt

server-activity-snapshot_restored = Schnappschuss wiederhergestellt

server-activity-file_modified = Datei geändert

server-activity-file_uploaded = Datei hochgeladen

server-activity-schedule_executed = Zeitplan ausgeführt

server-activity-schedule_failed = Zeitplan fehlgeschlagen

server-activity-renamed = Server umbenannt

server-activity-eula = EULA Einstellung geändert

about-link-tangled = Verwickelter Spiegel (schreibgeschützt)

about-credits-emoji = Emoji Artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) und Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Java automatisch herunterladen...

java-download-vendor = Lieferant

java-download-image-type = Pakettyp

nav-home = Zuhause

page-home-title = Zuhause

page-home-subtitle = Ihre Bibliothek auf einen Blick

home-eyebrow = TwilightMC Launcher

home-welcome = Willkommen zurück, { $name}

home-welcome-guest = Willkommen bei TwilightMC

home-resume-hint = Deine letzte Sitzung: { $name}

home-resume-empty = Wähle eine Instanz um mit dem Spielen zu beginnen

home-resume-title = Starte die zuletzt gespielte Instanz

home-resume = Zuletzt gespielt fortsetzen

home-recent = Zurück in

home-open-library = Bibliothek öffnen

home-play = Spielen

home-open = Öffnen

home-open-title = Instanzordner öffnen

home-never-played = Nie gespielt

home-playtime-minutes = { $count } Min. gespielt

home-playtime-hours = { $count } h gespielt

home-no-recent = Noch keine kürzlich gespielten Instanzen vorhanden. Füge eine aus der Bibliothek hinzu, um loszulegen.

home-discover = Auf Modrinth entdecken

home-discover-desc = Interessante Community-Projekte wurden bei Bedarf abgerufen. Keine Werbung, keine Sponsoren.

home-filter-mods = Mods

home-filter-modpacks = Modpacks

home-discover-loading = Lade Projekte…

home-discover-offline = Offline — Modrinth konnte nicht erreicht werden.

home-discover-empty = Momentan ist nichts angesagt.

home-retry = Wiederholen

home-install = Installieren

home-installed = Installiert { $name}

home-need-instance = Erstelle zuerst eine Instanz und installiere dann Mods von Home.

home-view-project = Ansicht

home-system = System Schnappschuss

home-servers-card = Server & P2P

home-servers-card-desc = Verwalten Sie Ihre Server und Peer-Verbindungen

home-cas-card = CAS Speicherplatz gespeichert

home-cas-card-desc = { $size } im gemeinsamen Link-Shop

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Nur für den Entwicklermodus. Diese Endpunkte zeigen den lokalen Launcher-Status an — binden sie an localhost und benötigen einen API-Schlüssel, bevor sie ihn irgendwo aufdecken.

settings-dev-debug-http-plain-warning = Plain HTTP: Traffic ist nicht verschlüsselt.

settings-dev-debug-no-auth-warning = Kein API-Schlüssel gesetzt: jedem lokalen Anrufer wird vertraut.

settings-dev-debug-http-enabled = HTTP-Debug-Endpunkt aktivieren

settings-dev-debug-protocol-port = Port

settings-dev-debug-http-tls = TLS verwenden

settings-dev-debug-http-bind = Standardmäßig auf 127.0.0.1 gebunden.

settings-dev-debug-mcp-enabled = MCP-Endpunkt aktivieren

settings-dev-debug-mcp-port = MCP-Port

settings-dev-debug-mcp-bind = Standardmäßig auf 127.0.0.1 gebunden.

settings-dev-debug-require-key = API-Schlüssel erforderlich

settings-dev-debug-no-key = Kein Schlüssel generiert

settings-dev-debug-generate-key = Schlüssel generieren

settings-dev-debug-clear-key = Leeren

settings-dev-debug-copy-key = Kopieren

settings-dev-debug-cert = Zertifikat

settings-dev-debug-cert-pending = noch nicht generiert

settings-dev-debug-copy-cert = Pfad kopieren

settings-dev-debug-scopes = Bereiche lesen

settings-dev-debug-copy-mcp = MCP-Konfiguration kopieren

settings-dev-debug-protocol-refresh = Aktualisieren

settings-dev-debug-protocol-export = Trace exportieren

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Noch keine Debug-Ereignisse erfasst.

settings-dev-debug-key-generated = API-Schlüssel generiert.

settings-dev-debug-copied = In die Zwischenablage kopiert.

## Packs

packs-delete-title = Entferne { $name}

wizard-modrinth-packs = Modrinth Modpacks

wizard-modrinth-search = Suche Modrinth Modpacks…

wizard-technic-packs = Technische Modpacks

wizard-technic-search = Technische Modpacks… durchsuchen

wizard-atlauncher-packs = ATLauncher Modpacks

wizard-atlauncher-search = Suche ATLauncher Modpacks…

wizard-atlauncher-loading = Lade ATLauncher Modpacks…

wizard-atlauncher-empty = Keine ATLauncher Modpacks stimmen dieser Suche zu.

wizard-atlauncher-mc = Minecraft { $version }

wizard-ftb-title = Füttere das Biest

wizard-ftb-import-only = FTB-Pakete sind nur importiert. Laden Sie das Paket mit der FTB-App oder von feed-the-beast herunter. om, dann importieren Sie das Archiv hier. TwilightMC verwendet keinen FTB-API-Schlüssel.

wizard-ftb-import-action = FTB-Paket importieren

wizard-pack-version = Version

wizard-pack-install = Installieren

wizard-pack-installing = Installiere…

settings-services-pastebin = Pastebin-Service

settings-services-pastebin-desc = Optionales Log / Absturz Upload & Freigabe. Typ, Basis-URL und Token bleiben bestehen; leere Basis-URL verwendet den Service Standard.

settings-pastebin-type = Service-Typ einfügen

settings-pastebin-base-url = Basis-URL

settings-pastebin-token = API token

settings-pastebin-token-placeholder = optional

settings-services-servers = Service-Server

settings-metadata-server = Metadaten-Server

settings-metadata-server-desc = Benutzerdefinierte Meta v1 Basis-URL; leer = Standard Mojang/Prism/Freesm Failover Kette.

settings-assets-server = Assets Server

settings-fml-libraries-server = Legacy-FML Bibliotheken Server

settings-fml-libraries-server-desc = Benutzerdefinierte Legacy Forge/FML Bibliotheken Basis-URL (Minecraft 1.5.2 und früher); leer = default.

settings-user-agent = User-Agent

settings-use-default = Standard verwenden

settings-services-api-keys = API-Schlüssel

settings-msa-client-id = Microsoft-Authentifizierung (MSA-Client-ID)

settings-msa-client-id-desc = Benutzerdefiniertes Überschreiben; leer = eingebauter Standard.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = optionales persönliches Token

settings-modrinth-token-desc = Optionales persönliches Token über Autorisierung angehängt wenn konfiguriert; leer = Schlüssellos. Wird nach dem Speichern nie wieder angezeigt.

settings-technic-key = Technisch (Technische API / Plattformschlüssel)

settings-technic-api-base = Technische API Basis-URL

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Dienste gespeichert.

wizard-curseforge-packs = CurseForge Modpacks

wizard-curseforge-search = Suche CurseForge Modpacks…

wizard-curseforge-keyless = CurseForge benötigt einen API-Schlüssel und die aktivierte Integration. Konfigurieren Sie ihn unter Einstellungen -> Dienste -> API-Keys -> CurseForge.

wizard-curseforge-manual-fallback = Im Browser öffnen, um manuell herunterzuladen

worlds-browse-curseforge = FluseForge Welten durchsuchen

worlds-curseforge-title = FluseForge Welten

worlds-curseforge-notice = CurseForge Welten benötigen CurseForge aktiviert + einen API-Schlüssel. Wenn eine Welt zur Verteilung gesperrt ist, öffnen Sie sie in Ihrem Browser und importieren sie manuell.

worlds-curseforge-install = Installieren

worlds-curseforge-blocked = Zur Verteilung gesperrt

worlds-curseforge-installed = CurseForge world installiert.

settings-pastebin-type-custom = Eigene

platform-custom = Eigene

platform-import = Importieren

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = Jörg

platform-technic = Technisch

loader-none = Keine

loader-neoforge = NeoForge

loader-forge = Schmieden

loader-fabric = Stoff

loader-quilt = Quilt

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Reinigungsraum

loader-legacy-fabric = Altes Stoff

loader-horizon = Horizont (Rost)

browse-search-worlds-curseforge = Suche CurseForge Welten.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Nur Downloadbar

browse-worlds-no-downloadable = Keine herunterladbaren Welten entsprechen diesem Filter.

browse-worlds-searching = Suche CurseForge.

browse-worlds-files-loading = Lade Weltdateien.

browse-worlds-select = Wähle eine Welt aus, um sie zu inspizieren.

browse-worlds-files-empty = Keine Dateien für diese Welt gelistet.

browse-worlds-file-version = Weltdatei

browse-worlds-download-install = Welt herunterladen & installieren

browse-worlds-installing = Welt wird installiert.

browse-worlds-blocked-fallback = Diese Welt ist für den Vertrieb gesperrt. Öffne die CurseForge-Seite in deinem Browser, um sie manuell herunterzuladen.

browse-worlds-open-page = CurseForge Seite öffnen

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Zur Verteilung gesperrt

download-stage-downloading = Herunterladen

download-stage-installing = Installiere

download-stage-resolving = Lösen

download-stage-extracting = Extrahieren

edit-components-loader-version = Ladeversion: { $version}

edit-components-loader-latest = neueste Stable

edit-loader-title = Mod-Lader ändern

edit-loader-desc = Aktualisiert die Metadaten dieser Instanz. Loader-Artefakte werden beim Start heruntergeladen; jetzt werden keine Dateien kopiert.

edit-loader-horizon-note = Horizon ist ein einheimischer Rust-Motor und kann nicht von hier aus umgeschaltet werden.

edit-select-loader = Mod loader

edit-loader-version = Loader-Version (leer = neueste Stable)

edit-loader-save = Lader anwenden

edit-loader-saving = Anwendung.

edit-loader-saved = Mod-Lader aktualisiert.

edit-vanilla-title = Kein Mod-Loader installiert

edit-vanilla-desc = Vanilla und Horizon Instanzen können keine Mods ausführen. Installieren Sie Fabric, Quilt, Forge, NeoForge oder einen anderen unterstützten Loader in Version Components, dann kommen Sie zurück um Mods hinzuzufügen.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Installieren Sie einen Mod-Lader, bevor Sie Mods herunterladen.

edit-show-incompatible = Inkompatible anzeigen

edit-sort-enabled = Aktiviert

edit-sort-name = Name

edit-sort-version = Version

edit-sort-size = Größe

edit-sort-modified = Geändert

edit-mods-no-match = Keine installierten Mods entsprechen diesem Filter.

edit-mod-actions = Aktionen

edit-mod-details = Mod details

edit-mod-enabled = Aktiviert

edit-mod-disabled = Deaktiviert

edit-mod-description-empty = Die Metadaten dieses Mods enthalten keine Beschreibung.

edit-mod-mc-version = Minecraft

edit-mod-filename = Datei

edit-mod-incompatible-badge = Inkompatibel

edit-mod-incompatible-version = Diese Mod wurde nicht für Minecraft { $version } gebaut.

edit-select-mod-hint = Wähle eine Mod aus, um seine Metadaten zu untersuchen und sie zu aktivieren, zu deaktivieren oder zu löschen.

edit-view-configs = Einstellungen anzeigen

edit-view-configs-title = Öffnet den Instanz-Konfigurationsordner

mod-show-incompatible = Inkompatible anzeigen

mod-incompatible = Inkompatibel

mod-incompatible-title = Inkompatible Version

mod-incompatible-confirm = Diese Version entspricht nicht der Minecraft-Version oder -Loader. Trotzdem installieren?

mod-install-anyway = Trotzdem installieren
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Einige Mods konnten nicht automatisch heruntergeladen werden

curse-blocked-explain = Diese CurseForge Mods werden für die Verteilung von Drittanbietern blockiert oder konnten nicht gelöst werden. Laden Sie sie in Ihrem Browser herunter und installieren Sie TwilightMC automatisch die passenden Gläser in minecraft/mods.

curse-blocked-mod-name = Mod

curse-blocked-open = Öffnen

curse-blocked-open-all = Alle öffnen

curse-blocked-downloads-watcher = Ihren Download-Ordner für passende .jar-Dateien ansehen

curse-blocked-watching = Downloads werden angesehen

curse-blocked-installed = Installiert

curse-blocked-still-missing = Noch fehlt

curse-blocked-exact-url = Exakte Download-URL
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Sicherheitsdaten von Modgrade

modgrade-view-page = Auf Modgrade anzeigen

modgrade-confirmed-malware = Bestätigte Malware

modgrade-warning = Sicherheitswarnung

modgrade-blocked-download = Download blockiert: Malware auf dieser Plattform bestätigt

modgrade-not-checked = Nicht geprüft

modgrade-offline = Offline: Verwendung von zwischengespeicherten Sicherheitsdaten

modgrade-feed-enabled = Modgrade Malware-Feed (offline, Null-Telemetrie)

modgrade-live-lookup-enabled = Modgrade Live-Projekt-Suche (opt-in)

modgrade-settings-section = Modgrade Sicherheit

settings-instances-source = Instanzverzeichnisquelle

settings-instances-source-twilightmc = TwilightMC Verzeichnis

settings-instances-source-prism = Prisma / MultiMC Verzeichnis

settings-instances-source-freesm = Freesm-Verzeichnis

settings-instances-source-auto = Auto (bevorzugen Prismen/Freis)

dialog-export-mrpack = Modrinth-Paket exportieren

filter-mrpack = Modrinth Pack (.mrpack)

edit-export-mrpack = .mrpack exportieren

settings-unlocked-secrets = Gesperrte Geheimnisse

settings-unlocked-secrets-desc = Geheime Themes, die du entdeckt hast.

settings-secret-theme = Geheimes Theme

easter-egg-unlocked = Geheimes Theme entsperrt: { $name}

badapple-title = Falsches Apple!!

badapple-play = Spielen

badapple-pause = Pause

badapple-reset = Zurücksetzen

badapple-close = Schließen

badapple-canvas-label = Falsche Apple Silhouette Animation

badapple-note = Eine monochrome Silhouette Tribut. Kein Audio ist gebündelt.

theme-preset-christmas-dark = Weihnachten dunkel

theme-preset-christmas-light = Weihnachtslicht

settings-seasonal-theme = Saisonthema (Auto-Weihnachten im Dezember)

settings-seasonal-theme-desc = Wechseln Sie im Dezember automatisch zu Weihnachten Dunkel oder Licht.

settings-seasonal-enabled = Saisonales Theme aktiviert.

settings-seasonal-disabled = Saisonales Theme deaktiviert.

settings-december-banner = Es ist Dezember — versuchen Weihnachten Dunkel/Licht?

settings-december-apply = Weihnachts-Theme anwenden

settings-december-dismiss = Verwerfen
# Version Components (Prism-style component stack)

vc-loading = Lade Komponenten.

vc-filter-placeholder = Komponenten filtern.

vc-col-name = Name

vc-col-version = Version

vc-col-type = Typ

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mittlere Zuordnungen

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Eigene

vc-badge-custom = Eigene

vc-badge-disabled = Deaktiviert

vc-toggle-enabled = Umschalten aktiviert

vc-saved = Komponente gespeichert.

vc-removed = Komponente entfernt.

vc-customized = Komponente angepasst an einen lokalen Patch.

vc-reverted = Lokaler Patch zurückgesetzt.

vc-version-changed = Version gesetzt auf { $version}.

vc-patch-saved = Patch gespeichert.

vc-added = Komponente hinzugefügt.

vc-jarmod-added = Jar Mod hinzugefügt.

vc-install-loader = Laden installieren...

vc-change-version = Version ändern...

vc-move-up = Nach oben

vc-move-down = Nach unten

vc-remove = Entfernen

vc-customize = Anpassen

vc-revert = Zurücksetzen

vc-edit-json = JSON bearbeiten...

vc-add-empty = Leer hinzufügen...

vc-add-jarmod = Zu Minecraft.jar...

vc-download-all = Alle herunterladen

vc-reload = Reload

vc-apply = Anwenden

vc-add = Hinzufügen

vc-loader-installed = Lader installiert.

vc-loader-note = Passende Zwischenabbildungen und LWJGL werden bei Bedarf automatisch hinzugefügt.

vc-mapping-version = Zwischenversion (leer = Minecraft)

vc-mapping-version-hint = passend Minecraft

vc-change-version-title = Version ändern: { $name}

vc-version-search = Versionen durchsuchen.

vc-version-manual = Oder geben Sie eine Version manuell ein.

vc-no-versions = Keine Versionen gefunden.

vc-type-release = Freigabe

vc-type-snapshot = Snapshot

vc-type-old-beta = Alte Beta

vc-type-old-alpha = Alte Alpha

vc-recommended = empfohlen

vc-detail-kind = Art

vc-detail-local-patch = Lokaler Patch

vc-detail-requires = Benötigt

vc-edit-json-hint = Lokale Patches/<uid>.json überschreiben. UID kann nicht geändert werden.

vc-empty-name = Komponentenname

vc-download-all-done = Abgerufen { $count } Komponenten.

vc-detail-provenance = Herkunft

vc-provenance-upstream = Upstream-Meta

vc-detail-conflicts = Konflikte

common-copied = Kopiert

server-copy-failed = Konnte nicht kopieren

server-state-crashed = Abgestürzt

server-section-minecraft = Minecraft

server-tab-software = Software

server-tab-plugins = Plugins

server-address = Serveradresse

server-backups-open = Öffnen

server-snapshots-note = Notiz

server-snapshots-meta = Version / Dateien

server-snapshots-created = Momentaufnahme erstellt.

server-software-desc = Wechseln, aktualisieren, downgraden oder Server-Software und Minecraft-Version neu installieren. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` und `eula.txt` werden beibehalten.

server-software-current = Aktuell

server-software-label = Server-Software

server-software-version = Minecraft-Version

server-software-loader-version = Loader Version (optional)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` werden beibehalten; das alte Artefakt wird erneut aufgelöst.

server-software-blocked-running = Stoppen Sie den Server, bevor Sie die Software ändern.

server-software-applying = Anwendung.

server-software-apply = Software anwenden

server-software-updated = Server-Software aktualisiert.

server-plugins-desc = Verwalte `.jar`s in `plugins/` (Paper/Purpur/Velocity) oder `mods/` (Fabric/Forge/NeoForge); enable/deaktivieren (`.jar.disabled`), upload, delete and 1-click install from Modrinth. Modgrade safety checked.

server-plugins-add-local = .jar hochladen

server-plugins-empty = Keine Plugins/Mods installiert.

server-plugins-added = Plugin hinzugefügt.

server-plugins-installed = Plugin installiert.

server-plugins-delete-confirm = { $name}?

server-plugins-enable = Aktivieren

server-plugins-disable = Deaktivieren

server-plugins-search-placeholder = Modrinth Plugins / Mods suchen...

server-plugins-no-results = Keine Ergebnisse.

server-plugins-install = Installieren

server-stop = Stoppen

security-passed = Sicher / Übergeben

security-warning = Warnung

security-confirmed-malware = Bestätigte Malware

security-unverified = Unverifiziert / bereinigt

security-not-checked = Nicht geprüft

security-scan-safety = Scan-Sicherheit

security-scan-plugins-safety = Scanne die Sicherheit der Plugins

security-scanning = Scannen.

security-scanned = Sicherheits-Scan abgeschlossen.

security-scan-failed = Scan fehlgeschlagen.

security-attribution = Sicherheitsdaten von Modgrad.

security-section = Sicherheit & Malware-Suche

security-offline-note = Offline malware.json Feed verwendet Null pro mod Telemetrie; Live-Suche nur öffentliche Modrinth/CurseForge IDs oder ausgewählte Datei-Hashes wenn sie ausgelöst werden.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Modrinth Hash-Verifizierung (version_file SHA-1)

security-block-malware = Bestätigte Malware kann nicht heruntergeladen werden.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & Speicher

inst-settings-tab-window = Fenster & Konsole

inst-settings-tab-env = Umgebung & Befehle

inst-settings-tab-notes = Notizen

inst-settings-override = Globale Einstellungen überschreiben

inst-settings-reset = Auf globale Standardwerte zurücksetzen

inst-settings-save = Einstellungen speichern

inst-settings-saved = Instanz-Einstellungen gespeichert.

inst-settings-reset-done = Instanz überschreibt das Zurücksetzen auf globale Standards.

inst-settings-loading = Instanz-Einstellungen werden geladen...

inst-settings-save-failed = Instanz-Einstellungen konnten nicht gespeichert werden.

inst-settings-using-global = Globale Launcher-Einstellungen verwenden.

inst-settings-java-title = Java-Installation

inst-settings-java-select = Entdeckte Java Laufzeit

inst-settings-java-auto = Auto-Erkennung / Globaler Standard

inst-settings-java-path = Eigene Java-Ausführung

inst-settings-java-path-placeholder = Pfad zu javaw / java ausführbar

inst-settings-java-browse = Durchsuchen...

inst-settings-java-skip-compat = Java-Kompatibilitätsprüfung überspringen

inst-settings-memory-title = Speicher- & Müllsammler

inst-settings-memory-min = Minimaler Speicher (MiB)

inst-settings-memory-max = Maximaler Speicher (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Standard

inst-settings-gc-auto = Auto

inst-settings-gc-zgc = Generatives ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikars G1GC

inst-settings-gc-custom = Eigene

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Argument-Anwendung

inst-settings-jvm-mode-replace = Ersetze globale JVM-Args

inst-settings-jvm-mode-append = An globale JVM-Args anhängen

inst-settings-jvm-args-placeholder = z. B. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Spielfenster

inst-settings-window-maximized = Maximiert starten / Vollbild

inst-settings-window-width = Fensterbreite (px)

inst-settings-window-height = Fensterhöhe (px)

inst-settings-console-title = Konsole & Konto

inst-settings-console-inherit = Erben global

inst-settings-console-yes = Ja

inst-settings-console-no = Nein

inst-settings-show-console = Konsole beim Ausführen anzeigen

inst-settings-auto-close-console = Konsole automatisch schließen, wenn das Spiel sauber beendet wird

inst-settings-account-label = Bevorzugtes Konto

inst-settings-account-global = Aktives globales Konto verwenden

inst-settings-env-title = Umgebungsvariablen

inst-settings-env-desc = Benutzerdefinierte Umgebungsvariablen, die an den Minecraft-Kindprozess übergeben werden.

inst-settings-env-key = Variablenname

inst-settings-env-value = Wert

inst-settings-env-add = Variable hinzufügen

inst-settings-env-empty = Keine Umgebungsvariablen pro Instanz definiert.

inst-settings-commands-title = Befehle & Hooks starten

inst-settings-commands-warning = Sicherheitshinweis: Wrapper, Vorstart und Post-Exit-Befehle führen direkt mit Ihren lokalen Benutzerberechtigungen aus. Geben Sie nur Befehle ein, denen Sie vertrauen.

inst-settings-wrapper-cmd = Wrapper Befehl

inst-settings-wrapper-placeholder = z.B. gamemoderun oder mangohud --dlsym

inst-settings-prelaunch-cmd = Befehl vor dem Start

inst-settings-prelaunch-placeholder = Läuft vor dem Start von Minecraft (ohne Beenden bricht den Start ab)

inst-settings-postexit-cmd = Kommando nach Beenden

inst-settings-postexit-placeholder = Läuft nach Minecraft-Beenden

inst-settings-commands-vars-hint = Verfügbare Variablen: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Instanznotizen

inst-settings-notes-desc = Persönliche Notizen, modpack Erinnerungen oder Serveradressen für diese Instanz.

inst-settings-notes-placeholder = Notizen für diese Instanz schreiben...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Automatisch nach der Installation optimieren und duplizieren

cas-auto-deduplicate-desc = Führt die nicht-blockierte Hintergrunddeduplizierung von Mods/, Ressourcepacks/, und shaderpacks/ in den globalen CAS Store aus, wenn das Null-Kopieren-Verlinken aktiviert ist.

security-partly-checked = Teilweise überprüft

security-modgrade-lookup = Modgrade Suche

security-modgrade-lookup-title = Modgrade Project Lookup API prüfen

security-modgrade-looking-up = Sucht auf...

security-modgrade-lookup-done = Modgrad-Suche abgeschlossen ({ $count } Element(e) überprüft.

security-modgrade-lookup-failed = Modgrade Suche fehlgeschlagen.

security-modgrade-view-page = Auf Modgrade anzeigen
