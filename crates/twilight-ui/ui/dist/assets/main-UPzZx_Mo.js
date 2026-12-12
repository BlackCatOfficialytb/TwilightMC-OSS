const e=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Avbryt\r
\r
common-save = Lagre\r
\r
common-close = Lukk\r
\r
common-open = Åpne\r
\r
common-reset = Reset\r
\r
common-restore = Gjenopprett\r
\r
common-delete = Slett\r
\r
common-clear = Tøm\r
\r
common-copy = Kopier\r
\r
common-rename = Omdøp\r
\r
common-back = Tilbake\r
\r
common-next = Neste\r
\r
common-add = Legg til\r
\r
common-retry = Prøv igjen\r
\r
common-refresh = Oppdater\r
\r
common-loading = Loading…\r
\r
common-unknown = ukjent\r
\r
common-none = ingen\r
\r
common-on = på\r
\r
common-off = av\r
\r
common-active = Aktiv\r
\r
common-default = standard\r
\r
common-custom = tilpasset\r
\r
common-ok = Ok\r
\r
backend-unavailable = Tauri backend er ikke tilgjengelig i dette forhåndsvisningen.\r
\r
app-document-title = Skumring\r
\r
## Alerts and toasts\r
\r
alert-title = Varsel\r
\r
alert-cancel = Avbryt\r
\r
alert-ok = Ok\r
\r
toast-dismiss = Klikk for å avvise\r
\r
toast-region-label = Varsler\r
\r
toast-logs-copied = Logger kopiert til utklippstavlen.\r
\r
toast-copy-failed = Kopiering feilet: { $error}\r
\r
toast-launch-failed = Start feilet: { $error}\r
\r
toast-renamed = Omdøpt til { $name}.\r
\r
toast-rename-failed = Navneendring feilet: { $error}\r
\r
toast-exported-twpack = Eksportert { $name } som .twpack.\r
\r
toast-export-failed = Eksport feilet: { $error}\r
\r
toast-shortcut-created = Snarvei opprettet: { $path}\r
\r
toast-shortcut-failed = Snarvei feilet: { $error}\r
\r
## Application shell\r
\r
app-name = Skumring\r
\r
app-channel = beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Instanser\r
\r
nav-servers = Servere & P2P\r
\r
nav-downloads = Nedlastinger\r
\r
nav-settings = Innstillinger\r
\r
nav-accounts = Kontoer\r
\r
nav-add-instance = Legg til forekomst\r
\r
nav-manage-accounts = Administrer kontoer\r
\r
nav-manage-signin = administrer & logg inn\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Skjul sidepanelet\r
\r
nav-back-instances-title = Tilbake til instansbiblioteket\r
\r
mode-launcher = App-Starter\r
\r
mode-client = Klient\r
\r
status-ready = Klar\r
\r
status-launching = Kjører { $name }…\r
\r
status-launching-server = Kjører { $name } → { $server }…\r
\r
status-launching-world = Kjører { $name } → verden "{ $world }"…\r
\r
status-launch-failed = Start mislyktes\r
\r
status-modpack-installed = Moddpakke installert.\r
\r
status-instance-trash = Forekomst flyttet til papirkurven.\r
\r
status-instance-deleted = Forekomst slettet.\r
\r
status-moved-group = Flyttet { $name } til { $group}.\r
\r
status-ungrouped = { $name } er usruppert.\r
\r
status-copied = Kopiert { $name}.\r
\r
status-copy-failed = Kopiering feilet: { $error}\r
\r
status-renamed = Omdøpt { $name } til { $newName}.\r
\r
status-exported = Eksportert til { $path}.\r
\r
status-packing = Pakker med 7z…\r
\r
status-shortcut-created = Snarvei opprettet: { $path}\r
\r
status-instance-created = Instansen { $name } er opprettet.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Filvelger er ikke tilgjengelig i denne bygget.\r
\r
status-java-saved = Java innstillinger lagret.\r
\r
status-folders-updated = Mapper oppdatert.\r
\r
status-staging-cleaned = Testmiljø rengjort.\r
\r
page-instances-title = Instanser\r
\r
page-instances-subtitle = Biblioteket ditt – åpne veiviseren eller slipp en pakke.\r
\r
page-servers-title = Servere & P2P\r
\r
page-servers-subtitle = Opprett og kjør lokale servere med Minekube koble til tunnel.\r
\r
page-downloads-title = Nedlastinger\r
\r
page-downloads-subtitle = Direkte nedlastinger lander i en senere milepæl.\r
\r
header-back-instances = Tilbake til Instanser\r
\r
action-add-instance = Legg til forekomst\r
\r
action-instance-folder = Instans mappe\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Innstillinger\r
\r
filter-instances = Filtrere instanser…\r
\r
console-title = Konsoll Drawer (sanntids-logger)\r
\r
console-running = kjører\r
\r
console-clear = Tøm\r
\r
console-copy = Kopier\r
\r
console-kill = Avslutt\r
\r
console-hide = Skjul\r
\r
console-collapse = Slå sammen konsollen\r
\r
console-expand = Utvid konsoll\r
\r
console-collapse-short = Skjul\r
\r
console-kill-title = Drep spillprosessen\r
\r
console-empty = Spilloutput vises her når du starter opp.\r
\r
console-kill-requested = drap forespurt\r
\r
console-exit-code = Launcher oppdaget at prosessen hadde opphørt, med exit-kode { $code }, eller 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Instanser\r
\r
grid-no-match = Ingen instanser stemmer overens med "{ $query}".\r
\r
grid-empty-title = Ingen instanser ennå\r
\r
grid-empty-body = Opprett en fra en versjonsliste, eller slipp en .mrpack / .twpack inn i veiviseren.\r
\r
grid-add = Legg til forekomst\r
\r
instance-never-played = Aldri spilt\r
\r
instance-menu = Meny\r
\r
instance-play = Spill\r
\r
instance-edit = Rediger forekomst\r
\r
instance-open-folder = Åpne mappe\r
\r
instance-view-logs = Vis logger\r
\r
instance-delete = Slett\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, sist spilt på { $date }, totalt spilt for { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } installert\r
\r
instance-name = Navn på forekomst\r
\r
## Instance context panel\r
\r
ctx-aria = Valgt instansedetaljer\r
\r
ctx-close-title = Lukk panel (Esc)\r
\r
ctx-close-aria = Fjern valg og lukk instanspanelet\r
\r
ctx-change-icon-title = Endre instans-ikon\r
\r
ctx-change-icon-aria = Endre ikonet for denne forekomsten\r
\r
ctx-rename-title = Endre navn på forekomst\r
\r
ctx-rename-aria = Endre navn på forekomst\r
\r
ctx-group = Gruppe\r
\r
ctx-launch-title = Start { $name}\r
\r
ctx-launch-running = Et spill kjører allerede\r
\r
ctx-kill-title = Stopp det kjørende spillet\r
\r
ctx-change-group-title = Flytt denne forekomsten til en annen gruppe\r
\r
ctx-group-none = Ingen gruppe\r
\r
ctx-new-group = Ny gruppe…\r
\r
ctx-add-group = Legg til\r
\r
ctx-folder-title = Åpner instansmappen\r
\r
ctx-folder-unknown = Ukjent lagringsplass\r
\r
ctx-export-zip-title = Eksporter dette forekomsten som en .zip-fil\r
\r
ctx-export-twpack-title = Eksporter dette eksemplet som en komprimert .twpack (7z)\r
\r
ctx-copy-title = Klon denne forekomsten\r
\r
ctx-shortcut-title = Lag en skrivebordssnarvei som åpner denne forekomsten\r
\r
action-launch = Start\r
\r
action-kill = Avslutt\r
\r
action-edit = Rediger\r
\r
action-change-group = Endre gruppe\r
\r
action-folder = Mappe\r
\r
action-export = Eksporter\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Kopier\r
\r
action-delete = Slett\r
\r
action-shortcut = Opprett snarvei\r
\r
action-rename = Omdøp\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [one] { $hours } hour\r
       *[other] { $hours } hours\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [one] { $minutes } minute\r
       *[other] { $minutes } minutes\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } second\r
       *[other] { $seconds } seconds\r
    }\r
