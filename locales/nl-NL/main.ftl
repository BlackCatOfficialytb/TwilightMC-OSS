# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = annuleren

common-save = Opslaan

common-close = Afsluiten

common-open = Open

common-reset = Reset

common-restore = Herstellen

common-delete = Verwijderen

common-clear = Verwijderen

common-copy = Kopiëren

common-rename = Hernoem

common-back = Achterzijde

common-next = Volgende

common-add = Toevoegen

common-retry = Opnieuw

common-refresh = Vernieuwen

common-loading = … wordt geladen

common-unknown = Onbekend

common-none = Geen

common-on = op

common-off = Uit

common-active = actief

common-default = standaard

common-custom = Aangepast

common-ok = Ok

backend-unavailable = Tauri backend niet beschikbaar in dit voorbeeld.

app-document-title = WilightMC

## Alerts and toasts

alert-title = Waarschuwing

alert-cancel = annuleren

alert-ok = Ok

toast-dismiss = Klik om te sluiten

toast-region-label = Notificaties

toast-logs-copied = Logboeken gekopieerd naar klembord.

toast-copy-failed = Kopiëren mislukt: { $error}

toast-launch-failed = Starten mislukt: { $error}

toast-renamed = Hernoemd naar { $name}.

toast-rename-failed = Hernoemen mislukt: { $error}

toast-exported-twpack = { $name } geëxporteerd als .twpack.

toast-export-failed = Exporteren mislukt: { $error}

toast-shortcut-created = Snelkoppeling gemaakt: { $path}

toast-shortcut-failed = Snelkoppeling mislukt: { $error}

## Application shell

app-name = WilightMC

app-channel = Bèta

app-version = TwilightMC { $version}

nav-instances = Voorbeelden

nav-servers = Servers & P2P

nav-downloads = downloads

nav-settings = Instellingen

nav-accounts = Rekeningen

nav-add-instance = Instantie toevoegen

nav-manage-accounts = Accounts beheren

nav-manage-signin = beheren & inloggen

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Zijbalk inklappen

nav-back-instances-title = Terug naar de instance library

mode-launcher = Loper

mode-client = Klant

status-ready = Klaar

status-launching = Bezig met { $name }…

status-launching-server = { $name } → { $server }…

status-launching-world = { $name } → wereld "{ $world }"…

status-launch-failed = Starten mislukt

status-modpack-installed = Modpack geïnstalleerd.

status-instance-trash = Instantie verplaatst naar de vuilnisbak.

status-instance-deleted = Instance verwijderd.

status-moved-group = { $name } is verplaatst naar { $group}.

status-ungrouped = { $name } is niet gegroepeerd.

status-copied = { $name } gekopieerd.

status-copy-failed = Kopiëren mislukt: { $error}

status-renamed = { $name } hernoemd naar { $newName}.

status-exported = Geëxporteerd naar { $path}.

status-packing = Onderbreken met 7z…

status-shortcut-created = Snelkoppeling gemaakt: { $path}

status-instance-created = Instance { $name } aangemaakt.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Bestandskiezer niet beschikbaar in deze build.

status-java-saved = Java instellingen opgeslagen.

status-folders-updated = Mappen bijgewerkt.

status-staging-cleaned = Testging schoongemaakt.

page-instances-title = Voorbeelden

page-instances-subtitle = Je bibliotheek - open de wizard of laat een pakket vallen.

page-servers-title = Servers & P2P

page-servers-subtitle = Maak en voer lokale servers uit met de Minekube verbindingtunnel.

page-downloads-title = downloads

page-downloads-subtitle = Directe downloads land in een latere mijlpaal.

header-back-instances = Terug naar instanties

action-add-instance = Instantie toevoegen

action-instance-folder = Instantie map

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Instellingen

filter-instances = Filterinstanties…

console-title = Console lade (Real-time logs)

console-running = actief

console-clear = Verwijderen

console-copy = Kopiëren

console-kill = Beëindigen

console-hide = Verbergen

console-collapse = Console samenvouwen

console-expand = Console uitvouwen

console-collapse-short = Samenvouwen

console-kill-title = Dood het spel proces

console-empty = Game output verschijnt hier zodra je opstart.

console-kill-requested = beëindigen gevraagd

console-exit-code = Launcher heeft ontdekt dat het proces was beëindigd, met exit code { $code }, of 0x{ $hex}.

## Instance grid and card

grid-aria = Voorbeelden

grid-no-match = Er komen geen instanties overeen met "{ $query}".

grid-empty-title = Nog geen instanties

grid-empty-body = Maak er een aan van een versielijst, of plaats een .mrpack / .twpack naar de wizard.

grid-add = Instantie toevoegen

instance-never-played = Nooit afgespeeld

instance-menu = Menu

instance-play = Afspelen

instance-edit = Instantie bewerken

instance-open-folder = Map openen

instance-view-logs = Logboeken bekijken

instance-delete = Verwijderen

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, laatst gespeeld op { $date }, totaal gespeeld voor { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } geïnstalleerd

instance-name = Naam instantie

## Instance context panel

ctx-aria = Geselecteerde exemplaar details

ctx-close-title = Sluit paneel (Esc)

ctx-close-aria = Selectie wissen en sluiten van het instantiescherm

ctx-change-icon-title = Instantie-pictogram wijzigen

ctx-change-icon-aria = Het pictogram van deze instantie wijzigen

ctx-rename-title = Hernoem exemplaar

ctx-rename-aria = Hernoem exemplaar

ctx-group = Groeperen

ctx-launch-title = { $name } starten

ctx-launch-running = Er is al een spel bezig

ctx-kill-title = Stop het lopende spel

ctx-change-group-title = Verplaats deze instantie naar een andere groep

ctx-group-none = Geen groep

ctx-new-group = Nieuwe groep…

ctx-add-group = Toevoegen

ctx-folder-title = Opent de instance map

ctx-folder-unknown = Onbekend geheugen

ctx-export-zip-title = Dit exemplaar exporteren als een .zip

ctx-export-twpack-title = Dit exemplaar exporteren als een gecomprimeerde .twpack (7z)

ctx-copy-title = Kopieer deze instance

ctx-shortcut-title = Maak een desktop-snelkoppeling die deze instantie start

action-launch = Starten

action-kill = Beëindigen

action-edit = Bewerken

action-change-group = Wijzig groep

action-folder = Map

action-export = Exporteren

action-export-twpack = Export .twpack

action-copy = Kopiëren

action-delete = Verwijderen

action-shortcut = Snelkoppeling maken

action-rename = Hernoem

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } hour
       *[other] { $hours } hours
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } minute
       *[other] { $minutes } minutes
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } second
       *[other] { $seconds } seconds
    }

## Client mode

client-no-account = Geen account geselecteerd

client-no-account-body = Kies of maak een account aan om het personage hier te zien.

client-open-accounts = Accountbeheer openen

client-skin-title = Wissel de skin PNG

client-cape-title = Wissel de cape PNG

client-reset-title = Terug naar de standaard look

client-skin = Huid…

client-cape = Kaap…

client-reset = Reset

client-quick-launch = Snelle start

client-no-instances = Nog geen instanties

client-console-title = Console lade openen

client-console = Console

client-launch = LANCH SPEL

client-game-running = SPEL…

client-no-instance = geen exemplaar geselecteerd

client-my-servers = Mijn servers

client-servers-note = alleen jij bepaalt wat hier woont

client-join = Deelnemen

client-join-title = Join { $address } met { $instance}

client-remove-pin = Verwijderen van mijn servers

client-no-pins = Nog geen vastgezette servers — voeg er hieronder een toe.

client-pin-name = naam

client-pin-address = host.or.ip[:poort]

client-pin = Vastzetten

client-pin-invalid = Adres moet een hostnaam zijn (optioneel host:poort).

accounts-overview = Overzicht.

accounts-add = Account toevoegen

accounts-saved = Opgeslagen accounts

accounts-sections-aria = Klanten secties

accounts-overview-title = Account overzicht

accounts-overview-desc = Het karakter wordt gebruikt, inclusief de buitenlaag van hoes/jas.

accounts-preview-title = Voorbeeld { $name}

accounts-active-badge = ACTIEF

accounts-uuid = Profiel UUID

accounts-skin-source = Bron interface-ontwerp

accounts-cape = Kaap

accounts-renewable = Hernieuwbaar token

accounts-skin-default = standaard (Gevoel/Alex)

accounts-skin-custom = aangepaste skin

accounts-cape-custom = aangepaste cape

accounts-none = Geen

accounts-token-yes = yes — stille vernieuwing beschikbaar

accounts-token-no = Nee

accounts-empty-title = Nog geen accounts

accounts-empty-body = Voeg een offline profiel toe, log in met Ely.by of Microsoft, of richt zich op elke aangepaste Yggdrasil server - alles leeft in de Account sectie.

accounts-add-one = Account toevoegen

accounts-add-title = Account toevoegen

accounts-add-desc = Offline profielen, Ely.by (browser of apparaat code), Microsoft en aangepaste Yggdrasil servers.

accounts-saved-title = Opgeslagen accounts

accounts-saved-desc = Stel het actieve profiel in, vernieuw tokens op stilte, bewerk skins - of verwijder accounts.

account-type-offline = Offline

account-type-microsoft = Microsoft

account-type-elyby = Bv.

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Skin & cape

account-refresh-title = Vernieuw de token van deze account stil

account-refreshing = Verfrissend…

account-refresh = Vernieuwen token

account-set-active = Stel actief in

account-remove = Verwijderen

accounts-remove-confirm-title = { $name } verwijderen?

accounts-remove-confirm = Dit account en de opgeslagen skin data worden verwijderd uit de launcher. U kunt het later opnieuw toevoegen.

accounts-removed = Account verwijderd

account-no-accounts = Nog geen accounts — voeg hierboven een toe.

account-skin-label = Thema:

account-cape-label = Kaap:

account-editor-save = Opslaan

account-editor-clear = Verwijderen

choose-skin = Kies een skin PNG

choose-cape = Kies cape PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Offline

signin-tab-elyby = Bv.

signin-tab-microsoft = Microsoft

signin-tab-custom = Aangepaste

signin-offline-placeholder = Offline gebruikersnaam (3-16 letters, cijfers, _)

signin-offline-uuid = JVM UUID v3 preview:

signin-offline-note = Geen wachtwoord, geen validatie - het spel wordt uitgevoerd als deze gebruikersnaam met een deterministische, offline UUID.

signin-add = Toevoegen

signin-ms = Aanmelden met Microsoft

signin-ms-note = Een apparaatcode opent de aanmelding op microsoft.com/link - er wordt nooit een wachtwoord ingevoerd voor de launcher.

signin-requesting = Een apparaatcode aanvragen…

signin-enter-code = Voer deze code in om

signin-device-code = Apparaat code

signin-copied = Gekoppeld

signin-copy-code = Code kopiëren

signin-restart = Herstarten

signin-waiting = Wachten tot je je aanmeld…

signin-signed-in = Aangemeld - account opgeslagen.

signin-ely-done = Aangemeld - het Ely.by-account is opgeslagen en actief.

signin-another = Ander account aanmelden

signin-ely-title = Meld je aan met Ely.by

signin-ely-browser = Aanmelden met browser (aanbevolen)

signin-ely-waiting = Wachten op de browser…

signin-ely-browser-note = Opent account.ely.by in uw browser en keert automatisch terug - er wordt nooit een wachtwoord ingevoerd voor de launcher.

signin-ely-device = Gebruik in plaats daarvan een apparaatcode

signin-ely-open = Pagina openen

signin-ely-classic = Klassieke login (fallback) - gebruikersnaam en wachtwoord

signin-ely-classic-note = Je skin, cape en UUID komen rechtstreeks uit Ely.by. Lanceert de SHA-256 verified authlib-injector agent gericht op authentieke server.ely.by — geen URL om te configureren.

signin-username-email = Ely.by gebruikersnaam of e-mailadres

signin-password = Wachtwoord

signin-signing-in = Aanmelden…

signin-sign-in = Log in

signin-custom-url = Server-URL (authlib-injector)

signin-custom-username = Gebruikersnaam (3-16 letters, cijfers, _)

signin-skin-png = Skin PNG:

