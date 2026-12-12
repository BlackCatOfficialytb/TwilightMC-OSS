# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Avbryt

common-save = Lagre

common-close = Lukk

common-open = Åpne

common-reset = Reset

common-restore = Gjenopprett

common-delete = Slett

common-clear = Tøm

common-copy = Kopier

common-rename = Omdøp

common-back = Tilbake

common-next = Neste

common-add = Legg til

common-retry = Prøv igjen

common-refresh = Oppdater

common-loading = Loading…

common-unknown = ukjent

common-none = ingen

common-on = på

common-off = av

common-active = Aktiv

common-default = standard

common-custom = tilpasset

common-ok = Ok

backend-unavailable = Tauri backend er ikke tilgjengelig i dette forhåndsvisningen.

app-document-title = Skumring

## Alerts and toasts

alert-title = Varsel

alert-cancel = Avbryt

alert-ok = Ok

toast-dismiss = Klikk for å avvise

toast-region-label = Varsler

toast-logs-copied = Logger kopiert til utklippstavlen.

toast-copy-failed = Kopiering feilet: { $error}

toast-launch-failed = Start feilet: { $error}

toast-renamed = Omdøpt til { $name}.

toast-rename-failed = Navneendring feilet: { $error}

toast-exported-twpack = Eksportert { $name } som .twpack.

toast-export-failed = Eksport feilet: { $error}

toast-shortcut-created = Snarvei opprettet: { $path}

toast-shortcut-failed = Snarvei feilet: { $error}

## Application shell

app-name = Skumring

app-channel = beta

app-version = TwilightMC { $version}

nav-instances = Instanser

nav-servers = Servere & P2P

nav-downloads = Nedlastinger

nav-settings = Innstillinger

nav-accounts = Kontoer

nav-add-instance = Legg til forekomst

nav-manage-accounts = Administrer kontoer

nav-manage-signin = administrer & logg inn

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Skjul sidepanelet

nav-back-instances-title = Tilbake til instansbiblioteket

mode-launcher = App-Starter

mode-client = Klient

status-ready = Klar

status-launching = Kjører { $name }…

status-launching-server = Kjører { $name } → { $server }…

status-launching-world = Kjører { $name } → verden "{ $world }"…

status-launch-failed = Start mislyktes

status-modpack-installed = Moddpakke installert.

status-instance-trash = Forekomst flyttet til papirkurven.

status-instance-deleted = Forekomst slettet.

status-moved-group = Flyttet { $name } til { $group}.

status-ungrouped = { $name } er usruppert.

status-copied = Kopiert { $name}.

status-copy-failed = Kopiering feilet: { $error}

status-renamed = Omdøpt { $name } til { $newName}.

status-exported = Eksportert til { $path}.

status-packing = Pakker med 7z…

status-shortcut-created = Snarvei opprettet: { $path}

status-instance-created = Instansen { $name } er opprettet.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Filvelger er ikke tilgjengelig i denne bygget.

status-java-saved = Java innstillinger lagret.

status-folders-updated = Mapper oppdatert.

status-staging-cleaned = Testmiljø rengjort.

page-instances-title = Instanser

page-instances-subtitle = Biblioteket ditt – åpne veiviseren eller slipp en pakke.

page-servers-title = Servere & P2P

page-servers-subtitle = Opprett og kjør lokale servere med Minekube koble til tunnel.

page-downloads-title = Nedlastinger

page-downloads-subtitle = Direkte nedlastinger lander i en senere milepæl.

header-back-instances = Tilbake til Instanser

action-add-instance = Legg til forekomst

action-instance-folder = Instans mappe

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Innstillinger

filter-instances = Filtrere instanser…

console-title = Konsoll Drawer (sanntids-logger)

console-running = kjører

console-clear = Tøm

console-copy = Kopier

console-kill = Avslutt

console-hide = Skjul

console-collapse = Slå sammen konsollen

console-expand = Utvid konsoll

console-collapse-short = Skjul

console-kill-title = Drep spillprosessen

console-empty = Spilloutput vises her når du starter opp.

console-kill-requested = drap forespurt

console-exit-code = Launcher oppdaget at prosessen hadde opphørt, med exit-kode { $code }, eller 0x{ $hex}.

## Instance grid and card

grid-aria = Instanser

grid-no-match = Ingen instanser stemmer overens med "{ $query}".

grid-empty-title = Ingen instanser ennå

grid-empty-body = Opprett en fra en versjonsliste, eller slipp en .mrpack / .twpack inn i veiviseren.

grid-add = Legg til forekomst

instance-never-played = Aldri spilt

instance-menu = Meny

instance-play = Spill

instance-edit = Rediger forekomst

instance-open-folder = Åpne mappe

instance-view-logs = Vis logger

instance-delete = Slett

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, sist spilt på { $date }, totalt spilt for { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } installert

instance-name = Navn på forekomst

## Instance context panel

ctx-aria = Valgt instansedetaljer

ctx-close-title = Lukk panel (Esc)

ctx-close-aria = Fjern valg og lukk instanspanelet

ctx-change-icon-title = Endre instans-ikon

ctx-change-icon-aria = Endre ikonet for denne forekomsten

ctx-rename-title = Endre navn på forekomst

ctx-rename-aria = Endre navn på forekomst

ctx-group = Gruppe

ctx-launch-title = Start { $name}

ctx-launch-running = Et spill kjører allerede

ctx-kill-title = Stopp det kjørende spillet

ctx-change-group-title = Flytt denne forekomsten til en annen gruppe

ctx-group-none = Ingen gruppe

ctx-new-group = Ny gruppe…

ctx-add-group = Legg til

ctx-folder-title = Åpner instansmappen

ctx-folder-unknown = Ukjent lagringsplass

ctx-export-zip-title = Eksporter dette forekomsten som en .zip-fil

ctx-export-twpack-title = Eksporter dette eksemplet som en komprimert .twpack (7z)

ctx-copy-title = Klon denne forekomsten

ctx-shortcut-title = Lag en skrivebordssnarvei som åpner denne forekomsten

action-launch = Start

action-kill = Avslutt

action-edit = Rediger

action-change-group = Endre gruppe

action-folder = Mappe

action-export = Eksporter

action-export-twpack = Export .twpack

action-copy = Kopier

action-delete = Slett

action-shortcut = Opprett snarvei

action-rename = Omdøp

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

client-no-account = Ingen konto valgt

client-no-account-body = Velg eller opprett en konto for å se din karakter her.

client-open-accounts = Åpne kontobehandling

client-skin-title = Bytt mellom huden PNG

client-cape-title = Bytt cape PNG

client-reset-title = Tilbake til standard utseende

client-skin = Skinn…

client-cape = Kapp…

client-reset = Reset

client-quick-launch = Hurtig start

client-no-instances = Ingen instanser ennå

client-console-title = Åpne konsoll-skuffen

client-console = Konsoll

client-launch = STYRKE SPILL

client-game-running = GAME RUNNING…

client-no-instance = ingen forekomst valgt

client-my-servers = Mine servere

client-servers-note = bare du bestemmer hva du vil bo her

client-join = Delta

client-join-title = Bli med { $address } med { $instance}

client-remove-pin = Fjern fra serverne mine

client-no-pins = Ingen låste servere ennå — legg til en nedenfor.

client-pin-name = Navn

client-pin-address = host.or.ip[:port]

client-pin = Fest

client-pin-invalid = Adressen må være et vertsnavn (eventuelt vert:port).

accounts-overview = Oversikt

accounts-add = Legg til konto

accounts-saved = Lagrede kontoer

accounts-sections-aria = Kontoer seksjoner

accounts-overview-title = Oversikt over kontoer

accounts-overview-desc = Tegnet lanserer bruk, med det ytre laget luk/jakke.

accounts-preview-title = Forhåndsvisning { $name}

accounts-active-badge = AKTIV

accounts-uuid = Profil UUID

accounts-skin-source = Skin kilde

accounts-cape = Kappe

accounts-renewable = Fornybar token

accounts-skin-default = standard (Steve/Alex)

accounts-skin-custom = tilpasset skin

accounts-cape-custom = egendefinert cape

accounts-none = ingen

accounts-token-yes = Ja — stille oppdatering tilgjengelig

accounts-token-no = nei

accounts-empty-title = Ingen kontoer ennå

accounts-empty-body = Legg til en frakoblet profil, logg på med Ely.av eller Microsoft, eller pek på en hvilken som helst tilpasset Yggdrasil server — alt liv i "Legg til" avsnittet.

accounts-add-one = Legg til en konto

accounts-add-title = Legg til konto

accounts-add-desc = Frakoblede profiler, Ely.av (nettleser eller enhetskode), Microsoft og custom Yggdrasil servere.

accounts-saved-title = Lagrede kontoer

accounts-saved-desc = Angi den aktive profilen, forny tokens stil, rediger skinn - eller fjern kontoer. (Automatic Translation)

account-type-offline = Frakoblet

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Skinn og hode

account-refresh-title = Forny denne kontoens token

account-refreshing = Oppdaterer…

account-refresh = Oppdater token

account-set-active = Sett aktiv

account-remove = Fjern

accounts-remove-confirm-title = Fjerne { $name}?

accounts-remove-confirm = Denne kontoen og dens lagrede skall data vil bli fjernet fra startsiden. Du kan legge den til igjen senere.

accounts-removed = Kontoen er fjernet

account-no-accounts = Ingen kontoer ennå - legg til en ovenfor.

account-skin-label = Skinn:

account-cape-label = Kappe:

account-editor-save = Lagre

account-editor-clear = Tøm

choose-skin = Velg et skin PNG

choose-cape = Velg en cape PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Frakoblet

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Egendefinert

signin-offline-placeholder = Offline brukernavn (3-16 bokstaver, tall, _)

signin-offline-uuid = JVM UUID v3 forhåndsvisning:

signin-offline-note = Ingen passord, ingen validering — spillet kjører som dette brukernavnet med en deterministisk offline UUID.

signin-add = Legg til

signin-ms = Logg deg på med Microsoft

signin-ms-note = En enhetskode åpner innloggingen på microsoft.com/link — noe passord noensinne er inne.

signin-requesting = Ber om enhetskoden…

signin-enter-code = Skriv inn denne koden på

signin-device-code = Enhet kode

signin-copied = Kopiert

signin-copy-code = Kopier koden

signin-restart = Omstart

signin-waiting = Venter på at du skal være ferdig med å logge inn…

signin-signed-in = Logget på - konto lagret.

signin-ely-done = Logget på - Ely.by kontoen er lagret og aktiv.

signin-another = Logg inn med en annen konto

signin-ely-title = Logg inn med Ely.av

signin-ely-browser = Logg inn med nettleser (anbefales)

signin-ely-waiting = Venter på nettleser…

signin-ely-browser-note = Åpner konto.ely.av i nettleseren din og returnerer automatisk - ingen passord taste inn launcheren.

signin-ely-device = Bruk en enhetskode i stedet

signin-ely-open = Åpne side

signin-ely-classic = Klassisk innlogging (reservel) — brukernavn og passord

signin-ely-classic-note = Skape og UUID kommer rett fra Ely.by. Launcher injiser SHA-256 bekreftet authlib-injektoragent, rettet mot auth.ely.by — ingen URL til konfigurasjon.

signin-username-email = Ely.by brukernavn eller e-post

signin-password = Passord

signin-signing-in = Logger på…

signin-sign-in = Logg inn

signin-custom-url = Server URL (authlib-injector)

signin-custom-username = Brukernavn (3-16 bokstaver, tall, _)

signin-skin-png = Skin PNG:

signin-cape-png = Kapp PNG:

signin-add-custom = Legg til egendefinert konto

signin-custom-note = Launcher auto-henter SHA-256 verifiserte authlib-injektoragenten inn i <shared>/libraries/ ved neste lansering av denne kontoen.

## Settings

settings-sections-aria = Innstillinger seksjoner

settings-back-title = Tilbake til instansbiblioteket

settings-appearance = Utseende