\r
## Client mode\r
\r
client-no-account = Ingen konto valgt\r
\r
client-no-account-body = Velg eller opprett en konto for å se din karakter her.\r
\r
client-open-accounts = Åpne kontobehandling\r
\r
client-skin-title = Bytt mellom huden PNG\r
\r
client-cape-title = Bytt cape PNG\r
\r
client-reset-title = Tilbake til standard utseende\r
\r
client-skin = Skinn…\r
\r
client-cape = Kapp…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Hurtig start\r
\r
client-no-instances = Ingen instanser ennå\r
\r
client-console-title = Åpne konsoll-skuffen\r
\r
client-console = Konsoll\r
\r
client-launch = STYRKE SPILL\r
\r
client-game-running = GAME RUNNING…\r
\r
client-no-instance = ingen forekomst valgt\r
\r
client-my-servers = Mine servere\r
\r
client-servers-note = bare du bestemmer hva du vil bo her\r
\r
client-join = Delta\r
\r
client-join-title = Bli med { $address } med { $instance}\r
\r
client-remove-pin = Fjern fra serverne mine\r
\r
client-no-pins = Ingen låste servere ennå — legg til en nedenfor.\r
\r
client-pin-name = Navn\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = Fest\r
\r
client-pin-invalid = Adressen må være et vertsnavn (eventuelt vert:port).\r
\r
accounts-overview = Oversikt\r
\r
accounts-add = Legg til konto\r
\r
accounts-saved = Lagrede kontoer\r
\r
accounts-sections-aria = Kontoer seksjoner\r
\r
accounts-overview-title = Oversikt over kontoer\r
\r
accounts-overview-desc = Tegnet lanserer bruk, med det ytre laget luk/jakke.\r
\r
accounts-preview-title = Forhåndsvisning { $name}\r
\r
accounts-active-badge = AKTIV\r
\r
accounts-uuid = Profil UUID\r
\r
accounts-skin-source = Skin kilde\r
\r
accounts-cape = Kappe\r
\r
accounts-renewable = Fornybar token\r
\r
accounts-skin-default = standard (Steve/Alex)\r
\r
accounts-skin-custom = tilpasset skin\r
\r
accounts-cape-custom = egendefinert cape\r
\r
accounts-none = ingen\r
\r
accounts-token-yes = Ja — stille oppdatering tilgjengelig\r
\r
accounts-token-no = nei\r
\r
accounts-empty-title = Ingen kontoer ennå\r
\r
accounts-empty-body = Legg til en frakoblet profil, logg på med Ely.av eller Microsoft, eller pek på en hvilken som helst tilpasset Yggdrasil server — alt liv i "Legg til" avsnittet.\r
\r
accounts-add-one = Legg til en konto\r
\r
accounts-add-title = Legg til konto\r
\r
accounts-add-desc = Frakoblede profiler, Ely.av (nettleser eller enhetskode), Microsoft og custom Yggdrasil servere.\r
\r
accounts-saved-title = Lagrede kontoer\r
\r
accounts-saved-desc = Angi den aktive profilen, forny tokens stil, rediger skinn - eller fjern kontoer. (Automatic Translation)\r
\r
account-type-offline = Frakoblet\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Skinn og hode\r
\r
account-refresh-title = Forny denne kontoens token\r
\r
account-refreshing = Oppdaterer…\r
\r
account-refresh = Oppdater token\r
\r
account-set-active = Sett aktiv\r
\r
account-remove = Fjern\r
\r
accounts-remove-confirm-title = Fjerne { $name}?\r
\r
accounts-remove-confirm = Denne kontoen og dens lagrede skall data vil bli fjernet fra startsiden. Du kan legge den til igjen senere.\r
\r
accounts-removed = Kontoen er fjernet\r
\r
account-no-accounts = Ingen kontoer ennå - legg til en ovenfor.\r
\r
account-skin-label = Skinn:\r
\r
account-cape-label = Kappe:\r
\r
account-editor-save = Lagre\r
\r
account-editor-clear = Tøm\r
\r
choose-skin = Velg et skin PNG\r
\r
choose-cape = Velg en cape PNG\r
\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = Frakoblet\r
\r
signin-tab-elyby = Ely.by\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Egendefinert\r
\r
signin-offline-placeholder = Offline brukernavn (3-16 bokstaver, tall, _)\r
\r
signin-offline-uuid = JVM UUID v3 forhåndsvisning:\r
\r
signin-offline-note = Ingen passord, ingen validering — spillet kjører som dette brukernavnet med en deterministisk offline UUID.\r
\r
signin-add = Legg til\r
\r
signin-ms = Logg deg på med Microsoft\r
\r
signin-ms-note = En enhetskode åpner innloggingen på microsoft.com/link — noe passord noensinne er inne.\r
\r
signin-requesting = Ber om enhetskoden…\r
\r
signin-enter-code = Skriv inn denne koden på\r
\r
signin-device-code = Enhet kode\r
\r
signin-copied = Kopiert\r
\r
signin-copy-code = Kopier koden\r
\r
signin-restart = Omstart\r
\r
signin-waiting = Venter på at du skal være ferdig med å logge inn…\r
\r
signin-signed-in = Logget på - konto lagret.\r
\r
signin-ely-done = Logget på - Ely.by kontoen er lagret og aktiv.\r
\r
signin-another = Logg inn med en annen konto\r
\r
signin-ely-title = Logg inn med Ely.av\r
\r
signin-ely-browser = Logg inn med nettleser (anbefales)\r
\r
signin-ely-waiting = Venter på nettleser…\r
\r
signin-ely-browser-note = Åpner konto.ely.av i nettleseren din og returnerer automatisk - ingen passord taste inn launcheren.\r
\r
signin-ely-device = Bruk en enhetskode i stedet\r
\r
signin-ely-open = Åpne side\r
\r
signin-ely-classic = Klassisk innlogging (reservel) — brukernavn og passord\r
\r
signin-ely-classic-note = Skape og UUID kommer rett fra Ely.by. Launcher injiser SHA-256 bekreftet authlib-injektoragent, rettet mot auth.ely.by — ingen URL til konfigurasjon.\r
\r
signin-username-email = Ely.by brukernavn eller e-post\r
\r
signin-password = Passord\r
\r
signin-signing-in = Logger på…\r
\r
signin-sign-in = Logg inn\r
\r
signin-custom-url = Server URL (authlib-injector)\r
\r
signin-custom-username = Brukernavn (3-16 bokstaver, tall, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Kapp PNG:\r
\r
signin-add-custom = Legg til egendefinert konto\r
\r
signin-custom-note = Launcher auto-henter SHA-256 verifiserte authlib-injektoragenten inn i <shared>/libraries/ ved neste lansering av denne kontoen.\r
\r
## Settings\r
\r
settings-sections-aria = Innstillinger seksjoner\r
\r
settings-back-title = Tilbake til instansbiblioteket\r
\r
settings-appearance = Utseende\r
\r
settings-java = Java & minne\r
\r
settings-horizon = Horisont motor\r
\r
settings-storage = Mapper\r
\r
settings-api = Tjenester\r
\r
settings-accessibility = Tilgjengelighet\r
\r
settings-about = Om & Oppdateringer\r
\r
settings-accounts-title = Åpne siden med dedikerte kontoer\r
\r
settings-appearance-title = Utseende\r
\r
settings-appearance-desc = Tema modus og ankomst som nylig har fullført hele oppstartsprogrammet.\r
\r
settings-theme = Tema\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Mørkt bakken\r
\r
settings-light-ground = Lys bakke\r
\r
settings-accent = Uthevet farge\r
\r
settings-icon-pack = Ikon pakker\r
\r
settings-icon-pack-desc = Et glyph satt som brukes ved oppstartskjerm. Fluent (Auto) følger temaet.\r
\r
pack-hint-fluent-auto = Freesm Fluent · følger temaet\r
\r
pack-hint-fluent = Fritt Fluent · lys blekk\r
\r
pack-hint-fluent_dark = Fransk Fluent · hvitt blekk\r
\r
pack-hint-breeze_dark = Prisme · KDE knuse mørk\r
\r
pack-hint-breeze_light = Prisme · KDE knuse lys\r
\r
pack-hint-pe_colored = Prisme · Helfarger PE\r
\r
pack-hint-twemoji = Emoji glyphs · det klassiske uttrykket\r
\r
theme-preset-twilight-dark = Skumring Mørk\r
\r
theme-preset-twilight-light = Skumring Lys\r
\r
theme-preset-catppuccin-latte = Katppuccin Latte\r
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
theme-preset-gruvbox-dark = Gruvbox Mørk\r
\r
theme-preset-gruvbox-light = Gruvbox Lys\r
\r
theme-preset-high-contrast = Høy kontrast\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Lysrør i flytende\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Plukk mørk\r
\r
icon-pack-breeze_light = Pause Lys\r
\r
icon-pack-pe_colored = Prisme PE Farget\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Opprett et tilpasset tema\r
\r
settings-custom-theme-desc = Bygg din egen palett; den bor i denne nettleseren og blir med i rutenettet over.\r
\r
settings-theme-name = Navn på tema\r
\r
settings-ground-type = Type bakke\r
\r
settings-dark = Mørk\r
\r
settings-light = Lys\r
\r
settings-token-bg1 = Canvas\r
\r
settings-token-bg2 = Overflate\r
\r
settings-token-bg3 = Lilla\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Tekst\r
\r
settings-token-fg2 = Avgrenset tekst\r
\r
settings-token-accent1 = Utheving\r
\r
settings-token-accent2 = Stjerne aksent\r
\r
settings-token-color-label = { $label } farge\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Klon aktivt tema\r
\r
settings-save-theme = Lagre tema\r
\r
settings-import-export = Import / Eksport\r
\r
settings-theme-json = Lim inn et eksportert tema JSON her\r
\r
settings-export-draft = Eksporter utkast\r
\r
settings-import-json = Importer fra JSON\r
\r
settings-clone-title = Kopier det aktive temaets farger inn i byggeren\r
\r
settings-export-title = Skriver utkastet til bygger i feltet\r
\r
settings-import-title = Lagrer JSON i feltet som et egendefinert tema og gjelder det\r
\r
settings-custom-loaded = Lastet det aktive temaets tokens — svakt og lagret.\r
\r
settings-theme-saved = Lagret { $name}”.\r
\r
settings-theme-deleted = Tema er slettet.\r
\r
settings-theme-exported = Tema JSON skrevet nedenfor - kopier det til del.\r
\r
settings-theme-expected = Forventet et temaobjekt.\r
\r
settings-theme-imported = Importert “{ $name}”.\r
\r
settings-theme-import-failed = Import feilet: { $error}\r
\r
settings-delete-theme = Slett { $name}\r
\r
settings-language = Språk\r
\r
settings-language-desc = Velg språk for startsiden. Endringer gjelder umiddelbart.\r
\r
language-en-US = Norsk bokmål (nb-NO)\r
\r
language-vi-VN = Tieεεng Vieεt (Under progresjon)\r
\r
settings-language-translations-title = Hjelp oversette TwilightMC\r
\r
settings-language-fluent-desc = Alle strenger er Prosjektstrømmefiler i lokale/<lang>/ main.ftl. Oversettelser er kommunedrevet på Crowdin — manglende språk faller tilbake til engelsk.\r
\r
settings-crowdin = Oversett på Crowdin\r
\r
settings-java-title = Java & minne\r
\r
settings-java-desc = Hvilken JVM kjører spillet og hvor mye minne det får.\r
\r
settings-java-runtime = Java kjøretid\r
\r
settings-java-auto = Auto-funn (anbefalt)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Egendefinert — { $path}\r
\r
settings-java-probing = Angående systemrøtter…\r
\r
settings-java-none = Ingen kjøretider oppdaget.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Bla gjennom / legge til egendefinert Java…\r
\r
settings-java-checking = Sjekker…\r
\r
settings-java-apply = Bruk\r
\r
settings-java-active = Aktiv kjøretid:\r
\r
settings-java-auto-lower = auto-oppdaging\r
\r
settings-java-not-applied = (valget er ikke brukt ennå)\r
\r
settings-java-added = Lagt til Java { $major } ({ $version})\r
\r
settings-java-applied = Applied. Oppføringer vil bruke denne kjøretiden.\r
\r
settings-java-reverted = Tilbakestilt til auto-oppdaging.\r
\r
settings-java-active-badge = aktiv\r
\r
settings-memory-title = Minne allokering\r
\r
settings-memory-hint = 0 = launcher standard. Anbefalt: 2048–4096.\r
\r
settings-save-java = Lagre Java-innstillinger\r
\r
settings-gc-preset = Søppel kollektor forhåndsinnstilling\r
\r
settings-gc-default = Standard (JVM-standard)\r
\r
settings-gc-auto = Automatisk (smart)\r
\r
settings-gc-zgc = Generational ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = Aikar G1GC\r
\r
settings-gc-custom = Egendefinert\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Live JVM forhåndsvisning\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Velg en Java kjørbar\r
\r
filter-java = Java\r
\r
settings-horizon-title = Horisont motor\r
\r
settings-horizon-desc = Den innebygde rustmotoren. Instanser laget med Horisont lastebiler, vanlige verdener uten JVM; launcheren lastes ned og verifiserer Mojang sine eiendeler i delt butikk før hver lansering. Den binære gruppen er aldri samlet — pek startskjermen på ditt eget bygg.\r
\r
settings-horizon-store = ressurser / + eiendeler/objekter/…\r
\r
settings-horizon-binary = Horisont binær\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (tom = ikke konfigurert)\r
\r
settings-horizon-browse = Bla gjennom…\r
\r
settings-horizon-save = Lagre\r
\r
settings-horizon-configured = Konfigurert\r
\r
settings-horizon-not-configured = Ikke konfigurert\r
\r
settings-horizon-missing = (fil ikke funnet)\r
\r
settings-horizon-saved = Lagret. Horisontinstanser starter med denne bretten.\r
\r
settings-horizon-cleared = Klasses. Horisontinstanser kan ikke starte før en binær er satt.\r
\r
settings-horizon-contract = Start kontrakt:\r
\r
settings-horizon-contract-note = Horisont utgangstrøm i konsoll-skuffen. Stans motoren bruker samme prosess-treet som Java-instanser.\r
\r
settings-horizon-contract-line = horisont for klienten --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Oppdag installert\r
\r
settings-horizon-detected = Oppdagede bygninger\r
\r
settings-horizon-none-detected = Ingen lokal versjon funnet.\r
\r
settings-horizon-use = Bruk\r
\r
settings-horizon-releases = Tilgjengelige versjoner\r
\r
settings-horizon-latest = Siste stabile\r
\r
settings-horizon-install = Installer utgivelse\r
\r
settings-horizon-installed = Installert { $tag }. Den er nå den aktive Horisontbare.\r
\r
settings-horizon-no-platform = Det finnes ingen publiserte versjoner for denne plattformen.\r
\r
dev-mode-unlocked = Utviklermodus låst opp.\r
\r
settings-dev-title = Utvikler\r
\r
settings-dev-desc = Avansert diagnostikk og feilsøkingsverktøy for launcher og mod-utviklere. Endrer endringer her påvirker hver JVM oppstart.\r
\r
settings-dev-hint = TwilightMC versjon\r
\r
settings-dev-mode = Utvikler Modus\r
\r
settings-dev-mode-desc = Avslører utviklerverktøy og gjør det mulig for WebVis-inspektørens snarvei (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modding og feilsøking\r
\r
settings-dev-jdwp = JDWP feilsøker (JVM launches)\r
\r
settings-dev-jdwp-port = JDWP port\r
\r
settings-dev-mixin = Mixin debug-eksport + verbose logging\r
\r
settings-dev-filesystem = Filsystem & CAS diagnostikk\r
\r
settings-dev-symlinks = Uprivilegerte symlinker\r
\r
settings-dev-symlinks-na = Gjelder ikke på denne plattformen\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Link strategi\r
\r
settings-dev-refresh = Oppdater diagnostikk\r
\r
settings-dev-storage = Lagring og stans\r
\r
settings-dev-inspect-config = Inspiser twilight_config.json\r
\r
settings-dev-config-title = Konfigurer rå startskjerm\r
\r
settings-dev-close = Lukk\r
\r
dev-actions-title = Utvikler handlinger\r
\r
dev-copy-command = Kopier oppstartskommandoen for Rå\r
\r
dev-copy-id = Kopier Instans-ID / Slug\r
\r
dev-copy-path = Kopier lagringssti\r
\r
dev-copied-command = Rå oppstartskommando kopiert.\r
\r
dev-copied-id = Instans ID kopiert.\r
\r
dev-copied-path = Lagringsbanen kopiert.\r
\r
settings-choose-horizon = Velg Horisontmotor binær\r
\r
filter-executable = Kjørbar\r
\r
settings-folders-title = Mapper\r
\r
settings-folders-desc = Hvor instanser, biblioteker, mods og nedlastinger lever. Blank input vil holde standard under app datamappen.\r
\r
cas-title = Global CAS & Zero-Kopi Lenker\r
\r
cas-desc = En delt innholdsadressert butikk (uv-stil) avleder modifikasjonprofiler over tilfeller mens start fortsetter å arbeide — mods link inn fra CAS i stedet for duplisering.\r
\r
cas-enable = Bruk CAS-hardlinker/symlinker/-forbindelser\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = CAS-størrelse: { $size}\r
\r
cas-refresh = Oppdater\r
\r
cas-optimize = Optimaliser & Deduplicate Instances\r
\r
cas-done-deduplicate = Optimalisert { $files } fil(er) – reclaimed { $size}.\r
\r
cas-gc = Rengjør Ubrukt Cache (GC)\r
\r
cas-done-gc = Fjernet { $count } ubrukte CAS-blob(s) ({ $size } har mottatt).\r
\r
settings-app-data = Mappe for app-data\r
\r
settings-open-app-data = Åpne app-mappen i filutforsker\r
\r
settings-folder-default = (standard)\r
\r
settings-folder-custom = (custom)\r
\r
settings-folder-reset-title = Tilbake til standard undermappe for app-data\r
\r
settings-folder-pick = Velg en mappe\r
\r
settings-folder-open = Åpne denne mappen i filutforsker\r
\r
settings-staging = Staging: { $path}\r
\r
settings-purge = Rens testmiljø\r
\r
settings-purge-title = Tømmer byggeplassen\r
\r
settings-purge-running = Utilgjengelig mens et spill kjører\r
\r
settings-folder-instances = Instanser\r
\r
settings-folder-instances-hint = Instansbibliotek; adopterer en eksisterende Prism eller FreesmLauncher butikk når tilgjengelig\r
\r
settings-folder-shared = Delte biblioteker og ressurser\r
\r
settings-folder-shared-hint = Her lanseres tegninger av artifaktbiblioteket\r
\r
settings-folder-versions = Versjoner\r
\r
settings-folder-versions-hint = Versjons metadata og jar-format\r
\r
settings-folder-mods = Modifikasjoner\r
\r
settings-folder-mods-hint = Sentrale mods mappe / cache\r
\r
settings-folder-icons = Ikoner\r
\r
settings-folder-icons-hint = Egendefinerte instans-ikoner\r
\r
settings-folder-java = Java kjøringer\r
\r
settings-folder-java-hint = Auto-nedlastet Java\r
\r
settings-folder-skins = Stiler\r
\r
settings-folder-skins-hint = Lokale stiler og gratis kapper butikk\r
\r
settings-folder-downloads = Nedlastinger\r
\r
settings-folder-downloads-hint = Nedlastinger & midlertidig staging\r
\r
settings-folder-servers = Servere\r
\r
settings-folder-servers-hint = Server manager rot (en mappe per server)\r
\r
settings-api-title = Tjenester\r
\r
settings-api-desc = Valgfrie nøkler for tredjeparts APIer. Launcheren fungerer helt uten dem – hver standardflyt er nøkkelord.\r
\r
settings-cf-key = CurseForge API-nøkkel\r
\r
settings-cf-configured = (konfigurert)\r
\r
settings-cf-not-set = (ikke angitt)\r
\r
settings-cf-desc = Valgfritt: skaff deg din egen nøkkel fra CurseForge for Studios, eller motta en via Freesm Launcher om du foretrekker. Brukt av CurseForge modifikasjons-nettleseren i appen og til automatisk nedlasting fra importerte CurseForge-pakker; lagret lokalt og har aldri blitt pakket.\r
\r
settings-cf-enabled = Aktiver CurseForge integrasjon\r
\r
settings-cf-enabled-hint = Skrur av alle CurseForge API-anrop. Keyless import og Modrinth nedlastinger fortsetter å virke.\r
\r
settings-cf-get-key = Få din CurseForge API-nøkkel på console.curseforge.com\r
\r
settings-cf-placeholder-saved = ••••••••••• (spart – lim inn en ny nøkkel for å erstatte)\r
\r
settings-cf-placeholder = Lim inn din CurseForge API-nøkkel\r
\r
settings-cf-save-title = Lagre CurseForge API-nøkkelen (tom nullstiller den)\r
\r
settings-cf-saved = Lagret. Importerte CurseForge pakker vil løse nedlastingene av dem.\r
\r
settings-cf-cleared = Cleared. The zero-key flow (Modrth core mods + manual import) forblir aktiv.\r
\r
settings-a11y-title = Tilgjengelighet\r
\r
settings-a11y-desc = Assistive profiler som tilpasser forslag, innstallerer og starter oppsett for brukere av skjerm eller bildetekst.\r
\r
settings-blind-title = Blind modus\r
\r
settings-blind-desc = Skjermleser og lyd navigering. Forbereder Minecraft Tilgang og romlige lydmods på Fabrikk; Fabrikk er sterkt anbefalt over Vanilla eller Horisont.\r
\r
settings-blind-aria = Blindmodus (skjermleser og lydnavigasjon): foreslår Minecraft Access on Fabric og anbefaler Fabric via Vanilla eller Horisont\r
\r
settings-blind-toggle = Blindmodus av/på\r
\r
settings-deaf-title = Deaf modus\r
\r
settings-deaf-desc = Lukkede bildetekster & visuelle lyder. Håndterer showSubtitles:true i valgmuligheter.txt før hver lansering og foreslår visuelle lydoppslagsmodus.\r
\r
settings-deaf-aria = Deaf Mode (lukkede bildetekster og visuelle lydkuver): viser undertekster som er sant i valgmuligheter.txt før lansering og foreslår visuelle stillings-moduser\r
\r
settings-deaf-toggle = Slå av/på døv modus\r
\r
settings-a11y-status = Blind Mode er { $blind }. Deaf Mode er { $deaf}.\r
\r
settings-about-title = Om & Oppdateringer\r
\r
settings-about-desc = Bygg lenker til info og prosjektarbeid.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = beta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Utgivelser (stabile bygninger)\r
\r
settings-report = Rapporter et problem\r
\r
settings-kofi = Støtte på Ko-fi\r
\r
settings-about-footer = En åpen kildekode Minecraft startskjerm. Vanilla, Fabric and Quilt i dag; flere lastere lanserer på senere milepæler.\r
\r
## Edit instance\r
\r
edit-sections-aria = Del av forekomst\r
\r
edit-back = Tilbake til forsiden\r
\r
edit-components = Versjon komponenter\r
\r
edit-mods = Modifikasjoner\r
\r
edit-screenshots = Skjermbilder\r
\r
edit-logs = Logger\r
\r
edit-settings = Innstillinger\r
\r
edit-components-title = Versjon komponenter\r
\r
edit-components-desc = Versjonen stabel denne instansen lanserer med.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Laster: { $loader}\r
\r
edit-components-last = Sist spilt: { $date}\r
\r
edit-components-never = aldri\r
\r
edit-components-future = Versjonskomponenten bytter (opp/nedgradert med fremdrift) markerer i en senere milepæl.\r
\r
edit-mods-desc = Alle .jar-filer i denne instansens mods-mappe, byttes inn og pusser nytt navn på plass.\r
\r
edit-mods-installed = Installert ({ $count})\r
\r
edit-filter-mods = Filtrer installerte mods…\r
\r
edit-get-more-mods-title = Bla gjennom og installere mods rett fra modden\r
\r
edit-get-more-mods = Skaff flere modifikasjoner\r
\r
edit-enable = Aktiver\r
\r
edit-disable = Deaktiver\r
\r
edit-delete-mod = Slett { $name}\r
\r
edit-mods-loading = Laster inn mods…\r
\r
edit-mods-empty = Ingen modifikasjoner installert - bruk Mod for å velge .jar-filer, eller få flere mods.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Åpne Modifikasjonsmappen\r
\r
edit-open-mods-title = Åpner instans mods mappen\r
\r
edit-worlds = Verdener\r
\r
edit-worlds-title = Verdener\r
\r
edit-worlds-desc = Enkeltspiller verdener i minecraft/saves. Sikkerhetskopier er zip-arkiver i backup-mappen.\r
\r
worlds-installed = Verdener ({ $count})\r
\r
worlds-launch = Spill\r
\r
worlds-launch-title = Starter spillet rett inn i { $name}\r
\r
worlds-backup = Sikkerhetskopi\r
\r
worlds-backup-title = Zips { $name } inn i sikkerhetskopieringsmappen\r
\r
worlds-backup-done = Sikkerhetskopiert { $name } → { $path}\r
\r
worlds-loading = Laster inn verdener…\r
\r
worlds-empty = Ingen verdener enda, lag en i spillet og den vises her.\r
\r
worlds-backups = Sikkerhetskopier ({ $count})\r
\r
worlds-backups-empty = Ingen sikkerhetskopier enda, bruk Backup til å Zip en verden.\r
\r
worlds-open-backups = Åpne sikkerhetskopieringsmappe\r
\r
worlds-open-backups-title = Åpner mappen med instans sikkerhetskopier\r
\r
worlds-restore-title = Gjenoppretter verdenen i { $name } tilbake til sparemappen\r
\r
worlds-restore-confirm-title = Gjenopprett denne sikkerhetskopien?\r
\r
worlds-restore-confirm = Gjenoppretter verdenen i { $name } erstatter gjeldende verdensmappe for det samme navnet. Spillet bør ikke kjøres.\r
\r
worlds-restore-done = Gjenopprettet verdenen fra { $name}.\r
\r
edit-resourcepacks = Ressurs pakker\r
\r
edit-resourcepacks-title = Ressurs pakker\r
\r
edit-resourcepacks-desc = Pakkearkiver i minecraft/ptomcepacks, nyeste først.\r
\r
edit-shaderpacks = Shader Pakker\r
\r
edit-shaderpacks-title = Shader Pakker\r
\r
edit-shaderpacks-desc = Shader arkiver i minecraft/shaderpacks, nyeste først.\r
\r
packs-installed = Installert ({ $count})\r
\r
packs-loading = Laster pakker…\r
\r
packs-empty = Ingen pakker ennå — last ned en fra Modrinth eller importer et .zip.\r
\r
packs-browse-packs = Bla gjennom ressurspakker på moduser\r
\r
packs-browse-shaders = Bla gjennom Shader pakker på modrth\r
\r
packs-browse-title = Søker Modrinth for pakker som er kompatible med denne versjonen\r
\r
packs-add = Importer .zip…\r
\r
packs-add-title = Velg pakkearkiver som skal importeres\r
\r
packs-open-packs = Åpne mappe for ressurspakker\r
\r
packs-open-packs-title = Åpner mappen «cepack»\r
\r
packs-open-shaders = Åpne Shader Pakker mappe\r
\r
packs-open-shaders-title = Åpner shaderpacks mappe\r
\r
packs-download = Nedlasting\r
\r
packs-download-title = Laster ned valgt pakke i pakkene mappen\r
\r
packs-downloaded = Nedlastet { $name}.\r
\r
packs-delete-confirm-title = Slette denne pakken?\r
\r
packs-delete-confirm = Fjerner { $name } fra pakkemappen for godt.\r
\r
packs-fonts-confirm-title = Ressurspakke inneholder fonter\r
\r
packs-fonts-confirm =\r
    { $name } inneholder { $count } { $count ->\r
        [one] skriftfil\r
       *[other] fontfiler\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 og nyere kan kjøre kode fra en ondsinnet .ttf font i en ressurspakke (Minecraft2Shell). Bare importer du stoler på.\r
\r
packs-fonts-confirm-action = Importer uansett\r
\r
packs-fonts-cancelled = Import avbrutt: { $name } inneholder skrifter og ble ikke kopiert.\r
\r
screenshots-copy-image = Kopier bilde\r
\r
screenshots-copy-path = Kopier sti\r
\r
screenshots-copied-image = Bilde kopiert til utklippstavlen.\r
\r
screenshots-copied-path = Sti kopiert til utklippstavlen.\r
\r
screenshots-open-folder = Åpne mappe\r
\r
screenshots-copy-image-error = Skjermbilde er ikke lastet ennå.\r
\r
screenshots-preview-unavailable = Forhåndsvisning utilgjengelig\r
\r
logs-copy-log = Kopier logg\r
\r
logs-copied-log = Logg kopiert til utklippstavlen.\r
\r
logs-empty-content = (tom loggfil)\r
\r
logs-select-hint = Velg en logg eller krasj-rapport for å vise innholdet.\r
\r
screenshots-delete-confirm-title = Slette dette skjermbildet?\r
\r
screenshots-delete-confirm = Fjerner { $name } fra skjermbilder mappen for godt.\r
\r
screenshots-deleted = Skjermbilde slettet.\r
\r
edit-screenshots-title = Skjermbilder\r
\r
edit-screenshots-desc = Hvert PNG i minecraft/screenshots, nyeste først.\r
\r
edit-screenshots-loading = Laster inn skjermbilder…\r
\r
edit-screenshots-empty = Ingen skjermbilder enda - trykk F2 i spillet for å ta opp en.\r
\r
edit-open-screenshots = Åpne skjermbildemappe\r
\r
edit-open-screenshots-title = Åpner mappen med skjermbilder\r
\r
edit-logs-title = Logger\r
\r
edit-logs-desc = Loggfiler i minecraft/logs, nyeste først. Live spill utgang gjengir i konsollskuffen.\r
\r
edit-logs-loading = Laster logger…\r
\r
edit-logs-empty = Ingen loggfiler ennå — logger vises etter den første oppstarten.\r
\r
edit-open-log-title = Åpner denne loggfilen\r
\r
edit-open-console = Åpne konsoll\r
\r
edit-open-logs = Åpne loggmappen\r
\r
edit-open-logs-title = Åpner loggmappen\r
\r
edit-open-crash-reports = Krasj rapporter\r
\r
edit-open-crash-reports-title = Åpner mappen med krasj-rapporter\r
\r
edit-settings-title = Innstillinger for instans\r
\r
edit-settings-desc = Oppsett av en disk i denne forekomsten.\r
\r
edit-name = Navn på forekomst\r
\r
edit-name-desc = Visningsnavnet på tvers av tabell- og kontekstpanelet; mappens id holder seg kalt.\r
\r
edit-game-folder = Spillmappe: { $path}\r
\r
edit-mods-folder = Modemappe: { $path}\r
\r
edit-icon-title = Instanse ikon\r
\r
edit-icon-desc = Velg et medfølgende launcher-ikon, et Twemoji, eller et tilpasset bilde.\r
\r
edit-change-icon = Endre ikon…\r
\r
edit-export-title = Eksporter\r
\r
edit-export-desc = En .zip holder alle filer verbatim. A . wpack er en 7z-pakke med mods, konfigurasjoner, ressurs- og skyggepakker — logger, krasjrapporter og innfødte er hoppet over.\r
\r
edit-export-zip = Eksporter .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Advarsel (Avanserte brukere)\r
\r
edit-cleanroom-body = CleanroomMC kjører 1.12.2 på moderne Java (21+). Bruk IKKE det med mindre du forstår hvordan det fungerer – det er vanskelig å krasje, og kun et begrenset delsett av Forge mods støtter det.\r
\r
edit-future = Fornye, laste ned og installere java overstyringer på en senere milepæl; bruk kontekstpanelet til grupper og kopier.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] er\r
       *[other] er\r
    } ikke installert ennå – anbefalt for din tilgjengelighetsprofil. Nødvendige avhengigheter (f.eks. Fabric API) installerer automatisk.\r
\r
edit-assist-install = Installer anbefalte tilgangs-modifikasjoner\r
\r
edit-assist-installing = Installerer…\r
\r
edit-assist-installed = Tilgjengelighetsmodeller installert.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Utgivelser\r
\r
wizard-type-snapshots = Snapshots\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Eksperimenter\r
\r
wizard-loader-none = Ingen\r
\r
wizard-choose-icon = Velg et eksempel\r
\r
wizard-change = Endre\r
\r
wizard-icon = Ikon\r
\r
wizard-instance-name-version = Instansnavn ({ $version})\r
\r
wizard-instance-name = Navn på forekomst\r
\r
wizard-group = Gruppe\r
\r
wizard-no-group = Ingen gruppe\r
\r
wizard-loading-versions = Henter versjonsliste…\r
\r
wizard-retry = Prøv igjen\r
\r
wizard-type-release = Utgivelse\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = beta\r
\r
wizard-type-alpha = Alfa\r
\r
wizard-type-experiment = Eksperiment\r
\r
wizard-version = Versjon\r
\r
wizard-released = Utgitt\r
\r
wizard-type = Type:\r
\r
wizard-latest = siste\r
\r
wizard-no-versions = Ingen versjoner samsvarer med dette filteret.\r
\r
wizard-search = Søk i versjoner…\r
\r
wizard-shown = { $count } vist\r
\r
wizard-types = Typer\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Denne modnedlasteren støttes ikke enda.\r
\r
wizard-no-loader = Ingen mod loader er valgt.\r
\r
wizard-horizon-note = Innebygd rustmotor: Laster vaniljaverdener uten Java, ved å bruke den verifiserte lageret av eiendeler. Set the Horizon binary path in Settings > Horizon Engine before the first launch. (Automatic Copy)\r
\r
wizard-cleanroom-title = Advarsel (Avanserte brukere)\r
\r
wizard-cleanroom-body = CleanroomMC kjører 1.12.2 på moderne Java (21+). Bruk IKKE det med mindre du forstår hvordan det fungerer – det er vanskelig å krasje, og kun et begrenset delsett av Forge mods støtter det.\r
\r
wizard-cleanroom-version = Rengjøringsrommet kjører bare Minecraft 1.12.2 – velg den versjonen for å fortsette.\r
\r
wizard-legacy-warning = Eldre stoffer retter seg mot Minecraft { $version } og eldre; nyere versjoner skal bruke vanlig Fabric.\r
\r
wizard-legacy-recommended = Minecraft { $version } foretrekker moderne Fabrikk – Legacy Fabric er den anbefalte lastebilen.\r
\r
wizard-blind-notice = Blindmodusmelding: Vanilla Minecraft er innebygd med Narkrator mangler 3D-verdennavigasjon og blokkinspeksjon. Vi anbefaler på det sterkeste å velge Fabric eller Quilt med Minecraft Access.\r
\r
wizard-a11y-mods = Tilgjengelighetsmoduser\r
\r
wizard-a11y-installed = Installert rett etter at forekomsten er opprettet.\r
\r
wizard-a11y-qfapi = Avhengigheter løser gjennom QFAPI.\r
\r
wizard-loader-version = Loader versjon\r
\r
wizard-loading-builds = Laster inn builds…\r
\r
wizard-build-placeholder = versjon (tom = siste stabil)\r
\r
wizard-build-unavailable = Bygge liste utilgjengelig – skriv en versjon.\r
\r
wizard-latest-stable = Siste stabile\r
\r
wizard-unstable = (ustabil)\r
\r
wizard-help = Hjelp\r
\r
wizard-help-title = Åpner prosjektet README\r
\r
wizard-selected = Valgt Minecraft { $version}\r
\r
wizard-pick = Velg en versjon for å fortsette\r
\r
wizard-create-title = Opprett forekomsten\r
\r
wizard-creating = Oppretter…\r
\r
wizard-warning-icon = Instansen er opprettet, men ikonet kunne ikke brukes: { $error}\r
\r
wizard-warning-group = Forekomst er opprettet, men gruppen kunne ikke sett: { $error}\r
\r
wizard-warning-group-append = Gruppen kunne ikke sett: { $error}\r
\r
wizard-warning-mod = Instansen opprettet, men { $mod } kunne ikke installeres: { $error}\r
\r
wizard-warning-mod-append = { $mod } kunne ikke installeres: { $error}\r
\r
wizard-platforms-aria = Utgifter til forekomst\r
\r
wizard-custom = Egendefinert\r
\r
wizard-import = Importer\r
\r
wizard-import-title = Importer et instansarkiv\r
\r
wizard-import-filter = Instans arkiv\r
\r
wizard-import-note = Inspiser et Pris/MultiMC eller CurseForge .zip, eller en .mrpack / .twpack, og velg deretter instansnavn og gruppe.\r
\r
wizard-import-url = Arkiv sti eller URL\r
\r
wizard-import-inspect = Undersøk\r
\r
wizard-import-inspecting = Kontrollerer…\r
\r
wizard-import-browse = Bla gjennom…\r
\r
wizard-import-source-required = Velg et arkiv eller lim inn en URL først.\r
\r
wizard-import-preview-hint = Inspiser et arkiv for å forhåndsvise format, Minecraft-versjon og mod loader.\r
\r
wizard-import-format-prism = Prisme / multiMC\r
\r
wizard-import-format-curseforge = CurseForge\r
\r
wizard-import-format-modrinth = Modulering\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Tekstil\r
\r
wizard-import-loader-quilt = Slukt\r
\r
wizard-import-loader-forge = Smi\r
\r
wizard-import-loader-neoforge = ¶Forge\r
\r
wizard-import-loader-legacyfabric = Eldre stiltak\r
\r
wizard-import-loader-cleanroom = Rensommet\r
\r
wizard-import-loader-horizon = Horisont\r
\r
wizard-import-entries = { $count } filer\r
\r
wizard-import-overrides = { $count } overstyringer\r
\r
wizard-import-missing-title = Modifikasjoner som trenger en manuell nedlasting\r
\r
wizard-import-missing-hint = Ingen CurseForge API-nøkkel er konfigurert, eller forfatteren blokkerer tredjeparts nedlastinger. Åpne hvert prosjekt i nettleseren og plasser jarene i modulmappen til instansen.\r
\r
wizard-import-open-mod = Åpne prosjektet { $id}\r
\r
wizard-import-required = obligatorisk\r
\r
wizard-import-success = Importert “{ $name}”.\r
\r
wizard-import-missing-status = { $count } mod(er) trenger fortsatt en manuell nedlastning.\r
\r
wizard-import-finish = Fullfør\r
\r
wizard-import-install = Importer forekomst\r
\r
wizard-import-installing = Importerer…\r
\r
wizard-coming-soon = Kommer snart\r
\r
wizard-soon = Snart\r
\r
wizard-refresh = Oppdater\r
\r
wizard-refresh-versions-title = Last versjonslisten Minecraft på nytt\r
\r
wizard-refresh-loaders-title = Last byggingslaster på nytt\r
\r
wizard-loader-none-label = Ingen\r
\r
wizard-loader-neoforge = ¶Forge\r
\r
wizard-loader-horizon = Horisont (ledd)\r
\r
wizard-unsupported-short = ustøttet\r
\r
assist-minecraft-access-hint = Kjerne: skjermleser & 3D spatial navigasjon\r
\r
assist-sound-physics-hint = Valgfritt: romlig akustikk og retningsøks\r
\r
assist-echosight-hint = Retningsbestemt lydradar og prioritert undertekster\r
\r
assist-subtitles-hint = Merker i verden for retningsinformasjon\r
\r
assist-visible-sound-hint = Hurtigtast blokk/enhet lyd i verden\r
\r
assist-soundsight-hint = Visuell trussel ring og forbedrede undertekster\r
\r
## Modrinth browser\r
\r
modrinth-title = Bla gjennom og last ned Modifikasjoner\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Kategorier\r
\r
modrinth-sort = Sorter\r
\r
modrinth-sort-relevance = Relevans\r
\r
modrinth-sort-downloads = Mest nedlastet\r
\r
modrinth-sort-updated = Sist oppdatert\r
\r
modrinth-sort-newest = Nyeste\r
\r
modrinth-search = Søk modden…\r
\r
browser-search-modrinth-mod = Søk modden…\r
\r
browser-search-modrinth-resourcepack = Søk modrth ressurspakker…\r
\r
browser-search-modrinth-shader = Søk modrinth shaders…\r
\r
browser-search-curseforge-mod = Søk CurseForge mods…\r
\r
browser-search-curseforge-resourcepack = Søk CurseForge ressurspakker…\r
\r
browser-search-curseforge-shader = Søk i CurseForge shaders…\r
\r
modrinth-searching = Søker Modrinth…\r
\r
modrinth-type-to-search = Skriv for søk.\r
\r
modrinth-no-results = Ingen mods for MC { $version }{ $loader } match “{ $query}”.\r
\r
modrinth-installed = installert\r
\r
modrinth-queued = kø\r
\r
modrinth-by = av { $author } · { $downloads } nedlastinger\r
\r
modrinth-by-author = av { $author}\r
\r
modrinth-download-count = { $downloads } nedlastinger\r
\r
modrinth-unknown-author = ukjent\r
\r
modrinth-select = Velg en mod å inspisere den.\r
\r
modrinth-version = Versjon\r
\r
modrinth-loading-versions = Laster versjoner…\r
\r
modrinth-latest = Siste ({ $version})\r
\r
modrinth-latest-compatible = Siste kompatible\r
\r
modrinth-no-mods = Ingen modifikasjoner valgt\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } valgt\r
\r
modrinth-clear = Tøm\r
\r
modrinth-review = Gjennomgå og bekreft…\r
\r
modrinth-review-title = Alle tanker i kø mod pluss nødvendige avhengigheter for bekreftelse\r
\r
modrinth-filters = Filtre\r
\r
modrinth-selected-version = Valgt versjon\r
\r
modrinth-select-for-download = Velg for nedlasting\r
\r
modrinth-remove-from-queue = Fjern fra køen\r
\r
curseforge-key-required = CurseForge søker trenger din personlige API-nøkkel.\r
\r
curseforge-key-hint = Legg den til i Innstillinger → API nøkler eller installer mods manuelt: Last ned .jaren i nettleseren din, og deretter bruk Legg til i Mods fanen.\r
\r
curseforge-install = Installer\r
\r
curseforge-installed = Installert { $name}.\r
\r
curseforge-imported = Importert { $name } i mods-mappen.\r
\r
curseforge-blocked = Blokkert nedlasting\r
\r
curseforge-fallback-title = Manuell nedlasting kreves\r
\r
curseforge-fallback-desc = { $name } er blokkert for direkte distribusjon, så launcheren ikke kan laste den ned. Åpne i nettleseren din for å laste ned, og importer deretter den nedlastede .jar.\r
\r
curseforge-open-browser = Åpne i nettleser\r
\r
curseforge-import-jar = Importer lastet ned .jar…\r
\r
modrinth-category-optimization = Optimalisering\r
\r
modrinth-category-utility = Nytteverktøy\r
\r
modrinth-category-library = Bibliotek\r
\r
modrinth-category-worldgen = Verdens generasjon\r
\r
modrinth-category-accessibility = Tilgjengelighet\r
\r
modrinth-category-technology = Teknologi\r
\r
modrinth-category-adventure = Eventyr\r
\r
modrinth-category-decoration = Dekorasjon\r
\r
modrinth-category-mobs = Vesener\r
\r
modrinth-category-equipment = Utstyr\r
\r
modrinth-category-food = Mat\r
\r
modrinth-category-storage = Lagring\r
\r
modrinth-category-transportation = Transport\r
\r
modrinth-category-game-mechanics = Spill mekaniker\r
\r
## Mod download review\r
\r
review-title = Bekreft nedlasting\r
\r
review-desc = Du er i ferd med å laste ned følgende mods — bare rader med sjekk vil bli lastet ned.\r
\r
review-resolving = Løser mods og deres avhengigheter…\r
\r
review-mod = Mod\r
\r
review-version = Versjon\r
\r
review-file = Fil\r
\r
review-source = Kilde\r
\r
review-size = Størrelse\r
\r
review-required-by = nødvendig av { $mods}\r
\r
review-already-installed = er allerede installert\r
\r
review-selection = ditt utvalg\r
\r
review-advisory = Hente: { $note}\r
\r
review-empty = Køen er tom.\r
\r
review-downloading =\r
    Laster ned { $count } { $count ->\r
        [one] -filen\r
       *[other] filer\r
    }…\r
