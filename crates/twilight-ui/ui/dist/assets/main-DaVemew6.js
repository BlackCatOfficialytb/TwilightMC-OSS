const e=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Annuller\r
\r
common-save = Gem\r
\r
common-close = Luk\r
\r
common-open = Åbn\r
\r
common-reset = Reset\r
\r
common-restore = Gendan\r
\r
common-delete = Slet\r
\r
common-clear = Ryd\r
\r
common-copy = Kopiér\r
\r
common-rename = Omdøb\r
\r
common-back = Tilbage\r
\r
common-next = Næste\r
\r
common-add = Tilføj\r
\r
common-retry = Forsøg igen\r
\r
common-refresh = Opdater\r
\r
common-loading = Indlæser…\r
\r
common-unknown = ukendt\r
\r
common-none = ingen\r
\r
common-on = til\r
\r
common-off = fra\r
\r
common-active = Aktiv\r
\r
common-default = standard\r
\r
common-custom = brugerdefineret\r
\r
common-ok = Ok\r
\r
backend-unavailable = Tauri backend utilgængelig i denne forhåndsvisning.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Advarsel\r
\r
alert-cancel = Annuller\r
\r
alert-ok = Ok\r
\r
toast-dismiss = Klik for at afvise\r
\r
toast-region-label = Notifikationer\r
\r
toast-logs-copied = Logfiler kopieret til udklipsholder.\r
\r
toast-copy-failed = Kopiering mislykkedes: { $error}\r
\r
toast-launch-failed = Start mislykkedes: { $error}\r
\r
toast-renamed = Omdøbt til { $name}.\r
\r
toast-rename-failed = Omdøbning mislykkedes: { $error}\r
\r
toast-exported-twpack = Eksporteret { $name } som .twpack.\r
\r
toast-export-failed = Eksport mislykkedes: { $error}\r
\r
toast-shortcut-created = Genvej oprettet: { $path}\r
\r
toast-shortcut-failed = Genvej mislykkedes: { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Tilfælde\r
\r
nav-servers = Servere & P2P\r
\r
nav-downloads = Downloads\r
\r
nav-settings = Indstillinger\r
\r
nav-accounts = Konti\r
\r
nav-add-instance = Tilføj Instans\r
\r
nav-manage-accounts = Administrer konti\r
\r
nav-manage-signin = håndtér & log ind\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Sammenfold sidepanel\r
\r
nav-back-instances-title = Tilbage til instansbiblioteket\r
\r
mode-launcher = Start\r
\r
mode-client = Klient\r
\r
status-ready = Klar\r
\r
status-launching = Kører { $name }…\r
\r
status-launching-server = Kører { $name } → { $server }…\r
\r
status-launching-world = Kører { $name } → verden "{ $world }"…\r
\r
status-launch-failed = Start mislykkedes\r
\r
status-modpack-installed = Modpack installeret.\r
\r
status-instance-trash = Instans flyttet til papirkurven.\r
\r
status-instance-deleted = Instans slettet.\r
\r
status-moved-group = Flyttet { $name } til { $group}.\r
\r
status-ungrouped = { $name } er ugrupperet.\r
\r
status-copied = Kopieret { $name}.\r
\r
status-copy-failed = Kopiering mislykkedes: { $error}\r
\r
status-renamed = Omdøbt { $name } til { $newName}.\r
\r
status-exported = Eksporteret til { $path}.\r
\r
status-packing = Pakning med 7z…\r
\r
status-shortcut-created = Genvej oprettet: { $path}\r
\r
status-instance-created = Instance { $name } oprettet.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Filvælger ikke tilgængelig i denne bygning.\r
\r
status-java-saved = Java indstillinger gemt.\r
\r
status-folders-updated = Mapper opdateret.\r
\r
status-staging-cleaned = Trinvis renset.\r
\r
page-instances-title = Tilfælde\r
\r
page-instances-subtitle = Dit bibliotek — åbn guiden eller slip en pakke.\r
\r
page-servers-title = Servere & P2P\r
\r
page-servers-subtitle = Opret og kør lokale servere med Minekube Connect tunnel.\r
\r
page-downloads-title = Downloads\r
\r
page-downloads-subtitle = Direkte downloads lander i en senere milepæl.\r
\r
header-back-instances = Tilbage til forekomster\r
\r
action-add-instance = Tilføj Instans\r
\r
action-instance-folder = Mappe Til Instans\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Indstillinger\r
\r
filter-instances = Filtrer instanser…\r
\r
console-title = Konsol Skuffe (Real-time logs)\r
\r
console-running = kører\r
\r
console-clear = Ryd\r
\r
console-copy = Kopiér\r
\r
console-kill = Dræb\r
\r
console-hide = Skjul\r
\r
console-collapse = Skjul konsollen\r
\r
console-expand = Udvid konsol\r
\r
console-collapse-short = Sammenfold\r
\r
console-kill-title = Dræb spilprocessen\r
\r
console-empty = Spiloutput vises her, når du starter.\r
\r
console-kill-requested = dræbe anmodet\r
\r
console-exit-code = Launcher opdagede at processen var afsluttet, med exit-kode { $code }, eller 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Tilfælde\r
\r
grid-no-match = Ingen instanser matcher "{ $query}".\r
\r
grid-empty-title = Ingen instanser endnu\r
\r
grid-empty-body = Opret en fra en version liste, eller slip en .mrpack / .twpack i guiden.\r
\r
grid-add = Tilføj Instans\r
\r
instance-never-played = Afspilles aldrig\r
\r
instance-menu = Menu\r
\r
instance-play = Afspil\r
\r
instance-edit = Rediger Instans\r
\r
instance-open-folder = Åbn Mappe\r
\r
instance-view-logs = Vis Logs\r
\r
instance-delete = Slet\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, sidst spillet på { $date }, samlet spillet for { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } installeret\r
\r
instance-name = Navn på Instans\r
\r
## Instance context panel\r
\r
ctx-aria = Valgte instansdetaljer\r
\r
ctx-close-title = Luk panel (Esc)\r
\r
ctx-close-aria = Ryd udvælgelsen og luk instanspanelet\r
\r
ctx-change-icon-title = Skift instans ikon\r
\r
ctx-change-icon-aria = Ændre ikonet for denne instans\r
\r
ctx-rename-title = Omdøb instans\r
\r
ctx-rename-aria = Omdøb instans\r
\r
ctx-group = Gruppe\r
\r
ctx-launch-title = Start { $name}\r
\r
ctx-launch-running = Et spil kører allerede\r
\r
ctx-kill-title = Stop det kørende spil\r
\r
ctx-change-group-title = Flyt denne instans til en anden gruppe\r
\r
ctx-group-none = Ingen gruppe\r
\r
ctx-new-group = Ny gruppe…\r
\r
ctx-add-group = Tilføj\r
\r
ctx-folder-title = Åbner instansmappen\r
\r
ctx-folder-unknown = Ukendt lagerplads\r
\r
ctx-export-zip-title = Eksporter denne instans som en .zip\r
\r
ctx-export-twpack-title = Eksporter denne instans som komprimeret .twpack (7z)\r
\r
ctx-copy-title = Klon denne instans\r
\r
ctx-shortcut-title = Opret en genvej til skrivebordet, der starter denne instans\r
\r
action-launch = Start\r
\r
action-kill = Dræb\r
\r
action-edit = Rediger\r
\r
action-change-group = Skift Gruppe\r
\r
action-folder = Mappe\r
\r
action-export = Eksporter\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Kopiér\r
\r
action-delete = Slet\r
\r
action-shortcut = Opret Genvej\r
\r
action-rename = Omdøb\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [one] { $hours } time\r
       *[other] { $hours } timer\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [one] { $minutes } minut\r
       *[other] { $minutes } minutter\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } sekund\r
       *[other] { $seconds } sekunder\r
    }\r
