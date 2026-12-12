# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Annuller

common-save = Gem

common-close = Luk

common-open = Åbn

common-reset = Reset

common-restore = Gendan

common-delete = Slet

common-clear = Ryd

common-copy = Kopiér

common-rename = Omdøb

common-back = Tilbage

common-next = Næste

common-add = Tilføj

common-retry = Forsøg igen

common-refresh = Opdater

common-loading = Indlæser…

common-unknown = ukendt

common-none = ingen

common-on = til

common-off = fra

common-active = Aktiv

common-default = standard

common-custom = brugerdefineret

common-ok = Ok

backend-unavailable = Tauri backend utilgængelig i denne forhåndsvisning.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Advarsel

alert-cancel = Annuller

alert-ok = Ok

toast-dismiss = Klik for at afvise

toast-region-label = Notifikationer

toast-logs-copied = Logfiler kopieret til udklipsholder.

toast-copy-failed = Kopiering mislykkedes: { $error}

toast-launch-failed = Start mislykkedes: { $error}

toast-renamed = Omdøbt til { $name}.

toast-rename-failed = Omdøbning mislykkedes: { $error}

toast-exported-twpack = Eksporteret { $name } som .twpack.

toast-export-failed = Eksport mislykkedes: { $error}

toast-shortcut-created = Genvej oprettet: { $path}

toast-shortcut-failed = Genvej mislykkedes: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Tilfælde

nav-servers = Servere & P2P

nav-downloads = Downloads

nav-settings = Indstillinger

nav-accounts = Konti

nav-add-instance = Tilføj Instans

nav-manage-accounts = Administrer konti

nav-manage-signin = håndtér & log ind

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Sammenfold sidepanel

nav-back-instances-title = Tilbage til instansbiblioteket

mode-launcher = Start

mode-client = Klient

status-ready = Klar

status-launching = Kører { $name }…

status-launching-server = Kører { $name } → { $server }…

status-launching-world = Kører { $name } → verden "{ $world }"…

status-launch-failed = Start mislykkedes

status-modpack-installed = Modpack installeret.

status-instance-trash = Instans flyttet til papirkurven.

status-instance-deleted = Instans slettet.

status-moved-group = Flyttet { $name } til { $group}.

status-ungrouped = { $name } er ugrupperet.

status-copied = Kopieret { $name}.

status-copy-failed = Kopiering mislykkedes: { $error}

status-renamed = Omdøbt { $name } til { $newName}.

status-exported = Eksporteret til { $path}.

status-packing = Pakning med 7z…

status-shortcut-created = Genvej oprettet: { $path}

status-instance-created = Instance { $name } oprettet.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Filvælger ikke tilgængelig i denne bygning.

status-java-saved = Java indstillinger gemt.

status-folders-updated = Mapper opdateret.

status-staging-cleaned = Trinvis renset.

page-instances-title = Tilfælde

page-instances-subtitle = Dit bibliotek — åbn guiden eller slip en pakke.

page-servers-title = Servere & P2P

page-servers-subtitle = Opret og kør lokale servere med Minekube Connect tunnel.

page-downloads-title = Downloads

page-downloads-subtitle = Direkte downloads lander i en senere milepæl.

header-back-instances = Tilbage til forekomster

action-add-instance = Tilføj Instans

action-instance-folder = Mappe Til Instans

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Indstillinger

filter-instances = Filtrer instanser…

console-title = Konsol Skuffe (Real-time logs)

console-running = kører

console-clear = Ryd

console-copy = Kopiér

console-kill = Dræb

console-hide = Skjul

console-collapse = Skjul konsollen

console-expand = Udvid konsol

console-collapse-short = Sammenfold

console-kill-title = Dræb spilprocessen

console-empty = Spiloutput vises her, når du starter.

console-kill-requested = dræbe anmodet

console-exit-code = Launcher opdagede at processen var afsluttet, med exit-kode { $code }, eller 0x{ $hex}.

## Instance grid and card

grid-aria = Tilfælde

grid-no-match = Ingen instanser matcher "{ $query}".

grid-empty-title = Ingen instanser endnu

grid-empty-body = Opret en fra en version liste, eller slip en .mrpack / .twpack i guiden.

grid-add = Tilføj Instans

instance-never-played = Afspilles aldrig

instance-menu = Menu

instance-play = Afspil

instance-edit = Rediger Instans

instance-open-folder = Åbn Mappe

instance-view-logs = Vis Logs

instance-delete = Slet

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, sidst spillet på { $date }, samlet spillet for { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } installeret

instance-name = Navn på Instans

## Instance context panel

ctx-aria = Valgte instansdetaljer

ctx-close-title = Luk panel (Esc)

ctx-close-aria = Ryd udvælgelsen og luk instanspanelet

ctx-change-icon-title = Skift instans ikon

ctx-change-icon-aria = Ændre ikonet for denne instans

ctx-rename-title = Omdøb instans

ctx-rename-aria = Omdøb instans

ctx-group = Gruppe

ctx-launch-title = Start { $name}

ctx-launch-running = Et spil kører allerede

ctx-kill-title = Stop det kørende spil

ctx-change-group-title = Flyt denne instans til en anden gruppe

ctx-group-none = Ingen gruppe

ctx-new-group = Ny gruppe…

ctx-add-group = Tilføj

ctx-folder-title = Åbner instansmappen

ctx-folder-unknown = Ukendt lagerplads

ctx-export-zip-title = Eksporter denne instans som en .zip

ctx-export-twpack-title = Eksporter denne instans som komprimeret .twpack (7z)

ctx-copy-title = Klon denne instans

ctx-shortcut-title = Opret en genvej til skrivebordet, der starter denne instans

action-launch = Start

action-kill = Dræb

action-edit = Rediger

action-change-group = Skift Gruppe

action-folder = Mappe

action-export = Eksporter

action-export-twpack = Export .twpack

action-copy = Kopiér

action-delete = Slet

action-shortcut = Opret Genvej

action-rename = Omdøb

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } time
       *[other] { $hours } timer
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } minut
       *[other] { $minutes } minutter
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } sekund
       *[other] { $seconds } sekunder
    }

## Client mode

client-no-account = Ingen konto valgt

client-no-account-body = Vælg eller opret en konto for at se dit tegn her.

client-open-accounts = Åbn kontoadministrator

client-skin-title = Ombyt huden PNG

client-cape-title = Byt kappen PNG

client-reset-title = Tilbage til standardudseendet

client-skin = Skin…

client-cape = Kap…

client-reset = Reset

client-quick-launch = Hurtig start

client-no-instances = Ingen instanser endnu

client-console-title = Åbn konsollens skuffe

client-console = Konsol

client-launch = LAUNCH SPIL

client-game-running = SPILLEN…

client-no-instance = ingen instans valgt

client-my-servers = Mine servere

client-servers-note = kun du bestemmer hvad liv her

client-join = Deltag

client-join-title = Tilmeld dig { $address } med { $instance}

client-remove-pin = Fjern fra mine servere

client-no-pins = Endnu ingen fastgjorte servere — tilføj en nedenfor.

client-pin-name = Navn

client-pin-address = vært.or.ip[:port]

client-pin = Fastgør

client-pin-invalid = Adresse skal være et værtsnavn (valgfrit vært:port).

accounts-overview = Oversigt

accounts-add = Tilføj Konto

accounts-saved = Gemte Konti

accounts-sections-aria = Konti sektioner

accounts-overview-title = Konto oversigt

accounts-overview-desc = Karakteren starter brug, med hatten/jakken ydre lag inkluderet.

accounts-preview-title = Forhåndsvisning { $name}

accounts-active-badge = AKTIV

accounts-uuid = Profil UUID

accounts-skin-source = Skin kilde

accounts-cape = Kappe

accounts-renewable = Vedvarende token

accounts-skin-default = standard (Steve/Alex)

accounts-skin-custom = brugerdefineret skin

accounts-cape-custom = tilpasset kappe

accounts-none = ingen

accounts-token-yes = ja — lydløs opdatering tilgængelig

accounts-token-no = nej

accounts-empty-title = Endnu ingen konti

accounts-empty-body = Tilføj en offline-profil, log ind med Ely.by eller Microsoft, eller punkt på en brugerdefineret Yggdrasil server - alt bor i afsnittet Tilføj konto.

accounts-add-one = Tilføj en konto

accounts-add-title = Tilføj konto

accounts-add-desc = Offline profiler, Ely.by (browser eller enhedskode), Microsoft og brugerdefinerede Yggdrasil servere.

accounts-saved-title = Gemte konti

accounts-saved-desc = Sæt den aktive profil, forny tokens lydløs, redigere skind - eller fjerne konti.

account-type-offline = Offline

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Skin & kappe

account-refresh-title = Forny denne kontos token lydløst

account-refreshing = Opdaterer…

account-refresh = Genopfrisk token

account-set-active = Sæt aktiv

account-remove = Fjern

accounts-remove-confirm-title = Fjern { $name}?

accounts-remove-confirm = Denne konto og dens gemte huddata vil blive fjernet fra launcher. Du kan tilføje den igen senere.

accounts-removed = Konto fjernet

account-no-accounts = Endnu ingen konti — tilføj en ovenfor.

account-skin-label = Hud:

account-cape-label = Klip:

account-editor-save = Gem

account-editor-clear = Ryd

choose-skin = Vælg et skin PNG

choose-cape = Vælg en kappe PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Offline

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Tilpasset

signin-offline-placeholder = Offline brugernavn (3-16 bogstaver, cifre, _)

signin-offline-uuid = JVM UUID v3 forhåndsvisning:

signin-offline-note = Ingen adgangskode, ingen validering — spillet kører som dette brugernavn med et deterministisk offline UUID.

signin-add = Tilføj

signin-ms = Log ind med Microsoft

signin-ms-note = En enhedskode åbner log-in på microsoft.com/link - ingen adgangskode kommer nogensinde ind i launcher.

signin-requesting = Anmoder om en enhedskode…

signin-enter-code = Indtast denne kode på

signin-device-code = Enheds kode

signin-copied = Kopieret

signin-copy-code = Kopier kode

signin-restart = Genstart

signin-waiting = Venter på at du er færdig med at logge på…

signin-signed-in = Logget ind - konto gemt.

signin-ely-done = Logget ind - Ely.by kontoen er gemt og aktiv.

signin-another = Log ind på en anden konto

signin-ely-title = Log ind med Ely.by

signin-ely-browser = Log ind med browser (anbefalet)

signin-ely-waiting = Venter på browseren…

signin-ely-browser-note = Åbner account.ely.by i din browser og returnerer automatisk - ingen adgangskode nogensinde kommer ind i launcher.

signin-ely-device = Brug en enhedskode i stedet

signin-ely-open = Åbn side

signin-ely-classic = Klassisk login (fallback) — brugernavn og adgangskode

signin-ely-classic-note = Din hud, kappe og UUID kommer direkte fra Ely.by. Åbner injicere SHA-256 verificeret authlib-injektor agent rettet mod authserver.ely.by - ingen URL til at konfigurere.

signin-username-email = Ely.by brugernavn eller e-mail

signin-password = Adgangskode

signin-signing-in = Logger på…

signin-sign-in = Log ind

signin-custom-url = Server URL (authlib-injector)

signin-custom-username = Brugernavn (3-16 bogstaver, cifre, _)

signin-skin-png = Skin PNG:

signin-cape-png = Kap PNG:

signin-add-custom = Tilføj brugerdefineret konto

signin-custom-note = launcheren automatisk henter SHA-256 verificeret authlib-injektor agent i <shared>/libraries/ ved den næste lancering af denne konto.

## Settings

settings-sections-aria = Indstillinger sektioner

