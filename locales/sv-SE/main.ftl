# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Avbryt

common-save = Spara

common-close = Stäng

common-open = Öppna

common-reset = Reset

common-restore = Återställ

common-delete = Radera

common-clear = Rensa

common-copy = Kopiera

common-rename = Döp om

common-back = Tillbaka

common-next = Nästa

common-add = Lägg till

common-retry = Försök igen

common-refresh = Uppdatera

common-loading = Laddar…

common-unknown = okänd

common-none = ingen

common-on = på

common-off = av

common-active = Aktiv

common-default = standard

common-custom = anpassad

common-ok = Ok

backend-unavailable = Tauri backend är inte tillgänglig i denna förhandsgranskning.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Varning

alert-cancel = Avbryt

alert-ok = Ok

toast-dismiss = Klicka för att avfärda

toast-region-label = Aviseringar

toast-logs-copied = Loggar kopierade till urklipp.

toast-copy-failed = Kopiering misslyckades: { $error}

toast-launch-failed = Launch misslyckades: { $error}

toast-renamed = Döp om till { $name}.

toast-rename-failed = Namnbyte misslyckades: { $error}

toast-exported-twpack = Exporterade { $name } som .twpack.

toast-export-failed = Export misslyckades: { $error}

toast-shortcut-created = Genväg skapad: { $path}

toast-shortcut-failed = Genvägen misslyckades: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Instanser

nav-servers = Servrar & P2P

nav-downloads = Nedladdningar

nav-settings = Inställningar

nav-accounts = Konton

nav-add-instance = Lägg till instans

nav-manage-accounts = Hantera konton

nav-manage-signin = hantera och logga in

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Komprimera sidofält

nav-back-instances-title = Tillbaka till instansbiblioteket

mode-launcher = Lansering

mode-client = Klient

status-ready = Redo

status-launching = Kör { $name }…

status-launching-server = Kör { $name } → { $server }…

status-launching-world = Kör { $name } → värld "{ $world }"…

status-launch-failed = Starten misslyckades

status-modpack-installed = Modpack installerat.

status-instance-trash = Instans flyttad till papperskorgen.

status-instance-deleted = Instans borttagen.

status-moved-group = Flyttade { $name } till { $group}.

status-ungrouped = { $name } är ungrouped.

status-copied = Kopierade { $name}.

status-copy-failed = Kopiering misslyckades: { $error}

status-renamed = Döp om { $name } till { $newName}.

status-exported = Exporterad till { $path}.

status-packing = Förpackning med 7z…

status-shortcut-created = Genväg skapad: { $path}

status-instance-created = Exempel { $name } skapades.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Filväljaren är inte tillgänglig i detta bygge.

status-java-saved = Java-inställningar sparade.

status-folders-updated = Mappar uppdaterade.

status-staging-cleaned = Mellanlagring rengöras.

page-instances-title = Instanser

page-instances-subtitle = Ditt bibliotek — öppna guiden eller släpp ett paket.

page-servers-title = Servrar & P2P

page-servers-subtitle = Skapa och kör lokala servrar med Minekube Connect-tunneln.

page-downloads-title = Nedladdningar

page-downloads-subtitle = Direkt nedladdningar mark i en senare milstolpe.

header-back-instances = Tillbaka till instanser

action-add-instance = Lägg till instans

action-instance-folder = Instans mapp

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Inställningar

filter-instances = Filtrera instanser…

console-title = Konsollåda (realtidsloggar)

console-running = kör

console-clear = Rensa

console-copy = Kopiera

console-kill = Döda

console-hide = Dölj

console-collapse = Komprimera konsol

console-expand = Expandera konsol

console-collapse-short = Komprimera

console-kill-title = Döda spelprocessen

console-empty = Spelutdata visas här när du startar.

console-kill-requested = döda begärda

console-exit-code = Launcher upptäckte att processen hade avslutats, med avslutningskoden { $code }, eller 0x{ $hex}.

## Instance grid and card

grid-aria = Instanser

grid-no-match = Inga instanser matchar "{ $query}".

grid-empty-title = Inga instanser ännu

grid-empty-body = Skapa en från en versionslista eller släpp en .mrpack / .twpack in i guiden.

grid-add = Lägg till instans

instance-never-played = Spelas aldrig

instance-menu = Meny

instance-play = Spela

instance-edit = Redigera instans

instance-open-folder = Öppna mapp

instance-view-logs = Visa loggar

instance-delete = Radera

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, spelade senast på { $date }, spelade totalt för { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } installerad

instance-name = Instans namn

## Instance context panel

ctx-aria = Valda instansdetaljer

ctx-close-title = Stäng panel (Esc)

ctx-close-aria = Tydlig markering och stäng instanspanelen

ctx-change-icon-title = Ändra instans-ikon

ctx-change-icon-aria = Ändra ikonen för denna instans

ctx-rename-title = Döp om instans

ctx-rename-aria = Döp om instans

ctx-group = Grupp

ctx-launch-title = Starta { $name}

ctx-launch-running = Ett spel körs redan

ctx-kill-title = Stoppa det pågående spelet

ctx-change-group-title = Flytta denna instans till en annan grupp

ctx-group-none = Ingen grupp

ctx-new-group = Ny grupp…

ctx-add-group = Lägg till

ctx-folder-title = Öppnar instans-mappen

ctx-folder-unknown = Okänd lagring

ctx-export-zip-title = Exportera denna instans som en .zip

ctx-export-twpack-title = Exportera denna instans som en komprimerad .twpack (7z)

ctx-copy-title = Klona denna instans

ctx-shortcut-title = Skapa en genväg på skrivbordet som startar den här instansen

action-launch = Starta

action-kill = Döda

action-edit = Redigera

action-change-group = Ändra grupp

action-folder = Mapp

action-export = Exportera

action-export-twpack = Export .twpack

action-copy = Kopiera

action-delete = Radera

action-shortcut = Skapa genväg

action-rename = Döp om

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } hour
       *[other] { $hours } hours
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } minut
       *[other] { $minutes } minuter
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } second
       *[other] { $seconds } sekunder
    }

## Client mode

client-no-account = Inget konto valt

client-no-account-body = Välj eller skapa ett konto för att se din karaktär här.

client-open-accounts = Öppna kontoansvarig

client-skin-title = Byt ut skalet PNG

client-cape-title = Byt ut udden PNG

client-reset-title = Tillbaka till standardutseendet

client-skin = Hud…

client-cape = Kap…

client-reset = Reset

client-quick-launch = Snabb lansering

client-no-instances = Inga instanser ännu

client-console-title = Öppna konsollådan

client-console = Konsol

client-launch = LAUNKA SPEL

client-game-running = SPELRÅNG…

client-no-instance = ingen instans vald

client-my-servers = Mina servrar

client-servers-note = bara du bestämmer vad som bor här

client-join = Gå med

client-join-title = Gå med { $address } med { $instance}

client-remove-pin = Ta bort från mina servrar

client-no-pins = Inga fästa servrar ännu — lägg till en nedan.

client-pin-name = Namn

client-pin-address = host.or.ip[:port]

client-pin = Fäst

client-pin-invalid = Adressen måste vara ett värdnamn (valfritt värd:port).

accounts-overview = Översikt

accounts-add = Lägg till konto

accounts-saved = Sparade konton

accounts-sections-aria = Konton sektioner

accounts-overview-title = Konto översikt

accounts-overview-desc = Karaktären lanserar användning, med mössa/jackan ytterlager ingår.

accounts-preview-title = Förhandsgranska { $name}

accounts-active-badge = AKTIV

accounts-uuid = Profil UUID

accounts-skin-source = Skinn källa

accounts-cape = Kappa

accounts-renewable = Förnybar token

accounts-skin-default = standard (Steve/Alex)

accounts-skin-custom = anpassat skal

accounts-cape-custom = anpassad cape

accounts-none = ingen

accounts-token-yes = ja — tyst uppdatering tillgänglig

accounts-token-no = nej

accounts-empty-title = Ännu inga konton

accounts-empty-body = Lägg till en offline-profil, logga in med Ely.by eller Microsoft, eller peka på valfri anpassad Yggdrasil-server — allt lever i avsnittet Lägg till konto.

accounts-add-one = Lägg till ett konto

accounts-add-title = Lägg till konto

accounts-add-desc = Offline-profiler, Ely.by (webbläsare eller enhetskod), Microsoft och anpassade Yggdrasil-servrar.

accounts-saved-title = Sparade konton

accounts-saved-desc = Ställ in den aktiva profilen, förnya tokens tyst, redigera skinn — eller ta bort konton.

account-type-offline = Offline

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Hud & udde

account-refresh-title = Förnya detta kontos token tyst

account-refreshing = Uppdaterar…

account-refresh = Uppdatera token

account-set-active = Ange aktiv

account-remove = Radera

accounts-remove-confirm-title = Ta bort { $name}?

accounts-remove-confirm = Detta konto och dess sparade huddata kommer att tas bort från launchern. Du kan lägga till det igen senare.

accounts-removed = Konto borttaget

account-no-accounts = Inga konton ännu — lägg till en ovan.

account-skin-label = Utseende:

account-cape-label = Kap:

account-editor-save = Spara

account-editor-clear = Rensa

choose-skin = Välj ett skin PNG

choose-cape = Välj en cape PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Offline

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Anpassad

signin-offline-placeholder = Offline användarnamn (3-16 bokstäver, siffror, _)

signin-offline-uuid = JVM UUUID v3 förhandsgranskning:

signin-offline-note = Inget lösenord, ingen validering — spelet körs som detta användarnamn med en deterministisk offline UUUID.

signin-add = Lägg till

signin-ms = Logga in med Microsoft

signin-ms-note = En enhetskod öppnar inloggningen på microsoft.com/link — inget lösenord går någonsin in i launchern.

signin-requesting = Begär en enhetskod…

signin-enter-code = Ange denna kod vid

signin-device-code = Enhetskod

signin-copied = Kopierad

signin-copy-code = Kopiera kod

signin-restart = Starta om

signin-waiting = Väntar på att du ska slutföra inloggningen i…

signin-signed-in = Inloggad - konto sparat.

signin-ely-done = Inloggad - Ely.by kontot sparas och är aktivt.

signin-another = Logga in ett annat konto

signin-ely-title = Logga in med Ely.by

signin-ely-browser = Logga in med webbläsaren (rekommenderas)

signin-ely-waiting = Väntar på webbläsaren…

signin-ely-browser-note = Öppnar account.ely.by i din webbläsare och returnerar automatiskt — inget lösenord någonsin kommer in i launchern.

signin-ely-device = Använd en enhetskod istället

signin-ely-open = Öppna sidan

signin-ely-classic = Klassisk inloggning (fallback) — användarnamn & lösenord

signin-ely-classic-note = Din hud, cape och UUID kommer direkt från Ely.by. Startar injicera SHA-256 verifierade authlib-injektoragent som syftar till authserver.ely.by — ingen URL att konfigurera.

signin-username-email = Ely.by användarnamn eller e-post

signin-password = Lösenord

signin-signing-in = Loggar in…

signin-sign-in = Logga in

signin-custom-url = Server-URL (authlib-injektor)

signin-custom-username = Användarnamn (3-16 bokstäver, siffror, _)

signin-skin-png = Skin PNG:

signin-cape-png = Kap PNG:

signin-add-custom = Lägg till anpassat konto

signin-custom-note = Launcher automatiskt hämtar SHA-256 verifierade authlib-injektoragent till <shared>/libraries/ vid nästa lansering av detta konto.

## Settings

settings-sections-aria = Inställningar sektioner

settings-back-title = Tillbaka till instansbiblioteket

settings-appearance = Utseende