signin-cape-png = Kaapse PNG:

signin-add-custom = Aangepaste account toevoegen

signin-custom-note = De launcher haalt automatisch de SHA-256 geverifieerde authlib-injector agent op naar <shared>/libraries/ bij de volgende lancering van dit account.

## Settings

settings-sections-aria = Instellingen secties

settings-back-title = Terug naar de instance library

settings-appearance = Uiterlijk

settings-java = Java & Geheugen

settings-horizon = Horizon Motor

settings-storage = Mappen

settings-api = Voorzieningen

settings-accessibility = Toegankelijkheid

settings-about = Over & Updates

settings-accounts-title = Open de toegewijde Accounts pagina

settings-appearance-title = Uiterlijk

settings-appearance-desc = Thema-modus en accenten herschikken de hele launcher.

settings-theme = Thema

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Donkere grond

settings-light-ground = Lichte grond

settings-accent = Accent kleur

settings-icon-pack = Pictogram pakket

settings-icon-pack-desc = De glazen set voor de launcher. Fluent (Auto) volgt het thema.

pack-hint-fluent-auto = Freesm Fluent · volgt het thema

pack-hint-fluent = Freesm Lijm · lichtinkt

pack-hint-fluent_dark = Freesm Lijm · witte inkt

pack-hint-breeze_dark = Gevangenis · KDE Breeze donker

pack-hint-breeze_light = Gevangenis · KDE Breeze licht

pack-hint-pe_colored = Prisma · full-color PE

pack-hint-twemoji = Emoji symbolen · de klassieke uitstraling

theme-preset-twilight-dark = Schemering donker

theme-preset-twilight-light = Schemering Licht

theme-preset-catppuccin-latte = Catppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox donker

theme-preset-gruvbox-light = Gruvbox Licht

theme-preset-high-contrast = Hoog contrast

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Vloeiend Licht

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Donker inademen

icon-pack-breeze_light = Breeze Licht

icon-pack-pe_colored = Prisma PE Gekleurd

icon-pack-twemoji = Twemoji

settings-custom-theme = Maak een aangepast thema

settings-custom-theme-desc = Bouw je eigen palet, het woont in deze browser en sluit zich aan bij het raster hierboven.

settings-theme-name = Thema naam

settings-ground-type = Grond type

settings-dark = Donker

settings-light = Licht

settings-token-bg1 = Canvas

settings-token-bg2 = Oppervlak

settings-token-bg3 = Subtiel

settings-token-border1 = Border

settings-token-fg1 = Tekstveld

settings-token-fg2 = Gedempte tekst

settings-token-accent1 = Accent

settings-token-accent2 = Ster accentkleuren

settings-token-color-label = { $label } kleur

settings-token-hex-label = { $label } hex

settings-clone-theme = Kloon actief thema

settings-save-theme = Thema opslaan

settings-import-export = Importeren / exporteren

settings-theme-json = Plak hier een geëxporteerd thema JSON

settings-export-draft = Concept exporteren

settings-import-json = Importeren uit JSON

settings-clone-title = Kopieer de kleuren van het actieve thema in de bouwer

settings-export-title = Schrijft de bouwer in het veld

settings-import-title = Slaat JSON op in het veld als een aangepast thema en past het toe

settings-custom-loaded = Tokens van het actieve thema geladen - aanpassingen en opslaan.

settings-theme-saved = “{ $name }” opgeslagen.

settings-theme-deleted = Thema verwijderd.

settings-theme-exported = Thema JSON hieronder geschreven - kopieer het om te delen.

settings-theme-expected = Verwachte thema object.

settings-theme-imported = “{ $name }” geïmporteerd.

settings-theme-import-failed = Importeren mislukt: { $error}

settings-delete-theme = Verwijder { $name}

settings-language = Taal

settings-language-desc = Kies de launcher taal. Wijzigingen zijn direct van toepassing.

language-en-US = Engels (VS)

language-vi-VN = Tiewwng Vieľt (in uitvoering)

settings-language-translations-title = Help TwilightMC te vertalen

settings-language-fluent-desc = Alle tekenreeksen zijn Project Fluent .ftl bestanden in locales/<lang>/main.ftl. Vertalingen worden door de community op Crowdin gedreven - ontbrekende talen vallen terug in het Engels.

settings-crowdin = Vertalen op Crowdin

settings-java-title = Java & Geheugen

settings-java-desc = Welke JVM voert het spel uit en hoeveel geheugen het krijgt.

settings-java-runtime = Java runtime

settings-java-auto = Automatisch ontdekken (aanbevolen)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Aangepast — { $path}

settings-java-probing = Systeemwortels…

settings-java-none = Geen runtime gedetecteerd.

settings-java-rescan = Rescan JREs

settings-java-browse = Bladeren / Toevoegen van Custom Java…

settings-java-checking = … controleren

settings-java-apply = Toepassen

settings-java-active = Actieve runtime:

settings-java-auto-lower = auto-ontdekking

settings-java-not-applied = (selectie nog niet toegepast)

settings-java-added = Java { $major } ({ $version }) toegevoegd

settings-java-applied = Toegepakt. Lanceringen zullen deze runtime gebruiken.

settings-java-reverted = Teruggedraaid naar auto-discovery.

settings-java-active-badge = Actief

settings-memory-title = Geheugen toewijzing

settings-memory-hint = 0 = launcher standaard. Aanbevolen: 2048-4096.

settings-save-java = Java instellingen opslaan

settings-gc-preset = Garbage verzamelaar voorinstelling

settings-gc-default = Standaard (JVM standaard)

settings-gc-auto = Automatisch (slim)

settings-gc-zgc = Generationele ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikar's G1GC

settings-gc-custom = Aangepaste

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Live JVM vlaggen voorbeeld

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Selecteer een uitvoerbaar Java-programma

filter-java = Java

settings-horizon-title = Horizon Motor

settings-horizon-desc = De oorspronkelijke Rust motor. Instanties gemaakt met de horizon laader draaien vanilla werelden zonder een JVM; de launcher downloadt en verifieert de assets van Mojang in de gedeelde winkel voor elke start. Het binary is nooit gebundeld - richt de launcher op je eigen gebouw.

settings-horizon-store = horizon-resources/ + assets/objecten /…

settings-horizon-binary = Horizon binary

settings-horizon-placeholder = C:\Horizon\horizon.exe (leeg = niet geconfigureerd)

settings-horizon-browse = Bekijk…

settings-horizon-save = Opslaan

settings-horizon-configured = Geconfigureerd

settings-horizon-not-configured = Niet geconfigureerd

settings-horizon-missing = (bestand niet gevonden)

settings-horizon-saved = Opgeslagen. Horizon instanties zullen starten met deze binary.

settings-horizon-cleared = Opgeruimd. Horizoninstanties kunnen niet starten totdat een binary is ingesteld.

settings-horizon-contract = Start contract:

settings-horizon-contract-note = Horizon uitvoer streams naar de console-lade; het stoppen van de motor gebruikt dezelfde process-tree als Java instanties.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Detecteer geïnstalleerd

settings-horizon-detected = Gedetecteerde builds

settings-horizon-none-detected = Geen lokale build gevonden.

settings-horizon-use = Gebruik

settings-horizon-releases = Beschikbare releases

settings-horizon-latest = Laatste stabiel

settings-horizon-install = Installeer versie

settings-horizon-installed = { $tag } is geïnstalleerd. Het is nu de actieve Horizon binary.

settings-horizon-no-platform = Er bestaat geen gepubliceerde build voor dit platform.

dev-mode-unlocked = Ontwikkelaarsmodus ontgrendeld.

settings-dev-title = Ontwikkelaar

settings-dev-desc = Geavanceerde diagnostiek en debugging tools voor launcher en mod ontwikkelaars. Wijzigingen hier hebben invloed op elke JVM lancering.

settings-dev-hint = TwilightMC versie

settings-dev-mode = Ontwikkelaar Modus