settings-back-title = Tilbage til instansbiblioteket

settings-appearance = Udseende

settings-java = Java & Hukommelse

settings-horizon = Horizon Motor

settings-storage = Mapper

settings-api = Tjenester

settings-accessibility = Tilgængelighed

settings-about = Om & Opdateringer

settings-accounts-title = Åbn siden for dedikerede konti

settings-appearance-title = Udseende

settings-appearance-desc = Tema tilstand og den accent, der genvinder hele launcher.

settings-theme = Tema

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Mørk jord

settings-light-ground = Lys jord

settings-accent = Accent farve

settings-icon-pack = Ikon pakke

settings-icon-pack-desc = glyph sættet bruges på tværs af launcher. Fluent (Auto) følger temaet.

pack-hint-fluent-auto = Freesm Fluent · følger temaet

pack-hint-fluent = Freesm Fluent · lys blæk

pack-hint-fluent_dark = Freesm Fluent · hvid blæk

pack-hint-breeze_dark = Prisme · KDE Breeze mørk

pack-hint-breeze_light = Prisme · KDE Breeze lys

pack-hint-pe_colored = Prisme · fuldfarve PE

pack-hint-twemoji = Emoji glyffer · det klassiske udseende

theme-preset-twilight-dark = Twilight Mørk

theme-preset-twilight-light = Twilight Lys

theme-preset-catppuccin-latte = Catppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox Mørk

theme-preset-gruvbox-light = Gruvbox Lys

theme-preset-high-contrast = Høj Kontrast

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Fluent Lys

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Breze Mørk

icon-pack-breeze_light = Brese Lys

icon-pack-pe_colored = Prism PE Farvet

icon-pack-twemoji = Twemoji

settings-custom-theme = Opret et brugerdefineret tema

settings-custom-theme-desc = Byg din egen palet; den lever i denne browser og slutter sig til gitteret ovenfor.

settings-theme-name = Tema navn

settings-ground-type = Grundlæggende type

settings-dark = Mørk

settings-light = Lys

settings-token-bg1 = Lærred

settings-token-bg2 = Overflade

settings-token-bg3 = Subtile

settings-token-border1 = Border

settings-token-fg1 = Tekst

settings-token-fg2 = Lydløs tekst

settings-token-accent1 = Accent

settings-token-accent2 = Stjerne accent

settings-token-color-label = { $label } farve

settings-token-hex-label = { $label } hex

settings-clone-theme = Klon aktivt tema

settings-save-theme = Gem tema

settings-import-export = Import / eksport

settings-theme-json = Indsæt et eksporteret tema JSON her

settings-export-draft = Eksporter udkast

settings-import-json = Importer fra JSON

settings-clone-title = Kopiér det aktive temas farver til generatoren

settings-export-title = Skriver builder kladden i feltet

settings-import-title = Gemmer JSON i feltet som en brugerdefineret tema og anvender det

settings-custom-loaded = Indlæste det aktive temas tokens - finjustere og gemme.

settings-theme-saved = Gemt “{ $name}”.

settings-theme-deleted = Tema slettet.

settings-theme-exported = Tema JSON skrevet nedenfor — kopier det at dele.

settings-theme-expected = Forventede et temaobjekt.

settings-theme-imported = Importeret “{ $name}”.

settings-theme-import-failed = Import mislykkedes: { $error}

settings-delete-theme = Slet { $name}

settings-language = Sprog

settings-language-desc = Vælg launcher sproget. Ændringer gælder straks.

language-en-US = Engelsk (US)

language-vi-VN = Tieślng Vieślät (I gang)

settings-language-translations-title = Hjælp med at oversætte TwilightMC

settings-language-fluent-desc = Alle strenge er Project Fluent .ftl-filer på locales/<lang>/main.ftl. Oversættelser er fællesskabsdrevne på Crowdin — manglende sprog falder tilbage til engelsk.

settings-crowdin = Oversæt på Crowdin

settings-java-title = Java & Hukommelse

settings-java-desc = Hvilken JVM kører spillet, og hvor meget hukommelse det bliver.

settings-java-runtime = Java runtime

settings-java-auto = Auto-opdagelse (anbefales)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Brugerdefineret — { $path}

settings-java-probing = Probing system roots…

settings-java-none = Ingen køretider fundet.

settings-java-rescan = Rescan JREs

settings-java-browse = Gennemse / Tilføj Brugerdefineret Java…

settings-java-checking = Kontrollerer…

settings-java-apply = Anvend

settings-java-active = Aktiv driftstid:

settings-java-auto-lower = auto-opdagelse

settings-java-not-applied = (valg ikke anvendt endnu)

settings-java-added = Tilføjet Java { $major } ({ $version})

settings-java-applied = Anvendt. Åbner vil bruge denne runtime.

settings-java-reverted = Omvendt til auto-opdagelse.

settings-java-active-badge = aktiv

settings-memory-title = Tildeling af hukommelse

settings-memory-hint = 0 = launcher default. Anbefalet: 2048–4096.

settings-save-java = Gem Java-indstillinger

settings-gc-preset = Skraldesamler Forudindstilling

settings-gc-default = Standard (JVM standard)

settings-gc-auto = Automatisk (smart)

settings-gc-zgc = Generationel ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikar's G1GC

settings-gc-custom = Tilpasset

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Forhåndsvisning af Live JVM flag

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Vælg en Java-eksekverbar

filter-java = Java

settings-horizon-title = Horizon Motor

settings-horizon-desc = Den indfødte Rust motor. Tilfælde skabt med Horizon loader køre vaniljeverdener uden en JVM launcher henter og verificerer Mojang aktiver i den delte butik før hver lancering. Den binære er aldrig bundtet — punkt launcher på din egen bygning.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Horizon binær

settings-horizon-placeholder = C:\Horizon\horizon.exe (tom = ikke konfigureret)

settings-horizon-browse = Gennemse…

settings-horizon-save = Gem

settings-horizon-configured = Konfigureret

settings-horizon-not-configured = Ikke konfigureret

settings-horizon-missing = (filen blev ikke fundet)

settings-horizon-saved = Gemt. Horizon instanser vil starte med dette binær.

settings-horizon-cleared = Cleared. Horizon instanser kan ikke starte, før en binær er indstillet.

settings-horizon-contract = Start kontrakt:

settings-horizon-contract-note = Horizon output strømmer ind i konsolskuffen; stopper motoren bruger samme procestræ kill som Java forekomster.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Detektér installeret

settings-horizon-detected = Registrerede builds

settings-horizon-none-detected = Ingen lokal build fundet.

settings-horizon-use = Brug

settings-horizon-releases = Tilgængelige udgivelser

settings-horizon-latest = Seneste stabil

settings-horizon-install = Installér udgivelse

settings-horizon-installed = Installeret { $tag }. Det er nu den aktive Horizon binære.

settings-horizon-no-platform = Ingen publiceret build eksisterer for denne platform.

dev-mode-unlocked = Udvikler tilstand låst op.

settings-dev-title = Udvikler

settings-dev-desc = Avanceret diagnostik og debugging værktøjer til launcher og mod udviklere. Ændringer her påvirker hver JVM lancering.

settings-dev-hint = TwilightMC version

settings-dev-mode = Udvikler Tilstand