settings-java = Java & minne

settings-horizon = Horizon Motor

settings-storage = Mappar

settings-api = Tjänster

settings-accessibility = Tillgänglighet

settings-about = Om & Uppdateringar

settings-accounts-title = Öppna sidan för dedikerade konton

settings-appearance-title = Utseende

settings-appearance-desc = Temaläge och accent som återger hela launcher.

settings-theme = Tema

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Mörk mark

settings-light-ground = Lätt jord

settings-accent = Accent färg

settings-icon-pack = Ikon pack

settings-icon-pack-desc = Den glyph som används över bärraketen. Flytande (Auto) följer temat.

pack-hint-fluent-auto = Freesm flytande · följer temat

pack-hint-fluent = Freesm Flytande · ljust bläck

pack-hint-fluent_dark = Freesm Flytande · vitt bläck

pack-hint-breeze_dark = Prism · KDE Breeze mörk

pack-hint-breeze_light = Prism · KDE Breeze ljus

pack-hint-pe_colored = Prisma · fullfärg PE

pack-hint-twemoji = Emoji glyfer · det klassiska utseendet

theme-preset-twilight-dark = Skymning Mörk

theme-preset-twilight-light = Skymning Ljus

theme-preset-catppuccin-latte = Catppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Mörk Gruvbox

theme-preset-gruvbox-light = Gruvbox ljus

theme-preset-high-contrast = Hög kontrast

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Flytande ljus

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Bris mörk

icon-pack-breeze_light = Bris ljus

icon-pack-pe_colored = Prisma PE färgad

icon-pack-twemoji = Twemoji

settings-custom-theme = Skapa ett anpassat tema

settings-custom-theme-desc = Bygg din egen palett; det bor i denna webbläsare och ansluter rutnätet ovan.

settings-theme-name = Tema namn

settings-ground-type = Typ av mark

settings-dark = Mörk

settings-light = Ljus

settings-token-bg1 = Täcke

settings-token-bg2 = Yta

settings-token-bg3 = Subtila

settings-token-border1 = Border

settings-token-fg1 = Text

settings-token-fg2 = Tystad text

settings-token-accent1 = Accent

settings-token-accent2 = Stjärnans accent

settings-token-color-label = { $label } färg

settings-token-hex-label = { $label } hex

settings-clone-theme = Klona aktivt tema

settings-save-theme = Spara tema

settings-import-export = Importera / exportera

settings-theme-json = Klistra in ett exporterat tema JSON här

settings-export-draft = Exportera utkast

settings-import-json = Importera från JSON

settings-clone-title = Kopiera det aktiva temats färger till byggaren

settings-export-title = Skriver byggarens utkast till fältet

settings-import-title = Sparar JSON i fältet som ett anpassat tema och tillämpar det

settings-custom-loaded = Laddade det aktiva temat tokens — tweak och spara.

settings-theme-saved = Sparade ”{ $name}”.

settings-theme-deleted = Tema borttaget.

settings-theme-exported = Tema JSON skriven nedan — kopiera den för att dela.

settings-theme-expected = Förväntade sig ett temaobjekt.

settings-theme-imported = Importerade ”{ $name}”.

settings-theme-import-failed = Importen misslyckades: { $error}

settings-delete-theme = Ta bort { $name}

settings-language = Språk

settings-language-desc = Välj språk för launcher. Ändringar gäller omedelbart.

language-en-US = Svenska (US)

language-vi-VN = Tie<unk> <unk> ng Vie<unk> t (pågår)

settings-language-translations-title = Hjälp till att översätta TwilightMC

settings-language-fluent-desc = Alla strängar är Project Fluent .ftl filer i lokaler/<lang>/main.ftl. Översättningar är community-drivna på Crowdin — saknade språk faller tillbaka till engelska.

settings-crowdin = Översätt på Crowdin

settings-java-title = Java & minne

settings-java-desc = Vilken JVM kör spelet och hur mycket minne det får.

settings-java-runtime = Körtid för Java

settings-java-auto = Automatisk upptäckt (rekommenderas)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Anpassad — { $path}

settings-java-probing = Probing system rötter…

settings-java-none = Inga körtider upptäckta.

settings-java-rescan = Rescan JREs

settings-java-browse = Bläddra / Lägg till anpassad Java…

settings-java-checking = Kontrollerar…

settings-java-apply = Tillämpa

settings-java-active = Aktiv körtid:

settings-java-auto-lower = Auto-upptäckt

settings-java-not-applied = (val tillämpas inte än)

settings-java-added = Lade till Java { $major } ({ $version})

settings-java-applied = Tillämpad. Startar kommer att använda denna körtid.

settings-java-reverted = Återgått till auto-upptäckt.

settings-java-active-badge = aktiv

settings-memory-title = Fördelning av minne

settings-memory-hint = 0 = launcher default. Rekommenderat: 2048–4096.

settings-save-java = Spara Java-inställningar

settings-gc-preset = Förinställd sophämtare

settings-gc-default = Standard (JVM standard)

settings-gc-auto = Auto (smart)

settings-gc-zgc = Generell ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikars G1GC

settings-gc-custom = Anpassad

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Live JVM-flaggor förhandsgranskning

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Välj en Java körbar

filter-java = Java

settings-horizon-title = Horizon Motor

settings-horizon-desc = Den infödda rost motorn. Instanser som skapats med Horizon Loader kör vaniljvärldar utan JVM; launchern laddar ner och verifierar Mojangs tillgångar i den delade butiken innan varje lansering. Den binära är aldrig buntas — peka launcher på din egen bygga.

settings-horizon-store = horizon-resources/ + tillgångar/objekt/…

settings-horizon-binary = Horisont binär

settings-horizon-placeholder = C:\Horizon\horizon.exe (tom = inte konfigurerad)

settings-horizon-browse = Bläddra…

settings-horizon-save = Spara

settings-horizon-configured = Konfigurerad

settings-horizon-not-configured = Inte konfigurerad

settings-horizon-missing = (filen hittades inte)

settings-horizon-saved = Sparad. Horisontininstanser kommer att starta med denna binär.

settings-horizon-cleared = Rensad. Horisont instanser kan inte starta förrän en binär är inställd.

settings-horizon-contract = Starta kontrakt:

settings-horizon-contract-note = Horizon utgångar strömmar in i konsollådan; att stoppa motorn använder samma process-träd döda som Java fall.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Identifiera installerad

settings-horizon-detected = Upptäckta byggen

settings-horizon-none-detected = Ingen lokal byggnation hittades.

settings-horizon-use = Använd

settings-horizon-releases = Tillgängliga utgåvor

settings-horizon-latest = Senaste stabila

settings-horizon-install = Installera utgåva

settings-horizon-installed = Installerad { $tag }. Det är nu den aktiva Horizon binären.

settings-horizon-no-platform = Det finns ingen publicerad bygg för denna plattform.

dev-mode-unlocked = Utvecklarläget är upplåst.

settings-dev-title = Utvecklare

settings-dev-desc = Avancerade diagnostik- och felsökningsverktyg för launcher och mod utvecklare. Förändringar här påverkar varje JVM-lansering.

settings-dev-hint = TwilightMC version

settings-dev-mode = Utvecklarläge

