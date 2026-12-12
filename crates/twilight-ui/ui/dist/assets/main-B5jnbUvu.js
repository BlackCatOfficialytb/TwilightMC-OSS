const r=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Avbryt\r
\r
common-save = Spara\r
\r
common-close = Stäng\r
\r
common-open = Öppna\r
\r
common-reset = Reset\r
\r
common-restore = Återställ\r
\r
common-delete = Radera\r
\r
common-clear = Rensa\r
\r
common-copy = Kopiera\r
\r
common-rename = Döp om\r
\r
common-back = Tillbaka\r
\r
common-next = Nästa\r
\r
common-add = Lägg till\r
\r
common-retry = Försök igen\r
\r
common-refresh = Uppdatera\r
\r
common-loading = Laddar…\r
\r
common-unknown = okänd\r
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
common-custom = anpassad\r
\r
common-ok = Ok\r
\r
backend-unavailable = Tauri backend är inte tillgänglig i denna förhandsgranskning.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Varning\r
\r
alert-cancel = Avbryt\r
\r
alert-ok = Ok\r
\r
toast-dismiss = Klicka för att avfärda\r
\r
toast-region-label = Aviseringar\r
\r
toast-logs-copied = Loggar kopierade till urklipp.\r
\r
toast-copy-failed = Kopiering misslyckades: { $error}\r
\r
toast-launch-failed = Launch misslyckades: { $error}\r
\r
toast-renamed = Döp om till { $name}.\r
\r
toast-rename-failed = Namnbyte misslyckades: { $error}\r
\r
toast-exported-twpack = Exporterade { $name } som .twpack.\r
\r
toast-export-failed = Export misslyckades: { $error}\r
\r
toast-shortcut-created = Genväg skapad: { $path}\r
\r
toast-shortcut-failed = Genvägen misslyckades: { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Instanser\r
\r
nav-servers = Servrar & P2P\r
\r
nav-downloads = Nedladdningar\r
\r
nav-settings = Inställningar\r
\r
nav-accounts = Konton\r
\r
nav-add-instance = Lägg till instans\r
\r
nav-manage-accounts = Hantera konton\r
\r
nav-manage-signin = hantera och logga in\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Komprimera sidofält\r
\r
nav-back-instances-title = Tillbaka till instansbiblioteket\r
\r
mode-launcher = Lansering\r
\r
mode-client = Klient\r
\r
status-ready = Redo\r
\r
status-launching = Kör { $name }…\r
\r
status-launching-server = Kör { $name } → { $server }…\r
\r
status-launching-world = Kör { $name } → värld "{ $world }"…\r
\r
status-launch-failed = Starten misslyckades\r
\r
status-modpack-installed = Modpack installerat.\r
\r
status-instance-trash = Instans flyttad till papperskorgen.\r
\r
status-instance-deleted = Instans borttagen.\r
\r
status-moved-group = Flyttade { $name } till { $group}.\r
\r
status-ungrouped = { $name } är ungrouped.\r
\r
status-copied = Kopierade { $name}.\r
\r
status-copy-failed = Kopiering misslyckades: { $error}\r
\r
status-renamed = Döp om { $name } till { $newName}.\r
\r
status-exported = Exporterad till { $path}.\r
\r
status-packing = Förpackning med 7z…\r
\r
status-shortcut-created = Genväg skapad: { $path}\r
\r
status-instance-created = Exempel { $name } skapades.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Filväljaren är inte tillgänglig i detta bygge.\r
\r
status-java-saved = Java-inställningar sparade.\r
\r
status-folders-updated = Mappar uppdaterade.\r
\r
status-staging-cleaned = Mellanlagring rengöras.\r
\r
page-instances-title = Instanser\r
\r
page-instances-subtitle = Ditt bibliotek — öppna guiden eller släpp ett paket.\r
\r
page-servers-title = Servrar & P2P\r
\r
page-servers-subtitle = Skapa och kör lokala servrar med Minekube Connect-tunneln.\r
\r
page-downloads-title = Nedladdningar\r
\r
page-downloads-subtitle = Direkt nedladdningar mark i en senare milstolpe.\r
\r
header-back-instances = Tillbaka till instanser\r
\r
action-add-instance = Lägg till instans\r
\r
action-instance-folder = Instans mapp\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Inställningar\r
\r
filter-instances = Filtrera instanser…\r
\r
console-title = Konsollåda (realtidsloggar)\r
\r
console-running = kör\r
\r
console-clear = Rensa\r
\r
console-copy = Kopiera\r
\r
console-kill = Döda\r
\r
console-hide = Dölj\r
\r
console-collapse = Komprimera konsol\r
\r
console-expand = Expandera konsol\r
\r
console-collapse-short = Komprimera\r
\r
console-kill-title = Döda spelprocessen\r
\r
console-empty = Spelutdata visas här när du startar.\r
\r
console-kill-requested = döda begärda\r
\r
console-exit-code = Launcher upptäckte att processen hade avslutats, med avslutningskoden { $code }, eller 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Instanser\r
\r
grid-no-match = Inga instanser matchar "{ $query}".\r
\r
grid-empty-title = Inga instanser ännu\r
\r
grid-empty-body = Skapa en från en versionslista eller släpp en .mrpack / .twpack in i guiden.\r
\r
grid-add = Lägg till instans\r
\r
instance-never-played = Spelas aldrig\r
\r
instance-menu = Meny\r
\r
instance-play = Spela\r
\r
instance-edit = Redigera instans\r
\r
instance-open-folder = Öppna mapp\r
\r
instance-view-logs = Visa loggar\r
\r
instance-delete = Radera\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, spelade senast på { $date }, spelade totalt för { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } installerad\r
\r
instance-name = Instans namn\r
\r
## Instance context panel\r
\r
ctx-aria = Valda instansdetaljer\r
\r
ctx-close-title = Stäng panel (Esc)\r
\r
ctx-close-aria = Tydlig markering och stäng instanspanelen\r
\r
ctx-change-icon-title = Ändra instans-ikon\r
\r
ctx-change-icon-aria = Ändra ikonen för denna instans\r
\r
ctx-rename-title = Döp om instans\r
\r
ctx-rename-aria = Döp om instans\r
\r
ctx-group = Grupp\r
\r
ctx-launch-title = Starta { $name}\r
\r
ctx-launch-running = Ett spel körs redan\r
\r
ctx-kill-title = Stoppa det pågående spelet\r
\r
ctx-change-group-title = Flytta denna instans till en annan grupp\r
\r
ctx-group-none = Ingen grupp\r
\r
ctx-new-group = Ny grupp…\r
\r
ctx-add-group = Lägg till\r
\r
ctx-folder-title = Öppnar instans-mappen\r
\r
ctx-folder-unknown = Okänd lagring\r
\r
ctx-export-zip-title = Exportera denna instans som en .zip\r
\r
ctx-export-twpack-title = Exportera denna instans som en komprimerad .twpack (7z)\r
\r
ctx-copy-title = Klona denna instans\r
\r
ctx-shortcut-title = Skapa en genväg på skrivbordet som startar den här instansen\r
\r
action-launch = Starta\r
\r
action-kill = Döda\r
\r
action-edit = Redigera\r
\r
action-change-group = Ändra grupp\r
\r
action-folder = Mapp\r
\r
action-export = Exportera\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Kopiera\r
\r
action-delete = Radera\r
\r
action-shortcut = Skapa genväg\r
\r
action-rename = Döp om\r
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
        [one] { $minutes } minut\r
       *[other] { $minutes } minuter\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } second\r
       *[other] { $seconds } sekunder\r
    }\r