\r
## Client mode\r
\r
client-no-account = Ingen konto valgt\r
\r
client-no-account-body = Vælg eller opret en konto for at se dit tegn her.\r
\r
client-open-accounts = Åbn kontoadministrator\r
\r
client-skin-title = Ombyt huden PNG\r
\r
client-cape-title = Byt kappen PNG\r
\r
client-reset-title = Tilbage til standardudseendet\r
\r
client-skin = Skin…\r
\r
client-cape = Kap…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Hurtig start\r
\r
client-no-instances = Ingen instanser endnu\r
\r
client-console-title = Åbn konsollens skuffe\r
\r
client-console = Konsol\r
\r
client-launch = LAUNCH SPIL\r
\r
client-game-running = SPILLEN…\r
\r
client-no-instance = ingen instans valgt\r
\r
client-my-servers = Mine servere\r
\r
client-servers-note = kun du bestemmer hvad liv her\r
\r
client-join = Deltag\r
\r
client-join-title = Tilmeld dig { $address } med { $instance}\r
\r
client-remove-pin = Fjern fra mine servere\r
\r
client-no-pins = Endnu ingen fastgjorte servere — tilføj en nedenfor.\r
\r
client-pin-name = Navn\r
\r
client-pin-address = vært.or.ip[:port]\r
\r
client-pin = Fastgør\r
\r
client-pin-invalid = Adresse skal være et værtsnavn (valgfrit vært:port).\r
\r
accounts-overview = Oversigt\r
\r
accounts-add = Tilføj Konto\r
\r
accounts-saved = Gemte Konti\r
\r
accounts-sections-aria = Konti sektioner\r
\r
accounts-overview-title = Konto oversigt\r
\r
accounts-overview-desc = Karakteren starter brug, med hatten/jakken ydre lag inkluderet.\r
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
accounts-renewable = Vedvarende token\r
\r
accounts-skin-default = standard (Steve/Alex)\r
\r
accounts-skin-custom = brugerdefineret skin\r
\r
accounts-cape-custom = tilpasset kappe\r
\r
accounts-none = ingen\r
\r
accounts-token-yes = ja — lydløs opdatering tilgængelig\r
\r
accounts-token-no = nej\r
\r
accounts-empty-title = Endnu ingen konti\r
\r
accounts-empty-body = Tilføj en offline-profil, log ind med Ely.by eller Microsoft, eller punkt på en brugerdefineret Yggdrasil server - alt bor i afsnittet Tilføj konto.\r
\r
accounts-add-one = Tilføj en konto\r
\r
accounts-add-title = Tilføj konto\r
\r
accounts-add-desc = Offline profiler, Ely.by (browser eller enhedskode), Microsoft og brugerdefinerede Yggdrasil servere.\r
\r
accounts-saved-title = Gemte konti\r
\r
accounts-saved-desc = Sæt den aktive profil, forny tokens lydløs, redigere skind - eller fjerne konti.\r
\r
account-type-offline = Offline\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Skin & kappe\r
\r
account-refresh-title = Forny denne kontos token lydløst\r
\r
account-refreshing = Opdaterer…\r
\r
account-refresh = Genopfrisk token\r
\r
account-set-active = Sæt aktiv\r
\r
account-remove = Fjern\r
\r
accounts-remove-confirm-title = Fjern { $name}?\r
\r
accounts-remove-confirm = Denne konto og dens gemte huddata vil blive fjernet fra launcher. Du kan tilføje den igen senere.\r
\r
accounts-removed = Konto fjernet\r
\r
account-no-accounts = Endnu ingen konti — tilføj en ovenfor.\r
\r
account-skin-label = Hud:\r
\r
account-cape-label = Klip:\r
\r
account-editor-save = Gem\r
\r
account-editor-clear = Ryd\r
\r
choose-skin = Vælg et skin PNG\r
\r
choose-cape = Vælg en kappe PNG\r
\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = Offline\r
\r
signin-tab-elyby = Ely.by\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Tilpasset\r
\r
signin-offline-placeholder = Offline brugernavn (3-16 bogstaver, cifre, _)\r
\r
signin-offline-uuid = JVM UUID v3 forhåndsvisning:\r
\r
signin-offline-note = Ingen adgangskode, ingen validering — spillet kører som dette brugernavn med et deterministisk offline UUID.\r
\r
signin-add = Tilføj\r
\r
signin-ms = Log ind med Microsoft\r
\r
signin-ms-note = En enhedskode åbner log-in på microsoft.com/link - ingen adgangskode kommer nogensinde ind i launcher.\r
\r
signin-requesting = Anmoder om en enhedskode…\r
\r
signin-enter-code = Indtast denne kode på\r
\r
signin-device-code = Enheds kode\r
\r
signin-copied = Kopieret\r
\r
signin-copy-code = Kopier kode\r
\r
signin-restart = Genstart\r
\r
signin-waiting = Venter på at du er færdig med at logge på…\r
\r
signin-signed-in = Logget ind - konto gemt.\r
\r
signin-ely-done = Logget ind - Ely.by kontoen er gemt og aktiv.\r
\r
signin-another = Log ind på en anden konto\r
\r
signin-ely-title = Log ind med Ely.by\r
\r
signin-ely-browser = Log ind med browser (anbefalet)\r
\r
signin-ely-waiting = Venter på browseren…\r
\r
signin-ely-browser-note = Åbner account.ely.by i din browser og returnerer automatisk - ingen adgangskode nogensinde kommer ind i launcher.\r
\r
signin-ely-device = Brug en enhedskode i stedet\r
\r
signin-ely-open = Åbn side\r
\r
signin-ely-classic = Klassisk login (fallback) — brugernavn og adgangskode\r
\r
signin-ely-classic-note = Din hud, kappe og UUID kommer direkte fra Ely.by. Åbner injicere SHA-256 verificeret authlib-injektor agent rettet mod authserver.ely.by - ingen URL til at konfigurere.\r
\r
signin-username-email = Ely.by brugernavn eller e-mail\r
\r
signin-password = Adgangskode\r
\r
signin-signing-in = Logger på…\r
\r
signin-sign-in = Log ind\r
\r
signin-custom-url = Server URL (authlib-injector)\r
\r
signin-custom-username = Brugernavn (3-16 bogstaver, cifre, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Kap PNG:\r
\r
signin-add-custom = Tilføj brugerdefineret konto\r
\r
signin-custom-note = launcheren automatisk henter SHA-256 verificeret authlib-injektor agent i <shared>/libraries/ ved den næste lancering af denne konto.\r
\r
## Settings\r
\r
settings-sections-aria = Indstillinger sektioner\r
\r
settings-back-title = Tilbage til instansbiblioteket\r
\r
settings-appearance = Udseende\r
\r
settings-java = Java & Hukommelse\r
\r
settings-horizon = Horizon Motor\r
\r
settings-storage = Mapper\r
\r
settings-api = Tjenester\r
\r
settings-accessibility = Tilgængelighed\r
\r
settings-about = Om & Opdateringer\r
\r
settings-accounts-title = Åbn siden for dedikerede konti\r
\r
settings-appearance-title = Udseende\r
\r
settings-appearance-desc = Tema tilstand og den accent, der genvinder hele launcher.\r
\r
settings-theme = Tema\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Mørk jord\r
\r
settings-light-ground = Lys jord\r
\r
settings-accent = Accent farve\r
\r
settings-icon-pack = Ikon pakke\r
\r
settings-icon-pack-desc = glyph sættet bruges på tværs af launcher. Fluent (Auto) følger temaet.\r
\r
pack-hint-fluent-auto = Freesm Fluent · følger temaet\r
\r
pack-hint-fluent = Freesm Fluent · lys blæk\r
\r
pack-hint-fluent_dark = Freesm Fluent · hvid blæk\r
\r
pack-hint-breeze_dark = Prisme · KDE Breeze mørk\r
\r
pack-hint-breeze_light = Prisme · KDE Breeze lys\r
\r
pack-hint-pe_colored = Prisme · fuldfarve PE\r
\r
pack-hint-twemoji = Emoji glyffer · det klassiske udseende\r
\r
theme-preset-twilight-dark = Twilight Mørk\r
\r
theme-preset-twilight-light = Twilight Lys\r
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
theme-preset-gruvbox-dark = Gruvbox Mørk\r
\r
theme-preset-gruvbox-light = Gruvbox Lys\r
\r
theme-preset-high-contrast = Høj Kontrast\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Fluent Lys\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Breze Mørk\r
\r
icon-pack-breeze_light = Brese Lys\r
\r
icon-pack-pe_colored = Prism PE Farvet\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Opret et brugerdefineret tema\r
\r
settings-custom-theme-desc = Byg din egen palet; den lever i denne browser og slutter sig til gitteret ovenfor.\r
\r
settings-theme-name = Tema navn\r
\r
settings-ground-type = Grundlæggende type\r
\r
settings-dark = Mørk\r
\r
settings-light = Lys\r
\r
settings-token-bg1 = Lærred\r
\r
settings-token-bg2 = Overflade\r
\r
settings-token-bg3 = Subtile\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Tekst\r
\r
settings-token-fg2 = Lydløs tekst\r
\r
settings-token-accent1 = Accent\r
\r
settings-token-accent2 = Stjerne accent\r
\r
settings-token-color-label = { $label } farve\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Klon aktivt tema\r
\r
settings-save-theme = Gem tema\r
\r
settings-import-export = Import / eksport\r
\r
settings-theme-json = Indsæt et eksporteret tema JSON her\r
\r
settings-export-draft = Eksporter udkast\r
\r
settings-import-json = Importer fra JSON\r
\r
settings-clone-title = Kopiér det aktive temas farver til generatoren\r
\r
settings-export-title = Skriver builder kladden i feltet\r
\r
settings-import-title = Gemmer JSON i feltet som en brugerdefineret tema og anvender det\r
\r
settings-custom-loaded = Indlæste det aktive temas tokens - finjustere og gemme.\r
\r
settings-theme-saved = Gemt “{ $name}”.\r
\r
settings-theme-deleted = Tema slettet.\r
\r
settings-theme-exported = Tema JSON skrevet nedenfor — kopier det at dele.\r
\r
settings-theme-expected = Forventede et temaobjekt.\r
\r
settings-theme-imported = Importeret “{ $name}”.\r
\r
settings-theme-import-failed = Import mislykkedes: { $error}\r
\r
settings-delete-theme = Slet { $name}\r
\r
settings-language = Sprog\r
\r
settings-language-desc = Vælg launcher sproget. Ændringer gælder straks.\r
\r
language-en-US = Engelsk (US)\r
\r
language-vi-VN = Tieślng Vieślät (I gang)\r
\r
settings-language-translations-title = Hjælp med at oversætte TwilightMC\r
\r
settings-language-fluent-desc = Alle strenge er Project Fluent .ftl-filer på locales/<lang>/main.ftl. Oversættelser er fællesskabsdrevne på Crowdin — manglende sprog falder tilbage til engelsk.\r
\r
settings-crowdin = Oversæt på Crowdin\r
\r
settings-java-title = Java & Hukommelse\r
\r
settings-java-desc = Hvilken JVM kører spillet, og hvor meget hukommelse det bliver.\r
\r
settings-java-runtime = Java runtime\r
\r
settings-java-auto = Auto-opdagelse (anbefales)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Brugerdefineret — { $path}\r
\r
settings-java-probing = Probing system roots…\r
\r
settings-java-none = Ingen køretider fundet.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Gennemse / Tilføj Brugerdefineret Java…\r
\r
settings-java-checking = Kontrollerer…\r
\r
settings-java-apply = Anvend\r
\r
settings-java-active = Aktiv driftstid:\r
\r
settings-java-auto-lower = auto-opdagelse\r
\r
settings-java-not-applied = (valg ikke anvendt endnu)\r
\r
settings-java-added = Tilføjet Java { $major } ({ $version})\r
\r
settings-java-applied = Anvendt. Åbner vil bruge denne runtime.\r
\r
settings-java-reverted = Omvendt til auto-opdagelse.\r
\r
settings-java-active-badge = aktiv\r
\r
settings-memory-title = Tildeling af hukommelse\r
\r
settings-memory-hint = 0 = launcher default. Anbefalet: 2048–4096.\r
\r
settings-save-java = Gem Java-indstillinger\r
\r
settings-gc-preset = Skraldesamler Forudindstilling\r
\r
settings-gc-default = Standard (JVM standard)\r
\r
settings-gc-auto = Automatisk (smart)\r
\r
settings-gc-zgc = Generationel ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = Aikar's G1GC\r
\r
settings-gc-custom = Tilpasset\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Forhåndsvisning af Live JVM flag\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Vælg en Java-eksekverbar\r
\r
filter-java = Java\r
\r
settings-horizon-title = Horizon Motor\r
\r
settings-horizon-desc = Den indfødte Rust motor. Tilfælde skabt med Horizon loader køre vaniljeverdener uden en JVM launcher henter og verificerer Mojang aktiver i den delte butik før hver lancering. Den binære er aldrig bundtet — punkt launcher på din egen bygning.\r
\r
settings-horizon-store = horizon-resources/ + assets/objects/…\r
\r
settings-horizon-binary = Horizon binær\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (tom = ikke konfigureret)\r
\r
settings-horizon-browse = Gennemse…\r
\r
settings-horizon-save = Gem\r
\r
settings-horizon-configured = Konfigureret\r
\r
settings-horizon-not-configured = Ikke konfigureret\r
\r
settings-horizon-missing = (filen blev ikke fundet)\r
\r
settings-horizon-saved = Gemt. Horizon instanser vil starte med dette binær.\r
\r
settings-horizon-cleared = Cleared. Horizon instanser kan ikke starte, før en binær er indstillet.\r
\r
settings-horizon-contract = Start kontrakt:\r
\r
settings-horizon-contract-note = Horizon output strømmer ind i konsolskuffen; stopper motoren bruger samme procestræ kill som Java forekomster.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Detektér installeret\r
\r
settings-horizon-detected = Registrerede builds\r
\r
settings-horizon-none-detected = Ingen lokal build fundet.\r
\r
settings-horizon-use = Brug\r
\r
settings-horizon-releases = Tilgængelige udgivelser\r
\r
settings-horizon-latest = Seneste stabil\r
\r
settings-horizon-install = Installér udgivelse\r
\r
settings-horizon-installed = Installeret { $tag }. Det er nu den aktive Horizon binære.\r
\r
settings-horizon-no-platform = Ingen publiceret build eksisterer for denne platform.\r
\r
dev-mode-unlocked = Udvikler tilstand låst op.\r
\r
settings-dev-title = Udvikler\r
\r
settings-dev-desc = Avanceret diagnostik og debugging værktøjer til launcher og mod udviklere. Ændringer her påvirker hver JVM lancering.\r
\r
settings-dev-hint = TwilightMC version\r
\r
settings-dev-mode = Udvikler Tilstand\r
\r
settings-dev-mode-desc = Afslører udviklerværktøjer og aktiverer WebView-inspektørgenvejen (F12 / Ctrl + Shift + I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modding & Fejlfinding\r
\r
settings-dev-jdwp = JDWP debugger (JVM launches)\r
\r
settings-dev-jdwp-port = JDWP port\r
\r
settings-dev-mixin = Mixin debug eksport + verbose logning\r
\r
settings-dev-filesystem = Filsystem og CAS diagnostik\r
\r
settings-dev-symlinks = Uprivilegerede symlinks\r
\r
settings-dev-symlinks-na = Ikke relevant på denne platform\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Link strategi\r
\r
settings-dev-refresh = Opdater diagnostik\r
\r
settings-dev-storage = Lagring & iscenesættelse\r
\r
settings-dev-inspect-config = Inspicer twilight_config.json\r
\r
settings-dev-config-title = Rå launcher konfiguration\r
\r
settings-dev-close = Luk\r
\r
dev-actions-title = Udvikler handlinger\r
\r
dev-copy-command = Kopier Raw Launch Kommando\r
\r
dev-copy-id = Kopier Instans-ID / Slug\r
\r
dev-copy-path = Kopier Lagersti\r
\r
dev-copied-command = Kommando Rå start kopieret.\r
\r
dev-copied-id = Instans ID kopieret.\r
\r
dev-copied-path = Lagersti kopieret.\r
\r
settings-choose-horizon = Vælg den binære Horizon motor\r
\r
filter-executable = Kørbar\r
\r
settings-folders-title = Mapper\r
\r
settings-folders-desc = Hvor instanser, biblioteker, mods og downloads live. Blanke indgange holde standard under app data mappe.\r
\r
cas-title = Globale CAS & Zero-Kopiér Links\r
\r
cas-desc = En delt indholdsadresseret butik (uv-stil) deduplikerer mod krukker på tværs af forekomster, mens lanceringen fortsætter med at arbejde — mods link ind fra CAS i stedet for at duplikere.\r
\r
cas-enable = Brug CAS hardlinks/symlinks/junctions\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = CAS størrelse: { $size}\r
\r
cas-refresh = Opdater\r
\r
cas-optimize = Optimér & Deduplicate Instanser\r
\r
cas-done-deduplicate = Optimeret { $files } fil(er) — regenereret { $size}.\r
\r
cas-gc = Ryd Ubrugt Cache (GC)\r
\r
cas-done-gc = Fjernet { $count } ubrugte CAS-blob(s) ({ $size } genbrugt).\r
\r
settings-app-data = App datamappe\r
\r
settings-open-app-data = Åbn appens datamappe i filsøgeren\r
\r
settings-folder-default = (standard)\r
\r
settings-folder-custom = (brugerdefineret)\r
\r
settings-folder-reset-title = Tilbage til standard undermappe for app-data\r
\r
settings-folder-pick = Vælg en mappe\r
\r
settings-folder-open = Åbn denne mappe i filsøgeren\r
\r
settings-staging = Stagning: { $path}\r
\r
settings-purge = Rens iscenesættelse\r
\r
settings-purge-title = Rensning af mellemrummene\r
\r
settings-purge-running = Utilgængelig, mens et spil kører\r
\r
settings-folder-instances = Tilfælde\r
\r
settings-folder-instances-hint = Instans bibliotek; vedtager en eksisterende Prism eller FreesmLauncher butik, når den er til stede\r
\r
settings-folder-shared = Delte Biblioteker Og Aktiver\r
\r
settings-folder-shared-hint = Artefakt biblioteket starter tegne fra\r
\r
settings-folder-versions = Versioner\r
\r
settings-folder-versions-hint = Versions metadata & krukker\r
\r
settings-folder-mods = Modifikationer\r
\r
settings-folder-mods-hint = Central modifikationsmappe / cache\r
\r
settings-folder-icons = Ikoner\r
\r
settings-folder-icons-hint = Brugerdefineret instans ikoner\r
\r
settings-folder-java = Java Runtimes\r
\r
settings-folder-java-hint = Auto-downloadede Java\r
\r
settings-folder-skins = Skin\r
\r
settings-folder-skins-hint = Lokale skins og frie kapper butik\r
\r
settings-folder-downloads = Downloads\r
\r
settings-folder-downloads-hint = Downloads & midlertidig iscenesættelse\r
\r
settings-folder-servers = Servere\r
\r
settings-folder-servers-hint = Server manager root (en mappe pr. server)\r
\r
settings-api-title = Tjenester\r
\r
settings-api-desc = Valgfrie nøgler til tredjeparts-API'er. launcheren fungerer fuldt ud uden dem - hver standard flow er nøgleløs.\r
\r
settings-cf-key = CurseForge API nøgle\r
\r
settings-cf-configured = (konfigureret)\r
\r
settings-cf-not-set = (ikke angivet)\r
\r
settings-cf-desc = Valgfri: få din egen nøgle fra CurseForge for Studios, eller få en via Freesm Launcher hvis du foretrækker. Brugt af in-app CurseForge mod browser og auto-download mods fra importerede CurseForge pakker; gemt lokalt og aldrig bundtet.\r
\r
settings-cf-enabled = Aktiver CurseForge integration\r
\r
settings-cf-enabled-hint = Slår alle CurseForge API opkald. Keyless import og Modrinth downloads fortsætte med at arbejde.\r
\r
settings-cf-get-key = Få din CurseForge API-nøgle på console.curseforge.com\r
\r
settings-cf-placeholder-saved = •••••••••••••••• (gemt – indsæt en ny nøgle til erstatning)\r
\r
settings-cf-placeholder = Indsæt din CurseForge API-nøgle\r
\r
settings-cf-save-title = Gem CurseForge API-nøgle (tom rydder det)\r
\r
settings-cf-saved = Gemt. Importerede CurseForge pakker vil løse deres mod downloads.\r
\r
settings-cf-cleared = Cleared. Nul-nøglestrømmen (Modrinth core mods + manuel import) forbliver aktiv.\r
\r
settings-a11y-title = Tilgængelighed\r
\r
settings-a11y-desc = Hjælpe profiler, der tilpasser forslag, installationer og pre-launch opsætning for skærm-læser og billedtekst brugere.\r
\r
settings-blind-title = Blinde Tilstand\r
\r
settings-blind-desc = Skærmlæser & lyd navigation. Foreslår Minecraft Access og rumlige lyd mods på Fabric; Stof anbefales kraftigt over Vanilla eller Horizon.\r
\r
settings-blind-aria = Blinde tilstand (skærmlæser og lyd navigation): foreslår Minecraft Adgang på stof og anbefaler Stof over Vanilla eller Horizon\r
\r
settings-blind-toggle = Slå Blind Tilstand Til/Fra\r
\r
settings-deaf-title = Døve Tilstand\r
\r
settings-deaf-desc = Lukkede billedtekster og visuelle lydsignaler. Tving showUndertekster: sand i options.txt før hver start og foreslår visuel Stof mods.\r
\r
settings-deaf-aria = Døvtilstand (lukkede billedtekster og visuelle lyd terninger): håndhæver showUndertekster sande i options.txt før lanceringen og foreslår visuel lyd Stof mods\r
\r
settings-deaf-toggle = Slå Døve Tilstand Til/Fra\r
\r
settings-a11y-status = Blinde tilstand er { $blind }. Døvtilstand er { $deaf}.\r
\r
settings-about-title = Om & Opdateringer\r
\r
settings-about-desc = Byg info og projektlinks.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Udgivelser (stabile builds)\r
\r
settings-report = Rapporter et problem\r
\r
settings-kofi = Support på Ko-fi\r
\r
settings-about-footer = En open source Minecraft launcher. Vanilla, Stof og Quilt i dag; flere læssere lander i senere milepæle.\r
\r
## Edit instance\r
\r
edit-sections-aria = Sektioner for Instans\r
\r
edit-back = Tilbage til startside\r
\r
edit-components = Versionskomponenter\r
\r
edit-mods = Modifikationer\r
\r
edit-screenshots = Skærmbilleder\r
\r
edit-logs = Logfiler\r
\r
edit-settings = Indstillinger\r
\r
edit-components-title = Versionskomponenter\r
\r
edit-components-desc = Versionen stak denne instans starter med.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Loader: { $loader}\r
\r
edit-components-last = Sidst spillet: { $date}\r
\r
edit-components-never = aldrig\r
\r
edit-components-future = Versionskomponentskift (op/nedgradering med progression) lander i en senere milepæl.\r
\r
edit-mods-desc = Hver .jar i denne instans mods mappe; skifte omdøber det på plads.\r
\r
edit-mods-installed = Installeret ({ $count})\r
\r
edit-filter-mods = Filtrer installerede modifikationer…\r
\r
edit-get-more-mods-title = Gennemse og installer mods direkte fra Modrinth\r
\r
edit-get-more-mods = Få Flere Modifikationer\r
\r
edit-enable = Aktiver\r
\r
edit-disable = Deaktivér\r
\r
edit-delete-mod = Slet { $name}\r
\r
edit-mods-loading = Indlæser modifikationer…\r
\r
edit-mods-empty = Ingen modifikationer installeret - brug Tilføj Mod til at vælge .jar filer, eller få flere Mods.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Åbn Mods Mappe\r
\r
edit-open-mods-title = Åbner instansens mods mappe\r
\r
edit-worlds = Verdener\r
\r
edit-worlds-title = Verdener\r
\r
edit-worlds-desc = Singleplayer-verdener i minecraft/gemmer. Backups er zip-arkiver i mappen sikkerhedskopier.\r
\r
worlds-installed = Verdener ({ $count})\r
\r
worlds-launch = Afspil\r
\r
worlds-launch-title = Start spillet direkte ind i { $name}\r
\r
worlds-backup = Sikkerhedskopi\r
\r
worlds-backup-title = Zips { $name } i sikkerhedskopier mappen\r
\r
worlds-backup-done = Sikkerhedskopieret { $name } → { $path}\r
\r
worlds-loading = Indlæser verdener…\r
\r
worlds-empty = Ingen verdener endnu — opret en i spillet, og den dukker op her.\r
\r
worlds-backups = Sikkerhedskopier ({ $count})\r
\r
worlds-backups-empty = Ingen sikkerhedskopier endnu - brug Backup til at zippe en verden.\r
\r
worlds-open-backups = Åbn Sikkerhedskopier Mappe\r
\r
worlds-open-backups-title = Åbner mappen til sikkerhedskopiering af instans\r
\r
worlds-restore-title = Gendanner verden indeni { $name } tilbage i mappen Gemme\r
\r
worlds-restore-confirm-title = Gendan denne backup?\r
\r
worlds-restore-confirm = Gendannelse af verden indeni { $name } erstatter den aktuelle verdensmappe med samme navn. Spillet bør ikke køre.\r
\r
worlds-restore-done = Gendannede verden fra { $name}.\r
\r
edit-resourcepacks = Ressourcepakker\r
\r
edit-resourcepacks-title = Ressourcepakker\r
\r
edit-resourcepacks-desc = Pakkearkiver i minecraft/resourcepacks, nyeste først.\r
\r
edit-shaderpacks = Shader Pakker\r
\r
edit-shaderpacks-title = Shader Pakker\r
\r
edit-shaderpacks-desc = Shader arkiver i minecraft / shaderpacks, nyeste først.\r
\r
packs-installed = Installeret ({ $count})\r
\r
packs-loading = Indlæser pakker…\r
\r
packs-empty = Ingen pakker endnu - downloade en fra Modrinth eller importere en .zip.\r
\r
packs-browse-packs = Gennemse ressourcepakker på Modrinth\r
\r
packs-browse-shaders = Gennemse Shader pakker på Modrinth\r
\r
packs-browse-title = Søger Modrinth til pakker kompatible med dette build\r
\r
packs-add = Importer .zip…\r
\r
packs-add-title = Vælg pakkearkiver at importere\r
\r
packs-open-packs = Åbn Ressourcepakker Mappe\r
\r
packs-open-packs-title = Åbner ressourcepack- mappen\r
\r
packs-open-shaders = Åbn Shader Packs Mappe\r
\r
packs-open-shaders-title = Åbner mappen shaderpacks\r
\r
packs-download = Hent\r
\r
packs-download-title = Downloader den valgte pakke til pakkemappen\r
\r
packs-downloaded = Downloadet { $name}.\r
\r
packs-delete-confirm-title = Slet denne pakke?\r
\r
packs-delete-confirm = Fjerner { $name } fra pakkemappen for altid.\r
\r
packs-fonts-confirm-title = Ressourcepakke indeholder skrifttyper\r
\r
packs-fonts-confirm =\r
    { $name } indeholder { $count } { $count ->\r
        [one] fontfil\r
       *[other] fontfiler\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 og nyere kan udføre kode fra en ondsindet .ttf skrifttype i en ressourcepakke (Minecraft2Shell). Importér kun pakker du stoler på.\r
\r
packs-fonts-confirm-action = Importer alligevel\r
\r
packs-fonts-cancelled = Import annulleret: { $name } indeholder skrifttyper og blev ikke kopieret.\r
\r
screenshots-copy-image = Kopier Billede\r
\r
screenshots-copy-path = Kopiér Sti\r
\r
screenshots-copied-image = Billede kopieret til udklipsholderen.\r
\r
screenshots-copied-path = Sti kopieret til udklipsholderen.\r
\r
screenshots-open-folder = Åbn Mappe\r
\r
screenshots-copy-image-error = Screenshot er ikke indlæst endnu.\r
\r
screenshots-preview-unavailable = Forhåndsvisning utilgængelig\r
\r
logs-copy-log = Kopier Log\r
\r
logs-copied-log = Log kopieret til udklipsholderen.\r
\r
logs-empty-content = (tom logfil)\r
\r
logs-select-hint = Vælg en log eller nedbrudsrapport for at se dens indhold.\r
\r
screenshots-delete-confirm-title = Slet dette skærmbillede?\r
\r
screenshots-delete-confirm = Fjerner { $name } fra skærmfotos-mappen for altid.\r
\r
screenshots-deleted = Screenshot slettet.\r
\r
edit-screenshots-title = Skærmbilleder\r
\r
edit-screenshots-desc = Hver PNG i minecraft / screenshots, nyeste først.\r
\r
edit-screenshots-loading = Indlæser skærmbilleder…\r
\r
edit-screenshots-empty = Ingen screenshots endnu — tryk på F2 i spillet for at fange en.\r
\r
edit-open-screenshots = Åbn Skærmfotos Mappe\r
\r
edit-open-screenshots-title = Åbner skærmfotos-mappen\r
\r
edit-logs-title = Logfiler\r
\r
edit-logs-desc = Log filer i minecraft / logs, nyeste først. Live spil output renderer i konsollens skuffe.\r
\r
edit-logs-loading = Indlæser logs…\r
\r
edit-logs-empty = Endnu ingen logfiler — logs vises efter den første start.\r
\r
edit-open-log-title = Åbner denne logfil\r
\r
edit-open-console = Åbn konsol\r
\r
edit-open-logs = Åbn Logmappen\r
\r
edit-open-logs-title = Åbner mappen logs\r
\r
edit-open-crash-reports = Nedbrud Rapporter\r
\r
edit-open-crash-reports-title = Åbner mappen nedbrudsrapporter\r
\r
edit-settings-title = Indstillinger For Instans\r
\r
edit-settings-desc = Layoutet på disken af denne instans.\r
\r
edit-name = Navn på Instans\r
\r
edit-name-desc = Visningsnavnet på tværs af gitteret og kontekstpanelet. Mappens id forbliver placeret.\r
\r
edit-game-folder = Spilmappe: { $path}\r
\r
edit-mods-folder = Modifikationsmappe: { $path}\r
\r
edit-icon-title = Ikon for Instans\r
\r
edit-icon-desc = Vælg et bundtet launcher ikon, en Twemoji, eller et brugerdefineret billede.\r
\r
edit-change-icon = Skift ikon…\r
\r
edit-export-title = Eksporter\r
\r
edit-export-desc = A .zip holder hver fil ordret. A . wpack er en 7z pakke af mods, configs, ressource og shader packs — logs, crash rapporter og indfødte springes over.\r
\r
edit-export-zip = Eksporter .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Advarsel (Avancerede Brugere)\r
\r
edit-cleanroom-body = CleanroomMC kører 1.12.2 på moderne Java (21+). Brug IKKE det, medmindre du forstår, hvordan det fungerer - det er tilbøjeligt til at gå ned, og kun en begrænset delmængde af Forge mods understøtter det.\r
\r
edit-future = Omdøbning, læsserskifte og per instans java tilsidesætter land i en senere milepæl; brug kontekstpanelet til grupper og kopier.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] er\r
       *[other] er\r
    } endnu ikke installeret — anbefales til din tilgængelighedsprofil. Krævede afhængigheder (f.eks. Fabric API) installeres automatisk.\r
\r
edit-assist-install = Installer Anbefalede Hjælpefunktioner\r
\r
edit-assist-installing = Installerer…\r
\r
edit-assist-installed = Tilgængelighed mods installeret.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Udgivelser\r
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
wizard-choose-icon = Vælg en instans ikon\r
\r
wizard-change = Skift\r
\r
wizard-icon = Ikon\r
\r
wizard-instance-name-version = Instans navn ({ $version})\r
\r
wizard-instance-name = Navn på Instans\r
\r
wizard-group = Gruppe\r
\r
wizard-no-group = Ingen gruppe\r
\r
wizard-loading-versions = Indlæser versionsliste…\r
\r
wizard-retry = Forsøg igen\r
\r
wizard-type-release = Udgivelse\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Alfa\r
\r
wizard-type-experiment = Eksperiment\r
\r
wizard-version = Version\r
\r
wizard-released = Udgivet\r
\r
wizard-type = Type\r
\r
wizard-latest = seneste\r
\r
wizard-no-versions = Ingen versioner matcher dette filter.\r
\r
wizard-search = Søg i versioner…\r
\r
wizard-shown = { $count } vist\r
\r
wizard-types = Typer\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Denne mod-loader understøttes ikke endnu.\r
\r
wizard-no-loader = Ingen mod loader er valgt.\r
\r
wizard-horizon-note = Native Rust motor: lancerer vanilla verdener uden Java, ved hjælp af den verificerede asset butik. Indstil den binære sti Horizon i Indstillinger > Horizon Engine før den første start.\r
\r
wizard-cleanroom-title = Advarsel (Avancerede Brugere)\r
\r
wizard-cleanroom-body = CleanroomMC kører 1.12.2 på moderne Java (21+). Brug IKKE det, medmindre du forstår, hvordan det fungerer - det er tilbøjeligt til at gå ned, og kun en begrænset delmængde af Forge mods understøtter det.\r
\r
wizard-cleanroom-version = Renrum kører kun Minecraft 1.12.2 — vælg den version, der skal fortsætte.\r
\r
wizard-legacy-warning = Legacy Fabric targets Minecraft { $version } og ældre; nyere versioner skal bruge regelmæssig Fabric.\r
\r
wizard-legacy-recommended = Minecraft { $version } forløber moderne stof - Legacy Fabric er den anbefalede læsser for det.\r
\r
wizard-blind-notice = Blinde Mode Notice: Vanilla Minecraft indbyggede Oplæser mangler 3D-verdens navigation og blokinspektion. Vi anbefaler kraftigt at vælge Stof eller Quilt med Minecraft Access.\r
\r
wizard-a11y-mods = Tilgængelighed mods\r
\r
wizard-a11y-installed = Installeret lige efter instansen er oprettet.\r
\r
wizard-a11y-qfapi = Afhængigheder løser via QFAPI.\r
\r
wizard-loader-version = Indlæser version\r
\r
wizard-loading-builds = Indlæser builds…\r
\r
wizard-build-placeholder = version (tom = seneste stabil)\r
\r
wizard-build-unavailable = Byggeliste utilgængelig — skriv en version.\r
\r
wizard-latest-stable = Seneste stabil\r
\r
wizard-unstable = (ustabil)\r
\r
wizard-help = Hjælp\r
\r
wizard-help-title = Åbner projektet README\r
\r
wizard-selected = Valgt Minecraft { $version}\r
\r
wizard-pick = Vælg en version for at fortsætte\r
\r
wizard-create-title = Opret instansen\r
\r
wizard-creating = Opretter…\r
\r
wizard-warning-icon = Instans oprettet, men ikonet kunne ikke anvendes: { $error}\r
\r
wizard-warning-group = Instans oprettet, men gruppen kunne ikke indstilles: { $error}\r
\r
wizard-warning-group-append = Gruppen kunne ikke indstilles: { $error}\r
\r
wizard-warning-mod = Instans oprettet, men { $mod } kunne ikke installeres: { $error}\r
\r
wizard-warning-mod-append = { $mod } kunne ikke installeres: { $error}\r
\r
wizard-platforms-aria = Kilder til Instans\r
\r
wizard-custom = Tilpasset\r
\r
wizard-import = Importér\r
\r
wizard-import-title = Importer et instansarkiv\r
\r
wizard-import-filter = Instansarkiver\r
\r
wizard-import-note = Inspicer en Prism/MultiMC eller CurseForge .zip, eller en .mrpack / .twpack, og vælg derefter instansens navn og gruppe.\r
\r
wizard-import-url = Arkivér sti eller URL\r
\r
wizard-import-inspect = Inspicer\r
\r
wizard-import-inspecting = Inspektion Af…\r
\r
wizard-import-browse = Gennemse…\r
\r
wizard-import-source-required = Vælg et arkiv eller indsæt en URL først.\r
\r
wizard-import-preview-hint = Inspicer et arkiv for at få vist dets format, Minecraft version og mod loader.\r
\r
wizard-import-format-prism = Prisme / MultiMC\r
\r
wizard-import-format-curseforge = CurseForge\r
\r
wizard-import-format-modrinth = Modrinth\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Stof\r
\r
wizard-import-loader-quilt = Quilt\r
\r
wizard-import-loader-forge = Smedje\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Ældre Stof\r
\r
wizard-import-loader-cleanroom = Rengøringsrum\r
\r
wizard-import-loader-horizon = Horisont\r
\r
wizard-import-entries = { $count } filer\r
\r
wizard-import-overrides = { $count } tilsidesættelser\r
\r
wizard-import-missing-title = Modifikationer, der kræver en manuel download\r
\r
wizard-import-missing-hint = Ingen CurseForge API-nøgle er konfigureret, eller forfatteren blokerer tredjepartsdownloads. Åbn hvert projekt i din browser og placer krukkerne i instansens mods-mappe.\r
\r
wizard-import-open-mod = Åbn projekt { $id}\r
\r
wizard-import-required = påkrævet\r
\r
wizard-import-success = Importeret “{ $name}”.\r
\r
wizard-import-missing-status = { $count } mod(s) stadig brug for en manuel download.\r
\r
wizard-import-finish = Afslut\r
\r
wizard-import-install = Importer instans\r
\r
wizard-import-installing = Importerer…\r
\r
wizard-coming-soon = Kommer snart\r
\r
wizard-soon = Snart\r
\r
wizard-refresh = Opdater\r
\r
wizard-refresh-versions-title = Genindlæs listen over Minecraft versioner\r
\r
wizard-refresh-loaders-title = Genindlæs modifikationsindlæseren - builds\r
\r
wizard-loader-none-label = Ingen\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Horisont (Rust)\r
\r
wizard-unsupported-short = ikke understøttet\r
\r
assist-minecraft-access-hint = Kerne: skærmlæser & 3D rumlig navigation\r
\r
assist-sound-physics-hint = Valgfri: rumlig akustik og retningsgivende ekkoer\r
\r
assist-echosight-hint = Retningsbestemt lydradar & prioriterede undertekster\r
\r
assist-subtitles-hint = Vejledende undertekstmarkører i verden\r
\r
assist-visible-sound-hint = Fremhæver lyd i verden/blok/entitet\r
\r
assist-soundsight-hint = Visuel trusselsring og forbedrede undertekster\r
\r
## Modrinth browser\r
\r
modrinth-title = Gennemse & Download Modifikationer\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Kategorier\r
\r
modrinth-sort = Sortér\r
\r
modrinth-sort-relevance = Relevans\r
\r
modrinth-sort-downloads = Mest downloadede\r
\r
modrinth-sort-updated = Nyligt opdateret\r
\r
modrinth-sort-newest = Nyeste\r
\r
modrinth-search = Søg Modrinth mods…\r
\r
browser-search-modrinth-mod = Søg Modrinth mods…\r
\r
browser-search-modrinth-resourcepack = Søg i Modrinth resource packs…\r
\r
browser-search-modrinth-shader = Søg Modrinth shaders…\r
\r
browser-search-curseforge-mod = Søg i CurseForge mods…\r
\r
browser-search-curseforge-resourcepack = Søg i CurseForge ressource pakker…\r
\r
browser-search-curseforge-shader = Søg i CurseForge shaders…\r
\r
modrinth-searching = Søger Modrinth…\r
\r
modrinth-type-to-search = Skriv for at søge.\r
\r
modrinth-no-results = Ingen modifikationer for MC { $version }{ $loader } match “{ $query}”.\r
\r
modrinth-installed = installeret\r
\r
modrinth-queued = i kø\r
\r
modrinth-by = ved { $author } · { $downloads } downloads\r
\r
modrinth-by-author = af { $author}\r
\r
modrinth-download-count = { $downloads } downloads\r
\r
modrinth-unknown-author = ukendt\r
\r
modrinth-select = Vælg en moder for at inspicere den.\r
\r
modrinth-version = Version\r
\r
modrinth-loading-versions = Indlæser versioner…\r
\r
modrinth-latest = Seneste ({ $version})\r
\r
modrinth-latest-compatible = Seneste kompatibel\r
\r
modrinth-no-mods = Ingen modifikationer valgt\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } valgt\r
\r
modrinth-clear = Ryd\r
\r
modrinth-review = Gennemgå og bekræfte…\r
\r
modrinth-review-title = Trin hver kø mod plus de nødvendige afhængigheder til bekræftelse\r
\r
modrinth-filters = Filtre\r
\r
modrinth-selected-version = Valgt version\r
\r
modrinth-select-for-download = Vælg for download\r
\r
modrinth-remove-from-queue = Fjern fra kø\r
\r
curseforge-key-required = CurseForge søgning har brug for din personlige API-nøgle.\r
\r
curseforge-key-hint = Tilføj den i Indstillinger → API Keys, eller installer mods manuelt: Download .jar i din browser, og brug derefter Tilføj i Mods fanen.\r
\r
curseforge-install = Installér\r
\r
curseforge-installed = Installeret { $name}.\r
\r
curseforge-imported = Importeret { $name } til mods mappen.\r
\r
curseforge-blocked = Blokeret download\r
\r
curseforge-fallback-title = Manuel download kræves\r
\r
curseforge-fallback-desc = { $name } er blokeret for direkte distribution, så launcheren kan ikke downloade den. Åbn den i din browser for at downloade, og derefter importere den downloadede .jar.\r
\r
curseforge-open-browser = Åbn i browser\r
\r
curseforge-import-jar = Importér Downloadet .jar…\r
\r
modrinth-category-optimization = Optimering\r
\r
modrinth-category-utility = Nytte\r
\r
modrinth-category-library = Bibliotek\r
\r
modrinth-category-worldgen = Verden generation\r
\r
modrinth-category-accessibility = Tilgængelighed\r
\r
modrinth-category-technology = Teknologi\r
\r
modrinth-category-adventure = Eventyr\r
\r
modrinth-category-decoration = Dekoration\r
\r
modrinth-category-mobs = Væsner\r
\r
modrinth-category-equipment = Udstyr\r
\r
modrinth-category-food = Mad\r
\r
modrinth-category-storage = Lagerplads\r
\r
modrinth-category-transportation = Transport\r
\r
modrinth-category-game-mechanics = Spil mekanikere\r
\r
## Mod download review\r
\r
review-title = Bekræft download\r
\r
review-desc = Du er ved at downloade følgende mods - kun rækker med en check vil blive hentet.\r
\r
review-resolving = Løser mods og deres afhængigheder…\r
\r
review-mod = Mod\r
\r
review-version = Version\r
\r
review-file = Fil\r
\r
review-source = Kilde\r
\r
review-size = Størrelse\r
\r
review-required-by = påkrævet af { $mods}\r
\r
review-already-installed = allerede installeret\r
\r
review-selection = dit valg\r
\r
review-advisory = Skippet: { $note}\r
\r
review-empty = Kø er tom.\r
\r
review-downloading =\r
    Downloader { $count } { $count ->\r
        [one] fil\r
       *[other] filer\r
    }…\r