settings-dev-mode-desc = Afslører udviklerværktøjer og aktiverer WebView-inspektørgenvejen (F12 / Ctrl + Shift + I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modding & Fejlfinding

settings-dev-jdwp = JDWP debugger (JVM launches)

settings-dev-jdwp-port = JDWP port

settings-dev-mixin = Mixin debug eksport + verbose logning

settings-dev-filesystem = Filsystem og CAS diagnostik

settings-dev-symlinks = Uprivilegerede symlinks

settings-dev-symlinks-na = Ikke relevant på denne platform

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Link strategi

settings-dev-refresh = Opdater diagnostik

settings-dev-storage = Lagring & iscenesættelse

settings-dev-inspect-config = Inspicer twilight_config.json

settings-dev-config-title = Rå launcher konfiguration

settings-dev-close = Luk

dev-actions-title = Udvikler handlinger

dev-copy-command = Kopier Raw Launch Kommando

dev-copy-id = Kopier Instans-ID / Slug

dev-copy-path = Kopier Lagersti

dev-copied-command = Kommando Rå start kopieret.

dev-copied-id = Instans ID kopieret.

dev-copied-path = Lagersti kopieret.

settings-choose-horizon = Vælg den binære Horizon motor

filter-executable = Kørbar

settings-folders-title = Mapper

settings-folders-desc = Hvor instanser, biblioteker, mods og downloads live. Blanke indgange holde standard under app data mappe.

cas-title = Globale CAS & Zero-Kopiér Links

cas-desc = En delt indholdsadresseret butik (uv-stil) deduplikerer mod krukker på tværs af forekomster, mens lanceringen fortsætter med at arbejde — mods link ind fra CAS i stedet for at duplikere.

cas-enable = Brug CAS hardlinks/symlinks/junctions

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = CAS størrelse: { $size}

cas-refresh = Opdater

cas-optimize = Optimér & Deduplicate Instanser

cas-done-deduplicate = Optimeret { $files } fil(er) — regenereret { $size}.

cas-gc = Ryd Ubrugt Cache (GC)

cas-done-gc = Fjernet { $count } ubrugte CAS-blob(s) ({ $size } genbrugt).

settings-app-data = App datamappe

settings-open-app-data = Åbn appens datamappe i filsøgeren

settings-folder-default = (standard)

settings-folder-custom = (brugerdefineret)

settings-folder-reset-title = Tilbage til standard undermappe for app-data

settings-folder-pick = Vælg en mappe

settings-folder-open = Åbn denne mappe i filsøgeren

settings-staging = Stagning: { $path}

settings-purge = Rens iscenesættelse

settings-purge-title = Rensning af mellemrummene

settings-purge-running = Utilgængelig, mens et spil kører

settings-folder-instances = Tilfælde

settings-folder-instances-hint = Instans bibliotek; vedtager en eksisterende Prism eller FreesmLauncher butik, når den er til stede

settings-folder-shared = Delte Biblioteker Og Aktiver

settings-folder-shared-hint = Artefakt biblioteket starter tegne fra

settings-folder-versions = Versioner

settings-folder-versions-hint = Versions metadata & krukker

settings-folder-mods = Modifikationer

settings-folder-mods-hint = Central modifikationsmappe / cache

settings-folder-icons = Ikoner

settings-folder-icons-hint = Brugerdefineret instans ikoner

settings-folder-java = Java Runtimes

settings-folder-java-hint = Auto-downloadede Java

settings-folder-skins = Skin

settings-folder-skins-hint = Lokale skins og frie kapper butik

settings-folder-downloads = Downloads

settings-folder-downloads-hint = Downloads & midlertidig iscenesættelse

settings-folder-servers = Servere

settings-folder-servers-hint = Server manager root (en mappe pr. server)

settings-api-title = Tjenester

settings-api-desc = Valgfrie nøgler til tredjeparts-API'er. launcheren fungerer fuldt ud uden dem - hver standard flow er nøgleløs.

settings-cf-key = CurseForge API nøgle

settings-cf-configured = (konfigureret)

settings-cf-not-set = (ikke angivet)

settings-cf-desc = Valgfri: få din egen nøgle fra CurseForge for Studios, eller få en via Freesm Launcher hvis du foretrækker. Brugt af in-app CurseForge mod browser og auto-download mods fra importerede CurseForge pakker; gemt lokalt og aldrig bundtet.

settings-cf-enabled = Aktiver CurseForge integration

settings-cf-enabled-hint = Slår alle CurseForge API opkald. Keyless import og Modrinth downloads fortsætte med at arbejde.

settings-cf-get-key = Få din CurseForge API-nøgle på console.curseforge.com

settings-cf-placeholder-saved = •••••••••••••••• (gemt – indsæt en ny nøgle til erstatning)

settings-cf-placeholder = Indsæt din CurseForge API-nøgle

settings-cf-save-title = Gem CurseForge API-nøgle (tom rydder det)

settings-cf-saved = Gemt. Importerede CurseForge pakker vil løse deres mod downloads.

settings-cf-cleared = Cleared. Nul-nøglestrømmen (Modrinth core mods + manuel import) forbliver aktiv.

settings-a11y-title = Tilgængelighed

settings-a11y-desc = Hjælpe profiler, der tilpasser forslag, installationer og pre-launch opsætning for skærm-læser og billedtekst brugere.

settings-blind-title = Blinde Tilstand

settings-blind-desc = Skærmlæser & lyd navigation. Foreslår Minecraft Access og rumlige lyd mods på Fabric; Stof anbefales kraftigt over Vanilla eller Horizon.

settings-blind-aria = Blinde tilstand (skærmlæser og lyd navigation): foreslår Minecraft Adgang på stof og anbefaler Stof over Vanilla eller Horizon

settings-blind-toggle = Slå Blind Tilstand Til/Fra

settings-deaf-title = Døve Tilstand

settings-deaf-desc = Lukkede billedtekster og visuelle lydsignaler. Tving showUndertekster: sand i options.txt før hver start og foreslår visuel Stof mods.

settings-deaf-aria = Døvtilstand (lukkede billedtekster og visuelle lyd terninger): håndhæver showUndertekster sande i options.txt før lanceringen og foreslår visuel lyd Stof mods

settings-deaf-toggle = Slå Døve Tilstand Til/Fra

settings-a11y-status = Blinde tilstand er { $blind }. Døvtilstand er { $deaf}.

settings-about-title = Om & Opdateringer

settings-about-desc = Byg info og projektlinks.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = GitHub repository

settings-releases = Udgivelser (stabile builds)

settings-report = Rapporter et problem

settings-kofi = Support på Ko-fi

settings-about-footer = En open source Minecraft launcher. Vanilla, Stof og Quilt i dag; flere læssere lander i senere milepæle.

## Edit instance

edit-sections-aria = Sektioner for Instans

edit-back = Tilbage til startside

edit-components = Versionskomponenter

edit-mods = Modifikationer

edit-screenshots = Skærmbilleder

edit-logs = Logfiler

edit-settings = Indstillinger

edit-components-title = Versionskomponenter

edit-components-desc = Versionen stak denne instans starter med.

edit-components-mc = Minecraft { $version}

edit-components-loader = Loader: { $loader}

edit-components-last = Sidst spillet: { $date}

edit-components-never = aldrig

edit-components-future = Versionskomponentskift (op/nedgradering med progression) lander i en senere milepæl.

edit-mods-desc = Hver .jar i denne instans mods mappe; skifte omdøber det på plads.

edit-mods-installed = Installeret ({ $count})

edit-filter-mods = Filtrer installerede modifikationer…

edit-get-more-mods-title = Gennemse og installer mods direkte fra Modrinth

edit-get-more-mods = Få Flere Modifikationer

edit-enable = Aktiver

edit-disable = Deaktivér

edit-delete-mod = Slet { $name}

edit-mods-loading = Indlæser modifikationer…

edit-mods-empty = Ingen modifikationer installeret - brug Tilføj Mod til at vælge .jar filer, eller få flere Mods.

edit-add-mod = Add Mod

edit-open-mods = Åbn Mods Mappe

edit-open-mods-title = Åbner instansens mods mappe

edit-worlds = Verdener

edit-worlds-title = Verdener

edit-worlds-desc = Singleplayer-verdener i minecraft/gemmer. Backups er zip-arkiver i mappen sikkerhedskopier.

worlds-installed = Verdener ({ $count})

worlds-launch = Afspil

worlds-launch-title = Start spillet direkte ind i { $name}

worlds-backup = Sikkerhedskopi

worlds-backup-title = Zips { $name } i sikkerhedskopier mappen

worlds-backup-done = Sikkerhedskopieret { $name } → { $path}

worlds-loading = Indlæser verdener…

worlds-empty = Ingen verdener endnu — opret en i spillet, og den dukker op her.

worlds-backups = Sikkerhedskopier ({ $count})

worlds-backups-empty = Ingen sikkerhedskopier endnu - brug Backup til at zippe en verden.

worlds-open-backups = Åbn Sikkerhedskopier Mappe

worlds-open-backups-title = Åbner mappen til sikkerhedskopiering af instans

worlds-restore-title = Gendanner verden indeni { $name } tilbage i mappen Gemme

worlds-restore-confirm-title = Gendan denne backup?

worlds-restore-confirm = Gendannelse af verden indeni { $name } erstatter den aktuelle verdensmappe med samme navn. Spillet bør ikke køre.

worlds-restore-done = Gendannede verden fra { $name}.

edit-resourcepacks = Ressourcepakker

edit-resourcepacks-title = Ressourcepakker

edit-resourcepacks-desc = Pakkearkiver i minecraft/resourcepacks, nyeste først.

edit-shaderpacks = Shader Pakker

edit-shaderpacks-title = Shader Pakker

edit-shaderpacks-desc = Shader arkiver i minecraft / shaderpacks, nyeste først.

packs-installed = Installeret ({ $count})

packs-loading = Indlæser pakker…

packs-empty = Ingen pakker endnu - downloade en fra Modrinth eller importere en .zip.

packs-browse-packs = Gennemse ressourcepakker på Modrinth

packs-browse-shaders = Gennemse Shader pakker på Modrinth

packs-browse-title = Søger Modrinth til pakker kompatible med dette build

packs-add = Importer .zip…

packs-add-title = Vælg pakkearkiver at importere

packs-open-packs = Åbn Ressourcepakker Mappe

packs-open-packs-title = Åbner ressourcepack- mappen

packs-open-shaders = Åbn Shader Packs Mappe

packs-open-shaders-title = Åbner mappen shaderpacks

packs-download = Hent

packs-download-title = Downloader den valgte pakke til pakkemappen

packs-downloaded = Downloadet { $name}.

packs-delete-confirm-title = Slet denne pakke?

packs-delete-confirm = Fjerner { $name } fra pakkemappen for altid.

packs-fonts-confirm-title = Ressourcepakke indeholder skrifttyper

packs-fonts-confirm =
    { $name } indeholder { $count } { $count ->
        [one] fontfil
       *[other] fontfiler
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 og nyere kan udføre kode fra en ondsindet .ttf skrifttype i en ressourcepakke (Minecraft2Shell). Importér kun pakker du stoler på.

packs-fonts-confirm-action = Importer alligevel

packs-fonts-cancelled = Import annulleret: { $name } indeholder skrifttyper og blev ikke kopieret.

screenshots-copy-image = Kopier Billede

screenshots-copy-path = Kopiér Sti

screenshots-copied-image = Billede kopieret til udklipsholderen.

screenshots-copied-path = Sti kopieret til udklipsholderen.

screenshots-open-folder = Åbn Mappe

screenshots-copy-image-error = Screenshot er ikke indlæst endnu.

screenshots-preview-unavailable = Forhåndsvisning utilgængelig

logs-copy-log = Kopier Log

logs-copied-log = Log kopieret til udklipsholderen.

logs-empty-content = (tom logfil)

logs-select-hint = Vælg en log eller nedbrudsrapport for at se dens indhold.

screenshots-delete-confirm-title = Slet dette skærmbillede?

screenshots-delete-confirm = Fjerner { $name } fra skærmfotos-mappen for altid.

screenshots-deleted = Screenshot slettet.

edit-screenshots-title = Skærmbilleder

edit-screenshots-desc = Hver PNG i minecraft / screenshots, nyeste først.

edit-screenshots-loading = Indlæser skærmbilleder…

edit-screenshots-empty = Ingen screenshots endnu — tryk på F2 i spillet for at fange en.

edit-open-screenshots = Åbn Skærmfotos Mappe

edit-open-screenshots-title = Åbner skærmfotos-mappen

edit-logs-title = Logfiler

edit-logs-desc = Log filer i minecraft / logs, nyeste først. Live spil output renderer i konsollens skuffe.

edit-logs-loading = Indlæser logs…

edit-logs-empty = Endnu ingen logfiler — logs vises efter den første start.

edit-open-log-title = Åbner denne logfil

edit-open-console = Åbn konsol

edit-open-logs = Åbn Logmappen

edit-open-logs-title = Åbner mappen logs

edit-open-crash-reports = Nedbrud Rapporter

edit-open-crash-reports-title = Åbner mappen nedbrudsrapporter

edit-settings-title = Indstillinger For Instans

edit-settings-desc = Layoutet på disken af denne instans.

edit-name = Navn på Instans

edit-name-desc = Visningsnavnet på tværs af gitteret og kontekstpanelet. Mappens id forbliver placeret.

edit-game-folder = Spilmappe: { $path}

edit-mods-folder = Modifikationsmappe: { $path}

edit-icon-title = Ikon for Instans

edit-icon-desc = Vælg et bundtet launcher ikon, en Twemoji, eller et brugerdefineret billede.

edit-change-icon = Skift ikon…

edit-export-title = Eksporter

edit-export-desc = A .zip holder hver fil ordret. A . wpack er en 7z pakke af mods, configs, ressource og shader packs — logs, crash rapporter og indfødte springes over.

edit-export-zip = Eksporter .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Advarsel (Avancerede Brugere)

edit-cleanroom-body = CleanroomMC kører 1.12.2 på moderne Java (21+). Brug IKKE det, medmindre du forstår, hvordan det fungerer - det er tilbøjeligt til at gå ned, og kun en begrænset delmængde af Forge mods understøtter det.

edit-future = Omdøbning, læsserskifte og per instans java tilsidesætter land i en senere milepæl; brug kontekstpanelet til grupper og kopier.

edit-assist-missing =
    { $mods } { $count ->
        [one] er
       *[other] er
    } endnu ikke installeret — anbefales til din tilgængelighedsprofil. Krævede afhængigheder (f.eks. Fabric API) installeres automatisk.

edit-assist-install = Installer Anbefalede Hjælpefunktioner

edit-assist-installing = Installerer…

edit-assist-installed = Tilgængelighed mods installeret.

## New instance wizard

wizard-type-releases = Udgivelser

wizard-type-snapshots = Snapshots

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Eksperimenter

wizard-loader-none = Ingen

wizard-choose-icon = Vælg en instans ikon

wizard-change = Skift

wizard-icon = Ikon

wizard-instance-name-version = Instans navn ({ $version})

wizard-instance-name = Navn på Instans

wizard-group = Gruppe

wizard-no-group = Ingen gruppe

wizard-loading-versions = Indlæser versionsliste…

wizard-retry = Forsøg igen

wizard-type-release = Udgivelse

wizard-type-snapshot = Snapshot

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Eksperiment

wizard-version = Version

wizard-released = Udgivet

wizard-type = Type

wizard-latest = seneste

wizard-no-versions = Ingen versioner matcher dette filter.

wizard-search = Søg i versioner…

wizard-shown = { $count } vist

wizard-types = Typer

wizard-mod-loader = Mod loader

wizard-unsupported = Denne mod-loader understøttes ikke endnu.

wizard-no-loader = Ingen mod loader er valgt.

wizard-horizon-note = Native Rust motor: lancerer vanilla verdener uden Java, ved hjælp af den verificerede asset butik. Indstil den binære sti Horizon i Indstillinger > Horizon Engine før den første start.

wizard-cleanroom-title = Advarsel (Avancerede Brugere)

wizard-cleanroom-body = CleanroomMC kører 1.12.2 på moderne Java (21+). Brug IKKE det, medmindre du forstår, hvordan det fungerer - det er tilbøjeligt til at gå ned, og kun en begrænset delmængde af Forge mods understøtter det.

wizard-cleanroom-version = Renrum kører kun Minecraft 1.12.2 — vælg den version, der skal fortsætte.

wizard-legacy-warning = Legacy Fabric targets Minecraft { $version } og ældre; nyere versioner skal bruge regelmæssig Fabric.

wizard-legacy-recommended = Minecraft { $version } forløber moderne stof - Legacy Fabric er den anbefalede læsser for det.

wizard-blind-notice = Blinde Mode Notice: Vanilla Minecraft indbyggede Oplæser mangler 3D-verdens navigation og blokinspektion. Vi anbefaler kraftigt at vælge Stof eller Quilt med Minecraft Access.

wizard-a11y-mods = Tilgængelighed mods

wizard-a11y-installed = Installeret lige efter instansen er oprettet.

wizard-a11y-qfapi = Afhængigheder løser via QFAPI.

wizard-loader-version = Indlæser version

wizard-loading-builds = Indlæser builds…

wizard-build-placeholder = version (tom = seneste stabil)

wizard-build-unavailable = Byggeliste utilgængelig — skriv en version.

wizard-latest-stable = Seneste stabil

wizard-unstable = (ustabil)

wizard-help = Hjælp

wizard-help-title = Åbner projektet README

wizard-selected = Valgt Minecraft { $version}

wizard-pick = Vælg en version for at fortsætte

wizard-create-title = Opret instansen

wizard-creating = Opretter…

wizard-warning-icon = Instans oprettet, men ikonet kunne ikke anvendes: { $error}

wizard-warning-group = Instans oprettet, men gruppen kunne ikke indstilles: { $error}

wizard-warning-group-append = Gruppen kunne ikke indstilles: { $error}

wizard-warning-mod = Instans oprettet, men { $mod } kunne ikke installeres: { $error}

wizard-warning-mod-append = { $mod } kunne ikke installeres: { $error}

wizard-platforms-aria = Kilder til Instans

wizard-custom = Tilpasset

wizard-import = Importér

wizard-import-title = Importer et instansarkiv

wizard-import-filter = Instansarkiver

wizard-import-note = Inspicer en Prism/MultiMC eller CurseForge .zip, eller en .mrpack / .twpack, og vælg derefter instansens navn og gruppe.

wizard-import-url = Arkivér sti eller URL

wizard-import-inspect = Inspicer

wizard-import-inspecting = Inspektion Af…

wizard-import-browse = Gennemse…

wizard-import-source-required = Vælg et arkiv eller indsæt en URL først.

wizard-import-preview-hint = Inspicer et arkiv for at få vist dets format, Minecraft version og mod loader.

wizard-import-format-prism = Prisme / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Modrinth

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Stof

wizard-import-loader-quilt = Quilt

wizard-import-loader-forge = Smedje

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Ældre Stof

wizard-import-loader-cleanroom = Rengøringsrum

wizard-import-loader-horizon = Horisont

wizard-import-entries = { $count } filer

wizard-import-overrides = { $count } tilsidesættelser

wizard-import-missing-title = Modifikationer, der kræver en manuel download

wizard-import-missing-hint = Ingen CurseForge API-nøgle er konfigureret, eller forfatteren blokerer tredjepartsdownloads. Åbn hvert projekt i din browser og placer krukkerne i instansens mods-mappe.

wizard-import-open-mod = Åbn projekt { $id}

wizard-import-required = påkrævet

wizard-import-success = Importeret “{ $name}”.

wizard-import-missing-status = { $count } mod(s) stadig brug for en manuel download.

wizard-import-finish = Afslut

wizard-import-install = Importer instans

wizard-import-installing = Importerer…

wizard-coming-soon = Kommer snart

wizard-soon = Snart

wizard-refresh = Opdater

wizard-refresh-versions-title = Genindlæs listen over Minecraft versioner

wizard-refresh-loaders-title = Genindlæs modifikationsindlæseren - builds

wizard-loader-none-label = Ingen

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horisont (Rust)

wizard-unsupported-short = ikke understøttet

assist-minecraft-access-hint = Kerne: skærmlæser & 3D rumlig navigation

assist-sound-physics-hint = Valgfri: rumlig akustik og retningsgivende ekkoer

assist-echosight-hint = Retningsbestemt lydradar & prioriterede undertekster

assist-subtitles-hint = Vejledende undertekstmarkører i verden

assist-visible-sound-hint = Fremhæver lyd i verden/blok/entitet

assist-soundsight-hint = Visuel trusselsring og forbedrede undertekster

## Modrinth browser

modrinth-title = Gennemse & Download Modifikationer

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Kategorier

modrinth-sort = Sortér

modrinth-sort-relevance = Relevans

modrinth-sort-downloads = Mest downloadede

modrinth-sort-updated = Nyligt opdateret

modrinth-sort-newest = Nyeste

modrinth-search = Søg Modrinth mods…

browser-search-modrinth-mod = Søg Modrinth mods…

browser-search-modrinth-resourcepack = Søg i Modrinth resource packs…

browser-search-modrinth-shader = Søg Modrinth shaders…

browser-search-curseforge-mod = Søg i CurseForge mods…

browser-search-curseforge-resourcepack = Søg i CurseForge ressource pakker…

browser-search-curseforge-shader = Søg i CurseForge shaders…

modrinth-searching = Søger Modrinth…

modrinth-type-to-search = Skriv for at søge.

modrinth-no-results = Ingen modifikationer for MC { $version }{ $loader } match “{ $query}”.

modrinth-installed = installeret

modrinth-queued = i kø

modrinth-by = ved { $author } · { $downloads } downloads

modrinth-by-author = af { $author}

modrinth-download-count = { $downloads } downloads

modrinth-unknown-author = ukendt

modrinth-select = Vælg en moder for at inspicere den.

modrinth-version = Version

modrinth-loading-versions = Indlæser versioner…

modrinth-latest = Seneste ({ $version})

modrinth-latest-compatible = Seneste kompatibel

modrinth-no-mods = Ingen modifikationer valgt

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } valgt

modrinth-clear = Ryd

modrinth-review = Gennemgå og bekræfte…

modrinth-review-title = Trin hver kø mod plus de nødvendige afhængigheder til bekræftelse

modrinth-filters = Filtre

modrinth-selected-version = Valgt version

modrinth-select-for-download = Vælg for download

modrinth-remove-from-queue = Fjern fra kø

curseforge-key-required = CurseForge søgning har brug for din personlige API-nøgle.

curseforge-key-hint = Tilføj den i Indstillinger → API Keys, eller installer mods manuelt: Download .jar i din browser, og brug derefter Tilføj i Mods fanen.

curseforge-install = Installér

curseforge-installed = Installeret { $name}.

curseforge-imported = Importeret { $name } til mods mappen.

curseforge-blocked = Blokeret download

curseforge-fallback-title = Manuel download kræves

curseforge-fallback-desc = { $name } er blokeret for direkte distribution, så launcheren kan ikke downloade den. Åbn den i din browser for at downloade, og derefter importere den downloadede .jar.

curseforge-open-browser = Åbn i browser

curseforge-import-jar = Importér Downloadet .jar…

modrinth-category-optimization = Optimering

modrinth-category-utility = Nytte

modrinth-category-library = Bibliotek

modrinth-category-worldgen = Verden generation

modrinth-category-accessibility = Tilgængelighed

modrinth-category-technology = Teknologi

modrinth-category-adventure = Eventyr

modrinth-category-decoration = Dekoration

modrinth-category-mobs = Væsner

modrinth-category-equipment = Udstyr

modrinth-category-food = Mad

modrinth-category-storage = Lagerplads

modrinth-category-transportation = Transport

modrinth-category-game-mechanics = Spil mekanikere

## Mod download review

review-title = Bekræft download

review-desc = Du er ved at downloade følgende mods - kun rækker med en check vil blive hentet.

review-resolving = Løser mods og deres afhængigheder…

review-mod = Mod

review-version = Version

review-file = Fil

review-source = Kilde

review-size = Størrelse

review-required-by = påkrævet af { $mods}

review-already-installed = allerede installeret

review-selection = dit valg

review-advisory = Skippet: { $note}

review-empty = Kø er tom.

review-downloading =
    Downloader { $count } { $count ->
        [one] fil
       *[other] filer
    }…

review-will-download = { $selected } af { $total } rækker vil downloade

review-back = Tilbage

review-confirm = Bekræft & Download

review-confirm-button = Downloader…

review-confirm-title = Downloader hver kontrolleret fil (SHA-1 verificeret) til denne instansens mods mappe

review-downloaded =
    Downloadet { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = Download mislykkedes: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Læser pakke…

install-instance-name = Navn på Instans

install-busy = Installerer…

install-confirm = Install Modpack

install-title-attr = Trin pakkens downloads og tilsidesætter i en ny instans

install-files = { $count } filer

install-downloaded-title = { $downloads } downloadet, { $overrides } tilsidesætter udpakkede

install-vanilla = Vanilla

install-latest-stable = (seneste stabil)

twpack-title = Import .twpack

twpack-reading = Læser pakke…

twpack-desc = Pakken skibe mods, configs, ressource pakker og shader pakker - aldrig logs, nedbrud rapporter eller indfødte. Hver arkiv sti er valideret før udtræk.

twpack-import-busy = Importerer…

twpack-import = Import .twpack

twpack-import-title = Validerer hver arkivvej, og trækker derefter ind i en ny instans

twpack-entries = { $count } poster

## Icon picker

icons-title = Ikon for Instans

icons-close = Luk

icons-close-aria = Luk ikonvælger

icons-sources-aria = Ikon kilder

icons-tab-prism = Prisme / Freesm

icons-tab-legacy = Klassisk (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Tilpasset billede…

icons-choose-aria = Vælg en instans ikon

icons-custom-desc = Vælg en PNG, JPG, SVG, WEBP eller ICO fra disken. Filen kopieres ind i instansmappen, så instansen forbliver selvstændig.

icons-copying = Kopierer…

icons-choose-file = Vælg fil…

## Accent picker

accent-builtin = indbygget

accent-preset-title = { $name } accent

accent-preset-aria = { $name } accentfarve

accent-custom = Brugerdefineret accentfarve

accent-hex = Accent hex-værdi

accent-invalid = ugyldig hex

accent-live = live forhåndsvisning

## 3D skin viewer

skin-3d-unavailable = 3D forhåndsvisning utilgængelig

skin-outer-toggle = Slå hatte/jakke til og fra

skin-outer = Ydre lag: { $state}

## Servers

servers-title = Servere & P2P

servers-new = Ny Server

servers-scanning = Scanner servere…

servers-empty-title = Ingen lokale servere endnu

servers-empty-body = Opret en med guiden - Vanilla, papir, Purpur, stof eller den Rust-native PumpkinMC.

server-state-running = Kører

server-state-starting = Starter

server-state-stopping = Stopper

server-state-stopped = Stoppet

server-connect = Minekube Forbind

server-tunnel-active = Tunnel aktiv

server-waiting-endpoint = Venter på endepunkt…

server-offline = Offline

server-copy-share = Kopier Del Link

server-start-tunnel = Begynd at aktivere tunnelen

server-reinstall-connect = (Gen)installer Tilslut plugin

server-offline-notice = Offline Server Notice: Med online-mode = false, kan alle forbinde ved hjælp af et brugernavn eller spoof administrator UUIDs.

server-install-authme = Installer AuthMeReloaded (anbefales til offline servere)

server-graceful-stop = Graceful Stop

server-start = Start

server-restart = Genstart

server-open-folder = Åbn Mappe

server-edit-properties = Rediger Egenskaber

server-delete = Slet

server-no-output = Endnu ingen output — start serveren.

server-console-running = konsolkommando…

server-console-stopped = starte serveren først

server-props-aria = Rediger serveregenskaber

server-props-title = server.properties — { $id}

server-props-saved = Egenskaber gemt — genstart serveren for at anvende.

server-action-failed = Serverhandling mislykkedes

server-save-failed = Gem mislykkedes

server-authme-installed = AuthMeReloaded installeret i plugins/.

server-connect-installed = Minekube Tilslut plugin installeret i plugins/.

server-share-copied = Del adresse kopieret — send den til dine venner!

server-share-copy-failed = Kopiering mislykkedes — vælg adressen manuelt.

server-delete-title = Slet server?

server-delete-message = Dette fjerner servermappen og hver fil inde i den.

server-created = Server { $name } oprettet.

server-orphaned-badge = Forældreløs (Running)

server-kill-orphaned = Dræb Forældreløse Proces

server-connect-status-disabled = Deaktiveret

server-connect-instructions = Venner deltage over internettet via aktien adresse, mens serveren kører - ingen port viderestilling. Adressen ligner dinname.connect.minekube.net.

server-connect-enable = Aktiver Forbindelse

server-connect-disable = Deaktivér Forbindelse

server-connect-install = Installér Plugin

server-connect-remove = Fjern Forbindelse

server-connect-enabled-toast = Minekube Connect aktiveret - plugin installeres på den næste server start.

server-connect-disabled-toast = Minekube forbindelse deaktiveret.

server-connect-removed = Minekube Connect plugin fjernet.
# server control panel

servers-manage = Administrer

server-tab-console = Konsol

server-tab-files = Filer

server-tab-properties = Egenskaber

server-tab-startup = Startup

server-tab-backups = Sikkerhedskopier

server-tab-network = Netværk

server-metric-cpu = CPU

server-metric-memory = Hukommelse

server-metric-disk = Disk

server-metric-uptime = Oppetid

server-metric-state = Stat

server-metric-disk-hint = Total størrelse af servermappen.

server-address-label = Server Adresse

server-address-copied = Serveradresse kopieret.

server-copy-address = Kopier serveradresse

server-props-native-hint = Indfødte servere beholder deres port i Pumpkin.toml - kun server-port anvendes her.

server-startup-preview = Opstart kommando

server-startup-memory-min = Min. hukommelse (MiB)

server-startup-memory-max = Maks. hukommelse (MiB)

server-startup-port = Port

server-startup-jvm-flags = Brugerdefinerede JVM flag

server-startup-jvm-hint = Space- separeret; indsat før hukommelsesflagene.

server-startup-java = Java runtime

server-startup-java-hint = Blank vælger den bedste auto-detekterede runtime for serverversionen.

server-startup-eula = Acceptér slutbrugerlicensaftalen automatisk

server-startup-eula-hint = Skriver eula=true ved start; slukker bliver accept afventende indtil du redigerer eula.txt.

server-startup-running-block = Stop serveren før du redigerer dens opstart.

server-startup-saved = Startup gemt — anvendes ved næste start.

server-files-name = Navn

server-files-size = Størrelse

server-files-modified = Ændret

server-files-new-folder = Ny Mappe

server-files-folder-name = Mappenavn

server-files-folder-created = Mappe oprettet.

server-files-upload = Upload Filer

server-files-uploaded = { $count } fil(er) uploadet.

server-files-archive = Arkivér Valgte

server-files-archived = Arkiveret til { $name}

server-files-delete-selected = Slet Valgte

server-files-delete-confirm = Slet { $count } valgte indgange?

server-files-deleted = { $count } element(er) slettet.

server-files-not-editable = Kun tekstkonfigner kan redigeres her - brug Åbn mappe til andre filer.

server-files-empty = Denne mappe er tom.

server-files-editor-title = Tekst editor

server-files-unsaved = Ikke-gemte ændringer

server-files-discard = Kassér

server-files-saved = Fil gemt.

server-backups-desc = Backups zip verden og identitet configs i serverens sikkerhedskopier mappe.

server-backups-create = Opret Sikkerhedskopi

server-backups-created = Oprettet

server-backups-created-toast = Backup oprettet.

server-backups-empty = Ingen sikkerhedskopier endnu.

server-backups-restore = Gendan sikkerhedskopi?

server-backups-restore-confirm = Gendan { $name } over de aktuelle serverfiler?

server-backups-restored = Backup gendannet — genstart serveren til at anvende.

server-backups-delete-confirm = Slet { $name}?

server-network-connect-desc = Minekube Connect giver denne server en offentlig delingsadresse. Aktiver den i oprettelsesguiden.

## New server wizard

newserver-title = Ny Server

newserver-aria = Ny server

newserver-step1 = Vælg serverens software.

newserver-checking = Kontrollerer tilgængelige versioner…

newserver-cpu = Host CPU target: { $target } - native builds matches til det ({ $label}).

newserver-step2 = Vælg versionen for { $software}.

newserver-fetching = Henter versioner…

newserver-step3 = Navn, havn og hukommelse.

newserver-name = Server navn

newserver-name-placeholder = Min Server

newserver-port = Port

newserver-memory = Hukommelse: { $min }-{ $max } MiB

newserver-max-below-min = Max hukommelse er under min — flaget springes over.

newserver-step4 = Hvem kan nå serveren?

newserver-local = Kun Lokal

newserver-local-desc = LAN og localhost — ingen tunnel.

newserver-connect = Aktiver Minekube Connect Tunnel

newserver-connect-desc = Venner deltage over internettet uden port videresendelse (connect.minekube.com).

newserver-offline = Offline-tilstand (online-mode=false)

newserver-offline-desc = Tillader revnede / tredjeparts klienter. TwilightMC anbefaler AuthMeReloaded for disse servere.

newserver-offline-warning = Offline Server Notice: Med online-mode=false kan alle forbinde ved hjælp af et brugernavn eller spoof administrator UUIDs. Du kan 1-klikke installere AuthMeReloaded fra serverkortet bagefter.

newserver-create = Opret Server

newserver-creating = Opretter…

newserver-next-networking = Næste: Netværk

newserver-next = Næste

newserver-back = Tilbage

software-paper-note = Højtydende Bukkit server

software-purpur-note = Papirgaffel, maksimal konfigurationsevne

software-vanilla-note = Officiel Mojang- server

software-fabric-note = Letvægts mod-loader

software-pumpkin-note = Multithreaded native server

software-velocity-note = Moderne proxy (ingen verden)

software-forge-note = Mod loader — auto-installer

software-neoforge-note = Mod loader, auto-installer

software-steel-note = Lokal server, auto-download

## BareBones gate

barebones-title = BareBones Skabelon påkrævet

barebones-aria = BareBones Skabelon påkrævet

barebones-message = RenrumMC kræver BareBones skabelon (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) for at starte 1.12.2 sikkert.

barebones-install = Installer core mods fra Modrinth - ingen nøgle er nødvendig

barebones-install-note = Fugue, MixinBooter, ConfigAnytime for 1.12.2 (forge)

barebones-import = Importér Downloadet .zip…

barebones-import-note = CurseForge pack zip (manifest.json + overrides/)

barebones-open = Åbn BareBones skabelon på CurseForge

barebones-open-note = Download zip-filen der, og importér den ovenfor

barebones-scalar = Scalar Legacy er CurseForge-kun: 1-klik installere dækker de tre andre og porten passerer uden det.

barebones-close = Luk

barebones-launch = Start 1.12.2

barebones-installed =
    Installeret { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy er CurseForge-only og blev sprunget over - porten er tilfreds uden det. Importer den fulde BareBones zip, hvis du ønsker det også.

barebones-imported =
    Importerede { $name } { $version }: { $count } { $count ->
        [one] tilsidesætte fil
       *[other] tilsidesætte filer
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listed mod file was
       *[other] listed mod files were
    } not downloaded — add a CurseForge API key in Settings > API Keys to fetch them automatically.

barebones-import-filter = CurseForge modpack

barebones-import-title = Importér en CurseForge modpack zip

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Drop en .mrpack eller .twpack her

install-modpack-or-paste = eller indsæt dens sti / URL nedenfor

install-modpack-placeholder = C:\downloads\pack.mrpack - https://modrinth.com/…

install-modpack-installing = Installerer…

install-modpack-install = Installer .mrpack

delete-title = Slet instans

delete-body = Slet { $name } og alle dets spilfiler?

delete-move-trash = Flyt til papirkurven

delete-move-trash-title = Flytter mappen til .twilight-papirkurven ved siden af tilfældene roden

delete-permanently = Slet Permanent

delete-permanently-title = Fjerner denne instans permanent

prompt-rename-title = Omdøb instans

prompt-rename-message = Vælg et nyt visningsnavn for { $name}.

prompt-rename-placeholder = Navn på Instans

prompt-rename-confirm = Omdøb

dialog-export-instance = Eksporter instans

dialog-export-twpack = Eksporter instans som .twpack

dialog-export-zip = Eksporter instans som .zip

filter-zip-archive = Zip arkiv

filter-twilight-pack = Twilight-pakke

filter-images = Billeder

filter-mods = Modifikationer

edit-add-mods-title = Tilføj modifikationer

dev-warning-banner = Ikke-understøttet / Udviklertilstand: Usignerede udviklere bygger, HORIZON_ LAUNCHER_ DEVELOPER_ OFFLINE=1, og -- developer-single-player er uunderstøttede og kan ødelægge verdener eller bryde gemt.

dev-copy-command-unredacted = Kopier Uredacted Launch Command (indeholder tokens)

dev-copied-command-unredacted = Kommandoen Uredacted lancering kopieret - hold den privat.

dev-unredacted-warning = Denne kommando indeholder live sessionstoken. Kopiér den kun for lokal fejlretning og del den aldrig.

dev-provenance = Proveniens

settings-dev-horizon = Horizon udvikler flag

settings-dev-horizon-desc = Disse flag påvirker Horizon (native Rust) lancerer kun og injiceres kun, mens Developer Mode er aktiveret.

settings-dev-horizon-offline = Sæt HORIZON_ LAUNCHER_ DEVELOPER_ OFFLINE=1 (build-from-source / unsigned)

settings-dev-horizon-single-player = Pass -- developer-single-player

settings-dev-horizon-allow-unsigned = Tillad binære filer fra Horizon usigneret eller lokal opbygningsmetode

settings-dev-rss = Launcher proces RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Sidste start faser

settings-dev-phase-preflight = Præflyvning

settings-dev-phase-assets = Aktiver

settings-dev-phase-natives = Indfødte

settings-dev-phase-spawn = Spawn

settings-dev-phase-total = I Alt

settings-dev-ms = { $value } ms

settings-dev-no-launch = Ingen start målt endnu.

settings-dev-history = Udvikler starthistorik

settings-dev-history-desc = Bounded proveniance log for launches made in Developer Mode.

settings-dev-history-clear = Ryd historik

settings-dev-history-clear-confirm = Ryd alle optagede udviklerlanceringer?

settings-dev-history-cleared = Udvikler lancering historie ryddet.

settings-dev-history-empty = Ingen udviklere starter optaget.

settings-dev-history-flags = Flag

settings-dev-config-redacted = Følsomme nøgler og tokens bliver reddet automatisk.

dev-mode-tap-hint = Tryk { $remaining } flere gange for at låse op for udviklertilstand.

dev-mode-disabled = Udviklertilstand deaktiveret.

dev-mode-active = Udvikler Tilstand

dev-mode-badge = Udvikler

settings-dev-master = Aktiver App Developer Mode

settings-dev-master-desc = Master switch til diagnostik, debug flag og Horizon udvikler proveniance. At slå det fra skjuler hvert udviklerværktøj med det samme.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Arbejdsrum v{ $version}

about-host = Host { $os } / { $arch}

about-updates-title = Opdateringer

about-updates-desc = Opdateringer er altid dit valg: TwilightMC aldrig meningsmålinger en server i baggrunden eller installerer noget uden dit klik.

about-updates-deferred = En manuel, kanal-bevidst "Tjek for opdateringer" knappen er på pre-Beta køreplanen. Indtil da skal du bruge udgivelsessiden til at gennemgå tags og tjeksumme.

about-update-channel = Opdater kanal

about-update-check = Søg efter opdateringer

about-update-checking = Checking GitHub Releases…

about-update-current = Nuværende version: { $version}

about-update-latest = Seneste på { $channel }: { $tag}

about-update-newer = En nyere udgave er tilgængelig.

about-update-current-ok = Du er opdateret på denne kanal.

about-update-open = Åbn Udgivelsesside

about-update-notes = Udgivelsesnoter

about-update-error = Opdateringstjek mislykkedes: { $error}

about-update-checksums = Verificér checksums.sha256, før du kører en downloadet build.

about-channels-title = Oversigt over kanalen

about-channel-stable = Stabil

about-channel-stable-desc = Fuldt understøttede udgivelser; fejlrettelser lander kun på den seneste stabile mindreårig.

about-channel-star = Stjerne (Beta)

about-channel-star-desc = Funktionel komplet fryse fra beta gren; kun fejlrettelser og polere land der.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Hurtigt bevægende preview builds; formater og flag kan ændre sig mellem versioner.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Rullende bygge fra main, erstattet på hver push; aldrig lappet.

about-ecosystem-title = Økosystem & understøttelse

about-link-issues = Rapporter en fejl

about-link-crowdin = Crowdin-oversættelser

about-link-cas = tusmørke cas på crates.io

about-link-discord = Discord fællesskab

about-support-title = Frivillig støtte

about-support-desc = TwilightMC er gratis, reklamefri og telemeterfri: kosmetik aldrig sælges. Ko-fi bidrag er frivillige og gå mod fremtidige kode-signering omkostninger.

about-security-title = Sikkerhed & licens

about-security-desc = Binaries er ikke signeret. Kontroller downloads mod checksums.sha256 og gengive dem fra de offentlige GitHub Handlinger arbejdsgange før kører.

about-license-desc = Multi-tier licens: utility kasser (herunder twilight-cas) er Apache-2.0; launcher og app kasser er AGPL-3.0-eller-senere.

about-credits-desc = Kreditter: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin og Twitter Twemoji (CC-BY 4.0); takket være cheryy_on_top og mimoji til inspirationen Blind/Deaf tilgængelighed.

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Auto-Download Java

settings-java-autodownload-desc = Download en verificeret JDK/JRE fra officielle leverandører til den konfigurerede Java Runtimes mappe. Publicerede checksums verificeres før ekstraktion.

java-download-major = Java version

java-download-action = Download & Installer

java-download-working = Downloader Java { $major}.

java-download-done = Installerede Java { $major }: { $path}

java-download-error = Download mislykkedes: { $error}

## Launcher Home

settings-crash-title = Anonyme nedbrudsrapporter

settings-crash-desc = Fra som standard. Intet indsamles eller sendes i baggrunden. Et nedbrud åbner en forhåndsvisning af den redigerede rapport, og du beslutter dig for at kopiere den, åbne et problem, eller sende det.

settings-crash-enabled = Aktiver forhåndsvisning af nedbrudsrapport

settings-crash-prompt = Spørg før afsendelse af en nedbrudsrapport

settings-crash-endpoint = Rapportér slutpunkt

settings-crash-endpoint-hint = Valgfri HTTPS-endepunkt brugt af Send-knappen.

settings-crash-saved = Indstillinger for fejlrapport gemt.

crash-title = Nedbrudsrapport (anonymiseret)

crash-warning = Gennemgå hver linje nedenfor. Intet sendes, medmindre du klikker på Send.

crash-no-endpoint = Intet endepunkt konfigureret — kopier rapporten eller åbn et problem i stedet.

crash-disable = Spørg ikke igen

crash-copy = Kopier rapport

crash-copied = Kopieret til udklipsholder.

crash-issues = Åben issue tracker

crash-send = Send rapport

## Developer debug protocol

crash-sending = Sender…

crash-sent = Rapport sendt.

crash-error = Afsendelse mislykkedes: { $error}

crash-close = Luk

header-back-home = Tilbage til startside

nav-back-home-title = Tilbage til hjemmet

client-oneclient-attribution = EF-modpack fra Polyfrost • Hentet via Modrinth

client-oneclient-attribution-polyfrost = EF-modpack af Polyfrost • Hentet fra CDN Polyfrost

client-oneclient-mc-version = Minecraft version

client-oneclient-fetching = Henter OneClient versioner…

client-oneclient-fetching-detail = Læser det signerede katalog fra Modrinth

client-oneclient-refresh = Opdater OneClient katalog

client-oneclient-empty = Ingen OneClient versioner tilgængelige lige nu.

client-oneclient-install = Installér & Start

client-oneclient-installing = Installerer…

client-oneclient-update = Opdatér & Start

client-oneclient-installed = Installeret { $name}

client-twilightmc-client-title = TwilightMC Klient Modpack

client-twilightmc-client-desc = Officiel vanilla+ optimering og HUD suite

client-twilightmc-client-coming-soon = Kommer Snart

## Accounts

settings-wallpaper = Baggrund

settings-wallpaper-desc = Vis en baggrund bag launcher: Vælg en bundtet scene eller brug dit eget billede.

settings-wallpaper-none = Intet baggrundsbillede

settings-wallpaper-custom = Tilpasset billede

settings-wallpaper-choose-image = Vælg billede

settings-wallpaper-remove = Fjern baggrund

settings-wallpaper-dim = Overlay styrke

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Dusk

settings-wallpaper-preset-ocean = Hav

settings-wallpaper-preset-forest = Skov

settings-emoji-pack = Emoji pakke

settings-emoji-pack-desc = Kunstværket brugt til emoji på tværs af løfteraket. Manglende glyffer falder tilbage til Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter illustrationer · standard

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google trykfil · flad farve

emoji-pack-fluent-3d = Fluent 3D

emoji-pack-hint-fluent-3d = Microsoft illustrationer · blank 3D

emoji-pack-fluent-color = Flydende Farve

emoji-pack-hint-fluent-color = Microsoft illustrationer · flad farve

emoji-pack-fluent-flat = Flydende Flad

emoji-pack-hint-fluent-flat = Microsoft illustrationer · minimal flad

emoji-pack-fluent-high-contrast = Flydende Høj Kontrast

emoji-pack-hint-fluent-high-contrast = Microsoft illustrationer · fed kontrast

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Junctions: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Kopier: { $count}

server-tab-overview = Oversigt

server-tab-analytics = Analyser

server-tab-filesystem = Filsystem

server-tab-snapshots = Snapshots

server-tab-schedules = Tidsplaner

server-tab-resources = Ressourcer

server-tab-settings = Indstillinger

server-tab-activity = Aktivitet

server-overview-loader = Indlæser

server-overview-software = Software

server-overview-version = Version

server-overview-java = Java runtime

server-overview-java-auto = Auto-detekteret

server-overview-port = Port

server-overview-disk-of = { $total}

server-overview-recent = Seneste aktivitet

server-overview-no-activity = Ingen aktivitet registreret endnu.

server-analytics-desc = Live prøver mens serveren kører; historikken opbevares for denne session.

server-analytics-cpu = CPU

server-analytics-memory = Hukommelse (MiB)

server-analytics-disk = Disk

server-analytics-uptime = Oppetid

server-analytics-samples = { $count } prøver

server-analytics-avg = gns.

server-analytics-peak = peak

server-analytics-session = session

server-analytics-empty-title = Ingen prøver endnu

server-analytics-empty = Start serveren for at indsamle live CPU, hukommelse, disk og oppetid prøver.

server-snapshots-desc = Letvægts `snapshots/` point-in-time snapshots (version, størrelse, tidsstempel, note, diff); forskellig fra `backups/`.

server-snapshots-create = Opret Snapshot

server-snapshots-created-toast = Snapshot oprettet.

server-snapshots-empty = Ingen snapshots endnu.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Gendan { $name } over de aktuelle serverfiler?

server-snapshots-restored = Snapshot gendannet — genstart serveren for at anvende.

server-snapshots-delete-confirm = Slet { $name}?

server-schedules-desc = Tilbagevendende opgaver launcheren kører, mens serveren kører.

server-schedules-add = Tilføj Tidsplan

server-schedules-empty = Ingen tidsplaner endnu.

server-schedules-action = Handling

server-schedules-command = Send konsol kommando

server-schedules-snapshot = Opret øjebliksbillede

server-schedules-restart = Genstart server

server-schedules-command-label = Konsol kommando

server-schedules-interval = Hvert sekund

server-schedules-interval-hint = Mindst 10 sekunder.

server-schedules-enabled = Aktiveret

server-schedules-run-now = Kør Nu

server-schedules-executed = Tidsplan udført.

server-schedules-created = Planlæg tilføjet.

server-schedules-deleted = Tidsplan fjernet.

server-schedules-needs-command = Indtast konsolkommandoen der skal sendes.

server-schedules-never = Aldrig

server-schedules-on = Til

server-schedules-off = Fra

server-schedules-toggle = Slå denne tidsplan til/fra

server-schedules-delete-confirm = Slet den { $action } tidsplan?

server-schedules-col-action = Handling

server-schedules-col-interval = Interval

server-schedules-col-last = Sidste kørsel

server-schedules-col-state = Stat

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Planlægger kun ild, mens serveren kører.

server-resources-desc = Visuel server config og de installerede plugins/mods.

server-resources-config = Server konfiguration

server-resources-port = Port

server-resources-max-players = Maks. spillere

server-resources-motd = MOTD

server-resources-difficulty = Vanskelighed

server-resources-gamemode = Gamemode

server-resources-online-mode = Online tilstand

server-resources-online-hint = Online-tilstand afviser ikke godkendte klienter. At slå den fra behøver AuthMeReloaded.

server-resources-saved = Konfiguration gemt — genstart serveren for at anvende.

server-resources-content = Plugins & modifikationer

server-resources-content-empty = Ingen .jar filer installeret endnu.

server-resources-content-hint = Skift en krukke for at aktivere eller deaktivere den; importér rigtige krukker for at tilføje indhold.

server-resources-import = Importér .jar

server-resources-imported = { $count } jar(s) importeret.

server-resources-enabled = Aktiveret

server-resources-disabled = Deaktiveret

server-resources-folder = Mappe

server-settings-identity = Server identitet

server-settings-name = Server navn

server-settings-name-hint = Omdøbning flytter servermappen — stop serveren først.

server-settings-rename = Omdøb

server-settings-renamed = Server omdøbt.

server-settings-maintenance = Vedligeholdelse

server-settings-auto-eula = Acceptér slutbrugerlicensaftalen automatisk

server-settings-auto-eula-hint = Skriver eula=true for hver start.

server-settings-orphan-none = Ingen forældreløs proces.

server-settings-orphan-clean = Ryd op forældreløs

server-settings-danger = Farezone

server-settings-delete-hint = Fjerner servermappen og hver fil inde i den.

server-activity-desc = Persisted revision log af launcher handlinger for denne server (seneste 200 indgange).

server-activity-empty = Ingen aktivitet registreret endnu.

server-activity-col-time = Tid

server-activity-col-event = Begivenhed

server-activity-col-detail = Detalje

server-activity-refresh = Opdater

server-activity-started = Server startet

server-activity-stopped = Server stoppet

server-activity-killed = Server dræbt

server-activity-orphan_cleaned = Renset forældreløs

server-activity-command = Kommando sendt

server-activity-snapshot_created = Snapshot oprettet

server-activity-snapshot_restored = Snapshot gendannet

server-activity-file_modified = Fil ændret

server-activity-file_uploaded = Fil uploadet

server-activity-schedule_executed = Tidsplan udført

server-activity-schedule_failed = Planlægning mislykkedes

server-activity-renamed = Server omdøbt

server-activity-eula = Slutbrugerlicensens indstilling ændret

about-link-tangled = Tvinklet spejl (skrivebeskyttet)

about-credits-emoji = Emoji-kunstværk: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) og Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Auto-Download Java...

java-download-vendor = Forhandler

java-download-image-type = Pakke type

nav-home = Hjem

page-home-title = Hjem

page-home-subtitle = Dit bibliotek et overblik

home-eyebrow = TwilightMC Launcher

home-welcome = Velkommen tilbage, { $name}

home-welcome-guest = Velkommen til TwilightMC

home-resume-hint = Din sidste session: { $name}

home-resume-empty = Vælg en instans for at begynde at spille

home-resume-title = Start den senest spillede instans

home-resume = Genoptag Sidst Spillet

home-recent = Hop Tilbage Ind

home-open-library = Åbn bibliotek

home-play = Afspil

home-open = Åbn

home-open-title = Åbn instansmappen

home-never-played = Afspilles aldrig

home-playtime-minutes = { $count } min spillet

home-playtime-hours = { $count } h spillet

home-no-recent = Ingen nyligt afspillede instanser endnu. Tilføj en fra biblioteket for at komme i gang.

home-discover = Opdag på Modrinth

home-discover-desc = Populære fællesskabsprojekter, hentet efter efterspørgsel. Ingen annoncer, ingen sponsorer.

home-filter-mods = Modifikationer

home-filter-modpacks = Modpacks

home-discover-loading = Indlæser projekter…

home-discover-offline = Offline — Modrinth kunne ikke nås.

home-discover-empty = Intet i tendensen lige nu.

home-retry = Forsøg igen

home-install = Installér

home-installed = Installeret { $name}

home-need-instance = Opret en instans først, og installer mods fra Hjem.

home-view-project = Vis

home-system = System øjebliksbillede

home-servers-card = Servere & P2P

home-servers-card-desc = Administrer dine servere og peer-forbindelser

home-cas-card = CAS plads gemt

home-cas-card-desc = { $size } i den delte linkbutik

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Kun udviklertilstand. Disse endpoints udsætter den lokale launcher-tilstand — bind dem til localhost og kræver en API-nøgle, før du udsætter dem overalt.

settings-dev-debug-http-plain-warning = Almindelig HTTP: trafik er ikke krypteret.

settings-dev-debug-no-auth-warning = Ingen API-nøgle sæt: alle lokale opkaldskilder er betroet.

settings-dev-debug-http-enabled = Aktiver HTTP debug endpoint

settings-dev-debug-protocol-port = Port

settings-dev-debug-http-tls = Brug TLS

settings-dev-debug-http-bind = Bundet til 127.0.0.1 som standard.

settings-dev-debug-mcp-enabled = Aktiver MCP endpoint

settings-dev-debug-mcp-port = MCP- port

settings-dev-debug-mcp-bind = Bundet til 127.0.0.1 som standard.

settings-dev-debug-require-key = Kræv API-nøgle

settings-dev-debug-no-key = Ingen nøgle genereret

settings-dev-debug-generate-key = Generer nøgle

settings-dev-debug-clear-key = Ryd

settings-dev-debug-copy-key = Kopiér

settings-dev-debug-cert = Certifikat

settings-dev-debug-cert-pending = ikke genereret endnu

settings-dev-debug-copy-cert = Kopiér sti

settings-dev-debug-scopes = Læse anvendelsesområder

settings-dev-debug-copy-mcp = Kopiér MCP- konfiguration

settings-dev-debug-protocol-refresh = Opdater

settings-dev-debug-protocol-export = Eksporter spor

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Ingen fejlfindingsbegivenheder taget til fange endnu.

settings-dev-debug-key-generated = API-nøgle genereret.

settings-dev-debug-copied = Kopieret til udklipsholder.

## Packs

packs-delete-title = Fjern { $name}

wizard-modrinth-packs = Modrinth Modpacks

wizard-modrinth-search = Søg Modrinth modpacks…

wizard-technic-packs = Technic Modpacks

wizard-technic-search = Søg i Technic modpacks…

wizard-atlauncher-packs = ATLauncher Modpacks

wizard-atlauncher-search = Søg i ATLauncher modpacks…

wizard-atlauncher-loading = Indlæser ATLauncher modpacks…

wizard-atlauncher-empty = Ingen ATLauncher modpacks matcher denne søgning.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Feed Dyret

wizard-ftb-import-only = FTB pakker er import-kun. Download pakken med FTB App eller fra feed-the-beast. Om og derefter importere arkivet her. TwilightMC bruger ikke en FTB API-nøgle.

wizard-ftb-import-action = Importér en FTB pakke

wizard-pack-version = Version

wizard-pack-install = Installér

wizard-pack-installing = Installerer…

settings-services-pastebin = Pastebin Service

settings-services-pastebin-desc = Valgfri log / crash upload & share. Type, base URL og token er persisted; blank base URL bruger tjenesten standard.

settings-pastebin-type = Indsæt servicetype

settings-pastebin-base-url = Base URL

settings-pastebin-token = API token

settings-pastebin-token-placeholder = valgfri

settings-services-servers = Tjenesteservere

settings-metadata-server = Metadata Server

settings-metadata-server-desc = Brugerdefineret Meta v1 base URL; blank = standard Mojang/Prism/Freesm failover kæde.

settings-assets-server = Aktiver Server

settings-fml-libraries-server = Ældre Fml- Bibliotekerserver

settings-fml-libraries-server-desc = Custom Legacy Forge/FML-biblioteker base URL (Minecraft 1.5.2 og tidligere); blank = default.

settings-user-agent = Bruger Agent

settings-use-default = Brug Standard

settings-services-api-keys = Api Nøgler

settings-msa-client-id = Microsoft Authentication (MSA Klient ID)

settings-msa-client-id-desc = Tilpasset tilsidesættelse; tom = indbygget standard.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = valgfri personlig token

settings-modrinth-token-desc = Valgfri personlig token vedhæftet via Authorization når konfigureret; tom = keyless. Vis aldrig igen efter at have gemt.

settings-technic-key = Technic (Technic API / Platform Key)

settings-technic-api-base = Technic API base URL

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Tjenester gemt.

wizard-curseforge-packs = CurseForge Modpacks

wizard-curseforge-search = Søg i CurseForge modpacks…

wizard-curseforge-keyless = CurseForge har brug for en API-nøgle og aktiveret integration. Konfigurér den i Indstillinger -> Tjenester -> API-nøgler -> CurseForge.

wizard-curseforge-manual-fallback = Åbn i browseren for at downloade manuelt

worlds-browse-curseforge = Gennemse CurseForge Worlds

worlds-curseforge-title = CurseForge Verdener

worlds-curseforge-notice = CurseForge verdener har brug for CurseForge aktiveret + en API-nøgle. Hvis en verden er blokeret for distribution, skal du åbne den i din browser og importere manuelt.

worlds-curseforge-install = Installér

worlds-curseforge-blocked = Blokeret til distribution

worlds-curseforge-installed = CurseForge verden installeret.

settings-pastebin-type-custom = Tilpasset

platform-custom = Tilpasset

platform-import = Importér

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = Modrinth

platform-technic = Teknik

loader-none = Ingen

loader-neoforge = NeoForge

loader-forge = Smedje

loader-fabric = Stof

loader-quilt = Quilt

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Rengøringsrum

loader-legacy-fabric = Ældre Stof

loader-horizon = Horisont (Rust)

browse-search-worlds-curseforge = Søg i CurseForge verdener.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Kun kan downloades

browse-worlds-no-downloadable = Ingen verdener der kan downloades matcher dette filter.

browse-worlds-searching = Søger Forge.

browse-worlds-files-loading = Indlæser verdensfiler.

browse-worlds-select = Vælg en verden for at inspicere den.

browse-worlds-files-empty = Ingen filer listet for denne verden.

browse-worlds-file-version = Verden fil

browse-worlds-download-install = Download & Installér Verden

browse-worlds-installing = Installerer verden.

browse-worlds-blocked-fallback = Denne verden er blokeret for distribution. Åbn dens CurseForge side i din browser for at downloade den manuelt.

browse-worlds-open-page = Åbn CurseForge side

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Blokeret til distribution

download-stage-downloading = Downloader

download-stage-installing = Installerer

download-stage-resolving = Løser

download-stage-extracting = Udpakker

edit-components-loader-version = Loader version: { $version}

edit-components-loader-latest = seneste stabil

edit-loader-title = Skift mod-loader

edit-loader-desc = Opdaterer denne instans metadata. Loader artefakter hentes ved lanceringen. Ingen filer kopieres nu.

edit-loader-horizon-note = Horizon er en indbygget Rust motor og kan ikke skiftes herfra.

edit-select-loader = Mod loader

edit-loader-version = Loader version (tom = seneste stabil)

edit-loader-save = Anvend indlæser

edit-loader-saving = Anvender.

edit-loader-saved = Mod loader opdateret.

edit-vanilla-title = Ingen mod-loader installeret

edit-vanilla-desc = Vanilla og Horizon instanser kan ikke køre mods. Installér Fabric, Quilt, Forge, NeoForge eller en anden understøttet loader i versionskomponenter, og kom derefter tilbage for at tilføje mods.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Installer en mod-loader før du henter mods.

edit-show-incompatible = Vis inkompatibel

edit-sort-enabled = Aktiveret

edit-sort-name = Navn

edit-sort-version = Version

edit-sort-size = Størrelse

edit-sort-modified = Ændret

edit-mods-no-match = Ingen installerede modifikationer matcher dette filter.

edit-mod-actions = Handlinger

edit-mod-details = Mod details

edit-mod-enabled = Aktiveret

edit-mod-disabled = Deaktiveret

edit-mod-description-empty = Denne mod's metadata indeholder ingen beskrivelse.

edit-mod-mc-version = Minecraft

edit-mod-filename = Fil

edit-mod-incompatible-badge = Inkompatibel

edit-mod-incompatible-version = Denne modifikation blev ikke bygget til Minecraft { $version}.

edit-select-mod-hint = Vælg en modifikation for at inspicere dens metadata og aktivere, deaktivere eller slette den.

edit-view-configs = Vis konfigurer

edit-view-configs-title = Åbner instansindstillingsmappen

mod-show-incompatible = Vis inkompatibel

mod-incompatible = Inkompatibel

mod-incompatible-title = Inkompatibel version

mod-incompatible-confirm = Denne version matcher ikke instansens Minecraft version eller loader. Installér den alligevel?

mod-install-anyway = Installér alligevel
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Nogle modifikationer kunne ikke downloades automatisk

curse-blocked-explain = Disse CurseForge mods er blokeret for tredjeparts distribution eller kunne ikke løses. Download dem i din browser, så TwilightMC installerer matchende krukker til minecraft / mods automatisk.

curse-blocked-mod-name = Mod

curse-blocked-open = Åbn

curse-blocked-open-all = Åbn Alle

curse-blocked-downloads-watcher = Ser din downloads-mappe til matchende .jar filer

curse-blocked-watching = Overvåger Downloads

curse-blocked-installed = Installeret

curse-blocked-still-missing = Mangler stadig

curse-blocked-exact-url = Nøjagtig download URL
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Sikkerhedsdata efter Modgrade

modgrade-view-page = Se på Modgrade

modgrade-confirmed-malware = Bekræftet malware

modgrade-warning = Advarsel om sikkerhed

modgrade-blocked-download = Hent blokeret: malware bekræftet på denne platform

modgrade-not-checked = Ikke tjekket

modgrade-offline = Offline: bruger cachede sikkerhedsdata

modgrade-feed-enabled = Modgrade malware feed (offline, nul-telemeter)

modgrade-live-lookup-enabled = Modgrade live projekt opslag (opt-in)

modgrade-settings-section = Modgradér Sikkerhed

settings-instances-source = Instans mappe kilde

settings-instances-source-twilightmc = TwilightMC mappe

settings-instances-source-prism = Prisme / MultiMC mappe

settings-instances-source-freesm = Freesm mappe

settings-instances-source-auto = Auto (foretræk Prism/Freesm)

dialog-export-mrpack = Eksporter Modrinth pakke

filter-mrpack = Modrinth-pakke (.mrpack)

edit-export-mrpack = Eksporter .mrpack

settings-unlocked-secrets = Oplåste Hemmeligheder

settings-unlocked-secrets-desc = Hemmelige temaer, du har opdaget.

settings-secret-theme = Hemmeligt tema

easter-egg-unlocked = Hemmeligt tema låst op: { $name}

badapple-title = Dårligt Apple!!

badapple-play = Afspil

badapple-pause = Pause

badapple-reset = Reset

badapple-close = Luk

badapple-canvas-label = Dårlig Apple silhuet animation

badapple-note = En monokrom silhuet hyldest. Ingen lyd er bundtet.

theme-preset-christmas-dark = Julen Mørk

theme-preset-christmas-light = Jule Lys

settings-seasonal-theme = Sæsontema (Auto Christmas i december)

settings-seasonal-theme-desc = Skift automatisk til jul Mørke eller lys i løbet af december.

settings-seasonal-enabled = Sæsonbestemt tema aktiveret.

settings-seasonal-disabled = Sæsonbestemt tema deaktiveret.

settings-december-banner = Det er December — prøv jul Mørk / Lys?

settings-december-apply = Anvend juletema

settings-december-dismiss = Afvis
# Version Components (Prism-style component stack)

vc-loading = Indlæser komponenter.

vc-filter-placeholder = Filtrer komponenter.

vc-col-name = Navn

vc-col-version = Version

vc-col-type = Type

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mellemliggende Tilknytninger

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Tilpasset

vc-badge-custom = Tilpasset

vc-badge-disabled = Deaktiveret

vc-toggle-enabled = Skift aktiveret

vc-saved = Komponent gemt.

vc-removed = Komponent fjernet.

vc-customized = Komponent tilpasset til en lokal patch.

vc-reverted = Lokal patch tilbageført.

vc-version-changed = Version sat til { $version}.

vc-patch-saved = Patch gemt.

vc-added = Komponent tilføjet.

vc-jarmod-added = Jar mod tilføjet.

vc-install-loader = Installér Loader...

vc-change-version = Ændr Version...

vc-move-up = Flyt Op

vc-move-down = Flyt Ned

vc-remove = Fjern

vc-customize = Tilpas

vc-revert = Gendan

vc-edit-json = Redigér JSON...

vc-add-empty = Tilføj Tom...

vc-add-jarmod = Tilføj til Minecraft.jar...

vc-download-all = Download Alle

vc-reload = Reload

vc-apply = Anvend

vc-add = Tilføj

vc-loader-installed = Indlæser installeret.

vc-loader-note = Matchende mellemled tilknytninger og LWJGL tilføjes automatisk, når det er nødvendigt.

vc-mapping-version = Mellemliggende version (blank = match Minecraft)

vc-mapping-version-hint = match Minecraft

vc-change-version-title = Skift version: { $name}

vc-version-search = Søg i versioner.

vc-version-manual = Eller indtast en version manuelt.

vc-no-versions = Ingen versioner fundet.

vc-type-release = Udgivelse

vc-type-snapshot = Snapshot

vc-type-old-beta = Gammel Beta

vc-type-old-alpha = Gammel Alfa

vc-recommended = anbefalet

vc-detail-kind = Venlig

vc-detail-local-patch = Lokal programrettelse

vc-detail-requires = Kræver

vc-edit-json-hint = Redigering af den lokale patches/<uid>.json override. UID kan ikke ændres.

vc-empty-name = Komponent navn

vc-download-all-done = Hentede { $count } komponenter.

vc-detail-provenance = Proveniens

vc-provenance-upstream = Upstream Meta

vc-detail-conflicts = Konflikter

common-copied = Kopieret

server-copy-failed = Kunne ikke kopiere

server-state-crashed = Nedbrudt

server-section-minecraft = Minecraft

server-tab-software = Software

server-tab-plugins = Plugins

server-address = Server Adresse

server-backups-open = Åbn

server-snapshots-note = Bemærkning

server-snapshots-meta = Version / filer

server-snapshots-created = Snapshot oprettet.

server-software-desc = Skifter, opgradere, nedgradere, eller geninstallere serversoftware og Minecraft version på plads. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, og `eula.txt` er bevaret.

server-software-current = Aktuel

server-software-label = Server software

server-software-version = Minecraft version

server-software-loader-version = Loader version (valgfri)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` bevares; den barske artefakt er genløst.

server-software-blocked-running = Stop serveren, før du ændrer software.

server-software-applying = Anvender.

server-software-apply = Anvend software

server-software-updated = Serversoftware opdateret.

server-plugins-desc = Administrer `.jar`s i `plugins/` (Paper/Purpur/Velocity) eller `mods/` (Fabric/Forge/NeoForge); aktivér/deaktivere (`.jar.disabled`), uploade, slette og 1-klik installere fra Modrinth. Modgrade sikkerhed kontrolleret.

server-plugins-add-local = Upload .jar

server-plugins-empty = Ingen plugins/mods installeret.

server-plugins-added = Plugin tilføjet.

server-plugins-installed = Plugin installeret.

server-plugins-delete-confirm = Slet { $name}?

server-plugins-enable = Aktiver

server-plugins-disable = Deaktivér

server-plugins-search-placeholder = Søg Modrinth plugin / mods...

server-plugins-no-results = Ingen resultater.

server-plugins-install = Installér

server-stop = Stop

security-passed = Sikker / Bestået

security-warning = Advarsel

security-confirmed-malware = Bekræftet Malware

security-unverified = Ubekræftet / tømt

security-not-checked = Ikke tjekket

security-scan-safety = Skan Sikkerhed

security-scan-plugins-safety = Scan Plugins Sikkerhed

security-scanning = Scanning.

security-scanned = Sikkerhedsscanning fuldført.

security-scan-failed = Scanning mislykkedes.

security-attribution = Sikkerhedsdata efter Modgrade.

security-section = Sikkerhed & Malware Scanning

security-offline-note = Offline malware.json feed bruger nul per-mod telemeter; live opslag kun forespørgsler offentlige Modrinth / CurseForge ID'er eller valgte fil hashes når udløst.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Verifikation af Modrinth hash (version_file SHA-1)

security-block-malware = Bekræftet malware kan ikke downloades.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & Hukommelse

inst-settings-tab-window = Vindue & Konsol

inst-settings-tab-env = Miljø & Kommandoer

inst-settings-tab-notes = Noter

inst-settings-override = Tilsidesæt Globale Indstillinger

inst-settings-reset = Nulstil til globale standarder

inst-settings-save = Gem Indstillinger

inst-settings-saved = Indstillingerne er gemt.

inst-settings-reset-done = Instans tilsidesætter nulstilling til globale standardværdier.

inst-settings-loading = Indlæser instansindstillinger...

inst-settings-save-failed = Kunne ikke gemme instansindstillinger.

inst-settings-using-global = Brug af globale launcher-indstillinger.

inst-settings-java-title = Java Installation

inst-settings-java-select = Opdagede Java Runtime

inst-settings-java-auto = Auto-detektering / global standard

inst-settings-java-path = Brugerdefineret Java Kørbar

inst-settings-java-path-placeholder = Sti til kørbar javaw / java

inst-settings-java-browse = Gennemse...

inst-settings-java-skip-compat = Overspring Java kompatibilitetskontrol

inst-settings-memory-title = Hukommelse Og Affaldsopsamler

inst-settings-memory-min = Minimum Hukommelse (MiB)

inst-settings-memory-max = Maksimal Hukommelse (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Standard

inst-settings-gc-auto = Automatisk

inst-settings-gc-zgc = Generationel ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikar's G1GC

inst-settings-gc-custom = Tilpasset

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Argument- Programname

inst-settings-jvm-mode-replace = Erstat globale JVM args

inst-settings-jvm-mode-append = Tilføj til globale JVM args

inst-settings-jvm-args-placeholder = f.eks. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Spil Vindue

inst-settings-window-maximized = Start Maksimeret / Fuldskærm

inst-settings-window-width = Vindue Bredde (px)

inst-settings-window-height = Vindue Højde (px)

inst-settings-console-title = Konsol & Konto

inst-settings-console-inherit = Nedarv global

inst-settings-console-yes = Ja

inst-settings-console-no = Nej

inst-settings-show-console = Vis konsol mens du kører

inst-settings-auto-close-console = Auto-luk konsollen, når spillet afsluttes rent

inst-settings-account-label = Foretrukken Konto

inst-settings-account-global = Brug aktiv global konto

inst-settings-env-title = Miljø Variabler

inst-settings-env-desc = Brugerdefinerede miljøvariabler videregivet til Minecraft børneprocessen.

inst-settings-env-key = Variabel Navn

inst-settings-env-value = Værdi

inst-settings-env-add = Tilføj Variabel

inst-settings-env-empty = Ingen miljøvariabler pr. instans.

inst-settings-commands-title = Start Kommandoer Og Kroge

inst-settings-commands-warning = Sikkerhedsnote: Wrapper, pre-launch, og post-exit kommandoer udfører direkte med dine lokale brugerrettigheder. Indtast kun kommandoer du stoler på.

inst-settings-wrapper-cmd = Indpakning Kommando

inst-settings-wrapper-placeholder = fx gamemoderun eller mangohud --dlsym

inst-settings-prelaunch-cmd = For-start Kommando

inst-settings-prelaunch-placeholder = Kører før Minecraft starter (ikke-nul exit afbryder opstart)

inst-settings-postexit-cmd = Kommando Efter Afgang

inst-settings-postexit-placeholder = Kører efter Minecraft udgange

inst-settings-commands-vars-hint = Tilgængelige variabler: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Instans Noter

inst-settings-notes-desc = Personlige noter, modpack påmindelser eller server adresser for denne instans.

inst-settings-notes-placeholder = Skriv noter til denne instans...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Optimér & deduplikér automatisk efter installationer

cas-auto-deduplicate-desc = Kører ikke- blokerende baggrundsdeduplikering af mods/, ressourcepacks/, og shaderpacks/ i den globale CAS butik, når nulkopiering er aktiveret.

security-partly-checked = Delvist Tjekket

security-modgrade-lookup = Modgradér Opslag

security-modgrade-lookup-title = Kør kontrol af modulprojekt opslag af API

security-modgrade-looking-up = Ser op...

security-modgrade-lookup-done = Modgrade opslag komplet ({ $count } element(er) kontrolleret).

security-modgrade-lookup-failed = Modgradopslag mislykkedes.

security-modgrade-view-page = Se på Modgrade