\r
## Client mode\r
\r
client-no-account = Inget konto valt\r
\r
client-no-account-body = Välj eller skapa ett konto för att se din karaktär här.\r
\r
client-open-accounts = Öppna kontoansvarig\r
\r
client-skin-title = Byt ut skalet PNG\r
\r
client-cape-title = Byt ut udden PNG\r
\r
client-reset-title = Tillbaka till standardutseendet\r
\r
client-skin = Hud…\r
\r
client-cape = Kap…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Snabb lansering\r
\r
client-no-instances = Inga instanser ännu\r
\r
client-console-title = Öppna konsollådan\r
\r
client-console = Konsol\r
\r
client-launch = LAUNKA SPEL\r
\r
client-game-running = SPELRÅNG…\r
\r
client-no-instance = ingen instans vald\r
\r
client-my-servers = Mina servrar\r
\r
client-servers-note = bara du bestämmer vad som bor här\r
\r
client-join = Gå med\r
\r
client-join-title = Gå med { $address } med { $instance}\r
\r
client-remove-pin = Ta bort från mina servrar\r
\r
client-no-pins = Inga fästa servrar ännu — lägg till en nedan.\r
\r
client-pin-name = Namn\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = Fäst\r
\r
client-pin-invalid = Adressen måste vara ett värdnamn (valfritt värd:port).\r
\r
accounts-overview = Översikt\r
\r
accounts-add = Lägg till konto\r
\r
accounts-saved = Sparade konton\r
\r
accounts-sections-aria = Konton sektioner\r
\r
accounts-overview-title = Konto översikt\r
\r
accounts-overview-desc = Karaktären lanserar användning, med mössa/jackan ytterlager ingår.\r
\r
accounts-preview-title = Förhandsgranska { $name}\r
\r
accounts-active-badge = AKTIV\r
\r
accounts-uuid = Profil UUID\r
\r
accounts-skin-source = Skinn källa\r
\r
accounts-cape = Kappa\r
\r
accounts-renewable = Förnybar token\r
\r
accounts-skin-default = standard (Steve/Alex)\r
\r
accounts-skin-custom = anpassat skal\r
\r
accounts-cape-custom = anpassad cape\r
\r
accounts-none = ingen\r
\r
accounts-token-yes = ja — tyst uppdatering tillgänglig\r
\r
accounts-token-no = nej\r
\r
accounts-empty-title = Ännu inga konton\r
\r
accounts-empty-body = Lägg till en offline-profil, logga in med Ely.by eller Microsoft, eller peka på valfri anpassad Yggdrasil-server — allt lever i avsnittet Lägg till konto.\r
\r
accounts-add-one = Lägg till ett konto\r
\r
accounts-add-title = Lägg till konto\r
\r
accounts-add-desc = Offline-profiler, Ely.by (webbläsare eller enhetskod), Microsoft och anpassade Yggdrasil-servrar.\r
\r
accounts-saved-title = Sparade konton\r
\r
accounts-saved-desc = Ställ in den aktiva profilen, förnya tokens tyst, redigera skinn — eller ta bort konton.\r
\r
account-type-offline = Offline\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Hud & udde\r
\r
account-refresh-title = Förnya detta kontos token tyst\r
\r
account-refreshing = Uppdaterar…\r
\r
account-refresh = Uppdatera token\r
\r
account-set-active = Ange aktiv\r
\r
account-remove = Radera\r
\r
accounts-remove-confirm-title = Ta bort { $name}?\r
\r
accounts-remove-confirm = Detta konto och dess sparade huddata kommer att tas bort från launchern. Du kan lägga till det igen senare.\r
\r
accounts-removed = Konto borttaget\r
\r
account-no-accounts = Inga konton ännu — lägg till en ovan.\r
\r
account-skin-label = Utseende:\r
\r
account-cape-label = Kap:\r
\r
account-editor-save = Spara\r
\r
account-editor-clear = Rensa\r
\r
choose-skin = Välj ett skin PNG\r
\r
choose-cape = Välj en cape PNG\r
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
signin-tab-custom = Anpassad\r
\r
signin-offline-placeholder = Offline användarnamn (3-16 bokstäver, siffror, _)\r
\r
signin-offline-uuid = JVM UUUID v3 förhandsgranskning:\r
\r
signin-offline-note = Inget lösenord, ingen validering — spelet körs som detta användarnamn med en deterministisk offline UUUID.\r
\r
signin-add = Lägg till\r
\r
signin-ms = Logga in med Microsoft\r
\r
signin-ms-note = En enhetskod öppnar inloggningen på microsoft.com/link — inget lösenord går någonsin in i launchern.\r
\r
signin-requesting = Begär en enhetskod…\r
\r
signin-enter-code = Ange denna kod vid\r
\r
signin-device-code = Enhetskod\r
\r
signin-copied = Kopierad\r
\r
signin-copy-code = Kopiera kod\r
\r
signin-restart = Starta om\r
\r
signin-waiting = Väntar på att du ska slutföra inloggningen i…\r
\r
signin-signed-in = Inloggad - konto sparat.\r
\r
signin-ely-done = Inloggad - Ely.by kontot sparas och är aktivt.\r
\r
signin-another = Logga in ett annat konto\r
\r
signin-ely-title = Logga in med Ely.by\r
\r
signin-ely-browser = Logga in med webbläsaren (rekommenderas)\r
\r
signin-ely-waiting = Väntar på webbläsaren…\r
\r
signin-ely-browser-note = Öppnar account.ely.by i din webbläsare och returnerar automatiskt — inget lösenord någonsin kommer in i launchern.\r
\r
signin-ely-device = Använd en enhetskod istället\r
\r
signin-ely-open = Öppna sidan\r
\r
signin-ely-classic = Klassisk inloggning (fallback) — användarnamn & lösenord\r
\r
signin-ely-classic-note = Din hud, cape och UUID kommer direkt från Ely.by. Startar injicera SHA-256 verifierade authlib-injektoragent som syftar till authserver.ely.by — ingen URL att konfigurera.\r
\r
signin-username-email = Ely.by användarnamn eller e-post\r
\r
signin-password = Lösenord\r
\r
signin-signing-in = Loggar in…\r
\r
signin-sign-in = Logga in\r
\r
signin-custom-url = Server-URL (authlib-injektor)\r
\r
signin-custom-username = Användarnamn (3-16 bokstäver, siffror, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Kap PNG:\r
\r
signin-add-custom = Lägg till anpassat konto\r
\r
signin-custom-note = Launcher automatiskt hämtar SHA-256 verifierade authlib-injektoragent till <shared>/libraries/ vid nästa lansering av detta konto.\r
\r
## Settings\r
\r
settings-sections-aria = Inställningar sektioner\r
\r
settings-back-title = Tillbaka till instansbiblioteket\r
\r
settings-appearance = Utseende\r
\r
settings-java = Java & minne\r
\r
settings-horizon = Horizon Motor\r
\r
settings-storage = Mappar\r
\r
settings-api = Tjänster\r
\r
settings-accessibility = Tillgänglighet\r
\r
settings-about = Om & Uppdateringar\r
\r
settings-accounts-title = Öppna sidan för dedikerade konton\r
\r
settings-appearance-title = Utseende\r
\r
settings-appearance-desc = Temaläge och accent som återger hela launcher.\r
\r
settings-theme = Tema\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Mörk mark\r
\r
settings-light-ground = Lätt jord\r
\r
settings-accent = Accent färg\r
\r
settings-icon-pack = Ikon pack\r
\r
settings-icon-pack-desc = Den glyph som används över bärraketen. Flytande (Auto) följer temat.\r
\r
pack-hint-fluent-auto = Freesm flytande · följer temat\r
\r
pack-hint-fluent = Freesm Flytande · ljust bläck\r
\r
pack-hint-fluent_dark = Freesm Flytande · vitt bläck\r
\r
pack-hint-breeze_dark = Prism · KDE Breeze mörk\r
\r
pack-hint-breeze_light = Prism · KDE Breeze ljus\r
\r
pack-hint-pe_colored = Prisma · fullfärg PE\r
\r
pack-hint-twemoji = Emoji glyfer · det klassiska utseendet\r
\r
theme-preset-twilight-dark = Skymning Mörk\r
\r
theme-preset-twilight-light = Skymning Ljus\r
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
theme-preset-gruvbox-dark = Mörk Gruvbox\r
\r
theme-preset-gruvbox-light = Gruvbox ljus\r
\r
theme-preset-high-contrast = Hög kontrast\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Flytande ljus\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Bris mörk\r
\r
icon-pack-breeze_light = Bris ljus\r
\r
icon-pack-pe_colored = Prisma PE färgad\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Skapa ett anpassat tema\r
\r
settings-custom-theme-desc = Bygg din egen palett; det bor i denna webbläsare och ansluter rutnätet ovan.\r
\r
settings-theme-name = Tema namn\r
\r
settings-ground-type = Typ av mark\r
\r
settings-dark = Mörk\r
\r
settings-light = Ljus\r
\r
settings-token-bg1 = Täcke\r
\r
settings-token-bg2 = Yta\r
\r
settings-token-bg3 = Subtila\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Text\r
\r
settings-token-fg2 = Tystad text\r
\r
settings-token-accent1 = Accent\r
\r
settings-token-accent2 = Stjärnans accent\r
\r
settings-token-color-label = { $label } färg\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Klona aktivt tema\r
\r
settings-save-theme = Spara tema\r
\r
settings-import-export = Importera / exportera\r
\r
settings-theme-json = Klistra in ett exporterat tema JSON här\r
\r
settings-export-draft = Exportera utkast\r
\r
settings-import-json = Importera från JSON\r
\r
settings-clone-title = Kopiera det aktiva temats färger till byggaren\r
\r
settings-export-title = Skriver byggarens utkast till fältet\r
\r
settings-import-title = Sparar JSON i fältet som ett anpassat tema och tillämpar det\r
\r
settings-custom-loaded = Laddade det aktiva temat tokens — tweak och spara.\r
\r
settings-theme-saved = Sparade ”{ $name}”.\r
\r
settings-theme-deleted = Tema borttaget.\r
\r
settings-theme-exported = Tema JSON skriven nedan — kopiera den för att dela.\r
\r
settings-theme-expected = Förväntade sig ett temaobjekt.\r
\r
settings-theme-imported = Importerade ”{ $name}”.\r
\r
settings-theme-import-failed = Importen misslyckades: { $error}\r
\r
settings-delete-theme = Ta bort { $name}\r
\r
settings-language = Språk\r
\r
settings-language-desc = Välj språk för launcher. Ändringar gäller omedelbart.\r
\r
language-en-US = Svenska (US)\r
\r
language-vi-VN = Tie<unk> <unk> ng Vie<unk> t (pågår)\r
\r
settings-language-translations-title = Hjälp till att översätta TwilightMC\r
\r
settings-language-fluent-desc = Alla strängar är Project Fluent .ftl filer i lokaler/<lang>/main.ftl. Översättningar är community-drivna på Crowdin — saknade språk faller tillbaka till engelska.\r
\r
settings-crowdin = Översätt på Crowdin\r
\r
settings-java-title = Java & minne\r
\r
settings-java-desc = Vilken JVM kör spelet och hur mycket minne det får.\r
\r
settings-java-runtime = Körtid för Java\r
\r
settings-java-auto = Automatisk upptäckt (rekommenderas)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Anpassad — { $path}\r
\r
settings-java-probing = Probing system rötter…\r
\r
settings-java-none = Inga körtider upptäckta.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Bläddra / Lägg till anpassad Java…\r
\r
settings-java-checking = Kontrollerar…\r
\r
settings-java-apply = Tillämpa\r
\r
settings-java-active = Aktiv körtid:\r
\r
settings-java-auto-lower = Auto-upptäckt\r
\r
settings-java-not-applied = (val tillämpas inte än)\r
\r
settings-java-added = Lade till Java { $major } ({ $version})\r
\r
settings-java-applied = Tillämpad. Startar kommer att använda denna körtid.\r
\r
settings-java-reverted = Återgått till auto-upptäckt.\r
\r
settings-java-active-badge = aktiv\r
\r
settings-memory-title = Fördelning av minne\r
\r
settings-memory-hint = 0 = launcher default. Rekommenderat: 2048–4096.\r
\r
settings-save-java = Spara Java-inställningar\r
\r
settings-gc-preset = Förinställd sophämtare\r
\r
settings-gc-default = Standard (JVM standard)\r
\r
settings-gc-auto = Auto (smart)\r
\r
settings-gc-zgc = Generell ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = Aikars G1GC\r
\r
settings-gc-custom = Anpassad\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Live JVM-flaggor förhandsgranskning\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Välj en Java körbar\r
\r
filter-java = Java\r
\r
settings-horizon-title = Horizon Motor\r
\r
settings-horizon-desc = Den infödda rost motorn. Instanser som skapats med Horizon Loader kör vaniljvärldar utan JVM; launchern laddar ner och verifierar Mojangs tillgångar i den delade butiken innan varje lansering. Den binära är aldrig buntas — peka launcher på din egen bygga.\r
\r
settings-horizon-store = horizon-resources/ + tillgångar/objekt/…\r
\r
settings-horizon-binary = Horisont binär\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (tom = inte konfigurerad)\r
\r
settings-horizon-browse = Bläddra…\r
\r
settings-horizon-save = Spara\r
\r
settings-horizon-configured = Konfigurerad\r
\r
settings-horizon-not-configured = Inte konfigurerad\r
\r
settings-horizon-missing = (filen hittades inte)\r
\r
settings-horizon-saved = Sparad. Horisontininstanser kommer att starta med denna binär.\r
\r
settings-horizon-cleared = Rensad. Horisont instanser kan inte starta förrän en binär är inställd.\r
\r
settings-horizon-contract = Starta kontrakt:\r
\r
settings-horizon-contract-note = Horizon utgångar strömmar in i konsollådan; att stoppa motorn använder samma process-träd döda som Java fall.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Identifiera installerad\r
\r
settings-horizon-detected = Upptäckta byggen\r
\r
settings-horizon-none-detected = Ingen lokal byggnation hittades.\r
\r
settings-horizon-use = Använd\r
\r
settings-horizon-releases = Tillgängliga utgåvor\r
\r
settings-horizon-latest = Senaste stabila\r
\r
settings-horizon-install = Installera utgåva\r
\r
settings-horizon-installed = Installerad { $tag }. Det är nu den aktiva Horizon binären.\r
\r
settings-horizon-no-platform = Det finns ingen publicerad bygg för denna plattform.\r
\r
dev-mode-unlocked = Utvecklarläget är upplåst.\r
\r
settings-dev-title = Utvecklare\r
\r
settings-dev-desc = Avancerade diagnostik- och felsökningsverktyg för launcher och mod utvecklare. Förändringar här påverkar varje JVM-lansering.\r
\r
settings-dev-hint = TwilightMC version\r
\r
settings-dev-mode = Utvecklarläge\r
\r
settings-dev-mode-desc = Avslöjer utvecklarverktyg och möjliggör WebView inspektor genväg (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modding & Debugging\r
\r
settings-dev-jdwp = JDWP avlusare (JVM startar)\r
\r
settings-dev-jdwp-port = JDWP port\r
\r
settings-dev-mixin = Export av felsökningar + loggning av verbose\r
\r
settings-dev-filesystem = Filsystem & CAS diagnostik\r
\r
settings-dev-symlinks = Oprivilegierade symlänkar\r
\r
settings-dev-symlinks-na = Ej tillämplig på denna plattform\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Länk strategi\r
\r
settings-dev-refresh = Uppdatera diagnostik\r
\r
settings-dev-storage = Lagring och mellanlagring\r
\r
settings-dev-inspect-config = Inspektera twilight_config.json\r
\r
settings-dev-config-title = Raw launcher konfiguration\r
\r
settings-dev-close = Stäng\r
\r
dev-actions-title = Åtgärder för utvecklare\r
\r
dev-copy-command = Kopiera Raw Launch-kommando\r
\r
dev-copy-id = Kopiera instans ID / Slug\r
\r
dev-copy-path = Kopiera lagringssökväg\r
\r
dev-copied-command = Rå startkommando kopierat.\r
\r
dev-copied-id = Instans ID kopierad.\r
\r
dev-copied-path = Lagringssökväg kopierad.\r
\r
settings-choose-horizon = Välj Horizon motor binär\r
\r
filter-executable = Körbar\r
\r
settings-folders-title = Mappar\r
\r
settings-folders-desc = Om instanser, bibliotek, moddar och nedladdningar lever. Blanka ingångar hålla standard under appens datamapp.\r
\r
cas-title = Globala CAS & nollkopieringslänkar\r
\r
cas-desc = En delad innehållsadress butik (uv-stil) deduplicerar mod burkar över instanser medan lanseringen fortsätter att arbeta — mods länk in från CAS istället för att duplicera.\r
\r
cas-enable = Använd CAS hardlinks/symlinks/junctions\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = CAS-storlek: { $size}\r
\r
cas-refresh = Uppdatera\r
\r
cas-optimize = Optimera & Deduplicera instanser\r
\r
cas-done-deduplicate = Optimerad { $files } fil(er) — återvunnen { $size}.\r
\r
cas-gc = Rensa oanvänd cache (GC)\r
\r
cas-done-gc = Tog bort { $count } oanvända CAS-blob(s) ({ $size } återkallade).\r
\r
settings-app-data = App datamapp\r
\r
settings-open-app-data = Öppna appdatamappen i filutforskaren\r
\r
settings-folder-default = (standard)\r
\r
settings-folder-custom = (anpassad)\r
\r
settings-folder-reset-title = Tillbaka till standard app-data underkatalog\r
\r
settings-folder-pick = Välj en katalog\r
\r
settings-folder-open = Öppna den här mappen i utforskaren\r
\r
settings-staging = Utmärkelse: { $path}\r
\r
settings-purge = Rensa mellanlagring\r
\r
settings-purge-title = Rensar mellanlagring området\r
\r
settings-purge-running = Otillgänglig medan ett spel körs\r
\r
settings-folder-instances = Instanser\r
\r
settings-folder-instances-hint = Instansbibliotek; antar en befintlig Prism eller FreesmLauncher butik när den finns\r
\r
settings-folder-shared = Delade bibliotek & tillgångar\r
\r
settings-folder-shared-hint = Konstnärsbiblioteket lanserar dra från\r
\r
settings-folder-versions = Versioner\r
\r
settings-folder-versions-hint = Version metadata & burkar\r
\r
settings-folder-mods = Mods\r
\r
settings-folder-mods-hint = Mapp för Central mods / cache\r
\r
settings-folder-icons = Ikoner\r
\r
settings-folder-icons-hint = Egna instans-ikoner\r
\r
settings-folder-java = Java körtider\r
\r
settings-folder-java-hint = Auto-hämtad Java\r
\r
settings-folder-skins = Skinn\r
\r
settings-folder-skins-hint = Lokala skinn & gratis capes butik\r
\r
settings-folder-downloads = Nedladdningar\r
\r
settings-folder-downloads-hint = Nedladdningar & tillfällig mellanlagring\r
\r
settings-folder-servers = Servrar\r
\r
settings-folder-servers-hint = Serverhanterarens rot (en mapp per server)\r
\r
settings-api-title = Tjänster\r
\r
settings-api-desc = Valfria nycklar för tredje parts API:er. launchern fungerar helt utan dem — varje standardflöde är nyckelfri.\r
\r
settings-cf-key = CurseForge API-nyckel\r
\r
settings-cf-configured = (konfigurerad)\r
\r
settings-cf-not-set = (ej angiven)\r
\r
settings-cf-desc = Valfritt: få din egen nyckel från CurseForge för Studios, eller få en via Freesm Launcher om du föredrar. Används av webbläsaren CurseForge i appen och för att automatiskt ladda ner moddar från importerade CurseForge paket, sparade lokalt och aldrig buntade.\r
\r
settings-cf-enabled = Aktivera CurseForge integration\r
\r
settings-cf-enabled-hint = Stänger av alla CurseForge API-samtal. Keyless import och Modrinth nedladdningar fortsätter att fungera.\r
\r
settings-cf-get-key = Få din CurseForge API-nyckel på console.curseforge.com\r
\r
settings-cf-placeholder-saved = •••••••••••••• (sparad – klistra in en ny nyckel för att ersätta)\r
\r
settings-cf-placeholder = Klistra in din CurseForge API-nyckel\r
\r
settings-cf-save-title = Spara CurseForge API-nyckel (blankt rensar den)\r
\r
settings-cf-saved = Sparad. Importerade CurseForge paket kommer att lösa sina mod nedladdningar.\r
\r
settings-cf-cleared = Rensad. Flödet med nollnyckel (Modrinth core mods + manuell import) förblir aktivt.\r
\r
settings-a11y-title = Tillgänglighet\r
\r
settings-a11y-desc = Hjälpmedel profiler som anpassar förslag, installerar och pre-launch setup för skärmläsare och bildtextanvändare.\r
\r
settings-blind-title = Blind läge\r
\r
settings-blind-desc = Skärmläsare och ljudnavigering. Förslag Minecraft Access och rumsliga-ljud-mods på Fabric; Tyg rekommenderas starkt över Vanilla eller Horizon.\r
\r
settings-blind-aria = Blind Mode (skärmläsare och ljudnavigering): föreslår Minecraft Access på tyg och rekommenderar tyg över Vanilla eller Horizon\r
\r
settings-blind-toggle = Växla blind-läge\r
\r
settings-deaf-title = Döva läge\r
\r
settings-deaf-desc = Stängda bildtexter och visuella ljud ledtrådar. Genomför showUndertexter:true in options.txt före varje lansering och föreslår visuell-ljud Tyg mods.\r
\r
settings-deaf-aria = Döva läge (stängda bildtexter och visuella ljud ledtrådar): upprätthåller showUndertexter sant in options.txt före lanseringen och föreslår visuell-ljud Fabric mods\r
\r
settings-deaf-toggle = Växla dövläge\r
\r
settings-a11y-status = Blindläge är { $blind }. Dövläget är { $deaf}.\r
\r
settings-about-title = Om & Uppdateringar\r
\r
settings-about-desc = Bygg info och projektlänkar.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Utgåvor (stabila versioner)\r
\r
settings-report = Rapportera ett problem\r
\r
settings-kofi = Stöd för Ko-fi\r
\r
settings-about-footer = En öppen källkod Minecraft bärraket. Vanilla, tyg och quilt idag, fler lastare landar i senare milstolpar.\r
\r
## Edit instance\r
\r
edit-sections-aria = Instans sektioner\r
\r
edit-back = Tillbaka till startsidan\r
\r
edit-components = Versionskomponenter\r
\r
edit-mods = Mods\r
\r
edit-screenshots = Skärmdumpar\r
\r
edit-logs = Loggar\r
\r
edit-settings = Inställningar\r
\r
edit-components-title = Versionskomponenter\r
\r
edit-components-desc = Versionsstack den här instansen startar med.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Loader: { $loader}\r
\r
edit-components-last = Senast spelad: { $date}\r
\r
edit-components-never = aldrig\r
\r
edit-components-future = Versionskomponentbyte (upp/nedgradera med progression) landar i en senare milstolpe.\r
\r
edit-mods-desc = Varje jar i den här instansens mods-mapp; växlar döper om den på plats.\r
\r
edit-mods-installed = Installerad ({ $count})\r
\r
edit-filter-mods = Filtret installerade mods…\r
\r
edit-get-more-mods-title = Bläddra och installera moddar direkt från Modrinth\r
\r
edit-get-more-mods = Få fler Mods\r
\r
edit-enable = Aktivera\r
\r
edit-disable = Inaktivera\r
\r
edit-delete-mod = Ta bort { $name}\r
\r
edit-mods-loading = Laddar mods…\r
\r
edit-mods-empty = Inga moddar installerade — använd Lägg till Mod för att plocka .jar-filer, eller få fler Mods.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Öppna Mods Mapp\r
\r
edit-open-mods-title = Öppnar mappen instans moddar\r
\r
edit-worlds = Världar\r
\r
edit-worlds-title = Världar\r
\r
edit-worlds-desc = Enspelarvärldar i minecraft/sparar. Säkerhetskopior är zip-arkiv i exempelvis säkerhetskopieringsmapp.\r
\r
worlds-installed = Världar ({ $count})\r
\r
worlds-launch = Spela\r
\r
worlds-launch-title = Starta spelet rakt in i { $name}\r
\r
worlds-backup = Säkerhetskopiera\r
\r
worlds-backup-title = Zips { $name } in i säkerhetskopieringsmappen\r
\r
worlds-backup-done = Säkerhetskopierade { $name } → { $path}\r
\r
worlds-loading = Laddar världar…\r
\r
worlds-empty = Inga världar ännu – skapa en i spelet och den dyker upp här.\r
\r
worlds-backups = Säkerhetskopior ({ $count})\r
\r
worlds-backups-empty = Inga säkerhetskopior ännu — använd Backup för att zippa en värld.\r
\r
worlds-open-backups = Öppna säkerhetskopieringsmappen\r
\r
worlds-open-backups-title = Öppnar instans säkerhetskopieringsmappen\r
\r
worlds-restore-title = Återställer världen inuti { $name } tillbaka till mappen sparar\r
\r
worlds-restore-confirm-title = Återställ denna säkerhetskopia?\r
\r
worlds-restore-confirm = Återställa världen inuti { $name } ersätter den nuvarande världsmappen med samma namn. Spelet bör inte köras.\r
\r
worlds-restore-done = Återställde världen från { $name}.\r
\r
edit-resourcepacks = Resurspaket\r
\r
edit-resourcepacks-title = Resurspaket\r
\r
edit-resourcepacks-desc = Paketarkiv i minecraft/resourcepacks, nyaste först.\r
\r
edit-shaderpacks = Shader paket\r
\r
edit-shaderpacks-title = Shader paket\r
\r
edit-shaderpacks-desc = Shader arkiv i minecraft/shaderpacks, nyaste först.\r
\r
packs-installed = Installerad ({ $count})\r
\r
packs-loading = Laddar paket…\r
\r
packs-empty = Inga paket ännu — ladda ner en från Modrinth eller importera en .zip.\r
\r
packs-browse-packs = Bläddra i resurspaket på Modrinth\r
\r
packs-browse-shaders = Bläddra Shader Packs på Modrinth\r
\r
packs-browse-title = Söker Modrinth efter paket som är kompatibla med denna version\r
\r
packs-add = Importera .zip…\r
\r
packs-add-title = Välj arkiv för att importera\r
\r
packs-open-packs = Öppna mapp för resurspaket\r
\r
packs-open-packs-title = Öppnar mappen resourcepacks\r
\r
packs-open-shaders = Öppna Shader Packs mapp\r
\r
packs-open-shaders-title = Öppnar mappen shaderpacks\r
\r
packs-download = Hämta\r
\r
packs-download-title = Hämtar det valda paketet i packmappen\r
\r
packs-downloaded = Nedladdad { $name}.\r
\r
packs-delete-confirm-title = Ta bort detta paket?\r
\r
packs-delete-confirm = Tar bort { $name } från paketmappen för gott.\r
\r
packs-fonts-confirm-title = Resurspaket innehåller typsnitt\r
\r
packs-fonts-confirm =\r
    { $name } innehåller { $count } { $count ->\r
        [one] fontfil\r
       *[other] fontfiler\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 och nyare kan köra kod från ett illasinnat .ttf-teckensnitt i ett resurspaket (Minecraft2Shell). Importera bara paket du litar på.\r
\r
packs-fonts-confirm-action = Importera ändå\r
\r
packs-fonts-cancelled = Importen avbruten: { $name } innehåller typsnitt och kopierades inte.\r
\r
screenshots-copy-image = Kopiera bild\r
\r
screenshots-copy-path = Kopiera sökväg\r
\r
screenshots-copied-image = Bilden har kopierats till urklipp.\r
\r
screenshots-copied-path = Sökväg kopierad till urklipp.\r
\r
screenshots-open-folder = Öppna mapp\r
\r
screenshots-copy-image-error = Skärmdump är inte laddad än.\r
\r
screenshots-preview-unavailable = Förhandsgranska ej tillgänglig\r
\r
logs-copy-log = Kopiera logg\r
\r
logs-copied-log = Logga kopierad till urklipp.\r
\r
logs-empty-content = (tom loggfil)\r
\r
logs-select-hint = Välj en logg eller kraschrapport för att se dess innehåll.\r
\r
screenshots-delete-confirm-title = Ta bort denna skärmdump?\r
\r
screenshots-delete-confirm = Tar bort { $name } från skärmdumpsmappen för gott.\r
\r
screenshots-deleted = Skärmdump borttagen.\r
\r
edit-screenshots-title = Skärmdumpar\r
\r
edit-screenshots-desc = Varje PNG i minecraft/skärmdumpar, nyaste först.\r
\r
edit-screenshots-loading = Laddar skärmdumpar…\r
\r
edit-screenshots-empty = Inga skärmdumpar ännu — tryck på F2 i spelet för att fånga en.\r
\r
edit-open-screenshots = Öppna skärmdumpsmapp\r
\r
edit-open-screenshots-title = Öppnar mappen skärmdumpar\r
\r
edit-logs-title = Loggar\r
\r
edit-logs-desc = Logga filer i minecraft/loggar, nyaste först. Live spelutmatning renderas i konsollådan.\r
\r
edit-logs-loading = Laddar loggar…\r
\r
edit-logs-empty = Inga loggfiler ännu — loggar visas efter den första starten.\r
\r
edit-open-log-title = Öppnar denna loggfil\r
\r
edit-open-console = Öppna konsolen\r
\r
edit-open-logs = Öppna Loggmapp\r
\r
edit-open-logs-title = Öppnar loggmappen\r
\r
edit-open-crash-reports = Kraschrapporter\r
\r
edit-open-crash-reports-title = Öppnar mappen kraschrapporter\r
\r
edit-settings-title = Inställningar för instans\r
\r
edit-settings-desc = Displayen på disken för denna instans.\r
\r
edit-name = Instans namn\r
\r
edit-name-desc = Visningsnamnet över rutnätet och kontextpanelen; mapp-id förblir satt.\r
\r
edit-game-folder = Spelmapp: { $path}\r
\r
edit-mods-folder = Mods folder: { $path}\r
\r
edit-icon-title = Instans ikon\r
\r
edit-icon-desc = Välj en buntad launcher ikon, en Twemoji, eller en anpassad bild.\r
\r
edit-change-icon = Ändra ikon…\r
\r
edit-export-title = Exportera\r
\r
edit-export-desc = En .zip håller varje fil ordagrant. A . wpack är ett 7z paket med mods, konfigurationer, resurs och shader paket — loggar, kraschrapporter och infödda hoppas över.\r
\r
edit-export-zip = Exportera .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Varning (avancerade användare)\r
\r
edit-cleanroom-body = CleanroomMC körs 1.12.2 på moderna Java (21+). Använd INTE det om du inte förstår hur det fungerar — det är benäget att krascha och bara en begränsad delmängd av Forge mods stödja det.\r
\r
edit-future = Byta namn, lastare byta och per instans java åsidosätter mark i en senare milstolpe; använd kontextpanelen för grupper och kopior.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] är\r
       *[other] är\r
    } är inte installerade ännu — rekommenderas för din tillgänglighetsprofil. Obligatoriska beroenden (t.ex. Fabric API) installeras automatiskt.\r
\r
edit-assist-install = Installera rekommenderade tillgänglighetsmoduler\r
\r
edit-assist-installing = Installerar…\r
\r
edit-assist-installed = Tillgänglighetsmoddar installerade.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Släpp\r
\r
wizard-type-snapshots = Snapshots\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Experiment\r
\r
wizard-loader-none = Ingen\r
\r
wizard-choose-icon = Välj en instans-ikon\r
\r
wizard-change = Ändra\r
\r
wizard-icon = Ikon\r
\r
wizard-instance-name-version = Instansnamn ({ $version})\r
\r
wizard-instance-name = Instans namn\r
\r
wizard-group = Grupp\r
\r
wizard-no-group = Ingen grupp\r
\r
wizard-loading-versions = Laddar versionslista…\r
\r
wizard-retry = Försök igen\r
\r
wizard-type-release = Släpp\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Alfa\r
\r
wizard-type-experiment = Experiment\r
\r
wizard-version = Version\r
\r
wizard-released = Släppt\r
\r
wizard-type = Typ\r
\r
wizard-latest = senaste\r
\r
wizard-no-versions = Inga versioner matchar detta filter.\r
\r
wizard-search = Sök versioner…\r
\r
wizard-shown = { $count } visas\r
\r
wizard-types = Typer\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Den här mod laddaren stöds inte ännu.\r
\r
wizard-no-loader = Ingen mod laddare är vald.\r
\r
wizard-horizon-note = Native Rust motor: lanserar vaniljvärldar utan Java, med hjälp av den verifierade tillgångsbutiken. Ställ in den binära sökvägen för Horizon i Inställningar > Horizon Engine innan den första startas.\r
\r
wizard-cleanroom-title = Varning (avancerade användare)\r
\r
wizard-cleanroom-body = CleanroomMC körs 1.12.2 på moderna Java (21+). Använd INTE det om du inte förstår hur det fungerar — det är benäget att krascha och bara en begränsad delmängd av Forge mods stödja det.\r
\r
wizard-cleanroom-version = Renrum kör bara Minecraft 1.12.2 — välj den versionen för att fortsätta.\r
\r
wizard-legacy-warning = Äldre Fabric mål Minecraft { $version } och äldre; nyare versioner bör använda vanlig Fabric.\r
\r
wizard-legacy-recommended = Minecraft { $version } predates modern Fabric — Legacy Fabric är den rekommenderade laddaren för det.\r
\r
wizard-blind-notice = Blindläge Observera: Vanilla Minecrafts inbyggda Skärmläsare saknar 3D-världsnavigering och blockinspektion. Vi rekommenderar starkt att du väljer Tyg eller Quilt med Minecraft Access.\r
\r
wizard-a11y-mods = Tillgänglighet mods\r
\r
wizard-a11y-installed = Installeras direkt efter att instansen skapats.\r
\r
wizard-a11y-qfapi = Beroenden löser sig genom QFAPI.\r
\r
wizard-loader-version = Ladda version\r
\r
wizard-loading-builds = Laddar byggen…\r
\r
wizard-build-placeholder = version (tom = senaste stabila)\r
\r
wizard-build-unavailable = Bygg lista otillgänglig — skriv en version.\r
\r
wizard-latest-stable = Senaste stabila\r
\r
wizard-unstable = (instabil)\r
\r
wizard-help = Hjälp\r
\r
wizard-help-title = Öppnar projektet README\r
\r
wizard-selected = Selected Minecraft { $version}\r
\r
wizard-pick = Välj en version för att fortsätta\r
\r
wizard-create-title = Skapa instansen\r
\r
wizard-creating = Skapar…\r
\r
wizard-warning-icon = Instans skapad, men ikonen kunde inte tillämpas: { $error}\r
\r
wizard-warning-group = Instans skapad, men gruppen kunde inte anges: { $error}\r
\r
wizard-warning-group-append = Gruppen kunde inte anges: { $error}\r
\r
wizard-warning-mod = Instans skapad, men { $mod } kunde inte installeras: { $error}\r
\r
wizard-warning-mod-append = { $mod } kunde inte installeras: { $error}\r
\r
wizard-platforms-aria = Instans källor\r
\r
wizard-custom = Anpassad\r
\r
wizard-import = Importera\r
\r
wizard-import-title = Importera ett instansarkiv\r
\r
wizard-import-filter = Instans arkiv\r
\r
wizard-import-note = Inspektera ett Prism/MultiMC eller CurseForge .zip, eller ett .mrpack/.twpack, välj sedan instansnamn och grupp.\r
\r
wizard-import-url = Sökväg eller URL till arkiv\r
\r
wizard-import-inspect = Inspektera\r
\r
wizard-import-inspecting = Inspekterar…\r
\r
wizard-import-browse = Bläddra…\r
\r
wizard-import-source-required = Välj ett arkiv eller klistra in en URL först.\r
\r
wizard-import-preview-hint = Inspektera ett arkiv för att förhandsgranska dess format, Minecraft version och mod loader.\r
\r
wizard-import-format-prism = Prisma / MultiMC\r
\r
wizard-import-format-curseforge = Förbannelse\r
\r
wizard-import-format-modrinth = Modrint\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Tyg\r
\r
wizard-import-loader-quilt = Kvilt\r
\r
wizard-import-loader-forge = Smedja\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Äldre tyg\r
\r
wizard-import-loader-cleanroom = Renrum\r
\r
wizard-import-loader-horizon = Horisont\r
\r
wizard-import-entries = { $count } filer\r
\r
wizard-import-overrides = { $count } åsidosätter\r
\r
wizard-import-missing-title = Mods som behöver en manuell nedladdning\r
\r
wizard-import-missing-hint = Ingen CurseForge API-nyckel är konfigurerad, eller så blockerar författaren tredjepartsnedladdningar. Öppna varje projekt i din webbläsare och placera burkarna i instansens mods-mapp.\r
\r
wizard-import-open-mod = Öppna projektet { $id}\r
\r
wizard-import-required = obligatorisk\r
\r
wizard-import-success = Importerade ”{ $name}”.\r
\r
wizard-import-missing-status = { $count } mod(er) behöver fortfarande en manuell nedladdning.\r
\r
wizard-import-finish = Avsluta\r
\r
wizard-import-install = Importera instans\r
\r
wizard-import-installing = Importerar…\r
\r
wizard-coming-soon = Kommer snart\r
\r
wizard-soon = Snart\r
\r
wizard-refresh = Uppdatera\r
\r
wizard-refresh-versions-title = Ladda om versionslistan Minecraft\r
\r
wizard-refresh-loaders-title = Ladda om mod lastaren bygger\r
\r
wizard-loader-none-label = Ingen\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Horisont (Rust)\r
\r
wizard-unsupported-short = stöds inte\r
\r
assist-minecraft-access-hint = Kärna: skärmläsare och 3D-rumslig navigering\r
\r
assist-sound-physics-hint = Valfritt: rumsakustik & riktningsekon\r
\r
assist-echosight-hint = Riktad ljudradar och prioriterade undertexter\r
\r
assist-subtitles-hint = Riktade markörer för undertext i världen\r
\r
assist-visible-sound-hint = Ljud i världen från block/entitet\r
\r
assist-soundsight-hint = Visuella hot ring & förbättrade undertexter\r
\r
## Modrinth browser\r
\r
modrinth-title = Bläddra & ladda ner Mods\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Kategorier\r
\r
modrinth-sort = Sortera\r
\r
modrinth-sort-relevance = Relevans\r
\r
modrinth-sort-downloads = Mest nedladdade\r
\r
modrinth-sort-updated = Nyligen uppdaterade\r
\r
modrinth-sort-newest = Nyaste\r
\r
modrinth-search = Sök Modrinth mods…\r
\r
browser-search-modrinth-mod = Sök Modrinth mods…\r
\r
browser-search-modrinth-resourcepack = Sök Modrinth resurspaket…\r
\r
browser-search-modrinth-shader = Sök Modrinth shaders…\r
\r
browser-search-curseforge-mod = Sök CurseForge mods…\r
\r
browser-search-curseforge-resourcepack = Sök CurseForge resurspaket…\r
\r
browser-search-curseforge-shader = Sök CurseForge shaders…\r
\r
modrinth-searching = Söker Modrinth…\r
\r
modrinth-type-to-search = Skriv för att söka.\r
\r
modrinth-no-results = Inga moddar för MC { $version }{ $loader } matchar ”{ $query}”.\r
\r
modrinth-installed = installerad\r
\r
modrinth-queued = köad\r
\r
modrinth-by = by { $author } · { $downloads } nedladdningar\r
\r
modrinth-by-author = av { $author}\r
\r
modrinth-download-count = { $downloads } nedladdningar\r
\r
modrinth-unknown-author = okänd\r
\r
modrinth-select = Välj en mod för att inspektera den.\r
\r
modrinth-version = Version\r
\r
modrinth-loading-versions = Laddar versioner…\r
\r
modrinth-latest = Senaste ({ $version})\r
\r
modrinth-latest-compatible = Senast kompatibel\r
\r
modrinth-no-mods = Inga moddar valda\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } vald\r
\r
modrinth-clear = Rensa\r
\r
modrinth-review = Granska och bekräfta…\r
\r
modrinth-review-title = Stegen varje köad mod plus dess nödvändiga beroenden för bekräftelse\r
\r
modrinth-filters = Filter\r
\r
modrinth-selected-version = Vald version\r
\r
modrinth-select-for-download = Välj för nedladdning\r
\r
modrinth-remove-from-queue = Ta bort från kö\r
\r
curseforge-key-required = CurseForge sök behöver din personliga API-nyckel.\r
\r
curseforge-key-hint = Lägg till den i Inställningar → API-nycklar eller installera moddar manuellt: ladda ner .jar i din webbläsare och använd sedan Lägg till i Mods-fliken.\r
\r
curseforge-install = Installera\r
\r
curseforge-installed = Installerad { $name}.\r
\r
curseforge-imported = Importerade { $name } till moddmappen.\r
\r
curseforge-blocked = Blockerad nedladdning\r
\r
curseforge-fallback-title = Manuell nedladdning krävs\r
\r
curseforge-fallback-desc = { $name } är blockerad för direktdistribution, så launchern kan inte ladda ner den. Öppna den i din webbläsare för att ladda ner, sedan importera den nedladdade .jar.\r
\r
curseforge-open-browser = Öppna i webbläsare\r
\r
curseforge-import-jar = Import Nedladdad .jar…\r
\r
modrinth-category-optimization = Optimering\r
\r
modrinth-category-utility = Verktyg\r
\r
modrinth-category-library = Bibliotek\r
\r
modrinth-category-worldgen = Världens generation\r
\r
modrinth-category-accessibility = Tillgänglighet\r
\r
modrinth-category-technology = Teknik\r
\r
modrinth-category-adventure = Äventyr\r
\r
modrinth-category-decoration = Dekoration\r
\r
modrinth-category-mobs = Mobbar\r
\r
modrinth-category-equipment = Utrustning\r
\r
modrinth-category-food = Mat\r
\r
modrinth-category-storage = Lagring\r
\r
modrinth-category-transportation = Transport\r
\r
modrinth-category-game-mechanics = Spel mekanik\r
\r
## Mod download review\r
\r
review-title = Bekräfta nedladdning\r
\r
review-desc = Du är på väg att ladda ner följande moddar — endast rader med en check kommer att laddas ner.\r
\r
review-resolving = Löser mods och deras beroenden…\r
\r
review-mod = Mod\r
\r
review-version = Version\r
\r
review-file = Fil\r
\r
review-source = Källa\r
\r
review-size = Storlek\r
\r
review-required-by = krävs av { $mods}\r
\r
review-already-installed = redan installerad\r
\r
review-selection = ditt val\r
\r
review-advisory = Överhoppad: { $note}\r
\r
review-empty = Kön är tom.\r
\r
review-downloading =\r
    Hämtar { $count } { $count ->\r
        [one] fil\r
       *[other] filer\r
    }…\r