settings-dev-mode-desc = Avslöjer utvecklarverktyg och möjliggör WebView inspektor genväg (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modding & Debugging

settings-dev-jdwp = JDWP avlusare (JVM startar)

settings-dev-jdwp-port = JDWP port

settings-dev-mixin = Export av felsökningar + loggning av verbose

settings-dev-filesystem = Filsystem & CAS diagnostik

settings-dev-symlinks = Oprivilegierade symlänkar

settings-dev-symlinks-na = Ej tillämplig på denna plattform

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Länk strategi

settings-dev-refresh = Uppdatera diagnostik

settings-dev-storage = Lagring och mellanlagring

settings-dev-inspect-config = Inspektera twilight_config.json

settings-dev-config-title = Raw launcher konfiguration

settings-dev-close = Stäng

dev-actions-title = Åtgärder för utvecklare

dev-copy-command = Kopiera Raw Launch-kommando

dev-copy-id = Kopiera instans ID / Slug

dev-copy-path = Kopiera lagringssökväg

dev-copied-command = Rå startkommando kopierat.

dev-copied-id = Instans ID kopierad.

dev-copied-path = Lagringssökväg kopierad.

settings-choose-horizon = Välj Horizon motor binär

filter-executable = Körbar

settings-folders-title = Mappar

settings-folders-desc = Om instanser, bibliotek, moddar och nedladdningar lever. Blanka ingångar hålla standard under appens datamapp.

cas-title = Globala CAS & nollkopieringslänkar

cas-desc = En delad innehållsadress butik (uv-stil) deduplicerar mod burkar över instanser medan lanseringen fortsätter att arbeta — mods länk in från CAS istället för att duplicera.

cas-enable = Använd CAS hardlinks/symlinks/junctions

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = CAS-storlek: { $size}

cas-refresh = Uppdatera

cas-optimize = Optimera & Deduplicera instanser

cas-done-deduplicate = Optimerad { $files } fil(er) — återvunnen { $size}.

cas-gc = Rensa oanvänd cache (GC)

cas-done-gc = Tog bort { $count } oanvända CAS-blob(s) ({ $size } återkallade).

settings-app-data = App datamapp

settings-open-app-data = Öppna appdatamappen i filutforskaren

settings-folder-default = (standard)

settings-folder-custom = (anpassad)

settings-folder-reset-title = Tillbaka till standard app-data underkatalog

settings-folder-pick = Välj en katalog

settings-folder-open = Öppna den här mappen i utforskaren

settings-staging = Utmärkelse: { $path}

settings-purge = Rensa mellanlagring

settings-purge-title = Rensar mellanlagring området

settings-purge-running = Otillgänglig medan ett spel körs

settings-folder-instances = Instanser

settings-folder-instances-hint = Instansbibliotek; antar en befintlig Prism eller FreesmLauncher butik när den finns

settings-folder-shared = Delade bibliotek & tillgångar

settings-folder-shared-hint = Konstnärsbiblioteket lanserar dra från

settings-folder-versions = Versioner

settings-folder-versions-hint = Version metadata & burkar

settings-folder-mods = Mods

settings-folder-mods-hint = Mapp för Central mods / cache

settings-folder-icons = Ikoner

settings-folder-icons-hint = Egna instans-ikoner

settings-folder-java = Java körtider

settings-folder-java-hint = Auto-hämtad Java

settings-folder-skins = Skinn

settings-folder-skins-hint = Lokala skinn & gratis capes butik

settings-folder-downloads = Nedladdningar

settings-folder-downloads-hint = Nedladdningar & tillfällig mellanlagring

settings-folder-servers = Servrar

settings-folder-servers-hint = Serverhanterarens rot (en mapp per server)

settings-api-title = Tjänster

settings-api-desc = Valfria nycklar för tredje parts API:er. launchern fungerar helt utan dem — varje standardflöde är nyckelfri.

settings-cf-key = CurseForge API-nyckel

settings-cf-configured = (konfigurerad)

settings-cf-not-set = (ej angiven)

settings-cf-desc = Valfritt: få din egen nyckel från CurseForge för Studios, eller få en via Freesm Launcher om du föredrar. Används av webbläsaren CurseForge i appen och för att automatiskt ladda ner moddar från importerade CurseForge paket, sparade lokalt och aldrig buntade.

settings-cf-enabled = Aktivera CurseForge integration

settings-cf-enabled-hint = Stänger av alla CurseForge API-samtal. Keyless import och Modrinth nedladdningar fortsätter att fungera.

settings-cf-get-key = Få din CurseForge API-nyckel på console.curseforge.com

settings-cf-placeholder-saved = •••••••••••••• (sparad – klistra in en ny nyckel för att ersätta)

settings-cf-placeholder = Klistra in din CurseForge API-nyckel

settings-cf-save-title = Spara CurseForge API-nyckel (blankt rensar den)

settings-cf-saved = Sparad. Importerade CurseForge paket kommer att lösa sina mod nedladdningar.

settings-cf-cleared = Rensad. Flödet med nollnyckel (Modrinth core mods + manuell import) förblir aktivt.

settings-a11y-title = Tillgänglighet

settings-a11y-desc = Hjälpmedel profiler som anpassar förslag, installerar och pre-launch setup för skärmläsare och bildtextanvändare.

settings-blind-title = Blind läge

settings-blind-desc = Skärmläsare och ljudnavigering. Förslag Minecraft Access och rumsliga-ljud-mods på Fabric; Tyg rekommenderas starkt över Vanilla eller Horizon.

settings-blind-aria = Blind Mode (skärmläsare och ljudnavigering): föreslår Minecraft Access på tyg och rekommenderar tyg över Vanilla eller Horizon

settings-blind-toggle = Växla blind-läge

settings-deaf-title = Döva läge

settings-deaf-desc = Stängda bildtexter och visuella ljud ledtrådar. Genomför showUndertexter:true in options.txt före varje lansering och föreslår visuell-ljud Tyg mods.

settings-deaf-aria = Döva läge (stängda bildtexter och visuella ljud ledtrådar): upprätthåller showUndertexter sant in options.txt före lanseringen och föreslår visuell-ljud Fabric mods

settings-deaf-toggle = Växla dövläge

settings-a11y-status = Blindläge är { $blind }. Dövläget är { $deaf}.

settings-about-title = Om & Uppdateringar

settings-about-desc = Bygg info och projektlänkar.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = GitHub repository

settings-releases = Utgåvor (stabila versioner)

settings-report = Rapportera ett problem

settings-kofi = Stöd för Ko-fi

settings-about-footer = En öppen källkod Minecraft bärraket. Vanilla, tyg och quilt idag, fler lastare landar i senare milstolpar.

## Edit instance

edit-sections-aria = Instans sektioner

edit-back = Tillbaka till startsidan

edit-components = Versionskomponenter

edit-mods = Mods

edit-screenshots = Skärmdumpar

edit-logs = Loggar

edit-settings = Inställningar

edit-components-title = Versionskomponenter

edit-components-desc = Versionsstack den här instansen startar med.

edit-components-mc = Minecraft { $version}

edit-components-loader = Loader: { $loader}

edit-components-last = Senast spelad: { $date}

edit-components-never = aldrig

edit-components-future = Versionskomponentbyte (upp/nedgradera med progression) landar i en senare milstolpe.

edit-mods-desc = Varje jar i den här instansens mods-mapp; växlar döper om den på plats.

edit-mods-installed = Installerad ({ $count})

edit-filter-mods = Filtret installerade mods…

edit-get-more-mods-title = Bläddra och installera moddar direkt från Modrinth

edit-get-more-mods = Få fler Mods

edit-enable = Aktivera

edit-disable = Inaktivera

edit-delete-mod = Ta bort { $name}

edit-mods-loading = Laddar mods…

edit-mods-empty = Inga moddar installerade — använd Lägg till Mod för att plocka .jar-filer, eller få fler Mods.

edit-add-mod = Add Mod

edit-open-mods = Öppna Mods Mapp

edit-open-mods-title = Öppnar mappen instans moddar

edit-worlds = Världar

edit-worlds-title = Världar

edit-worlds-desc = Enspelarvärldar i minecraft/sparar. Säkerhetskopior är zip-arkiv i exempelvis säkerhetskopieringsmapp.

worlds-installed = Världar ({ $count})

worlds-launch = Spela

worlds-launch-title = Starta spelet rakt in i { $name}

worlds-backup = Säkerhetskopiera

worlds-backup-title = Zips { $name } in i säkerhetskopieringsmappen

worlds-backup-done = Säkerhetskopierade { $name } → { $path}

worlds-loading = Laddar världar…

worlds-empty = Inga världar ännu – skapa en i spelet och den dyker upp här.

worlds-backups = Säkerhetskopior ({ $count})

worlds-backups-empty = Inga säkerhetskopior ännu — använd Backup för att zippa en värld.

worlds-open-backups = Öppna säkerhetskopieringsmappen

worlds-open-backups-title = Öppnar instans säkerhetskopieringsmappen

worlds-restore-title = Återställer världen inuti { $name } tillbaka till mappen sparar

worlds-restore-confirm-title = Återställ denna säkerhetskopia?

worlds-restore-confirm = Återställa världen inuti { $name } ersätter den nuvarande världsmappen med samma namn. Spelet bör inte köras.

worlds-restore-done = Återställde världen från { $name}.

edit-resourcepacks = Resurspaket

edit-resourcepacks-title = Resurspaket

edit-resourcepacks-desc = Paketarkiv i minecraft/resourcepacks, nyaste först.

edit-shaderpacks = Shader paket

edit-shaderpacks-title = Shader paket

edit-shaderpacks-desc = Shader arkiv i minecraft/shaderpacks, nyaste först.

packs-installed = Installerad ({ $count})

packs-loading = Laddar paket…

packs-empty = Inga paket ännu — ladda ner en från Modrinth eller importera en .zip.

packs-browse-packs = Bläddra i resurspaket på Modrinth

packs-browse-shaders = Bläddra Shader Packs på Modrinth

packs-browse-title = Söker Modrinth efter paket som är kompatibla med denna version

packs-add = Importera .zip…

packs-add-title = Välj arkiv för att importera

packs-open-packs = Öppna mapp för resurspaket

packs-open-packs-title = Öppnar mappen resourcepacks

packs-open-shaders = Öppna Shader Packs mapp

packs-open-shaders-title = Öppnar mappen shaderpacks

packs-download = Hämta

packs-download-title = Hämtar det valda paketet i packmappen

packs-downloaded = Nedladdad { $name}.

packs-delete-confirm-title = Ta bort detta paket?

packs-delete-confirm = Tar bort { $name } från paketmappen för gott.

packs-fonts-confirm-title = Resurspaket innehåller typsnitt

packs-fonts-confirm =
    { $name } innehåller { $count } { $count ->
        [one] fontfil
       *[other] fontfiler
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 och nyare kan köra kod från ett illasinnat .ttf-teckensnitt i ett resurspaket (Minecraft2Shell). Importera bara paket du litar på.

packs-fonts-confirm-action = Importera ändå

packs-fonts-cancelled = Importen avbruten: { $name } innehåller typsnitt och kopierades inte.

screenshots-copy-image = Kopiera bild

screenshots-copy-path = Kopiera sökväg

screenshots-copied-image = Bilden har kopierats till urklipp.

screenshots-copied-path = Sökväg kopierad till urklipp.

screenshots-open-folder = Öppna mapp

screenshots-copy-image-error = Skärmdump är inte laddad än.

screenshots-preview-unavailable = Förhandsgranska ej tillgänglig

logs-copy-log = Kopiera logg

logs-copied-log = Logga kopierad till urklipp.

logs-empty-content = (tom loggfil)

logs-select-hint = Välj en logg eller kraschrapport för att se dess innehåll.

screenshots-delete-confirm-title = Ta bort denna skärmdump?

screenshots-delete-confirm = Tar bort { $name } från skärmdumpsmappen för gott.

screenshots-deleted = Skärmdump borttagen.

edit-screenshots-title = Skärmdumpar

edit-screenshots-desc = Varje PNG i minecraft/skärmdumpar, nyaste först.

edit-screenshots-loading = Laddar skärmdumpar…

edit-screenshots-empty = Inga skärmdumpar ännu — tryck på F2 i spelet för att fånga en.

edit-open-screenshots = Öppna skärmdumpsmapp

edit-open-screenshots-title = Öppnar mappen skärmdumpar

edit-logs-title = Loggar

edit-logs-desc = Logga filer i minecraft/loggar, nyaste först. Live spelutmatning renderas i konsollådan.

edit-logs-loading = Laddar loggar…

edit-logs-empty = Inga loggfiler ännu — loggar visas efter den första starten.

edit-open-log-title = Öppnar denna loggfil

edit-open-console = Öppna konsolen

edit-open-logs = Öppna Loggmapp

edit-open-logs-title = Öppnar loggmappen

edit-open-crash-reports = Kraschrapporter

edit-open-crash-reports-title = Öppnar mappen kraschrapporter

edit-settings-title = Inställningar för instans

edit-settings-desc = Displayen på disken för denna instans.

edit-name = Instans namn

edit-name-desc = Visningsnamnet över rutnätet och kontextpanelen; mapp-id förblir satt.

edit-game-folder = Spelmapp: { $path}

edit-mods-folder = Mods folder: { $path}

edit-icon-title = Instans ikon

edit-icon-desc = Välj en buntad launcher ikon, en Twemoji, eller en anpassad bild.

edit-change-icon = Ändra ikon…

edit-export-title = Exportera

edit-export-desc = En .zip håller varje fil ordagrant. A . wpack är ett 7z paket med mods, konfigurationer, resurs och shader paket — loggar, kraschrapporter och infödda hoppas över.

edit-export-zip = Exportera .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Varning (avancerade användare)

edit-cleanroom-body = CleanroomMC körs 1.12.2 på moderna Java (21+). Använd INTE det om du inte förstår hur det fungerar — det är benäget att krascha och bara en begränsad delmängd av Forge mods stödja det.

edit-future = Byta namn, lastare byta och per instans java åsidosätter mark i en senare milstolpe; använd kontextpanelen för grupper och kopior.

edit-assist-missing =
    { $mods } { $count ->
        [one] är
       *[other] är
    } är inte installerade ännu — rekommenderas för din tillgänglighetsprofil. Obligatoriska beroenden (t.ex. Fabric API) installeras automatiskt.

edit-assist-install = Installera rekommenderade tillgänglighetsmoduler

edit-assist-installing = Installerar…

edit-assist-installed = Tillgänglighetsmoddar installerade.

## New instance wizard

wizard-type-releases = Släpp

wizard-type-snapshots = Snapshots

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Experiment

wizard-loader-none = Ingen

wizard-choose-icon = Välj en instans-ikon

wizard-change = Ändra

wizard-icon = Ikon

wizard-instance-name-version = Instansnamn ({ $version})

wizard-instance-name = Instans namn

wizard-group = Grupp

wizard-no-group = Ingen grupp

wizard-loading-versions = Laddar versionslista…

wizard-retry = Försök igen

wizard-type-release = Släpp

wizard-type-snapshot = Snapshot

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Experiment

wizard-version = Version

wizard-released = Släppt

wizard-type = Typ

wizard-latest = senaste

wizard-no-versions = Inga versioner matchar detta filter.

wizard-search = Sök versioner…

wizard-shown = { $count } visas

wizard-types = Typer

wizard-mod-loader = Mod loader

wizard-unsupported = Den här mod laddaren stöds inte ännu.

wizard-no-loader = Ingen mod laddare är vald.

wizard-horizon-note = Native Rust motor: lanserar vaniljvärldar utan Java, med hjälp av den verifierade tillgångsbutiken. Ställ in den binära sökvägen för Horizon i Inställningar > Horizon Engine innan den första startas.

wizard-cleanroom-title = Varning (avancerade användare)

wizard-cleanroom-body = CleanroomMC körs 1.12.2 på moderna Java (21+). Använd INTE det om du inte förstår hur det fungerar — det är benäget att krascha och bara en begränsad delmängd av Forge mods stödja det.

wizard-cleanroom-version = Renrum kör bara Minecraft 1.12.2 — välj den versionen för att fortsätta.

wizard-legacy-warning = Äldre Fabric mål Minecraft { $version } och äldre; nyare versioner bör använda vanlig Fabric.

wizard-legacy-recommended = Minecraft { $version } predates modern Fabric — Legacy Fabric är den rekommenderade laddaren för det.

wizard-blind-notice = Blindläge Observera: Vanilla Minecrafts inbyggda Skärmläsare saknar 3D-världsnavigering och blockinspektion. Vi rekommenderar starkt att du väljer Tyg eller Quilt med Minecraft Access.

wizard-a11y-mods = Tillgänglighet mods

wizard-a11y-installed = Installeras direkt efter att instansen skapats.

wizard-a11y-qfapi = Beroenden löser sig genom QFAPI.

wizard-loader-version = Ladda version

wizard-loading-builds = Laddar byggen…

wizard-build-placeholder = version (tom = senaste stabila)

wizard-build-unavailable = Bygg lista otillgänglig — skriv en version.

wizard-latest-stable = Senaste stabila

wizard-unstable = (instabil)

wizard-help = Hjälp

wizard-help-title = Öppnar projektet README

wizard-selected = Selected Minecraft { $version}

wizard-pick = Välj en version för att fortsätta

wizard-create-title = Skapa instansen

wizard-creating = Skapar…

wizard-warning-icon = Instans skapad, men ikonen kunde inte tillämpas: { $error}

wizard-warning-group = Instans skapad, men gruppen kunde inte anges: { $error}

wizard-warning-group-append = Gruppen kunde inte anges: { $error}

wizard-warning-mod = Instans skapad, men { $mod } kunde inte installeras: { $error}

wizard-warning-mod-append = { $mod } kunde inte installeras: { $error}

wizard-platforms-aria = Instans källor

wizard-custom = Anpassad

wizard-import = Importera

wizard-import-title = Importera ett instansarkiv

wizard-import-filter = Instans arkiv

wizard-import-note = Inspektera ett Prism/MultiMC eller CurseForge .zip, eller ett .mrpack/.twpack, välj sedan instansnamn och grupp.

wizard-import-url = Sökväg eller URL till arkiv

wizard-import-inspect = Inspektera

wizard-import-inspecting = Inspekterar…

wizard-import-browse = Bläddra…

wizard-import-source-required = Välj ett arkiv eller klistra in en URL först.

wizard-import-preview-hint = Inspektera ett arkiv för att förhandsgranska dess format, Minecraft version och mod loader.

wizard-import-format-prism = Prisma / MultiMC

wizard-import-format-curseforge = Förbannelse

wizard-import-format-modrinth = Modrint

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Tyg

wizard-import-loader-quilt = Kvilt

wizard-import-loader-forge = Smedja

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Äldre tyg

wizard-import-loader-cleanroom = Renrum

wizard-import-loader-horizon = Horisont

wizard-import-entries = { $count } filer

wizard-import-overrides = { $count } åsidosätter

wizard-import-missing-title = Mods som behöver en manuell nedladdning

wizard-import-missing-hint = Ingen CurseForge API-nyckel är konfigurerad, eller så blockerar författaren tredjepartsnedladdningar. Öppna varje projekt i din webbläsare och placera burkarna i instansens mods-mapp.

wizard-import-open-mod = Öppna projektet { $id}

wizard-import-required = obligatorisk

wizard-import-success = Importerade ”{ $name}”.

wizard-import-missing-status = { $count } mod(er) behöver fortfarande en manuell nedladdning.

wizard-import-finish = Avsluta

wizard-import-install = Importera instans

wizard-import-installing = Importerar…

wizard-coming-soon = Kommer snart

wizard-soon = Snart

wizard-refresh = Uppdatera

wizard-refresh-versions-title = Ladda om versionslistan Minecraft

wizard-refresh-loaders-title = Ladda om mod lastaren bygger

wizard-loader-none-label = Ingen

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horisont (Rust)

wizard-unsupported-short = stöds inte

assist-minecraft-access-hint = Kärna: skärmläsare och 3D-rumslig navigering

assist-sound-physics-hint = Valfritt: rumsakustik & riktningsekon

assist-echosight-hint = Riktad ljudradar och prioriterade undertexter

assist-subtitles-hint = Riktade markörer för undertext i världen

assist-visible-sound-hint = Ljud i världen från block/entitet

assist-soundsight-hint = Visuella hot ring & förbättrade undertexter

## Modrinth browser

modrinth-title = Bläddra & ladda ner Mods

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Kategorier

modrinth-sort = Sortera

modrinth-sort-relevance = Relevans

modrinth-sort-downloads = Mest nedladdade

modrinth-sort-updated = Nyligen uppdaterade

modrinth-sort-newest = Nyaste

modrinth-search = Sök Modrinth mods…

browser-search-modrinth-mod = Sök Modrinth mods…

browser-search-modrinth-resourcepack = Sök Modrinth resurspaket…

browser-search-modrinth-shader = Sök Modrinth shaders…

browser-search-curseforge-mod = Sök CurseForge mods…

browser-search-curseforge-resourcepack = Sök CurseForge resurspaket…

browser-search-curseforge-shader = Sök CurseForge shaders…

modrinth-searching = Söker Modrinth…

modrinth-type-to-search = Skriv för att söka.

modrinth-no-results = Inga moddar för MC { $version }{ $loader } matchar ”{ $query}”.

modrinth-installed = installerad

modrinth-queued = köad

modrinth-by = by { $author } · { $downloads } nedladdningar

modrinth-by-author = av { $author}

modrinth-download-count = { $downloads } nedladdningar

modrinth-unknown-author = okänd

modrinth-select = Välj en mod för att inspektera den.

modrinth-version = Version

modrinth-loading-versions = Laddar versioner…

modrinth-latest = Senaste ({ $version})

modrinth-latest-compatible = Senast kompatibel

modrinth-no-mods = Inga moddar valda

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } vald

modrinth-clear = Rensa

modrinth-review = Granska och bekräfta…

modrinth-review-title = Stegen varje köad mod plus dess nödvändiga beroenden för bekräftelse

modrinth-filters = Filter

modrinth-selected-version = Vald version

modrinth-select-for-download = Välj för nedladdning

modrinth-remove-from-queue = Ta bort från kö

curseforge-key-required = CurseForge sök behöver din personliga API-nyckel.

curseforge-key-hint = Lägg till den i Inställningar → API-nycklar eller installera moddar manuellt: ladda ner .jar i din webbläsare och använd sedan Lägg till i Mods-fliken.

curseforge-install = Installera

curseforge-installed = Installerad { $name}.

curseforge-imported = Importerade { $name } till moddmappen.

curseforge-blocked = Blockerad nedladdning

curseforge-fallback-title = Manuell nedladdning krävs

curseforge-fallback-desc = { $name } är blockerad för direktdistribution, så launchern kan inte ladda ner den. Öppna den i din webbläsare för att ladda ner, sedan importera den nedladdade .jar.

curseforge-open-browser = Öppna i webbläsare

curseforge-import-jar = Import Nedladdad .jar…

modrinth-category-optimization = Optimering

modrinth-category-utility = Verktyg

modrinth-category-library = Bibliotek

modrinth-category-worldgen = Världens generation

modrinth-category-accessibility = Tillgänglighet

modrinth-category-technology = Teknik

modrinth-category-adventure = Äventyr

modrinth-category-decoration = Dekoration

modrinth-category-mobs = Mobbar

modrinth-category-equipment = Utrustning

modrinth-category-food = Mat

modrinth-category-storage = Lagring

modrinth-category-transportation = Transport

modrinth-category-game-mechanics = Spel mekanik

## Mod download review

review-title = Bekräfta nedladdning

review-desc = Du är på väg att ladda ner följande moddar — endast rader med en check kommer att laddas ner.

review-resolving = Löser mods och deras beroenden…

review-mod = Mod

review-version = Version

review-file = Fil

review-source = Källa

review-size = Storlek

review-required-by = krävs av { $mods}

review-already-installed = redan installerad

review-selection = ditt val

review-advisory = Överhoppad: { $note}

review-empty = Kön är tom.

review-downloading =
    Hämtar { $count } { $count ->
        [one] fil
       *[other] filer
    }…

review-will-download = { $selected } av { $total } rader kommer att ladda ner

review-back = Tillbaka

review-confirm = Bekräfta & ladda ner

review-confirm-button = Laddar ner…

review-confirm-title = Hämtar varje kontrollerad fil (SHA-1 verifierad) i den här instansens mods-mapp

review-downloaded =
    Hämtade { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = Nedladdning misslyckades: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Läser pack…

install-instance-name = Instans namn

install-busy = Installerar…

install-confirm = Install Modpack

install-title-attr = Scenerar paketets nedladdningar och åsidosätter in i en ny instans

install-files = { $count } filer

install-downloaded-title = { $downloads } hämtad, { $overrides } åsidosättningar extraherade

install-vanilla = Vanilla

install-latest-stable = (senaste stabila)

twpack-title = Import .twpack

twpack-reading = Läser pack…

twpack-desc = Paketet levereras mods, konfigurationer, resurspaket och shader paket — aldrig loggar, kraschrapporter eller infödingar. Varje arkiv sökvägen valideras innan extraktion.

twpack-import-busy = Importerar…

twpack-import = Import .twpack

twpack-import-title = Validerar varje sökväg i arkivet och extraherar sedan till en ny instans

twpack-entries = { $count } poster

## Icon picker

icons-title = Instans ikon

icons-close = Stäng

icons-close-aria = Stäng ikonväljaren

icons-sources-aria = Ikon källor

icons-tab-prism = Prisma / Fritt

icons-tab-legacy = Klassisk (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Anpassad bild…

icons-choose-aria = Välj en instans-ikon

icons-custom-desc = Välj en PNG, JPG, SVG, WEBP eller ICO från disk. Filen kopieras till instanskatalogen, så instansen förblir självbehållen.

icons-copying = Kopierar…

icons-choose-file = Välj fil…

## Accent picker

accent-builtin = inbyggd

accent-preset-title = { $name } accent

accent-preset-aria = { $name } accentfärg

accent-custom = Anpassad accentfärg

accent-hex = Accent hex värde

accent-invalid = ogiltig hex

accent-live = Live förhandsgranskning

## 3D skin viewer

skin-3d-unavailable = 3D-förhandsgranskning ej tillgänglig

skin-outer-toggle = Växla mössa/jacka ytterskiktet

skin-outer = Yttre lager: { $state}

## Servers

servers-title = Servrar & P2P

servers-new = Ny server

servers-scanning = Skannar servrar…

servers-empty-title = Inga lokala servrar ännu

servers-empty-body = Skapa en med guiden — Vanilla, Papper, Purpur, Tyg eller Rust-infödda PumpkinMC.

server-state-running = Körs

server-state-starting = Startar

server-state-stopping = Stoppar

server-state-stopped = Stoppad

server-connect = Minekube Connect

server-tunnel-active = Tunnel aktiv

server-waiting-endpoint = Väntar på slutpunkt…

server-offline = Offline

server-copy-share = Kopiera delningslänk

server-start-tunnel = Starta för att aktivera tunneln

server-reinstall-connect = (Re)install Connect plugin

server-offline-notice = Offline Server Notice: Med online-läge = false kan vem som helst ansluta med valfritt användarnamn eller spoof administratör UUIDs.

server-install-authme = Installera AuthMeReloaded (rekommenderas för offline-servrar)

server-graceful-stop = Graceful Stop

server-start = Starta

server-restart = Starta om

server-open-folder = Öppna mapp

server-edit-properties = Redigera egenskaper

server-delete = Radera

server-no-output = Ingen utdata ännu — starta servern.

server-console-running = Konsolkommando…

server-console-stopped = starta servern först

server-props-aria = Redigera serveregenskaper

server-props-title = server.properties — { $id}

server-props-saved = Egenskaper sparade — starta om servern för att tillämpa.

server-action-failed = Serveråtgärd misslyckades

server-save-failed = Misslyckades att spara

server-authme-installed = AuthMeReloaded installeras i plugins/.

server-connect-installed = Minekube Connect-plugin installerad i plugins/.

server-share-copied = Dela adress kopierad — skicka den till dina vänner!

server-share-copy-failed = Kopiering misslyckades — välj adressen manuellt.

server-delete-title = Ta bort servern?

server-delete-message = Detta tar bort serverkatalogen och varje fil inuti den.

server-created = Server { $name } skapades.

server-orphaned-badge = Övergiven (Running)

server-kill-orphaned = Döda övergiven process

server-connect-status-disabled = Inaktiverad

server-connect-instructions = Vänner ansluter via internet via delningsadressen medan servern körs — ingen port vidarebefordran. Adressen ser ut som yourname.connect.minekube.net.

server-connect-enable = Aktivera Anslut

server-connect-disable = Inaktivera anslutning

server-connect-install = Installera plugin

server-connect-remove = Ta bort kontakt

server-connect-enabled-toast = Minekube Connect aktiverat — pluginen installeras på nästa serverstart.

server-connect-disabled-toast = Minekube Connect inaktiverad.

server-connect-removed = Minekube Connect plugin borttagen.
# server control panel

servers-manage = Hantera

server-tab-console = Konsol

server-tab-files = Filer

server-tab-properties = Egenskaper

server-tab-startup = Startup

server-tab-backups = Säkerhetskopior

server-tab-network = Nätverk

server-metric-cpu = CPU

server-metric-memory = Minne

server-metric-disk = Diskett

server-metric-uptime = Drifttid

server-metric-state = Län

server-metric-disk-hint = Total storlek på servermappen.

server-address-label = Serverns adress

server-address-copied = Serveradress kopierad.

server-copy-address = Kopiera serveradress

server-props-native-hint = Inhemska servrar behåller sin port i Pumpkin.toml — endast server-port tillämpas här.

server-startup-preview = Kommando för uppstart

server-startup-memory-min = Minsta minne (MiB)

server-startup-memory-max = Max minne (MiB)

server-startup-port = Port

server-startup-jvm-flags = Anpassade JVM-flaggor

server-startup-jvm-hint = Utrymme-separerade; infogas före minnesflaggorna.

server-startup-java = Körtid för Java

server-startup-java-hint = Blanka plockar den bästa autodetekterade körtiden för serverversionen.

server-startup-eula = Godkänn EULA automatiskt

server-startup-eula-hint = Skriver eula=true vid start; av fortsätter acceptansen tills du redigerar eula.txt.

server-startup-running-block = Stoppa servern innan du redigerar starten.

server-startup-saved = Uppstart sparad — tillämpas på nästa start.

server-files-name = Namn

server-files-size = Storlek

server-files-modified = Ändrad

server-files-new-folder = Ny mapp

server-files-folder-name = Mappens namn

server-files-folder-created = Mapp skapad.

server-files-upload = Ladda upp filer

server-files-uploaded = { $count } fil(er) uppladdade.

server-files-archive = Arkiv markerat

server-files-archived = Arkiverad till { $name}

server-files-delete-selected = Ta bort markerade

server-files-delete-confirm = Ta bort { $count } markerade poster?

server-files-deleted = { $count } objekt borttagna.

server-files-not-editable = Endast textkonfigurationer kan redigeras här — använd Open Folder för andra filer.

server-files-empty = Den här mappen är tom.

server-files-editor-title = Text redigerare

server-files-unsaved = Osparade ändringar

server-files-discard = Ignorera

server-files-saved = Fil sparad.

server-backups-desc = Säkerhetskopior zippa världen och identitetskonfigurerar i serverns säkerhetskopieringsmapp.

server-backups-create = Skapa säkerhetskopia

server-backups-created = Skapad

server-backups-created-toast = Säkerhetskopia skapad.

server-backups-empty = Inga säkerhetskopior ännu.

server-backups-restore = Återställ säkerhetskopian?

server-backups-restore-confirm = Återställ { $name } över de aktuella serverfilerna?

server-backups-restored = Säkerhetskopiering återställd — starta om servern för att tillämpa.

server-backups-delete-confirm = Ta bort { $name}?

server-network-connect-desc = Minekube Connect ger servern en publik delningsadress. Aktivera den i skapelseguiden.

## New server wizard

newserver-title = Ny server

newserver-aria = Ny server

newserver-step1 = Välj serverprogramvaran.

newserver-checking = Kontrollerar tillgängliga versioner…

newserver-cpu = Värdprocessormål: { $target } — inbyggda byggen matchas till det ({ $label}).

newserver-step2 = Välj versionen för { $software}.

newserver-fetching = Hämtar versioner…

newserver-step3 = Namn, port och minne.

newserver-name = Serverns namn

newserver-name-placeholder = Min server

newserver-port = Port

newserver-memory = Minne: { $min }-{ $max } MiB

newserver-max-below-min = Max minne är under min – flaggan hoppas över.

newserver-step4 = Vem kan nå servern?

newserver-local = Endast lokalt

newserver-local-desc = LAN och localhost — ingen tunnel.

newserver-connect = Aktivera Minekube Connect tunnel

newserver-connect-desc = Vänner gå över internet utan port vidarebefordran (connect.minekube.com).

newserver-offline = Offline-läge (online-mode=false)

newserver-offline-desc = Tillåter knäckt / tredjepartsklienter. TwilightMC rekommenderar AuthMeReloaded för dessa servrar.

newserver-offline-warning = Offline Server Notice: Med online-läge = false, vem som helst kan ansluta med valfritt användarnamn eller spoof administratör UUIDs. Du kan 1-klicka på installera AuthMeReloaded från serverkortet efteråt.

newserver-create = Skapa server

newserver-creating = Skapar…

newserver-next-networking = Nästa: Nätverk

newserver-next = Nästa

newserver-back = Tillbaka

software-paper-note = Högpresterande Bukkit server

software-purpur-note = Pappersgaffel, maximal konfigurerbarhet

software-vanilla-note = Officiell Mojang server

software-fabric-note = Lätt mod lastare

software-pumpkin-note = Flertrådad infödd server

software-velocity-note = Modern proxy (ingen värld)

software-forge-note = Mod-laddare — auto-installer

software-neoforge-note = Mod loader, auto-installer

software-steel-note = Native server, auto-nedladdning

## BareBones gate

barebones-title = BlareBones mall krävs

barebones-aria = BlareBones mall krävs

barebones-message = CleanroomMC kräver BareBones Mall (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) för att starta 1.12.2 säkert.

barebones-install = Installera kärnmoddar från Modrinth — ingen nyckel behövs

barebones-install-note = Fugue, MixinBooter, ConfigAnytime för 1.12.2 (smidig)

barebones-import = Importera nerladdad .zip…

barebones-import-note = CurseForge pack zip (manifest.json + overrides/)

barebones-open = Öppna BareBones mall på förbannelse

barebones-open-note = Ladda ner zip-filen där, sedan importera den ovan

barebones-scalar = Scalar Legacy är CurseForge-endast: 1-klicksinstallationen täcker de andra tre och porten passerar utan den.

barebones-close = Stäng

barebones-launch = Lansering 1.12.2

barebones-installed =
    Installerade { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy är CurseForge-bara och hoppades över — porten är nöjd utan den. Importera hela BareBones zip om du vill ha det också.

barebones-imported =
    Importerade { $name } { $version }: { $count } { $count ->
        [one] åsidosätta fil
       *[other] åsidosätta filer
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listed mod file was
       *[other] listed mod files were
    } download not — add a CurseForge API key in Settings > API Keys to hämta dem automatiskt.

barebones-import-filter = Förbannelse modpack

barebones-import-title = Importera en CurseForge modpack zip

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Släpp en .mrpack eller .twpack här

install-modpack-or-paste = eller klistra in sökväg/URL nedan

install-modpack-placeholder = C:\downloads\pack.mrpack <unk> https://modrinth<unk>…

install-modpack-installing = Installerar…

install-modpack-install = Installera .mrpack

delete-title = Ta bort instans

delete-body = Ta bort { $name } och alla dess spelfiler?

delete-move-trash = Flytta till papperskorgen

delete-move-trash-title = Flyttar mappen till .twilight-trash bredvid instanser rot

delete-permanently = Ta bort permanent

delete-permanently-title = Tar bort denna instans-katalog permanent

prompt-rename-title = Döp om instans

prompt-rename-message = Välj ett nytt visningsnamn för { $name}.

prompt-rename-placeholder = Instans namn

prompt-rename-confirm = Döp om

dialog-export-instance = Exportera instans

dialog-export-twpack = Exportera instans som .twpack

dialog-export-zip = Exportera instans som .zip

filter-zip-archive = Postnummer arkiv

filter-twilight-pack = Skymningspaket

filter-images = Bilder

filter-mods = Mods

edit-add-mods-title = Lägg till moddar

dev-warning-banner = Unsupported / Developer Mode: Unsigned developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, och --developer-single-player stöds inte och kan korrupta världar eller bryta sparar.

dev-copy-command-unredacted = Kopiera Unredacted startkommando (innehåller tokens)

dev-copied-command-unredacted = Oredacted starta kommandot kopieras — hålla den privat.

dev-unredacted-warning = Detta kommando innehåller live-session-tokens. Kopiera det endast för lokal felsökning och dela det aldrig.

dev-provenance = Proveniens

settings-dev-horizon = Horisont utvecklarflaggor

settings-dev-horizon-desc = Dessa flaggor påverkar Horizon (infödda Rust) lanseras bara, och injiceras endast medan Utvecklarläget är aktiverat.

settings-dev-horizon-offline = Ställ in HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)

settings-dev-horizon-single-player = Passera --utvecklare-singelspelare

settings-dev-horizon-allow-unsigned = Tillåt osignerad eller lokal bygg-från-käll-Horizon binärer

settings-dev-rss = Starta RSS-process

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Senaste lanseringsfaser

settings-dev-phase-preflight = Preflight

settings-dev-phase-assets = Tillgångar

settings-dev-phase-natives = Inhemska

settings-dev-phase-spawn = Spawna

settings-dev-phase-total = Totalt

settings-dev-ms = { $value } ms

settings-dev-no-launch = Ingen uppstart mätt ännu.

settings-dev-history = Utvecklarens starthistorik

settings-dev-history-desc = Bundna provenienslogg för lanseringar i utvecklarläge.

settings-dev-history-clear = Rensa historik

settings-dev-history-clear-confirm = Rensa alla inspelade utvecklarprogram?

settings-dev-history-cleared = Utvecklarens starthistorik rensad.

settings-dev-history-empty = Ingen utvecklare startar inspelad.

settings-dev-history-flags = Flaggor

settings-dev-config-redacted = Känsliga tangenter och polletter redigeras automatiskt.

dev-mode-tap-hint = Tryck på { $remaining } fler gånger för att låsa upp utvecklarläget.

dev-mode-disabled = Utvecklarläge inaktiverat.

dev-mode-active = Utvecklarläge

dev-mode-badge = Utvecklare

settings-dev-master = Aktivera apputvecklarläge

settings-dev-master-desc = Master switch för diagnostik, debug flaggor och Horizon utvecklare proveniens. Stänga av det döljer varje utvecklare verktyg omedelbart.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Arbetsyta v{ $version}

about-host = Värd { $os } / { $arch}

about-updates-title = Uppdateringar

about-updates-desc = Uppdateringar är alltid ditt val: TwilightMC pollar aldrig en server i bakgrunden eller installerar något utan ditt klick.

about-updates-deferred = En manuell, kanal-medveten "Check for Updates" knapp finns på pre-Beta roadmap. Fram till dess använder du sidan releaser för att granska taggar och kontrollsummor.

about-update-channel = Uppdatera kanal

about-update-check = Sök efter uppdateringar

about-update-checking = Checking GitHub Releases…

about-update-current = Aktuell version: { $version}

about-update-latest = Senaste på { $channel }: { $tag}

about-update-newer = En nyare utgåva är tillgänglig.

about-update-current-ok = Du är uppdaterad om denna kanal.

about-update-open = Öppna releasesidan

about-update-notes = Släpp anteckningar

about-update-error = Uppdateringskontrollen misslyckades: { $error}

about-update-checksums = Verifiera checksums.sha256 innan du kör någon nedladdad bygge.

about-channels-title = Kanal översikt

about-channel-stable = Stabil

about-channel-stable-desc = Fullt stödda utgåvor; buggfixar landar endast på den senaste stabila minderåriga.

about-channel-star = Stjärna (Beta)

about-channel-star-desc = Funktions-komplett frysning från beta-grenen; bara buggfixar och polera landa där.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Snabba förhandsgranskningsversioner, format och flaggor kan ändras mellan versioner.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Rullande bygg från huvud, ersatt på varje tryck; aldrig lappad.

about-ecosystem-title = Ekosystem & stöd

about-link-issues = Rapportera en bugg

about-link-crowdin = Crowdin översättningar

about-link-cas = twilight-cas på crates.io

about-link-discord = Discords gemenskap

about-support-title = Frivilligt stöd

about-support-desc = TwilightMC är gratis, reklamfri och telemetry-fri: kosmetika säljs aldrig. Ko-fi-bidrag är frivilliga och går mot framtida kostnader för kodsignering.

about-security-title = Säkerhet & licensiering

about-security-desc = Binärer är osignerade. Verifiera nedladdningar mot checksums.sha256 och reproducera dem från den offentliga GitHub Åtgärder arbetsflöden innan du kör.

about-license-desc = Flernivålicensiering: verktygslådor (inklusive twilight-cas) är Apache-2.0; launchern och applådorna är AGPL-3.0-eller senare.

about-credits-desc = Krediter: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin och Twitter Twemoji (CC-BY 4.0); tack vare cheryyy_on_top och mimoji för inspirationen till Blind/Deaf tillgänglighet.

about-credits-discord = Sabatanks Discord

## Java auto-download

settings-java-autodownload-title = Ladda ner Java automatiskt

settings-java-autodownload-desc = Ladda ner en verifierad JDK/JRE från officiella leverantörer till den konfigurerade Java Runtimes mappen. Publicerade kontrollsummor verifieras innan extraktion.

java-download-major = Java version

java-download-action = Ladda ner och installera

java-download-working = Laddar ner Java { $major}.

java-download-done = Installerade Java { $major }: { $path}

java-download-error = Nedladdning misslyckades: { $error}

## Launcher Home

settings-crash-title = Anonyma kraschrapporter

settings-crash-desc = Av som standard. Ingenting samlas eller skickas i bakgrunden. En krasch öppnar en förhandsvisning av den rättade rapporten och du bestämmer dig för om du vill kopiera den, öppna ett problem eller skicka det.

settings-crash-enabled = Aktivera förhandsgranskning av kraschrapport

settings-crash-prompt = Fråga innan du skickar en kraschrapport

settings-crash-endpoint = Rapportera slutpunkt

settings-crash-endpoint-hint = Valfri HTTPS-slutpunkt som används av Skicka-knappen.

settings-crash-saved = Inställningar för kraschrapport sparade.

crash-title = Kraschrapport (anonymiserad)

crash-warning = Granska varje rad nedan. Ingenting skickas om du klickar på Skicka.

crash-no-endpoint = Ingen slutpunkt konfigurerad — kopiera rapporten eller öppna ett problem istället.

crash-disable = Fråga inte igen

crash-copy = Kopiera rapport

crash-copied = Kopierad till urklipp.

crash-issues = Öppna ärendehanterare

crash-send = Skicka rapport

## Developer debug protocol

crash-sending = Skickar…

crash-sent = Rapport skickad.

crash-error = Skicka misslyckades: { $error}

crash-close = Stäng

header-back-home = Tillbaka till startsidan

nav-back-home-title = Tillbaka till hemmet

client-oneclient-attribution = Gemenskapens modpack av Polyfrost • Hämtad via Modrinth

client-oneclient-attribution-polyfrost = Community modpack by Polyfrost • Hämtad från Polyfrost CDN

client-oneclient-mc-version = Minecraft version

client-oneclient-fetching = Hämtar OneClient-versioner…

client-oneclient-fetching-detail = Läser den signerade katalogen från Modrinth

client-oneclient-refresh = Uppdatera OneClient-katalog

client-oneclient-empty = Inga OneClient-versioner tillgängliga just nu.

client-oneclient-install = Installera & starta

client-oneclient-installing = Installerar…

client-oneclient-update = Uppdatera och starta

client-oneclient-installed = Installerade { $name}

client-twilightmc-client-title = TwilightMC Client Modpack

client-twilightmc-client-desc = Officiell vanilj + optimering & HUD svit

client-twilightmc-client-coming-soon = Kommer snart

## Accounts

settings-wallpaper = Bakgrund

settings-wallpaper-desc = Visa en bakgrund bakom launcher: välj en buntad scen eller använd din egen bild.

settings-wallpaper-none = Ingen bakgrundsbild

settings-wallpaper-custom = Anpassad bild

settings-wallpaper-choose-image = Välj bild

settings-wallpaper-remove = Ta bort bakgrundsbild

settings-wallpaper-dim = Överlagrad styrka

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Skymning

settings-wallpaper-preset-ocean = Hav

settings-wallpaper-preset-forest = Skog

settings-emoji-pack = Emoji-paket

settings-emoji-pack-desc = Konstverket som används för emoji över launchern. Saknade glyfer faller tillbaka till Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter tryckfil · standard

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google tryckfil · platt färg

emoji-pack-fluent-3d = Flytande 3D

emoji-pack-hint-fluent-3d = Microsoft konstverk · glansig 3D

emoji-pack-fluent-color = Flytande färg

emoji-pack-hint-fluent-color = Microsoft tryckfil · platt färg

emoji-pack-fluent-flat = Flytande platt

emoji-pack-hint-fluent-flat = Microsoft konstverk · minimal platt

emoji-pack-fluent-high-contrast = Flytande hög kontrast

emoji-pack-hint-fluent-high-contrast = Microsoft konstverk · fet kontrast

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hårdlänkar: { $count}

cas-stats-junctions = Skämtningar: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Kopior: { $count}

server-tab-overview = Översikt

server-tab-analytics = Analys

server-tab-filesystem = Filsystem

server-tab-snapshots = Snapshots

server-tab-schedules = Scheman

server-tab-resources = Resurser

server-tab-settings = Inställningar

server-tab-activity = Aktivitet

server-overview-loader = Laddare

server-overview-software = Programvara

server-overview-version = Version

server-overview-java = Körtid för Java

server-overview-java-auto = Auto-upptäckt

server-overview-port = Port

server-overview-disk-of = av { $total}

server-overview-recent = Senaste aktivitet

server-overview-no-activity = Ingen aktivitet registrerad ännu.

server-analytics-desc = Live samples medan servern körs, historik hålls för denna session.

server-analytics-cpu = CPU

server-analytics-memory = Minne (MiB)

server-analytics-disk = Diskett

server-analytics-uptime = Drifttid

server-analytics-samples = { $count } prover

server-analytics-avg = genomsnitt

server-analytics-peak = topp

server-analytics-session = session

server-analytics-empty-title = Ännu inga prover

server-analytics-empty = Starta servern för att samla live-CPU, minne, disk och uptime prover.

server-snapshots-desc = Lätta `snapshots/` point-in-time-ögonblicksbilder (version, storlek, tidsstämpel och anteckning, diff); skilt från `backups/`.

server-snapshots-create = Skapa ögonblicksbild

server-snapshots-created-toast = Ögonblicksbild skapad.

server-snapshots-empty = Inga ögonblicksbilder ännu.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Återställ { $name } över de aktuella serverfilerna?

server-snapshots-restored = Ögonblicksbild återställd — starta om servern för att tillämpa.

server-snapshots-delete-confirm = Ta bort { $name}?

server-schedules-desc = Återkommande uppgifter launcher körs medan servern körs.

server-schedules-add = Lägg till schema

server-schedules-empty = Inga scheman än.

server-schedules-action = Åtgärd

server-schedules-command = Skicka konsolkommando

server-schedules-snapshot = Skapa ögonblicksbild

server-schedules-restart = Starta om servern

server-schedules-command-label = Konsolkommando

server-schedules-interval = Varje (sekunder)

server-schedules-interval-hint = Minst 10 sekunder.

server-schedules-enabled = Aktiverad

server-schedules-run-now = Kör nu

server-schedules-executed = Schemat utfört.

server-schedules-created = Schemat tillagt.

server-schedules-deleted = Schemat borttaget.

server-schedules-needs-command = Ange konsolkommandot för att skicka.

server-schedules-never = Aldrig

server-schedules-on = På

server-schedules-off = Av

server-schedules-toggle = Växla detta schema

server-schedules-delete-confirm = Ta bort schemat { $action } ?

server-schedules-col-action = Åtgärd

server-schedules-col-interval = Intervall

server-schedules-col-last = Senaste körning

server-schedules-col-state = Län

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Scheman bara brinner medan servern körs.

server-resources-desc = Visuell serverkonfiguration och installerade plugins/mods.

server-resources-config = Server konfiguration

server-resources-port = Port

server-resources-max-players = Max antal spelare

server-resources-motd = MOTD

server-resources-difficulty = Svårighetsgrad

server-resources-gamemode = Spelläge

server-resources-online-mode = Online-läge

server-resources-online-hint = Online-läge avvisar oautentiserade klienter. Stänga av det behöver AuthMeReloaded.

server-resources-saved = Konfigurationen sparad — starta om servern för att tillämpa.

server-resources-content = Plugin & moddar

server-resources-content-empty = Inga .jar-filer installerade ännu.

server-resources-content-hint = Växla en burk för att aktivera eller inaktivera den; importera riktiga burkar för att lägga till innehåll.

server-resources-import = Importera .jar

server-resources-imported = { $count } jar(s) importerade.

server-resources-enabled = Aktiverad

server-resources-disabled = Inaktiverad

server-resources-folder = Mapp

server-settings-identity = Server identitet

server-settings-name = Serverns namn

server-settings-name-hint = Byt namn flyttar mappen server — stoppa servern först.

server-settings-rename = Döp om

server-settings-renamed = Servern döptes om.

server-settings-maintenance = Underhåll

server-settings-auto-eula = Godkänn EULA automatiskt

server-settings-auto-eula-hint = Skriver eula=true vid varje start.

server-settings-orphan-none = Ingen föräldralös process.

server-settings-orphan-clean = Rensa upp föräldralösa

server-settings-danger = Fara zon

server-settings-delete-hint = Tar bort serverkatalogen och varje fil inuti den.

server-activity-desc = Bestående granskningslogg över launcher åtgärder för denna server (senaste 200 poster).

server-activity-empty = Ingen aktivitet registrerad ännu.

server-activity-col-time = Tid

server-activity-col-event = Händelse

server-activity-col-detail = Detalj

server-activity-refresh = Uppdatera

server-activity-started = Servern startad

server-activity-stopped = Servern stoppad

server-activity-killed = Servern dödad

server-activity-orphan_cleaned = Orphan rensad

server-activity-command = Kommando skickat

server-activity-snapshot_created = Ögonblicksbild skapad

server-activity-snapshot_restored = Ögonblicksbild återställd

server-activity-file_modified = Fil ändrad

server-activity-file_uploaded = Fil uppladdad

server-activity-schedule_executed = Schemat utförts

server-activity-schedule_failed = Schemat misslyckades

server-activity-renamed = Servern döptes om

server-activity-eula = EULA inställning ändrad

about-link-tangled = vinklad spegel (skrivskyddad)

about-credits-emoji = Emoji konstverk: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) och Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Ladda ner Java...

java-download-vendor = Leverantör

java-download-image-type = Paketets typ

nav-home = Hem

page-home-title = Hem

page-home-subtitle = Ditt bibliotek i korthet

home-eyebrow = TwilightMC Launcher

home-welcome = Välkommen tillbaka, { $name}

home-welcome-guest = Välkommen till TwilightMC

home-resume-hint = Din senaste session: { $name}

home-resume-empty = Välj en instans för att börja spela

home-resume-title = Starta den senast spelade instansen

home-resume = Återuppta senast spelade

home-recent = Hoppa tillbaka i

home-open-library = Öppna bibliotek

home-play = Spela

home-open = Öppna

home-open-title = Öppna instans-mappen

home-never-played = Spelas aldrig

home-playtime-minutes = { $count } min spelade

home-playtime-hours = { $count } h spelade

home-no-recent = Inga nyligen spelade instanser än. Lägg till en från biblioteket för att komma igång.

home-discover = Upptäck på Modrinth

home-discover-desc = Trending community projekt, hämtas på begäran. Inga annonser, inga sponsorer.

home-filter-mods = Mods

home-filter-modpacks = Modpackar

home-discover-loading = Laddar projekt…

home-discover-offline = Offline — Modrinth kunde inte nås.

home-discover-empty = Ingenting trend just nu.

home-retry = Försök igen

home-install = Installera

home-installed = Installerade { $name}

home-need-instance = Skapa en instans först och installera sedan moddar från hemmet.

home-view-project = Visa

home-system = System ögonblicksbild

home-servers-card = Servrar & P2P

home-servers-card-desc = Hantera dina servrar och kamratanslutningar

home-cas-card = CAS utrymme sparat

home-cas-card-desc = { $size } i den delade länkbutiken

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Utvecklarläge bara. Dessa slutpunkter utsätter lokala launcher tillstånd — binda dem till localhost och kräver en API-nyckel innan de exponeras var som helst.

settings-dev-debug-http-plain-warning = Enkel HTTP: trafiken är inte krypterad.

settings-dev-debug-no-auth-warning = Ingen API-nyckeluppsättning: varje lokal uppringare är betrodd.

settings-dev-debug-http-enabled = Aktivera HTTP-debug slutpunkt

settings-dev-debug-protocol-port = Port

settings-dev-debug-http-tls = Använd TLS

settings-dev-debug-http-bind = Bundna till 127.0.0.1 som standard.

settings-dev-debug-mcp-enabled = Aktivera MCP-slutpunkt

settings-dev-debug-mcp-port = MCP port

settings-dev-debug-mcp-bind = Bundna till 127.0.0.1 som standard.

settings-dev-debug-require-key = Kräv API-nyckel

settings-dev-debug-no-key = Ingen nyckel genererad

settings-dev-debug-generate-key = Generera nyckel

settings-dev-debug-clear-key = Rensa

settings-dev-debug-copy-key = Kopiera

settings-dev-debug-cert = Certifikat

settings-dev-debug-cert-pending = inte genererat ännu

settings-dev-debug-copy-cert = Kopiera sökväg

settings-dev-debug-scopes = Läsa omfattningen

settings-dev-debug-copy-mcp = Kopiera MCP-konfiguration

settings-dev-debug-protocol-refresh = Uppdatera

settings-dev-debug-protocol-export = Exportera spår

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Inga debug-händelser fångade ännu.

settings-dev-debug-key-generated = API-nyckel genererad.

settings-dev-debug-copied = Kopierad till urklipp.

## Packs

packs-delete-title = Ta bort { $name}

wizard-modrinth-packs = Modrinth Modpacks

wizard-modrinth-search = Sök Modrinth modpacks…

wizard-technic-packs = Teknik Modpacks

wizard-technic-search = Search Technic modpacks…

wizard-atlauncher-packs = ATLauncher Modpacks

wizard-atlauncher-search = Sök ATLauncher modpacks…

wizard-atlauncher-loading = Laddar ATLauncher modpacks…

wizard-atlauncher-empty = Inga ATLauncher modpacks matchar denna sökning.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Mata vilddjuret

wizard-ftb-import-only = FTB-paket importeras endast. Ladda ner paketet med FTB-appen eller från feed-the-beast. om, sedan importera arkivet här. TwilightMC använder inte en FTB API-nyckel.

wizard-ftb-import-action = Importera ett FTB-paket

wizard-pack-version = Version

wizard-pack-install = Installera

wizard-pack-installing = Installerar…

settings-services-pastebin = Pastebin Service

settings-services-pastebin-desc = Valfri logg / krascha uppladdning & delning. Typ, bas-URL och token är kvar; tom bas-URL använder tjänstens standard.

settings-pastebin-type = Klistra in servicetyp

settings-pastebin-base-url = Bas URL

settings-pastebin-token = API token

settings-pastebin-token-placeholder = valfri

settings-services-servers = Tjänstens servrar

settings-metadata-server = Metadata Server

settings-metadata-server-desc = Anpassad Meta v1-bas-URL; tom = standard Mojang/Prism/Freesm felsökningskedja.

settings-assets-server = Tillgångar Server

settings-fml-libraries-server = Äldre FML-biblioteksserver

settings-fml-libraries-server-desc = Custom Legacy Forge/FML libraries base URL (Minecraft 1.5.2 och tidigare); tom = default.

settings-user-agent = Användarens agent

settings-use-default = Använd standard

settings-services-api-keys = API Nycklar

settings-msa-client-id = Microsoft Authentication (MSA Client ID)

settings-msa-client-id-desc = Anpassad åsidosättning; tom = inbyggd standard.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = valfri personlig token

settings-modrinth-token-desc = Valfri personlig token bifogas via auktorisering när den är konfigurerad; tom = nyckelfri. Visas aldrig igen efter att du sparat.

settings-technic-key = Teknik (Technic API / Platform Key)

settings-technic-api-base = Technic API bas-URL

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Tjänster sparade.

wizard-curseforge-packs = CurseForge Modpacks

wizard-curseforge-search = Sök CurseForge modpacks…

wizard-curseforge-keyless = CurseForge behöver en API-nyckel och aktiverad integration. Konfigurera den i Inställningar -> Tjänster -> API-nycklar -> CurseForge.

wizard-curseforge-manual-fallback = Öppna i webbläsaren för att ladda ner manuellt

worlds-browse-curseforge = Bläddra bland CurseForge Worlds

worlds-curseforge-title = Förbannelse världar

worlds-curseforge-notice = CurseForge världar behöver CurseForge aktiverat + en API-nyckel. Om en värld är blockerad för distribution, öppna den i din webbläsare och importera manuellt.

worlds-curseforge-install = Installera

worlds-curseforge-blocked = Blockerad för distribution

worlds-curseforge-installed = CurseForge värld installerad.

settings-pastebin-type-custom = Anpassad

platform-custom = Anpassad

platform-import = Importera

platform-atlauncher = ATLauncher

platform-curseforge = Förbannelse

platform-ftb = FTB

platform-modrinth = Modrint

platform-technic = Teknik

loader-none = Ingen

loader-neoforge = NeoForge

loader-forge = Smedja

loader-fabric = Tyg

loader-quilt = Kvilt

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Renrum

loader-legacy-fabric = Äldre tyg

loader-horizon = Horisont (Rust)

browse-search-worlds-curseforge = Sök CurseForge världar.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Endast nedladdningsbara

browse-worlds-no-downloadable = Inga nedladdningsbara världar matchar detta filter.

browse-worlds-searching = Söker förbannelseForge.

browse-worlds-files-loading = Laddar världsfiler.

browse-worlds-select = Välj en värld för att inspektera den.

browse-worlds-files-empty = Inga filer listade för den här världen.

browse-worlds-file-version = Världsfil

browse-worlds-download-install = Ladda ner och installera världen

browse-worlds-installing = Installerar värld.

browse-worlds-blocked-fallback = Denna värld är blockerad för distribution. Öppna sin CurseForge sida i din webbläsare för att ladda ner den manuellt.

browse-worlds-open-page = Öppna CurseForge sida

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Blockerad för distribution

download-stage-downloading = Hämtar

download-stage-installing = Installerar

download-stage-resolving = Löser

download-stage-extracting = Extraherar

edit-components-loader-version = Ladda version: { $version}

edit-components-loader-latest = senaste stabila

edit-loader-title = Ändra mod laddare

edit-loader-desc = Uppdaterar den här instansens metadata. Laddarartefakter laddas ner vid lanseringen; inga filer kopieras nu.

edit-loader-horizon-note = Horizon är en ursprunglig rost motor och kan inte bytas härifrån.

edit-select-loader = Mod loader

edit-loader-version = Laddarversion (tom = senaste stable)

edit-loader-save = Tillämpa laddare

edit-loader-saving = Tillämpar.

edit-loader-saved = Mod-laddaren uppdaterad.

edit-vanilla-title = Ingen mod laddare installerad

edit-vanilla-desc = Vanilla och Horizon instanser kan inte köra mods. Installera Fabric, Quilt, Forge, NeoForge eller en annan stödd laddare i versionskomponenter, sedan komma tillbaka för att lägga till mods.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Installera en mod laddare innan du laddar ner mods.

edit-show-incompatible = Visa inkompatibla

edit-sort-enabled = Aktiverad

edit-sort-name = Namn

edit-sort-version = Version

edit-sort-size = Storlek

edit-sort-modified = Ändrad

edit-mods-no-match = Inga installerade moddar matchar detta filter.

edit-mod-actions = Åtgärder

edit-mod-details = Mod details

edit-mod-enabled = Aktiverad

edit-mod-disabled = Inaktiverad

edit-mod-description-empty = Detta mod's metadata innehåller ingen beskrivning.

edit-mod-mc-version = Minecraft

edit-mod-filename = Fil

edit-mod-incompatible-badge = Inkompatibel

edit-mod-incompatible-version = Denna mod byggdes inte för Minecraft { $version}.

edit-select-mod-hint = Välj en mod för att inspektera dess metadata och aktivera, inaktivera eller ta bort den.

edit-view-configs = Visa konfigurationer

edit-view-configs-title = Öppnar instans konfigurationsmappen

mod-show-incompatible = Visa inkompatibla

mod-incompatible = Inkompatibel

mod-incompatible-title = Inkompatibel version

mod-incompatible-confirm = Den här versionen matchar inte instansens Minecraft-version eller laddare. Installera den ändå?

mod-install-anyway = Installera ändå
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Vissa moddar kunde inte laddas ner automatiskt

curse-blocked-explain = Dessa CurseForge mods blockeras för tredjepartsdistribution eller kunde inte lösas. Ladda ner dem i din webbläsare, sedan installerar TwilightMC matchande burkar i minecraft/mods automatiskt.

curse-blocked-mod-name = Mod

curse-blocked-open = Öppna

curse-blocked-open-all = Öppna alla

curse-blocked-downloads-watcher = Titta på din nedladdningsmapp för matchande .jar-filer

curse-blocked-watching = Titta på nedladdningar

curse-blocked-installed = Installerad

curse-blocked-still-missing = Saknas fortfarande

curse-blocked-exact-url = Exakt nedladdnings-URL
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Säkerhetsdata efter modgrad

modgrade-view-page = Visa på Modgrad

modgrade-confirmed-malware = Bekräftad skadlig kod

modgrade-warning = Varning för säkerhet

modgrade-blocked-download = Ladda ner blockerad: malware bekräftat på denna plattform

modgrade-not-checked = Inte kontrollerad

modgrade-offline = Offline: användning av cachade säkerhetsdata

modgrade-feed-enabled = Modgrade malware feed (offline, noll-telemetry)

modgrade-live-lookup-enabled = Modgrade live project lookup (opt-in)

modgrade-settings-section = Säkerhet för Modgrad

settings-instances-source = Katalog för instans

settings-instances-source-twilightmc = TwilightMC katalog

settings-instances-source-prism = Prisma / MultiMC katalog

settings-instances-source-freesm = Freesm katalog

settings-instances-source-auto = Auto (föredrar Prism/Freesm)

dialog-export-mrpack = Exportera Modrinth paket

filter-mrpack = Modrinth paket (.mrpack)

edit-export-mrpack = Exportera .mrpack

settings-unlocked-secrets = Upplåsta hemligheter

settings-unlocked-secrets-desc = Hemliga teman som du har upptäckt.

settings-secret-theme = Hemligt tema

easter-egg-unlocked = Hemligt tema olåst: { $name}

badapple-title = Dåligt Apple!!

badapple-play = Spela

badapple-pause = Pausa

badapple-reset = Reset

badapple-close = Stäng

badapple-canvas-label = Dålig Apple siluett animation

badapple-note = En monokrom siluett hyllning. Inget ljud buntas.

theme-preset-christmas-dark = Mörk jul

theme-preset-christmas-light = Julljus

settings-seasonal-theme = Säsongstema (Auto Christmas i december)

settings-seasonal-theme-desc = Växla automatiskt till julmörker eller ljus under december.

settings-seasonal-enabled = Säsongsbetonat tema aktiverat.

settings-seasonal-disabled = Säsongsbetonat tema inaktiverat.

settings-december-banner = Det är december — prova jul Mörka/Ljus?

settings-december-apply = Tillämpa jultema

settings-december-dismiss = Avfärda
# Version Components (Prism-style component stack)

vc-loading = Laddar komponenter.

vc-filter-placeholder = Filtrera komponenter.

vc-col-name = Namn

vc-col-version = Version

vc-col-type = Typ

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mellanliggande Mappings

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Anpassad

vc-badge-custom = Anpassad

vc-badge-disabled = Inaktiverad

vc-toggle-enabled = Växla aktiverad

vc-saved = Komponent sparad.

vc-removed = Komponent borttagen.

vc-customized = Komponent anpassad till en lokal patch.

vc-reverted = Lokal patch återställd.

vc-version-changed = Version satt till { $version}.

vc-patch-saved = Patch sparad.

vc-added = Komponent tillagd.

vc-jarmod-added = Jar mod tillagd.

vc-install-loader = Installera Loader...

vc-change-version = Ändra version...

vc-move-up = Flytta upp

vc-move-down = Flytta ned

vc-remove = Radera

vc-customize = Anpassa

vc-revert = Återgå

vc-edit-json = Redigera JSON...

vc-add-empty = Lägg till tom...

vc-add-jarmod = Lägg till i Minecraft.jar...

vc-download-all = Ladda ner alla

vc-reload = Reload

vc-apply = Tillämpa

vc-add = Lägg till

vc-loader-installed = Laddare installerad.

vc-loader-note = Matchande mellanhand mappningar och LWJGL läggs till automatiskt när det behövs.

vc-mapping-version = Mellanliggande version (tom = match Minecraft)

vc-mapping-version-hint = matcha Minecraft

vc-change-version-title = Ändra version: { $name}

vc-version-search = Sök versioner.

vc-version-manual = Eller ange en version manuellt.

vc-no-versions = Inga versioner hittades.

vc-type-release = Släpp

vc-type-snapshot = Snapshot

vc-type-old-beta = Gammal Beta

vc-type-old-alpha = Gammal Alpha

vc-recommended = rekommenderad

vc-detail-kind = Snäll

vc-detail-local-patch = Lokal patch

vc-detail-requires = Kräver

vc-edit-json-hint = Redigering av lokala patches/<uid>.json override. UID kan inte ändras.

vc-empty-name = Komponentens namn

vc-download-all-done = Hämtade { $count } komponenter.

vc-detail-provenance = Proveniens

vc-provenance-upstream = Uppströms Meta

vc-detail-conflicts = Konflikter

common-copied = Kopierad

server-copy-failed = Kunde inte kopiera

server-state-crashed = Kraschad

server-section-minecraft = Minecraft

server-tab-software = Programvara

server-tab-plugins = Tillägg

server-address = Serverns adress

server-backups-open = Öppna

server-snapshots-note = Anteckning

server-snapshots-meta = Version / filer

server-snapshots-created = Ögonblicksbild skapad.

server-software-desc = Växla, uppgradera, nedgradera eller installera om serverprogramvaran och Minecraft-versionen på plats. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, och `eula.txt` bevaras.

server-software-current = Nuvarande

server-software-label = Server programvara

server-software-version = Minecraft version

server-software-loader-version = Ladda version (valfritt)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` bevaras; den inaktuella artefakten är återlöst.

server-software-blocked-running = Stoppa servern innan du byter programvara.

server-software-applying = Tillämpar.

server-software-apply = Tillämpa programvara

server-software-updated = Serverprogramvara uppdaterad.

server-plugins-desc = Hantera `.jar`s i `plugins/` (Paper/Purpur/Velocity) eller `mods/` (Fabric/Forge/NeoForge); aktivera/inaktivera (`.jar.disabled`), ladda upp, ta bort och 1-klicksinstallera från Modrinth.

server-plugins-add-local = Ladda upp .jar

server-plugins-empty = Inga plugins/moddar installerade.

server-plugins-added = Plugin tillagd.

server-plugins-installed = Plugin installerad.

server-plugins-delete-confirm = Ta bort { $name}?

server-plugins-enable = Aktivera

server-plugins-disable = Inaktivera

server-plugins-search-placeholder = Sök Modrinth plugins / mods...

server-plugins-no-results = Inga resultat.

server-plugins-install = Installera

server-stop = Stoppa

security-passed = Säkert / passerat

security-warning = Varning

security-confirmed-malware = Bekräftad skadlig kod

security-unverified = Overifierad / Rensad

security-not-checked = Inte kontrollerad

security-scan-safety = Skanna säkerhet

security-scan-plugins-safety = Scan Plugins Säkerhet

security-scanning = Skannar.

security-scanned = Säkerhetsskanning slutförd.

security-scan-failed = Skanning misslyckades.

security-attribution = Säkerhetsdata efter Modgrade.

security-section = Säkerhet & Skanning av skadlig kod

security-offline-note = Offline malware.json feed använder noll per mod telemetri; live lookup förfrågningar offentliga Modrinth/CurseForge ID eller valda filhashar när utlöses.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Modrinth hashverifiering (version_file SHA-1)

security-block-malware = Bekräftad skadlig kod kan inte laddas ner.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & minne

inst-settings-tab-window = Fönster & Konsol

inst-settings-tab-env = Miljö & kommandon

inst-settings-tab-notes = Anteckningar

inst-settings-override = Åsidosätt Globala inställningar

inst-settings-reset = Återställ till globala standardvärden

inst-settings-save = Spara inställningar

inst-settings-saved = Instansinställningar sparade.

inst-settings-reset-done = Instans åsidosätter återställs till globala standardinställningar.

inst-settings-loading = Laddar instansinställningar...

inst-settings-save-failed = Kunde inte spara instans inställningar.

inst-settings-using-global = Använda globala launcher-inställningar.

inst-settings-java-title = Java Installation

inst-settings-java-select = Upptäckt Java Runtime

inst-settings-java-auto = Auto-detektering / Global standard

inst-settings-java-path = Anpassad Java körbar

inst-settings-java-path-placeholder = Sökväg till javaw / java körbar

inst-settings-java-browse = Bläddra...

inst-settings-java-skip-compat = Hoppa över Java kompatibilitetskontroll

inst-settings-memory-title = Minne & sophämtare

inst-settings-memory-min = Minsta minne (MiB)

inst-settings-memory-max = Maximalt minne (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Standard

inst-settings-gc-auto = Automatiskt

inst-settings-gc-zgc = Generell ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikars G1GC

inst-settings-gc-custom = Anpassad

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Argument Applikation

inst-settings-jvm-mode-replace = Ersätt globala JVM-args

inst-settings-jvm-mode-append = Lägg till i globala JVM-args

inst-settings-jvm-args-placeholder = t.ex. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Partifönstret

inst-settings-window-maximized = Starta Maximerad / Helskärm

inst-settings-window-width = Fönsterbredd (px)

inst-settings-window-height = Fönsterhöjd (px)

inst-settings-console-title = Konsol och konto

inst-settings-console-inherit = Ärv global

inst-settings-console-yes = Ja

inst-settings-console-no = Nej

inst-settings-show-console = Visa konsolen medan du kör

inst-settings-auto-close-console = Auto-stäng konsolen när spelet avslutas rent

inst-settings-account-label = Föredraget konto

inst-settings-account-global = Använd aktivt globalt konto

inst-settings-env-title = Miljövariabler

inst-settings-env-desc = Anpassade miljövariabler som skickades till Minecrafts barnprocess.

inst-settings-env-key = Variabelt namn

inst-settings-env-value = Värde

inst-settings-env-add = Lägg till variabel

inst-settings-env-empty = Inga miljövariabler per instans definierade.

inst-settings-commands-title = Starta kommandon och krokar

inst-settings-commands-warning = Säkerhetsanteckning: Wrapper, pre-launch och post-exit kommandon exekvera direkt med dina lokala användarrättigheter. Ange endast kommandon du litar på.

inst-settings-wrapper-cmd = Wrapper Kommando

inst-settings-wrapper-placeholder = t.ex. gamemoderun eller mangohud --dlsym

inst-settings-prelaunch-cmd = Förstart av kommando

inst-settings-prelaunch-placeholder = Körs innan Minecraft startar (utan avbrott från utgång)

inst-settings-postexit-cmd = Efter avslutat kommando

inst-settings-postexit-placeholder = Körs efter Minecraft utgångar

inst-settings-commands-vars-hint = Tillgängliga variabler: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Instans anteckningar

inst-settings-notes-desc = Personliga anteckningar, modpack-påminnelser eller serveradresser för denna instans.

inst-settings-notes-placeholder = Skriv anteckningar för denna instans...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Optimera och deduplicera automatiskt efter installationer

cas-auto-deduplicate-desc = Kör icke-blockerande bakgrundsdeduplicering av mods/, resourcepacks/, och shaderpacks/ in i den globala CAS-butiken när nollkopieringslänkning är aktiverad.

security-partly-checked = Delvis kontrollerad

security-modgrade-lookup = Modgrad uppslag

security-modgrade-lookup-title = Kör Modgrade Project Lookup API-kontroll

security-modgrade-looking-up = Tittar upp...

security-modgrade-lookup-done = Modgradsökning komplett ({ $count } objekt markerade).

security-modgrade-lookup-failed = Uppslagning av Modgrad misslyckades.

security-modgrade-view-page = Visa på Modgrad