settings-dev-mode-desc = Laat ontwikkelaarshulpmiddelen zien en activeert de WebView inspector snelkoppeling (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modding & foutopsporing

settings-dev-jdwp = JDWP debugger (JVM launches)

settings-dev-jdwp-port = JDWP poort

settings-dev-mixin = Mixin debug export + uitgebreide logging

settings-dev-filesystem = Bestandssysteem & CAS-diagnostiek

settings-dev-symlinks = Onbevoorrechte symlinks

settings-dev-symlinks-na = Niet van toepassing op dit platform

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Link strategie

settings-dev-refresh = Diagnose vernieuwen

settings-dev-storage = Opslag & staging

settings-dev-inspect-config = Controleer twilight_config.json

settings-dev-config-title = Ruwe launcher configuratie

settings-dev-close = Afsluiten

dev-actions-title = Acties voor ontwikkelaars

dev-copy-command = Kopieer Raw Launch Commando

dev-copy-id = Kopieer Instantie ID / Slug

dev-copy-path = Opslagpad kopiëren

dev-copied-command = Ruwe lancering opdracht gekopieerd.

dev-copied-id = Instantie-ID gekopieerd.

dev-copied-path = Opslagpad gekopieerd.

settings-choose-horizon = Selecteer de binary Horizon

filter-executable = Uitvoerbaar

settings-folders-title = Mappen

settings-folders-desc = Waar instanties, bibliotheken, verplaatsen en downloaden. Lege invoer behoudt de standaard in de app gegevensmap.

cas-title = Globale CAS & Zero-Copy Links

cas-desc = Een gedeelde content-address store (uv-stijl) dedupliceert mod jars over tijden dat de start blijft werken — mods link in de CAS in plaats van te dupliceren.

cas-enable = CAS hardlinks/symlinks/kruisingen gebruiken

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = CAS grootte: { $size}

cas-refresh = Vernieuwen

cas-optimize = Optimaliseer & Deduplicate instanties

cas-done-deduplicate = Geoptimaliseerd { $files } bestand(en) — teruggevorderd { $size}.

cas-gc = Ongebruikte cache opschonen (GC)

cas-done-gc = { $count } ongebruikte CAS blob(s) ({ $size } teruggekregen).

settings-app-data = App gegevensmap

settings-open-app-data = Open de app data map in de bestandsverkenner

settings-folder-default = (standaard)

settings-folder-custom = (aangepast)

settings-folder-reset-title = Terug naar de standaard app-data submap

settings-folder-pick = Kies een map

settings-folder-open = Open deze map in de bestandsverkenner

settings-staging = Staging: { $path}

settings-purge = Staging verwijderen

settings-purge-title = Verwijder het haltegebied

settings-purge-running = Niet beschikbaar wanneer een spel wordt uitgevoerd

settings-folder-instances = Voorbeelden

settings-folder-instances-hint = Instance library; accepteert een bestaande Prism of FreesmLauncher winkel wanneer aanwezig

settings-folder-shared = Gedeelde bibliotheken & Assets

settings-folder-shared-hint = De artefactbibliotheek lanceert een teken van

settings-folder-versions = versies

settings-folder-versions-hint = Versie metadata & jars

settings-folder-mods = Aanpassingen

settings-folder-mods-hint = Centrale mods map / cache

settings-folder-icons = Pictogrammen

settings-folder-icons-hint = Aangepaste instance iconen

settings-folder-java = Java Runtimes

settings-folder-java-hint = Automatisch gedownload Java

settings-folder-skins = Vormgeving

settings-folder-skins-hint = Lokale skins & gratis capes store

settings-folder-downloads = downloads

settings-folder-downloads-hint = Downloads & tijdelijke staging

settings-folder-servers = Servers

settings-folder-servers-hint = Server manager root (één map per server)

settings-api-title = Voorzieningen

settings-api-desc = Optionele sleutels voor externe APIs. De launcher werkt volledig zonder deze - elke standaard stroom is sleutelloos.

settings-cf-key = CurseForge API-sleutel

settings-cf-configured = (geconfigureerd)

settings-cf-not-set = (niet ingesteld)

settings-cf-desc = Optioneel: verkrijg je eigen sleutel van CurseForge voor Studios, of verkrijg er een via Freesm Launcher als je dat wilt. Gebruikt door de in-app CurseForge mod browser en om mods van geïmporteerde CurseForge pakketten automatisch te downloaden; lokaal opgeslagen en nooit gebundeld.

settings-cf-enabled = Schakel CurseForge integratie in

settings-cf-enabled-hint = Schakelt elke CurseForge API-oproep uit. Sleutelloze import en Modrinth downloads blijven werken.

settings-cf-get-key = Krijg uw CurseForge API-sleutel op console.curseforge.com

settings-cf-placeholder-saved = • • ••••••••• • • • • opgeslagen (plak een nieuwe sleutel om te vervangen)

settings-cf-placeholder = Plak uw CurseForge API-sleutel

settings-cf-save-title = Sla de CurseForge API-sleutel op (leeg verwijdert)

settings-cf-saved = Opgeslagen. Geïmporteerde CurseForge pakketten lossen de mod downloads op.

settings-cf-cleared = Opgeruimd. De nul-toets flow (Modrinth core mods + handmatige import) blijft actief.

settings-a11y-title = Toegankelijkheid

settings-a11y-desc = Assistieve profielen die suggesties, installaties en pre-lanceringsinstellingen aanpassen voor schermlezer en bijschrift gebruikers.

settings-blind-title = Blinde modus

settings-blind-desc = Schermlezer & audio navigatie. Suggereert Minecraft toegang en ruimtelijke audio mods op Stof; Stof wordt sterk aanbevolen via Vanilla of Horizon.

settings-blind-aria = Blindmodus (schermlezer en audionavigatie): stelt Minecraft toegang op Fabrice voor en beveelt Fabrice aan via Vanilla of Horizon

settings-blind-toggle = Schakel Blind Modus

settings-deaf-title = Daf Modus

settings-deaf-desc = Gesloten bijschriften & visueel geluid cuts. Geeft showSubtitles:true in optis.txt voor elke lancering en stelt visueel geluid Fabriek modi voor.

settings-deaf-aria = Deaf Modus (gesloten ondertitelingen en visuele geluidsmaten): zorgt voor showondertitels waar in opties.txt voordat u start en stelt visual-sound Fabric mods voor

settings-deaf-toggle = Schakel Deaf Modus

settings-a11y-status = Blind Mode is { $blind }. Deaf Mode is { $deaf}.

settings-about-title = Over & Updates

settings-about-desc = Bouw info en project links.

settings-about-version = TwilightMC { $version}

settings-about-channel = Bèta

settings-github = GitHub repository

settings-releases = Releases (stabiele builds)

settings-report = Meld een probleem

settings-kofi = Ondersteuning voor Ko-fi

settings-about-footer = Een open source Minecraft launcher. Vanilla, Stoffen en Quilt, meer laders landen in latere mijlpalen.

## Edit instance

edit-sections-aria = Instantie secties

edit-back = Terug naar startpagina

edit-components = Versie Componenten

edit-mods = Aanpassingen

edit-screenshots = Schermafbeeldingen

edit-logs = Logboeken

edit-settings = Instellingen

edit-components-title = Versie Componenten

edit-components-desc = De versie stack deze instance start mee.

edit-components-mc = Minecraft { $version}

edit-components-loader = Lader: { $loader}

edit-components-last = Laatst gespeeld: { $date}

edit-components-never = Nooit

edit-components-future = Versie-component wisselen (omhoog/downgrade met progressie) landen in een latere mijlpaal.

edit-mods-desc = Elke .jar in deze instantie mods map; naamsvermeldingen op zijn plaats.

edit-mods-installed = Geïnstalleerd ({ $count})

edit-filter-mods = Mods filteren op…

edit-get-more-mods-title = Blader en installeer mods rechtstreeks vanuit Modrinth

edit-get-more-mods = Meer mods krijgen

edit-enable = Inschakelen

edit-disable = Uitschakelen

edit-delete-mod = Verwijder { $name}

edit-mods-loading = Mods laden…

edit-mods-empty = Geen mods geïnstalleerd — gebruik Voeg Mod toe om .jar bestanden te kiezen of krijg meer Mods.

edit-add-mod = Add Mod

edit-open-mods = Modmap openen

edit-open-mods-title = Opent de map van de instantie mods

edit-worlds = Werelden

edit-worlds-title = Werelden

edit-worlds-desc = Singleplayer werelden in minecraft/saves. Backups zijn zip-archieven in de map backups.

worlds-installed = Werelden ({ $count})

worlds-launch = Afspelen

worlds-launch-title = Lanceert het spel direct in { $name}

worlds-backup = Back-up

worlds-backup-title = Zips { $name } in de backups map

worlds-backup-done = { $name } is geback-upt → { $path}

worlds-loading = Werelden laden…

worlds-empty = Nog geen werelden - maak er een aan in het spel en het verschijnt hier.

worlds-backups = Back-ups ({ $count})

worlds-backups-empty = Nog geen back-ups - back-up gebruiken om een wereld te posten.

worlds-open-backups = Open de back-upmap

worlds-open-backups-title = Opent de server back-ups map

worlds-restore-title = Herstelt de wereld binnen { $name } terug in de map saves

worlds-restore-confirm-title = Herstel deze back-up?

worlds-restore-confirm = Het herstellen van de wereld binnen { $name } vervangt de huidige wereld map van dezelfde naam. Het spel mag niet worden uitgevoerd.

worlds-restore-done = De wereld is hersteld van { $name}.

edit-resourcepacks = Hulpbronpakketten

edit-resourcepacks-title = Hulpbronpakketten

edit-resourcepacks-desc = Pakket archieven in minecraft/resourcepacks, eerst nieuwste eerst.

edit-shaderpacks = Shader Pakketten

edit-shaderpacks-title = Shader Pakketten

edit-shaderpacks-desc = Shader archieven in minecraft/shaderpacks, eerst

packs-installed = Geïnstalleerd ({ $count})

packs-loading = Pakketten worden geladen…

packs-empty = Nog geen pakketten - download er een van Modrinth of importeer een .zip.

packs-browse-packs = Bekijk hulpbronpakketten op Modrinth

packs-browse-shaders = Blader door Shader Packs op Modrinth

packs-browse-title = Zoekt Modrinth voor pakketten compatibel met deze build

packs-add = Importeer .zip…

packs-add-title = Kies pakketarchieven om te importeren

packs-open-packs = Open Resource Pakketten Map

packs-open-packs-title = Opent de map met resourcepacks

packs-open-shaders = Open map Shader Packs

packs-open-shaders-title = Opent de map shaderpacks

packs-download = downloaden

packs-download-title = Download het geselecteerde pakket naar de pakketmap

packs-downloaded = { $name } gedownload.

packs-delete-confirm-title = Dit pakket verwijderen?

packs-delete-confirm = Verwijdert { $name } voorgoed uit de pakketmap.

packs-fonts-confirm-title = Bronpakket bevat lettertypen

packs-fonts-confirm =
    { $name } bevat { $count } { $count ->
        [one] lettertype bestand
       *[other] lettertype bestanden
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 en nieuwer kunnen code uitvoeren van een kwaadaardig .ttf lettertype in een bronpakket (Minecraft2Shell). Alleen importeer pakketten die je vertrouwt.

packs-fonts-confirm-action = Toch importeren

packs-fonts-cancelled = Import geannuleerd: { $name } bevat lettertypen en is niet gekopieerd.

screenshots-copy-image = Afbeelding kopiëren

screenshots-copy-path = Pad kopiëren

screenshots-copied-image = Afbeelding gekopieerd naar het klembord.

screenshots-copied-path = Pad naar het klembord gekopieerd.

screenshots-open-folder = Map openen

screenshots-copy-image-error = Schermafbeelding is nog niet geladen.

screenshots-preview-unavailable = Voorbeeld niet beschikbaar

logs-copy-log = Logboek kopiëren

logs-copied-log = Log naar het klembord gekopieerd.

logs-empty-content = (leeg logboekbestand)

logs-select-hint = Selecteer een logboek of crashrapport om de inhoud te bekijken.

screenshots-delete-confirm-title = Deze schermafbeelding verwijderen?

screenshots-delete-confirm = Verwijdert { $name } uit de map van screenshots voorgoed.

screenshots-deleted = Schermafbeelding verwijderd.

edit-screenshots-title = Schermafbeeldingen

edit-screenshots-desc = Elke PNG in minecraft/screenshots, nieuwste eerst.

edit-screenshots-loading = Screenshots worden geladen…

edit-screenshots-empty = Geen schermafbeeldingen nog — druk op F2 in het spel om er een te maken.

edit-open-screenshots = Open map voor schermafbeeldingen

edit-open-screenshots-title = Opent de map van schermafbeeldingen

edit-logs-title = Logboeken

edit-logs-desc = Log bestanden in minecraft/logs, nieuwste eerst. Live spel renders in het console lade.

edit-logs-loading = Logbestanden laden…

edit-logs-empty = Nog geen logbestanden — logs verschijnen na de eerste start.

edit-open-log-title = Opent dit logboekbestand

edit-open-console = Console openen

edit-open-logs = Open de logmap

edit-open-logs-title = Opent de logmap

edit-open-crash-reports = Crash Rapporten

edit-open-crash-reports-title = Opent de map crashrapporten

edit-settings-title = Instantie Instellingen

edit-settings-desc = On-disk lay-out van deze instantie.

edit-name = Naam instantie

edit-name-desc = De weergavenaam in het raster en het contextpaneel; de map-id blijft ingesteld.

edit-game-folder = Spelmap: { $path}

edit-mods-folder = Mods map: { $path}

edit-icon-title = Instance pictogram

edit-icon-desc = Kies een bundelde launcher icoon, een Twemoji, of een aangepaste afbeelding.

edit-change-icon = Pictogram wijzigen…

edit-export-title = Exporteren

edit-export-desc = Een .zip houdt elk bestand verbatim. A . wpack is een 7z pakket van mods, configs, resource en shader packs — logs, crashrapporten en inheemse pakketten worden overgeslagen.

edit-export-zip = Exporteer .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Waarschuwing (geavanceerde gebruikers)

edit-cleanroom-body = CleanroomMC draait 1.12.2 op moderne Java (21+). Gebruik het NIET tenzij je begrijpt hoe het werkt — het is vatbaar voor crashes en slechts een beperkte subset van Forge mods die het ondersteunen.

edit-future = Hernoeming, lader schakelt over en per instantie java overschrijft land in een latere mijlpaal; gebruik het contextpaneel voor groepen en kopieën.

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.

edit-assist-install = Installeer aanbevolen ToegankelijkheidsMods

edit-assist-installing = Installeren…

edit-assist-installed = Toegankelijkheidsmods geïnstalleerd.

## New instance wizard

wizard-type-releases = Releases

wizard-type-snapshots = Momentopnamen

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Experimenten

wizard-loader-none = geen

wizard-choose-icon = Kies een exemplaar icoon

wizard-change = Veranderen

wizard-icon = Pictogram

wizard-instance-name-version = Instantienaam ({ $version})

wizard-instance-name = Naam instantie

wizard-group = Groeperen

wizard-no-group = Geen groep

wizard-loading-versions = Versielijst laden…

wizard-retry = Opnieuw

wizard-type-release = Vrijgeven

wizard-type-snapshot = Snapshot

wizard-type-beta = Bèta

wizard-type-alpha = Transparantie

wizard-type-experiment = Experimenteer

wizard-version = Versie

wizard-released = Uitgebracht

wizard-type = Type

wizard-latest = nieuwste

wizard-no-versions = Er zijn geen versies die met dit filter overeenkomen.

wizard-search = Zoek versies…

wizard-shown = { $count } wordt weergegeven

wizard-types = Typen

wizard-mod-loader = Mod loader

wizard-unsupported = Deze mod loader wordt nog niet ondersteund.

wizard-no-loader = Er is geen mod loader geselecteerd.

wizard-horizon-note = Native Rust engine: lanceert vanilla werelden zonder Java, met behulp van de geverifieerde assetwinkel. Het pad naar de horizon instellen in instellingen > Horizon motor voor de eerste start.

wizard-cleanroom-title = Waarschuwing (geavanceerde gebruikers)

wizard-cleanroom-body = CleanroomMC draait 1.12.2 op moderne Java (21+). Gebruik het NIET tenzij je begrijpt hoe het werkt — het is vatbaar voor crashes en slechts een beperkte subset van Forge mods die het ondersteunen.

wizard-cleanroom-version = Schoonmaakkamer draait alleen op Minecraft 1.12.2 — selecteer die versie om door te gaan.

wizard-legacy-warning = Oudere Fabriek doelen op Minecraft { $version } en ouder; nieuwere versies zouden gewone stof moeten gebruiken.

wizard-legacy-recommended = Minecraft { $version } voordateert van moderne Fabriek — Legacy Fabric is de aanbevolen lader.

wizard-blind-notice = Blindmodus waarschuwing: Vanilla Minecraft's ingebouwde Narrator heeft geen 3D wereld navigatie en blok-inspectie. Het is raadzaam om Fabriek of Quilt met Minecraft toegang te selecteren.

wizard-a11y-mods = Toegankelijkheid mods

wizard-a11y-installed = Direct geïnstalleerd nadat de instance is gemaakt.

wizard-a11y-qfapi = Afhankelijkheden oplossen via QFAPI.

wizard-loader-version = Lader versie

wizard-loading-builds = Builds worden geladen…

wizard-build-placeholder = versie (leeg = laatste stabiel)

wizard-build-unavailable = Bouw lijst niet beschikbaar — typ een versie.

wizard-latest-stable = Laatste stabiel

wizard-unstable = (onstabiel)

wizard-help = Hulp

wizard-help-title = Opent het project README

wizard-selected = Minecraft { $version } geselecteerd

wizard-pick = Kies een versie om door te gaan

wizard-create-title = Maak een instance

wizard-creating = … maken

wizard-warning-icon = Instantie aangemaakt, maar het pictogram kon niet worden toegepast: { $error}

wizard-warning-group = Instantie aangemaakt, maar de groep kon niet worden ingesteld: { $error}

wizard-warning-group-append = De groep kon niet worden ingesteld: { $error}

wizard-warning-mod = Instance aangemaakt, maar { $mod } kon niet worden geïnstalleerd: { $error}

wizard-warning-mod-append = { $mod } kon niet worden geïnstalleerd: { $error}

wizard-platforms-aria = Instantie bronnen

wizard-custom = Aangepaste

wizard-import = Importeren

wizard-import-title = Importeer een exemplarisch archief

wizard-import-filter = Instance archieven

wizard-import-note = Controleer een Gevangenis/MultiMC of CurseForge .zip, of een .mrpack / .twpack, en kies daarna de instantienaam en groep.

wizard-import-url = Archief pad of URL

wizard-import-inspect = Inspecteren

wizard-import-inspecting = … bekijken

wizard-import-browse = Bekijk…

wizard-import-source-required = Kies eerst een archief of plak een URL

wizard-import-preview-hint = Controleer een archief om zijn formaat, Minecraft-versie en mod loader te bekijken.

wizard-import-format-prism = Prisma / MultiMC

wizard-import-format-curseforge = CurseSmeed

wizard-import-format-modrinth = Modrint

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Stof

wizard-import-loader-quilt = Kilt

wizard-import-loader-forge = Smederij

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Oude stof

wizard-import-loader-cleanroom = Schoonkamer

wizard-import-loader-horizon = horizon

wizard-import-entries = { $count } bestanden

wizard-import-overrides = { $count } overschrijvingen

wizard-import-missing-title = Mods waarvoor een handmatige download nodig is

wizard-import-missing-hint = Geen CurseForge API-sleutel geconfigureerd, of de auteur blokkeert downloads van derden. Open elk project in je browser en plaats de Jars in de map mods van het instantie.

wizard-import-open-mod = Open project { $id}

wizard-import-required = verplicht

wizard-import-success = “{ $name }” geïmporteerd.

wizard-import-missing-status = { $count } mod(s) hebben nog steeds een handmatige download nodig.

wizard-import-finish = Beëindigen

wizard-import-install = Importeer instantie

wizard-import-installing = … importeren

wizard-coming-soon = Binnenkort beschikbaar

wizard-soon = Binnenkort

wizard-refresh = Vernieuwen

wizard-refresh-versions-title = Herlaad de Minecraft-versielijst

wizard-refresh-loaders-title = Herlaad de mod lader builds

wizard-loader-none-label = geen

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horizon (Rust)

wizard-unsupported-short = niet-ondersteund

assist-minecraft-access-hint = Core: schermlezer & 3D ruimtelijke navigatie

assist-sound-physics-hint = Optioneel: ruimtelijke akoestiek & richtingsechoes

assist-echosight-hint = Directionele geluidsradar & prioritaire ondertitelingen

assist-subtitles-hint = In-world directionele ondertitelingsmarkers

assist-visible-sound-hint = In-world blok/entiteit geluid hoogtepunten

assist-soundsight-hint = Visuele dreigingsring & verbeterde ondertiteling

## Modrinth browser

modrinth-title = Blader & Download Mods

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Categoriechar@@0n

modrinth-sort = Sorteren

modrinth-sort-relevance = Relevantie

modrinth-sort-downloads = Meest gedownload

modrinth-sort-updated = Onlangs bijgewerkt

modrinth-sort-newest = Nieuwste

modrinth-search = Zoek Modrinth mods…

browser-search-modrinth-mod = Zoek Modrinth mods…

browser-search-modrinth-resourcepack = Zoek in Modrinth bronpakketten…

browser-search-modrinth-shader = Zoek Modrinth shaders…

browser-search-curseforge-mod = Zoek naar CurseForge-mods…

browser-search-curseforge-resourcepack = Zoek naar resource packs op CurseForge…

browser-search-curseforge-shader = Zoek naar shaders op CurseForge…

modrinth-searching = Modrint zoeken…

modrinth-type-to-search = Typ om te zoeken.

modrinth-no-results = Geen mods voor MC { $version }{ $loader } match "{ $query}".

modrinth-installed = geïnstalleerd

modrinth-queued = in wachtrij

modrinth-by = door { $author } · { $downloads } downloads

modrinth-by-author = door { $author}

modrinth-download-count = { $downloads } downloads

modrinth-unknown-author = Onbekend

modrinth-select = Selecteer een mod om deze te inspecteren.

modrinth-version = Versie

modrinth-loading-versions = Versies laden…

modrinth-latest = Laatste ({ $version})

modrinth-latest-compatible = Meest recente compatible

modrinth-no-mods = Geen mods geselecteerd

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } selected

modrinth-clear = Verwijderen

modrinth-review = Review en bevestig…

modrinth-review-title = Fasen elke mod in de wachtrij plus de vereiste afhankelijkheden voor bevestiging

modrinth-filters = Filters

modrinth-selected-version = Geselecteerde versie

modrinth-select-for-download = Selecteer voor download

modrinth-remove-from-queue = Verwijderen uit wachtrij

curseforge-key-required = CurseForge zoeken heeft uw persoonlijke API-sleutel nodig.

curseforge-key-hint = Voeg het toe in Instellingen → API Keys, of installeer mods handmatig: download het .jar in uw browser, en gebruik daarna Toevoegen in het tabblad Mods.

curseforge-install = Installeren

curseforge-installed = { $name } is geïnstalleerd.

curseforge-imported = { $name } is geïmporteerd in de map mods.

curseforge-blocked = Geblokkeerde download

curseforge-fallback-title = Handmatige download vereist

curseforge-fallback-desc = { $name } is geblokkeerd voor directe distributie, zodat de launcher deze niet kan downloaden. Open het in je browser om te downloaden, en importeer dan de gedownloade .jar.

curseforge-open-browser = Open in browser

curseforge-import-jar = Gedownloade .jar… importeren

modrinth-category-optimization = Optimalisatie

modrinth-category-utility = Hulpprogramma's

modrinth-category-library = Bibliotheek

modrinth-category-worldgen = Wereld generatie

modrinth-category-accessibility = Toegankelijkheid

modrinth-category-technology = Technologie

modrinth-category-adventure = Avontuur

modrinth-category-decoration = Decoratie

modrinth-category-mobs = Monsters

modrinth-category-equipment = Uitrusting

modrinth-category-food = Voedsel

modrinth-category-storage = Opslagruimte

modrinth-category-transportation = Vervoer

modrinth-category-game-mechanics = Spel mechanica

## Mod download review

review-title = Download bevestigen

review-desc = Je staat op het punt om de volgende mods te downloaden — alleen rijen met een controle worden gedownload.

review-resolving = Mods en hun afhankelijkheden… oplossen

review-mod = Mod

review-version = Versie

review-file = Bestand

review-source = Bron

review-size = Grootte

review-required-by = vereist door { $mods}

review-already-installed = reeds geïnstalleerd

review-selection = je selectie

review-advisory = Overgeslagen: { $note}

review-empty = De wachtrij is leeg.

review-downloading =
    { $count } { $count ->
        [one] bestand
       *[other] bestanden
    }…

review-will-download = { $selected } van { $total } rijen wordt gedownload

review-back = Achterzijde

review-confirm = Bevestigen & downloaden

review-confirm-button = … downloaden

review-confirm-title = Download elk gecontroleerd bestand (SHA-1 geverifieerd) naar de map van de mod van deze instantie

review-downloaded =
    Gedownloade { $count } { $count ->
        [one] mod bestand
       *[other] mod bestanden
    }.

review-download-failed = Download mislukt: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Leespakket…

install-instance-name = Naam instantie

install-busy = Installeren…

install-confirm = Install Modpack

install-title-attr = Zet de downloads en overschrijvingen van het pakket naar een nieuwe instantie

install-files = { $count } bestanden

install-downloaded-title = { $downloads } gedownload, { $overrides } overschrijvingen uitgepakt

install-vanilla = Vanilla

install-latest-stable = (nieuwste stabiel)

twpack-title = Import .twpack

twpack-reading = Leespakket…

twpack-desc = Het pakket stuurt mods, configuraties, bronpakketten en shader pakketten — nooit logs, crashrapporten of niet-instellingen. Elk archief pad wordt gevalideerd voordat het wordt geëxtraheerd.

twpack-import-busy = … importeren

twpack-import = Import .twpack

twpack-import-title = Valideert elk archiefpad en extraheert vervolgens in een nieuwe instantie

twpack-entries = { $count } invoergegevens

## Icon picker

icons-title = Instance pictogram

icons-close = Afsluiten

icons-close-aria = Sluit pictogram kiezer

icons-sources-aria = Pictogram bronnen

icons-tab-prism = Prisma / Freesm

icons-tab-legacy = Klassiek (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Aangepaste afbeelding…

icons-choose-aria = Kies een exemplaar icoon

icons-custom-desc = Kies een PNG, JPG, SVG, WEBP of ICO van schijf. Het bestand wordt gekopieerd naar de instantie directory, zodat de instantie zichzelf bevat.

icons-copying = … kopiëren

icons-choose-file = Kies het bestand…

## Accent picker

accent-builtin = ingebouwd

accent-preset-title = { $name } accent

accent-preset-aria = { $name } accentkleur

accent-custom = Aangepaste accentkleur

accent-hex = Accent hex waarde

accent-invalid = ongeldige hex

accent-live = live voorbeeld

## 3D skin viewer

skin-3d-unavailable = 3D voorbeeld niet beschikbaar

skin-outer-toggle = De buitenste hoes/jasje aan/uit

skin-outer = Buitenlaag: { $state}

## Servers

servers-title = Servers & P2P

servers-new = Nieuwe Server

servers-scanning = Scanservers…

servers-empty-title = Nog geen lokale servers

servers-empty-body = Maak er een met de wizard - Vanilla, Papier, Stof of de Rust-native PumpkinMC.

server-state-running = Lopend

server-state-starting = Starten

server-state-stopping = Stoppen

server-state-stopped = Gestopt

server-connect = Minekube Connect

server-tunnel-active = Tunnel actief

server-waiting-endpoint = Wachten op eindpunt…

server-offline = Offline

server-copy-share = Kopieer link naar delen

server-start-tunnel = Start om de tunnel te activeren

server-reinstall-connect = (Her)installeer Connect plugin

server-offline-notice = Offline Server Notitie: Met online-mode=false, kan iedereen verbinden met een gebruikersnaam of spoof beheerder UUIDs.

server-install-authme = Installeren AuthMeReloaded (aanbevolen voor Offline Servers)

server-graceful-stop = Goede halte

server-start = Beginnen

server-restart = Herstarten

server-open-folder = Map openen

server-edit-properties = Eigenschappen bewerken

server-delete = Verwijderen

server-no-output = Nog geen uitvoer - start de server.

server-console-running = console commando…

server-console-stopped = start de server eerst

server-props-aria = Servereigenschappen bewerken

server-props-title = server.properties — { $id}

server-props-saved = Eigenschappen opgeslagen - herstart de server om toe te passen.

server-action-failed = Server actie mislukt

server-save-failed = Opslaan mislukt

server-authme-installed = AuthMeReloaded geïnstalleerd op plugins/.

server-connect-installed = Minekube Connect plugin geïnstalleerd op plugins/.

server-share-copied = Deel adres gekopieerd - stuur het naar je vrienden!

server-share-copy-failed = Kopiëren mislukt - selecteer het adres handmatig.

server-delete-title = Server verwijderen?

server-delete-message = Dit verwijdert de server map en elk bestand erin.

server-created = Server { $name } aangemaakt.

server-orphaned-badge = Versierd (actief)

server-kill-orphaned = Vermoord proces

server-connect-status-disabled = Uitgeschakeld

server-connect-instructions = Vrienden verbinden via het gedeelde adres terwijl de server draait - geen poort forwarding. Het adres ziet eruit als jouwnaam.connect.minekube.net.

server-connect-enable = Connectie inschakelen

server-connect-disable = Verbinden uitschakelen

server-connect-install = Installeer Plugin

server-connect-remove = Connect verwijderen

server-connect-enabled-toast = Minekube Connect ingeschakeld - de plugin installeert bij de volgende server.

server-connect-disabled-toast = Minekube Connect uitgeschakeld.

server-connect-removed = Minekube Connect plugin verwijderd.
# server control panel

servers-manage = Beheren

server-tab-console = Console

server-tab-files = Bestanden

server-tab-properties = Eigenschappen

server-tab-startup = Startup

server-tab-backups = Back-ups

server-tab-network = Netwerk

server-metric-cpu = CPU

server-metric-memory = Geheugen

server-metric-disk = Schijf

server-metric-uptime = Actief

server-metric-state = Provincie

server-metric-disk-hint = Totale grootte van de server map.

server-address-label = Server Adres

server-address-copied = Serveradres gekopieerd.

server-copy-address = Serveradres kopiëren

server-props-native-hint = Oorspronkelijke servers behouden hun poort in Pumpkin.toml - alleen server-port wordt hier toegepast.

server-startup-preview = Opstart opdracht

server-startup-memory-min = Min geheugen (MiB)

server-startup-memory-max = Max geheugen (MiB)

server-startup-port = Poort

server-startup-jvm-flags = Aangepaste JVM vlaggen

server-startup-jvm-hint = Ruimte-gescheiden; ingevoegd voor het geheugen markeren.

server-startup-java = Java runtime

server-startup-java-hint = Lege selectie van de beste auto-gedetecteerde runtime voor de serverversie.

server-startup-eula = Accepteer de gebruikersovereenkomst automatisch

server-startup-eula-hint = Schrijft eula=waar bij het opstarten, je blijft in afwachting van het bewerken van eula.txt.

server-startup-running-block = Stop de server voordat u de start wijzigt.

server-startup-saved = Opstarten opgeslagen - toegepast bij de volgende opstart.

server-files-name = naam

server-files-size = Grootte

server-files-modified = Gewijzigd

server-files-new-folder = Folder toevoegen

server-files-folder-name = Folder Name

server-files-folder-created = Map aangemaakt.

server-files-upload = Bestanden uploaden

server-files-uploaded = { $count } bestand(en) geüpload.

server-files-archive = Archief geselecteerd

server-files-archived = Gearchiveerd op { $name}

server-files-delete-selected = Geselecteerde verwijderen

server-files-delete-confirm = { $count } geselecteerde invoer verwijderen?

server-files-deleted = { $count } item(s) verwijderd.

server-files-not-editable = Alleen tekstconfiguraties kunnen hier worden bewerkt — gebruik Open Map voor andere bestanden.

server-files-empty = Deze map is leeg.

server-files-editor-title = Tekst editor

server-files-unsaved = Niet-opgeslagen wijzigingen

server-files-discard = Weggooien

server-files-saved = Bestand opgeslagen.

server-backups-desc = Back-ups van zip naar de wereld en identiteit configuraties in de backups map van de server.

server-backups-create = Reservekopie maken

server-backups-created = Aangemaakt

server-backups-created-toast = Backup aangemaakt.

server-backups-empty = Nog geen back-ups.

server-backups-restore = Back-up terugzetten?

server-backups-restore-confirm = { $name } over de huidige serverbestanden terugzetten?

server-backups-restored = Back-up teruggezet — herstart de server om toe te passen.

server-backups-delete-confirm = { $name } verwijderen?

server-network-connect-desc = Minekube Connect geeft deze server een openbaar deeladres. Inschakelen in de aanmaak wizard.

## New server wizard

newserver-title = Nieuwe Server

newserver-aria = Nieuwe server

newserver-step1 = Kies de server software.

newserver-checking = Controleren van beschikbare versies…

newserver-cpu = Host CPU-doel: { $target } - inheemse versies worden ermee vergeleken ({ $label}).

newserver-step2 = Kies de versie voor { $software}.

newserver-fetching = Versies… ophalen

newserver-step3 = Naam, poort en geheugen.

newserver-name = Server naam

newserver-name-placeholder = Mijn Server

newserver-port = Poort

newserver-memory = Geheugen: { $min }-{ $max } MiB

newserver-max-below-min = Max geheugen is onder min - de vlag wordt overgeslagen.

newserver-step4 = Wie kan de server bereiken?

newserver-local = Enkel lokaal

newserver-local-desc = LAN en localhost - geen tunnel.

newserver-connect = Schakel Minekube Connect Tunnel in

newserver-connect-desc = Vrienden verbinden via het internet zonder poort doorsturen (connect.minekube.com).

newserver-offline = Offline-modus (online-modus=false)

newserver-offline-desc = Toestaan gescheurde / externe clients. TwilightMC beveelt AuthMeReloaded aan voor deze servers.

newserver-offline-warning = Offline Server Kennisgeving: Met online-mode=false, kan iedereen verbinden met een gebruikersnaam of spoed van beheerder UUIDs. U kunt 1-klik op installeren AuthMeReloaded van de server kaart achteraf.

newserver-create = Maak Server

newserver-creating = … maken

newserver-next-networking = Volgende: netwerken

newserver-next = Volgende

newserver-back = Achterzijde

software-paper-note = Hoge prestaties Bukkit server

software-purpur-note = Papieren vork, maximale configureerbaarheid

software-vanilla-note = Officiële Mojang server

software-fabric-note = Lichtgewicht mod lader

software-pumpkin-note = Multithreaded native server

software-velocity-note = Moderne proxy (geen wereld)

software-forge-note = Mod Lader - auto-installer

software-neoforge-note = Mod loader, auto-installer

software-steel-note = Oorspronkelijke server, automatisch downloaden

## BareBones gate

barebones-title = Sjabloon voor zones vereist

barebones-aria = Sjabloon voor zones vereist

barebones-message = CleanroomMC vereist de BareBones Template (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) om 1.12.2 veilig op te starten.

barebones-install = Installeer de core mods van Modrinth - geen sleutel nodig

barebones-install-note = Fugue, MixinBooter, ConfigAnytime voor 1.12.2 (forge)

barebones-import = Importeer het gedownloade .zip-…

barebones-import-note = CurseForge pack zip (manifest.json + overrides/)

barebones-open = Open BareBones Template op CurseForge

barebones-open-note = Download de zip daar, importeer deze dan hierboven

barebones-scalar = Scalar Legacy is CurseForge-slecht: de 1-klik installatie dekt de andere drie en de poort passes zonder.

barebones-close = Afsluiten

barebones-launch = Start 1.12.2

barebones-installed =
    { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy is CurseForge-only en is overgeslagen — de poort is tevreden zonder deze. Importeer de volledige BareBones zip als u dat ook wilt.

barebones-imported =
    Geïmporteerde { $name } { $version }: { $count } { $count ->
        [one] override file
       *[other] override files
    }.

barebones-skipped =
    { $count } { $count ->
        [one] vermelde mod bestand is
       *[other] weergegeven mod bestanden zijn
    } niet gedownload — voeg een CurseForge API sleutel toe in Instellingen > API Keys om ze automatisch op te halen.

barebones-import-filter = CurseForge modpack

barebones-import-title = Importeer een CurseForge modpack zip

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Sleep een .mrpack of .twpack hiernaartoe

install-modpack-or-paste = of plak het pad / URL hieronder

install-modpack-placeholder = C:\downloads\pack.mrpack: https://modrinth.com/…

install-modpack-installing = Installeren…

install-modpack-install = Installeer .mrpack

delete-title = Server verwijderen

delete-body = { $name } en al zijn spelbestanden verwijderen?

delete-move-trash = Naar prullenbak verplaatsen

delete-move-trash-title = Verplaatst de map naar .twilight-prullenbak naast de hoofdmap

delete-permanently = Permanent verwijderen

delete-permanently-title = Verwijdert deze instantiesmap permanent

prompt-rename-title = Hernoem exemplaar

prompt-rename-message = Kies een nieuwe weergavenaam voor { $name}.

prompt-rename-placeholder = Naam instantie

prompt-rename-confirm = Hernoem

dialog-export-instance = Server exporteren

dialog-export-twpack = Server exporteren als .twpack

dialog-export-zip = Server exporteren als .zip

filter-zip-archive = Zip archief

filter-twilight-pack = Schemering pakket

filter-images = Afbeeldingen

filter-mods = Aanpassingen

edit-add-mods-title = Mods toevoegen

dev-warning-banner = Niet-ondersteunde / Developer Modus: Niet-ondertekende developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 en --developer-single-player worden niet ondersteund en kunnen beschadigde werelden of breken met op.

dev-copy-command-unredacted = Kopieer onredacte Launch Commando (bevat tokens)

dev-copied-command-unredacted = Onredact lanceringscommando gekopieerd - houd het privé.

dev-unredacted-warning = Dit commando bevat live sessie-tokens. Kopieer het alleen voor lokale debugging en deel het nooit.

dev-provenance = Verkomst

settings-dev-horizon = Horizon ontwikkelaarsvlaggen

settings-dev-horizon-desc = Deze vlaggen hebben alleen effect op Horizon (native Rust) lanceringen en zijn alleen geïnjecteerd wanneer de ontwikkelaarsmodus is ingeschakeld.

settings-dev-horizon-offline = Stel HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 in (build-van-bron / niet-ondertekend)

settings-dev-horizon-single-player = Voltooi --ontwikkelaar-enkelvoudige speler

settings-dev-horizon-allow-unsigned = Niet-ondertekende of lokale build-from-source Horizon binaries toestaan

settings-dev-rss = Launcher-proces RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Laatste start fases

settings-dev-phase-preflight = Preflight

settings-dev-phase-assets = Activa

settings-dev-phase-natives = Inheemse Inheemse

settings-dev-phase-spawn = Spawn

settings-dev-phase-total = Totaal

settings-dev-ms = { $value } ms

settings-dev-no-launch = Nog geen lancering gemeten.

settings-dev-history = Ontwikkelaar start geschiedenis

settings-dev-history-desc = Begrensingslogboek voor lanceringen gemaakt in de ontwikkelaarsmodus.

settings-dev-history-clear = Geschiedenis verwijderen

settings-dev-history-clear-confirm = Alle opgenomen ontwikkelaarstarters wissen?

settings-dev-history-cleared = Ontwikkelaar start geschiedenis gewist.

settings-dev-history-empty = Er is geen ontwikkelaar start geregistreerd.

settings-dev-history-flags = Vlaggen

settings-dev-config-redacted = Gevoelige sleutels en tokens worden automatisch gewijzigd.

dev-mode-tap-hint = Tik nog een paar keer op { $remaining } om de ontwikkelaarsmodus te ontgrendelen.

dev-mode-disabled = Ontwikkelaarsmodus uitgeschakeld.

dev-mode-active = Ontwikkelaar Modus

dev-mode-badge = Ontwikkelaar

settings-dev-master = App Developer Mode inschakelen

settings-dev-master-desc = Master switch voor de diagnostiek, foutopsporing en herkomst van ontwikkelaarshouder. Zet het uit om elke ontwikkelaarshulpfunctie onmiddellijk uit te schakelen.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Workspace v{ $version}

about-host = Host { $os } / { $arch}

about-updates-title = Bijwerken

about-updates-desc = Updates zijn altijd jouw keuze: TwilightMC polt nooit een server op de achtergrond of installeert iets zonder je klik.

about-updates-deferred = Een handmatige, channel-bewuste "Controleren op updates" knop is op de pre-Beta roadmap. Voor die tijd gebruikt u de releases pagina om labels en checkups te bekijken.

about-update-channel = Kanaal bijwerken

about-update-check = Controleren op updates

about-update-checking = Checking GitHub Releases…

about-update-current = Huidige versie: { $version}

about-update-latest = Laatste op { $channel }: { $tag}

about-update-newer = Er is een nieuwere versie beschikbaar.

about-update-current-ok = Je bent up to date in dit kanaal.

about-update-open = Open Release Pagina

about-update-notes = Release notities

about-update-error = Updatecontrole mislukt: { $error}

about-update-checksums = Controleer checksums.sha256 voordat u een gedownloade versie uitvoert.

about-channels-title = Kanaal overzicht

about-channel-stable = Stabiel

about-channel-stable-desc = Volledig ondersteunde releases; bug fixes land alleen op de nieuwste Stable minor.

about-channel-star = Ster (Beta)

about-channel-star-desc = Functie complete bevriezing van de bèta-branch; alleen bugfixes en pooieren land daar.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Snel voorbeeld builds; formaten en markeringen kunnen veranderen tussen versies.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Rolbouw vanaf het hoofd; niet op elke push; nooit patched.

about-ecosystem-title = ecosysteem & ondersteuning

about-link-issues = Meld een bug

about-link-crowdin = Crowdin vertalingen

about-link-cas = twilight-cas op crates.io

about-link-discord = Discord gemeenschap

about-support-title = Vrijwillige ondersteuning

about-support-desc = TwilightMC is gratis, advertentievrij en telemetrisch: cosmetica worden nooit verkocht. Ko-fi bijdragen zijn vrijwillig en gaan naar toekomstige code-ondertekeningskosten.

about-security-title = Beveiliging & licentie

about-security-desc = Binaries zijn vrijgegeven. Controleer downloads tegen checksums.sha256 en reproduceer ze van de openbare GitHub acties workflows voordat ze worden uitgevoerd.

about-license-desc = Multi-tier licenties: utility crates (inclusief twilight-cas) zijn Apache-2.0; de launcher en app crates zijn AGPL-3.0-of-later.

about-credits-desc = Credits: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin en Twitter Twemoji (CC-BY 4.0); met dank aan cheryy_on_top en mimoji voor de Blind/Deaf toegankelijkheidsinspiratie.

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Java automatisch downloaden

settings-java-autodownload-desc = Download een geverifieerde JDK/JRE van officiële leveranciers naar de geconfigureerde Java Runtimes map. Gepubliceerde checksums zijn geverifieerd voordat extractie.

java-download-major = Java versie

java-download-action = Downloaden & installeren

java-download-working = Java { $major } aan het downloaden.

java-download-done = Java { $major }: { $path } geïnstalleerd

java-download-error = Download mislukt: { $error}

## Launcher Home

settings-crash-title = Anonieme crashrapporten

settings-crash-desc = Standaard wordt er niets verzameld of verzonden op de achtergrond. Een crash opent een voorvertoning van het redacte rapport en je beslist het te kopiëren, openen of versturen.

settings-crash-enabled = Zet crashrapporten previews aan

settings-crash-prompt = Vraag voor het verzenden van een crashrapport

settings-crash-endpoint = Rapporteer eindpunt

settings-crash-endpoint-hint = Optioneel HTTPS-eindpunt gebruikt door de verzendknop.

settings-crash-saved = Crashrapporten instellingen opgeslagen.

crash-title = Crashrapport (geanonimiseerd)

crash-warning = Controleer elke regel hieronder. Niets wordt verzonden tenzij u op Verzenden klikt.

crash-no-endpoint = Geen eindpunt geconfigureerd — kopieer het rapport of open in plaats daarvan een probleem.

crash-disable = Niet meer vragen

crash-copy = Rapport kopiëren

crash-copied = Gekopieerd naar klembord.

crash-issues = Open issue tracker

crash-send = Rapport verzenden

## Developer debug protocol

crash-sending = … verzenden

crash-sent = Rapport verzonden.

crash-error = Verzenden mislukt: { $error}

crash-close = Afsluiten

header-back-home = Terug naar startpagina

nav-back-home-title = Terug naar home

client-oneclient-attribution = Community modpack door Polyfrost • Opgepakt via Modrinth

client-oneclient-attribution-polyfrost = Gemeenschap modpack door Polyfrost • Opgepakt van Polyfrost CDN

client-oneclient-mc-version = Minecraft versie

client-oneclient-fetching = OneClient versies… ophalen

client-oneclient-fetching-detail = Lees de ondertekende catalogus van Modrinth

client-oneclient-refresh = Vernieuw OneClient catalogus

client-oneclient-empty = Er zijn momenteel geen OneClient versies beschikbaar.

client-oneclient-install = Installeren en starten

client-oneclient-installing = Installeren…

client-oneclient-update = Bijwerken & starten

client-oneclient-installed = { $name } is geïnstalleerd

client-twilightmc-client-title = TwilightMC Client Modpack

client-twilightmc-client-desc = Officiële vanilla+ optimalisatie & HUD suite

client-twilightmc-client-coming-soon = Binnenkort beschikbaar

## Accounts

settings-wallpaper = Achtergrond

settings-wallpaper-desc = Toon een achtergrond achter de launcher: kies een gebundelde scène of gebruik je eigen afbeelding.

settings-wallpaper-none = Geen achtergrond

settings-wallpaper-custom = Aangepaste afbeelding

settings-wallpaper-choose-image = Afbeelding kiezen

settings-wallpaper-remove = Achtergrond verwijderen

settings-wallpaper-dim = Overlay sterkte

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Schemering

settings-wallpaper-preset-ocean = Oceaan

settings-wallpaper-preset-forest = Bos

settings-emoji-pack = Emoji pakket

settings-emoji-pack-desc = De bestanden gebruikt voor emoji in de launcher. Ontbrekende gletjes vallen terug op Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter artwork · de standaard

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google artwork · platte kleur

emoji-pack-fluent-3d = Vloeiend 3D

emoji-pack-hint-fluent-3d = Microsoft artwork · glanzend 3D

emoji-pack-fluent-color = Vloeistof kleur

emoji-pack-hint-fluent-color = Microsoft artwork · platte kleur

emoji-pack-fluent-flat = Fluent vlak

emoji-pack-hint-fluent-flat = Microsoft artwork · nauwelijks plat

emoji-pack-fluent-high-contrast = Vloeiend hoog contrast

emoji-pack-hint-fluent-high-contrast = Microsoft artwork · vet contrast

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Junces: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Kopieën: { $count}

server-tab-overview = Overzicht.

server-tab-analytics = Analyses

server-tab-filesystem = Bestandssysteem

server-tab-snapshots = Momentopnamen

server-tab-schedules = Schema's

server-tab-resources = Hulpmiddelen

server-tab-settings = Instellingen

server-tab-activity = Activiteit

server-overview-loader = Lader

server-overview-software = Software

server-overview-version = Versie

server-overview-java = Java runtime

server-overview-java-auto = Automatisch-gedetecteerd

server-overview-port = Poort

server-overview-disk-of = van { $total}

server-overview-recent = Laatste activiteit

server-overview-no-activity = Nog geen activiteit opgenomen.

server-analytics-desc = Live samples terwijl de server loopt; geschiedenis wordt bewaard voor deze sessie.

server-analytics-cpu = CPU

server-analytics-memory = Geheugen (MiB)

server-analytics-disk = Schijf

server-analytics-uptime = Actief

server-analytics-samples = { $count } voorbeelden

server-analytics-avg = gem

server-analytics-peak = piek

server-analytics-session = sessie

server-analytics-empty-title = Nog geen voorbeelden

server-analytics-empty = Start de server om live CPU, geheugen, schijf en uptime monsters te verzamelen.

server-snapshots-desc = Lichtgewicht 'snapshots/' point-in-time snapshots (versie, grootte, tijdstempel, diff); in vergelijking met 'backups/' (`.

server-snapshots-create = Momentopname maken

server-snapshots-created-toast = Snapshot gemaakt.

server-snapshots-empty = Nog geen snapshots.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = { $name } over de huidige serverbestanden terugzetten?

server-snapshots-restored = Snapshot hersteld - herstart de server om toe te passen.

server-snapshots-delete-confirm = { $name } verwijderen?

server-schedules-desc = Terugkerende taken die door de launcher worden uitgevoerd terwijl de server actief is.

server-schedules-add = Schema toevoegen

server-schedules-empty = Nog geen schema's.

server-schedules-action = actie

server-schedules-command = Console opdracht verzenden

server-schedules-snapshot = Maak momentopname

server-schedules-restart = Server herstarten

server-schedules-command-label = Console opdracht

server-schedules-interval = Elke (seconden)

server-schedules-interval-hint = Minimaal 10 seconden.

server-schedules-enabled = Ingeschakeld

server-schedules-run-now = Nu uitvoeren

server-schedules-executed = Schedule uitgevoerd.

server-schedules-created = Planning toegevoegd.

server-schedules-deleted = Schema verwijderd.

server-schedules-needs-command = Voer de console-opdracht om te verzenden in.

server-schedules-never = Nooit

server-schedules-on = op

server-schedules-off = UIT

server-schedules-toggle = Dit schema in-/uitschakelen

server-schedules-delete-confirm = Verwijder het { $action } schema?

server-schedules-col-action = actie

server-schedules-col-interval = Interval

server-schedules-col-last = Laatst uitgevoerd

server-schedules-col-state = Provincie

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Schedules vuren alleen terwijl de server draait.

server-resources-desc = Visuele server config en de geïnstalleerde plugins/mods.

server-resources-config = Server configuratie

server-resources-port = Poort

server-resources-max-players = Maximaal aantal spelers

server-resources-motd = MOTD

server-resources-difficulty = Moeilijkheidsgraad

server-resources-gamemode = Spelmodus

server-resources-online-mode = Online modus

server-resources-online-hint = Online modus verwerpt ongeauthenticeerde clients. Het uitschakelen ervan vereist AuthMeReload.

server-resources-saved = Configuratie opgeslagen - herstart de server om toe te passen.

server-resources-content = Plugins & mods

server-resources-content-empty = Geen .jar bestanden geïnstalleerd.

server-resources-content-hint = Schakel een jar aan om hem in of uit te schakelen; importeer echte jars om inhoud toe te voegen.

server-resources-import = .jar importeren

server-resources-imported = { $count } jar(en) geïmporteerd.

server-resources-enabled = Ingeschakeld

server-resources-disabled = Uitgeschakeld

server-resources-folder = Map

server-settings-identity = Server identiteit

server-settings-name = Server naam

server-settings-name-hint = Hernoemen verplaatst de server map — stop eerst de server.

server-settings-rename = Hernoem

server-settings-renamed = Server hernoemd.

server-settings-maintenance = Onderhoud

server-settings-auto-eula = Accepteer de gebruikersovereenkomst automatisch

server-settings-auto-eula-hint = Schrijft eula=waar bij elke start.

server-settings-orphan-none = Geen weesproces.

server-settings-orphan-clean = Opschonen van wezen

server-settings-danger = Gevaarlijke zone

server-settings-delete-hint = Verwijdert de server map en elk bestand erin.

server-activity-desc = Aangehouden audit log van launcher acties voor deze server (laatste 200 items).

server-activity-empty = Nog geen activiteit opgenomen.

server-activity-col-time = Tijd

server-activity-col-event = Gebeurtenis

server-activity-col-detail = Detail

server-activity-refresh = Vernieuwen

server-activity-started = Server gestart

server-activity-stopped = Server gestopt

server-activity-killed = Server beëindigd

server-activity-orphan_cleaned = Weesse schoongemaakt

server-activity-command = Opdracht verzonden

server-activity-snapshot_created = Momentopname gemaakt

server-activity-snapshot_restored = Snapshot hersteld

server-activity-file_modified = Bestand gewijzigd

server-activity-file_uploaded = Bestand geüpload

server-activity-schedule_executed = Uitgevoerd plannen

server-activity-schedule_failed = Schema is mislukt

server-activity-renamed = Server hernoemd

server-activity-eula = Gebruikersovereenkomst instelling gewijzigd

about-link-tangled = Gekleurde spiegel (alleen-lezen)

about-credits-emoji = Emoji artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) en Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Automatisch downloaden Java...

java-download-vendor = Leverancier

java-download-image-type = Pakket type

nav-home = Startpagina

page-home-title = Startpagina

page-home-subtitle = Je bibliotheek in een oogopslag

home-eyebrow = TwilightMC Launcher

home-welcome = Welkom terug, { $name}

home-welcome-guest = Welkom bij TwilightMC

home-resume-hint = Je laatste sessie: { $name}

home-resume-empty = Kies een instantie om het afspelen te starten

home-resume-title = Start de meest recent gespeelde instantie

home-resume = Laatst Gespeelde Hervatten

home-recent = Spring terug in

home-open-library = Bibliotheek openen

home-play = Afspelen

home-open = Open

home-open-title = Open de map van de instantie

home-never-played = Nooit afgespeeld

home-playtime-minutes = { $count } min gespeeld

home-playtime-hours = { $count } uur gespeeld

home-no-recent = Nog geen recent afgespeelde voorbeelden. Voeg er een uit de bibliotheek toe om aan de slag te gaan.

home-discover = Ontdek op Modrint

home-discover-desc = Populaire gemeenschapsprojecten, op aanvraag opgespoord. Geen advertenties, geen sponsors.

home-filter-mods = Aanpassingen

home-filter-modpacks = Modpacks

home-discover-loading = Projecten laden…

home-discover-offline = Offline — Modrinth kon niet worden bereikt.

home-discover-empty = Niets trending op dit moment.

home-retry = Opnieuw

home-install = Installeren

home-installed = { $name } is geïnstalleerd

home-need-instance = Maak eerst een exemplaar aan, daarna mods installeren vanaf Home.

home-view-project = Bekijken

home-system = Systeem snapshot

home-servers-card = Servers & P2P

home-servers-card-desc = Beheer je servers en peer connecties

home-cas-card = CAS-ruimte opgeslagen

home-cas-card-desc = { $size } in de gedeelde link winkel

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Alleen de ontwikkelaarsmodus. Deze eindpunten stellen de lokale launcher staat bloot - binden aan localhost en vereisen een API-sleutel voordat ze overal worden blootgesteld.

settings-dev-debug-http-plain-warning = Plain HTTP: verkeer is niet versleuteld.

settings-dev-debug-no-auth-warning = Geen API-sleutel ingesteld: elke lokale beller wordt vertrouwd.

settings-dev-debug-http-enabled = Inschakelen HTTP debug eindpunt

settings-dev-debug-protocol-port = Poort

settings-dev-debug-http-tls = TLS gebruiken

settings-dev-debug-http-bind = Standaard gebonden aan 127.0.0.1

settings-dev-debug-mcp-enabled = MCP eindpunt inschakelen

settings-dev-debug-mcp-port = MCP poort

settings-dev-debug-mcp-bind = Standaard gebonden aan 127.0.0.1

settings-dev-debug-require-key = API-sleutel vereisen

settings-dev-debug-no-key = Geen sleutel gegenereerd

settings-dev-debug-generate-key = Sleutel genereren

settings-dev-debug-clear-key = Verwijderen

settings-dev-debug-copy-key = Kopiëren

settings-dev-debug-cert = Certificaat

settings-dev-debug-cert-pending = nog niet gegenereerd

settings-dev-debug-copy-cert = Pad kopiëren

settings-dev-debug-scopes = Lees scopes

settings-dev-debug-copy-mcp = MCP configuratie kopiëren

settings-dev-debug-protocol-refresh = Vernieuwen

settings-dev-debug-protocol-export = Exporteer trace

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Nog geen debug gebeurtenissen vastgelegd.

settings-dev-debug-key-generated = API-sleutel gegenereerd.

settings-dev-debug-copied = Gekopieerd naar klembord.

## Packs

packs-delete-title = Verwijder { $name}

wizard-modrinth-packs = Modpacks voor modulen

wizard-modrinth-search = Zoek Modrinth modpacks…

wizard-technic-packs = Technische Modpacks

wizard-technic-search = Zoek naar Technic-modpacks…

wizard-atlauncher-packs = ATLauncher Modpacks

wizard-atlauncher-search = Zoek naar ATLauncher-modpacks…

wizard-atlauncher-loading = ATLauncher-modpacks laden…

wizard-atlauncher-empty = Er komen geen ATLauncher modpacks overeen met deze zoekopdracht.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Voed het Beest

wizard-ftb-import-only = FTB pakketten zijn alleen geïmporteerd. Download het pakket met de FTB app of van feed-the-beast. om, importeer het archief hier. TwilightMC gebruikt geen FTB API-sleutel.

wizard-ftb-import-action = Importeer een FTB pakket

wizard-pack-version = Versie

wizard-pack-install = Installeren

wizard-pack-installing = Installeren…

settings-services-pastebin = Pastebin Service

settings-services-pastebin-desc = Optionele log / crash upload & share. Type, base URL en token blijven bestaan en lege base URL gebruikt de standaard service.

settings-pastebin-type = Soort service plakken

settings-pastebin-base-url = Basis URL

settings-pastebin-token = API token

settings-pastebin-token-placeholder = optioneel

settings-services-servers = Service servers

settings-metadata-server = Metagegevens server

settings-metadata-server-desc = Aangepaste Meta v1 basisURL; leeg = standaard Mojang/Prism/Freesm fout over keten.

settings-assets-server = Assets Server

settings-fml-libraries-server = Oude FML Libraries Server

settings-fml-libraries-server-desc = Aangepaste Legacy Forge/FML bibliotheken basis URL (Minecraft 1.5.2 en eerder); leeg = standaard.

settings-user-agent = User Agent

settings-use-default = Standaard gebruiken

settings-services-api-keys = API sleutels

settings-msa-client-id = Microsoft Authenticatie (MSA Client ID)

settings-msa-client-id-desc = Aangepaste override; leeg = ingebouwde standaard.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = optionele persoonlijke token

settings-modrinth-token-desc = Optionele persoonlijke token gekoppeld via authorisatie wanneer geconfigureerd; leeg = sleutelloos. Nooit meer getoond na opslaan.

settings-technic-key = Techniek (Technische API / Platform Key)

settings-technic-api-base = Technische API basisURL

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Services opgeslagen.

wizard-curseforge-packs = CurseForge Modpacks

wizard-curseforge-search = Zoek naar modpacks op CurseForge…

wizard-curseforge-keyless = CurseForge heeft een API-sleutel nodig en integratie ingeschakeld. Configureer het in Instellingen -> Diensten-> API Keys -> CurseForge.

wizard-curseforge-manual-fallback = Open in de browser om handmatig te downloaden

worlds-browse-curseforge = Blader door CurseForge Werelden

worlds-curseforge-title = CurseForge Werelden

worlds-curseforge-notice = CurseForge werelden hebben CurseForge ingeschakeld + een API key nodig. Als een wereld is geblokkeerd voor distributie, open deze in uw browser en importeer deze handmatig.

worlds-curseforge-install = Installeren

worlds-curseforge-blocked = Geblokkeerd voor distributie

worlds-curseforge-installed = CurseForge wereld geïnstalleerd.

settings-pastebin-type-custom = Aangepaste

platform-custom = Aangepaste

platform-import = Importeren

platform-atlauncher = ATLauncher

platform-curseforge = CurseSmeed

platform-ftb = FTB

platform-modrinth = Modrint

platform-technic = Techniek

loader-none = geen

loader-neoforge = NeoForge

loader-forge = Smederij

loader-fabric = Stof

loader-quilt = Kilt

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Schoonkamer

loader-legacy-fabric = Oude stof

loader-horizon = Horizon (Rust)

browse-search-worlds-curseforge = Zoek in CurseForge werelden.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Alleen downloadbaar

browse-worlds-no-downloadable = Geen downloadbare werelden gevonden met dit filter.

browse-worlds-searching = CurseForge zoeken.

browse-worlds-files-loading = Laden van wereldbestanden.

browse-worlds-select = Selecteer een wereld om het te inspecteren.

browse-worlds-files-empty = Er zijn geen bestanden weergegeven voor deze wereld.

browse-worlds-file-version = Wereld bestand

browse-worlds-download-install = Download & installeer wereld

browse-worlds-installing = Wereld wordt geïnstalleerd.

browse-worlds-blocked-fallback = Deze wereld is geblokkeerd voor distributie. Open de CurseForge pagina in uw browser om deze handmatig te downloaden.

browse-worlds-open-page = CurseForge pagina openen

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Geblokkeerd voor distributie

download-stage-downloading = Downloaden

download-stage-installing = Installeren

download-stage-resolving = Oplossen

download-stage-extracting = Uitpakken

edit-components-loader-version = Loader versie: { $version}

edit-components-loader-latest = laatste keer stabiel

edit-loader-title = Wijzig mod lader

edit-loader-desc = Werkt de metadata van deze instantie bij. Loader artefacten worden gedownload in het launch; geen bestanden worden nu gekopieerd.

edit-loader-horizon-note = Horizon is een native Rust motor en kan hier niet worden gewisseld.

edit-select-loader = Mod loader

edit-loader-version = Loader versie (leeg = laatste stabiel)

edit-loader-save = Pas lader toe

edit-loader-saving = Toepassen.

edit-loader-saved = Mod lader bijgewerkt.

edit-vanilla-title = Geen mod loader geïnstalleerd

edit-vanilla-desc = Vanilla en Horizon instanties kunnen geen mods uitvoeren. Installeer Fabriek, Quilt, Forge, NeoForge of een andere ondersteunde lader in versie componenten, en kom daarna terug om mods toe te voegen.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Installeer een mod loader voordat u mods downloadt.

edit-show-incompatible = Toon niet-compatibele

edit-sort-enabled = Ingeschakeld

edit-sort-name = naam

edit-sort-version = Versie

edit-sort-size = Grootte

edit-sort-modified = Gewijzigd

edit-mods-no-match = Geen geïnstalleerde mods komen overeen met dit filter.

edit-mod-actions = acties

edit-mod-details = Mod details

edit-mod-enabled = Ingeschakeld

edit-mod-disabled = Uitgeschakeld

edit-mod-description-empty = De metagegevens van deze modus bevatten geen beschrijving.

edit-mod-mc-version = Minecraft

edit-mod-filename = Bestand

edit-mod-incompatible-badge = Incompatibel

edit-mod-incompatible-version = Deze mod is niet gemaakt voor Minecraft { $version}.

edit-select-mod-hint = Selecteer een mod om de metadata ervan te inspecteren en deze in te schakelen, uitschakelen of verwijderen.

edit-view-configs = Bekijk configuraties

edit-view-configs-title = Opent de instantie configuratie map

mod-show-incompatible = Toon niet-compatibele

mod-incompatible = Incompatibel

mod-incompatible-title = Incompatibele versie

mod-incompatible-confirm = Deze versie komt niet overeen met de versie van Minecraft of loader. Toch installeren?

mod-install-anyway = Toch installeren
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Sommige mods kunnen niet automatisch worden gedownload

curse-blocked-explain = Deze CurseForge mods zijn geblokkeerd voor de distributie van derden of kunnen niet worden opgelost. Download ze in uw browser, en installeert TwilightMC die overeenkomen met jars automatisch in minecraft/mods

curse-blocked-mod-name = Mod

curse-blocked-open = Open

curse-blocked-open-all = Alles openen

curse-blocked-downloads-watcher = Bekijkt uw Downloads map voor overeenkomende .jar bestanden

curse-blocked-watching = Downloads bekijken

curse-blocked-installed = Geinstalleerd

curse-blocked-still-missing = Nog steeds ontbreekt

curse-blocked-exact-url = Exacte download URL
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Beveiligingsgegevens per Modgrade

modgrade-view-page = Bekijk op Modgrade

modgrade-confirmed-malware = Bevestigde malware

modgrade-warning = Beveiliging waarschuwing

modgrade-blocked-download = Download geblokkeerd: malware bevestigd op dit platform

modgrade-not-checked = Niet gecontroleerd

modgrade-offline = Offline: met behulp van veiligheidsgegevens in de cache

modgrade-feed-enabled = Modgrade malware feed (offline, nul-telemetry)

modgrade-live-lookup-enabled = Modgrade live project opzoeken (opt-in)

modgrade-settings-section = Modgrade Beveiliging

settings-instances-source = Instance directory bron

settings-instances-source-twilightmc = TwilightMC map

settings-instances-source-prism = Prisma / MultiMC map

settings-instances-source-freesm = Freesm map

settings-instances-source-auto = Automatisch (prefereert Prism/Freesm)

dialog-export-mrpack = Modrintiepakket exporteren

filter-mrpack = Modrine-pakket (.mrpack)

edit-export-mrpack = Exporteer .mrpack

settings-unlocked-secrets = Ontgrendelde Geheimen

settings-unlocked-secrets-desc = Geheime thema's die je hebt ontdekt.

settings-secret-theme = Geheim thema

easter-egg-unlocked = Geheim thema ontgrendeld: { $name}

badapple-title = Slechte app!!

badapple-play = Afspelen

badapple-pause = Onderbreken

badapple-reset = Reset

badapple-close = Afsluiten

badapple-canvas-label = Slechte Apple silhouet animatie

badapple-note = Een monochrome silhouette tribute. Er wordt geen audio gebundeld.

theme-preset-christmas-dark = Kerstmis Donker

theme-preset-christmas-light = Kerstmis Licht

settings-seasonal-theme = Seizoensgebonden Thema (Auto Kerstmis in december)

settings-seasonal-theme-desc = Schakel in december automatisch over naar Kerstmis donker of licht.

settings-seasonal-enabled = Seizoensgebonden thema ingeschakeld.

settings-seasonal-disabled = Seizoensgebonden thema uitgeschakeld.

settings-december-banner = Het is december — probeer Kerstmis Donker / Licht?

settings-december-apply = Pas kerstthema toe

settings-december-dismiss = Uitschakelen
# Version Components (Prism-style component stack)

vc-loading = Onderdelen laden.

vc-filter-placeholder = Filter componenten.

vc-col-name = naam

vc-col-version = Versie

vc-col-type = Type

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Tussentijdse toewijzingen

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Aangepaste

vc-badge-custom = Aangepaste

vc-badge-disabled = Uitgeschakeld

vc-toggle-enabled = Schakelaar ingeschakeld

vc-saved = Onderdeel opgeslagen.

vc-removed = Onderdeel verwijderd.

vc-customized = Component aangepast in een lokale patch.

vc-reverted = Lokale patch teruggedraaid.

vc-version-changed = Versie ingesteld op { $version}.

vc-patch-saved = Patch opgeslagen.

vc-added = Onderdeel toegevoegd.

vc-jarmod-added = Jar mod toegevoegd.

vc-install-loader = Installeer Loader...

vc-change-version = Versie... wijzigen

vc-move-up = Omhoog verplaatsen

vc-move-down = Omlaag verplaatsen

vc-remove = Verwijderen

vc-customize = Aanpassen

vc-revert = Terugzetten

vc-edit-json = Bewerk JSON...

vc-add-empty = Leeg toevoegen...

vc-add-jarmod = Toevoegen aan Minecraft.jar...

vc-download-all = Alles downloaden

vc-reload = Reload

vc-apply = Toepassen

vc-add = Toevoegen

vc-loader-installed = Lader geïnstalleerd.

vc-loader-note = Overeenkomende tussenliggende toewijzingen en LWJGL worden automatisch toegevoegd indien nodig.

vc-mapping-version = Intermediaire versie (leeg = match Minecraft)

vc-mapping-version-hint = match Minecraft

vc-change-version-title = Verandering: { $name}

vc-version-search = Zoek versies.

vc-version-manual = Of voer een versie handmatig in.

vc-no-versions = Geen versies gevonden.

vc-type-release = Vrijgeven

vc-type-snapshot = Snapshot

vc-type-old-beta = Oude bèta

vc-type-old-alpha = Oude Alfa

vc-recommended = Aanbevolen

vc-detail-kind = Vriendelijk

vc-detail-local-patch = Lokale patch

vc-detail-requires = Vereist

vc-edit-json-hint = Lokale patches/<uid>.json override. UID kan niet worden gewijzigd.

vc-empty-name = Naam onderdeel

vc-download-all-done = { $count } componenten opgehaald.

vc-detail-provenance = Verkomst

vc-provenance-upstream = Stroomopwaarts Meta

vc-detail-conflicts = Conflicten

common-copied = Gekoppeld

server-copy-failed = Kon niet kopiëren

server-state-crashed = Gecrasht

server-section-minecraft = Minecraft

server-tab-software = Software

server-tab-plugins = Plug-ins

server-address = Server Adres

server-backups-open = Open

server-snapshots-note = Notitie

server-snapshots-meta = Versie / bestanden

server-snapshots-created = Snapshot gemaakt.

server-software-desc = Switch, upgrade, downgrade, of herinstalleer server software en Minecraft versie in plaats. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` en `eula.txt` worden behouden.

server-software-current = Stroom

server-software-label = Server software

server-software-version = Minecraft versie

server-software-loader-version = Loader versie (optioneel)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` worden bewaard; het stale artefact is opnieuw opgelost.

server-software-blocked-running = Stop de server voordat je software verandert.

server-software-applying = Toepassen.

server-software-apply = Pas software toe

server-software-updated = Server software bijgewerkt.

server-plugins-desc = Beheer `.jar`s in `plugins/` (Paper/Purpur/Velocity) of `mods/` (Fabric/Forge/NeoForge); enable/disable (`.jar.disabled`), uploaden, verwijderen en 1-klik installeren vanaf Modrinth. Modgrade safety checked.

server-plugins-add-local = Upload .jar

server-plugins-empty = Geen plugins/mods geïnstalleerd.

server-plugins-added = Plugin toegevoegd.

server-plugins-installed = Plugin geïnstalleerd.

server-plugins-delete-confirm = { $name } verwijderen?

server-plugins-enable = Inschakelen

server-plugins-disable = Uitschakelen

server-plugins-search-placeholder = Zoek Modrinth plugins / mods...

server-plugins-no-results = Geen resultaten.

server-plugins-install = Installeren

server-stop = Stoppen

security-passed = Veilig / Doorgegeven

security-warning = Waarschuwing

security-confirmed-malware = Bevestigde Malware

security-unverified = Ongeverifieerd / Verwijderd

security-not-checked = Niet gecontroleerd

security-scan-safety = Veiligheid scannen

security-scan-plugins-safety = Scan Plug-ins Veiligheid

security-scanning = Scannen.

security-scanned = Veiligheidsscan voltooid.

security-scan-failed = Scannen mislukt.

security-attribution = Beveiligingsgegevens per Modgrade.

security-section = Beveiliging & Malware Scannen

security-offline-note = Offline malware.json feed gebruikt nul per mod telemetry; live lookup alleen query's public Modrinth/CurseForge IDs of geselecteerde bestandshashes wanneer getriggerd.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Modrinth hash verificatie (version_file SHA-1)

security-block-malware = Bevestigde malware kan niet worden gedownload.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & Geheugen

inst-settings-tab-window = Venster & Console

inst-settings-tab-env = Omgeving & Commando's

inst-settings-tab-notes = Opmerkingen

inst-settings-override = Algemene instellingen overschrijven

inst-settings-reset = Standaardinstellingen herstellen

inst-settings-save = Instellingen opslaan

inst-settings-saved = Instantie instellingen opgeslagen.

inst-settings-reset-done = Instantie overschrijft naar globale standaardwaarden teruggezet.

inst-settings-loading = Instanties laden...

inst-settings-save-failed = Kan instance instellingen niet opslaan.

inst-settings-using-global = Globale launcher instellingen gebruiken.

inst-settings-java-title = Java Installatie

inst-settings-java-select = Ontdekt Java Runtime

inst-settings-java-auto = Automatisch detecteren / Globale standaard

inst-settings-java-path = Aangepaste Java uitvoerbaar

inst-settings-java-path-placeholder = Pad naar javaw / java uitvoerbaar

inst-settings-java-browse = Bladeren...

inst-settings-java-skip-compat = Controle van Java compatibiliteit overslaan

inst-settings-memory-title = Geheugen & Garbage Collector

inst-settings-memory-min = Minimaal geheugen (MiB)

inst-settings-memory-max = Maximum geheugen (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Standaard

inst-settings-gc-auto = Automatisch

inst-settings-gc-zgc = Generationele ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikar's G1GC

inst-settings-gc-custom = Aangepaste

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Argument applicatie

inst-settings-jvm-mode-replace = Vervang globale JVM-argumenten

inst-settings-jvm-mode-append = Toevoegen aan globale JVM-argumenten

inst-settings-jvm-args-placeholder = bijv. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Spel venster

inst-settings-window-maximized = Start gemaximaliseerd / volledig scherm

inst-settings-window-width = Vensterbreedte (px)

inst-settings-window-height = Vensterhoogte (px)

inst-settings-console-title = Console & Account

inst-settings-console-inherit = Globaal overnemen

inst-settings-console-yes = ja

inst-settings-console-no = Neen

inst-settings-show-console = Console weergeven tijdens het uitvoeren

inst-settings-auto-close-console = Sluit de console automatisch als het spel schoon afsluit

inst-settings-account-label = Voorkeur account

inst-settings-account-global = Actieve globale account gebruiken

inst-settings-env-title = Omgeving variabelen

inst-settings-env-desc = Aangepaste omgevingsvariabelen doorgegeven aan het Minecraft-subproces.

inst-settings-env-key = Variabele naam

inst-settings-env-value = Waarde

inst-settings-env-add = Variabele toevoegen

inst-settings-env-empty = Geen omgevingsvariabelen per instantie gedefinieerd.

inst-settings-commands-title = Start commando's & hooks

inst-settings-commands-warning = Beveiligingsnotitie: Wrapper, pre-launch, en post-exit commando's worden direct uitgevoerd met uw lokale gebruikersrechten. Voer alleen commando's in die u vertrouwt.

inst-settings-wrapper-cmd = Omslag Opdracht

inst-settings-wrapper-placeholder = bijv. gamemoderun of mangohud --dlsym

inst-settings-prelaunch-cmd = Voorstart opdracht

inst-settings-prelaunch-placeholder = Werkt voordat Minecraft start (start zonder nul verlaten abortussen starten)

inst-settings-postexit-cmd = Opdracht na afsluiten

inst-settings-postexit-placeholder = Loopt uit na Minecraft afsluiten

inst-settings-commands-vars-hint = Beschikbare variabelen: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Instantie notities

inst-settings-notes-desc = Persoonlijke notities, modpack herinneringen of serveradressen voor deze instantie.

inst-settings-notes-placeholder = Schrijf notities voor deze instantie...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Automatisch optimaliseren & dedupliceren na installaties

cas-auto-deduplicate-desc = Voert niet-blokkerende achtergrondontduplicatie uit van mods/, resourcepacks/, en shaderpacks/ in de algemene CAS-winkel wanneer koppeling met nul-kopiëren is ingeschakeld.

security-partly-checked = deels gecontroleerd

security-modgrade-lookup = Modgrade zoeken

security-modgrade-lookup-title = Voer Modgrade Project Lookup API controle uit

security-modgrade-looking-up = Aan het kijken...

security-modgrade-lookup-done = Modgrade opzoeken voltooid ({ $count } item(s) gecontroleerd).

security-modgrade-lookup-failed = Modgrade opzoeken is mislukt.

security-modgrade-view-page = Bekijk op Modgrade