settings-java = Java & minne

settings-horizon = Horisont motor

settings-storage = Mapper

settings-api = Tjenester

settings-accessibility = Tilgjengelighet

settings-about = Om & Oppdateringer

settings-accounts-title = Åpne siden med dedikerte kontoer

settings-appearance-title = Utseende

settings-appearance-desc = Tema modus og ankomst som nylig har fullført hele oppstartsprogrammet.

settings-theme = Tema

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Mørkt bakken

settings-light-ground = Lys bakke

settings-accent = Uthevet farge

settings-icon-pack = Ikon pakker

settings-icon-pack-desc = Et glyph satt som brukes ved oppstartskjerm. Fluent (Auto) følger temaet.

pack-hint-fluent-auto = Freesm Fluent · følger temaet

pack-hint-fluent = Fritt Fluent · lys blekk

pack-hint-fluent_dark = Fransk Fluent · hvitt blekk

pack-hint-breeze_dark = Prisme · KDE knuse mørk

pack-hint-breeze_light = Prisme · KDE knuse lys

pack-hint-pe_colored = Prisme · Helfarger PE

pack-hint-twemoji = Emoji glyphs · det klassiske uttrykket

theme-preset-twilight-dark = Skumring Mørk

theme-preset-twilight-light = Skumring Lys

theme-preset-catppuccin-latte = Katppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox Mørk

theme-preset-gruvbox-light = Gruvbox Lys

theme-preset-high-contrast = Høy kontrast

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Lysrør i flytende

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Plukk mørk

icon-pack-breeze_light = Pause Lys

icon-pack-pe_colored = Prisme PE Farget

icon-pack-twemoji = Twemoji

settings-custom-theme = Opprett et tilpasset tema

settings-custom-theme-desc = Bygg din egen palett; den bor i denne nettleseren og blir med i rutenettet over.

settings-theme-name = Navn på tema

settings-ground-type = Type bakke

settings-dark = Mørk

settings-light = Lys

settings-token-bg1 = Canvas

settings-token-bg2 = Overflate

settings-token-bg3 = Lilla

settings-token-border1 = Border

settings-token-fg1 = Tekst

settings-token-fg2 = Avgrenset tekst

settings-token-accent1 = Utheving

settings-token-accent2 = Stjerne aksent

settings-token-color-label = { $label } farge

settings-token-hex-label = { $label } hex

settings-clone-theme = Klon aktivt tema

settings-save-theme = Lagre tema

settings-import-export = Import / Eksport

settings-theme-json = Lim inn et eksportert tema JSON her

settings-export-draft = Eksporter utkast

settings-import-json = Importer fra JSON

settings-clone-title = Kopier det aktive temaets farger inn i byggeren

settings-export-title = Skriver utkastet til bygger i feltet

settings-import-title = Lagrer JSON i feltet som et egendefinert tema og gjelder det

settings-custom-loaded = Lastet det aktive temaets tokens — svakt og lagret.

settings-theme-saved = Lagret { $name}”.

settings-theme-deleted = Tema er slettet.

settings-theme-exported = Tema JSON skrevet nedenfor - kopier det til del.

settings-theme-expected = Forventet et temaobjekt.

settings-theme-imported = Importert “{ $name}”.

settings-theme-import-failed = Import feilet: { $error}

settings-delete-theme = Slett { $name}

settings-language = Språk

settings-language-desc = Velg språk for startsiden. Endringer gjelder umiddelbart.

language-en-US = Norsk bokmål (nb-NO)

language-vi-VN = Tieεεng Vieεt (Under progresjon)

settings-language-translations-title = Hjelp oversette TwilightMC

settings-language-fluent-desc = Alle strenger er Prosjektstrømmefiler i lokale/<lang>/ main.ftl. Oversettelser er kommunedrevet på Crowdin — manglende språk faller tilbake til engelsk.

settings-crowdin = Oversett på Crowdin

settings-java-title = Java & minne

settings-java-desc = Hvilken JVM kjører spillet og hvor mye minne det får.

settings-java-runtime = Java kjøretid

settings-java-auto = Auto-funn (anbefalt)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Egendefinert — { $path}

settings-java-probing = Angående systemrøtter…

settings-java-none = Ingen kjøretider oppdaget.

settings-java-rescan = Rescan JREs

settings-java-browse = Bla gjennom / legge til egendefinert Java…

settings-java-checking = Sjekker…

settings-java-apply = Bruk

settings-java-active = Aktiv kjøretid:

settings-java-auto-lower = auto-oppdaging

settings-java-not-applied = (valget er ikke brukt ennå)

settings-java-added = Lagt til Java { $major } ({ $version})

settings-java-applied = Applied. Oppføringer vil bruke denne kjøretiden.

settings-java-reverted = Tilbakestilt til auto-oppdaging.

settings-java-active-badge = aktiv

settings-memory-title = Minne allokering

settings-memory-hint = 0 = launcher standard. Anbefalt: 2048–4096.

settings-save-java = Lagre Java-innstillinger

settings-gc-preset = Søppel kollektor forhåndsinnstilling

settings-gc-default = Standard (JVM-standard)

settings-gc-auto = Automatisk (smart)

settings-gc-zgc = Generational ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikar G1GC

settings-gc-custom = Egendefinert

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Live JVM forhåndsvisning

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Velg en Java kjørbar

filter-java = Java

settings-horizon-title = Horisont motor

settings-horizon-desc = Den innebygde rustmotoren. Instanser laget med Horisont lastebiler, vanlige verdener uten JVM; launcheren lastes ned og verifiserer Mojang sine eiendeler i delt butikk før hver lansering. Den binære gruppen er aldri samlet — pek startskjermen på ditt eget bygg.

settings-horizon-store = ressurser / + eiendeler/objekter/…

settings-horizon-binary = Horisont binær

settings-horizon-placeholder = C:\Horizon\horizon.exe (tom = ikke konfigurert)

settings-horizon-browse = Bla gjennom…

settings-horizon-save = Lagre

settings-horizon-configured = Konfigurert

settings-horizon-not-configured = Ikke konfigurert

settings-horizon-missing = (fil ikke funnet)

settings-horizon-saved = Lagret. Horisontinstanser starter med denne bretten.

settings-horizon-cleared = Klasses. Horisontinstanser kan ikke starte før en binær er satt.

settings-horizon-contract = Start kontrakt:

settings-horizon-contract-note = Horisont utgangstrøm i konsoll-skuffen. Stans motoren bruker samme prosess-treet som Java-instanser.

settings-horizon-contract-line = horisont for klienten --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Oppdag installert

settings-horizon-detected = Oppdagede bygninger

settings-horizon-none-detected = Ingen lokal versjon funnet.

settings-horizon-use = Bruk

settings-horizon-releases = Tilgjengelige versjoner

settings-horizon-latest = Siste stabile

settings-horizon-install = Installer utgivelse

settings-horizon-installed = Installert { $tag }. Den er nå den aktive Horisontbare.

settings-horizon-no-platform = Det finnes ingen publiserte versjoner for denne plattformen.

dev-mode-unlocked = Utviklermodus låst opp.

settings-dev-title = Utvikler

settings-dev-desc = Avansert diagnostikk og feilsøkingsverktøy for launcher og mod-utviklere. Endrer endringer her påvirker hver JVM oppstart.

settings-dev-hint = TwilightMC versjon

settings-dev-mode = Utvikler Modus