\r
review-will-download = { $selected } af { $total } rækker vil downloade\r
\r
review-back = Tilbage\r
\r
review-confirm = Bekræft & Download\r
\r
review-confirm-button = Downloader…\r
\r
review-confirm-title = Downloader hver kontrolleret fil (SHA-1 verificeret) til denne instansens mods mappe\r
\r
review-downloaded =\r
    Downloadet { $count } { $count ->\r
        [one] mod file\r
       *[other] mod files\r
    }.\r
\r
review-download-failed = Download mislykkedes: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Læser pakke…\r
\r
install-instance-name = Navn på Instans\r
\r
install-busy = Installerer…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Trin pakkens downloads og tilsidesætter i en ny instans\r
\r
install-files = { $count } filer\r
\r
install-downloaded-title = { $downloads } downloadet, { $overrides } tilsidesætter udpakkede\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (seneste stabil)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Læser pakke…\r
\r
twpack-desc = Pakken skibe mods, configs, ressource pakker og shader pakker - aldrig logs, nedbrud rapporter eller indfødte. Hver arkiv sti er valideret før udtræk.\r
\r
twpack-import-busy = Importerer…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Validerer hver arkivvej, og trækker derefter ind i en ny instans\r
\r
twpack-entries = { $count } poster\r
\r
## Icon picker\r
\r
icons-title = Ikon for Instans\r
\r
icons-close = Luk\r
\r
icons-close-aria = Luk ikonvælger\r
\r
icons-sources-aria = Ikon kilder\r
\r
icons-tab-prism = Prisme / Freesm\r
\r
icons-tab-legacy = Klassisk (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Tilpasset billede…\r
\r
icons-choose-aria = Vælg en instans ikon\r
\r
icons-custom-desc = Vælg en PNG, JPG, SVG, WEBP eller ICO fra disken. Filen kopieres ind i instansmappen, så instansen forbliver selvstændig.\r
\r
icons-copying = Kopierer…\r
\r
icons-choose-file = Vælg fil…\r
\r
## Accent picker\r
\r
accent-builtin = indbygget\r
\r
accent-preset-title = { $name } accent\r
\r
accent-preset-aria = { $name } accentfarve\r
\r
accent-custom = Brugerdefineret accentfarve\r
\r
accent-hex = Accent hex-værdi\r
\r
accent-invalid = ugyldig hex\r
\r
accent-live = live forhåndsvisning\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = 3D forhåndsvisning utilgængelig\r
\r
skin-outer-toggle = Slå hatte/jakke til og fra\r
\r
skin-outer = Ydre lag: { $state}\r
\r
## Servers\r
\r
servers-title = Servere & P2P\r
\r
servers-new = Ny Server\r
\r
servers-scanning = Scanner servere…\r
\r
servers-empty-title = Ingen lokale servere endnu\r
\r
servers-empty-body = Opret en med guiden - Vanilla, papir, Purpur, stof eller den Rust-native PumpkinMC.\r
\r
server-state-running = Kører\r
\r
server-state-starting = Starter\r
\r
server-state-stopping = Stopper\r
\r
server-state-stopped = Stoppet\r
\r
server-connect = Minekube Forbind\r
\r
server-tunnel-active = Tunnel aktiv\r
\r
server-waiting-endpoint = Venter på endepunkt…\r
\r
server-offline = Offline\r
\r
server-copy-share = Kopier Del Link\r
\r
server-start-tunnel = Begynd at aktivere tunnelen\r
\r
server-reinstall-connect = (Gen)installer Tilslut plugin\r
\r
server-offline-notice = Offline Server Notice: Med online-mode = false, kan alle forbinde ved hjælp af et brugernavn eller spoof administrator UUIDs.\r
\r
server-install-authme = Installer AuthMeReloaded (anbefales til offline servere)\r
\r
server-graceful-stop = Graceful Stop\r
\r
server-start = Start\r
\r
server-restart = Genstart\r
\r
server-open-folder = Åbn Mappe\r
\r
server-edit-properties = Rediger Egenskaber\r
\r
server-delete = Slet\r
\r
server-no-output = Endnu ingen output — start serveren.\r
\r
server-console-running = konsolkommando…\r
\r
server-console-stopped = starte serveren først\r
\r
server-props-aria = Rediger serveregenskaber\r
\r
server-props-title = server.properties — { $id}\r
\r
server-props-saved = Egenskaber gemt — genstart serveren for at anvende.\r
\r
server-action-failed = Serverhandling mislykkedes\r
\r
server-save-failed = Gem mislykkedes\r
\r
server-authme-installed = AuthMeReloaded installeret i plugins/.\r
\r
server-connect-installed = Minekube Tilslut plugin installeret i plugins/.\r
\r
server-share-copied = Del adresse kopieret — send den til dine venner!\r
\r
server-share-copy-failed = Kopiering mislykkedes — vælg adressen manuelt.\r
\r
server-delete-title = Slet server?\r
\r
server-delete-message = Dette fjerner servermappen og hver fil inde i den.\r
\r
server-created = Server { $name } oprettet.\r
\r
server-orphaned-badge = Forældreløs (Running)\r
\r
server-kill-orphaned = Dræb Forældreløse Proces\r
\r
server-connect-status-disabled = Deaktiveret\r
\r
server-connect-instructions = Venner deltage over internettet via aktien adresse, mens serveren kører - ingen port viderestilling. Adressen ligner dinname.connect.minekube.net.\r
\r
server-connect-enable = Aktiver Forbindelse\r
\r
server-connect-disable = Deaktivér Forbindelse\r
\r
server-connect-install = Installér Plugin\r
\r
server-connect-remove = Fjern Forbindelse\r
\r
server-connect-enabled-toast = Minekube Connect aktiveret - plugin installeres på den næste server start.\r
\r
server-connect-disabled-toast = Minekube forbindelse deaktiveret.\r
\r
server-connect-removed = Minekube Connect plugin fjernet.\r
# server control panel\r
\r
servers-manage = Administrer\r
\r
server-tab-console = Konsol\r
\r
server-tab-files = Filer\r
\r
server-tab-properties = Egenskaber\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Sikkerhedskopier\r
\r
server-tab-network = Netværk\r
\r
server-metric-cpu = CPU\r
\r
server-metric-memory = Hukommelse\r
\r
server-metric-disk = Disk\r
\r
server-metric-uptime = Oppetid\r
\r
server-metric-state = Stat\r
\r
server-metric-disk-hint = Total størrelse af servermappen.\r
\r
server-address-label = Server Adresse\r
\r
server-address-copied = Serveradresse kopieret.\r
\r
server-copy-address = Kopier serveradresse\r
\r
server-props-native-hint = Indfødte servere beholder deres port i Pumpkin.toml - kun server-port anvendes her.\r
\r
server-startup-preview = Opstart kommando\r
\r
server-startup-memory-min = Min. hukommelse (MiB)\r
\r
server-startup-memory-max = Maks. hukommelse (MiB)\r
\r
server-startup-port = Port\r
\r
server-startup-jvm-flags = Brugerdefinerede JVM flag\r
\r
server-startup-jvm-hint = Space- separeret; indsat før hukommelsesflagene.\r
\r
server-startup-java = Java runtime\r
\r
server-startup-java-hint = Blank vælger den bedste auto-detekterede runtime for serverversionen.\r
\r
server-startup-eula = Acceptér slutbrugerlicensaftalen automatisk\r
\r
server-startup-eula-hint = Skriver eula=true ved start; slukker bliver accept afventende indtil du redigerer eula.txt.\r
\r
server-startup-running-block = Stop serveren før du redigerer dens opstart.\r
\r
server-startup-saved = Startup gemt — anvendes ved næste start.\r
\r
server-files-name = Navn\r
\r
server-files-size = Størrelse\r
\r
server-files-modified = Ændret\r
\r
server-files-new-folder = Ny Mappe\r
\r
server-files-folder-name = Mappenavn\r
\r
server-files-folder-created = Mappe oprettet.\r
\r
server-files-upload = Upload Filer\r
\r
server-files-uploaded = { $count } fil(er) uploadet.\r
\r
server-files-archive = Arkivér Valgte\r
\r
server-files-archived = Arkiveret til { $name}\r
\r
server-files-delete-selected = Slet Valgte\r
\r
server-files-delete-confirm = Slet { $count } valgte indgange?\r
\r
server-files-deleted = { $count } element(er) slettet.\r
\r
server-files-not-editable = Kun tekstkonfigner kan redigeres her - brug Åbn mappe til andre filer.\r
\r
server-files-empty = Denne mappe er tom.\r
\r
server-files-editor-title = Tekst editor\r
\r
server-files-unsaved = Ikke-gemte ændringer\r
\r
server-files-discard = Kassér\r
\r
server-files-saved = Fil gemt.\r
\r
server-backups-desc = Backups zip verden og identitet configs i serverens sikkerhedskopier mappe.\r
\r
server-backups-create = Opret Sikkerhedskopi\r
\r
server-backups-created = Oprettet\r
\r
server-backups-created-toast = Backup oprettet.\r
\r
server-backups-empty = Ingen sikkerhedskopier endnu.\r
\r
server-backups-restore = Gendan sikkerhedskopi?\r
\r
server-backups-restore-confirm = Gendan { $name } over de aktuelle serverfiler?\r
\r
server-backups-restored = Backup gendannet — genstart serveren til at anvende.\r
\r
server-backups-delete-confirm = Slet { $name}?\r
\r
server-network-connect-desc = Minekube Connect giver denne server en offentlig delingsadresse. Aktiver den i oprettelsesguiden.\r
\r
## New server wizard\r
\r
newserver-title = Ny Server\r
\r
newserver-aria = Ny server\r
\r
newserver-step1 = Vælg serverens software.\r
\r
newserver-checking = Kontrollerer tilgængelige versioner…\r
\r
newserver-cpu = Host CPU target: { $target } - native builds matches til det ({ $label}).\r
\r
newserver-step2 = Vælg versionen for { $software}.\r
\r
newserver-fetching = Henter versioner…\r
\r
newserver-step3 = Navn, havn og hukommelse.\r
\r
newserver-name = Server navn\r
\r
newserver-name-placeholder = Min Server\r
\r
newserver-port = Port\r
\r
newserver-memory = Hukommelse: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = Max hukommelse er under min — flaget springes over.\r
\r
newserver-step4 = Hvem kan nå serveren?\r
\r
newserver-local = Kun Lokal\r
\r
newserver-local-desc = LAN og localhost — ingen tunnel.\r
\r
newserver-connect = Aktiver Minekube Connect Tunnel\r
\r
newserver-connect-desc = Venner deltage over internettet uden port videresendelse (connect.minekube.com).\r
\r
newserver-offline = Offline-tilstand (online-mode=false)\r
\r
newserver-offline-desc = Tillader revnede / tredjeparts klienter. TwilightMC anbefaler AuthMeReloaded for disse servere.\r
\r
newserver-offline-warning = Offline Server Notice: Med online-mode=false kan alle forbinde ved hjælp af et brugernavn eller spoof administrator UUIDs. Du kan 1-klikke installere AuthMeReloaded fra serverkortet bagefter.\r
\r
newserver-create = Opret Server\r
\r
newserver-creating = Opretter…\r
\r
newserver-next-networking = Næste: Netværk\r
\r
newserver-next = Næste\r
\r
newserver-back = Tilbage\r
\r
software-paper-note = Højtydende Bukkit server\r
\r
software-purpur-note = Papirgaffel, maksimal konfigurationsevne\r
\r
software-vanilla-note = Officiel Mojang- server\r
\r
software-fabric-note = Letvægts mod-loader\r
\r
software-pumpkin-note = Multithreaded native server\r
\r
software-velocity-note = Moderne proxy (ingen verden)\r
\r
software-forge-note = Mod loader — auto-installer\r
\r
software-neoforge-note = Mod loader, auto-installer\r
\r
software-steel-note = Lokal server, auto-download\r
\r
## BareBones gate\r
\r
barebones-title = BareBones Skabelon påkrævet\r
\r
barebones-aria = BareBones Skabelon påkrævet\r
\r
barebones-message = RenrumMC kræver BareBones skabelon (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) for at starte 1.12.2 sikkert.\r
\r
barebones-install = Installer core mods fra Modrinth - ingen nøgle er nødvendig\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime for 1.12.2 (forge)\r
\r
barebones-import = Importér Downloadet .zip…\r
\r
barebones-import-note = CurseForge pack zip (manifest.json + overrides/)\r
\r
barebones-open = Åbn BareBones skabelon på CurseForge\r
\r
barebones-open-note = Download zip-filen der, og importér den ovenfor\r
\r
barebones-scalar = Scalar Legacy er CurseForge-kun: 1-klik installere dækker de tre andre og porten passerer uden det.\r
\r
barebones-close = Luk\r
\r
barebones-launch = Start 1.12.2\r
\r
barebones-installed =\r
    Installeret { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy er CurseForge-only og blev sprunget over - porten er tilfreds uden det. Importer den fulde BareBones zip, hvis du ønsker det også.\r
\r
barebones-imported =\r
    Importerede { $name } { $version }: { $count } { $count ->\r
        [one] tilsidesætte fil\r
       *[other] tilsidesætte filer\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] listed mod file was\r
       *[other] listed mod files were\r
    } not downloaded — add a CurseForge API key in Settings > API Keys to fetch them automatically.\r
\r
barebones-import-filter = CurseForge modpack\r
\r
barebones-import-title = Importér en CurseForge modpack zip\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Drop en .mrpack eller .twpack her\r
\r
install-modpack-or-paste = eller indsæt dens sti / URL nedenfor\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack - https://modrinth.com/…\r
\r
install-modpack-installing = Installerer…\r
\r
install-modpack-install = Installer .mrpack\r
\r
delete-title = Slet instans\r
\r
delete-body = Slet { $name } og alle dets spilfiler?\r
\r
delete-move-trash = Flyt til papirkurven\r
\r
delete-move-trash-title = Flytter mappen til .twilight-papirkurven ved siden af tilfældene roden\r
\r
delete-permanently = Slet Permanent\r
\r
delete-permanently-title = Fjerner denne instans permanent\r
\r
prompt-rename-title = Omdøb instans\r
\r
prompt-rename-message = Vælg et nyt visningsnavn for { $name}.\r
\r
prompt-rename-placeholder = Navn på Instans\r
\r
prompt-rename-confirm = Omdøb\r
\r
dialog-export-instance = Eksporter instans\r
\r
dialog-export-twpack = Eksporter instans som .twpack\r
\r
dialog-export-zip = Eksporter instans som .zip\r
\r
filter-zip-archive = Zip arkiv\r
\r
filter-twilight-pack = Twilight-pakke\r
\r
filter-images = Billeder\r
\r
filter-mods = Modifikationer\r
\r
edit-add-mods-title = Tilføj modifikationer\r
\r
dev-warning-banner = Ikke-understøttet / Udviklertilstand: Usignerede udviklere bygger, HORIZON_ LAUNCHER_ DEVELOPER_ OFFLINE=1, og -- developer-single-player er uunderstøttede og kan ødelægge verdener eller bryde gemt.\r
\r
dev-copy-command-unredacted = Kopier Uredacted Launch Command (indeholder tokens)\r
\r
dev-copied-command-unredacted = Kommandoen Uredacted lancering kopieret - hold den privat.\r
\r
dev-unredacted-warning = Denne kommando indeholder live sessionstoken. Kopiér den kun for lokal fejlretning og del den aldrig.\r
\r
dev-provenance = Proveniens\r
\r
settings-dev-horizon = Horizon udvikler flag\r
\r
settings-dev-horizon-desc = Disse flag påvirker Horizon (native Rust) lancerer kun og injiceres kun, mens Developer Mode er aktiveret.\r
\r
settings-dev-horizon-offline = Sæt HORIZON_ LAUNCHER_ DEVELOPER_ OFFLINE=1 (build-from-source / unsigned)\r
\r
settings-dev-horizon-single-player = Pass -- developer-single-player\r
\r
settings-dev-horizon-allow-unsigned = Tillad binære filer fra Horizon usigneret eller lokal opbygningsmetode\r
\r
settings-dev-rss = Launcher proces RSS\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Sidste start faser\r
\r
settings-dev-phase-preflight = Præflyvning\r
\r
settings-dev-phase-assets = Aktiver\r
\r
settings-dev-phase-natives = Indfødte\r
\r
settings-dev-phase-spawn = Spawn\r
\r
settings-dev-phase-total = I Alt\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Ingen start målt endnu.\r
\r
settings-dev-history = Udvikler starthistorik\r
\r
settings-dev-history-desc = Bounded proveniance log for launches made in Developer Mode.\r
\r
settings-dev-history-clear = Ryd historik\r
\r
settings-dev-history-clear-confirm = Ryd alle optagede udviklerlanceringer?\r
\r
settings-dev-history-cleared = Udvikler lancering historie ryddet.\r
\r
settings-dev-history-empty = Ingen udviklere starter optaget.\r
\r
settings-dev-history-flags = Flag\r
\r
settings-dev-config-redacted = Følsomme nøgler og tokens bliver reddet automatisk.\r
\r
dev-mode-tap-hint = Tryk { $remaining } flere gange for at låse op for udviklertilstand.\r
\r
dev-mode-disabled = Udviklertilstand deaktiveret.\r
\r
dev-mode-active = Udvikler Tilstand\r
\r
dev-mode-badge = Udvikler\r
\r
settings-dev-master = Aktiver App Developer Mode\r
\r
settings-dev-master-desc = Master switch til diagnostik, debug flag og Horizon udvikler proveniance. At slå det fra skjuler hvert udviklerværktøj med det samme.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Arbejdsrum v{ $version}\r
\r
about-host = Host { $os } / { $arch}\r
\r
about-updates-title = Opdateringer\r
\r
about-updates-desc = Opdateringer er altid dit valg: TwilightMC aldrig meningsmålinger en server i baggrunden eller installerer noget uden dit klik.\r
\r
about-updates-deferred = En manuel, kanal-bevidst "Tjek for opdateringer" knappen er på pre-Beta køreplanen. Indtil da skal du bruge udgivelsessiden til at gennemgå tags og tjeksumme.\r
\r
about-update-channel = Opdater kanal\r
\r
about-update-check = Søg efter opdateringer\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Nuværende version: { $version}\r
\r
about-update-latest = Seneste på { $channel }: { $tag}\r
\r
about-update-newer = En nyere udgave er tilgængelig.\r
\r
about-update-current-ok = Du er opdateret på denne kanal.\r
\r
about-update-open = Åbn Udgivelsesside\r
\r
about-update-notes = Udgivelsesnoter\r
\r
about-update-error = Opdateringstjek mislykkedes: { $error}\r
\r
about-update-checksums = Verificér checksums.sha256, før du kører en downloadet build.\r
\r
about-channels-title = Oversigt over kanalen\r
\r
about-channel-stable = Stabil\r
\r
about-channel-stable-desc = Fuldt understøttede udgivelser; fejlrettelser lander kun på den seneste stabile mindreårig.\r
\r
about-channel-star = Stjerne (Beta)\r
\r
about-channel-star-desc = Funktionel komplet fryse fra beta gren; kun fejlrettelser og polere land der.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Hurtigt bevægende preview builds; formater og flag kan ændre sig mellem versioner.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Rullende bygge fra main, erstattet på hver push; aldrig lappet.\r
\r
about-ecosystem-title = Økosystem & understøttelse\r
\r
about-link-issues = Rapporter en fejl\r
\r
about-link-crowdin = Crowdin-oversættelser\r
\r
about-link-cas = tusmørke cas på crates.io\r
\r
about-link-discord = Discord fællesskab\r
\r
about-support-title = Frivillig støtte\r
\r
about-support-desc = TwilightMC er gratis, reklamefri og telemeterfri: kosmetik aldrig sælges. Ko-fi bidrag er frivillige og gå mod fremtidige kode-signering omkostninger.\r
\r
about-security-title = Sikkerhed & licens\r
\r
about-security-desc = Binaries er ikke signeret. Kontroller downloads mod checksums.sha256 og gengive dem fra de offentlige GitHub Handlinger arbejdsgange før kører.\r
\r
about-license-desc = Multi-tier licens: utility kasser (herunder twilight-cas) er Apache-2.0; launcher og app kasser er AGPL-3.0-eller-senere.\r
\r
about-credits-desc = Kreditter: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin og Twitter Twemoji (CC-BY 4.0); takket være cheryy_on_top og mimoji til inspirationen Blind/Deaf tilgængelighed.\r
\r
about-credits-discord = Sabatank Discord\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Auto-Download Java\r
\r
settings-java-autodownload-desc = Download en verificeret JDK/JRE fra officielle leverandører til den konfigurerede Java Runtimes mappe. Publicerede checksums verificeres før ekstraktion.\r
\r
java-download-major = Java version\r
\r
java-download-action = Download & Installer\r
\r
java-download-working = Downloader Java { $major}.\r
\r
java-download-done = Installerede Java { $major }: { $path}\r
\r
java-download-error = Download mislykkedes: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Anonyme nedbrudsrapporter\r
\r
settings-crash-desc = Fra som standard. Intet indsamles eller sendes i baggrunden. Et nedbrud åbner en forhåndsvisning af den redigerede rapport, og du beslutter dig for at kopiere den, åbne et problem, eller sende det.\r
\r
settings-crash-enabled = Aktiver forhåndsvisning af nedbrudsrapport\r
\r
settings-crash-prompt = Spørg før afsendelse af en nedbrudsrapport\r
\r
settings-crash-endpoint = Rapportér slutpunkt\r
\r
settings-crash-endpoint-hint = Valgfri HTTPS-endepunkt brugt af Send-knappen.\r
\r
settings-crash-saved = Indstillinger for fejlrapport gemt.\r
\r
crash-title = Nedbrudsrapport (anonymiseret)\r
\r
crash-warning = Gennemgå hver linje nedenfor. Intet sendes, medmindre du klikker på Send.\r
\r
crash-no-endpoint = Intet endepunkt konfigureret — kopier rapporten eller åbn et problem i stedet.\r
\r
crash-disable = Spørg ikke igen\r
\r
crash-copy = Kopier rapport\r
\r
crash-copied = Kopieret til udklipsholder.\r
\r
crash-issues = Åben issue tracker\r
\r
crash-send = Send rapport\r
\r
## Developer debug protocol\r
\r
crash-sending = Sender…\r
\r
crash-sent = Rapport sendt.\r
\r
crash-error = Afsendelse mislykkedes: { $error}\r
\r
crash-close = Luk\r
\r
header-back-home = Tilbage til startside\r
\r
nav-back-home-title = Tilbage til hjemmet\r
\r
client-oneclient-attribution = EF-modpack fra Polyfrost • Hentet via Modrinth\r
\r
client-oneclient-attribution-polyfrost = EF-modpack af Polyfrost • Hentet fra CDN Polyfrost\r
\r
client-oneclient-mc-version = Minecraft version\r
\r
client-oneclient-fetching = Henter OneClient versioner…\r
\r
client-oneclient-fetching-detail = Læser det signerede katalog fra Modrinth\r
\r
client-oneclient-refresh = Opdater OneClient katalog\r
\r
client-oneclient-empty = Ingen OneClient versioner tilgængelige lige nu.\r
\r
client-oneclient-install = Installér & Start\r
\r
client-oneclient-installing = Installerer…\r
\r
client-oneclient-update = Opdatér & Start\r
\r
client-oneclient-installed = Installeret { $name}\r
\r
client-twilightmc-client-title = TwilightMC Klient Modpack\r
\r
client-twilightmc-client-desc = Officiel vanilla+ optimering og HUD suite\r
\r
client-twilightmc-client-coming-soon = Kommer Snart\r
\r
## Accounts\r
\r
settings-wallpaper = Baggrund\r
\r
settings-wallpaper-desc = Vis en baggrund bag launcher: Vælg en bundtet scene eller brug dit eget billede.\r
\r
settings-wallpaper-none = Intet baggrundsbillede\r
\r
settings-wallpaper-custom = Tilpasset billede\r
\r
settings-wallpaper-choose-image = Vælg billede\r
\r
settings-wallpaper-remove = Fjern baggrund\r
\r
settings-wallpaper-dim = Overlay styrke\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Dusk\r
\r
settings-wallpaper-preset-ocean = Hav\r
\r
settings-wallpaper-preset-forest = Skov\r
\r
settings-emoji-pack = Emoji pakke\r
\r
settings-emoji-pack-desc = Kunstværket brugt til emoji på tværs af løfteraket. Manglende glyffer falder tilbage til Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Twitter illustrationer · standard\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google trykfil · flad farve\r
\r
emoji-pack-fluent-3d = Fluent 3D\r
\r
emoji-pack-hint-fluent-3d = Microsoft illustrationer · blank 3D\r
\r
emoji-pack-fluent-color = Flydende Farve\r
\r
emoji-pack-hint-fluent-color = Microsoft illustrationer · flad farve\r
\r
emoji-pack-fluent-flat = Flydende Flad\r
\r
emoji-pack-hint-fluent-flat = Microsoft illustrationer · minimal flad\r
\r
emoji-pack-fluent-high-contrast = Flydende Høj Kontrast\r
\r
emoji-pack-hint-fluent-high-contrast = Microsoft illustrationer · fed kontrast\r
\r
cas-stats-reflinks = Reflinks: { $count}\r
\r
cas-stats-hardlinks = Hardlinks: { $count}\r
\r
cas-stats-junctions = Junctions: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Kopier: { $count}\r
\r
server-tab-overview = Oversigt\r
\r
server-tab-analytics = Analyser\r
\r
server-tab-filesystem = Filsystem\r
\r
server-tab-snapshots = Snapshots\r
\r
server-tab-schedules = Tidsplaner\r
\r
server-tab-resources = Ressourcer\r
\r
server-tab-settings = Indstillinger\r
\r
server-tab-activity = Aktivitet\r
\r
server-overview-loader = Indlæser\r
\r
server-overview-software = Software\r
\r
server-overview-version = Version\r
\r
server-overview-java = Java runtime\r
\r
server-overview-java-auto = Auto-detekteret\r
\r
server-overview-port = Port\r
\r
server-overview-disk-of = { $total}\r
\r
server-overview-recent = Seneste aktivitet\r
\r
server-overview-no-activity = Ingen aktivitet registreret endnu.\r
\r
server-analytics-desc = Live prøver mens serveren kører; historikken opbevares for denne session.\r
\r
server-analytics-cpu = CPU\r
\r
server-analytics-memory = Hukommelse (MiB)\r
\r
server-analytics-disk = Disk\r
\r
server-analytics-uptime = Oppetid\r
\r
server-analytics-samples = { $count } prøver\r
\r
server-analytics-avg = gns.\r
\r
server-analytics-peak = peak\r
\r
server-analytics-session = session\r
\r
server-analytics-empty-title = Ingen prøver endnu\r
\r
server-analytics-empty = Start serveren for at indsamle live CPU, hukommelse, disk og oppetid prøver.\r
\r
server-snapshots-desc = Letvægts \`snapshots/\` point-in-time snapshots (version, størrelse, tidsstempel, note, diff); forskellig fra \`backups/\`.\r
\r
server-snapshots-create = Opret Snapshot\r
\r
server-snapshots-created-toast = Snapshot oprettet.\r
\r
server-snapshots-empty = Ingen snapshots endnu.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Gendan { $name } over de aktuelle serverfiler?\r
\r
server-snapshots-restored = Snapshot gendannet — genstart serveren for at anvende.\r
\r
server-snapshots-delete-confirm = Slet { $name}?\r
\r
server-schedules-desc = Tilbagevendende opgaver launcheren kører, mens serveren kører.\r
\r
server-schedules-add = Tilføj Tidsplan\r
\r
server-schedules-empty = Ingen tidsplaner endnu.\r
\r
server-schedules-action = Handling\r
\r
server-schedules-command = Send konsol kommando\r
\r
server-schedules-snapshot = Opret øjebliksbillede\r
\r
server-schedules-restart = Genstart server\r
\r
server-schedules-command-label = Konsol kommando\r
\r
server-schedules-interval = Hvert sekund\r
\r
server-schedules-interval-hint = Mindst 10 sekunder.\r
\r
server-schedules-enabled = Aktiveret\r
\r
server-schedules-run-now = Kør Nu\r
\r
server-schedules-executed = Tidsplan udført.\r
\r
server-schedules-created = Planlæg tilføjet.\r
\r
server-schedules-deleted = Tidsplan fjernet.\r
\r
server-schedules-needs-command = Indtast konsolkommandoen der skal sendes.\r
\r
server-schedules-never = Aldrig\r
\r
server-schedules-on = Til\r
\r
server-schedules-off = Fra\r
\r
server-schedules-toggle = Slå denne tidsplan til/fra\r
\r
server-schedules-delete-confirm = Slet den { $action } tidsplan?\r
\r
server-schedules-col-action = Handling\r
\r
server-schedules-col-interval = Interval\r
\r
server-schedules-col-last = Sidste kørsel\r
\r
server-schedules-col-state = Stat\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Planlægger kun ild, mens serveren kører.\r
\r
server-resources-desc = Visuel server config og de installerede plugins/mods.\r
\r
server-resources-config = Server konfiguration\r
\r
server-resources-port = Port\r
\r
server-resources-max-players = Maks. spillere\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Vanskelighed\r
\r
server-resources-gamemode = Gamemode\r
\r
server-resources-online-mode = Online tilstand\r
\r
server-resources-online-hint = Online-tilstand afviser ikke godkendte klienter. At slå den fra behøver AuthMeReloaded.\r
\r
server-resources-saved = Konfiguration gemt — genstart serveren for at anvende.\r
\r
server-resources-content = Plugins & modifikationer\r
\r
server-resources-content-empty = Ingen .jar filer installeret endnu.\r
\r
server-resources-content-hint = Skift en krukke for at aktivere eller deaktivere den; importér rigtige krukker for at tilføje indhold.\r
\r
server-resources-import = Importér .jar\r
\r
server-resources-imported = { $count } jar(s) importeret.\r
\r
server-resources-enabled = Aktiveret\r
\r
server-resources-disabled = Deaktiveret\r
\r
server-resources-folder = Mappe\r
\r
server-settings-identity = Server identitet\r
\r
server-settings-name = Server navn\r
\r
server-settings-name-hint = Omdøbning flytter servermappen — stop serveren først.\r
\r
server-settings-rename = Omdøb\r
\r
server-settings-renamed = Server omdøbt.\r
\r
server-settings-maintenance = Vedligeholdelse\r
\r
server-settings-auto-eula = Acceptér slutbrugerlicensaftalen automatisk\r
\r
server-settings-auto-eula-hint = Skriver eula=true for hver start.\r
\r
server-settings-orphan-none = Ingen forældreløs proces.\r
\r
server-settings-orphan-clean = Ryd op forældreløs\r
\r
server-settings-danger = Farezone\r
\r
server-settings-delete-hint = Fjerner servermappen og hver fil inde i den.\r
\r
server-activity-desc = Persisted revision log af launcher handlinger for denne server (seneste 200 indgange).\r
\r
server-activity-empty = Ingen aktivitet registreret endnu.\r
\r
server-activity-col-time = Tid\r
\r
server-activity-col-event = Begivenhed\r
\r
server-activity-col-detail = Detalje\r
\r
server-activity-refresh = Opdater\r
\r
server-activity-started = Server startet\r
\r
server-activity-stopped = Server stoppet\r
\r
server-activity-killed = Server dræbt\r
\r
server-activity-orphan_cleaned = Renset forældreløs\r
\r
server-activity-command = Kommando sendt\r
\r
server-activity-snapshot_created = Snapshot oprettet\r
\r
server-activity-snapshot_restored = Snapshot gendannet\r
\r
server-activity-file_modified = Fil ændret\r
\r
server-activity-file_uploaded = Fil uploadet\r
\r
server-activity-schedule_executed = Tidsplan udført\r
\r
server-activity-schedule_failed = Planlægning mislykkedes\r
\r
server-activity-renamed = Server omdøbt\r
\r
server-activity-eula = Slutbrugerlicensens indstilling ændret\r
\r
about-link-tangled = Tvinklet spejl (skrivebeskyttet)\r
\r
about-credits-emoji = Emoji-kunstværk: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) og Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Auto-Download Java...\r
\r
java-download-vendor = Forhandler\r
\r
java-download-image-type = Pakke type\r
\r
nav-home = Hjem\r
\r
page-home-title = Hjem\r
\r
page-home-subtitle = Dit bibliotek et overblik\r
\r
home-eyebrow = TwilightMC Launcher\r
\r
home-welcome = Velkommen tilbage, { $name}\r
\r
home-welcome-guest = Velkommen til TwilightMC\r
\r
home-resume-hint = Din sidste session: { $name}\r
\r
home-resume-empty = Vælg en instans for at begynde at spille\r
\r
home-resume-title = Start den senest spillede instans\r
\r
home-resume = Genoptag Sidst Spillet\r
\r
home-recent = Hop Tilbage Ind\r
\r
home-open-library = Åbn bibliotek\r
\r
home-play = Afspil\r
\r
home-open = Åbn\r
\r
home-open-title = Åbn instansmappen\r
\r
home-never-played = Afspilles aldrig\r
\r
home-playtime-minutes = { $count } min spillet\r
\r
home-playtime-hours = { $count } h spillet\r
\r
home-no-recent = Ingen nyligt afspillede instanser endnu. Tilføj en fra biblioteket for at komme i gang.\r
\r
home-discover = Opdag på Modrinth\r
\r
home-discover-desc = Populære fællesskabsprojekter, hentet efter efterspørgsel. Ingen annoncer, ingen sponsorer.\r
\r
home-filter-mods = Modifikationer\r
\r
home-filter-modpacks = Modpacks\r
\r
home-discover-loading = Indlæser projekter…\r
\r
home-discover-offline = Offline — Modrinth kunne ikke nås.\r
\r
home-discover-empty = Intet i tendensen lige nu.\r
\r
home-retry = Forsøg igen\r
\r
home-install = Installér\r
\r
home-installed = Installeret { $name}\r
\r
home-need-instance = Opret en instans først, og installer mods fra Hjem.\r
\r
home-view-project = Vis\r
\r
home-system = System øjebliksbillede\r
\r
home-servers-card = Servere & P2P\r
\r
home-servers-card-desc = Administrer dine servere og peer-forbindelser\r
\r
home-cas-card = CAS plads gemt\r
\r
home-cas-card-desc = { $size } i den delte linkbutik\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Kun udviklertilstand. Disse endpoints udsætter den lokale launcher-tilstand — bind dem til localhost og kræver en API-nøgle, før du udsætter dem overalt.\r
\r
settings-dev-debug-http-plain-warning = Almindelig HTTP: trafik er ikke krypteret.\r
\r
settings-dev-debug-no-auth-warning = Ingen API-nøgle sæt: alle lokale opkaldskilder er betroet.\r
\r
settings-dev-debug-http-enabled = Aktiver HTTP debug endpoint\r
\r
settings-dev-debug-protocol-port = Port\r
\r
settings-dev-debug-http-tls = Brug TLS\r
\r
settings-dev-debug-http-bind = Bundet til 127.0.0.1 som standard.\r
\r
settings-dev-debug-mcp-enabled = Aktiver MCP endpoint\r
\r
settings-dev-debug-mcp-port = MCP- port\r
\r
settings-dev-debug-mcp-bind = Bundet til 127.0.0.1 som standard.\r
\r
settings-dev-debug-require-key = Kræv API-nøgle\r
\r
settings-dev-debug-no-key = Ingen nøgle genereret\r
\r
settings-dev-debug-generate-key = Generer nøgle\r
\r
settings-dev-debug-clear-key = Ryd\r
\r
settings-dev-debug-copy-key = Kopiér\r
\r
settings-dev-debug-cert = Certifikat\r
\r
settings-dev-debug-cert-pending = ikke genereret endnu\r
\r
settings-dev-debug-copy-cert = Kopiér sti\r
\r
settings-dev-debug-scopes = Læse anvendelsesområder\r
\r
settings-dev-debug-copy-mcp = Kopiér MCP- konfiguration\r
\r
settings-dev-debug-protocol-refresh = Opdater\r
\r
settings-dev-debug-protocol-export = Eksporter spor\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Ingen fejlfindingsbegivenheder taget til fange endnu.\r
\r
settings-dev-debug-key-generated = API-nøgle genereret.\r
\r
settings-dev-debug-copied = Kopieret til udklipsholder.\r
\r
## Packs\r
\r
packs-delete-title = Fjern { $name}\r
\r
wizard-modrinth-packs = Modrinth Modpacks\r
\r
wizard-modrinth-search = Søg Modrinth modpacks…\r
\r
wizard-technic-packs = Technic Modpacks\r
\r
wizard-technic-search = Søg i Technic modpacks…\r
\r
wizard-atlauncher-packs = ATLauncher Modpacks\r
\r
wizard-atlauncher-search = Søg i ATLauncher modpacks…\r
\r
wizard-atlauncher-loading = Indlæser ATLauncher modpacks…\r
\r
wizard-atlauncher-empty = Ingen ATLauncher modpacks matcher denne søgning.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Feed Dyret\r
\r
wizard-ftb-import-only = FTB pakker er import-kun. Download pakken med FTB App eller fra feed-the-beast. Om og derefter importere arkivet her. TwilightMC bruger ikke en FTB API-nøgle.\r
\r
wizard-ftb-import-action = Importér en FTB pakke\r
\r
wizard-pack-version = Version\r
\r
wizard-pack-install = Installér\r
\r
wizard-pack-installing = Installerer…\r
\r
settings-services-pastebin = Pastebin Service\r
\r
settings-services-pastebin-desc = Valgfri log / crash upload & share. Type, base URL og token er persisted; blank base URL bruger tjenesten standard.\r
\r
settings-pastebin-type = Indsæt servicetype\r
\r
settings-pastebin-base-url = Base URL\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = valgfri\r
\r
settings-services-servers = Tjenesteservere\r
\r
settings-metadata-server = Metadata Server\r
\r
settings-metadata-server-desc = Brugerdefineret Meta v1 base URL; blank = standard Mojang/Prism/Freesm failover kæde.\r
\r
settings-assets-server = Aktiver Server\r
\r
settings-fml-libraries-server = Ældre Fml- Bibliotekerserver\r
\r
settings-fml-libraries-server-desc = Custom Legacy Forge/FML-biblioteker base URL (Minecraft 1.5.2 og tidligere); blank = default.\r
\r
settings-user-agent = Bruger Agent\r
\r
settings-use-default = Brug Standard\r
\r
settings-services-api-keys = Api Nøgler\r
\r
settings-msa-client-id = Microsoft Authentication (MSA Klient ID)\r
\r
settings-msa-client-id-desc = Tilpasset tilsidesættelse; tom = indbygget standard.\r
\r
settings-modrinth-token = Modrinth (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = valgfri personlig token\r
\r
settings-modrinth-token-desc = Valgfri personlig token vedhæftet via Authorization når konfigureret; tom = keyless. Vis aldrig igen efter at have gemt.\r
\r
settings-technic-key = Technic (Technic API / Platform Key)\r
\r
settings-technic-api-base = Technic API base URL\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Tjenester gemt.\r
\r
wizard-curseforge-packs = CurseForge Modpacks\r
\r
wizard-curseforge-search = Søg i CurseForge modpacks…\r
\r
wizard-curseforge-keyless = CurseForge har brug for en API-nøgle og aktiveret integration. Konfigurér den i Indstillinger -> Tjenester -> API-nøgler -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Åbn i browseren for at downloade manuelt\r
\r
worlds-browse-curseforge = Gennemse CurseForge Worlds\r
\r
worlds-curseforge-title = CurseForge Verdener\r
\r
worlds-curseforge-notice = CurseForge verdener har brug for CurseForge aktiveret + en API-nøgle. Hvis en verden er blokeret for distribution, skal du åbne den i din browser og importere manuelt.\r
\r
worlds-curseforge-install = Installér\r
\r
worlds-curseforge-blocked = Blokeret til distribution\r
\r
worlds-curseforge-installed = CurseForge verden installeret.\r
\r
settings-pastebin-type-custom = Tilpasset\r
\r
platform-custom = Tilpasset\r
\r
platform-import = Importér\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = CurseForge\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrinth\r
\r
platform-technic = Teknik\r
\r
loader-none = Ingen\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Smedje\r
\r
loader-fabric = Stof\r
\r
loader-quilt = Quilt\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Rengøringsrum\r
\r
loader-legacy-fabric = Ældre Stof\r
\r
loader-horizon = Horisont (Rust)\r
\r
browse-search-worlds-curseforge = Søg i CurseForge verdener.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Kun kan downloades\r
\r
browse-worlds-no-downloadable = Ingen verdener der kan downloades matcher dette filter.\r
\r
browse-worlds-searching = Søger Forge.\r
\r
browse-worlds-files-loading = Indlæser verdensfiler.\r
\r
browse-worlds-select = Vælg en verden for at inspicere den.\r
\r
browse-worlds-files-empty = Ingen filer listet for denne verden.\r
\r
browse-worlds-file-version = Verden fil\r
\r
browse-worlds-download-install = Download & Installér Verden\r
\r
browse-worlds-installing = Installerer verden.\r
\r
browse-worlds-blocked-fallback = Denne verden er blokeret for distribution. Åbn dens CurseForge side i din browser for at downloade den manuelt.\r
\r
browse-worlds-open-page = Åbn CurseForge side\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Blokeret til distribution\r
\r
download-stage-downloading = Downloader\r
\r
download-stage-installing = Installerer\r
\r
download-stage-resolving = Løser\r
\r
download-stage-extracting = Udpakker\r
\r
edit-components-loader-version = Loader version: { $version}\r
\r
edit-components-loader-latest = seneste stabil\r
\r
edit-loader-title = Skift mod-loader\r
\r
edit-loader-desc = Opdaterer denne instans metadata. Loader artefakter hentes ved lanceringen. Ingen filer kopieres nu.\r
\r
edit-loader-horizon-note = Horizon er en indbygget Rust motor og kan ikke skiftes herfra.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Loader version (tom = seneste stabil)\r
\r
edit-loader-save = Anvend indlæser\r
\r
edit-loader-saving = Anvender.\r
\r
edit-loader-saved = Mod loader opdateret.\r
\r
edit-vanilla-title = Ingen mod-loader installeret\r
\r
edit-vanilla-desc = Vanilla og Horizon instanser kan ikke køre mods. Installér Fabric, Quilt, Forge, NeoForge eller en anden understøttet loader i versionskomponenter, og kom derefter tilbage for at tilføje mods.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Installer en mod-loader før du henter mods.\r
\r
edit-show-incompatible = Vis inkompatibel\r
\r
edit-sort-enabled = Aktiveret\r
\r
edit-sort-name = Navn\r
\r
edit-sort-version = Version\r
\r
edit-sort-size = Størrelse\r
\r
edit-sort-modified = Ændret\r
\r
edit-mods-no-match = Ingen installerede modifikationer matcher dette filter.\r
\r
edit-mod-actions = Handlinger\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Aktiveret\r
\r
edit-mod-disabled = Deaktiveret\r
\r
edit-mod-description-empty = Denne mod's metadata indeholder ingen beskrivelse.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Fil\r
\r
edit-mod-incompatible-badge = Inkompatibel\r
\r
edit-mod-incompatible-version = Denne modifikation blev ikke bygget til Minecraft { $version}.\r
\r
edit-select-mod-hint = Vælg en modifikation for at inspicere dens metadata og aktivere, deaktivere eller slette den.\r
\r
edit-view-configs = Vis konfigurer\r
\r
edit-view-configs-title = Åbner instansindstillingsmappen\r
\r
mod-show-incompatible = Vis inkompatibel\r
\r
mod-incompatible = Inkompatibel\r
\r
mod-incompatible-title = Inkompatibel version\r
\r
mod-incompatible-confirm = Denne version matcher ikke instansens Minecraft version eller loader. Installér den alligevel?\r
\r
mod-install-anyway = Installér alligevel\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Nogle modifikationer kunne ikke downloades automatisk\r
\r
curse-blocked-explain = Disse CurseForge mods er blokeret for tredjeparts distribution eller kunne ikke løses. Download dem i din browser, så TwilightMC installerer matchende krukker til minecraft / mods automatisk.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Åbn\r
\r
curse-blocked-open-all = Åbn Alle\r
\r
curse-blocked-downloads-watcher = Ser din downloads-mappe til matchende .jar filer\r
\r
curse-blocked-watching = Overvåger Downloads\r
\r
curse-blocked-installed = Installeret\r
\r
curse-blocked-still-missing = Mangler stadig\r
\r
curse-blocked-exact-url = Nøjagtig download URL\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Sikkerhedsdata efter Modgrade\r
\r
modgrade-view-page = Se på Modgrade\r
\r
modgrade-confirmed-malware = Bekræftet malware\r
\r
modgrade-warning = Advarsel om sikkerhed\r
\r
modgrade-blocked-download = Hent blokeret: malware bekræftet på denne platform\r
\r
modgrade-not-checked = Ikke tjekket\r
\r
modgrade-offline = Offline: bruger cachede sikkerhedsdata\r
\r
modgrade-feed-enabled = Modgrade malware feed (offline, nul-telemeter)\r
\r
modgrade-live-lookup-enabled = Modgrade live projekt opslag (opt-in)\r
\r
modgrade-settings-section = Modgradér Sikkerhed\r
\r
settings-instances-source = Instans mappe kilde\r
\r
settings-instances-source-twilightmc = TwilightMC mappe\r
\r
settings-instances-source-prism = Prisme / MultiMC mappe\r
\r
settings-instances-source-freesm = Freesm mappe\r
\r
settings-instances-source-auto = Auto (foretræk Prism/Freesm)\r
\r
dialog-export-mrpack = Eksporter Modrinth pakke\r
\r
filter-mrpack = Modrinth-pakke (.mrpack)\r
\r
edit-export-mrpack = Eksporter .mrpack\r
\r
settings-unlocked-secrets = Oplåste Hemmeligheder\r
\r
settings-unlocked-secrets-desc = Hemmelige temaer, du har opdaget.\r
\r
settings-secret-theme = Hemmeligt tema\r
\r
easter-egg-unlocked = Hemmeligt tema låst op: { $name}\r
\r
badapple-title = Dårligt Apple!!\r
\r
badapple-play = Afspil\r
\r
badapple-pause = Pause\r
\r
badapple-reset = Reset\r
\r
badapple-close = Luk\r
\r
badapple-canvas-label = Dårlig Apple silhuet animation\r
\r
badapple-note = En monokrom silhuet hyldest. Ingen lyd er bundtet.\r
\r
theme-preset-christmas-dark = Julen Mørk\r
\r
theme-preset-christmas-light = Jule Lys\r
\r
settings-seasonal-theme = Sæsontema (Auto Christmas i december)\r
\r
settings-seasonal-theme-desc = Skift automatisk til jul Mørke eller lys i løbet af december.\r
\r
settings-seasonal-enabled = Sæsonbestemt tema aktiveret.\r
\r
settings-seasonal-disabled = Sæsonbestemt tema deaktiveret.\r
\r
settings-december-banner = Det er December — prøv jul Mørk / Lys?\r
\r
settings-december-apply = Anvend juletema\r
\r
settings-december-dismiss = Afvis\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Indlæser komponenter.\r
\r
vc-filter-placeholder = Filtrer komponenter.\r
\r
vc-col-name = Navn\r
\r
vc-col-version = Version\r
\r
vc-col-type = Type\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Mellemliggende Tilknytninger\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Tilpasset\r
\r
vc-badge-custom = Tilpasset\r
\r
vc-badge-disabled = Deaktiveret\r
\r
vc-toggle-enabled = Skift aktiveret\r
\r
vc-saved = Komponent gemt.\r
\r
vc-removed = Komponent fjernet.\r
\r
vc-customized = Komponent tilpasset til en lokal patch.\r
\r
vc-reverted = Lokal patch tilbageført.\r
\r
vc-version-changed = Version sat til { $version}.\r
\r
vc-patch-saved = Patch gemt.\r
\r
vc-added = Komponent tilføjet.\r
\r
vc-jarmod-added = Jar mod tilføjet.\r
\r
vc-install-loader = Installér Loader...\r
\r
vc-change-version = Ændr Version...\r
\r
vc-move-up = Flyt Op\r
\r
vc-move-down = Flyt Ned\r
\r
vc-remove = Fjern\r
\r
vc-customize = Tilpas\r
\r
vc-revert = Gendan\r
\r
vc-edit-json = Redigér JSON...\r
\r
vc-add-empty = Tilføj Tom...\r
\r
vc-add-jarmod = Tilføj til Minecraft.jar...\r
\r
vc-download-all = Download Alle\r
\r
vc-reload = Reload\r
\r
vc-apply = Anvend\r
\r
vc-add = Tilføj\r
\r
vc-loader-installed = Indlæser installeret.\r
\r
vc-loader-note = Matchende mellemled tilknytninger og LWJGL tilføjes automatisk, når det er nødvendigt.\r
\r
vc-mapping-version = Mellemliggende version (blank = match Minecraft)\r
\r
vc-mapping-version-hint = match Minecraft\r
\r
vc-change-version-title = Skift version: { $name}\r
\r
vc-version-search = Søg i versioner.\r
\r
vc-version-manual = Eller indtast en version manuelt.\r
\r
vc-no-versions = Ingen versioner fundet.\r
\r
vc-type-release = Udgivelse\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Gammel Beta\r
\r
vc-type-old-alpha = Gammel Alfa\r
\r
vc-recommended = anbefalet\r
\r
vc-detail-kind = Venlig\r
\r
vc-detail-local-patch = Lokal programrettelse\r
\r
vc-detail-requires = Kræver\r
\r
vc-edit-json-hint = Redigering af den lokale patches/<uid>.json override. UID kan ikke ændres.\r
\r
vc-empty-name = Komponent navn\r
\r
vc-download-all-done = Hentede { $count } komponenter.\r
\r
vc-detail-provenance = Proveniens\r
\r
vc-provenance-upstream = Upstream Meta\r
\r
vc-detail-conflicts = Konflikter\r
\r
common-copied = Kopieret\r
\r
server-copy-failed = Kunne ikke kopiere\r
\r
server-state-crashed = Nedbrudt\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Software\r
\r
server-tab-plugins = Plugins\r
\r
server-address = Server Adresse\r
\r
server-backups-open = Åbn\r
\r
server-snapshots-note = Bemærkning\r
\r
server-snapshots-meta = Version / filer\r
\r
server-snapshots-created = Snapshot oprettet.\r
\r
server-software-desc = Skifter, opgradere, nedgradere, eller geninstallere serversoftware og Minecraft version på plads. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, og \`eula.txt\` er bevaret.\r
\r
server-software-current = Aktuel\r
\r
server-software-label = Server software\r
\r
server-software-version = Minecraft version\r
\r
server-software-loader-version = Loader version (valgfri)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` bevares; den barske artefakt er genløst.\r
\r
server-software-blocked-running = Stop serveren, før du ændrer software.\r
\r
server-software-applying = Anvender.\r
\r
server-software-apply = Anvend software\r
\r
server-software-updated = Serversoftware opdateret.\r
\r
server-plugins-desc = Administrer \`.jar\`s i \`plugins/\` (Paper/Purpur/Velocity) eller \`mods/\` (Fabric/Forge/NeoForge); aktivér/deaktivere (\`.jar.disabled\`), uploade, slette og 1-klik installere fra Modrinth. Modgrade sikkerhed kontrolleret.\r
\r
server-plugins-add-local = Upload .jar\r
\r
server-plugins-empty = Ingen plugins/mods installeret.\r
\r
server-plugins-added = Plugin tilføjet.\r
\r
server-plugins-installed = Plugin installeret.\r
\r
server-plugins-delete-confirm = Slet { $name}?\r
\r
server-plugins-enable = Aktiver\r
\r
server-plugins-disable = Deaktivér\r
\r
server-plugins-search-placeholder = Søg Modrinth plugin / mods...\r
\r
server-plugins-no-results = Ingen resultater.\r
\r
server-plugins-install = Installér\r
\r
server-stop = Stop\r
\r
security-passed = Sikker / Bestået\r
\r
security-warning = Advarsel\r
\r
security-confirmed-malware = Bekræftet Malware\r
\r
security-unverified = Ubekræftet / tømt\r
\r
security-not-checked = Ikke tjekket\r
\r
security-scan-safety = Skan Sikkerhed\r
\r
security-scan-plugins-safety = Scan Plugins Sikkerhed\r
\r
security-scanning = Scanning.\r
\r
security-scanned = Sikkerhedsscanning fuldført.\r
\r
security-scan-failed = Scanning mislykkedes.\r
\r
security-attribution = Sikkerhedsdata efter Modgrade.\r
\r
security-section = Sikkerhed & Malware Scanning\r
\r
security-offline-note = Offline malware.json feed bruger nul per-mod telemeter; live opslag kun forespørgsler offentlige Modrinth / CurseForge ID'er eller valgte fil hashes når udløst.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Verifikation af Modrinth hash (version_file SHA-1)\r
\r
security-block-malware = Bekræftet malware kan ikke downloades.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & Hukommelse\r
\r
inst-settings-tab-window = Vindue & Konsol\r
\r
inst-settings-tab-env = Miljø & Kommandoer\r
\r
inst-settings-tab-notes = Noter\r
\r
inst-settings-override = Tilsidesæt Globale Indstillinger\r
\r
inst-settings-reset = Nulstil til globale standarder\r
\r
inst-settings-save = Gem Indstillinger\r
\r
inst-settings-saved = Indstillingerne er gemt.\r
\r
inst-settings-reset-done = Instans tilsidesætter nulstilling til globale standardværdier.\r
\r
inst-settings-loading = Indlæser instansindstillinger...\r
\r
inst-settings-save-failed = Kunne ikke gemme instansindstillinger.\r
\r
inst-settings-using-global = Brug af globale launcher-indstillinger.\r
\r
inst-settings-java-title = Java Installation\r
\r
inst-settings-java-select = Opdagede Java Runtime\r
\r
inst-settings-java-auto = Auto-detektering / global standard\r
\r
inst-settings-java-path = Brugerdefineret Java Kørbar\r
\r
inst-settings-java-path-placeholder = Sti til kørbar javaw / java\r
\r
inst-settings-java-browse = Gennemse...\r
\r
inst-settings-java-skip-compat = Overspring Java kompatibilitetskontrol\r
\r
inst-settings-memory-title = Hukommelse Og Affaldsopsamler\r
\r
inst-settings-memory-min = Minimum Hukommelse (MiB)\r
\r
inst-settings-memory-max = Maksimal Hukommelse (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Standard\r
\r
inst-settings-gc-auto = Automatisk\r
\r
inst-settings-gc-zgc = Generationel ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = Aikar's G1GC\r
\r
inst-settings-gc-custom = Tilpasset\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Argument- Programname\r
\r
inst-settings-jvm-mode-replace = Erstat globale JVM args\r
\r
inst-settings-jvm-mode-append = Tilføj til globale JVM args\r
\r
inst-settings-jvm-args-placeholder = f.eks. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Spil Vindue\r
\r
inst-settings-window-maximized = Start Maksimeret / Fuldskærm\r
\r
inst-settings-window-width = Vindue Bredde (px)\r
\r
inst-settings-window-height = Vindue Højde (px)\r
\r
inst-settings-console-title = Konsol & Konto\r
\r
inst-settings-console-inherit = Nedarv global\r
\r
inst-settings-console-yes = Ja\r
\r
inst-settings-console-no = Nej\r
\r
inst-settings-show-console = Vis konsol mens du kører\r
\r
inst-settings-auto-close-console = Auto-luk konsollen, når spillet afsluttes rent\r
\r
inst-settings-account-label = Foretrukken Konto\r
\r
inst-settings-account-global = Brug aktiv global konto\r
\r
inst-settings-env-title = Miljø Variabler\r
\r
inst-settings-env-desc = Brugerdefinerede miljøvariabler videregivet til Minecraft børneprocessen.\r
\r
inst-settings-env-key = Variabel Navn\r
\r
inst-settings-env-value = Værdi\r
\r
inst-settings-env-add = Tilføj Variabel\r
\r
inst-settings-env-empty = Ingen miljøvariabler pr. instans.\r
\r
inst-settings-commands-title = Start Kommandoer Og Kroge\r
\r
inst-settings-commands-warning = Sikkerhedsnote: Wrapper, pre-launch, og post-exit kommandoer udfører direkte med dine lokale brugerrettigheder. Indtast kun kommandoer du stoler på.\r
\r
inst-settings-wrapper-cmd = Indpakning Kommando\r
\r
inst-settings-wrapper-placeholder = fx gamemoderun eller mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = For-start Kommando\r
\r
inst-settings-prelaunch-placeholder = Kører før Minecraft starter (ikke-nul exit afbryder opstart)\r
\r
inst-settings-postexit-cmd = Kommando Efter Afgang\r
\r
inst-settings-postexit-placeholder = Kører efter Minecraft udgange\r
\r
inst-settings-commands-vars-hint = Tilgængelige variabler: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Instans Noter\r
\r
inst-settings-notes-desc = Personlige noter, modpack påmindelser eller server adresser for denne instans.\r
\r
inst-settings-notes-placeholder = Skriv noter til denne instans...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Optimér & deduplikér automatisk efter installationer\r
\r
cas-auto-deduplicate-desc = Kører ikke- blokerende baggrundsdeduplikering af mods/, ressourcepacks/, og shaderpacks/ i den globale CAS butik, når nulkopiering er aktiveret.\r
\r
security-partly-checked = Delvist Tjekket\r
\r
security-modgrade-lookup = Modgradér Opslag\r
\r
security-modgrade-lookup-title = Kør kontrol af modulprojekt opslag af API\r
\r
security-modgrade-looking-up = Ser op...\r
\r
security-modgrade-lookup-done = Modgrade opslag komplet ({ $count } element(er) kontrolleret).\r
\r
security-modgrade-lookup-failed = Modgradopslag mislykkedes.\r
\r
security-modgrade-view-page = Se på Modgrade\r
`;export{e as default};