\r
review-will-download = { $selected } av { $total } radene skal lastes ned\r
\r
review-back = Tilbake\r
\r
review-confirm = Bekreft og last ned\r
\r
review-confirm-button = Laster ned…\r
\r
review-confirm-title = Laster ned hver avkryssede fil (SHA-1 verifisert) til denne instansens mappe\r
\r
review-downloaded =\r
    Nedlastet { $count } { $count ->\r
        [one] modin-fil\r
       *[other] mod files\r
    }.\r
\r
review-download-failed = Nedlasting feilet: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Leser pakke…\r
\r
install-instance-name = Navn på forekomst\r
\r
install-busy = Installerer…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Stader nedlastinger og overstyrer pakken i en ny forekomst\r
\r
install-files = { $count } filer\r
\r
install-downloaded-title = { $downloads } nedlastet, { $overrides } overstyrte\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (siste stabile)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Leser pakke…\r
\r
twpack-desc = Pakkemodus, konfigurer, ressurspakker og shader pakker - aldri logger, krasjrapporter eller innfødte. Alle arkivbanen blir validert før utpakking.\r
\r
twpack-import-busy = Importerer…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Validerer alle arkiv-banen, så pakke ut til en ny forekomst\r
\r
twpack-entries = { $count } oppføringer\r
\r
## Icon picker\r
\r
icons-title = Instanse ikon\r
\r
icons-close = Lukk\r
\r
icons-close-aria = Lukk ikonvelger\r
\r
icons-sources-aria = Ikonkilder\r
\r
icons-tab-prism = Prisme / Fri\r
\r
icons-tab-legacy = Klassisk (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Egendefinert bilde…\r
\r
icons-choose-aria = Velg et eksempel\r
\r
icons-custom-desc = Velg en PNG, JPG, SVG, WEBP eller ICO fra disk. Filen er kopiert til instansmappen, så forekomsten forblir selvinneholdet.\r
\r
icons-copying = Kopierer…\r
\r
icons-choose-file = Velg fil…\r
\r
## Accent picker\r
\r
accent-builtin = innebygd\r
\r
accent-preset-title = { $name } ankomst\r
\r
accent-preset-aria = { $name } aksentfarge\r
\r
accent-custom = Tilpasset aksentfarge\r
\r
accent-hex = Uthevet hex-verdi\r
\r
accent-invalid = ugyldig hex\r
\r
accent-live = live forhåndsvisning\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = 3D forhåndsvisning utilgjengelig\r
\r
skin-outer-toggle = Slå av/på det ytre laget på hat/jakkelken\r
\r
skin-outer = Ytre lag: { $state}\r
\r
## Servers\r
\r
servers-title = Servere & P2P\r
\r
servers-new = Ny server\r
\r
servers-scanning = Skanner servere…\r
\r
servers-empty-title = Ingen lokale servere ennå\r
\r
servers-empty-body = Lag en med veiviseren – Vanilla, papir eller purpur, Stoff eller Rust-native PumpkinMC.\r
\r
server-state-running = Kjører\r
\r
server-state-starting = Starter\r
\r
server-state-stopping = Stopper\r
\r
server-state-stopped = Stoppet\r
\r
server-connect = Minekube tilkobling\r
\r
server-tunnel-active = Tunnel aktiv\r
\r
server-waiting-endpoint = Venter på endepunkt…\r
\r
server-offline = Frakoblet\r
\r
server-copy-share = Kopier delingslink\r
\r
server-start-tunnel = Begynn å aktivere tunnelen\r
\r
server-reinstall-connect = (Re)Installer tilkoblings-plugin\r
\r
server-offline-notice = Offline Server Notice: Med online-mode=false, kan alle koble til med hvilket som helst brukernavn eller spoof administrator UUIDs.\r
\r
server-install-authme = Installer AuthMeReloaded (Anbefalt for Frakoblede servere)\r
\r
server-graceful-stop = Graceful Stop\r
\r
server-start = Begynn\r
\r
server-restart = Omstart\r
\r
server-open-folder = Åpne mappe\r
\r
server-edit-properties = Rediger egenskaper\r
\r
server-delete = Slett\r
\r
server-no-output = Ingen output yet — start the server.\r
\r
server-console-running = konsoll-kommando…\r
\r
server-console-stopped = start serveren først\r
\r
server-props-aria = Rediger serverens egenskaper\r
\r
server-props-title = server.properties – { $id}\r
\r
server-props-saved = Egenskaper lagret – start serveren på nytt for å gjelde.\r
\r
server-action-failed = Server-handlingen mislyktes\r
\r
server-save-failed = Lagring mislyktes\r
\r
server-authme-installed = AuthMeMeoaded installert i plugins/.\r
\r
server-connect-installed = Minekube Connect plugin installert i plugins/.\r
\r
server-share-copied = Del adresse kopiert - send den til dine venner!\r
\r
server-share-copy-failed = Kopiering feilet - velg adressen manuelt.\r
\r
server-delete-title = Slett server?\r
\r
server-delete-message = Dette fjerner servermappen og alle filer i den.\r
\r
server-created = Server { $name } opprettet.\r
\r
server-orphaned-badge = Foreldreløs (stille)\r
\r
server-kill-orphaned = Drep foreldreløs prosess\r
\r
server-connect-status-disabled = Deaktivert\r
\r
server-connect-instructions = Bli med på internett via delingsadresse mens serveren kjører - ingen port videresending. Adressen ser ut som ditt.connect.minekube.net.\r
\r
server-connect-enable = Aktiver tilkobling\r
\r
server-connect-disable = Deaktiver tilkobling\r
\r
server-connect-install = Installer plugin\r
\r
server-connect-remove = Fjern tilkobling\r
\r
server-connect-enabled-toast = Minekube Connect aktivert — pluginen installerer ved neste server start.\r
\r
server-connect-disabled-toast = Minekube tilkobling deaktivert.\r
\r
server-connect-removed = Minekube tilkobling plugin fjernet.\r
# server control panel\r
\r
servers-manage = Administrer\r
\r
server-tab-console = Konsoll\r
\r
server-tab-files = Filer\r
\r
server-tab-properties = Egenskaper\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Sikkerhetskopier\r
\r
server-tab-network = Nettverk\r
\r
server-metric-cpu = Prosessor\r
\r
server-metric-memory = Minne\r
\r
server-metric-disk = Disk\r
\r
server-metric-uptime = Oppetid\r
\r
server-metric-state = Tilstand\r
\r
server-metric-disk-hint = Den totale størrelsen på servermappen.\r
\r
server-address-label = Server adresse\r
\r
server-address-copied = Serveradresse kopiert.\r
\r
server-copy-address = Kopier serveradresse\r
\r
server-props-native-hint = Innfødte servere beholder sin port i Pumpkin.toml – bare serverporten brukes her.\r
\r
server-startup-preview = Kommando for oppstarten\r
\r
server-startup-memory-min = Min. minne (MiB)\r
\r
server-startup-memory-max = Max minne (MiB)\r
\r
server-startup-port = Port\r
\r
server-startup-jvm-flags = Egendefinerte JVM flagg\r
\r
server-startup-jvm-hint = Mellomromsatørt; satt inn før minnesflaggene.\r
\r
server-startup-java = Java kjøretid\r
\r
server-startup-java-hint = Tom velger serverversjonen den beste automatisk oppdages kjøretiden for serveren.\r
\r
server-startup-eula = Auto-godta lisensavtalen\r
\r
server-startup-eula-hint = Skriver eula=true ved start; av holder aksept i påvente av dette frem til du redigerer eula.txt.\r
\r
server-startup-running-block = Stopp serveren før redigering av den.\r
\r
server-startup-saved = Oppstart lagret - brukt ved neste start.\r
\r
server-files-name = Navn\r
\r
server-files-size = Størrelse\r
\r
server-files-modified = Endret\r
\r
server-files-new-folder = Ny mappe\r
\r
server-files-folder-name = Mappe navn\r
\r
server-files-folder-created = Mappe opprettet.\r
\r
server-files-upload = Last opp filer\r
\r
server-files-uploaded = { $count } fil(er) lastet opp.\r
\r
server-files-archive = Arkiver valgte\r
\r
server-files-archived = Arkivert til { $name}\r
\r
server-files-delete-selected = Slett valgte\r
\r
server-files-delete-confirm = Slette { $count } valgte oppføringer?\r
\r
server-files-deleted = { $count } element(er) slettet.\r
\r
server-files-not-editable = Bare tekstkonfigurasjoner kan redigeres her - bruk åpen mappe for andre filer.\r
\r
server-files-empty = Denne mappen er tom.\r
\r
server-files-editor-title = Tekst til editor\r
\r
server-files-unsaved = Ulagrede endringer\r
\r
server-files-discard = Forkast\r
\r
server-files-saved = Fil lagret.\r
\r
server-backups-desc = Backups zip world and identity configs into the server backups folder.\r
\r
server-backups-create = Opprett sikkerhetskopi\r
\r
server-backups-created = Opprettet\r
\r
server-backups-created-toast = Sikkerhetskopi opprettet.\r
\r
server-backups-empty = Ingen sikkerhetskopier ennå.\r
\r
server-backups-restore = Gjenopprette sikkerhetskopien?\r
\r
server-backups-restore-confirm = Gjenopprett { $name } over serverfilene?\r
\r
server-backups-restored = Sikkerhetskopiering gjenopprettet – start serveren på nytt for å bruke.\r
\r
server-backups-delete-confirm = Slette { $name}?\r
\r
server-network-connect-desc = Minekube Connect gir denne serveren en offentlig delingsadresse. Aktiver den i opprettelsesveiviseren.\r
\r
## New server wizard\r
\r
newserver-title = Ny server\r
\r
newserver-aria = Ny server\r
\r
newserver-step1 = Velg serverprogramvaren.\r
\r
newserver-checking = Kontrollerer tilgjengelige versjoner…\r
\r
newserver-cpu = Vertets CPU-mål: { $target } – opprinnelige bygg matcher det ({ $label}).\r
\r
newserver-step2 = Velg versjonen for { $software}.\r
\r
newserver-fetching = Henter versjoner…\r
\r
newserver-step3 = Navn, port og minne.\r
\r
newserver-name = Server navn\r
\r
newserver-name-placeholder = Min server\r
\r
newserver-port = Port\r
\r
newserver-memory = Minne: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = Max minne er under min — flagget er hoppet over.\r
\r
newserver-step4 = Hvem kan nå serveren?\r
\r
newserver-local = Kun lokalt\r
\r
newserver-local-desc = LAN og localhost — ingen tunnel.\r
\r
newserver-connect = Aktiver Minekube koble til Tunnel\r
\r
newserver-connect-desc = Bli med over Internett uten port videresending (connect.minekube.com).\r
\r
newserver-offline = Frakoblet modus (online-mode=false)\r
\r
newserver-offline-desc = Tillater sprukket / tredjepartsklienter. TwilightMC anbefaler AuthMeReloaded for disse serverne.\r
\r
newserver-offline-warning = Offline Server Notice: Med online-mode=false, kan alle koble til med hvilket som helst brukernavn eller spoof administrator UUIDer. Du kan 1-klikk installere AuthRelMeoaded fra serverkortet etterpå.\r
\r
newserver-create = Lag Server\r
\r
newserver-creating = Oppretter…\r
\r
newserver-next-networking = Neste: Nettverk\r
\r
newserver-next = Neste\r
\r
newserver-back = Tilbake\r
\r
software-paper-note = High-performance Bukkit server\r
\r
software-purpur-note = Papirfork, maksimal konfigurerbarhet\r
\r
software-vanilla-note = Offisiell Mojang server\r
\r
software-fabric-note = Lettvektsmod loader\r
\r
software-pumpkin-note = Flertrådet innfødt server\r
\r
software-velocity-note = Moderne proxy (ingen verden)\r
\r
software-forge-note = Mod loader – automatisk installasjonsprogram\r
\r
software-neoforge-note = Mod laster, auto-installasjonsprogram\r
\r
software-steel-note = Lokal server, auto-nedlasting\r
\r
## BareBones gate\r
\r
barebones-title = BareBones mal kreves\r
\r
barebones-aria = BareBones mal kreves\r
\r
barebones-message = CleanroomMC krever badebasemodifikasjonene (Fugisisk, MixinBooter, Confignår når som helst, Scalar Legacy) for å starte 1.12.2 på en sikker måte.\r
\r
barebones-install = Installer kjernemodeller fra Modrinth – ingen nøkkel kreves\r
\r
barebones-install-note = Fugue, MixinBooter, Konfighver gang for 1.12.2 (forge)\r
\r
barebones-import = Importer lastet ned .zip…\r
\r
barebones-import-note = CurseForge-pakke zip (manifest.json + overstyrte/)\r
\r
barebones-open = Åpne grenseboermal på CurseForge\r
\r
barebones-open-note = Last ned zip-filen der, og importer den over\r
\r
barebones-scalar = Skalar Legacy er bare CurseForge-: Installasjonen ved ett klikk dekker de tre andre og porten går uten det.\r
\r
barebones-close = Lukk\r
\r
barebones-launch = Start 1.12.2\r
\r
barebones-installed =\r
    Installert { $count } { $count ->\r
        [one] core mod\r
       *[other] kjernemodder\r
    }: Fugue, MixinBooter, ConfigAnyed.\r
\r
barebones-scalar-note = Skalardisk Legacy er CurseForge-bare og ble hoppet over – porten er fornøyd uten den. Importer hele BareBones zip hvis du vil det også.\r
\r
barebones-imported =\r
    Imported { $name } { $version }: { $count } { $count ->\r
        [one] overstyre filen\r
       *[other] overstyre filer\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] listet mod-fil var\r
       *[other] listet modifikasjonsfiler var\r
    } og ikke lastet ned — legg inn en CurseForge API-nøkkel i Innstillinger > API nøkler for å hente dem automatisk.\r