settings-dev-mode-desc = Avslører utviklerverktøy og gjør det mulig for WebVis-inspektørens snarvei (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modding og feilsøking

settings-dev-jdwp = JDWP feilsøker (JVM launches)

settings-dev-jdwp-port = JDWP port

settings-dev-mixin = Mixin debug-eksport + verbose logging

settings-dev-filesystem = Filsystem & CAS diagnostikk

settings-dev-symlinks = Uprivilegerte symlinker

settings-dev-symlinks-na = Gjelder ikke på denne plattformen

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Link strategi

settings-dev-refresh = Oppdater diagnostikk

settings-dev-storage = Lagring og stans

settings-dev-inspect-config = Inspiser twilight_config.json

settings-dev-config-title = Konfigurer rå startskjerm

settings-dev-close = Lukk

dev-actions-title = Utvikler handlinger

dev-copy-command = Kopier oppstartskommandoen for Rå

dev-copy-id = Kopier Instans-ID / Slug

dev-copy-path = Kopier lagringssti

dev-copied-command = Rå oppstartskommando kopiert.

dev-copied-id = Instans ID kopiert.

dev-copied-path = Lagringsbanen kopiert.

settings-choose-horizon = Velg Horisontmotor binær

filter-executable = Kjørbar

settings-folders-title = Mapper

settings-folders-desc = Hvor instanser, biblioteker, mods og nedlastinger lever. Blank input vil holde standard under app datamappen.

cas-title = Global CAS & Zero-Kopi Lenker

cas-desc = En delt innholdsadressert butikk (uv-stil) avleder modifikasjonprofiler over tilfeller mens start fortsetter å arbeide — mods link inn fra CAS i stedet for duplisering.

cas-enable = Bruk CAS-hardlinker/symlinker/-forbindelser

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = CAS-størrelse: { $size}

cas-refresh = Oppdater

cas-optimize = Optimaliser & Deduplicate Instances

cas-done-deduplicate = Optimalisert { $files } fil(er) – reclaimed { $size}.

cas-gc = Rengjør Ubrukt Cache (GC)

cas-done-gc = Fjernet { $count } ubrukte CAS-blob(s) ({ $size } har mottatt).

settings-app-data = Mappe for app-data

settings-open-app-data = Åpne app-mappen i filutforsker

settings-folder-default = (standard)

settings-folder-custom = (custom)

settings-folder-reset-title = Tilbake til standard undermappe for app-data

settings-folder-pick = Velg en mappe

settings-folder-open = Åpne denne mappen i filutforsker

settings-staging = Staging: { $path}

settings-purge = Rens testmiljø

settings-purge-title = Tømmer byggeplassen

settings-purge-running = Utilgjengelig mens et spill kjører

settings-folder-instances = Instanser

settings-folder-instances-hint = Instansbibliotek; adopterer en eksisterende Prism eller FreesmLauncher butikk når tilgjengelig

settings-folder-shared = Delte biblioteker og ressurser

settings-folder-shared-hint = Her lanseres tegninger av artifaktbiblioteket

settings-folder-versions = Versjoner

settings-folder-versions-hint = Versjons metadata og jar-format

settings-folder-mods = Modifikasjoner

settings-folder-mods-hint = Sentrale mods mappe / cache

settings-folder-icons = Ikoner

settings-folder-icons-hint = Egendefinerte instans-ikoner

settings-folder-java = Java kjøringer

settings-folder-java-hint = Auto-nedlastet Java

settings-folder-skins = Stiler

settings-folder-skins-hint = Lokale stiler og gratis kapper butikk

settings-folder-downloads = Nedlastinger

settings-folder-downloads-hint = Nedlastinger & midlertidig staging

settings-folder-servers = Servere

settings-folder-servers-hint = Server manager rot (en mappe per server)

settings-api-title = Tjenester

settings-api-desc = Valgfrie nøkler for tredjeparts APIer. Launcheren fungerer helt uten dem – hver standardflyt er nøkkelord.

settings-cf-key = CurseForge API-nøkkel

settings-cf-configured = (konfigurert)

settings-cf-not-set = (ikke angitt)

settings-cf-desc = Valgfritt: skaff deg din egen nøkkel fra CurseForge for Studios, eller motta en via Freesm Launcher om du foretrekker. Brukt av CurseForge modifikasjons-nettleseren i appen og til automatisk nedlasting fra importerte CurseForge-pakker; lagret lokalt og har aldri blitt pakket.

settings-cf-enabled = Aktiver CurseForge integrasjon

settings-cf-enabled-hint = Skrur av alle CurseForge API-anrop. Keyless import og Modrinth nedlastinger fortsetter å virke.

settings-cf-get-key = Få din CurseForge API-nøkkel på console.curseforge.com

settings-cf-placeholder-saved = ••••••••••• (spart – lim inn en ny nøkkel for å erstatte)

settings-cf-placeholder = Lim inn din CurseForge API-nøkkel

settings-cf-save-title = Lagre CurseForge API-nøkkelen (tom nullstiller den)

settings-cf-saved = Lagret. Importerte CurseForge pakker vil løse nedlastingene av dem.

settings-cf-cleared = Cleared. The zero-key flow (Modrth core mods + manual import) forblir aktiv.

settings-a11y-title = Tilgjengelighet

settings-a11y-desc = Assistive profiler som tilpasser forslag, innstallerer og starter oppsett for brukere av skjerm eller bildetekst.

settings-blind-title = Blind modus

settings-blind-desc = Skjermleser og lyd navigering. Forbereder Minecraft Tilgang og romlige lydmods på Fabrikk; Fabrikk er sterkt anbefalt over Vanilla eller Horisont.

settings-blind-aria = Blindmodus (skjermleser og lydnavigasjon): foreslår Minecraft Access on Fabric og anbefaler Fabric via Vanilla eller Horisont

settings-blind-toggle = Blindmodus av/på

settings-deaf-title = Deaf modus

settings-deaf-desc = Lukkede bildetekster & visuelle lyder. Håndterer showSubtitles:true i valgmuligheter.txt før hver lansering og foreslår visuelle lydoppslagsmodus.

settings-deaf-aria = Deaf Mode (lukkede bildetekster og visuelle lydkuver): viser undertekster som er sant i valgmuligheter.txt før lansering og foreslår visuelle stillings-moduser

settings-deaf-toggle = Slå av/på døv modus

settings-a11y-status = Blind Mode er { $blind }. Deaf Mode er { $deaf}.

settings-about-title = Om & Oppdateringer

settings-about-desc = Bygg lenker til info og prosjektarbeid.

settings-about-version = TwilightMC { $version}

settings-about-channel = beta

settings-github = GitHub repository

settings-releases = Utgivelser (stabile bygninger)

settings-report = Rapporter et problem

settings-kofi = Støtte på Ko-fi

settings-about-footer = En åpen kildekode Minecraft startskjerm. Vanilla, Fabric and Quilt i dag; flere lastere lanserer på senere milepæler.

## Edit instance

edit-sections-aria = Del av forekomst

edit-back = Tilbake til forsiden

edit-components = Versjon komponenter

edit-mods = Modifikasjoner

edit-screenshots = Skjermbilder

edit-logs = Logger

edit-settings = Innstillinger

edit-components-title = Versjon komponenter

edit-components-desc = Versjonen stabel denne instansen lanserer med.

edit-components-mc = Minecraft { $version}

edit-components-loader = Laster: { $loader}

edit-components-last = Sist spilt: { $date}

edit-components-never = aldri

edit-components-future = Versjonskomponenten bytter (opp/nedgradert med fremdrift) markerer i en senere milepæl.

edit-mods-desc = Alle .jar-filer i denne instansens mods-mappe, byttes inn og pusser nytt navn på plass.

edit-mods-installed = Installert ({ $count})

edit-filter-mods = Filtrer installerte mods…

edit-get-more-mods-title = Bla gjennom og installere mods rett fra modden

edit-get-more-mods = Skaff flere modifikasjoner

edit-enable = Aktiver

edit-disable = Deaktiver

edit-delete-mod = Slett { $name}

edit-mods-loading = Laster inn mods…

edit-mods-empty = Ingen modifikasjoner installert - bruk Mod for å velge .jar-filer, eller få flere mods.

edit-add-mod = Add Mod

edit-open-mods = Åpne Modifikasjonsmappen

edit-open-mods-title = Åpner instans mods mappen

edit-worlds = Verdener

edit-worlds-title = Verdener

edit-worlds-desc = Enkeltspiller verdener i minecraft/saves. Sikkerhetskopier er zip-arkiver i backup-mappen.

worlds-installed = Verdener ({ $count})

worlds-launch = Spill

worlds-launch-title = Starter spillet rett inn i { $name}

worlds-backup = Sikkerhetskopi

worlds-backup-title = Zips { $name } inn i sikkerhetskopieringsmappen

worlds-backup-done = Sikkerhetskopiert { $name } → { $path}

worlds-loading = Laster inn verdener…

worlds-empty = Ingen verdener enda, lag en i spillet og den vises her.

worlds-backups = Sikkerhetskopier ({ $count})

worlds-backups-empty = Ingen sikkerhetskopier enda, bruk Backup til å Zip en verden.

worlds-open-backups = Åpne sikkerhetskopieringsmappe

worlds-open-backups-title = Åpner mappen med instans sikkerhetskopier

worlds-restore-title = Gjenoppretter verdenen i { $name } tilbake til sparemappen

worlds-restore-confirm-title = Gjenopprett denne sikkerhetskopien?

worlds-restore-confirm = Gjenoppretter verdenen i { $name } erstatter gjeldende verdensmappe for det samme navnet. Spillet bør ikke kjøres.

worlds-restore-done = Gjenopprettet verdenen fra { $name}.

edit-resourcepacks = Ressurs pakker

edit-resourcepacks-title = Ressurs pakker

edit-resourcepacks-desc = Pakkearkiver i minecraft/ptomcepacks, nyeste først.

edit-shaderpacks = Shader Pakker

edit-shaderpacks-title = Shader Pakker

edit-shaderpacks-desc = Shader arkiver i minecraft/shaderpacks, nyeste først.

packs-installed = Installert ({ $count})

packs-loading = Laster pakker…

packs-empty = Ingen pakker ennå — last ned en fra Modrinth eller importer et .zip.

packs-browse-packs = Bla gjennom ressurspakker på moduser

packs-browse-shaders = Bla gjennom Shader pakker på modrth

packs-browse-title = Søker Modrinth for pakker som er kompatible med denne versjonen

packs-add = Importer .zip…

packs-add-title = Velg pakkearkiver som skal importeres

packs-open-packs = Åpne mappe for ressurspakker

packs-open-packs-title = Åpner mappen «cepack»

packs-open-shaders = Åpne Shader Pakker mappe

packs-open-shaders-title = Åpner shaderpacks mappe

packs-download = Nedlasting

packs-download-title = Laster ned valgt pakke i pakkene mappen

packs-downloaded = Nedlastet { $name}.

packs-delete-confirm-title = Slette denne pakken?

packs-delete-confirm = Fjerner { $name } fra pakkemappen for godt.

packs-fonts-confirm-title = Ressurspakke inneholder fonter

packs-fonts-confirm =
    { $name } inneholder { $count } { $count ->
        [one] skriftfil
       *[other] fontfiler
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 og nyere kan kjøre kode fra en ondsinnet .ttf font i en ressurspakke (Minecraft2Shell). Bare importer du stoler på.

packs-fonts-confirm-action = Importer uansett

packs-fonts-cancelled = Import avbrutt: { $name } inneholder skrifter og ble ikke kopiert.

screenshots-copy-image = Kopier bilde

screenshots-copy-path = Kopier sti

screenshots-copied-image = Bilde kopiert til utklippstavlen.

screenshots-copied-path = Sti kopiert til utklippstavlen.

screenshots-open-folder = Åpne mappe

screenshots-copy-image-error = Skjermbilde er ikke lastet ennå.

screenshots-preview-unavailable = Forhåndsvisning utilgjengelig

logs-copy-log = Kopier logg

logs-copied-log = Logg kopiert til utklippstavlen.

logs-empty-content = (tom loggfil)

logs-select-hint = Velg en logg eller krasj-rapport for å vise innholdet.

screenshots-delete-confirm-title = Slette dette skjermbildet?

screenshots-delete-confirm = Fjerner { $name } fra skjermbilder mappen for godt.

screenshots-deleted = Skjermbilde slettet.

edit-screenshots-title = Skjermbilder

edit-screenshots-desc = Hvert PNG i minecraft/screenshots, nyeste først.

edit-screenshots-loading = Laster inn skjermbilder…

edit-screenshots-empty = Ingen skjermbilder enda - trykk F2 i spillet for å ta opp en.

edit-open-screenshots = Åpne skjermbildemappe

edit-open-screenshots-title = Åpner mappen med skjermbilder

edit-logs-title = Logger

edit-logs-desc = Loggfiler i minecraft/logs, nyeste først. Live spill utgang gjengir i konsollskuffen.

edit-logs-loading = Laster logger…

edit-logs-empty = Ingen loggfiler ennå — logger vises etter den første oppstarten.

edit-open-log-title = Åpner denne loggfilen

edit-open-console = Åpne konsoll

edit-open-logs = Åpne loggmappen

edit-open-logs-title = Åpner loggmappen

edit-open-crash-reports = Krasj rapporter

edit-open-crash-reports-title = Åpner mappen med krasj-rapporter

edit-settings-title = Innstillinger for instans

edit-settings-desc = Oppsett av en disk i denne forekomsten.

edit-name = Navn på forekomst

edit-name-desc = Visningsnavnet på tvers av tabell- og kontekstpanelet; mappens id holder seg kalt.

edit-game-folder = Spillmappe: { $path}

edit-mods-folder = Modemappe: { $path}

edit-icon-title = Instanse ikon

edit-icon-desc = Velg et medfølgende launcher-ikon, et Twemoji, eller et tilpasset bilde.

edit-change-icon = Endre ikon…

edit-export-title = Eksporter

edit-export-desc = En .zip holder alle filer verbatim. A . wpack er en 7z-pakke med mods, konfigurasjoner, ressurs- og skyggepakker — logger, krasjrapporter og innfødte er hoppet over.

edit-export-zip = Eksporter .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Advarsel (Avanserte brukere)

edit-cleanroom-body = CleanroomMC kjører 1.12.2 på moderne Java (21+). Bruk IKKE det med mindre du forstår hvordan det fungerer – det er vanskelig å krasje, og kun et begrenset delsett av Forge mods støtter det.

edit-future = Fornye, laste ned og installere java overstyringer på en senere milepæl; bruk kontekstpanelet til grupper og kopier.

edit-assist-missing =
    { $mods } { $count ->
        [one] er
       *[other] er
    } ikke installert ennå – anbefalt for din tilgjengelighetsprofil. Nødvendige avhengigheter (f.eks. Fabric API) installerer automatisk.

edit-assist-install = Installer anbefalte tilgangs-modifikasjoner

edit-assist-installing = Installerer…

edit-assist-installed = Tilgjengelighetsmodeller installert.

## New instance wizard

wizard-type-releases = Utgivelser

wizard-type-snapshots = Snapshots

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Eksperimenter

wizard-loader-none = Ingen

wizard-choose-icon = Velg et eksempel

wizard-change = Endre

wizard-icon = Ikon

wizard-instance-name-version = Instansnavn ({ $version})

wizard-instance-name = Navn på forekomst

wizard-group = Gruppe

wizard-no-group = Ingen gruppe

wizard-loading-versions = Henter versjonsliste…

wizard-retry = Prøv igjen

wizard-type-release = Utgivelse

wizard-type-snapshot = Snapshot

wizard-type-beta = beta

wizard-type-alpha = Alfa

wizard-type-experiment = Eksperiment

wizard-version = Versjon

wizard-released = Utgitt

wizard-type = Type:

wizard-latest = siste

wizard-no-versions = Ingen versjoner samsvarer med dette filteret.

wizard-search = Søk i versjoner…

wizard-shown = { $count } vist

wizard-types = Typer

wizard-mod-loader = Mod loader

wizard-unsupported = Denne modnedlasteren støttes ikke enda.

wizard-no-loader = Ingen mod loader er valgt.

wizard-horizon-note = Innebygd rustmotor: Laster vaniljaverdener uten Java, ved å bruke den verifiserte lageret av eiendeler. Set the Horizon binary path in Settings > Horizon Engine before the first launch. (Automatic Copy)

wizard-cleanroom-title = Advarsel (Avanserte brukere)

wizard-cleanroom-body = CleanroomMC kjører 1.12.2 på moderne Java (21+). Bruk IKKE det med mindre du forstår hvordan det fungerer – det er vanskelig å krasje, og kun et begrenset delsett av Forge mods støtter det.

wizard-cleanroom-version = Rengjøringsrommet kjører bare Minecraft 1.12.2 – velg den versjonen for å fortsette.

wizard-legacy-warning = Eldre stoffer retter seg mot Minecraft { $version } og eldre; nyere versjoner skal bruke vanlig Fabric.

wizard-legacy-recommended = Minecraft { $version } foretrekker moderne Fabrikk – Legacy Fabric er den anbefalte lastebilen.

wizard-blind-notice = Blindmodusmelding: Vanilla Minecraft er innebygd med Narkrator mangler 3D-verdennavigasjon og blokkinspeksjon. Vi anbefaler på det sterkeste å velge Fabric eller Quilt med Minecraft Access.

wizard-a11y-mods = Tilgjengelighetsmoduser

wizard-a11y-installed = Installert rett etter at forekomsten er opprettet.

wizard-a11y-qfapi = Avhengigheter løser gjennom QFAPI.

wizard-loader-version = Loader versjon

wizard-loading-builds = Laster inn builds…

wizard-build-placeholder = versjon (tom = siste stabil)

wizard-build-unavailable = Bygge liste utilgjengelig – skriv en versjon.

wizard-latest-stable = Siste stabile

wizard-unstable = (ustabil)

wizard-help = Hjelp

wizard-help-title = Åpner prosjektet README

wizard-selected = Valgt Minecraft { $version}

wizard-pick = Velg en versjon for å fortsette

wizard-create-title = Opprett forekomsten

wizard-creating = Oppretter…

wizard-warning-icon = Instansen er opprettet, men ikonet kunne ikke brukes: { $error}

wizard-warning-group = Forekomst er opprettet, men gruppen kunne ikke sett: { $error}

wizard-warning-group-append = Gruppen kunne ikke sett: { $error}

wizard-warning-mod = Instansen opprettet, men { $mod } kunne ikke installeres: { $error}

wizard-warning-mod-append = { $mod } kunne ikke installeres: { $error}

wizard-platforms-aria = Utgifter til forekomst

wizard-custom = Egendefinert

wizard-import = Importer

wizard-import-title = Importer et instansarkiv

wizard-import-filter = Instans arkiv

wizard-import-note = Inspiser et Pris/MultiMC eller CurseForge .zip, eller en .mrpack / .twpack, og velg deretter instansnavn og gruppe.

wizard-import-url = Arkiv sti eller URL

wizard-import-inspect = Undersøk

wizard-import-inspecting = Kontrollerer…

wizard-import-browse = Bla gjennom…

wizard-import-source-required = Velg et arkiv eller lim inn en URL først.

wizard-import-preview-hint = Inspiser et arkiv for å forhåndsvise format, Minecraft-versjon og mod loader.

wizard-import-format-prism = Prisme / multiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Modulering

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Tekstil

wizard-import-loader-quilt = Slukt

wizard-import-loader-forge = Smi

wizard-import-loader-neoforge = ¶Forge

wizard-import-loader-legacyfabric = Eldre stiltak

wizard-import-loader-cleanroom = Rensommet

wizard-import-loader-horizon = Horisont

wizard-import-entries = { $count } filer

wizard-import-overrides = { $count } overstyringer

wizard-import-missing-title = Modifikasjoner som trenger en manuell nedlasting

wizard-import-missing-hint = Ingen CurseForge API-nøkkel er konfigurert, eller forfatteren blokkerer tredjeparts nedlastinger. Åpne hvert prosjekt i nettleseren og plasser jarene i modulmappen til instansen.

wizard-import-open-mod = Åpne prosjektet { $id}

wizard-import-required = obligatorisk

wizard-import-success = Importert “{ $name}”.

wizard-import-missing-status = { $count } mod(er) trenger fortsatt en manuell nedlastning.

wizard-import-finish = Fullfør

wizard-import-install = Importer forekomst

wizard-import-installing = Importerer…

wizard-coming-soon = Kommer snart

wizard-soon = Snart

wizard-refresh = Oppdater

wizard-refresh-versions-title = Last versjonslisten Minecraft på nytt

wizard-refresh-loaders-title = Last byggingslaster på nytt

wizard-loader-none-label = Ingen

wizard-loader-neoforge = ¶Forge

wizard-loader-horizon = Horisont (ledd)

wizard-unsupported-short = ustøttet

assist-minecraft-access-hint = Kjerne: skjermleser & 3D spatial navigasjon

assist-sound-physics-hint = Valgfritt: romlig akustikk og retningsøks

assist-echosight-hint = Retningsbestemt lydradar og prioritert undertekster

assist-subtitles-hint = Merker i verden for retningsinformasjon

assist-visible-sound-hint = Hurtigtast blokk/enhet lyd i verden

assist-soundsight-hint = Visuell trussel ring og forbedrede undertekster

## Modrinth browser

modrinth-title = Bla gjennom og last ned Modifikasjoner

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Kategorier

modrinth-sort = Sorter

modrinth-sort-relevance = Relevans

modrinth-sort-downloads = Mest nedlastet

modrinth-sort-updated = Sist oppdatert

modrinth-sort-newest = Nyeste

modrinth-search = Søk modden…

browser-search-modrinth-mod = Søk modden…

browser-search-modrinth-resourcepack = Søk modrth ressurspakker…

browser-search-modrinth-shader = Søk modrinth shaders…

browser-search-curseforge-mod = Søk CurseForge mods…

browser-search-curseforge-resourcepack = Søk CurseForge ressurspakker…

browser-search-curseforge-shader = Søk i CurseForge shaders…

modrinth-searching = Søker Modrinth…

modrinth-type-to-search = Skriv for søk.

modrinth-no-results = Ingen mods for MC { $version }{ $loader } match “{ $query}”.

modrinth-installed = installert

modrinth-queued = kø

modrinth-by = av { $author } · { $downloads } nedlastinger

modrinth-by-author = av { $author}

modrinth-download-count = { $downloads } nedlastinger

modrinth-unknown-author = ukjent

modrinth-select = Velg en mod å inspisere den.

modrinth-version = Versjon

modrinth-loading-versions = Laster versjoner…

modrinth-latest = Siste ({ $version})

modrinth-latest-compatible = Siste kompatible

modrinth-no-mods = Ingen modifikasjoner valgt

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } valgt

modrinth-clear = Tøm

modrinth-review = Gjennomgå og bekreft…

modrinth-review-title = Alle tanker i kø mod pluss nødvendige avhengigheter for bekreftelse

modrinth-filters = Filtre

modrinth-selected-version = Valgt versjon

modrinth-select-for-download = Velg for nedlasting

modrinth-remove-from-queue = Fjern fra køen

curseforge-key-required = CurseForge søker trenger din personlige API-nøkkel.

curseforge-key-hint = Legg den til i Innstillinger → API nøkler eller installer mods manuelt: Last ned .jaren i nettleseren din, og deretter bruk Legg til i Mods fanen.

curseforge-install = Installer

curseforge-installed = Installert { $name}.

curseforge-imported = Importert { $name } i mods-mappen.

curseforge-blocked = Blokkert nedlasting

curseforge-fallback-title = Manuell nedlasting kreves

curseforge-fallback-desc = { $name } er blokkert for direkte distribusjon, så launcheren ikke kan laste den ned. Åpne i nettleseren din for å laste ned, og importer deretter den nedlastede .jar.

curseforge-open-browser = Åpne i nettleser

curseforge-import-jar = Importer lastet ned .jar…

modrinth-category-optimization = Optimalisering

modrinth-category-utility = Nytteverktøy

modrinth-category-library = Bibliotek

modrinth-category-worldgen = Verdens generasjon

modrinth-category-accessibility = Tilgjengelighet

modrinth-category-technology = Teknologi

modrinth-category-adventure = Eventyr

modrinth-category-decoration = Dekorasjon

modrinth-category-mobs = Vesener

modrinth-category-equipment = Utstyr

modrinth-category-food = Mat

modrinth-category-storage = Lagring

modrinth-category-transportation = Transport

modrinth-category-game-mechanics = Spill mekaniker

## Mod download review

review-title = Bekreft nedlasting

review-desc = Du er i ferd med å laste ned følgende mods — bare rader med sjekk vil bli lastet ned.

review-resolving = Løser mods og deres avhengigheter…

review-mod = Mod

review-version = Versjon

review-file = Fil

review-source = Kilde

review-size = Størrelse

review-required-by = nødvendig av { $mods}

review-already-installed = er allerede installert

review-selection = ditt utvalg

review-advisory = Hente: { $note}

review-empty = Køen er tom.

review-downloading =
    Laster ned { $count } { $count ->
        [one] -filen
       *[other] filer
    }…

review-will-download = { $selected } av { $total } radene skal lastes ned

review-back = Tilbake

review-confirm = Bekreft og last ned

review-confirm-button = Laster ned…

review-confirm-title = Laster ned hver avkryssede fil (SHA-1 verifisert) til denne instansens mappe

review-downloaded =
    Nedlastet { $count } { $count ->
        [one] modin-fil
       *[other] mod files
    }.

review-download-failed = Nedlasting feilet: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Leser pakke…

install-instance-name = Navn på forekomst

install-busy = Installerer…

install-confirm = Install Modpack

install-title-attr = Stader nedlastinger og overstyrer pakken i en ny forekomst

install-files = { $count } filer

install-downloaded-title = { $downloads } nedlastet, { $overrides } overstyrte

install-vanilla = Vanilla

install-latest-stable = (siste stabile)

twpack-title = Import .twpack

twpack-reading = Leser pakke…

twpack-desc = Pakkemodus, konfigurer, ressurspakker og shader pakker - aldri logger, krasjrapporter eller innfødte. Alle arkivbanen blir validert før utpakking.

twpack-import-busy = Importerer…

twpack-import = Import .twpack

twpack-import-title = Validerer alle arkiv-banen, så pakke ut til en ny forekomst

twpack-entries = { $count } oppføringer

## Icon picker

icons-title = Instanse ikon

icons-close = Lukk

icons-close-aria = Lukk ikonvelger

icons-sources-aria = Ikonkilder

icons-tab-prism = Prisme / Fri

icons-tab-legacy = Klassisk (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Egendefinert bilde…

icons-choose-aria = Velg et eksempel

icons-custom-desc = Velg en PNG, JPG, SVG, WEBP eller ICO fra disk. Filen er kopiert til instansmappen, så forekomsten forblir selvinneholdet.

icons-copying = Kopierer…

icons-choose-file = Velg fil…

## Accent picker

accent-builtin = innebygd

accent-preset-title = { $name } ankomst

accent-preset-aria = { $name } aksentfarge

accent-custom = Tilpasset aksentfarge

accent-hex = Uthevet hex-verdi

accent-invalid = ugyldig hex

accent-live = live forhåndsvisning

## 3D skin viewer

skin-3d-unavailable = 3D forhåndsvisning utilgjengelig

skin-outer-toggle = Slå av/på det ytre laget på hat/jakkelken

skin-outer = Ytre lag: { $state}

## Servers

servers-title = Servere & P2P

servers-new = Ny server

servers-scanning = Skanner servere…

servers-empty-title = Ingen lokale servere ennå

servers-empty-body = Lag en med veiviseren – Vanilla, papir eller purpur, Stoff eller Rust-native PumpkinMC.

server-state-running = Kjører

server-state-starting = Starter

server-state-stopping = Stopper

server-state-stopped = Stoppet

server-connect = Minekube tilkobling

server-tunnel-active = Tunnel aktiv

server-waiting-endpoint = Venter på endepunkt…

server-offline = Frakoblet

server-copy-share = Kopier delingslink

server-start-tunnel = Begynn å aktivere tunnelen

server-reinstall-connect = (Re)Installer tilkoblings-plugin

server-offline-notice = Offline Server Notice: Med online-mode=false, kan alle koble til med hvilket som helst brukernavn eller spoof administrator UUIDs.

server-install-authme = Installer AuthMeReloaded (Anbefalt for Frakoblede servere)

server-graceful-stop = Graceful Stop

server-start = Begynn

server-restart = Omstart

server-open-folder = Åpne mappe

server-edit-properties = Rediger egenskaper

server-delete = Slett

server-no-output = Ingen output yet — start the server.

server-console-running = konsoll-kommando…

server-console-stopped = start serveren først

server-props-aria = Rediger serverens egenskaper

server-props-title = server.properties – { $id}

server-props-saved = Egenskaper lagret – start serveren på nytt for å gjelde.

server-action-failed = Server-handlingen mislyktes

server-save-failed = Lagring mislyktes

server-authme-installed = AuthMeMeoaded installert i plugins/.

server-connect-installed = Minekube Connect plugin installert i plugins/.

server-share-copied = Del adresse kopiert - send den til dine venner!

server-share-copy-failed = Kopiering feilet - velg adressen manuelt.

server-delete-title = Slett server?

server-delete-message = Dette fjerner servermappen og alle filer i den.

server-created = Server { $name } opprettet.

server-orphaned-badge = Foreldreløs (stille)

server-kill-orphaned = Drep foreldreløs prosess

server-connect-status-disabled = Deaktivert

server-connect-instructions = Bli med på internett via delingsadresse mens serveren kjører - ingen port videresending. Adressen ser ut som ditt.connect.minekube.net.

server-connect-enable = Aktiver tilkobling

server-connect-disable = Deaktiver tilkobling

server-connect-install = Installer plugin

server-connect-remove = Fjern tilkobling

server-connect-enabled-toast = Minekube Connect aktivert — pluginen installerer ved neste server start.

server-connect-disabled-toast = Minekube tilkobling deaktivert.

server-connect-removed = Minekube tilkobling plugin fjernet.
# server control panel

servers-manage = Administrer

server-tab-console = Konsoll

server-tab-files = Filer

server-tab-properties = Egenskaper

server-tab-startup = Startup

server-tab-backups = Sikkerhetskopier

server-tab-network = Nettverk

server-metric-cpu = Prosessor

server-metric-memory = Minne

server-metric-disk = Disk

server-metric-uptime = Oppetid

server-metric-state = Tilstand

server-metric-disk-hint = Den totale størrelsen på servermappen.

server-address-label = Server adresse

server-address-copied = Serveradresse kopiert.

server-copy-address = Kopier serveradresse

server-props-native-hint = Innfødte servere beholder sin port i Pumpkin.toml – bare serverporten brukes her.

server-startup-preview = Kommando for oppstarten

server-startup-memory-min = Min. minne (MiB)

server-startup-memory-max = Max minne (MiB)

server-startup-port = Port

server-startup-jvm-flags = Egendefinerte JVM flagg

server-startup-jvm-hint = Mellomromsatørt; satt inn før minnesflaggene.

server-startup-java = Java kjøretid

server-startup-java-hint = Tom velger serverversjonen den beste automatisk oppdages kjøretiden for serveren.

server-startup-eula = Auto-godta lisensavtalen

server-startup-eula-hint = Skriver eula=true ved start; av holder aksept i påvente av dette frem til du redigerer eula.txt.

server-startup-running-block = Stopp serveren før redigering av den.

server-startup-saved = Oppstart lagret - brukt ved neste start.

server-files-name = Navn

server-files-size = Størrelse

server-files-modified = Endret

server-files-new-folder = Ny mappe

server-files-folder-name = Mappe navn

server-files-folder-created = Mappe opprettet.

server-files-upload = Last opp filer

server-files-uploaded = { $count } fil(er) lastet opp.

server-files-archive = Arkiver valgte

server-files-archived = Arkivert til { $name}

server-files-delete-selected = Slett valgte

server-files-delete-confirm = Slette { $count } valgte oppføringer?

server-files-deleted = { $count } element(er) slettet.

server-files-not-editable = Bare tekstkonfigurasjoner kan redigeres her - bruk åpen mappe for andre filer.

server-files-empty = Denne mappen er tom.

server-files-editor-title = Tekst til editor

server-files-unsaved = Ulagrede endringer

server-files-discard = Forkast

server-files-saved = Fil lagret.

server-backups-desc = Backups zip world and identity configs into the server backups folder.

server-backups-create = Opprett sikkerhetskopi

server-backups-created = Opprettet

server-backups-created-toast = Sikkerhetskopi opprettet.

server-backups-empty = Ingen sikkerhetskopier ennå.

server-backups-restore = Gjenopprette sikkerhetskopien?

server-backups-restore-confirm = Gjenopprett { $name } over serverfilene?

server-backups-restored = Sikkerhetskopiering gjenopprettet – start serveren på nytt for å bruke.

server-backups-delete-confirm = Slette { $name}?

server-network-connect-desc = Minekube Connect gir denne serveren en offentlig delingsadresse. Aktiver den i opprettelsesveiviseren.

## New server wizard

newserver-title = Ny server

newserver-aria = Ny server

newserver-step1 = Velg serverprogramvaren.

newserver-checking = Kontrollerer tilgjengelige versjoner…

newserver-cpu = Vertets CPU-mål: { $target } – opprinnelige bygg matcher det ({ $label}).

newserver-step2 = Velg versjonen for { $software}.

newserver-fetching = Henter versjoner…

newserver-step3 = Navn, port og minne.

newserver-name = Server navn

newserver-name-placeholder = Min server

newserver-port = Port

newserver-memory = Minne: { $min }-{ $max } MiB

newserver-max-below-min = Max minne er under min — flagget er hoppet over.

newserver-step4 = Hvem kan nå serveren?

newserver-local = Kun lokalt

newserver-local-desc = LAN og localhost — ingen tunnel.

newserver-connect = Aktiver Minekube koble til Tunnel

newserver-connect-desc = Bli med over Internett uten port videresending (connect.minekube.com).

newserver-offline = Frakoblet modus (online-mode=false)

newserver-offline-desc = Tillater sprukket / tredjepartsklienter. TwilightMC anbefaler AuthMeReloaded for disse serverne.

newserver-offline-warning = Offline Server Notice: Med online-mode=false, kan alle koble til med hvilket som helst brukernavn eller spoof administrator UUIDer. Du kan 1-klikk installere AuthRelMeoaded fra serverkortet etterpå.

newserver-create = Lag Server

newserver-creating = Oppretter…

newserver-next-networking = Neste: Nettverk

newserver-next = Neste

newserver-back = Tilbake

software-paper-note = High-performance Bukkit server

software-purpur-note = Papirfork, maksimal konfigurerbarhet

software-vanilla-note = Offisiell Mojang server

software-fabric-note = Lettvektsmod loader

software-pumpkin-note = Flertrådet innfødt server

software-velocity-note = Moderne proxy (ingen verden)

software-forge-note = Mod loader – automatisk installasjonsprogram

software-neoforge-note = Mod laster, auto-installasjonsprogram

software-steel-note = Lokal server, auto-nedlasting

## BareBones gate

barebones-title = BareBones mal kreves

barebones-aria = BareBones mal kreves

barebones-message = CleanroomMC krever badebasemodifikasjonene (Fugisisk, MixinBooter, Confignår når som helst, Scalar Legacy) for å starte 1.12.2 på en sikker måte.

barebones-install = Installer kjernemodeller fra Modrinth – ingen nøkkel kreves

barebones-install-note = Fugue, MixinBooter, Konfighver gang for 1.12.2 (forge)

barebones-import = Importer lastet ned .zip…

barebones-import-note = CurseForge-pakke zip (manifest.json + overstyrte/)

barebones-open = Åpne grenseboermal på CurseForge

barebones-open-note = Last ned zip-filen der, og importer den over

barebones-scalar = Skalar Legacy er bare CurseForge-: Installasjonen ved ett klikk dekker de tre andre og porten går uten det.

barebones-close = Lukk

barebones-launch = Start 1.12.2

barebones-installed =
    Installert { $count } { $count ->
        [one] core mod
       *[other] kjernemodder
    }: Fugue, MixinBooter, ConfigAnyed.

barebones-scalar-note = Skalardisk Legacy er CurseForge-bare og ble hoppet over – porten er fornøyd uten den. Importer hele BareBones zip hvis du vil det også.

barebones-imported =
    Imported { $name } { $version }: { $count } { $count ->
        [one] overstyre filen
       *[other] overstyre filer
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listet mod-fil var
       *[other] listet modifikasjonsfiler var
    } og ikke lastet ned — legg inn en CurseForge API-nøkkel i Innstillinger > API nøkler for å hente dem automatisk.

barebones-import-filter = CurseForge modpack

barebones-import-title = Importer en CurseForge modpack zip

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Slipp en .mrpack eller .twpack her

install-modpack-or-paste = eller lim inn sti / URL under

install-modpack-placeholder = C:\downloads\pack.mrpack ″https://modrinth.com/…

install-modpack-installing = Installerer…

install-modpack-install = Installer .mrpack

delete-title = Slett forekomst

delete-body = Slette { $name } og alle filene dine?

delete-move-trash = Flytt til papirkurv

delete-move-trash-title = Flytter mappen inn i .twilight-trash ved siden av instansene

delete-permanently = Slett permanent

delete-permanently-title = Fjerner denne instansmappen permanent

prompt-rename-title = Endre navn på forekomst

prompt-rename-message = Velg et nytt visningsnavn for { $name}.

prompt-rename-placeholder = Navn på forekomst

prompt-rename-confirm = Omdøp

dialog-export-instance = Eksporter forekomst

dialog-export-twpack = Eksporter forekomst som .twpack

dialog-export-zip = Eksporter forekomst som .zip

filter-zip-archive = Zip arkiv

filter-twilight-pack = Twilight pakning

filter-images = Bilder

filter-mods = Modifikasjoner

edit-add-mods-title = Legg til mods

dev-warning-banner = Ustøttet / Utviklermodus: Usignert utviklerbygg, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 og --developer-enkeltspiller støttes ikke og kan forstyrre verdener eller pause lagring.

dev-copy-command-unredacted = Kopier unredacted Launch Command (inneholder tokens)

dev-copied-command-unredacted = Start-kommandoen Uredacted kopieres - behold den privat.

dev-unredacted-warning = Denne kommandoen inneholder tokener direkte. Kopier det bare for lokal feilsøking og deler det aldri noe.

dev-provenance = Provenance

settings-dev-horizon = Horisontal utvikler flagg

settings-dev-horizon-desc = Disse flaggene påvirker Horisont (still) bare utløsere, og injiseres kun mens utviklermodus er aktivert.

settings-dev-horizon-offline = Angi HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (utskrevet fra-kilde / utgått)

settings-dev-horizon-single-player = Pass-utvikleren-en-spiller

settings-dev-horizon-allow-unsigned = Tillate usignerte eller lokale bygge-til-kilde-Horisontale binærfiler

settings-dev-rss = Prosessen RSS på Launcher

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Siste oppstartsfaser

settings-dev-phase-preflight = Forskyvning

settings-dev-phase-assets = Eiendeler

settings-dev-phase-natives = Innfødte

settings-dev-phase-spawn = Fremkall

settings-dev-phase-total = Totalt

settings-dev-ms = { $value } ms

settings-dev-no-launch = Ingen avgang målt ennå.

settings-dev-history = Utvikler starthistorikk

settings-dev-history-desc = Avgitt markeringslogg for lansering i utviklermodus.

settings-dev-history-clear = Tøm logg

settings-dev-history-clear-confirm = Slette alle innspilte utviklerlanser?

settings-dev-history-cleared = Utvidelser-startloggen er fjernet.

settings-dev-history-empty = Ingen utvikler starter opp.

settings-dev-history-flags = Flagg

settings-dev-config-redacted = Sensitive nøkler og tokens utløses automatisk.

dev-mode-tap-hint = Trykk { $remaining } flere ganger for å låse opp utviklermodus.

dev-mode-disabled = Utvikler modus deaktivert.

dev-mode-active = Utvikler Modus

dev-mode-badge = Utvikler

settings-dev-master = Aktiver utviklermodus App

settings-dev-master-desc = Master Switch for diagnostikk, feilsøkingsflagg og Horisontutvikler. Slår det av å skjule alle utviklerverktøyet umiddelbart.

about-brand-title = TwilightMC { $channel } v{ $version }

about-workspace = Arbeidsområde v{ $version}

about-host = Verten { $os } / { $arch}

about-updates-title = Oppdateringer

about-updates-desc = Oppdateringer er alltid ditt valg: TwilightMC markerer aldri en server i bakgrunnen eller installerer noe uten at du klikker.

about-updates-deferred = En manual, kanal-bevisst "Sjekk for oppdateringer" er på pre-Beta roadmap. Bruk utgivelsessiden til å se på tagger og sjekksummer.

about-update-channel = Oppdater kanal

about-update-check = Se etter oppdateringer

about-update-checking = Checking GitHub Releases…

about-update-current = Gjeldende versjon: { $version}

about-update-latest = Siste på { $channel }: { $tag}

about-update-newer = En nyere utgivelse er tilgjengelig.

about-update-current-ok = Du er oppdatert på denne kanalen.

about-update-open = Åpne utgivelsesside

about-update-notes = Slipp notater

about-update-error = Oppdatering avmerking: { $error}

about-update-checksums = Verifiser sjekksums.sha256 før du kjører en nedlastet build.

about-channels-title = Kanal oversikt

about-channel-stable = Stabil

about-channel-stable-desc = Fullt støttet utgivelser; bug fixes land bare på den nyeste Stable minor.

about-channel-star = Stjerne (Beta)

about-channel-star-desc = Frossen fra beta-grenen; bare feilrettinger og polske land der.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Rask forhåndsvisning av forhåndsvisning av formater og flagg kan endres mellom versjoner.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Rullebygget fra hovedmynt, erstattet av hver trykk, aldri lappet.

about-ecosystem-title = Økosystem & støtte

about-link-issues = Rapporter feil

about-link-crowdin = Crowdin oversettelser

about-link-cas = twilight-cas på crates.io

about-link-discord = Discord samfunn

about-support-title = Frivillig støtte

about-support-desc = TwilightMC er gratis, ad-free og telemetry: cosmetics selges aldri. Ko-fi-bidrag er frivillige og går til fremtidige kodingskostnader.

about-security-title = Sikkerhet og lisenser

about-security-desc = Binærfiler er ikke signert. Verifiser nedlastinger mot sjekksums.sha256 og reprodusere dem fra offentlige GitHub Actions-prosesser før de kjører.

about-license-desc = Flernivå-lisenser: Brukthyppighet (inkludert twilight-cas) er Apache-2.0, launcheren og app-kassen er AGPL-3,0 eller senere.

about-credits-desc = Foto: PrismLauncher, FreesmLauncher, Modrinth, Horizon, Catppuccin og Twitter Twemoji (CC-BY 4.0); takket være cheryy_on_top og mimoji for tilgjengelighetsinspirasjonen Blind/Deaf.

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Auto-Last ned Java

settings-java-autodownload-desc = Last ned en bekreftet JDK/JRE fra offisielle leverandører til den konfigurerte Java-kjøretids-mappen. Publiserte kontrollsamer verifiseres før utpakking.

java-download-major = Java versjon

java-download-action = Last ned og installer

java-download-working = Laster ned Java { $major}.

java-download-done = Installert Java { $major }: { $path}

java-download-error = Nedlasting feilet: { $error}

## Launcher Home

settings-crash-title = Anonym krasj rapporter

settings-crash-desc = Av som standard. Ingenting blir samlet inn eller sendt i bakgrunnen. Et krasj åpner en forhåndsvisning av den rødte rapporten, og du kan avgjøre om den skal kopieres, åpne et problem eller sende den.

settings-crash-enabled = Aktiver programvisning for krasjrapporter

settings-crash-prompt = Spør før du sender en feilrapport

settings-crash-endpoint = Rapportens endepunkt

settings-crash-endpoint-hint = Valgfritt HTTPS endepunkt brukes av sendingsknappen.

settings-crash-saved = Innstillinger for krasjrapportering er lagret.

crash-title = Krasj rapport (anonymisert)

crash-warning = Gjennomgå hver linje nedenfor. Ingenting er sendt med mindre du klikker Send.

crash-no-endpoint = Ingen sluttpunkt konfigurert – kopier rapporten eller åpne et problem i stedet.

crash-disable = Ikke spør igjen

crash-copy = Kopier rapport

crash-copied = Kopiert til utklippstavlen.

crash-issues = Åpne sakstype

crash-send = Send rapport

## Developer debug protocol

crash-sending = Sender…

crash-sent = Rapport sendt.

crash-error = Sende feilet: { $error}

crash-close = Lukk

header-back-home = Tilbake til forsiden

nav-back-home-title = Tilbake til hjem

client-oneclient-attribution = Fellesskapspakke av Polyfrost • Hentet via modrinth

client-oneclient-attribution-polyfrost = Samfunnet modpack av Polyfrost • Hentet fra Polyfrost CDN

client-oneclient-mc-version = Minecraft versjon

client-oneclient-fetching = Henter OneClient versjoner…

client-oneclient-fetching-detail = Leser den signerte katalogen fra Modrinth

client-oneclient-refresh = Oppdater OneClient katalogen

client-oneclient-empty = Ingen versjon av En-klient tilgjengelig akkurat nå.

client-oneclient-install = Installer og start

client-oneclient-installing = Installerer…

client-oneclient-update = Oppdater og start

client-oneclient-installed = Installert { $name}

client-twilightmc-client-title = TwilightMC klientmodpakke

client-twilightmc-client-desc = Offisiell vanilla+ optimalisering & HUD suite

client-twilightmc-client-coming-soon = Kommer snart

## Accounts

settings-wallpaper = Bakgrunnsbilde

settings-wallpaper-desc = Vis en bakgrunn bak startskjermen: velg en buntet scene eller bruk ditt eget bilde.

settings-wallpaper-none = Ingen bakgrunn

settings-wallpaper-custom = Egendefinert bilde

settings-wallpaper-choose-image = Velg bilde

settings-wallpaper-remove = Fjern bakgrunnsbilde

settings-wallpaper-dim = Overlegg styrke

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Skumring

settings-wallpaper-preset-ocean = Hav

settings-wallpaper-preset-forest = Skog

settings-emoji-pack = Emoji pakke

settings-emoji-pack-desc = Kunstverket som ble brukt på emojier på tvers av startsiden. Mangler symboler faller tilbake til Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter kunst · standard

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google-kunstverk · flatt farge

emoji-pack-fluent-3d = Fluens 3D

emoji-pack-hint-fluent-3d = Microsoft artwork · glossy 3D

emoji-pack-fluent-color = Fluent farge

emoji-pack-hint-fluent-color = Microsoft kunstverk · flat farge

emoji-pack-fluent-flat = Influensa Flatt

emoji-pack-hint-fluent-flat = Microsoft kunstverk · minimal flat

emoji-pack-fluent-high-contrast = Fluens høy kontrast

emoji-pack-hint-fluent-high-contrast = Microsoft kunstverk · fet kontrast

cas-stats-reflinks = Reflektere: { $count}

cas-stats-hardlinks = Maskinlinker: { $count}

cas-stats-junctions = Punkt: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Kopier: { $count}

server-tab-overview = Oversikt

server-tab-analytics = Analyser

server-tab-filesystem = Filsystem

server-tab-snapshots = Snapshots

server-tab-schedules = Tidsplaner

server-tab-resources = Ressurser

server-tab-settings = Innstillinger

server-tab-activity = Aktivitet

server-overview-loader = Laster

server-overview-software = Programvare

server-overview-version = Versjon

server-overview-java = Java kjøretid

server-overview-java-auto = Automatisk gjenkjent

server-overview-port = Port

server-overview-disk-of = av { $total}

server-overview-recent = Siste aktivitet

server-overview-no-activity = Ingen aktivitet registrert ennå.

server-analytics-desc = Live-prøver mens tjeneren kjører; historien oppbevares for denne økten.

server-analytics-cpu = Prosessor

server-analytics-memory = Minne (MiB)

server-analytics-disk = Disk

server-analytics-uptime = Oppetid

server-analytics-samples = { $count } prøver

server-analytics-avg = avG

server-analytics-peak = topp

server-analytics-session = økt

server-analytics-empty-title = Ingen prøver ennå

server-analytics-empty = Start serveren for å samle live CPU, minne, disk og oppetid prøver.

server-snapshots-desc = Lettvekt `snapshots/` point-in-time snapshots (versjon, størrelse, tidsstempl, note, diff); forskjellig fra `backups/`.

server-snapshots-create = Opprett øyeblikksbilde

server-snapshots-created-toast = Øyeblikksbilde opprettet.

server-snapshots-empty = Ingen bilder ennå.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Gjenopprett { $name } over serverfilene?

server-snapshots-restored = Snapshot gjenopprettet - start serveren på nytt for å bruke.

server-snapshots-delete-confirm = Slette { $name}?

server-schedules-desc = Gjentakende oppgaver kjører launcheren mens serveren kjører.

server-schedules-add = Legg til plan

server-schedules-empty = Ingen tidsplaner ennå.

server-schedules-action = Handling

server-schedules-command = Send konsollkommando

server-schedules-snapshot = Opprett øyeblikksbilde

server-schedules-restart = Restart serveren

server-schedules-command-label = Konsoll kommando

server-schedules-interval = Hvert (sekunder)

server-schedules-interval-hint = Minst 10 sekunder.

server-schedules-enabled = Aktivert

server-schedules-run-now = Kjør nå

server-schedules-executed = Tidsplan utført.

server-schedules-created = Tidsplan lagt til.

server-schedules-deleted = Tidsplan fjernet.

server-schedules-needs-command = Skriv inn konsoll-kommandoen som skal sendes.

server-schedules-never = Aldri

server-schedules-on = På

server-schedules-off = Av

server-schedules-toggle = Veksle denne tidsplanen

server-schedules-delete-confirm = Slette { $action } tidsplanen?

server-schedules-col-action = Handling

server-schedules-col-interval = Intervall

server-schedules-col-last = Sist kjørt

server-schedules-col-state = Tilstand

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Planer bare brann mens serveren kjører.

server-resources-desc = Visual server config og de installerte plugins/mods.

server-resources-config = Server konfigurasjon

server-resources-port = Port

server-resources-max-players = Maks spillere

server-resources-motd = MOTD

server-resources-difficulty = Vanskelighetsgrad

server-resources-gamemode = Spillemodus

server-resources-online-mode = Pålogget modus

server-resources-online-hint = Online modus avviser ikke-autentiserte klienter. Slår den av trenger AuthMeMeReloaded.

server-resources-saved = Konfigurasjon lagret – start tjeneren på nytt for å gjelde.

server-resources-content = Programtillegg & mods

server-resources-content-empty = Ingen .jar filer installert ennå.

server-resources-content-hint = Veksle en krukke for å aktivere eller deaktivere den; Importer virkelige felter for å legge til innhold.

server-resources-import = Importer .krukke

server-resources-imported = { $count } jar(er) importert.

server-resources-enabled = Aktivert

server-resources-disabled = Deaktivert

server-resources-folder = Mappe

server-settings-identity = Server identitet

server-settings-name = Server navn

server-settings-name-hint = Gi nytt navn til server-mappen — stopp serveren først.

server-settings-rename = Omdøp

server-settings-renamed = Serveren endret navn.

server-settings-maintenance = Vedlikehold

server-settings-auto-eula = Auto-godta lisensavtalen

server-settings-auto-eula-hint = Writes eula=true ved hver start.

server-settings-orphan-none = Ingen foreldreløse prosesser.

server-settings-orphan-clean = Rydd opp orfan

server-settings-danger = Fare sone

server-settings-delete-hint = Fjerner server-mappen og alle filer i den.

server-activity-desc = Vedvarende revisjonslogg over launcher-handlinger for denne serveren (siste 200 enheter).

server-activity-empty = Ingen aktivitet registrert ennå.

server-activity-col-time = Tid

server-activity-col-event = Hendelse

server-activity-col-detail = Detaljer

server-activity-refresh = Oppdater

server-activity-started = Serveren startet

server-activity-stopped = Serveren stoppet

server-activity-killed = Server tvangsavsluttet

server-activity-orphan_cleaned = Orfan rengjort

server-activity-command = Kommando sendt

server-activity-snapshot_created = Øyeblikkbilde opprettet

server-activity-snapshot_restored = Øyeblikksbilde gjenopprettet

server-activity-file_modified = Fil endret

server-activity-file_uploaded = Fil lastet opp

server-activity-schedule_executed = Tidsplan utført

server-activity-schedule_failed = Tidsplan mislyktes

server-activity-renamed = Serveren har endret navn

server-activity-eula = EULA innstilling endret

about-link-tangled = Tangled speil (skrivebeskyttet)

about-credits-emoji = Emoji kunstverk: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) og Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Auto-nedlasting Java...

java-download-vendor = Leverandør

java-download-image-type = Pakketype

nav-home = Hjem

page-home-title = Hjem

page-home-subtitle = Biblioteket ditt i et øyeblikk

home-eyebrow = TwilightMC Launcher

home-welcome = Velkommen tilbake, { $name}

home-welcome-guest = Velkommen til TwilightMC

home-resume-hint = Din siste økt: { $name}

home-resume-empty = Velg en forekomst for å begynne å spille

home-resume-title = Start den sist spilte forekomsten

home-resume = Gjenoppta sist spilte

home-recent = Hopp tilbake

home-open-library = Åpne library

home-play = Spill

home-open = Åpne

home-open-title = Åpne Instansmappen

home-never-played = Aldri spilt

home-playtime-minutes = { $count } min spilte

home-playtime-hours = { $count } h spilt

home-no-recent = Ingen nylig spilte instanser ennå. Legg til en fra biblioteket for å starte.

home-discover = Oppdag på modenhet

home-discover-desc = Trendende samfunnsprosjekter, hentet etter etterspørsel. Ingen annonser, ingen sponsorer.

home-filter-mods = Modifikasjoner

home-filter-modpacks = Moddpakker

home-discover-loading = Laster prosjekter…

home-discover-offline = Frakoblet — Modrinen ble ikke nådd.

home-discover-empty = Ingenting trending akkurat nå.

home-retry = Prøv igjen

home-install = Installer

home-installed = Installert { $name}

home-need-instance = Opprett en forekomst først, så installer mods fra hjemmet.

home-view-project = Vis

home-system = System øyeblikksbilde

home-servers-card = Servere & P2P

home-servers-card-desc = Administrer dine servere og kilde-forbindelser

home-cas-card = CAS lagret

home-cas-card-desc = { $size } i den delte lenkebutikken

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Utviklermodus. Disse endepunktene eksponerer lokal startskjerm-tilstand - binder dem til localhost og krever en API-nøkkel før de blir utsatt.

settings-dev-debug-http-plain-warning = Plain HTTP: trafikk er ikke kryptert.

settings-dev-debug-no-auth-warning = Ingen API-nøkkel sett: hver lokal innringer stoler på.

settings-dev-debug-http-enabled = Aktiver HTTP-feilsøkingspunktet

settings-dev-debug-protocol-port = Port

settings-dev-debug-http-tls = Bruk TLS

settings-dev-debug-http-bind = Bundet til 127.0.0.1 som standard.

settings-dev-debug-mcp-enabled = Aktiver MCP endepunkt

settings-dev-debug-mcp-port = MCP port

settings-dev-debug-mcp-bind = Bundet til 127.0.0.1 som standard.

settings-dev-debug-require-key = Krev API-nøkkel

settings-dev-debug-no-key = Ingen nøkkel generert

settings-dev-debug-generate-key = Generer nøkkel

settings-dev-debug-clear-key = Tøm

settings-dev-debug-copy-key = Kopier

settings-dev-debug-cert = Sertifikat

settings-dev-debug-cert-pending = ikke generert ennå

settings-dev-debug-copy-cert = Kopier sti

settings-dev-debug-scopes = Les område

settings-dev-debug-copy-mcp = Kopier MCP-konfigurasjon

settings-dev-debug-protocol-refresh = Oppdater

settings-dev-debug-protocol-export = Eksporter sporing

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Ingen feilsøkingshendelser fanget ennå.

settings-dev-debug-key-generated = API-nøkkel generert.

settings-dev-debug-copied = Kopiert til utklippstavlen.

## Packs

packs-delete-title = Fjern { $name}

wizard-modrinth-packs = Moduler Moddpakker

wizard-modrinth-search = Søk i modulpakker…

wizard-technic-packs = Tekniske modpakker

wizard-technic-search = Søk i modpacks…

wizard-atlauncher-packs = ATLauncher modpakker

wizard-atlauncher-search = Søk ATLauncher modpacks…

wizard-atlauncher-loading = Laster ATLauncher modpacks…

wizard-atlauncher-empty = Ingen ATLauncher modpacks samsvarer med dette søket.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Mate beistet

wizard-ftb-import-only = FTB-pakningene er kun import. Last ned pakken med FTB-appen eller fra feed-the-beast. om, så importer arkivet her. TwilightMC bruker ikke FTB API-nøkkel.

wizard-ftb-import-action = Importer en FTB-pakke

wizard-pack-version = Versjon

wizard-pack-install = Installer

wizard-pack-installing = Installerer…

settings-services-pastebin = Service for Pastebin

settings-services-pastebin-desc = Valgfri logg / krasj opplasting og deling. Type, base URL og token er allerede overstatt; tom base-url bruker tjenestens standard.

settings-pastebin-type = Lim inn tjeneste type

settings-pastebin-base-url = Standard URL

settings-pastebin-token = API token

settings-pastebin-token-placeholder = valgfritt

settings-services-servers = Tjeneste servere

settings-metadata-server = Metadata server

settings-metadata-server-desc = Egendefinert Meta v1 base URL; tom = standard Mojang/Prism/Freesm feilet over kjetting.

settings-assets-server = Tjener for innhold

settings-fml-libraries-server = Eldre FML Bibliotek Server

settings-fml-libraries-server-desc = Egendefinert tidligere alderalderalder/FML bibliotekets base-URL (Minecraft 1.5.2 og tidligere); tom = standard.

settings-user-agent = Bruker Agent

settings-use-default = Bruk standard

settings-services-api-keys = API nøkler

settings-msa-client-id = Microsoft Authentication (MSA Client ID)

settings-msa-client-id-desc = Tilpasset overstyring; blank = innebygd standard.

settings-modrinth-token = Modrinth (odrinth Token)

settings-modrinth-token-placeholder = valgfri personlig token

settings-modrinth-token-desc = Valgfri personlig token som er knyttet til autorisasjon når du konfigurerer; tom = keyless. Aldri vist igjen etter lagring.

settings-technic-key = Teknikk (Teknisk API / Plattformnøkkel)

settings-technic-api-base = Technic API base URL

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Tjenester lagret.

wizard-curseforge-packs = CurseForge modpakker

wizard-curseforge-search = Søk CurseForge modpacks…

wizard-curseforge-keyless = CurseForge trenger en API-nøkkel og aktivert integrasjon. Konfigurer den i Innstillinger -> Tjenester -> API-nøkler -> CurseForge.

wizard-curseforge-manual-fallback = Åpne i nettleser for å laste ned manuelt

worlds-browse-curseforge = Bla gjennom CurseForge verdener

worlds-curseforge-title = CurseForge verdener

worlds-curseforge-notice = CurseForge-verdener trenger CurseForge aktivert + en API-nøkkel. Hvis en verden er blokkert for distribusjon, åpne den i nettleseren din og importere manuelt.

worlds-curseforge-install = Installer

worlds-curseforge-blocked = Blokkert for distribusjon

worlds-curseforge-installed = CurseForge verden installert.

settings-pastebin-type-custom = Egendefinert

platform-custom = Egendefinert

platform-import = Importer

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = Modulering

platform-technic = Teknikk

loader-none = Ingen

loader-neoforge = ¶Forge

loader-forge = Smi

loader-fabric = Tekstil

loader-quilt = Slukt

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Rensommet

loader-legacy-fabric = Eldre stiltak

loader-horizon = Horisont (ledd)

browse-search-worlds-curseforge = Søk i CurseForge verdener.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Kun nedlastbare

browse-worlds-no-downloadable = Ingen nedlastbare verdener stemmer overens med dette filteret.

browse-worlds-searching = Søker CurseForge.

browse-worlds-files-loading = Laster inn verdensfiler.

browse-worlds-select = Velg en verden du vil inspisere den.

browse-worlds-files-empty = Ingen filer oppført for denne verdenen.

browse-worlds-file-version = Verden fil

browse-worlds-download-install = Last ned og installer verden

browse-worlds-installing = Installerer verden.

browse-worlds-blocked-fallback = Denne verdenen er blokkert for distribusjon. Åpne CurseForge-siden i nettleseren din for å laste ned manuelt.

browse-worlds-open-page = Åpne CurseForge side

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Blokkert for distribusjon

download-stage-downloading = Laster ned

download-stage-installing = Installerer

download-stage-resolving = Løser

download-stage-extracting = Ekstraksjon

edit-components-loader-version = Loader versjon: { $version}

edit-components-loader-latest = siste stabile

edit-loader-title = Endre mod laster

edit-loader-desc = Oppdaterer denne instansens metadata. Last ned artifakter ved oppstart; ingen filer kopieres nå.

edit-loader-horizon-note = Horisont er en innebygd rustmotor og kan ikke slås herfra.

edit-select-loader = Mod loader

edit-loader-version = Lasterversjon (tom = siste stabil)

edit-loader-save = Bruk lastebil

edit-loader-saving = Bruke

edit-loader-saved = Mod Laster.

edit-vanilla-title = Ingen mod loader installert

edit-vanilla-desc = Vanilla og Horisontinstanser kan ikke kjøre modifikasjoner. Installer Fabric, Quilt, Forge, 3A Forge eller en annen støttet loader i versjonskomponenter, kom så tilbake for å legge til modifikasjoner.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Installer en mod loader før du laster ned mods.

edit-show-incompatible = Vis inkompatibel

edit-sort-enabled = Aktivert

edit-sort-name = Navn

edit-sort-version = Versjon

edit-sort-size = Størrelse

edit-sort-modified = Endret

edit-mods-no-match = Ingen installerte modder samsvarer med dette filteret.

edit-mod-actions = Handlinger

edit-mod-details = Mod details

edit-mod-enabled = Aktivert

edit-mod-disabled = Deaktivert

edit-mod-description-empty = Denne modens metadata har ingen beskrivelse.

edit-mod-mc-version = Minecraft

edit-mod-filename = Fil

edit-mod-incompatible-badge = Inkompatibel

edit-mod-incompatible-version = Denne modden er ikke bygget for Minecraft { $version}.

edit-select-mod-hint = Velg en mod til å inspisere dens metadata og endre, deaktiver eller slette den.

edit-view-configs = Vis konfigurasjoner

edit-view-configs-title = Åpner instansen config mappen

mod-show-incompatible = Vis inkompatibel

mod-incompatible = Inkompatibel

mod-incompatible-title = Inkompatibel versjon

mod-incompatible-confirm = Denne versjonen samsvarer ikke med instansens Minecraft-versjon eller -laster. Installer den likevel?

mod-install-anyway = Installer uansett
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Noen mods kunne ikke lastes ned automatisk

curse-blocked-explain = Disse CurseForge mods er blokkert for tredjeparts distribusjon, eller kunne ikke behandles. Last dem ned i nettleseren, deretter TwilightMC installerer tilsvarende skrivere til minecraft/mods automatisk.

curse-blocked-mod-name = Mod

curse-blocked-open = Åpne

curse-blocked-open-all = Åpne alle sider

curse-blocked-downloads-watcher = Ser på din Nedlastings mappe for matchende .jar-filer

curse-blocked-watching = Ser på nedlastinger

curse-blocked-installed = Installert

curse-blocked-still-missing = Mangler fortsatt

curse-blocked-exact-url = Exact nedlastings-URL
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Sikkerhetsdata etter modulgrad

modgrade-view-page = Vis på modul

modgrade-confirmed-malware = Bekreftet skadelig programvare

modgrade-warning = Advarsel for sikkerhet

modgrade-blocked-download = Nedlastingen blokkert: skadelig programvare bekreftet på denne plattformen

modgrade-not-checked = Ikke merket

modgrade-offline = Frakoblet: bruker bufrede sikkerhetsdata

modgrade-feed-enabled = Modgraving av malwarefeed (frakoblet, null-telemetri)

modgrade-live-lookup-enabled = Modgrade live prosjektoppslag (opt-in)

modgrade-settings-section = Modgrad sikkerhet

settings-instances-source = kilde for instansmappen

settings-instances-source-twilightmc = Skumring katalog

settings-instances-source-prism = Prisme / MultiMC katalog

settings-instances-source-freesm = Fransk katalog

settings-instances-source-auto = Automatisk (foretrukket Prism/Freesm)

dialog-export-mrpack = Eksporter modulpakke

filter-mrpack = Modrinth pack (.mrpack)

edit-export-mrpack = Eksporter .mrpack

settings-unlocked-secrets = Opplåste hemmeligheter

settings-unlocked-secrets-desc = Hemmelig temaer du har oppdaget.

settings-secret-theme = Hemmelig tema

easter-egg-unlocked = Hemmelig tema låst opp: { $name}

badapple-title = Dårlig app!!

badapple-play = Spill

badapple-pause = pause

badapple-reset = Reset

badapple-close = Lukk

badapple-canvas-label = Dårlig Apple silhouette animasjon

badapple-note = En monokrom-silhouette avgift. Ingen lyd er inkludert.

theme-preset-christmas-dark = Jule mørk

theme-preset-christmas-light = Julelys

settings-seasonal-theme = Sesongtema (Auto Christmas i desember)

settings-seasonal-theme-desc = Bytte automatisk til Jule Mørkt eller Lys i desember.

settings-seasonal-enabled = Sesongtemaet er aktivert.

settings-seasonal-disabled = Sesongtema er deaktivert.

settings-december-banner = Det er desember – prøv å spise mørkt / lyset?

settings-december-apply = Bruk juletema

settings-december-dismiss = Avvis
# Version Components (Prism-style component stack)

vc-loading = Laster komponenter.

vc-filter-placeholder = Filtrere komponenter.

vc-col-name = Navn

vc-col-version = Versjon

vc-col-type = Type:

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Middels tilordninger

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Egendefinert

vc-badge-custom = Egendefinert

vc-badge-disabled = Deaktivert

vc-toggle-enabled = Veksle aktivert

vc-saved = Komponent lagret.

vc-removed = Komponent fjernet.

vc-customized = Komponent tilpasset på et lokalt plaster.

vc-reverted = Lokalt depotplaster tilbakestilt.

vc-version-changed = Versjonssett til { $version}.

vc-patch-saved = Oppdateringen lagret.

vc-added = Komponent lagt til.

vc-jarmod-added = Jar mod lagt til.

vc-install-loader = Installer laster...

vc-change-version = Endre versjon...

vc-move-up = Flytt opp

vc-move-down = Flytt ned

vc-remove = Fjern

vc-customize = Tilpass

vc-revert = Tilbakestill

vc-edit-json = Rediger JSON...

vc-add-empty = Legg til tom...

vc-add-jarmod = Legg til i Minecraft.jar...

vc-download-all = Last ned alle

vc-reload = Reload

vc-apply = Bruk

vc-add = Legg til

vc-loader-installed = Lader installert.

vc-loader-note = Samsvarende mellomliggende mappinger og LWJGL blir lagt til automatisk ved behov.

vc-mapping-version = Intermediarversjon (tom = match Minecraft)

vc-mapping-version-hint = match Minecraft

vc-change-version-title = Endre versjon: { $name}

vc-version-search = Søk versjoner.

vc-version-manual = Eller skriv inn en versjon manuelt.

vc-no-versions = Ingen versjoner funnet.

vc-type-release = Utgivelse

vc-type-snapshot = Snapshot

vc-type-old-beta = Gammel beta

vc-type-old-alpha = Gammel Alpha

vc-recommended = anbefalt

vc-detail-kind = Vennlig

vc-detail-local-patch = Lokal patch

vc-detail-requires = Krever

vc-edit-json-hint = Redigering av lokale patcher/<uid>.json overstyring. UID kan ikke endres.

vc-empty-name = Komponent navn

vc-download-all-done = Hentet { $count } komponenter.

vc-detail-provenance = Provenance

vc-provenance-upstream = Oppstrøms meta

vc-detail-conflicts = Konflikter

common-copied = Kopiert

server-copy-failed = Kunne ikke kopiere

server-state-crashed = Krasjet

server-section-minecraft = Minecraft

server-tab-software = Programvare

server-tab-plugins = Utvidelser

server-address = Server adresse

server-backups-open = Åpne

server-snapshots-note = Notat

server-snapshots-meta = Versjon / filer

server-snapshots-created = Øyeblikksbilde opprettet.

server-software-desc = Switch, upgrade, downgrade, eller re-installer server programvare og versjon av Minecraft. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, og `eula.txt` bevares.

server-software-current = Nåværende

server-software-label = Server programvare

server-software-version = Minecraft versjon

server-software-loader-version = Loader versjon (valgfritt)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` blir bevarte med; stealtekunstneren blir løst.

server-software-blocked-running = Stopp serveren før du endrer programvare.

server-software-applying = Bruke

server-software-apply = Bruk programvare

server-software-updated = Serverprogramvare oppdatert.

server-plugins-desc = Behandle `.jar`s in `plugins/` (Paper/Purpur/Velocity) eller `mods/` (Fabric/Forge/NeoForge); enable/disable (`.jar.disabled`), upload, delete, og 1-klikk install from Modrinth. Modgrade safety checked.

server-plugins-add-local = Last opp .jarkode

server-plugins-empty = Ingen plugins/mods installert

server-plugins-added = Utvidelse lagt til.

server-plugins-installed = Utvidelse installert.

server-plugins-delete-confirm = Slette { $name}?

server-plugins-enable = Aktiver

server-plugins-disable = Deaktiver

server-plugins-search-placeholder = Søk modrth plugins / mods...

server-plugins-no-results = Ingen resultater.

server-plugins-install = Installer

server-stop = Stopp

security-passed = Sikkert / Bestått

security-warning = Advarsel

security-confirmed-malware = Bekreftet Malware

security-unverified = Ubekreftet / Tømt

security-not-checked = Ikke merket

security-scan-safety = Skann sikkerhet

security-scan-plugins-safety = Scan Plugins Safety

security-scanning = Skanner.

security-scanned = Sikkerhetsskanning fullført.

security-scan-failed = Skanning mislyktes.

security-attribution = Sikkerhetsdata etter modenhet.

security-section = Skanning av sikker og skadelig programvare

security-offline-note = Frakoblet malware.json mating bruker null per mod telemetri; live bare spørringer offentlig modrinth/CurseForge IDer eller valgte fil hashes når aktivert.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Modrinth hash verifisering (version_file SHA-1)

security-block-malware = Bekreftet malware kan ikke lastes ned.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & minne

inst-settings-tab-window = Vindu og konsoll

inst-settings-tab-env = Miljø & Kommandoer

inst-settings-tab-notes = Notater

inst-settings-override = Overstyr Globale innstillinger

inst-settings-reset = Tilbakestill til global standard

inst-settings-save = Lagre innstillinger

inst-settings-saved = Innstillinger for forekomst lagret.

inst-settings-reset-done = Instansoverstyringer tilbakestilles til global standard.

inst-settings-loading = Henter innstillinger for forekomst...

inst-settings-save-failed = Kunne ikke lagre installasjonsinnstillinger.

inst-settings-using-global = Bruker globale startskjerminnstillinger.

inst-settings-java-title = installering av Java

inst-settings-java-select = Utdekket Java kjøretid

inst-settings-java-auto = Auto-oppdagelse / Global standard

inst-settings-java-path = Egendefinert Java kjørbar

inst-settings-java-path-placeholder = Bane til javaw / kjørbar kjørbar innstilling

inst-settings-java-browse = Utforsk...

inst-settings-java-skip-compat = Hopp over Java-kompatibilitetskontroll

inst-settings-memory-title = Minne & Garbage Samler

inst-settings-memory-min = Minimum minne (MiB)

inst-settings-memory-max = Maksimum minne (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Standard

inst-settings-gc-auto = Automatisk

inst-settings-gc-zgc = Generational ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikar G1GC

inst-settings-gc-custom = Egendefinert

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Argumentets applikasjon

inst-settings-jvm-mode-replace = Erstatt globale JVM-argumenter

inst-settings-jvm-mode-append = Tilføy globale JVM args

inst-settings-jvm-args-placeholder = f.eks -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvaliderte Minecraftsertifikater=true

inst-settings-window-title = Spill Vindu

inst-settings-window-maximized = Start Maksimert / fullskjerm

inst-settings-window-width = Bredde på vindu (px)

inst-settings-window-height = Vindushøyde (px)

inst-settings-console-title = Konsoll og konto

inst-settings-console-inherit = Arv global

inst-settings-console-yes = Ja

inst-settings-console-no = Nei

inst-settings-show-console = Vis konsollen mens du kjører

inst-settings-auto-close-console = Auto-lukking konsoll når spillet exits reng

inst-settings-account-label = Foretrukket konto

inst-settings-account-global = Bruk aktiv global konto

inst-settings-env-title = Miljøvariabler

inst-settings-env-desc = Egendefinerte miljøvariabler gikk over til barneprosessen for Minecraft.

inst-settings-env-key = Variabelens navn

inst-settings-env-value = Verdi

inst-settings-env-add = Legg til variabel

inst-settings-env-empty = Ingen per-instans miljø variabler definert.

inst-settings-commands-title = Start Kommandoer & Hooks

inst-settings-commands-warning = Sikkerhetsnotat: Wrapper, pre-launch, og etter-avslutningskommandoer utføres direkte med dine lokale brukerprivilegier. Bare angi kommandoer du stoler på.

inst-settings-wrapper-cmd = Wrapper kommando

inst-settings-wrapper-placeholder = f.eks spillemoderun eller mangohud --dlsym

inst-settings-prelaunch-cmd = Forhåndsstart kommando

inst-settings-prelaunch-placeholder = Kjører før Minecraft starter (utenfor null avslutningsaborter)

inst-settings-postexit-cmd = Etteravslutt kommando

inst-settings-postexit-placeholder = Kjører etter Minecraft-utgang

inst-settings-commands-vars-hint = Tilgjengelige variabler: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Notater om forekomst

inst-settings-notes-desc = Personlige notater, påminnelser om modpakken, eller serveradresser for denne forekomsten.

inst-settings-notes-placeholder = Skriv notater for denne instansen...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Automatisk optimaliser og utvunnet etter installasjoner

cas-auto-deduplicate-desc = Kjører ikke-blokkerende bakgrunnsdedupasjon av modus/, Glencepacks/og shaderpacks/ i den globale CAS-butikken når null-kopier kobling er aktivert.

security-partly-checked = Delvis sjekket

security-modgrade-lookup = Modgrad oppslag

security-modgrade-lookup-title = Kjør Modgrade-prosjekt oppslag API check

security-modgrade-looking-up = Ser etter opp...

security-modgrade-lookup-done = Mododekart komplett ({ $count } element(er) krysset).

security-modgrade-lookup-failed = Modgrad oppslag mislyktes.

security-modgrade-view-page = Vis på modul