\r
review-will-download = { $selected } av { $total } rader kommer att ladda ner\r
\r
review-back = Tillbaka\r
\r
review-confirm = Bekräfta & ladda ner\r
\r
review-confirm-button = Laddar ner…\r
\r
review-confirm-title = Hämtar varje kontrollerad fil (SHA-1 verifierad) i den här instansens mods-mapp\r
\r
review-downloaded =\r
    Hämtade { $count } { $count ->\r
        [one] mod file\r
       *[other] mod files\r
    }.\r
\r
review-download-failed = Nedladdning misslyckades: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Läser pack…\r
\r
install-instance-name = Instans namn\r
\r
install-busy = Installerar…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Scenerar paketets nedladdningar och åsidosätter in i en ny instans\r
\r
install-files = { $count } filer\r
\r
install-downloaded-title = { $downloads } hämtad, { $overrides } åsidosättningar extraherade\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (senaste stabila)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Läser pack…\r
\r
twpack-desc = Paketet levereras mods, konfigurationer, resurspaket och shader paket — aldrig loggar, kraschrapporter eller infödingar. Varje arkiv sökvägen valideras innan extraktion.\r
\r
twpack-import-busy = Importerar…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Validerar varje sökväg i arkivet och extraherar sedan till en ny instans\r
\r
twpack-entries = { $count } poster\r
\r
## Icon picker\r
\r
icons-title = Instans ikon\r
\r
icons-close = Stäng\r
\r
icons-close-aria = Stäng ikonväljaren\r
\r
icons-sources-aria = Ikon källor\r
\r
icons-tab-prism = Prisma / Fritt\r
\r
icons-tab-legacy = Klassisk (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Anpassad bild…\r
\r
icons-choose-aria = Välj en instans-ikon\r
\r
icons-custom-desc = Välj en PNG, JPG, SVG, WEBP eller ICO från disk. Filen kopieras till instanskatalogen, så instansen förblir självbehållen.\r
\r
icons-copying = Kopierar…\r
\r
icons-choose-file = Välj fil…\r
\r
## Accent picker\r
\r
accent-builtin = inbyggd\r
\r
accent-preset-title = { $name } accent\r
\r
accent-preset-aria = { $name } accentfärg\r
\r
accent-custom = Anpassad accentfärg\r
\r
accent-hex = Accent hex värde\r
\r
accent-invalid = ogiltig hex\r
\r
accent-live = Live förhandsgranskning\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = 3D-förhandsgranskning ej tillgänglig\r
\r
skin-outer-toggle = Växla mössa/jacka ytterskiktet\r
\r
skin-outer = Yttre lager: { $state}\r
\r
## Servers\r
\r
servers-title = Servrar & P2P\r
\r
servers-new = Ny server\r
\r
servers-scanning = Skannar servrar…\r
\r
servers-empty-title = Inga lokala servrar ännu\r
\r
servers-empty-body = Skapa en med guiden — Vanilla, Papper, Purpur, Tyg eller Rust-infödda PumpkinMC.\r
\r
server-state-running = Körs\r
\r
server-state-starting = Startar\r
\r
server-state-stopping = Stoppar\r
\r
server-state-stopped = Stoppad\r
\r
server-connect = Minekube Connect\r
\r
server-tunnel-active = Tunnel aktiv\r
\r
server-waiting-endpoint = Väntar på slutpunkt…\r
\r
server-offline = Offline\r
\r
server-copy-share = Kopiera delningslänk\r
\r
server-start-tunnel = Starta för att aktivera tunneln\r
\r
server-reinstall-connect = (Re)install Connect plugin\r
\r
server-offline-notice = Offline Server Notice: Med online-läge = false kan vem som helst ansluta med valfritt användarnamn eller spoof administratör UUIDs.\r
\r
server-install-authme = Installera AuthMeReloaded (rekommenderas för offline-servrar)\r
\r
server-graceful-stop = Graceful Stop\r
\r
server-start = Starta\r
\r
server-restart = Starta om\r
\r
server-open-folder = Öppna mapp\r
\r
server-edit-properties = Redigera egenskaper\r
\r
server-delete = Radera\r
\r
server-no-output = Ingen utdata ännu — starta servern.\r
\r
server-console-running = Konsolkommando…\r
\r
server-console-stopped = starta servern först\r
\r
server-props-aria = Redigera serveregenskaper\r
\r
server-props-title = server.properties — { $id}\r
\r
server-props-saved = Egenskaper sparade — starta om servern för att tillämpa.\r
\r
server-action-failed = Serveråtgärd misslyckades\r
\r
server-save-failed = Misslyckades att spara\r
\r
server-authme-installed = AuthMeReloaded installeras i plugins/.\r
\r
server-connect-installed = Minekube Connect-plugin installerad i plugins/.\r
\r
server-share-copied = Dela adress kopierad — skicka den till dina vänner!\r
\r
server-share-copy-failed = Kopiering misslyckades — välj adressen manuellt.\r
\r
server-delete-title = Ta bort servern?\r
\r
server-delete-message = Detta tar bort serverkatalogen och varje fil inuti den.\r
\r
server-created = Server { $name } skapades.\r
\r
server-orphaned-badge = Övergiven (Running)\r
\r
server-kill-orphaned = Döda övergiven process\r
\r
server-connect-status-disabled = Inaktiverad\r
\r
server-connect-instructions = Vänner ansluter via internet via delningsadressen medan servern körs — ingen port vidarebefordran. Adressen ser ut som yourname.connect.minekube.net.\r
\r
server-connect-enable = Aktivera Anslut\r
\r
server-connect-disable = Inaktivera anslutning\r
\r
server-connect-install = Installera plugin\r
\r
server-connect-remove = Ta bort kontakt\r
\r
server-connect-enabled-toast = Minekube Connect aktiverat — pluginen installeras på nästa serverstart.\r
\r
server-connect-disabled-toast = Minekube Connect inaktiverad.\r
\r
server-connect-removed = Minekube Connect plugin borttagen.\r
# server control panel\r
\r
servers-manage = Hantera\r
\r
server-tab-console = Konsol\r
\r
server-tab-files = Filer\r
\r
server-tab-properties = Egenskaper\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Säkerhetskopior\r
\r
server-tab-network = Nätverk\r
\r
server-metric-cpu = CPU\r
\r
server-metric-memory = Minne\r
\r
server-metric-disk = Diskett\r
\r
server-metric-uptime = Drifttid\r
\r
server-metric-state = Län\r
\r
server-metric-disk-hint = Total storlek på servermappen.\r
\r
server-address-label = Serverns adress\r
\r
server-address-copied = Serveradress kopierad.\r
\r
server-copy-address = Kopiera serveradress\r
\r
server-props-native-hint = Inhemska servrar behåller sin port i Pumpkin.toml — endast server-port tillämpas här.\r
\r
server-startup-preview = Kommando för uppstart\r
\r
server-startup-memory-min = Minsta minne (MiB)\r
\r
server-startup-memory-max = Max minne (MiB)\r
\r
server-startup-port = Port\r
\r
server-startup-jvm-flags = Anpassade JVM-flaggor\r
\r
server-startup-jvm-hint = Utrymme-separerade; infogas före minnesflaggorna.\r
\r
server-startup-java = Körtid för Java\r
\r
server-startup-java-hint = Blanka plockar den bästa autodetekterade körtiden för serverversionen.\r
\r
server-startup-eula = Godkänn EULA automatiskt\r
\r
server-startup-eula-hint = Skriver eula=true vid start; av fortsätter acceptansen tills du redigerar eula.txt.\r
\r
server-startup-running-block = Stoppa servern innan du redigerar starten.\r
\r
server-startup-saved = Uppstart sparad — tillämpas på nästa start.\r
\r
server-files-name = Namn\r
\r
server-files-size = Storlek\r
\r
server-files-modified = Ändrad\r
\r
server-files-new-folder = Ny mapp\r
\r
server-files-folder-name = Mappens namn\r
\r
server-files-folder-created = Mapp skapad.\r
\r
server-files-upload = Ladda upp filer\r
\r
server-files-uploaded = { $count } fil(er) uppladdade.\r
\r
server-files-archive = Arkiv markerat\r
\r
server-files-archived = Arkiverad till { $name}\r
\r
server-files-delete-selected = Ta bort markerade\r
\r
server-files-delete-confirm = Ta bort { $count } markerade poster?\r
\r
server-files-deleted = { $count } objekt borttagna.\r
\r
server-files-not-editable = Endast textkonfigurationer kan redigeras här — använd Open Folder för andra filer.\r
\r
server-files-empty = Den här mappen är tom.\r
\r
server-files-editor-title = Text redigerare\r
\r
server-files-unsaved = Osparade ändringar\r
\r
server-files-discard = Ignorera\r
\r
server-files-saved = Fil sparad.\r
\r
server-backups-desc = Säkerhetskopior zippa världen och identitetskonfigurerar i serverns säkerhetskopieringsmapp.\r
\r
server-backups-create = Skapa säkerhetskopia\r
\r
server-backups-created = Skapad\r
\r
server-backups-created-toast = Säkerhetskopia skapad.\r
\r
server-backups-empty = Inga säkerhetskopior ännu.\r
\r
server-backups-restore = Återställ säkerhetskopian?\r
\r
server-backups-restore-confirm = Återställ { $name } över de aktuella serverfilerna?\r
\r
server-backups-restored = Säkerhetskopiering återställd — starta om servern för att tillämpa.\r
\r
server-backups-delete-confirm = Ta bort { $name}?\r
\r
server-network-connect-desc = Minekube Connect ger servern en publik delningsadress. Aktivera den i skapelseguiden.\r
\r
## New server wizard\r
\r
newserver-title = Ny server\r
\r
newserver-aria = Ny server\r
\r
newserver-step1 = Välj serverprogramvaran.\r
\r
newserver-checking = Kontrollerar tillgängliga versioner…\r
\r
newserver-cpu = Värdprocessormål: { $target } — inbyggda byggen matchas till det ({ $label}).\r
\r
newserver-step2 = Välj versionen för { $software}.\r
\r
newserver-fetching = Hämtar versioner…\r
\r
newserver-step3 = Namn, port och minne.\r
\r
newserver-name = Serverns namn\r
\r
newserver-name-placeholder = Min server\r
\r
newserver-port = Port\r
\r
newserver-memory = Minne: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = Max minne är under min – flaggan hoppas över.\r
\r
newserver-step4 = Vem kan nå servern?\r
\r
newserver-local = Endast lokalt\r
\r
newserver-local-desc = LAN och localhost — ingen tunnel.\r
\r
newserver-connect = Aktivera Minekube Connect tunnel\r
\r
newserver-connect-desc = Vänner gå över internet utan port vidarebefordran (connect.minekube.com).\r
\r
newserver-offline = Offline-läge (online-mode=false)\r
\r
newserver-offline-desc = Tillåter knäckt / tredjepartsklienter. TwilightMC rekommenderar AuthMeReloaded för dessa servrar.\r
\r
newserver-offline-warning = Offline Server Notice: Med online-läge = false, vem som helst kan ansluta med valfritt användarnamn eller spoof administratör UUIDs. Du kan 1-klicka på installera AuthMeReloaded från serverkortet efteråt.\r
\r
newserver-create = Skapa server\r
\r
newserver-creating = Skapar…\r
\r
newserver-next-networking = Nästa: Nätverk\r
\r
newserver-next = Nästa\r
\r
newserver-back = Tillbaka\r
\r
software-paper-note = Högpresterande Bukkit server\r
\r
software-purpur-note = Pappersgaffel, maximal konfigurerbarhet\r
\r
software-vanilla-note = Officiell Mojang server\r
\r
software-fabric-note = Lätt mod lastare\r
\r
software-pumpkin-note = Flertrådad infödd server\r
\r
software-velocity-note = Modern proxy (ingen värld)\r
\r
software-forge-note = Mod-laddare — auto-installer\r
\r
software-neoforge-note = Mod loader, auto-installer\r
\r
software-steel-note = Native server, auto-nedladdning\r
\r
## BareBones gate\r
\r
barebones-title = BlareBones mall krävs\r
\r
barebones-aria = BlareBones mall krävs\r
\r
barebones-message = CleanroomMC kräver BareBones Mall (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) för att starta 1.12.2 säkert.\r
\r
barebones-install = Installera kärnmoddar från Modrinth — ingen nyckel behövs\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime för 1.12.2 (smidig)\r
\r
barebones-import = Importera nerladdad .zip…\r
\r
barebones-import-note = CurseForge pack zip (manifest.json + overrides/)\r
\r
barebones-open = Öppna BareBones mall på förbannelse\r
\r
barebones-open-note = Ladda ner zip-filen där, sedan importera den ovan\r
\r
barebones-scalar = Scalar Legacy är CurseForge-endast: 1-klicksinstallationen täcker de andra tre och porten passerar utan den.\r
\r
barebones-close = Stäng\r
\r
barebones-launch = Lansering 1.12.2\r
\r
barebones-installed =\r
    Installerade { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy är CurseForge-bara och hoppades över — porten är nöjd utan den. Importera hela BareBones zip om du vill ha det också.\r
\r
barebones-imported =\r
    Importerade { $name } { $version }: { $count } { $count ->\r
        [one] åsidosätta fil\r
       *[other] åsidosätta filer\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] listed mod file was\r
       *[other] listed mod files were\r
    } download not — add a CurseForge API key in Settings > API Keys to hämta dem automatiskt.\r
\r
barebones-import-filter = Förbannelse modpack\r
\r
barebones-import-title = Importera en CurseForge modpack zip\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Släpp en .mrpack eller .twpack här\r
\r
install-modpack-or-paste = eller klistra in sökväg/URL nedan\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack <unk> https://modrinth<unk>…\r
\r
install-modpack-installing = Installerar…\r
\r
install-modpack-install = Installera .mrpack\r
\r
delete-title = Ta bort instans\r
\r
delete-body = Ta bort { $name } och alla dess spelfiler?\r
\r
delete-move-trash = Flytta till papperskorgen\r
\r
delete-move-trash-title = Flyttar mappen till .twilight-trash bredvid instanser rot\r
\r
delete-permanently = Ta bort permanent\r
\r
delete-permanently-title = Tar bort denna instans-katalog permanent\r
\r
prompt-rename-title = Döp om instans\r
\r
prompt-rename-message = Välj ett nytt visningsnamn för { $name}.\r
\r
prompt-rename-placeholder = Instans namn\r
\r
prompt-rename-confirm = Döp om\r
\r
dialog-export-instance = Exportera instans\r
\r
dialog-export-twpack = Exportera instans som .twpack\r
\r
dialog-export-zip = Exportera instans som .zip\r
\r
filter-zip-archive = Postnummer arkiv\r
\r
filter-twilight-pack = Skymningspaket\r
\r
filter-images = Bilder\r
\r
filter-mods = Mods\r
\r
edit-add-mods-title = Lägg till moddar\r
\r
dev-warning-banner = Unsupported / Developer Mode: Unsigned developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, och --developer-single-player stöds inte och kan korrupta världar eller bryta sparar.\r
\r
dev-copy-command-unredacted = Kopiera Unredacted startkommando (innehåller tokens)\r
\r
dev-copied-command-unredacted = Oredacted starta kommandot kopieras — hålla den privat.\r
\r
dev-unredacted-warning = Detta kommando innehåller live-session-tokens. Kopiera det endast för lokal felsökning och dela det aldrig.\r
\r
dev-provenance = Proveniens\r
\r
settings-dev-horizon = Horisont utvecklarflaggor\r
\r
settings-dev-horizon-desc = Dessa flaggor påverkar Horizon (infödda Rust) lanseras bara, och injiceras endast medan Utvecklarläget är aktiverat.\r
\r
settings-dev-horizon-offline = Ställ in HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)\r
\r
settings-dev-horizon-single-player = Passera --utvecklare-singelspelare\r
\r
settings-dev-horizon-allow-unsigned = Tillåt osignerad eller lokal bygg-från-käll-Horizon binärer\r
\r
settings-dev-rss = Starta RSS-process\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Senaste lanseringsfaser\r
\r
settings-dev-phase-preflight = Preflight\r
\r
settings-dev-phase-assets = Tillgångar\r
\r
settings-dev-phase-natives = Inhemska\r
\r
settings-dev-phase-spawn = Spawna\r
\r
settings-dev-phase-total = Totalt\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Ingen uppstart mätt ännu.\r
\r
settings-dev-history = Utvecklarens starthistorik\r
\r
settings-dev-history-desc = Bundna provenienslogg för lanseringar i utvecklarläge.\r
\r
settings-dev-history-clear = Rensa historik\r
\r
settings-dev-history-clear-confirm = Rensa alla inspelade utvecklarprogram?\r
\r
settings-dev-history-cleared = Utvecklarens starthistorik rensad.\r
\r
settings-dev-history-empty = Ingen utvecklare startar inspelad.\r
\r
settings-dev-history-flags = Flaggor\r
\r
settings-dev-config-redacted = Känsliga tangenter och polletter redigeras automatiskt.\r
\r
dev-mode-tap-hint = Tryck på { $remaining } fler gånger för att låsa upp utvecklarläget.\r
\r
dev-mode-disabled = Utvecklarläge inaktiverat.\r
\r
dev-mode-active = Utvecklarläge\r
\r
dev-mode-badge = Utvecklare\r
\r
settings-dev-master = Aktivera apputvecklarläge\r
\r
settings-dev-master-desc = Master switch för diagnostik, debug flaggor och Horizon utvecklare proveniens. Stänga av det döljer varje utvecklare verktyg omedelbart.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Arbetsyta v{ $version}\r
\r
about-host = Värd { $os } / { $arch}\r
\r
about-updates-title = Uppdateringar\r
\r
about-updates-desc = Uppdateringar är alltid ditt val: TwilightMC pollar aldrig en server i bakgrunden eller installerar något utan ditt klick.\r
\r
about-updates-deferred = En manuell, kanal-medveten "Check for Updates" knapp finns på pre-Beta roadmap. Fram till dess använder du sidan releaser för att granska taggar och kontrollsummor.\r
\r
about-update-channel = Uppdatera kanal\r
\r
about-update-check = Sök efter uppdateringar\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Aktuell version: { $version}\r
\r
about-update-latest = Senaste på { $channel }: { $tag}\r
\r
about-update-newer = En nyare utgåva är tillgänglig.\r
\r
about-update-current-ok = Du är uppdaterad om denna kanal.\r
\r
about-update-open = Öppna releasesidan\r
\r
about-update-notes = Släpp anteckningar\r
\r
about-update-error = Uppdateringskontrollen misslyckades: { $error}\r
\r
about-update-checksums = Verifiera checksums.sha256 innan du kör någon nedladdad bygge.\r
\r
about-channels-title = Kanal översikt\r
\r
about-channel-stable = Stabil\r
\r
about-channel-stable-desc = Fullt stödda utgåvor; buggfixar landar endast på den senaste stabila minderåriga.\r
\r
about-channel-star = Stjärna (Beta)\r
\r
about-channel-star-desc = Funktions-komplett frysning från beta-grenen; bara buggfixar och polera landa där.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Snabba förhandsgranskningsversioner, format och flaggor kan ändras mellan versioner.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Rullande bygg från huvud, ersatt på varje tryck; aldrig lappad.\r
\r
about-ecosystem-title = Ekosystem & stöd\r
\r
about-link-issues = Rapportera en bugg\r
\r
about-link-crowdin = Crowdin översättningar\r
\r
about-link-cas = twilight-cas på crates.io\r
\r
about-link-discord = Discords gemenskap\r
\r
about-support-title = Frivilligt stöd\r
\r
about-support-desc = TwilightMC är gratis, reklamfri och telemetry-fri: kosmetika säljs aldrig. Ko-fi-bidrag är frivilliga och går mot framtida kostnader för kodsignering.\r
\r
about-security-title = Säkerhet & licensiering\r
\r
about-security-desc = Binärer är osignerade. Verifiera nedladdningar mot checksums.sha256 och reproducera dem från den offentliga GitHub Åtgärder arbetsflöden innan du kör.\r
\r
about-license-desc = Flernivålicensiering: verktygslådor (inklusive twilight-cas) är Apache-2.0; launchern och applådorna är AGPL-3.0-eller senare.\r
\r
about-credits-desc = Krediter: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin och Twitter Twemoji (CC-BY 4.0); tack vare cheryyy_on_top och mimoji för inspirationen till Blind/Deaf tillgänglighet.\r
\r
about-credits-discord = Sabatanks Discord\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Ladda ner Java automatiskt\r
\r
settings-java-autodownload-desc = Ladda ner en verifierad JDK/JRE från officiella leverantörer till den konfigurerade Java Runtimes mappen. Publicerade kontrollsummor verifieras innan extraktion.\r
\r
java-download-major = Java version\r
\r
java-download-action = Ladda ner och installera\r
\r
java-download-working = Laddar ner Java { $major}.\r
\r
java-download-done = Installerade Java { $major }: { $path}\r
\r
java-download-error = Nedladdning misslyckades: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Anonyma kraschrapporter\r
\r
settings-crash-desc = Av som standard. Ingenting samlas eller skickas i bakgrunden. En krasch öppnar en förhandsvisning av den rättade rapporten och du bestämmer dig för om du vill kopiera den, öppna ett problem eller skicka det.\r
\r
settings-crash-enabled = Aktivera förhandsgranskning av kraschrapport\r
\r
settings-crash-prompt = Fråga innan du skickar en kraschrapport\r
\r
settings-crash-endpoint = Rapportera slutpunkt\r
\r
settings-crash-endpoint-hint = Valfri HTTPS-slutpunkt som används av Skicka-knappen.\r
\r
settings-crash-saved = Inställningar för kraschrapport sparade.\r
\r
crash-title = Kraschrapport (anonymiserad)\r
\r
crash-warning = Granska varje rad nedan. Ingenting skickas om du klickar på Skicka.\r
\r
crash-no-endpoint = Ingen slutpunkt konfigurerad — kopiera rapporten eller öppna ett problem istället.\r
\r
crash-disable = Fråga inte igen\r
\r
crash-copy = Kopiera rapport\r
\r
crash-copied = Kopierad till urklipp.\r
\r
crash-issues = Öppna ärendehanterare\r
\r
crash-send = Skicka rapport\r
\r
## Developer debug protocol\r
\r
crash-sending = Skickar…\r
\r
crash-sent = Rapport skickad.\r
\r
crash-error = Skicka misslyckades: { $error}\r
\r
crash-close = Stäng\r
\r
header-back-home = Tillbaka till startsidan\r
\r
nav-back-home-title = Tillbaka till hemmet\r
\r
client-oneclient-attribution = Gemenskapens modpack av Polyfrost • Hämtad via Modrinth\r
\r
client-oneclient-attribution-polyfrost = Community modpack by Polyfrost • Hämtad från Polyfrost CDN\r
\r
client-oneclient-mc-version = Minecraft version\r
\r
client-oneclient-fetching = Hämtar OneClient-versioner…\r
\r
client-oneclient-fetching-detail = Läser den signerade katalogen från Modrinth\r
\r
client-oneclient-refresh = Uppdatera OneClient-katalog\r
\r
client-oneclient-empty = Inga OneClient-versioner tillgängliga just nu.\r
\r
client-oneclient-install = Installera & starta\r
\r
client-oneclient-installing = Installerar…\r
\r
client-oneclient-update = Uppdatera och starta\r
\r
client-oneclient-installed = Installerade { $name}\r
\r
client-twilightmc-client-title = TwilightMC Client Modpack\r
\r
client-twilightmc-client-desc = Officiell vanilj + optimering & HUD svit\r
\r
client-twilightmc-client-coming-soon = Kommer snart\r
\r
## Accounts\r
\r
settings-wallpaper = Bakgrund\r
\r
settings-wallpaper-desc = Visa en bakgrund bakom launcher: välj en buntad scen eller använd din egen bild.\r
\r
settings-wallpaper-none = Ingen bakgrundsbild\r
\r
settings-wallpaper-custom = Anpassad bild\r
\r
settings-wallpaper-choose-image = Välj bild\r
\r
settings-wallpaper-remove = Ta bort bakgrundsbild\r
\r
settings-wallpaper-dim = Överlagrad styrka\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Skymning\r
\r
settings-wallpaper-preset-ocean = Hav\r
\r
settings-wallpaper-preset-forest = Skog\r
\r
settings-emoji-pack = Emoji-paket\r
\r
settings-emoji-pack-desc = Konstverket som används för emoji över launchern. Saknade glyfer faller tillbaka till Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Twitter tryckfil · standard\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google tryckfil · platt färg\r
\r
emoji-pack-fluent-3d = Flytande 3D\r
\r
emoji-pack-hint-fluent-3d = Microsoft konstverk · glansig 3D\r
\r
emoji-pack-fluent-color = Flytande färg\r
\r
emoji-pack-hint-fluent-color = Microsoft tryckfil · platt färg\r
\r
emoji-pack-fluent-flat = Flytande platt\r
\r
emoji-pack-hint-fluent-flat = Microsoft konstverk · minimal platt\r
\r
emoji-pack-fluent-high-contrast = Flytande hög kontrast\r
\r
emoji-pack-hint-fluent-high-contrast = Microsoft konstverk · fet kontrast\r
\r
cas-stats-reflinks = Reflinks: { $count}\r
\r
cas-stats-hardlinks = Hårdlänkar: { $count}\r
\r
cas-stats-junctions = Skämtningar: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Kopior: { $count}\r
\r
server-tab-overview = Översikt\r
\r
server-tab-analytics = Analys\r
\r
server-tab-filesystem = Filsystem\r
\r
server-tab-snapshots = Snapshots\r
\r
server-tab-schedules = Scheman\r
\r
server-tab-resources = Resurser\r
\r
server-tab-settings = Inställningar\r
\r
server-tab-activity = Aktivitet\r
\r
server-overview-loader = Laddare\r
\r
server-overview-software = Programvara\r
\r
server-overview-version = Version\r
\r
server-overview-java = Körtid för Java\r
\r
server-overview-java-auto = Auto-upptäckt\r
\r
server-overview-port = Port\r
\r
server-overview-disk-of = av { $total}\r
\r
server-overview-recent = Senaste aktivitet\r
\r
server-overview-no-activity = Ingen aktivitet registrerad ännu.\r
\r
server-analytics-desc = Live samples medan servern körs, historik hålls för denna session.\r
\r
server-analytics-cpu = CPU\r
\r
server-analytics-memory = Minne (MiB)\r
\r
server-analytics-disk = Diskett\r
\r
server-analytics-uptime = Drifttid\r
\r
server-analytics-samples = { $count } prover\r
\r
server-analytics-avg = genomsnitt\r
\r
server-analytics-peak = topp\r
\r
server-analytics-session = session\r
\r
server-analytics-empty-title = Ännu inga prover\r
\r
server-analytics-empty = Starta servern för att samla live-CPU, minne, disk och uptime prover.\r
\r
server-snapshots-desc = Lätta \`snapshots/\` point-in-time-ögonblicksbilder (version, storlek, tidsstämpel och anteckning, diff); skilt från \`backups/\`.\r
\r
server-snapshots-create = Skapa ögonblicksbild\r
\r
server-snapshots-created-toast = Ögonblicksbild skapad.\r
\r
server-snapshots-empty = Inga ögonblicksbilder ännu.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Återställ { $name } över de aktuella serverfilerna?\r
\r
server-snapshots-restored = Ögonblicksbild återställd — starta om servern för att tillämpa.\r
\r
server-snapshots-delete-confirm = Ta bort { $name}?\r
\r
server-schedules-desc = Återkommande uppgifter launcher körs medan servern körs.\r
\r
server-schedules-add = Lägg till schema\r
\r
server-schedules-empty = Inga scheman än.\r
\r
server-schedules-action = Åtgärd\r
\r
server-schedules-command = Skicka konsolkommando\r
\r
server-schedules-snapshot = Skapa ögonblicksbild\r
\r
server-schedules-restart = Starta om servern\r
\r
server-schedules-command-label = Konsolkommando\r
\r
server-schedules-interval = Varje (sekunder)\r
\r
server-schedules-interval-hint = Minst 10 sekunder.\r
\r
server-schedules-enabled = Aktiverad\r
\r
server-schedules-run-now = Kör nu\r
\r
server-schedules-executed = Schemat utfört.\r
\r
server-schedules-created = Schemat tillagt.\r
\r
server-schedules-deleted = Schemat borttaget.\r
\r
server-schedules-needs-command = Ange konsolkommandot för att skicka.\r
\r
server-schedules-never = Aldrig\r
\r
server-schedules-on = På\r
\r
server-schedules-off = Av\r
\r
server-schedules-toggle = Växla detta schema\r
\r
server-schedules-delete-confirm = Ta bort schemat { $action } ?\r
\r
server-schedules-col-action = Åtgärd\r
\r
server-schedules-col-interval = Intervall\r
\r
server-schedules-col-last = Senaste körning\r
\r
server-schedules-col-state = Län\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Scheman bara brinner medan servern körs.\r
\r
server-resources-desc = Visuell serverkonfiguration och installerade plugins/mods.\r
\r
server-resources-config = Server konfiguration\r
\r
server-resources-port = Port\r
\r
server-resources-max-players = Max antal spelare\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Svårighetsgrad\r
\r
server-resources-gamemode = Spelläge\r
\r
server-resources-online-mode = Online-läge\r
\r
server-resources-online-hint = Online-läge avvisar oautentiserade klienter. Stänga av det behöver AuthMeReloaded.\r
\r
server-resources-saved = Konfigurationen sparad — starta om servern för att tillämpa.\r
\r
server-resources-content = Plugin & moddar\r
\r
server-resources-content-empty = Inga .jar-filer installerade ännu.\r
\r
server-resources-content-hint = Växla en burk för att aktivera eller inaktivera den; importera riktiga burkar för att lägga till innehåll.\r
\r
server-resources-import = Importera .jar\r
\r
server-resources-imported = { $count } jar(s) importerade.\r
\r
server-resources-enabled = Aktiverad\r
\r
server-resources-disabled = Inaktiverad\r
\r
server-resources-folder = Mapp\r
\r
server-settings-identity = Server identitet\r
\r
server-settings-name = Serverns namn\r
\r
server-settings-name-hint = Byt namn flyttar mappen server — stoppa servern först.\r
\r
server-settings-rename = Döp om\r
\r
server-settings-renamed = Servern döptes om.\r
\r
server-settings-maintenance = Underhåll\r
\r
server-settings-auto-eula = Godkänn EULA automatiskt\r
\r
server-settings-auto-eula-hint = Skriver eula=true vid varje start.\r
\r
server-settings-orphan-none = Ingen föräldralös process.\r
\r
server-settings-orphan-clean = Rensa upp föräldralösa\r
\r
server-settings-danger = Fara zon\r
\r
server-settings-delete-hint = Tar bort serverkatalogen och varje fil inuti den.\r
\r
server-activity-desc = Bestående granskningslogg över launcher åtgärder för denna server (senaste 200 poster).\r
\r
server-activity-empty = Ingen aktivitet registrerad ännu.\r
\r
server-activity-col-time = Tid\r
\r
server-activity-col-event = Händelse\r
\r
server-activity-col-detail = Detalj\r
\r
server-activity-refresh = Uppdatera\r
\r
server-activity-started = Servern startad\r
\r
server-activity-stopped = Servern stoppad\r
\r
server-activity-killed = Servern dödad\r
\r
server-activity-orphan_cleaned = Orphan rensad\r
\r
server-activity-command = Kommando skickat\r
\r
server-activity-snapshot_created = Ögonblicksbild skapad\r
\r
server-activity-snapshot_restored = Ögonblicksbild återställd\r
\r
server-activity-file_modified = Fil ändrad\r
\r
server-activity-file_uploaded = Fil uppladdad\r
\r
server-activity-schedule_executed = Schemat utförts\r
\r
server-activity-schedule_failed = Schemat misslyckades\r
\r
server-activity-renamed = Servern döptes om\r
\r
server-activity-eula = EULA inställning ändrad\r
\r
about-link-tangled = vinklad spegel (skrivskyddad)\r
\r
about-credits-emoji = Emoji konstverk: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) och Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Ladda ner Java...\r
\r
java-download-vendor = Leverantör\r
\r
java-download-image-type = Paketets typ\r
\r
nav-home = Hem\r
\r
page-home-title = Hem\r
\r
page-home-subtitle = Ditt bibliotek i korthet\r
\r
home-eyebrow = TwilightMC Launcher\r
\r
home-welcome = Välkommen tillbaka, { $name}\r
\r
home-welcome-guest = Välkommen till TwilightMC\r
\r
home-resume-hint = Din senaste session: { $name}\r
\r
home-resume-empty = Välj en instans för att börja spela\r
\r
home-resume-title = Starta den senast spelade instansen\r
\r
home-resume = Återuppta senast spelade\r
\r
home-recent = Hoppa tillbaka i\r
\r
home-open-library = Öppna bibliotek\r
\r
home-play = Spela\r
\r
home-open = Öppna\r
\r
home-open-title = Öppna instans-mappen\r
\r
home-never-played = Spelas aldrig\r
\r
home-playtime-minutes = { $count } min spelade\r
\r
home-playtime-hours = { $count } h spelade\r
\r
home-no-recent = Inga nyligen spelade instanser än. Lägg till en från biblioteket för att komma igång.\r
\r
home-discover = Upptäck på Modrinth\r
\r
home-discover-desc = Trending community projekt, hämtas på begäran. Inga annonser, inga sponsorer.\r
\r
home-filter-mods = Mods\r
\r
home-filter-modpacks = Modpackar\r
\r
home-discover-loading = Laddar projekt…\r
\r
home-discover-offline = Offline — Modrinth kunde inte nås.\r
\r
home-discover-empty = Ingenting trend just nu.\r
\r
home-retry = Försök igen\r
\r
home-install = Installera\r
\r
home-installed = Installerade { $name}\r
\r
home-need-instance = Skapa en instans först och installera sedan moddar från hemmet.\r
\r
home-view-project = Visa\r
\r
home-system = System ögonblicksbild\r
\r
home-servers-card = Servrar & P2P\r
\r
home-servers-card-desc = Hantera dina servrar och kamratanslutningar\r
\r
home-cas-card = CAS utrymme sparat\r
\r
home-cas-card-desc = { $size } i den delade länkbutiken\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Utvecklarläge bara. Dessa slutpunkter utsätter lokala launcher tillstånd — binda dem till localhost och kräver en API-nyckel innan de exponeras var som helst.\r
\r
settings-dev-debug-http-plain-warning = Enkel HTTP: trafiken är inte krypterad.\r
\r
settings-dev-debug-no-auth-warning = Ingen API-nyckeluppsättning: varje lokal uppringare är betrodd.\r
\r
settings-dev-debug-http-enabled = Aktivera HTTP-debug slutpunkt\r
\r
settings-dev-debug-protocol-port = Port\r
\r
settings-dev-debug-http-tls = Använd TLS\r
\r
settings-dev-debug-http-bind = Bundna till 127.0.0.1 som standard.\r
\r
settings-dev-debug-mcp-enabled = Aktivera MCP-slutpunkt\r
\r
settings-dev-debug-mcp-port = MCP port\r
\r
settings-dev-debug-mcp-bind = Bundna till 127.0.0.1 som standard.\r
\r
settings-dev-debug-require-key = Kräv API-nyckel\r
\r
settings-dev-debug-no-key = Ingen nyckel genererad\r
\r
settings-dev-debug-generate-key = Generera nyckel\r
\r
settings-dev-debug-clear-key = Rensa\r
\r
settings-dev-debug-copy-key = Kopiera\r
\r
settings-dev-debug-cert = Certifikat\r
\r
settings-dev-debug-cert-pending = inte genererat ännu\r
\r
settings-dev-debug-copy-cert = Kopiera sökväg\r
\r
settings-dev-debug-scopes = Läsa omfattningen\r
\r
settings-dev-debug-copy-mcp = Kopiera MCP-konfiguration\r
\r
settings-dev-debug-protocol-refresh = Uppdatera\r
\r
settings-dev-debug-protocol-export = Exportera spår\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Inga debug-händelser fångade ännu.\r
\r
settings-dev-debug-key-generated = API-nyckel genererad.\r
\r
settings-dev-debug-copied = Kopierad till urklipp.\r
\r
## Packs\r
\r
packs-delete-title = Ta bort { $name}\r
\r
wizard-modrinth-packs = Modrinth Modpacks\r
\r
wizard-modrinth-search = Sök Modrinth modpacks…\r
\r
wizard-technic-packs = Teknik Modpacks\r
\r
wizard-technic-search = Search Technic modpacks…\r
\r
wizard-atlauncher-packs = ATLauncher Modpacks\r
\r
wizard-atlauncher-search = Sök ATLauncher modpacks…\r
\r
wizard-atlauncher-loading = Laddar ATLauncher modpacks…\r
\r
wizard-atlauncher-empty = Inga ATLauncher modpacks matchar denna sökning.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Mata vilddjuret\r
\r
wizard-ftb-import-only = FTB-paket importeras endast. Ladda ner paketet med FTB-appen eller från feed-the-beast. om, sedan importera arkivet här. TwilightMC använder inte en FTB API-nyckel.\r
\r
wizard-ftb-import-action = Importera ett FTB-paket\r
\r
wizard-pack-version = Version\r
\r
wizard-pack-install = Installera\r
\r
wizard-pack-installing = Installerar…\r
\r
settings-services-pastebin = Pastebin Service\r
\r
settings-services-pastebin-desc = Valfri logg / krascha uppladdning & delning. Typ, bas-URL och token är kvar; tom bas-URL använder tjänstens standard.\r
\r
settings-pastebin-type = Klistra in servicetyp\r
\r
settings-pastebin-base-url = Bas URL\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = valfri\r
\r
settings-services-servers = Tjänstens servrar\r
\r
settings-metadata-server = Metadata Server\r
\r
settings-metadata-server-desc = Anpassad Meta v1-bas-URL; tom = standard Mojang/Prism/Freesm felsökningskedja.\r
\r
settings-assets-server = Tillgångar Server\r
\r
settings-fml-libraries-server = Äldre FML-biblioteksserver\r
\r
settings-fml-libraries-server-desc = Custom Legacy Forge/FML libraries base URL (Minecraft 1.5.2 och tidigare); tom = default.\r
\r
settings-user-agent = Användarens agent\r
\r
settings-use-default = Använd standard\r
\r
settings-services-api-keys = API Nycklar\r
\r
settings-msa-client-id = Microsoft Authentication (MSA Client ID)\r
\r
settings-msa-client-id-desc = Anpassad åsidosättning; tom = inbyggd standard.\r
\r
settings-modrinth-token = Modrinth (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = valfri personlig token\r
\r
settings-modrinth-token-desc = Valfri personlig token bifogas via auktorisering när den är konfigurerad; tom = nyckelfri. Visas aldrig igen efter att du sparat.\r
\r
settings-technic-key = Teknik (Technic API / Platform Key)\r
\r
settings-technic-api-base = Technic API bas-URL\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Tjänster sparade.\r
\r
wizard-curseforge-packs = CurseForge Modpacks\r
\r
wizard-curseforge-search = Sök CurseForge modpacks…\r
\r
wizard-curseforge-keyless = CurseForge behöver en API-nyckel och aktiverad integration. Konfigurera den i Inställningar -> Tjänster -> API-nycklar -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Öppna i webbläsaren för att ladda ner manuellt\r
\r
worlds-browse-curseforge = Bläddra bland CurseForge Worlds\r
\r
worlds-curseforge-title = Förbannelse världar\r
\r
worlds-curseforge-notice = CurseForge världar behöver CurseForge aktiverat + en API-nyckel. Om en värld är blockerad för distribution, öppna den i din webbläsare och importera manuellt.\r
\r
worlds-curseforge-install = Installera\r
\r
worlds-curseforge-blocked = Blockerad för distribution\r
\r
worlds-curseforge-installed = CurseForge värld installerad.\r
\r
settings-pastebin-type-custom = Anpassad\r
\r
platform-custom = Anpassad\r
\r
platform-import = Importera\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = Förbannelse\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrint\r
\r
platform-technic = Teknik\r
\r
loader-none = Ingen\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Smedja\r
\r
loader-fabric = Tyg\r
\r
loader-quilt = Kvilt\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Renrum\r
\r
loader-legacy-fabric = Äldre tyg\r
\r
loader-horizon = Horisont (Rust)\r
\r
browse-search-worlds-curseforge = Sök CurseForge världar.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Endast nedladdningsbara\r
\r
browse-worlds-no-downloadable = Inga nedladdningsbara världar matchar detta filter.\r
\r
browse-worlds-searching = Söker förbannelseForge.\r
\r
browse-worlds-files-loading = Laddar världsfiler.\r
\r
browse-worlds-select = Välj en värld för att inspektera den.\r
\r
browse-worlds-files-empty = Inga filer listade för den här världen.\r
\r
browse-worlds-file-version = Världsfil\r
\r
browse-worlds-download-install = Ladda ner och installera världen\r
\r
browse-worlds-installing = Installerar värld.\r
\r
browse-worlds-blocked-fallback = Denna värld är blockerad för distribution. Öppna sin CurseForge sida i din webbläsare för att ladda ner den manuellt.\r
\r
browse-worlds-open-page = Öppna CurseForge sida\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Blockerad för distribution\r
\r
download-stage-downloading = Hämtar\r
\r
download-stage-installing = Installerar\r
\r
download-stage-resolving = Löser\r
\r
download-stage-extracting = Extraherar\r
\r
edit-components-loader-version = Ladda version: { $version}\r
\r
edit-components-loader-latest = senaste stabila\r
\r
edit-loader-title = Ändra mod laddare\r
\r
edit-loader-desc = Uppdaterar den här instansens metadata. Laddarartefakter laddas ner vid lanseringen; inga filer kopieras nu.\r
\r
edit-loader-horizon-note = Horizon är en ursprunglig rost motor och kan inte bytas härifrån.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Laddarversion (tom = senaste stable)\r
\r
edit-loader-save = Tillämpa laddare\r
\r
edit-loader-saving = Tillämpar.\r
\r
edit-loader-saved = Mod-laddaren uppdaterad.\r
\r
edit-vanilla-title = Ingen mod laddare installerad\r
\r
edit-vanilla-desc = Vanilla och Horizon instanser kan inte köra mods. Installera Fabric, Quilt, Forge, NeoForge eller en annan stödd laddare i versionskomponenter, sedan komma tillbaka för att lägga till mods.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Installera en mod laddare innan du laddar ner mods.\r
\r
edit-show-incompatible = Visa inkompatibla\r
\r
edit-sort-enabled = Aktiverad\r
\r
edit-sort-name = Namn\r
\r
edit-sort-version = Version\r
\r
edit-sort-size = Storlek\r
\r
edit-sort-modified = Ändrad\r
\r
edit-mods-no-match = Inga installerade moddar matchar detta filter.\r
\r
edit-mod-actions = Åtgärder\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Aktiverad\r
\r
edit-mod-disabled = Inaktiverad\r
\r
edit-mod-description-empty = Detta mod's metadata innehåller ingen beskrivning.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Fil\r
\r
edit-mod-incompatible-badge = Inkompatibel\r
\r
edit-mod-incompatible-version = Denna mod byggdes inte för Minecraft { $version}.\r
\r
edit-select-mod-hint = Välj en mod för att inspektera dess metadata och aktivera, inaktivera eller ta bort den.\r
\r
edit-view-configs = Visa konfigurationer\r
\r
edit-view-configs-title = Öppnar instans konfigurationsmappen\r
\r
mod-show-incompatible = Visa inkompatibla\r
\r
mod-incompatible = Inkompatibel\r
\r
mod-incompatible-title = Inkompatibel version\r
\r
mod-incompatible-confirm = Den här versionen matchar inte instansens Minecraft-version eller laddare. Installera den ändå?\r
\r
mod-install-anyway = Installera ändå\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Vissa moddar kunde inte laddas ner automatiskt\r
\r
curse-blocked-explain = Dessa CurseForge mods blockeras för tredjepartsdistribution eller kunde inte lösas. Ladda ner dem i din webbläsare, sedan installerar TwilightMC matchande burkar i minecraft/mods automatiskt.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Öppna\r
\r
curse-blocked-open-all = Öppna alla\r
\r
curse-blocked-downloads-watcher = Titta på din nedladdningsmapp för matchande .jar-filer\r
\r
curse-blocked-watching = Titta på nedladdningar\r
\r
curse-blocked-installed = Installerad\r
\r
curse-blocked-still-missing = Saknas fortfarande\r
\r
curse-blocked-exact-url = Exakt nedladdnings-URL\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Säkerhetsdata efter modgrad\r
\r
modgrade-view-page = Visa på Modgrad\r
\r
modgrade-confirmed-malware = Bekräftad skadlig kod\r
\r
modgrade-warning = Varning för säkerhet\r
\r
modgrade-blocked-download = Ladda ner blockerad: malware bekräftat på denna plattform\r
\r
modgrade-not-checked = Inte kontrollerad\r
\r
modgrade-offline = Offline: användning av cachade säkerhetsdata\r
\r
modgrade-feed-enabled = Modgrade malware feed (offline, noll-telemetry)\r
\r
modgrade-live-lookup-enabled = Modgrade live project lookup (opt-in)\r
\r
modgrade-settings-section = Säkerhet för Modgrad\r
\r
settings-instances-source = Katalog för instans\r
\r
settings-instances-source-twilightmc = TwilightMC katalog\r
\r
settings-instances-source-prism = Prisma / MultiMC katalog\r
\r
settings-instances-source-freesm = Freesm katalog\r
\r
settings-instances-source-auto = Auto (föredrar Prism/Freesm)\r
\r
dialog-export-mrpack = Exportera Modrinth paket\r
\r
filter-mrpack = Modrinth paket (.mrpack)\r
\r
edit-export-mrpack = Exportera .mrpack\r
\r
settings-unlocked-secrets = Upplåsta hemligheter\r
\r
settings-unlocked-secrets-desc = Hemliga teman som du har upptäckt.\r
\r
settings-secret-theme = Hemligt tema\r
\r
easter-egg-unlocked = Hemligt tema olåst: { $name}\r
\r
badapple-title = Dåligt Apple!!\r
\r
badapple-play = Spela\r
\r
badapple-pause = Pausa\r
\r
badapple-reset = Reset\r
\r
badapple-close = Stäng\r
\r
badapple-canvas-label = Dålig Apple siluett animation\r
\r
badapple-note = En monokrom siluett hyllning. Inget ljud buntas.\r
\r
theme-preset-christmas-dark = Mörk jul\r
\r
theme-preset-christmas-light = Julljus\r
\r
settings-seasonal-theme = Säsongstema (Auto Christmas i december)\r
\r
settings-seasonal-theme-desc = Växla automatiskt till julmörker eller ljus under december.\r
\r
settings-seasonal-enabled = Säsongsbetonat tema aktiverat.\r
\r
settings-seasonal-disabled = Säsongsbetonat tema inaktiverat.\r
\r
settings-december-banner = Det är december — prova jul Mörka/Ljus?\r
\r
settings-december-apply = Tillämpa jultema\r
\r
settings-december-dismiss = Avfärda\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Laddar komponenter.\r
\r
vc-filter-placeholder = Filtrera komponenter.\r
\r
vc-col-name = Namn\r
\r
vc-col-version = Version\r
\r
vc-col-type = Typ\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Mellanliggande Mappings\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Anpassad\r
\r
vc-badge-custom = Anpassad\r
\r
vc-badge-disabled = Inaktiverad\r
\r
vc-toggle-enabled = Växla aktiverad\r
\r
vc-saved = Komponent sparad.\r
\r
vc-removed = Komponent borttagen.\r
\r
vc-customized = Komponent anpassad till en lokal patch.\r
\r
vc-reverted = Lokal patch återställd.\r
\r
vc-version-changed = Version satt till { $version}.\r
\r
vc-patch-saved = Patch sparad.\r
\r
vc-added = Komponent tillagd.\r
\r
vc-jarmod-added = Jar mod tillagd.\r
\r
vc-install-loader = Installera Loader...\r
\r
vc-change-version = Ändra version...\r
\r
vc-move-up = Flytta upp\r
\r
vc-move-down = Flytta ned\r
\r
vc-remove = Radera\r
\r
vc-customize = Anpassa\r
\r
vc-revert = Återgå\r
\r
vc-edit-json = Redigera JSON...\r
\r
vc-add-empty = Lägg till tom...\r
\r
vc-add-jarmod = Lägg till i Minecraft.jar...\r
\r
vc-download-all = Ladda ner alla\r
\r
vc-reload = Reload\r
\r
vc-apply = Tillämpa\r
\r
vc-add = Lägg till\r
\r
vc-loader-installed = Laddare installerad.\r
\r
vc-loader-note = Matchande mellanhand mappningar och LWJGL läggs till automatiskt när det behövs.\r
\r
vc-mapping-version = Mellanliggande version (tom = match Minecraft)\r
\r
vc-mapping-version-hint = matcha Minecraft\r
\r
vc-change-version-title = Ändra version: { $name}\r
\r
vc-version-search = Sök versioner.\r
\r
vc-version-manual = Eller ange en version manuellt.\r
\r
vc-no-versions = Inga versioner hittades.\r
\r
vc-type-release = Släpp\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Gammal Beta\r
\r
vc-type-old-alpha = Gammal Alpha\r
\r
vc-recommended = rekommenderad\r
\r
vc-detail-kind = Snäll\r
\r
vc-detail-local-patch = Lokal patch\r
\r
vc-detail-requires = Kräver\r
\r
vc-edit-json-hint = Redigering av lokala patches/<uid>.json override. UID kan inte ändras.\r
\r
vc-empty-name = Komponentens namn\r
\r
vc-download-all-done = Hämtade { $count } komponenter.\r
\r
vc-detail-provenance = Proveniens\r
\r
vc-provenance-upstream = Uppströms Meta\r
\r
vc-detail-conflicts = Konflikter\r
\r
common-copied = Kopierad\r
\r
server-copy-failed = Kunde inte kopiera\r
\r
server-state-crashed = Kraschad\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Programvara\r
\r
server-tab-plugins = Tillägg\r
\r
server-address = Serverns adress\r
\r
server-backups-open = Öppna\r
\r
server-snapshots-note = Anteckning\r
\r
server-snapshots-meta = Version / filer\r
\r
server-snapshots-created = Ögonblicksbild skapad.\r
\r
server-software-desc = Växla, uppgradera, nedgradera eller installera om serverprogramvaran och Minecraft-versionen på plats. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, och \`eula.txt\` bevaras.\r
\r
server-software-current = Nuvarande\r
\r
server-software-label = Server programvara\r
\r
server-software-version = Minecraft version\r
\r
server-software-loader-version = Ladda version (valfritt)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` bevaras; den inaktuella artefakten är återlöst.\r
\r
server-software-blocked-running = Stoppa servern innan du byter programvara.\r
\r
server-software-applying = Tillämpar.\r
\r
server-software-apply = Tillämpa programvara\r
\r
server-software-updated = Serverprogramvara uppdaterad.\r
\r
server-plugins-desc = Hantera \`.jar\`s i \`plugins/\` (Paper/Purpur/Velocity) eller \`mods/\` (Fabric/Forge/NeoForge); aktivera/inaktivera (\`.jar.disabled\`), ladda upp, ta bort och 1-klicksinstallera från Modrinth.\r
\r
server-plugins-add-local = Ladda upp .jar\r
\r
server-plugins-empty = Inga plugins/moddar installerade.\r
\r
server-plugins-added = Plugin tillagd.\r
\r
server-plugins-installed = Plugin installerad.\r
\r
server-plugins-delete-confirm = Ta bort { $name}?\r
\r
server-plugins-enable = Aktivera\r
\r
server-plugins-disable = Inaktivera\r
\r
server-plugins-search-placeholder = Sök Modrinth plugins / mods...\r
\r
server-plugins-no-results = Inga resultat.\r
\r
server-plugins-install = Installera\r
\r
server-stop = Stoppa\r
\r
security-passed = Säkert / passerat\r
\r
security-warning = Varning\r
\r
security-confirmed-malware = Bekräftad skadlig kod\r
\r
security-unverified = Overifierad / Rensad\r
\r
security-not-checked = Inte kontrollerad\r
\r
security-scan-safety = Skanna säkerhet\r
\r
security-scan-plugins-safety = Scan Plugins Säkerhet\r
\r
security-scanning = Skannar.\r
\r
security-scanned = Säkerhetsskanning slutförd.\r
\r
security-scan-failed = Skanning misslyckades.\r
\r
security-attribution = Säkerhetsdata efter Modgrade.\r
\r
security-section = Säkerhet & Skanning av skadlig kod\r
\r
security-offline-note = Offline malware.json feed använder noll per mod telemetri; live lookup förfrågningar offentliga Modrinth/CurseForge ID eller valda filhashar när utlöses.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Modrinth hashverifiering (version_file SHA-1)\r
\r
security-block-malware = Bekräftad skadlig kod kan inte laddas ner.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & minne\r
\r
inst-settings-tab-window = Fönster & Konsol\r
\r
inst-settings-tab-env = Miljö & kommandon\r
\r
inst-settings-tab-notes = Anteckningar\r
\r
inst-settings-override = Åsidosätt Globala inställningar\r
\r
inst-settings-reset = Återställ till globala standardvärden\r
\r
inst-settings-save = Spara inställningar\r
\r
inst-settings-saved = Instansinställningar sparade.\r
\r
inst-settings-reset-done = Instans åsidosätter återställs till globala standardinställningar.\r
\r
inst-settings-loading = Laddar instansinställningar...\r
\r
inst-settings-save-failed = Kunde inte spara instans inställningar.\r
\r
inst-settings-using-global = Använda globala launcher-inställningar.\r
\r
inst-settings-java-title = Java Installation\r
\r
inst-settings-java-select = Upptäckt Java Runtime\r
\r
inst-settings-java-auto = Auto-detektering / Global standard\r
\r
inst-settings-java-path = Anpassad Java körbar\r
\r
inst-settings-java-path-placeholder = Sökväg till javaw / java körbar\r
\r
inst-settings-java-browse = Bläddra...\r
\r
inst-settings-java-skip-compat = Hoppa över Java kompatibilitetskontroll\r
\r
inst-settings-memory-title = Minne & sophämtare\r
\r
inst-settings-memory-min = Minsta minne (MiB)\r
\r
inst-settings-memory-max = Maximalt minne (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Standard\r
\r
inst-settings-gc-auto = Automatiskt\r
\r
inst-settings-gc-zgc = Generell ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = Aikars G1GC\r
\r
inst-settings-gc-custom = Anpassad\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Argument Applikation\r
\r
inst-settings-jvm-mode-replace = Ersätt globala JVM-args\r
\r
inst-settings-jvm-mode-append = Lägg till i globala JVM-args\r
\r
inst-settings-jvm-args-placeholder = t.ex. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Partifönstret\r
\r
inst-settings-window-maximized = Starta Maximerad / Helskärm\r
\r
inst-settings-window-width = Fönsterbredd (px)\r
\r
inst-settings-window-height = Fönsterhöjd (px)\r
\r
inst-settings-console-title = Konsol och konto\r
\r
inst-settings-console-inherit = Ärv global\r
\r
inst-settings-console-yes = Ja\r
\r
inst-settings-console-no = Nej\r
\r
inst-settings-show-console = Visa konsolen medan du kör\r
\r
inst-settings-auto-close-console = Auto-stäng konsolen när spelet avslutas rent\r
\r
inst-settings-account-label = Föredraget konto\r
\r
inst-settings-account-global = Använd aktivt globalt konto\r
\r
inst-settings-env-title = Miljövariabler\r
\r
inst-settings-env-desc = Anpassade miljövariabler som skickades till Minecrafts barnprocess.\r
\r
inst-settings-env-key = Variabelt namn\r
\r
inst-settings-env-value = Värde\r
\r
inst-settings-env-add = Lägg till variabel\r
\r
inst-settings-env-empty = Inga miljövariabler per instans definierade.\r
\r
inst-settings-commands-title = Starta kommandon och krokar\r
\r
inst-settings-commands-warning = Säkerhetsanteckning: Wrapper, pre-launch och post-exit kommandon exekvera direkt med dina lokala användarrättigheter. Ange endast kommandon du litar på.\r
\r
inst-settings-wrapper-cmd = Wrapper Kommando\r
\r
inst-settings-wrapper-placeholder = t.ex. gamemoderun eller mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Förstart av kommando\r
\r
inst-settings-prelaunch-placeholder = Körs innan Minecraft startar (utan avbrott från utgång)\r
\r
inst-settings-postexit-cmd = Efter avslutat kommando\r
\r
inst-settings-postexit-placeholder = Körs efter Minecraft utgångar\r
\r
inst-settings-commands-vars-hint = Tillgängliga variabler: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Instans anteckningar\r
\r
inst-settings-notes-desc = Personliga anteckningar, modpack-påminnelser eller serveradresser för denna instans.\r
\r
inst-settings-notes-placeholder = Skriv anteckningar för denna instans...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Optimera och deduplicera automatiskt efter installationer\r
\r
cas-auto-deduplicate-desc = Kör icke-blockerande bakgrundsdeduplicering av mods/, resourcepacks/, och shaderpacks/ in i den globala CAS-butiken när nollkopieringslänkning är aktiverad.\r
\r
security-partly-checked = Delvis kontrollerad\r
\r
security-modgrade-lookup = Modgrad uppslag\r
\r
security-modgrade-lookup-title = Kör Modgrade Project Lookup API-kontroll\r
\r
security-modgrade-looking-up = Tittar upp...\r
\r
security-modgrade-lookup-done = Modgradsökning komplett ({ $count } objekt markerade).\r
\r
security-modgrade-lookup-failed = Uppslagning av Modgrad misslyckades.\r
\r
security-modgrade-view-page = Visa på Modgrad\r
`;export{r as default};