\r
barebones-import-filter = CurseForge modpack\r
\r
barebones-import-title = Importer en CurseForge modpack zip\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Slipp en .mrpack eller .twpack her\r
\r
install-modpack-or-paste = eller lim inn sti / URL under\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack ″https://modrinth.com/…\r
\r
install-modpack-installing = Installerer…\r
\r
install-modpack-install = Installer .mrpack\r
\r
delete-title = Slett forekomst\r
\r
delete-body = Slette { $name } og alle filene dine?\r
\r
delete-move-trash = Flytt til papirkurv\r
\r
delete-move-trash-title = Flytter mappen inn i .twilight-trash ved siden av instansene\r
\r
delete-permanently = Slett permanent\r
\r
delete-permanently-title = Fjerner denne instansmappen permanent\r
\r
prompt-rename-title = Endre navn på forekomst\r
\r
prompt-rename-message = Velg et nytt visningsnavn for { $name}.\r
\r
prompt-rename-placeholder = Navn på forekomst\r
\r
prompt-rename-confirm = Omdøp\r
\r
dialog-export-instance = Eksporter forekomst\r
\r
dialog-export-twpack = Eksporter forekomst som .twpack\r
\r
dialog-export-zip = Eksporter forekomst som .zip\r
\r
filter-zip-archive = Zip arkiv\r
\r
filter-twilight-pack = Twilight pakning\r
\r
filter-images = Bilder\r
\r
filter-mods = Modifikasjoner\r
\r
edit-add-mods-title = Legg til mods\r
\r
dev-warning-banner = Ustøttet / Utviklermodus: Usignert utviklerbygg, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 og --developer-enkeltspiller støttes ikke og kan forstyrre verdener eller pause lagring.\r
\r
dev-copy-command-unredacted = Kopier unredacted Launch Command (inneholder tokens)\r
\r
dev-copied-command-unredacted = Start-kommandoen Uredacted kopieres - behold den privat.\r
\r
dev-unredacted-warning = Denne kommandoen inneholder tokener direkte. Kopier det bare for lokal feilsøking og deler det aldri noe.\r
\r
dev-provenance = Provenance\r
\r
settings-dev-horizon = Horisontal utvikler flagg\r
\r
settings-dev-horizon-desc = Disse flaggene påvirker Horisont (still) bare utløsere, og injiseres kun mens utviklermodus er aktivert.\r
\r
settings-dev-horizon-offline = Angi HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (utskrevet fra-kilde / utgått)\r
\r
settings-dev-horizon-single-player = Pass-utvikleren-en-spiller\r
\r
settings-dev-horizon-allow-unsigned = Tillate usignerte eller lokale bygge-til-kilde-Horisontale binærfiler\r
\r
settings-dev-rss = Prosessen RSS på Launcher\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Siste oppstartsfaser\r
\r
settings-dev-phase-preflight = Forskyvning\r
\r
settings-dev-phase-assets = Eiendeler\r
\r
settings-dev-phase-natives = Innfødte\r
\r
settings-dev-phase-spawn = Fremkall\r
\r
settings-dev-phase-total = Totalt\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Ingen avgang målt ennå.\r
\r
settings-dev-history = Utvikler starthistorikk\r
\r
settings-dev-history-desc = Avgitt markeringslogg for lansering i utviklermodus.\r
\r
settings-dev-history-clear = Tøm logg\r
\r
settings-dev-history-clear-confirm = Slette alle innspilte utviklerlanser?\r
\r
settings-dev-history-cleared = Utvidelser-startloggen er fjernet.\r
\r
settings-dev-history-empty = Ingen utvikler starter opp.\r
\r
settings-dev-history-flags = Flagg\r
\r
settings-dev-config-redacted = Sensitive nøkler og tokens utløses automatisk.\r
\r
dev-mode-tap-hint = Trykk { $remaining } flere ganger for å låse opp utviklermodus.\r
\r
dev-mode-disabled = Utvikler modus deaktivert.\r
\r
dev-mode-active = Utvikler Modus\r
\r
dev-mode-badge = Utvikler\r
\r
settings-dev-master = Aktiver utviklermodus App\r
\r
settings-dev-master-desc = Master Switch for diagnostikk, feilsøkingsflagg og Horisontutvikler. Slår det av å skjule alle utviklerverktøyet umiddelbart.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version }\r
\r
about-workspace = Arbeidsområde v{ $version}\r
\r
about-host = Verten { $os } / { $arch}\r
\r
about-updates-title = Oppdateringer\r
\r
about-updates-desc = Oppdateringer er alltid ditt valg: TwilightMC markerer aldri en server i bakgrunnen eller installerer noe uten at du klikker.\r
\r
about-updates-deferred = En manual, kanal-bevisst "Sjekk for oppdateringer" er på pre-Beta roadmap. Bruk utgivelsessiden til å se på tagger og sjekksummer.\r
\r
about-update-channel = Oppdater kanal\r
\r
about-update-check = Se etter oppdateringer\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Gjeldende versjon: { $version}\r
\r
about-update-latest = Siste på { $channel }: { $tag}\r
\r
about-update-newer = En nyere utgivelse er tilgjengelig.\r
\r
about-update-current-ok = Du er oppdatert på denne kanalen.\r
\r
about-update-open = Åpne utgivelsesside\r
\r
about-update-notes = Slipp notater\r
\r
about-update-error = Oppdatering avmerking: { $error}\r
\r
about-update-checksums = Verifiser sjekksums.sha256 før du kjører en nedlastet build.\r
\r
about-channels-title = Kanal oversikt\r
\r
about-channel-stable = Stabil\r
\r
about-channel-stable-desc = Fullt støttet utgivelser; bug fixes land bare på den nyeste Stable minor.\r
\r
about-channel-star = Stjerne (Beta)\r
\r
about-channel-star-desc = Frossen fra beta-grenen; bare feilrettinger og polske land der.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Rask forhåndsvisning av forhåndsvisning av formater og flagg kan endres mellom versjoner.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Rullebygget fra hovedmynt, erstattet av hver trykk, aldri lappet.\r
\r
about-ecosystem-title = Økosystem & støtte\r
\r
about-link-issues = Rapporter feil\r
\r
about-link-crowdin = Crowdin oversettelser\r
\r
about-link-cas = twilight-cas på crates.io\r
\r
about-link-discord = Discord samfunn\r
\r
about-support-title = Frivillig støtte\r
\r
about-support-desc = TwilightMC er gratis, ad-free og telemetry: cosmetics selges aldri. Ko-fi-bidrag er frivillige og går til fremtidige kodingskostnader.\r
\r
about-security-title = Sikkerhet og lisenser\r
\r
about-security-desc = Binærfiler er ikke signert. Verifiser nedlastinger mot sjekksums.sha256 og reprodusere dem fra offentlige GitHub Actions-prosesser før de kjører.\r
\r
about-license-desc = Flernivå-lisenser: Brukthyppighet (inkludert twilight-cas) er Apache-2.0, launcheren og app-kassen er AGPL-3,0 eller senere.\r
\r
about-credits-desc = Foto: PrismLauncher, FreesmLauncher, Modrinth, Horizon, Catppuccin og Twitter Twemoji (CC-BY 4.0); takket være cheryy_on_top og mimoji for tilgjengelighetsinspirasjonen Blind/Deaf.\r
\r
about-credits-discord = Sabatank Discord\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Auto-Last ned Java\r
\r
settings-java-autodownload-desc = Last ned en bekreftet JDK/JRE fra offisielle leverandører til den konfigurerte Java-kjøretids-mappen. Publiserte kontrollsamer verifiseres før utpakking.\r
\r
java-download-major = Java versjon\r
\r
java-download-action = Last ned og installer\r
\r
java-download-working = Laster ned Java { $major}.\r
\r
java-download-done = Installert Java { $major }: { $path}\r
\r
java-download-error = Nedlasting feilet: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Anonym krasj rapporter\r
\r
settings-crash-desc = Av som standard. Ingenting blir samlet inn eller sendt i bakgrunnen. Et krasj åpner en forhåndsvisning av den rødte rapporten, og du kan avgjøre om den skal kopieres, åpne et problem eller sende den.\r
\r
settings-crash-enabled = Aktiver programvisning for krasjrapporter\r
\r
settings-crash-prompt = Spør før du sender en feilrapport\r
\r
settings-crash-endpoint = Rapportens endepunkt\r
\r
settings-crash-endpoint-hint = Valgfritt HTTPS endepunkt brukes av sendingsknappen.\r
\r
settings-crash-saved = Innstillinger for krasjrapportering er lagret.\r
\r
crash-title = Krasj rapport (anonymisert)\r
\r
crash-warning = Gjennomgå hver linje nedenfor. Ingenting er sendt med mindre du klikker Send.\r
\r
crash-no-endpoint = Ingen sluttpunkt konfigurert – kopier rapporten eller åpne et problem i stedet.\r
\r
crash-disable = Ikke spør igjen\r
\r
crash-copy = Kopier rapport\r
\r
crash-copied = Kopiert til utklippstavlen.\r
\r
crash-issues = Åpne sakstype\r
\r
crash-send = Send rapport\r
\r
## Developer debug protocol\r
\r
crash-sending = Sender…\r
\r
crash-sent = Rapport sendt.\r
\r
crash-error = Sende feilet: { $error}\r
\r
crash-close = Lukk\r
\r
header-back-home = Tilbake til forsiden\r
\r
nav-back-home-title = Tilbake til hjem\r
\r
client-oneclient-attribution = Fellesskapspakke av Polyfrost • Hentet via modrinth\r
\r
client-oneclient-attribution-polyfrost = Samfunnet modpack av Polyfrost • Hentet fra Polyfrost CDN\r
\r
client-oneclient-mc-version = Minecraft versjon\r
\r
client-oneclient-fetching = Henter OneClient versjoner…\r
\r
client-oneclient-fetching-detail = Leser den signerte katalogen fra Modrinth\r
\r
client-oneclient-refresh = Oppdater OneClient katalogen\r
\r
client-oneclient-empty = Ingen versjon av En-klient tilgjengelig akkurat nå.\r
\r
client-oneclient-install = Installer og start\r
\r
client-oneclient-installing = Installerer…\r
\r
client-oneclient-update = Oppdater og start\r
\r
client-oneclient-installed = Installert { $name}\r
\r
client-twilightmc-client-title = TwilightMC klientmodpakke\r
\r
client-twilightmc-client-desc = Offisiell vanilla+ optimalisering & HUD suite\r
\r
client-twilightmc-client-coming-soon = Kommer snart\r
\r
## Accounts\r
\r
settings-wallpaper = Bakgrunnsbilde\r
\r
settings-wallpaper-desc = Vis en bakgrunn bak startskjermen: velg en buntet scene eller bruk ditt eget bilde.\r
\r
settings-wallpaper-none = Ingen bakgrunn\r
\r
settings-wallpaper-custom = Egendefinert bilde\r
\r
settings-wallpaper-choose-image = Velg bilde\r
\r
settings-wallpaper-remove = Fjern bakgrunnsbilde\r
\r
settings-wallpaper-dim = Overlegg styrke\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Skumring\r
\r
settings-wallpaper-preset-ocean = Hav\r
\r
settings-wallpaper-preset-forest = Skog\r
\r
settings-emoji-pack = Emoji pakke\r
\r
settings-emoji-pack-desc = Kunstverket som ble brukt på emojier på tvers av startsiden. Mangler symboler faller tilbake til Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Twitter kunst · standard\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google-kunstverk · flatt farge\r
\r
emoji-pack-fluent-3d = Fluens 3D\r
\r
emoji-pack-hint-fluent-3d = Microsoft artwork · glossy 3D\r
\r
emoji-pack-fluent-color = Fluent farge\r
\r
emoji-pack-hint-fluent-color = Microsoft kunstverk · flat farge\r
\r
emoji-pack-fluent-flat = Influensa Flatt\r
\r
emoji-pack-hint-fluent-flat = Microsoft kunstverk · minimal flat\r
\r
emoji-pack-fluent-high-contrast = Fluens høy kontrast\r
\r
emoji-pack-hint-fluent-high-contrast = Microsoft kunstverk · fet kontrast\r
\r
cas-stats-reflinks = Reflektere: { $count}\r
\r
cas-stats-hardlinks = Maskinlinker: { $count}\r
\r
cas-stats-junctions = Punkt: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Kopier: { $count}\r
\r
server-tab-overview = Oversikt\r
\r
server-tab-analytics = Analyser\r
\r
server-tab-filesystem = Filsystem\r
\r
server-tab-snapshots = Snapshots\r
\r
server-tab-schedules = Tidsplaner\r
\r
server-tab-resources = Ressurser\r
\r
server-tab-settings = Innstillinger\r
\r
server-tab-activity = Aktivitet\r
\r
server-overview-loader = Laster\r
\r
server-overview-software = Programvare\r
\r
server-overview-version = Versjon\r
\r
server-overview-java = Java kjøretid\r
\r
server-overview-java-auto = Automatisk gjenkjent\r
\r
server-overview-port = Port\r
\r
server-overview-disk-of = av { $total}\r
\r
server-overview-recent = Siste aktivitet\r
\r
server-overview-no-activity = Ingen aktivitet registrert ennå.\r
\r
server-analytics-desc = Live-prøver mens tjeneren kjører; historien oppbevares for denne økten.\r
\r
server-analytics-cpu = Prosessor\r
\r
server-analytics-memory = Minne (MiB)\r
\r
server-analytics-disk = Disk\r
\r
server-analytics-uptime = Oppetid\r
\r
server-analytics-samples = { $count } prøver\r
\r
server-analytics-avg = avG\r
\r
server-analytics-peak = topp\r
\r
server-analytics-session = økt\r
\r
server-analytics-empty-title = Ingen prøver ennå\r
\r
server-analytics-empty = Start serveren for å samle live CPU, minne, disk og oppetid prøver.\r
\r
server-snapshots-desc = Lettvekt \`snapshots/\` point-in-time snapshots (versjon, størrelse, tidsstempl, note, diff); forskjellig fra \`backups/\`.\r
\r
server-snapshots-create = Opprett øyeblikksbilde\r
\r
server-snapshots-created-toast = Øyeblikksbilde opprettet.\r
\r
server-snapshots-empty = Ingen bilder ennå.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Gjenopprett { $name } over serverfilene?\r
\r
server-snapshots-restored = Snapshot gjenopprettet - start serveren på nytt for å bruke.\r
\r
server-snapshots-delete-confirm = Slette { $name}?\r
\r
server-schedules-desc = Gjentakende oppgaver kjører launcheren mens serveren kjører.\r
\r
server-schedules-add = Legg til plan\r
\r
server-schedules-empty = Ingen tidsplaner ennå.\r
\r
server-schedules-action = Handling\r
\r
server-schedules-command = Send konsollkommando\r
\r
server-schedules-snapshot = Opprett øyeblikksbilde\r
\r
server-schedules-restart = Restart serveren\r
\r
server-schedules-command-label = Konsoll kommando\r
\r
server-schedules-interval = Hvert (sekunder)\r
\r
server-schedules-interval-hint = Minst 10 sekunder.\r
\r
server-schedules-enabled = Aktivert\r
\r
server-schedules-run-now = Kjør nå\r
\r
server-schedules-executed = Tidsplan utført.\r
\r
server-schedules-created = Tidsplan lagt til.\r
\r
server-schedules-deleted = Tidsplan fjernet.\r
\r
server-schedules-needs-command = Skriv inn konsoll-kommandoen som skal sendes.\r
\r
server-schedules-never = Aldri\r
\r
server-schedules-on = På\r
\r
server-schedules-off = Av\r
\r
server-schedules-toggle = Veksle denne tidsplanen\r
\r
server-schedules-delete-confirm = Slette { $action } tidsplanen?\r
\r
server-schedules-col-action = Handling\r
\r
server-schedules-col-interval = Intervall\r
\r
server-schedules-col-last = Sist kjørt\r
\r
server-schedules-col-state = Tilstand\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Planer bare brann mens serveren kjører.\r
\r
server-resources-desc = Visual server config og de installerte plugins/mods.\r
\r
server-resources-config = Server konfigurasjon\r
\r
server-resources-port = Port\r
\r
server-resources-max-players = Maks spillere\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Vanskelighetsgrad\r
\r
server-resources-gamemode = Spillemodus\r
\r
server-resources-online-mode = Pålogget modus\r
\r
server-resources-online-hint = Online modus avviser ikke-autentiserte klienter. Slår den av trenger AuthMeMeReloaded.\r
\r
server-resources-saved = Konfigurasjon lagret – start tjeneren på nytt for å gjelde.\r
\r
server-resources-content = Programtillegg & mods\r
\r
server-resources-content-empty = Ingen .jar filer installert ennå.\r
\r
server-resources-content-hint = Veksle en krukke for å aktivere eller deaktivere den; Importer virkelige felter for å legge til innhold.\r
\r
server-resources-import = Importer .krukke\r
\r
server-resources-imported = { $count } jar(er) importert.\r
\r
server-resources-enabled = Aktivert\r
\r
server-resources-disabled = Deaktivert\r
\r
server-resources-folder = Mappe\r
\r
server-settings-identity = Server identitet\r
\r
server-settings-name = Server navn\r
\r
server-settings-name-hint = Gi nytt navn til server-mappen — stopp serveren først.\r
\r
server-settings-rename = Omdøp\r
\r
server-settings-renamed = Serveren endret navn.\r
\r
server-settings-maintenance = Vedlikehold\r
\r
server-settings-auto-eula = Auto-godta lisensavtalen\r
\r
server-settings-auto-eula-hint = Writes eula=true ved hver start.\r
\r
server-settings-orphan-none = Ingen foreldreløse prosesser.\r
\r
server-settings-orphan-clean = Rydd opp orfan\r
\r
server-settings-danger = Fare sone\r
\r
server-settings-delete-hint = Fjerner server-mappen og alle filer i den.\r
\r
server-activity-desc = Vedvarende revisjonslogg over launcher-handlinger for denne serveren (siste 200 enheter).\r
\r
server-activity-empty = Ingen aktivitet registrert ennå.\r
\r
server-activity-col-time = Tid\r
\r
server-activity-col-event = Hendelse\r
\r
server-activity-col-detail = Detaljer\r
\r
server-activity-refresh = Oppdater\r
\r
server-activity-started = Serveren startet\r
\r
server-activity-stopped = Serveren stoppet\r
\r
server-activity-killed = Server tvangsavsluttet\r
\r
server-activity-orphan_cleaned = Orfan rengjort\r
\r
server-activity-command = Kommando sendt\r
\r
server-activity-snapshot_created = Øyeblikkbilde opprettet\r
\r
server-activity-snapshot_restored = Øyeblikksbilde gjenopprettet\r
\r
server-activity-file_modified = Fil endret\r
\r
server-activity-file_uploaded = Fil lastet opp\r
\r
server-activity-schedule_executed = Tidsplan utført\r
\r
server-activity-schedule_failed = Tidsplan mislyktes\r
\r
server-activity-renamed = Serveren har endret navn\r
\r
server-activity-eula = EULA innstilling endret\r
\r
about-link-tangled = Tangled speil (skrivebeskyttet)\r
\r
about-credits-emoji = Emoji kunstverk: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) og Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Auto-nedlasting Java...\r
\r
java-download-vendor = Leverandør\r
\r
java-download-image-type = Pakketype\r
\r
nav-home = Hjem\r
\r
page-home-title = Hjem\r
\r
page-home-subtitle = Biblioteket ditt i et øyeblikk\r
\r
home-eyebrow = TwilightMC Launcher\r
\r
home-welcome = Velkommen tilbake, { $name}\r
\r
home-welcome-guest = Velkommen til TwilightMC\r
\r
home-resume-hint = Din siste økt: { $name}\r
\r
home-resume-empty = Velg en forekomst for å begynne å spille\r
\r
home-resume-title = Start den sist spilte forekomsten\r
\r
home-resume = Gjenoppta sist spilte\r
\r
home-recent = Hopp tilbake\r
\r
home-open-library = Åpne library\r
\r
home-play = Spill\r
\r
home-open = Åpne\r
\r
home-open-title = Åpne Instansmappen\r
\r
home-never-played = Aldri spilt\r
\r
home-playtime-minutes = { $count } min spilte\r
\r
home-playtime-hours = { $count } h spilt\r
\r
home-no-recent = Ingen nylig spilte instanser ennå. Legg til en fra biblioteket for å starte.\r
\r
home-discover = Oppdag på modenhet\r
\r
home-discover-desc = Trendende samfunnsprosjekter, hentet etter etterspørsel. Ingen annonser, ingen sponsorer.\r
\r
home-filter-mods = Modifikasjoner\r
\r
home-filter-modpacks = Moddpakker\r
\r
home-discover-loading = Laster prosjekter…\r
\r
home-discover-offline = Frakoblet — Modrinen ble ikke nådd.\r
\r
home-discover-empty = Ingenting trending akkurat nå.\r
\r
home-retry = Prøv igjen\r
\r
home-install = Installer\r
\r
home-installed = Installert { $name}\r
\r
home-need-instance = Opprett en forekomst først, så installer mods fra hjemmet.\r
\r
home-view-project = Vis\r
\r
home-system = System øyeblikksbilde\r
\r
home-servers-card = Servere & P2P\r
\r
home-servers-card-desc = Administrer dine servere og kilde-forbindelser\r
\r
home-cas-card = CAS lagret\r
\r
home-cas-card-desc = { $size } i den delte lenkebutikken\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Utviklermodus. Disse endepunktene eksponerer lokal startskjerm-tilstand - binder dem til localhost og krever en API-nøkkel før de blir utsatt.\r
\r
settings-dev-debug-http-plain-warning = Plain HTTP: trafikk er ikke kryptert.\r
\r
settings-dev-debug-no-auth-warning = Ingen API-nøkkel sett: hver lokal innringer stoler på.\r
\r
settings-dev-debug-http-enabled = Aktiver HTTP-feilsøkingspunktet\r
\r
settings-dev-debug-protocol-port = Port\r
\r
settings-dev-debug-http-tls = Bruk TLS\r
\r
settings-dev-debug-http-bind = Bundet til 127.0.0.1 som standard.\r
\r
settings-dev-debug-mcp-enabled = Aktiver MCP endepunkt\r
\r
settings-dev-debug-mcp-port = MCP port\r
\r
settings-dev-debug-mcp-bind = Bundet til 127.0.0.1 som standard.\r
\r
settings-dev-debug-require-key = Krev API-nøkkel\r
\r
settings-dev-debug-no-key = Ingen nøkkel generert\r
\r
settings-dev-debug-generate-key = Generer nøkkel\r
\r
settings-dev-debug-clear-key = Tøm\r
\r
settings-dev-debug-copy-key = Kopier\r
\r
settings-dev-debug-cert = Sertifikat\r
\r
settings-dev-debug-cert-pending = ikke generert ennå\r
\r
settings-dev-debug-copy-cert = Kopier sti\r
\r
settings-dev-debug-scopes = Les område\r
\r
settings-dev-debug-copy-mcp = Kopier MCP-konfigurasjon\r
\r
settings-dev-debug-protocol-refresh = Oppdater\r
\r
settings-dev-debug-protocol-export = Eksporter sporing\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Ingen feilsøkingshendelser fanget ennå.\r
\r
settings-dev-debug-key-generated = API-nøkkel generert.\r
\r
settings-dev-debug-copied = Kopiert til utklippstavlen.\r
\r
## Packs\r
\r
packs-delete-title = Fjern { $name}\r
\r
wizard-modrinth-packs = Moduler Moddpakker\r
\r
wizard-modrinth-search = Søk i modulpakker…\r
\r
wizard-technic-packs = Tekniske modpakker\r
\r
wizard-technic-search = Søk i modpacks…\r
\r
wizard-atlauncher-packs = ATLauncher modpakker\r
\r
wizard-atlauncher-search = Søk ATLauncher modpacks…\r
\r
wizard-atlauncher-loading = Laster ATLauncher modpacks…\r
\r
wizard-atlauncher-empty = Ingen ATLauncher modpacks samsvarer med dette søket.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Mate beistet\r
\r
wizard-ftb-import-only = FTB-pakningene er kun import. Last ned pakken med FTB-appen eller fra feed-the-beast. om, så importer arkivet her. TwilightMC bruker ikke FTB API-nøkkel.\r
\r
wizard-ftb-import-action = Importer en FTB-pakke\r
\r
wizard-pack-version = Versjon\r
\r
wizard-pack-install = Installer\r
\r
wizard-pack-installing = Installerer…\r
\r
settings-services-pastebin = Service for Pastebin\r
\r
settings-services-pastebin-desc = Valgfri logg / krasj opplasting og deling. Type, base URL og token er allerede overstatt; tom base-url bruker tjenestens standard.\r
\r
settings-pastebin-type = Lim inn tjeneste type\r
\r
settings-pastebin-base-url = Standard URL\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = valgfritt\r
\r
settings-services-servers = Tjeneste servere\r
\r
settings-metadata-server = Metadata server\r
\r
settings-metadata-server-desc = Egendefinert Meta v1 base URL; tom = standard Mojang/Prism/Freesm feilet over kjetting.\r
\r
settings-assets-server = Tjener for innhold\r
\r
settings-fml-libraries-server = Eldre FML Bibliotek Server\r
\r
settings-fml-libraries-server-desc = Egendefinert tidligere alderalderalder/FML bibliotekets base-URL (Minecraft 1.5.2 og tidligere); tom = standard.\r
\r
settings-user-agent = Bruker Agent\r
\r
settings-use-default = Bruk standard\r
\r
settings-services-api-keys = API nøkler\r
\r
settings-msa-client-id = Microsoft Authentication (MSA Client ID)\r
\r
settings-msa-client-id-desc = Tilpasset overstyring; blank = innebygd standard.\r
\r
settings-modrinth-token = Modrinth (odrinth Token)\r
\r
settings-modrinth-token-placeholder = valgfri personlig token\r
\r
settings-modrinth-token-desc = Valgfri personlig token som er knyttet til autorisasjon når du konfigurerer; tom = keyless. Aldri vist igjen etter lagring.\r
\r
settings-technic-key = Teknikk (Teknisk API / Plattformnøkkel)\r
\r
settings-technic-api-base = Technic API base URL\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Tjenester lagret.\r
\r
wizard-curseforge-packs = CurseForge modpakker\r
\r
wizard-curseforge-search = Søk CurseForge modpacks…\r
\r
wizard-curseforge-keyless = CurseForge trenger en API-nøkkel og aktivert integrasjon. Konfigurer den i Innstillinger -> Tjenester -> API-nøkler -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Åpne i nettleser for å laste ned manuelt\r
\r
worlds-browse-curseforge = Bla gjennom CurseForge verdener\r
\r
worlds-curseforge-title = CurseForge verdener\r
\r
worlds-curseforge-notice = CurseForge-verdener trenger CurseForge aktivert + en API-nøkkel. Hvis en verden er blokkert for distribusjon, åpne den i nettleseren din og importere manuelt.\r
\r
worlds-curseforge-install = Installer\r
\r
worlds-curseforge-blocked = Blokkert for distribusjon\r
\r
worlds-curseforge-installed = CurseForge verden installert.\r
\r
settings-pastebin-type-custom = Egendefinert\r
\r
platform-custom = Egendefinert\r
\r
platform-import = Importer\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = CurseForge\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modulering\r
\r
platform-technic = Teknikk\r
\r
loader-none = Ingen\r
\r
loader-neoforge = ¶Forge\r
\r
loader-forge = Smi\r
\r
loader-fabric = Tekstil\r
\r
loader-quilt = Slukt\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Rensommet\r
\r
loader-legacy-fabric = Eldre stiltak\r
\r
loader-horizon = Horisont (ledd)\r
\r
browse-search-worlds-curseforge = Søk i CurseForge verdener.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Kun nedlastbare\r
\r
browse-worlds-no-downloadable = Ingen nedlastbare verdener stemmer overens med dette filteret.\r
\r
browse-worlds-searching = Søker CurseForge.\r
\r
browse-worlds-files-loading = Laster inn verdensfiler.\r
\r
browse-worlds-select = Velg en verden du vil inspisere den.\r
\r
browse-worlds-files-empty = Ingen filer oppført for denne verdenen.\r
\r
browse-worlds-file-version = Verden fil\r
\r
browse-worlds-download-install = Last ned og installer verden\r
\r
browse-worlds-installing = Installerer verden.\r
\r
browse-worlds-blocked-fallback = Denne verdenen er blokkert for distribusjon. Åpne CurseForge-siden i nettleseren din for å laste ned manuelt.\r
\r
browse-worlds-open-page = Åpne CurseForge side\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Blokkert for distribusjon\r
\r
download-stage-downloading = Laster ned\r
\r
download-stage-installing = Installerer\r
\r
download-stage-resolving = Løser\r
\r
download-stage-extracting = Ekstraksjon\r
\r
edit-components-loader-version = Loader versjon: { $version}\r
\r
edit-components-loader-latest = siste stabile\r
\r
edit-loader-title = Endre mod laster\r
\r
edit-loader-desc = Oppdaterer denne instansens metadata. Last ned artifakter ved oppstart; ingen filer kopieres nå.\r
\r
edit-loader-horizon-note = Horisont er en innebygd rustmotor og kan ikke slås herfra.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Lasterversjon (tom = siste stabil)\r
\r
edit-loader-save = Bruk lastebil\r
\r
edit-loader-saving = Bruke\r
\r
edit-loader-saved = Mod Laster.\r
\r
edit-vanilla-title = Ingen mod loader installert\r
\r
edit-vanilla-desc = Vanilla og Horisontinstanser kan ikke kjøre modifikasjoner. Installer Fabric, Quilt, Forge, 3A Forge eller en annen støttet loader i versjonskomponenter, kom så tilbake for å legge til modifikasjoner.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Installer en mod loader før du laster ned mods.\r
\r
edit-show-incompatible = Vis inkompatibel\r
\r
edit-sort-enabled = Aktivert\r
\r
edit-sort-name = Navn\r
\r
edit-sort-version = Versjon\r
\r
edit-sort-size = Størrelse\r
\r
edit-sort-modified = Endret\r
\r
edit-mods-no-match = Ingen installerte modder samsvarer med dette filteret.\r
\r
edit-mod-actions = Handlinger\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Aktivert\r
\r
edit-mod-disabled = Deaktivert\r
\r
edit-mod-description-empty = Denne modens metadata har ingen beskrivelse.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Fil\r
\r
edit-mod-incompatible-badge = Inkompatibel\r
\r
edit-mod-incompatible-version = Denne modden er ikke bygget for Minecraft { $version}.\r
\r
edit-select-mod-hint = Velg en mod til å inspisere dens metadata og endre, deaktiver eller slette den.\r
\r
edit-view-configs = Vis konfigurasjoner\r
\r
edit-view-configs-title = Åpner instansen config mappen\r
\r
mod-show-incompatible = Vis inkompatibel\r
\r
mod-incompatible = Inkompatibel\r
\r
mod-incompatible-title = Inkompatibel versjon\r
\r
mod-incompatible-confirm = Denne versjonen samsvarer ikke med instansens Minecraft-versjon eller -laster. Installer den likevel?\r
\r
mod-install-anyway = Installer uansett\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Noen mods kunne ikke lastes ned automatisk\r
\r
curse-blocked-explain = Disse CurseForge mods er blokkert for tredjeparts distribusjon, eller kunne ikke behandles. Last dem ned i nettleseren, deretter TwilightMC installerer tilsvarende skrivere til minecraft/mods automatisk.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Åpne\r
\r
curse-blocked-open-all = Åpne alle sider\r
\r
curse-blocked-downloads-watcher = Ser på din Nedlastings mappe for matchende .jar-filer\r
\r
curse-blocked-watching = Ser på nedlastinger\r
\r
curse-blocked-installed = Installert\r
\r
curse-blocked-still-missing = Mangler fortsatt\r
\r
curse-blocked-exact-url = Exact nedlastings-URL\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Sikkerhetsdata etter modulgrad\r
\r
modgrade-view-page = Vis på modul\r
\r
modgrade-confirmed-malware = Bekreftet skadelig programvare\r
\r
modgrade-warning = Advarsel for sikkerhet\r
\r
modgrade-blocked-download = Nedlastingen blokkert: skadelig programvare bekreftet på denne plattformen\r
\r
modgrade-not-checked = Ikke merket\r
\r
modgrade-offline = Frakoblet: bruker bufrede sikkerhetsdata\r
\r
modgrade-feed-enabled = Modgraving av malwarefeed (frakoblet, null-telemetri)\r
\r
modgrade-live-lookup-enabled = Modgrade live prosjektoppslag (opt-in)\r
\r
modgrade-settings-section = Modgrad sikkerhet\r
\r
settings-instances-source = kilde for instansmappen\r
\r
settings-instances-source-twilightmc = Skumring katalog\r
\r
settings-instances-source-prism = Prisme / MultiMC katalog\r
\r
settings-instances-source-freesm = Fransk katalog\r
\r
settings-instances-source-auto = Automatisk (foretrukket Prism/Freesm)\r
\r
dialog-export-mrpack = Eksporter modulpakke\r
\r
filter-mrpack = Modrinth pack (.mrpack)\r
\r
edit-export-mrpack = Eksporter .mrpack\r
\r
settings-unlocked-secrets = Opplåste hemmeligheter\r
\r
settings-unlocked-secrets-desc = Hemmelig temaer du har oppdaget.\r
\r
settings-secret-theme = Hemmelig tema\r
\r
easter-egg-unlocked = Hemmelig tema låst opp: { $name}\r
\r
badapple-title = Dårlig app!!\r
\r
badapple-play = Spill\r
\r
badapple-pause = pause\r
\r
badapple-reset = Reset\r
\r
badapple-close = Lukk\r
\r
badapple-canvas-label = Dårlig Apple silhouette animasjon\r
\r
badapple-note = En monokrom-silhouette avgift. Ingen lyd er inkludert.\r
\r
theme-preset-christmas-dark = Jule mørk\r
\r
theme-preset-christmas-light = Julelys\r
\r
settings-seasonal-theme = Sesongtema (Auto Christmas i desember)\r
\r
settings-seasonal-theme-desc = Bytte automatisk til Jule Mørkt eller Lys i desember.\r
\r
settings-seasonal-enabled = Sesongtemaet er aktivert.\r
\r
settings-seasonal-disabled = Sesongtema er deaktivert.\r
\r
settings-december-banner = Det er desember – prøv å spise mørkt / lyset?\r
\r
settings-december-apply = Bruk juletema\r
\r
settings-december-dismiss = Avvis\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Laster komponenter.\r
\r
vc-filter-placeholder = Filtrere komponenter.\r
\r
vc-col-name = Navn\r
\r
vc-col-version = Versjon\r
\r
vc-col-type = Type:\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Middels tilordninger\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Egendefinert\r
\r
vc-badge-custom = Egendefinert\r
\r
vc-badge-disabled = Deaktivert\r
\r
vc-toggle-enabled = Veksle aktivert\r
\r
vc-saved = Komponent lagret.\r
\r
vc-removed = Komponent fjernet.\r
\r
vc-customized = Komponent tilpasset på et lokalt plaster.\r
\r
vc-reverted = Lokalt depotplaster tilbakestilt.\r
\r
vc-version-changed = Versjonssett til { $version}.\r
\r
vc-patch-saved = Oppdateringen lagret.\r
\r
vc-added = Komponent lagt til.\r
\r
vc-jarmod-added = Jar mod lagt til.\r
\r
vc-install-loader = Installer laster...\r
\r
vc-change-version = Endre versjon...\r
\r
vc-move-up = Flytt opp\r
\r
vc-move-down = Flytt ned\r
\r
vc-remove = Fjern\r
\r
vc-customize = Tilpass\r
\r
vc-revert = Tilbakestill\r
\r
vc-edit-json = Rediger JSON...\r
\r
vc-add-empty = Legg til tom...\r
\r
vc-add-jarmod = Legg til i Minecraft.jar...\r
\r
vc-download-all = Last ned alle\r
\r
vc-reload = Reload\r
\r
vc-apply = Bruk\r
\r
vc-add = Legg til\r
\r
vc-loader-installed = Lader installert.\r
\r
vc-loader-note = Samsvarende mellomliggende mappinger og LWJGL blir lagt til automatisk ved behov.\r
\r
vc-mapping-version = Intermediarversjon (tom = match Minecraft)\r
\r
vc-mapping-version-hint = match Minecraft\r
\r
vc-change-version-title = Endre versjon: { $name}\r
\r
vc-version-search = Søk versjoner.\r
\r
vc-version-manual = Eller skriv inn en versjon manuelt.\r
\r
vc-no-versions = Ingen versjoner funnet.\r
\r
vc-type-release = Utgivelse\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Gammel beta\r
\r
vc-type-old-alpha = Gammel Alpha\r
\r
vc-recommended = anbefalt\r
\r
vc-detail-kind = Vennlig\r
\r
vc-detail-local-patch = Lokal patch\r
\r
vc-detail-requires = Krever\r
\r
vc-edit-json-hint = Redigering av lokale patcher/<uid>.json overstyring. UID kan ikke endres.\r
\r
vc-empty-name = Komponent navn\r
\r
vc-download-all-done = Hentet { $count } komponenter.\r
\r
vc-detail-provenance = Provenance\r
\r
vc-provenance-upstream = Oppstrøms meta\r
\r
vc-detail-conflicts = Konflikter\r
\r
common-copied = Kopiert\r
\r
server-copy-failed = Kunne ikke kopiere\r
\r
server-state-crashed = Krasjet\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Programvare\r
\r
server-tab-plugins = Utvidelser\r
\r
server-address = Server adresse\r
\r
server-backups-open = Åpne\r
\r
server-snapshots-note = Notat\r
\r
server-snapshots-meta = Versjon / filer\r
\r
server-snapshots-created = Øyeblikksbilde opprettet.\r
\r
server-software-desc = Switch, upgrade, downgrade, eller re-installer server programvare og versjon av Minecraft. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, og \`eula.txt\` bevares.\r
\r
server-software-current = Nåværende\r
\r
server-software-label = Server programvare\r
\r
server-software-version = Minecraft versjon\r
\r
server-software-loader-version = Loader versjon (valgfritt)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` blir bevarte med; stealtekunstneren blir løst.\r
\r
server-software-blocked-running = Stopp serveren før du endrer programvare.\r
\r
server-software-applying = Bruke\r
\r
server-software-apply = Bruk programvare\r
\r
server-software-updated = Serverprogramvare oppdatert.\r
\r
server-plugins-desc = Behandle \`.jar\`s in \`plugins/\` (Paper/Purpur/Velocity) eller \`mods/\` (Fabric/Forge/NeoForge); enable/disable (\`.jar.disabled\`), upload, delete, og 1-klikk install from Modrinth. Modgrade safety checked.\r
\r
server-plugins-add-local = Last opp .jarkode\r
\r
server-plugins-empty = Ingen plugins/mods installert\r
\r
server-plugins-added = Utvidelse lagt til.\r
\r
server-plugins-installed = Utvidelse installert.\r
\r
server-plugins-delete-confirm = Slette { $name}?\r
\r
server-plugins-enable = Aktiver\r
\r
server-plugins-disable = Deaktiver\r
\r
server-plugins-search-placeholder = Søk modrth plugins / mods...\r
\r
server-plugins-no-results = Ingen resultater.\r
\r
server-plugins-install = Installer\r
\r
server-stop = Stopp\r
\r
security-passed = Sikkert / Bestått\r
\r
security-warning = Advarsel\r
\r
security-confirmed-malware = Bekreftet Malware\r
\r
security-unverified = Ubekreftet / Tømt\r
\r
security-not-checked = Ikke merket\r
\r
security-scan-safety = Skann sikkerhet\r
\r
security-scan-plugins-safety = Scan Plugins Safety\r
\r
security-scanning = Skanner.\r
\r
security-scanned = Sikkerhetsskanning fullført.\r
\r
security-scan-failed = Skanning mislyktes.\r
\r
security-attribution = Sikkerhetsdata etter modenhet.\r
\r
security-section = Skanning av sikker og skadelig programvare\r
\r
security-offline-note = Frakoblet malware.json mating bruker null per mod telemetri; live bare spørringer offentlig modrinth/CurseForge IDer eller valgte fil hashes når aktivert.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Modrinth hash verifisering (version_file SHA-1)\r
\r
security-block-malware = Bekreftet malware kan ikke lastes ned.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & minne\r
\r
inst-settings-tab-window = Vindu og konsoll\r
\r
inst-settings-tab-env = Miljø & Kommandoer\r
\r
inst-settings-tab-notes = Notater\r
\r
inst-settings-override = Overstyr Globale innstillinger\r
\r
inst-settings-reset = Tilbakestill til global standard\r
\r
inst-settings-save = Lagre innstillinger\r
\r
inst-settings-saved = Innstillinger for forekomst lagret.\r
\r
inst-settings-reset-done = Instansoverstyringer tilbakestilles til global standard.\r
\r
inst-settings-loading = Henter innstillinger for forekomst...\r
\r
inst-settings-save-failed = Kunne ikke lagre installasjonsinnstillinger.\r
\r
inst-settings-using-global = Bruker globale startskjerminnstillinger.\r
\r
inst-settings-java-title = installering av Java\r
\r
inst-settings-java-select = Utdekket Java kjøretid\r
\r
inst-settings-java-auto = Auto-oppdagelse / Global standard\r
\r
inst-settings-java-path = Egendefinert Java kjørbar\r
\r
inst-settings-java-path-placeholder = Bane til javaw / kjørbar kjørbar innstilling\r
\r
inst-settings-java-browse = Utforsk...\r
\r
inst-settings-java-skip-compat = Hopp over Java-kompatibilitetskontroll\r
\r
inst-settings-memory-title = Minne & Garbage Samler\r
\r
inst-settings-memory-min = Minimum minne (MiB)\r
\r
inst-settings-memory-max = Maksimum minne (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Standard\r
\r
inst-settings-gc-auto = Automatisk\r
\r
inst-settings-gc-zgc = Generational ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = Aikar G1GC\r
\r
inst-settings-gc-custom = Egendefinert\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Argumentets applikasjon\r
\r
inst-settings-jvm-mode-replace = Erstatt globale JVM-argumenter\r
\r
inst-settings-jvm-mode-append = Tilføy globale JVM args\r
\r
inst-settings-jvm-args-placeholder = f.eks -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvaliderte Minecraftsertifikater=true\r
\r
inst-settings-window-title = Spill Vindu\r
\r
inst-settings-window-maximized = Start Maksimert / fullskjerm\r
\r
inst-settings-window-width = Bredde på vindu (px)\r
\r
inst-settings-window-height = Vindushøyde (px)\r
\r
inst-settings-console-title = Konsoll og konto\r
\r
inst-settings-console-inherit = Arv global\r
\r
inst-settings-console-yes = Ja\r
\r
inst-settings-console-no = Nei\r
\r
inst-settings-show-console = Vis konsollen mens du kjører\r
\r
inst-settings-auto-close-console = Auto-lukking konsoll når spillet exits reng\r
\r
inst-settings-account-label = Foretrukket konto\r
\r
inst-settings-account-global = Bruk aktiv global konto\r
\r
inst-settings-env-title = Miljøvariabler\r
\r
inst-settings-env-desc = Egendefinerte miljøvariabler gikk over til barneprosessen for Minecraft.\r
\r
inst-settings-env-key = Variabelens navn\r
\r
inst-settings-env-value = Verdi\r
\r
inst-settings-env-add = Legg til variabel\r
\r
inst-settings-env-empty = Ingen per-instans miljø variabler definert.\r
\r
inst-settings-commands-title = Start Kommandoer & Hooks\r
\r
inst-settings-commands-warning = Sikkerhetsnotat: Wrapper, pre-launch, og etter-avslutningskommandoer utføres direkte med dine lokale brukerprivilegier. Bare angi kommandoer du stoler på.\r
\r
inst-settings-wrapper-cmd = Wrapper kommando\r
\r
inst-settings-wrapper-placeholder = f.eks spillemoderun eller mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Forhåndsstart kommando\r
\r
inst-settings-prelaunch-placeholder = Kjører før Minecraft starter (utenfor null avslutningsaborter)\r
\r
inst-settings-postexit-cmd = Etteravslutt kommando\r
\r
inst-settings-postexit-placeholder = Kjører etter Minecraft-utgang\r
\r
inst-settings-commands-vars-hint = Tilgjengelige variabler: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Notater om forekomst\r
\r
inst-settings-notes-desc = Personlige notater, påminnelser om modpakken, eller serveradresser for denne forekomsten.\r
\r
inst-settings-notes-placeholder = Skriv notater for denne instansen...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Automatisk optimaliser og utvunnet etter installasjoner\r
\r
cas-auto-deduplicate-desc = Kjører ikke-blokkerende bakgrunnsdedupasjon av modus/, Glencepacks/og shaderpacks/ i den globale CAS-butikken når null-kopier kobling er aktivert.\r
\r
security-partly-checked = Delvis sjekket\r
\r
security-modgrade-lookup = Modgrad oppslag\r
\r
security-modgrade-lookup-title = Kjør Modgrade-prosjekt oppslag API check\r
\r
security-modgrade-looking-up = Ser etter opp...\r
\r
security-modgrade-lookup-done = Mododekart komplett ({ $count } element(er) krysset).\r
\r
security-modgrade-lookup-failed = Modgrad oppslag mislyktes.\r
\r
security-modgrade-view-page = Vis på modul\r
`;export{e as default};
