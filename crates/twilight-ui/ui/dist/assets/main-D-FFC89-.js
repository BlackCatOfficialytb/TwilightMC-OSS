const e=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Kanselleer\r
\r
common-save = Bewaar\r
\r
common-close = Sluit\r
\r
common-open = Oop\r
\r
common-reset = Herset\r
\r
common-restore = Restoureer\r
\r
common-delete = Verwyder\r
\r
common-clear = Klaar\r
\r
common-copy = Kopieer\r
\r
common-rename = Herbenoem\r
\r
common-back = Terug\r
\r
common-next = Volgende\r
\r
common-add = Voeg by\r
\r
common-retry = Probeer weer\r
\r
common-refresh = Verfris\r
\r
common-loading = Laai…\r
\r
common-unknown = onbekend\r
\r
common-none = geen\r
\r
common-on = op\r
\r
common-off = af\r
\r
common-active = Aktief\r
\r
common-default = standaard\r
\r
common-custom = pasgemaak\r
\r
common-ok = OK\r
\r
backend-unavailable = Tauri-agterkant nie beskikbaar in hierdie voorskou nie.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Waarskuwing\r
\r
alert-cancel = Kanselleer\r
\r
alert-ok = OK\r
\r
toast-dismiss = Klik om te verwerp\r
\r
toast-region-label = Kennisgewings\r
\r
toast-logs-copied = Logs gekopieer na die knipbord.\r
\r
toast-copy-failed = Kopieer misluk: { $error}\r
\r
toast-launch-failed = Lansering misluk: { $error}\r
\r
toast-renamed = Herbenoem na { $name}.\r
\r
toast-rename-failed = Herbenaming misluk: { $error}\r
\r
toast-exported-twpack = Uitgevoer { $name } as .twpack.\r
\r
toast-export-failed = Uitvoer misluk: { $error}\r
\r
toast-shortcut-created = Snitpad geskep: { $path}\r
\r
toast-shortcut-failed = Kortpad misluk: { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Voorvalle\r
\r
nav-servers = Bedieners en P2P\r
\r
nav-downloads = Aflaaie\r
\r
nav-settings = Instellings\r
\r
nav-accounts = Rekeninge\r
\r
nav-add-instance = Voeg instansie by\r
\r
nav-manage-accounts = Bestuur rekeninge\r
\r
nav-manage-signin = Bestuur en teken in\r
\r
nav-expand-sidebar = Verruim die sybalk\r
\r
nav-collapse-sidebar = Vou sybalk in\r
\r
nav-back-instances-title = Terug na die instansiebiblioteek\r
\r
mode-launcher = Lansierprogram\r
\r
mode-client = Kliënt\r
\r
status-ready = Gereed\r
\r
status-launching = Loop { $name }…\r
\r
status-launching-server = Loop { $name } → { $server }…\r
\r
status-launching-world = Loop { $name } → wêreld "{ $world }"…\r
\r
status-launch-failed = Lansering misluk\r
\r
status-modpack-installed = Modpakket geïnstalleer.\r
\r
status-instance-trash = Instantansie na asblik verskuif.\r
\r
status-instance-deleted = Instantie verwyder.\r
\r
status-moved-group = Geskuif { $name } na { $group}.\r
\r
status-ungrouped = { $name } is ongegroepeer.\r
\r
status-copied = Gekopieer { $name}.\r
\r
status-copy-failed = Kopieer misluk: { $error}\r
\r
status-renamed = Herbenoem { $name } na { $newName}.\r
\r
status-exported = Geëksporteer na { $path}.\r
\r
status-packing = Pak met 7z…\r
\r
status-shortcut-created = Snitpad geskep: { $path}\r
\r
status-instance-created = Instantie { $name } geskep.\r
\r
status-twpack-imported = .twpack ingevoer.\r
\r
status-file-picker-unavailable = Lêer-kieser is nie beskikbaar in hierdie opbou nie.\r
\r
status-java-saved = Java-instellings is gestoor.\r
\r
status-folders-updated = Mappe is opgedateer.\r
\r
status-staging-cleaned = Berei voor. Gereinig.\r
\r
page-instances-title = Voorvalle\r
\r
page-instances-subtitle = Jou biblioteek — maak die towenaar oop of laat 'n pakkie val.\r
\r
page-servers-title = Bedieners en P2P\r
\r
page-servers-subtitle = Skep en bestuur plaaslike bedieners met die Minekube Connect-tunnel.\r
\r
page-downloads-title = Aflaaie\r
\r
page-downloads-subtitle = Direkte aflaaie beland in 'n latere mylpaal.\r
\r
header-back-instances = Terug na instansies\r
\r
action-add-instance = Voeg instansie by\r
\r
action-instance-folder = Instantie-gids\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Instellings\r
\r
filter-instances = Filter instansies…\r
\r
console-title = Konsole-laai (reële-tyd-logs)\r
\r
console-running = hardloop\r
\r
console-clear = Klaar\r
\r
console-copy = Kopieer\r
\r
console-kill = Doodmaak\r
\r
console-hide = Verberg\r
\r
console-collapse = Vou die konsole in\r
\r
console-expand = Verwyder konsole\r
\r
console-collapse-short = Instorting\r
\r
console-kill-title = Dood die speletjieproses\r
\r
console-empty = Die speletjie-uitset verskyn hier sodra jy dit begin.\r
\r
console-kill-requested = Dood op versoek\r
\r
console-exit-code = Launcher discovered that the process had terminated, with exit code { $code }, or 0x{ $hex }.\r
\r
## Instance grid and card\r
\r
grid-aria = Voorvalle\r
\r
grid-no-match = Geen voorbeelde stem ooreen met "{ $query}".\r
\r
grid-empty-title = Nog geen voorvalle nie\r
\r
grid-empty-body = Skep een vanaf 'n weergawelys, of sleep 'n .mrpack/.twpack in die towenaar.\r
\r
grid-add = Voeg instansie by\r
\r
instance-never-played = Het nog nooit gespeel nie\r
\r
instance-menu = Spyskaart\r
\r
instance-play = Speel\r
\r
instance-edit = Bewerk instansie\r
\r
instance-open-folder = Open vouer\r
\r
instance-view-logs = Beskrywings\r
\r
instance-delete = Verwyder\r
\r
instance-meta-never = Minecraft { $version }\r
\r
instance-meta-played = Minecraft { $version }, laas gespeel op { $date }, totaal gespeel vir { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [een] mod\r
       *[ander] mods\r
    } geïnstalleer\r
\r
instance-name = Instanzienaam\r
\r
## Instance context panel\r
\r
ctx-aria = Gekose instansie-besonderhede\r
\r
ctx-close-title = Sluit paneel (Esc)\r
\r
ctx-close-aria = Kies duidelik en sluit die instansie-paneel\r
\r
ctx-change-icon-title = Verander instansie-ikoon\r
\r
ctx-change-icon-aria = Verander die ikoon vir hierdie instansie\r
\r
ctx-rename-title = Herbenoem instansie\r
\r
ctx-rename-aria = Herbenoem instansie\r
\r
ctx-group = Groep\r
\r
ctx-launch-title = Lansering { $name}\r
\r
ctx-launch-running = 'n spel is reeds aan die gang\r
\r
ctx-kill-title = Stop die hardloopspel\r
\r
ctx-change-group-title = Skuif hierdie instansie na 'n ander groep\r
\r
ctx-group-none = Geen groep\r
\r
ctx-new-group = Nuwe groep…\r
\r
ctx-add-group = Voeg by\r
\r
ctx-folder-title = Maak die instansie-lêergids oop\r
\r
ctx-folder-unknown = Berging onbekend\r
\r
ctx-export-zip-title = Eksporteer hierdie instansie as 'n .zip\r
\r
ctx-export-twpack-title = Eksporteer hierdie instansie as 'n gekomprimeerde .twpack (7z)\r
\r
ctx-copy-title = Kloon hierdie instansie\r
\r
ctx-shortcut-title = Skep 'n lessenaar-kortpad wat hierdie instansie begin\r
\r
action-launch = Lansering\r
\r
action-kill = Doodmaak\r
\r
action-edit = Redig\r
\r
action-change-group = Groep verander\r
\r
action-folder = Gids\r
\r
action-export = Uitvoer\r
\r
action-export-twpack = Eksporteer .twpack\r
\r
action-copy = Kopieer\r
\r
action-delete = Verwyder\r
\r
action-shortcut = Skep kortpad\r
\r
action-rename = Herbenoem\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [een] { $hours } uur\r
       *[ander] { $hours } ure\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [een] { $minutes } minuut\r
       *[ander] { $minutes } minute\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [een] { $seconds } sekonde\r
       *[ander] { $seconds } sekondes\r
    }\r
\r
## Client mode\r
\r
client-no-account = Geen rekening gekies nie\r
\r
client-no-account-body = Kies of skep 'n rekening om jou karakter hier te sien.\r
\r
client-open-accounts = Oop rekeningbestuurder\r
\r
client-skin-title = Ruil die vel PNG\r
\r
client-cape-title = Ruil die mantel PNG\r
\r
client-reset-title = Terug na die standaard voorkoms\r
\r
client-skin = Vel…\r
\r
client-cape = Kaap…\r
\r
client-reset = Herset\r
\r
client-quick-launch = Vinnige lansering\r
\r
client-no-instances = Nog geen voorvalle nie\r
\r
client-console-title = Maak die konsolelaai oop\r
\r
client-console = Konsole\r
\r
client-launch = LOAD SPEL\r
\r
client-game-running = SPELBESTURING…\r
\r
client-no-instance = Geen instansie gekies\r
\r
client-my-servers = My bedieners\r
\r
client-servers-note = Slegs jy besluit wat hier woon\r
\r
client-join = Sluit aan\r
\r
client-join-title = Sluit aan by { $address } saam met { $instance}\r
\r
client-remove-pin = Verwyder van my bedieners\r
\r
client-no-pins = Nog geen vasgepinde bedieners nie — voeg een hieronder by.\r
\r
client-pin-name = Naam\r
\r
client-pin-address = gasheer.of.ip[:poort]\r
\r
client-pin = Speld vas\r
\r
client-pin-invalid = Adres moet 'n gasheernaam wees (opsioneel gasheer:poort).\r
\r
accounts-overview = Oorsig\r
\r
accounts-add = Voeg rekening by\r
\r
accounts-saved = Gespaarde rekeninge\r
\r
accounts-sections-aria = Rekeninge-afdelings\r
\r
accounts-overview-title = Rekeningoorsig\r
\r
accounts-overview-desc = Die karakter se lanseringsgebruik, met die hoed/baadjielaag ingesluit.\r
\r
accounts-preview-title = Voorskou { $name }\r
\r
accounts-active-badge = AKTIEF\r
\r
accounts-uuid = Profiel-UUID\r
\r
accounts-skin-source = Velbron\r
\r
accounts-cape = Kaap\r
\r
accounts-renewable = Herwinde token\r
\r
accounts-skin-default = standaard (Steve/Alex)\r
\r
accounts-skin-custom = pasgemaakte vel\r
\r
accounts-cape-custom = pasgemaakte mantel\r
\r
accounts-none = geen\r
\r
accounts-token-yes = ja — stille opdateer beskikbaar\r
\r
accounts-token-no = nee\r
\r
accounts-empty-title = Nog geen rekeninge nie\r
\r
accounts-empty-body = Voeg 'n vanlynprofiel by, teken aan met Ely.by of Microsoft, of wys na enige pasgemaakte Yggdrasil-bediener — alles is in die Afdeling Rekeningbyvoeging.\r
\r
accounts-add-one = Voeg 'n rekening by\r
\r
accounts-add-title = Voeg rekening by\r
\r
accounts-add-desc = Aflynprofiele, Ely.by (blaaier- of toestelkode), Microsoft en pasgemaakte Yggdrasil-bedieners.\r
\r
accounts-saved-title = Gespaarde rekeninge\r
\r
accounts-saved-desc = Stel die aktiewe profiel in, vernuwe tokens geruisloos, wysig skins — of verwyder rekeninge.\r
\r
account-type-offline = Nie aanlyn nie\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Vel en mantel\r
\r
account-refresh-title = Vernuwe geruisloos die token van hierdie rekening\r
\r
account-refreshing = Verfrissende…\r
\r
account-refresh = Verfris-token\r
\r
account-set-active = Stel aktief\r
\r
account-remove = Verwyder\r
\r
accounts-remove-confirm-title = Verwyder { $name}?\r
\r
accounts-remove-confirm = Hierdie rekening en sy gestoorde veldata sal uit die lanseerder verwyder word. Jy kan dit later weer byvoeg.\r
\r
accounts-removed = Rekening verwyder\r
\r
account-no-accounts = Nog geen rekeninge nie — voeg een hierbo by.\r
\r
account-skin-label = Vel:\r
\r
account-cape-label = Kappie:\r
\r
account-editor-save = Bewaar\r
\r
account-editor-clear = Klaar\r
\r
choose-skin = Kies 'n vel-PNG\r
\r
choose-cape = Kies 'n mantel PNG\r
\r
filter-png-textures = PNG-teksture\r
\r
## Sign in\r
\r
signin-tab-offline = Nie aanlyn nie\r
\r
signin-tab-elyby = Ely.by\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Pasgemaak\r
\r
signin-offline-placeholder = Oflinienaam (3–16 letters, syfers, _)\r
\r
signin-offline-uuid = JVM UUID v3 voorskou:\r
\r
signin-offline-note = Geen wagwoord, geen verifikasie — die spel loop as hierdie gebruikersnaam met 'n deterministiese aflyn-UUID.\r
\r
signin-add = Voeg by\r
\r
signin-ms = Meld aan met Microsoft\r
\r
signin-ms-note = 'n toestelkode maak die aanmelding by microsoft.com/link oop — geen wagwoord kom ooit in die launcher in nie.\r
\r
signin-requesting = Versoek 'n toestelkode…\r
\r
signin-enter-code = Voer hierdie kode by\r
\r
signin-device-code = Toestelkode\r
\r
signin-copied = Gekopieer\r
\r
signin-copy-code = Kopieer kode\r
\r
signin-restart = Herbegin\r
\r
signin-waiting = Ek wag vir jou om jou aanmelding by… te voltooi.\r
\r
signin-signed-in = Ingeteken - rekening gestoor.\r
\r
signin-ely-done = Ingelog - die Ely.by-rekening is gestoor en aktief.\r
\r
signin-another = Meld aan by 'n ander rekening\r
\r
signin-ely-title = Meld aan by Ely.by\r
\r
signin-ely-browser = Meld aan met blaaier (aanbeveel)\r
\r
signin-ely-waiting = Wag vir die blaaier…\r
\r
signin-ely-browser-note = Open account.ely.by in jou blaaier en keer outomaties terug — geen wagwoord kom ooit in die launcher voor nie.\r
\r
signin-ely-device = Gebruik eerder 'n toestelkode.\r
\r
signin-ely-open = Maak bladsy oop\r
\r
signin-ely-classic = Klassieke aanmelding (terugval) — gebruikersnaam en wagwoord\r
\r
signin-ely-classic-note = Jou vel, mantel en UUID kom reguit van Ely.by. Launches inspuit die SHA-256-geverifieerde authlib-inspuitagent wat op authserver.ely.by gemik is — geen URL om te konfigureer nie.\r
\r
signin-username-email = Ely.by gebruikersnaam of e-pos\r
\r
signin-password = Wagwoord\r
\r
signin-signing-in = Aanmelding by…\r
\r
signin-sign-in = Teken aan\r
\r
signin-custom-url = Bediener-URL (authlib-injector)\r
\r
signin-custom-username = Gebruikersnaam (3–16 letters, syfers, _)\r
\r
signin-skin-png = Vel PNG:\r
\r
signin-cape-png = Kaap PNG:\r
\r
signin-add-custom = Voeg pasgemaakte rekening by\r
\r
signin-custom-note = Die lanseerder haal outomaties die SHA-256-geverifieerde authlib-injector-agent in na <shared>/libraries/ by die volgende lansering van hierdie rekening.\r
\r
## Settings\r
\r
settings-sections-aria = Instellingsafdelings\r
\r
settings-back-title = Terug na die instansiebiblioteek\r
\r
settings-appearance = Uiterlike voorkoms\r
\r
settings-java = Java en geheue\r
\r
settings-horizon = Horison-enjin\r
\r
settings-storage = Mappe\r
\r
settings-api = Dienste\r
\r
settings-accessibility = Toeganklikheid\r
\r
settings-about = Oor & Opdaterings\r
\r
settings-accounts-title = Maak die toegewyde rekeningsbladsy oop.\r
\r
settings-appearance-title = Uiterlike voorkoms\r
\r
settings-appearance-desc = Temamodus en die aksent wat die hele lanseerder herkleur.\r
\r
settings-theme = Tema\r
\r
settings-theme-ground-title = { $name }:{ $ground}\r
\r
settings-dark-ground = Donker grond\r
\r
settings-light-ground = Ligte grond\r
\r
settings-accent = Akzentkleur\r
\r
settings-icon-pack = Ikona-pakket\r
\r
settings-icon-pack-desc = Die glysetsel wat regoor die lanseerder gebruik word. Fluent (Outomaties) volg die tema.\r
\r
pack-hint-fluent-auto = Freesm Vloeiend · volg die tema\r
\r
pack-hint-fluent = Freesm Vloeiend · ligte ink\r
\r
pack-hint-fluent_dark = Freesm Vloeiend · wit ink\r
\r
pack-hint-breeze_dark = Prism · KDE Breeze donker\r
\r
pack-hint-breeze_light = Prism · KDE Breeze lig\r
\r
pack-hint-pe_colored = Prisma · volkleur PE\r
\r
pack-hint-twemoji = Emoji-glyfe · die klassieke voorkoms\r
\r
theme-preset-twilight-dark = Skemerduisternis\r
\r
theme-preset-twilight-light = Skemerlig\r
\r
theme-preset-catppuccin-latte = Katpuppel Latte\r
\r
theme-preset-catppuccin-frappe = Katpuprisj Frappé\r
\r
theme-preset-catppuccin-macchiato = Katpuppinkie-makiato\r
\r
theme-preset-catppuccin-mocha = Katpuppink-mocha\r
\r
theme-preset-nord = Noord\r
\r
theme-preset-tokyo-night = Tokio Nag\r
\r
theme-preset-gruvbox-dark = Gruvbox Donker\r
\r
theme-preset-gruvbox-light = Gruvbox Lig\r
\r
theme-preset-high-contrast = Hoë kontras\r
\r
icon-pack-fluent-auto = Vloeiend (Outomaties)\r
\r
icon-pack-fluent = Vloeiende lig\r
\r
icon-pack-fluent_dark = Vloeiend donker\r
\r
icon-pack-breeze_dark = Breeze Donker\r
\r
icon-pack-breeze_light = Breezelig\r
\r
icon-pack-pe_colored = Prism PE gekleurd\r
\r
icon-pack-twemoji = Tweemoji\r
\r
settings-custom-theme = Skep 'n pasgemaakte tema\r
\r
settings-custom-theme-desc = Bou jou eie palet; dit leef in hierdie blaaier en sluit by die rooster hierbo aan.\r
\r
settings-theme-name = Tema-naam\r
\r
settings-ground-type = Grondtipe\r
\r
settings-dark = Donker\r
\r
settings-light = Lig\r
\r
settings-token-bg1 = Doek\r
\r
settings-token-bg2 = Oppervlakte\r
\r
settings-token-bg3 = Fyn\r
\r
settings-token-border1 = Grenze\r
\r
settings-token-fg1 = Teks\r
\r
settings-token-fg2 = Verswakte teks\r
\r
settings-token-accent1 = Klem\r
\r
settings-token-accent2 = Steraksent\r
\r
settings-token-color-label = { $label } kleur\r
\r
settings-token-hex-label = { $label } heks\r
\r
settings-clone-theme = Kloon aktiewe tema\r
\r
settings-save-theme = Bewaar tema\r
\r
settings-import-export = Invoer / uitvoer\r
\r
settings-theme-json = Plak 'n uitgevoerde tema-JSON hier\r
\r
settings-export-draft = Uitvoer-wetsontwerp\r
\r
settings-import-json = Invoer vanaf JSON\r
\r
settings-clone-title = Kopieer die kleure van die aktiewe tema in die bouwer.\r
\r
settings-export-title = Skryf die bouer-ontwerp in die veld\r
\r
settings-import-title = Bewaar die JSON in die veld as 'n pasgemaakte tema en pas dit toe.\r
\r
settings-custom-loaded = Laai die tokens van die aktiewe tema — pas aan en stoor.\r
\r
settings-theme-saved = Gespaar "{ $name}".\r
\r
settings-theme-deleted = Tema verwyder.\r
\r
settings-theme-exported = Tema-JSON hieronder geskryf — kopieer dit om te deel.\r
\r
settings-theme-expected = 'n tema-voorwerp is verwag.\r
\r
settings-theme-imported = Ingevoer "{ $name}".\r
\r
settings-theme-import-failed = Invoer misluk: { $error}\r
\r
settings-delete-theme = Verwyder { $name}\r
\r
settings-language = Taal\r
\r
settings-language-desc = Kies die taal van die lanseerder. Veranderings tree onmiddellik in werking.\r
\r
language-en-US = Engels (VSA)\r
\r
language-vi-VN = Vietnamese (in proses)\r
\r
settings-language-translations-title = Help om TwilightMC te vertaal\r
\r
settings-language-fluent-desc = Alle snare is Project Fluent .ftl-lêers in locales/<lang>/main.ftl. Vertalings word deur die gemeenskap op Crowdin aangedryf — ontbrekende tale val terug op Engels.\r
\r
settings-crowdin = Vertaal op Crowdin\r
\r
settings-java-title = Java & Geheue\r
\r
settings-java-desc = Watter JVM laat die spel loop en hoeveel geheue dit kry.\r
\r
settings-java-runtime = Java-uitvoeromgewing\r
\r
settings-java-auto = Outomatiese ontdekking (aanbeveel)\r
\r
settings-java-option = Java { $major } — { $home }\r
\r
settings-java-custom-option = Pasgemaak — { $path}\r
\r
settings-java-probing = Ondersoek stelselwortels…\r
\r
settings-java-none = Geen uitvoertye opgespoor nie.\r
\r
settings-java-rescan = Herlaai JRE's\r
\r
settings-java-browse = Blaai / Voeg pasgemaakte Java-… by\r
\r
settings-java-checking = … nagaan\r
\r
settings-java-apply = Pas toe\r
\r
settings-java-active = Aktiewe uitvoeringstyd:\r
\r
settings-java-auto-lower = outodeteksie\r
\r
settings-java-not-applied = (keuse nog nie toegepas nie)\r
\r
settings-java-added = Bygevoeg Java { $major } ({ $version})\r
\r
settings-java-applied = Getoepas. Ontplooïings sal hierdie uitvoeringstyd gebruik.\r
\r
settings-java-reverted = Teruggeskakel na outo-ontdekking.\r
\r
settings-java-active-badge = aktief\r
\r
settings-memory-title = Geheue-toewysing\r
\r
settings-memory-hint = 0 = standaardlanserder. Aanbeveel: 2048–4096.\r
\r
settings-save-java = Bewaar Java-instellings\r
\r
settings-gc-preset = Vullisversamelaar-voorsetting\r
\r
settings-gc-default = Standaard (JVM-standaard)\r
\r
settings-gc-auto = Outomaties (slim)\r
\r
settings-gc-zgc = Generasie ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = Aikar se G1GC\r
\r
settings-gc-custom = Pasgemaak\r
\r
settings-gc-extra = Bykomende JVM-argumente\r
\r
settings-gc-preview = Regstreekse voorskou van JVM-vlae\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Kies 'n Java-uitvoerbaar\r
\r
filter-java = Java\r
\r
settings-horizon-title = Horison-enjin\r
\r
settings-horizon-desc = Die inheemse Rust-enjin. Instellings wat met die Horizon-laaier geskep word, laat vanilla-wêrelde sonder 'n JVM loop; die lanseerder laai en verifieer Mojang se bates in die gedeelde stoor voor elke lansering. Die binêre lêer word nooit saamgebundel nie — rig die lanseerder op jou eie bou.\r
\r
settings-horizon-store = horizon-resources/ + assets/objects/…\r
\r
settings-horizon-binary = Horison binaire\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (leeg = nie gekonfigureer nie)\r
\r
settings-horizon-browse = Blaai deur…\r
\r
settings-horizon-save = Bewaar\r
\r
settings-horizon-configured = Gekonfigureer\r
\r
settings-horizon-not-configured = Nie gekonfigureer nie\r
\r
settings-horizon-missing = (lêer nie gevind nie)\r
\r
settings-horizon-saved = Gespaar. Horizon-instellings sal met hierdie binaire begin.\r
\r
settings-horizon-cleared = Geklaar. Horizon-instansies kan nie begin totdat 'n binêre lêer ingestel is nie.\r
\r
settings-horizon-contract = Lanseringsooreenkoms:\r
\r
settings-horizon-contract-note = Horizon-uitset vloei in die konsolelaai; om die enjin te stop gebruik dieselfde prosesboom-doodmaak as Java-instansies.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Opsporing geïnstalleer\r
\r
settings-horizon-detected = Opgespoorde bouwerk\r
\r
settings-horizon-none-detected = Geen plaaslike opbou gevind nie.\r
\r
settings-horizon-use = Gebruik\r
\r
settings-horizon-releases = Beskikbare uitgawes\r
\r
settings-horizon-latest = Laaste stal\r
\r
settings-horizon-install = Installeer vrystelling\r
\r
settings-horizon-installed = Het { $tag } geïnstalleer. Dit is nou die aktiewe Horizon-binaire lêer.\r
\r
settings-horizon-no-platform = Daar bestaan geen gepubliseerde opbou vir hierdie platform nie.\r
\r
dev-mode-unlocked = Ontwikkelaarsmodus ontsluit.\r
\r
settings-dev-title = Ontwikkelaar\r
\r
settings-dev-desc = Gevorderde diagnostiek- en foutsporingstoerusting vir ontwikkelaars van launchers en mods. Veranderings hier beïnvloed elke JVM-lancering.\r
\r
settings-dev-hint = TwilightMC-weergawe\r
\r
settings-dev-mode = Ontwikkelaar-modus\r
\r
settings-dev-mode-desc = Onthul ontwikkelaar-gereedskap en maak die WebView-inspekteur-kortpad (F12 / Ctrl+Shift+I) moontlik.\r
\r
settings-dev-open-devtools = Open Webview-ontwikkelaar-gereedskap\r
\r
settings-dev-debugging = Modding en foutsporing\r
\r
settings-dev-jdwp = JDWP-foutopspoor (JVM-lanceringe)\r
\r
settings-dev-jdwp-port = JDWP-poort\r
\r
settings-dev-mixin = Mixin-foutopsporing uitvoer + uitgebreide logboekregistrasie\r
\r
settings-dev-filesystem = Lêerstelsel- en CAS-diagnostiek\r
\r
settings-dev-symlinks = Nie-bevoorregte simskakels\r
\r
settings-dev-symlinks-na = Nie op hierdie platform van toepassing nie\r
\r
settings-dev-cas-root = CAS blob-wortel\r
\r
settings-dev-link-strategy = Skakel strategie\r
\r
settings-dev-refresh = Verfris diagnostiek\r
\r
settings-dev-storage = Stooring en aanbieding\r
\r
settings-dev-inspect-config = Inspekteer twilight_config.json\r
\r
settings-dev-config-title = Raw-lanserkonfigurasie\r
\r
settings-dev-close = Sluit\r
\r
dev-actions-title = Ontwikkelaaraksies\r
\r
dev-copy-command = Kopieer die Raw-opstartopdrag\r
\r
dev-copy-id = Kopieer instansie-ID / slug\r
\r
dev-copy-path = Kopieer bergingspad\r
\r
dev-copied-command = Raw-lanceringbevel gekopieer.\r
\r
dev-copied-id = Instanz-ID gekopieer.\r
\r
dev-copied-path = Stoorpad gekopieer.\r
\r
settings-choose-horizon = Kies die Horizon-enjinbinaire\r
\r
filter-executable = Uitvoerbaar\r
\r
settings-folders-title = Mappe\r
\r
settings-folders-desc = Waar voorbeelde, biblioteke, mods en aflaaie woon. Leë insette hou die verstek onder die app-databestandmap.\r
\r
cas-title = Globale CAS & Nulkopie-skakels\r
\r
cas-desc = 'n gedeelde inhoudsgeadresseerde berging (uv-styl) dedupliseer mod-jars oor instansies terwyl Launch aanhou werk — mods koppel in vanaf die CAS in plaas daarvan om te dupliseer.\r
\r
cas-enable = Gebruik CAS-hardskakels/simboolskakels/verbindinge\r
\r
cas-stats-blobs = CAS-blobs: { $count}\r
\r
cas-stats-size = CAS-grootte: { $size}\r
\r
cas-refresh = Verfris\r
\r
cas-optimize = Optimaliseer en dedupliseer instansies\r
\r
cas-done-deduplicate = Geoptimaliseerde { $files } lêer(e) — herwonne { $size}.\r
\r
cas-gc = Skoonmaak van ongebruikte kas (GC)\r
\r
cas-done-gc = Verwyder { $count } onbenutte CAS-blob(s) ({ $size } herwin).\r
\r
settings-app-data = App-databestandsgids\r
\r
settings-open-app-data = Maak die app-databestands vouer in die lêerverkenner oop.\r
\r
settings-folder-default = (standaard)\r
\r
settings-folder-custom = (pasgemaak)\r
\r
settings-folder-reset-title = Terug na die standaard-app-databystoedirectory\r
\r
settings-folder-pick = Kies 'n gids\r
\r
settings-folder-open = Maak hierdie vouer in die lêerverkenner oop\r
\r
settings-staging = Staging: { $path }\r
\r
settings-purge = Uitvee-staging\r
\r
settings-purge-title = Suiwer die opstelgebied\r
\r
settings-purge-running = Nie beskikbaar terwyl 'n spel aan die gang is nie\r
\r
settings-folder-instances = Voorvalle\r
\r
settings-folder-instances-hint = Instanzebiblioteek; neem 'n bestaande Prism- of FreesmLauncher-stoor oor wanneer dit beskikbaar is\r
\r
settings-folder-shared = Gedeelde Biblioteke & Bate\r
\r
settings-folder-shared-hint = Die bekendstellings van die artefakbiblioteek put uit\r
\r
settings-folder-versions = Weergawes\r
\r
settings-folder-versions-hint = Weergawe-metagegewens en jars\r
\r
settings-folder-mods = Mods\r
\r
settings-folder-mods-hint = Sentrale mods-gids / kas\r
\r
settings-folder-icons = Ikone\r
\r
settings-folder-icons-hint = Pasgemaakte instansie-ikone\r
\r
settings-folder-java = Java-uitvoeromgewings\r
\r
settings-folder-java-hint = Outomaties afgelaaide Java\r
\r
settings-folder-skins = Velletjies\r
\r
settings-folder-skins-hint = Plaaslike velletjies en gratis mantelswinkel\r
\r
settings-folder-downloads = Aflaaie\r
\r
settings-folder-downloads-hint = Aflaaie en tydelike opstelarea\r
\r
settings-folder-servers = Bedieners\r
\r
settings-folder-servers-hint = Bedienerbeheerder root (een vouer per bediener)\r
\r
settings-api-title = Dienste\r
\r
settings-api-desc = Opsionele sleutels vir derdeparty-API's. Die launcher werk heeltemal sonder hulle — elke standaardvloei is sleutelvry.\r
\r
settings-cf-key = CurseForge API-sleutel\r
\r
settings-cf-configured = (geconfigureer)\r
\r
settings-cf-not-set = (nie ingestel nie)\r
\r
settings-cf-desc = Opsioneel: kry jou eie sleutel by CurseForge vir Studios, of verkry een via Freesm Launcher as jy dit verkies. Word gebruik deur die in-app CurseForge-modblaaier en om mods outomaties af te laai vanaf ingevoerde CurseForge-pakkette; plaaslik gestoor en nooit saamgebundel nie.\r
\r
settings-cf-enabled = Aktiveer CurseForge-integrasie\r
\r
settings-cf-enabled-hint = Skakel elke CurseForge API-oproep uit. Sleutellose invoere en Modrinth-aflaaie bly werk.\r
\r
settings-cf-get-key = Kry jou CurseForge API-sleutel by console.curseforge.com\r
\r
settings-cf-placeholder-saved = •••••••••••• (gelaai — plak 'n nuwe sleutel om te vervang)\r
\r
settings-cf-placeholder = Plak jou CurseForge API-sleutel\r
\r
settings-cf-save-title = Bewaar die CurseForge API-sleutel (leeg maak dit skoon)\r
\r
settings-cf-saved = Gespaar. Ingevoerde CurseForge-pakkette sal hul mod-aflaaie oplos.\r
\r
settings-cf-cleared = Geklaar. Die nul-sleutelvloei (Modrinth-kernwysigings + handmatige invoer) bly aktief.\r
\r
settings-a11y-title = Toeganklikheid\r
\r
settings-a11y-desc = Assistiewe profiele wat voorstelle aanpas, installasies en vooraf-opstelling vir skermlees- en onderskrifgebruikers instel.\r
\r
settings-blind-title = Blinde modus\r
\r
settings-blind-desc = Skermleeser en klanknavigasie. Beveel Minecraft Access en ruimtelike klankmods op Fabric aan; Fabric word sterk aanbeveel bo Vanilla of Horizon.\r
\r
settings-blind-aria = Blindmodus (skermleeser en klanknavigasie): stel Minecraft Access op Fabric voor en beveel Fabric bo Vanilla of Horizon aan.\r
\r
settings-blind-toggle = Skakel blinde modus aan/af\r
\r
settings-deaf-title = Doof-modus\r
\r
settings-deaf-desc = Geslote onderskrifte en visuele klankaanwysers. Dwing showSubtitles:true in options.txt voor elke lansering af en stel visuele-klank-Fabric-modifikasies voor.\r
\r
settings-deaf-aria = Doof-modus (geslote onderskrifte en visuele klankaanwysers): stel showSubtitles op waar in options.txt voor die bekendstelling en stel visuele-klank-Fabric-modifikasies voor.\r
\r
settings-deaf-toggle = Skakel Dowe-modus aan/af\r
\r
settings-a11y-status = Blindemodus is { $blind }. Doofemodus is { $deaf}.\r
\r
settings-about-title = Oor & Opdaterings\r
\r
settings-about-desc = Bou-inligting en projekskakels.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = GitHub-bewaarplek\r
\r
settings-releases = Uitgawes (stabiele bouwerk)\r
\r
settings-report = Meld 'n probleem\r
\r
settings-kofi = Ondersteuning op Ko-fi\r
\r
settings-about-footer = 'n oopbron-Minecraft-lansierprogram. Vandag Vanilla, Fabric en Quilt; meer laaiers verskyn in latere mylpale.\r
\r
## Edit instance\r
\r
edit-sections-aria = Instanzesekties\r
\r
edit-back = Terug na tuisblad\r
\r
edit-components = Weergawekomponente\r
\r
edit-mods = Mods\r
\r
edit-screenshots = Skermkiekies\r
\r
edit-logs = Houtstamme\r
\r
edit-settings = Instellings\r
\r
edit-components-title = Weergawekomponente\r
\r
edit-components-desc = Die weergawestapel waarmee hierdie instansie geloods word.\r
\r
edit-components-mc = Minecraft { $version }\r
\r
edit-components-loader = Laaier: { $loader}\r
\r
edit-components-last = Laas gespeel: { $date}\r
\r
edit-components-never = nooit\r
\r
edit-components-future = Komponentverandering vir weergawes (op- en afgradering met vooruitgang) kom in 'n latere mylpaal voor.\r
\r
edit-mods-desc = Elke .jar in hierdie instansie se mods-gids; om te skakel hernoem dit op sy plek.\r
\r
edit-mods-installed = Installeer ({ $count})\r
\r
edit-filter-mods = Geïnstalleerde mods gefiltreer…\r
\r
edit-get-more-mods-title = Blaai en installeer mods direk vanaf Modrinth\r
\r
edit-get-more-mods = Kry meer mods\r
\r
edit-enable = Aktiveer\r
\r
edit-disable = Onaktiwiseer\r
\r
edit-delete-mod = Verwyder { $name}\r
\r
edit-mods-loading = Laai mods…\r
\r
edit-mods-empty = Geen mods geïnstalleer — gebruik Voeg Mod by om .jar-lêers te kies, of Kry Meer Mods.\r
\r
edit-add-mod = Voeg Mod by\r
\r
edit-open-mods = Maak die mods-gids oop\r
\r
edit-open-mods-title = Maak die instance-mods-gids oop\r
\r
edit-worlds = Wêrelde\r
\r
edit-worlds-title = Wêrelde\r
\r
edit-worlds-desc = Enspelerswêrelde in Minecraft/bewaarstate. Rugsteune is zip-argiewe in die instance backups-gids.\r
\r
worlds-installed = Wêrelde ({ $count})\r
\r
worlds-launch = Speel\r
\r
worlds-launch-title = Laai die spel direk in { $name}\r
\r
worlds-backup = Rugsteun\r
\r
worlds-backup-title = Zips { $name } in die rugsteun-gids\r
\r
worlds-backup-done = Gearchiveer { $name } → { $path}\r
\r
worlds-loading = Laai wêrelde…\r
\r
worlds-empty = Nog geen wêrelde nie — skep een in die spel en dit verskyn hier.\r
\r
worlds-backups = Rugsteun ({ $count})\r
\r
worlds-backups-empty = Nog geen rugsteun nie — gebruik Backup om 'n wêreld te zip.\r
\r
worlds-open-backups = Maak die rugsteun-gids oop\r
\r
worlds-open-backups-title = Maak die instansie-rugsteun-lêergids oop\r
\r
worlds-restore-title = Stel die wêreld binne { $name } terug in die saves-gids.\r
\r
worlds-restore-confirm-title = Herstel hierdie rugsteun?\r
\r
worlds-restore-confirm = Die herstel van die wêreld binne { $name } vervang die huidige wêreldgids met dieselfde naam. Die spel mag nie aan die gang wees nie.\r
\r
worlds-restore-done = Het die wêreld herstel vanaf { $name}.\r
\r
edit-resourcepacks = Hulpbronpakkette\r
\r
edit-resourcepacks-title = Hulpbronpakkette\r
\r
edit-resourcepacks-desc = Pak argiewe in minecraft/resourcepacks, nuutste eerste.\r
\r
edit-shaderpacks = Skadu-pakkette\r
\r
edit-shaderpacks-title = Skadu-pakkette\r
\r
edit-shaderpacks-desc = Shader-argiewe in minecraft/shaderpacks, nuutste eerste.\r
\r
packs-installed = Installeer ({ $count })\r
\r
packs-loading = Laai pakkette…\r
\r
packs-empty = Nog geen pakkette nie — laai een vanaf Modrinth af of voer 'n .zip in.\r
\r
packs-browse-packs = Blaai deur hulpbronpakkette op Modrinth\r
\r
packs-browse-shaders = Blaai deur Shader-pakkette op Modrinth\r
\r
packs-browse-title = Soek in Modrinth na pakkette wat met hierdie opstelling versoenbaar is\r
\r
packs-add = Invoer .zip…\r
\r
packs-add-title = Kies pakkargargiewe om in te voer\r
\r
packs-open-packs = Open vouer vir hulpbronpakkette\r
\r
packs-open-packs-title = Maak die resourcepacks-gids oop\r
\r
packs-open-shaders = Open die Shader-pakkette-gids\r
\r
packs-open-shaders-title = Maak die shaderpacks-lêergids oop\r
\r
packs-download = Aflaai\r
\r
packs-download-title = Laai die geselekteerde pakket af in die pakkette-gids\r
\r
packs-downloaded = Afgelaai { $name}.\r
\r
packs-delete-confirm-title = Verwyder hierdie pakket?\r
\r
packs-delete-confirm = Verwyder { $name } permanent uit die packs-gids.\r
\r
packs-fonts-confirm-title = Hulpbronpakket bevat lettertipes\r
\r
packs-fonts-confirm =\r
    { $name } bevat { $count } { $count ->\r
        [een] lettertipe-lêer\r
       *[ander] lettertipe-lêers\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 en nuwer kan kode uitvoer vanaf 'n kwaadwillige .ttf-lettertipe in 'n hulpbronpakket (Minecraft2Shell). Voer slegs pakkette in wat jy vertrou.\r
\r
packs-fonts-confirm-action = Voer tog in\r
\r
packs-fonts-cancelled = Invoer gekanselleer: { $name } bevat lettertipes en is nie gekopieer nie.\r
\r
screenshots-copy-image = Kopieer beeld\r
\r
screenshots-copy-path = Kopieer pad\r
\r
screenshots-copied-image = Beeld gekopieer na die knipbord.\r
\r
screenshots-copied-path = Pad na die knipbord gekopieer.\r
\r
screenshots-open-folder = Open vouer\r
\r
screenshots-copy-image-error = Skermkiekie is nog nie gelaai nie.\r
\r
screenshots-preview-unavailable = Voorskou nie beskikbaar nie\r
\r
logs-copy-log = Kopieer log\r
\r
logs-copied-log = Log na die knipbord gekopieer.\r
\r
logs-empty-content = (leë loglêer)\r
\r
logs-select-hint = Kies 'n log- of foutverslag om die inhoud daarvan te besigtig.\r
\r
screenshots-delete-confirm-title = Verwyder hierdie skermkiekie?\r
\r
screenshots-delete-confirm = Verwyder { $name } permanent uit die skermkiekies-gids.\r
\r
screenshots-deleted = Skermkiekie verwyder.\r
\r
edit-screenshots-title = Skermkiekies\r
\r
edit-screenshots-desc = Elke PNG in Minecraft/skermskote, nuutste eerste.\r
\r
edit-screenshots-loading = Laai skermkiekies…\r
\r
edit-screenshots-empty = Nog geen skermskote nie — druk F2 in die spel om een vas te lê.\r
\r
edit-open-screenshots = Open die skermkiekiesgids\r
\r
edit-open-screenshots-title = Maak die skermkiekiesgids oop\r
\r
edit-logs-title = Houtstamme\r
\r
edit-logs-desc = Loglêers in minecraft/logs, nuutste eerste. Lewende speletjie-uitsette word in die konsole-laai vertoon.\r
\r
edit-logs-loading = Laai logs…\r
\r
edit-logs-empty = Nog geen loglêers nie — loglêers verskyn ná die eerste opstart.\r
\r
edit-open-log-title = Maak hierdie loglêer oop\r
\r
edit-open-console = Oop konsole\r
\r
edit-open-logs = Maak die loglêergids oop\r
\r
edit-open-logs-title = Maak die loglêergids oop\r
\r
edit-open-crash-reports = Ongelukverslae\r
\r
edit-open-crash-reports-title = Maak die vouer vir botsingsverslae oop\r
\r
edit-settings-title = Instanzinstellings\r
\r
edit-settings-desc = Op-skyf-uitleg van hierdie instansie.\r
\r
edit-name = Instanzienaam\r
\r
edit-name-desc = Die vertoonnaam oor die rooster en die kontekspaneel; die vouer-ID bly dieselfde.\r
\r
edit-game-folder = Speletjie-lêergids: { $path}\r
\r
edit-mods-folder = Mods-gids: { $path}\r
\r
edit-icon-title = Instanzikoon\r
\r
edit-icon-desc = Kies 'n ingeslote launcher-ikoon, 'n Twemoji of 'n pasgemaakte beeld.\r
\r
edit-change-icon = Verander ikoon…\r
\r
edit-export-title = Uitvoer\r
\r
edit-export-desc = 'n .zip-lêer behou elke lêer woordeliks. 'n .twpack is 'n 7z-pakket van mods, konfigurasies, hulpbron- en shaderpakkette — loglêers, vasloopverslae en natives word oorgeslaan.\r
\r
edit-export-zip = Eksporteer .zip\r
\r
edit-export-twpack = Eksporteer .twpack\r
\r
edit-cleanroom-title = Waarskuwing (Gevorderde gebruikers)\r
\r
edit-cleanroom-body = CleanroomMC draai 1.12.2 op moderne Java (21+). Moenie dit gebruik tensy jy verstaan hoe dit werk nie — dit is geneig tot vasloop en slegs 'n beperkte stel Forge-mods ondersteun dit.\r
\r
edit-future = Herbenaming, laaierverandering en per-instansie Java-oorheersings sal in 'n latere mylpaal ingesluit word; gebruik die kontekspaneel vir groepe en kopieë.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] is\r
       *[other] are\r
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.\r
\r
edit-assist-install = Installeer aanbevole toeganklikheidsmods\r
\r
edit-assist-installing = Instel…\r
\r
edit-assist-installed = Toeganklikheidsmods geïnstalleer.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Uitgawes\r
\r
wizard-type-snapshots = Oomblikopnames\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alfabete\r
\r
wizard-type-experiments = Eksperimente\r
\r
wizard-loader-none = Geen\r
\r
wizard-choose-icon = Kies 'n instansie-ikoon\r
\r
wizard-change = Verandering\r
\r
wizard-icon = Ikone\r
\r
wizard-instance-name-version = Instanzienaam ({ $version})\r
\r
wizard-instance-name = Instanzienaam\r
\r
wizard-group = Groep\r
\r
wizard-no-group = Geen groep\r
\r
wizard-loading-versions = Laai weergawelys…\r
\r
wizard-retry = Probeer weer\r
\r
wizard-type-release = Vrystelling\r
\r
wizard-type-snapshot = Oomblikopname\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Alfa\r
\r
wizard-type-experiment = Eksperimenteer\r
\r
wizard-version = Weergawe\r
\r
wizard-released = Vrygestel\r
\r
wizard-type = Tipe\r
\r
wizard-latest = nuutste\r
\r
wizard-no-versions = Geen weergawes pas by hierdie filter nie.\r
\r
wizard-search = Soek weergawes…\r
\r
wizard-shown = { $count } gewys\r
\r
wizard-types = Tipes\r
\r
wizard-mod-loader = Modlaaier\r
\r
wizard-unsupported = Hierdie modlaaier word nog nie ondersteun nie.\r
\r
wizard-no-loader = Geen modlaaier is gekies nie.\r
\r
wizard-horizon-note = Inheemse Rust-enjin: loods standaardwêrelde sonder Java, deur die geverifieerde bateswinkel te gebruik. Stel die Horizon-binaire pad in Instellings > Horizon-enjin in voordat jy die eerste keer begin.\r
\r
wizard-cleanroom-title = Waarskuwing (Gevorderde gebruikers)\r
\r
wizard-cleanroom-body = CleanroomMC gebruik 1.12.2 op moderne Java (21+). Moenie dit gebruik tensy jy verstaan hoe dit werk nie — dit is geneig tot vasloop en slegs 'n beperkte stel Forge-mods ondersteun dit.\r
\r
wizard-cleanroom-version = Die skoonkamer draai slegs Minecraft 1.12.2 — kies daardie weergawe om voort te gaan.\r
\r
wizard-legacy-warning = Legacy Fabric is gerig op Minecraft { $version } en ouer; nuwer weergawes moet gewone Fabric gebruik.\r
\r
wizard-legacy-recommended = Minecraft { $version } is ouer as die moderne Fabric — Legacy Fabric is die aanbevole laaier daarvoor.\r
\r
wizard-blind-notice = Kennisgewing oor Blindmodus: Vanilla Minecraft se ingeboude Verteller het nie 3D-wereldnavigasie en blokinspeksie nie. Ons beveel sterk aan om Fabric of Quilt met Minecraft Access te kies.\r
\r
wizard-a11y-mods = Toeganklikheidsmodifikasies\r
\r
wizard-a11y-installed = Installeer onmiddellik nadat die instansie geskep is.\r
\r
wizard-a11y-qfapi = Afhanklikhede word via QFAPI opgelos.\r
\r
wizard-loader-version = Laaierweergawe\r
\r
wizard-loading-builds = Laai bouwerk op…\r
\r
wizard-build-placeholder = weergawe (leeg = nuutste stabiele)\r
\r
wizard-build-unavailable = Boulys nie beskikbaar nie — tik 'n weergawe in.\r
\r
wizard-latest-stable = Laaste stal\r
\r
wizard-unstable = (onstabiel)\r
\r
wizard-help = Hulp\r
\r
wizard-help-title = Open die projek README\r
\r
wizard-selected = Gekose Minecraft { $version}\r
\r
wizard-pick = Kies 'n weergawe om voort te gaan\r
\r
wizard-create-title = Skep die instansie\r
\r
wizard-creating = Skep '…\r
\r
wizard-warning-icon = Instantie geskep, maar die ikoon kon nie toegepas word nie: { $error}\r
\r
wizard-warning-group = Instantie geskep, maar die groep kon nie ingestel word nie: { $error}\r
\r
wizard-warning-group-append = Die groep kon nie ingestel word nie: { $error}\r
\r
wizard-warning-mod = Instantie geskep, maar { $mod } kon nie geïnstalleer word nie: { $error}\r
\r
wizard-warning-mod-append = { $mod } kon nie geïnstalleer word nie: { $error}\r
\r
wizard-platforms-aria = Voorbeeldbronne\r
\r
wizard-custom = Pasgemaak\r
\r
wizard-import = Invoer\r
\r
wizard-import-title = Voer 'n instansie-argief in\r
\r
wizard-import-filter = Instantie-argiewe\r
\r
wizard-import-note = Inspekteer 'n Prism/MultiMC- of CurseForge- .zip, of 'n .mrpack/ .twpack, en kies dan die instansienaam en groep.\r
\r
wizard-import-url = Argiefpad of URL\r
\r
wizard-import-inspect = Inspekteer\r
\r
wizard-import-inspecting = Inspekteer…\r
\r
wizard-import-browse = Blaai deur…\r
\r
wizard-import-source-required = Kies eers 'n argief of plak 'n URL.\r
\r
wizard-import-preview-hint = Inspekteer 'n argief om sy formaat, Minecraft-weergawe en modlaaier voor te besien.\r
\r
wizard-import-format-prism = Prism / MultiMC\r
\r
wizard-import-format-curseforge = FlukseForge\r
\r
wizard-import-format-modrinth = Modrinth\r
\r
wizard-import-format-twpack = TwilightPak\r
\r
wizard-import-loader-none = Vanielje\r
\r
wizard-import-loader-fabric = stof\r
\r
wizard-import-loader-quilt = Lapkombers\r
\r
wizard-import-loader-forge = Smedery\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Legacy Stof\r
\r
wizard-import-loader-cleanroom = Skoonkamer\r
\r
wizard-import-loader-horizon = Horison\r
\r
wizard-import-entries = { $count } lêers\r
\r
wizard-import-overrides = { $count } oorskry\r
\r
wizard-import-missing-title = Mods wat 'n handmatige aflaai benodig\r
\r
wizard-import-missing-hint = Geen CurseForge API-sleutel is gekonfigureer nie, of die outeur blokkeer aflaaie van derde partye. Open elke projek in jou blaaier en plaas die jars in die instansie se mods-gids.\r
\r
wizard-import-open-mod = Open projek { $id}\r
\r
wizard-import-required = vereis\r
\r
wizard-import-success = Ingevoer "{ $name}".\r
\r
wizard-import-missing-status = { $count } mod(s) moet steeds met die hand afgelaai word.\r
\r
wizard-import-finish = Eindig\r
\r
wizard-import-install = Invoer instansie\r
\r
wizard-import-installing = Invoer van…\r
\r
wizard-coming-soon = Binnekort\r
\r
wizard-soon = Binnekort\r
\r
wizard-refresh = Verfris\r
\r
wizard-refresh-versions-title = Laai die lys van Minecraft-weergawes weer in\r
\r
wizard-refresh-loaders-title = Laai die modlaaier-bouwerke weer in\r
\r
wizard-loader-none-label = Geen\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Horison (Roes)\r
\r
wizard-unsupported-short = Nie ondersteun nie\r
\r
assist-minecraft-access-hint = Kern: skermleeser en 3D-ruimtelike navigasie\r
\r
assist-sound-physics-hint = Opsioneel: ruimtelike akoestiek en rigtinggehoorspel\r
\r
assist-echosight-hint = Rigtingklankradar en prioriteitsondertitels\r
\r
assist-subtitles-hint = In-wêreld rigtinggewende onderskrifmerkers\r
\r
assist-visible-sound-hint = In-wêreld blok-/entiteit klankuitligte\r
\r
assist-soundsight-hint = Visuele dreunring en verbeterde onderskrifte\r
\r
## Modrinth browser\r
\r
modrinth-title = Blaai en laai mods af\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version } { $loader}\r
\r
modrinth-categories = Kategorieë\r
\r
modrinth-sort = Sorteer\r
\r
modrinth-sort-relevance = Relevansie\r
\r
modrinth-sort-downloads = Meeste afgelaai\r
\r
modrinth-sort-updated = Onlangs opgedateer\r
\r
modrinth-sort-newest = Nuutste\r
\r
modrinth-search = Soek Modrinth-mods…\r
\r
browser-search-modrinth-mod = Soek Modrinth-mods…\r
\r
browser-search-modrinth-resourcepack = Soek Modrinth-hulpbronpakkette…\r
\r
browser-search-modrinth-shader = Soek Modrinth-skaduwees…\r
\r
browser-search-curseforge-mod = Soek CurseForge-mods…\r
\r
browser-search-curseforge-resourcepack = Soek CurseForge-hulpbronpakkette…\r
\r
browser-search-curseforge-shader = Soek CurseForge-skaduwees…\r
\r
modrinth-searching = Soek Modrinth…\r
\r
modrinth-type-to-search = Tik om te soek.\r
\r
modrinth-no-results = No mods for MC { $version }{ $loader } match “{ $query }”.\r
\r
modrinth-installed = geïnstalleer\r
\r
modrinth-queued = in die ry\r
\r
modrinth-by = deur { $author } · { $downloads } aflaaie\r
\r
modrinth-by-author = deur { $author}\r
\r
modrinth-download-count = { $downloads } aflaaie\r
\r
modrinth-unknown-author = onbekend\r
\r
modrinth-select = Kies 'n mod om dit te inspekteer.\r
\r
modrinth-version = Weergawe\r
\r
modrinth-loading-versions = Laai weergawes…\r
\r
modrinth-latest = Laatst ({ $version})\r
\r
modrinth-latest-compatible = Laatstige versoenbare\r
\r
modrinth-no-mods = Geen mods gekies\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [een] mod\r
       *[ander] mods\r
    } gekies\r
\r
modrinth-clear = Klaar\r
\r
modrinth-review = Oorsig en bevestig…\r
\r
modrinth-review-title = Stel elke in die ry geplaasde mod en sy vereiste afhanklikhede vir bevestiging op.\r
\r
modrinth-filters = Filters\r
\r
modrinth-selected-version = Gekose weergawe\r
\r
modrinth-select-for-download = Kies vir aflaai\r
\r
modrinth-remove-from-queue = Verwyder uit die ry\r
\r
curseforge-key-required = CurseForge-soektog benodig jou persoonlike API-sleutel.\r
\r
curseforge-key-hint = Voeg dit by Instellings → API-sleutels, of installeer mods handmatig: laai die .jar in jou blaaier af, en gebruik dan Voeg by in die Mods-oortjie.\r
\r
curseforge-install = Installeer\r
\r
curseforge-installed = Installeer { $name}.\r
\r
curseforge-imported = Ingevoer { $name } in die mods-gids.\r
\r
curseforge-blocked = Geblokkeerde aflaai\r
\r
curseforge-fallback-title = Handmatige aflaai benodig\r
\r
curseforge-fallback-desc = { $name } is geblokkeer vir direkte verspreiding, so die launcher kan dit nie aflaai nie. Open dit in jou blaaier om af te laai, en voer dan die afgelaaide .jar in.\r
\r
curseforge-open-browser = Open in blaaier\r
\r
curseforge-import-jar = Invoer afgelaaide .jar…\r
\r
modrinth-category-optimization = Optimalisering\r
\r
modrinth-category-utility = nutsdiens\r
\r
modrinth-category-library = Biblioteek\r
\r
modrinth-category-worldgen = Wêreldgenerasie\r
\r
modrinth-category-accessibility = Toeganklikheid\r
\r
modrinth-category-technology = Tegnologie\r
\r
modrinth-category-adventure = Avontuur\r
\r
modrinth-category-decoration = Versiering\r
\r
modrinth-category-mobs = Mobs\r
\r
modrinth-category-equipment = Toerusting\r
\r
modrinth-category-food = Voedsel\r
\r
modrinth-category-storage = Berging\r
\r
modrinth-category-transportation = Vervoer\r
\r
modrinth-category-game-mechanics = Speletjiesmeganika\r
\r
## Mod download review\r
\r
review-title = Bevestig aflaai\r
\r
review-desc = Jy gaan die volgende mods aflaai — slegs rye met 'n merk sal afgelaai word.\r
\r
review-resolving = Oplossing van mods en hul afhanklikhede…\r
\r
review-mod = Mod\r
\r
review-version = Weergawe\r
\r
review-file = Lêer\r
\r
review-source = Bron\r
\r
review-size = Grootte\r
\r
review-required-by = vereis deur { $mods}\r
\r
review-already-installed = alreeds geïnstalleer\r
\r
review-selection = jou keuse\r
\r
review-advisory = Oorgeslaan: { $note}\r
\r
review-empty = Die tou is leeg.\r
\r
review-downloading =\r
    Aflaai { $count } { $count ->\r
        [een] lêer\r
       *[ander] lêers\r
    }…\r
\r
review-will-download = { $selected } van { $total } rye sal aflaai\r
\r
review-back = Terug\r
\r
review-confirm = Bevestig en aflaai\r
\r
review-confirm-button = … aflaai\r
\r
review-confirm-title = Laai elke gekontroleerde lêer (SHA-1-geverifieer) af in die mods-gids van hierdie instansie.\r
\r
review-downloaded =\r
    Afgelaai { $count } { $count ->\r
        [een] mod-lêer\r
       *[ander] mod-lêers\r
    }\r
\r
review-download-failed = Aflaai misluk: { $error}\r
\r
## Pack install modals\r
\r
install-title = Installeer Modpack\r
\r
install-reading = Leespakket…\r
\r
install-instance-name = Instanzienaam\r
\r
install-busy = … -installasie\r
\r
install-confirm = Installeer Modpack\r
\r
install-title-attr = Orkestreer die pakket se aflaaie en oorskrywings in 'n nuwe instansie.\r
\r
install-files = { $count } lêers\r
\r
install-downloaded-title = { $downloads } afgelaai, { $overrides } oortref onttrek\r
\r
install-vanilla = Vanielje\r
\r
install-latest-stable = (nuutste stal)\r
\r
twpack-title = Invoer .twpack\r
\r
twpack-reading = Leespakket…\r
\r
twpack-desc = Die pakket verskeep mods, konfigurasies, hulpbronpakkette en shader-pakkette — nooit loglêers, vasloopverslae of inheemse lêers nie. Elke argiefpad word voor uittrekking gevalideer.\r
\r
twpack-import-busy = Invoer van…\r
\r
twpack-import = Invoer .twpack\r
\r
twpack-import-title = Valideer elke argiefpad, en onttrek dan na 'n nuwe instansie.\r
\r
twpack-entries = { $count } inskrywings\r
\r
## Icon picker\r
\r
icons-title = Instanzikoon\r
\r
icons-close = Sluit\r
\r
icons-close-aria = Sluit ikoontjiekieser\r
\r
icons-sources-aria = Ikona bronne\r
\r
icons-tab-prism = Prism / Freesm\r
\r
icons-tab-legacy = Klassiek (Freesm 32×32)\r
\r
icons-tab-twemoji = Tweemoji\r
\r
icons-tab-custom = Pasgemaakte beeld…\r
\r
icons-choose-aria = Kies 'n instansie-ikoon\r
\r
icons-custom-desc = Kies 'n PNG, JPG, SVG, WEBP of ICO vanaf die skyf. Die lêer word in die instansiegids gekopieer, sodat die instansie selfstandig bly.\r
\r
icons-copying = Kopieer…\r
\r
icons-choose-file = Kies lêer…\r
\r
## Accent picker\r
\r
accent-builtin = ingeboude\r
\r
accent-preset-title = { $name } aksent\r
\r
accent-preset-aria = { $name } aksentkleur\r
\r
accent-custom = Pasgemaakte aksentkleur\r
\r
accent-hex = Beklemtoon heksadesimaalwaarde\r
\r
accent-invalid = ongeldige heksadesimaal\r
\r
accent-live = lewendige voorskou\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = 3D-voorskou nie beskikbaar nie\r
\r
skin-outer-toggle = Skakel die hoed/baadjielaag om\r
\r
skin-outer = Buitelaag: { $state}\r
\r
## Servers\r
\r
servers-title = Bedieners en P2P\r
\r
servers-new = Nuwe bediener\r
\r
servers-scanning = Skandeer bedieners…\r
\r
servers-empty-title = Nog geen plaaslike bedieners nie\r
\r
servers-empty-body = Skep een met die towenaar — Vanilla, Paper, Purpur, Fabric of die Rust-inheemse PumpkinMC.\r
\r
server-state-running = hardloop\r
\r
server-state-starting = Begin\r
\r
server-state-stopping = Stop\r
\r
server-state-stopped = Gestop\r
\r
server-connect = Minekube Koppel\r
\r
server-tunnel-active = Tonnel aktief\r
\r
server-waiting-endpoint = Wag vir eindpunt…\r
\r
server-offline = Nie aanlyn nie\r
\r
server-copy-share = Kopieer Deel Skakel\r
\r
server-start-tunnel = Begin om die tonnel te aktiveer\r
\r
server-reinstall-connect = (Her)installeer die Connect-inprop\r
\r
server-offline-notice = Kennisgewing vir aflynbediener: Met online-mode=false kan enigiemand met enige gebruikersnaam verbind en administrateur-UUID's vervals.\r
\r
server-install-authme = Installeer AuthMeReloaded (Aanbeveel vir aflynbedieners)\r
\r
server-graceful-stop = Sierlike stop\r
\r
server-start = Begin\r
\r
server-restart = Herbegin\r
\r
server-open-folder = Open vouer\r
\r
server-edit-properties = Bewerk eienskappe\r
\r
server-delete = Verwyder\r
\r
server-no-output = Nog geen uitset nie — begin die bediener.\r
\r
server-console-running = Konsolbevel…\r
\r
server-console-stopped = Begin eers die bediener.\r
\r
server-props-aria = Bewerk bedienereienskappe\r
\r
server-props-title = server.properties — { $id }\r
\r
server-props-saved = Eienskappe gestoor — herbegin die bediener om dit toe te pas.\r
\r
server-action-failed = Bedieningsopdrag het misluk\r
\r
server-save-failed = Bewaring het misluk\r
\r
server-authme-installed = AuthMeReloaded is geïnstalleer in plugins/.\r
\r
server-connect-installed = Minekube Connect-inprop geïnstalleer in plugins/.\r
\r
server-share-copied = Deeladres gekopieer — stuur dit aan jou vriende!\r
\r
server-share-copy-failed = Kopieer het misluk — kies die adres handmatig.\r
\r
server-delete-title = Verwyder bediener?\r
\r
server-delete-message = Dit verwyder die bediener-gids en elke lêer daarin.\r
\r
server-created = Bediener { $name } geskep.\r
\r
server-orphaned-badge = Wees (hardloop)\r
\r
server-kill-orphaned = Beëindig weeskindproses\r
\r
server-connect-status-disabled = Gestremd\r
\r
server-connect-instructions = Vriende sluit via die gedeelde adres aan terwyl die bediener loop — geen poortdoorstuur nie. Die adres lyk soos jounaam.connect.minekube.net.\r
\r
server-connect-enable = Aktiveer Connect\r
\r
server-connect-disable = Skakel af\r
\r
server-connect-install = Installeer inprop\r
\r
server-connect-remove = Verwyder Connect\r
\r
server-connect-enabled-toast = Minekube Connect geaktiveer — die inprop word by die volgende bedieneropstart geïnstalleer.\r
\r
server-connect-disabled-toast = Minekube Connect gedeaktiveer.\r
\r
server-connect-removed = Minekube Connect-inprop verwyder.\r
# server control panel\r
\r
servers-manage = Bestuur\r
\r
server-tab-console = Konsole\r
\r
server-tab-files = Lêers\r
\r
server-tab-properties = Eienskappe\r
\r
server-tab-startup = Opstart\r
\r
server-tab-backups = Rugsteun\r
\r
server-tab-network = Netwerk\r
\r
server-metric-cpu = Sentrale verwerkingsenjin\r
\r
server-metric-memory = Gedagtenis\r
\r
server-metric-disk = Skyf\r
\r
server-metric-uptime = Beskikbaarheid\r
\r
server-metric-state = Staat\r
\r
server-metric-disk-hint = Totaal grootte van die bediener-lêergids.\r
\r
server-address-label = Bedieneradres\r
\r
server-address-copied = Bedieneradres gekopieer.\r
\r
server-copy-address = Kopieer bedieneradres\r
\r
server-props-native-hint = Inheemse bedieners hou hul poort in Pumpkin.toml — hier word slegs die bediener-poort toegepas.\r
\r
server-startup-preview = Beginopdrag\r
\r
server-startup-memory-min = Min geheue (MiB)\r
\r
server-startup-memory-max = Maximum geheue (MiB)\r
\r
server-startup-port = Porthaven\r
\r
server-startup-jvm-flags = Pasgemaakte JVM-vlae\r
\r
server-startup-jvm-hint = Ruimte-geskei; ingevoeg voor die geheuevlae.\r
\r
server-startup-java = Java-uitvoeromgewing\r
\r
server-startup-java-hint = Blank kies die beste outomaties opgespoorde uitvoeringstyd vir die bedienerweergawe.\r
\r
server-startup-eula = Aanvaar die EULA outomaties\r
\r
server-startup-eula-hint = Skryf eula=true by die begin; off hou die aanvaarding hangende totdat jy eula.txt wysig.\r
\r
server-startup-running-block = Stop die bediener voordat jy sy opstartredigeer.\r
\r
server-startup-saved = Opstart bewaar — toegepas by die volgende opstart.\r
\r
server-files-name = Naam\r
\r
server-files-size = Grootte\r
\r
server-files-modified = Gewysig\r
\r
server-files-new-folder = Nuwe vouer\r
\r
server-files-folder-name = Vouernaam\r
\r
server-files-folder-created = Geeskep.\r
\r
server-files-upload = Laai lêers op\r
\r
server-files-uploaded = { $count } lêer(s) opgelaai.\r
\r
server-files-archive = Argief gekies\r
\r
server-files-archived = Geargiveer na { $name}\r
\r
server-files-delete-selected = Verwyder gekies\r
\r
server-files-delete-confirm = Verwyder { $count } geselekteerde inskrywings?\r
\r
server-files-deleted = { $count } item(s) verwyder.\r
\r
server-files-not-editable = Slegs teks-konfigurasies kan hier redigeer word — gebruik Open Folder vir ander lêers.\r
\r
server-files-empty = Hierdie vouer is leeg.\r
\r
server-files-editor-title = Teksredigeerder\r
\r
server-files-unsaved = Onbewaarde veranderinge\r
\r
server-files-discard = Gooi weg\r
\r
server-files-saved = Lêer gestoor.\r
\r
server-backups-desc = Rugsteun komprimeer die wêreld- en identiteitkonfigurasies in die bediener se rugsteunmap.\r
\r
server-backups-create = Skep rugsteun\r
\r
server-backups-created = Geskep\r
\r
server-backups-created-toast = Rugsteun geskep.\r
\r
server-backups-empty = Nog geen rugsteun nie.\r
\r
server-backups-restore = Herstel rugsteun?\r
\r
server-backups-restore-confirm = Restoureer { $name } oor die huidige bedienerlêers?\r
\r
server-backups-restored = Rugsteun herstel — herbegin die bediener om dit toe te pas.\r
\r
server-backups-delete-confirm = Verwyder { $name}?\r
\r
server-network-connect-desc = Minekube Connect gee hierdie bediener 'n openbare deeladres. Aktiveer dit in die skeppingsgids.\r
\r
## New server wizard\r
\r
newserver-title = Nuwe bediener\r
\r
newserver-aria = Nuwe bediener\r
\r
newserver-step1 = Kies die bedienersoftware.\r
\r
newserver-checking = Kontroleer beskikbare weergawes…\r
\r
newserver-cpu = Gasheer-CPU-teiken: { $target } — inheemse boue word daaraan gekoppel ({ $label}).\r
\r
newserver-step2 = Kies die weergawe vir { $software}.\r
\r
newserver-fetching = Haal weergawes…\r
\r
newserver-step3 = Naam, hawe en geheue.\r
\r
newserver-name = Bedienernaam\r
\r
newserver-name-placeholder = My bediener\r
\r
newserver-port = Porthaven\r
\r
newserver-memory = Geheue: { $min }–{ $max } MiB\r
\r
newserver-max-below-min = Max-geheue is onder die minimum — die vlag word oorgeslaan.\r
\r
newserver-step4 = Wie kan die bediener bereik?\r
\r
newserver-local = Slegs plaaslik\r
\r
newserver-local-desc = LAN en localhost — geen tonnel nie.\r
\r
newserver-connect = Aktiveer die Minekube Connect-tunnel\r
\r
newserver-connect-desc = Vriende sluit via die internet aan sonder poortdoorstuur (connect.minekube.com).\r
\r
newserver-offline = Oflin-modus (aanlynmodus=valse)\r
\r
newserver-offline-desc = Toelaat gekraakte/derdeparty-kliënte. TwilightMC beveel AuthMeReloaded aan vir hierdie bedieners.\r
\r
newserver-offline-warning = Kennisgewing vir aflynbediener: Met online-mode=false kan enigiemand met enige gebruikersnaam aansluit en administrateur-UUID's vervals. Jy kan daarna AuthMeReloaded met een klik vanaf die bedienerkartjie installeer.\r
\r
newserver-create = Skep bediener\r
\r
newserver-creating = Skep '…\r
\r
newserver-next-networking = Volgende: Netwerkvorming\r
\r
newserver-next = Volgende\r
\r
newserver-back = Terug\r
\r
software-paper-note = Hoëpresterende Bukkit-bediener\r
\r
software-purpur-note = Papiervurk, maksimum konfigureerbaarheid\r
\r
software-vanilla-note = Amptelike Mojang-bediener\r
\r
software-fabric-note = Liggewig modlaaier\r
\r
software-pumpkin-note = Veeldraadse inheemse bediener\r
\r
software-velocity-note = Moderne proxy (geen wêreld)\r
\r
software-forge-note = Modlaaier — outo-installeerder\r
\r
software-neoforge-note = Modlaaier, outomatiese installateur\r
\r
software-steel-note = Inheemse bediener, outomatiese aflaai\r
\r
## BareBones gate\r
\r
barebones-title = BareBones-sjabloon benodig\r
\r
barebones-aria = BareBones-sjabloon benodig\r
\r
barebones-message = CleanroomMC vereis die BareBones Template (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) om 1.12.2 veilig te laat begin.\r
\r
barebones-install = Installeer kernmods van Modrinth — geen sleutel nodig\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime vir 1.12.2 (forge)\r
\r
barebones-import = Invoer afgelaai .zip…\r
\r
barebones-import-note = CurseForge-pakket-zip (manifest.json + overrides/)\r
\r
barebones-open = Open BareBones-sjabloon op CurseForge\r
\r
barebones-open-note = Laai die zip daar af, en voer dit dan hierbo in.\r
\r
barebones-scalar = Scalar Legacy is slegs op CurseForge beskikbaar: die eenklik-installasie dek die ander drie en die poort kom daarmee deur.\r
\r
barebones-close = Sluit\r
\r
barebones-launch = Lansering 1.12.2\r
\r
barebones-installed =\r
    Installed { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy is slegs op CurseForge en is oorgeslaan — die poort word sonder dit bevredig. Voer die volledige BareBones-zip in as jy dit ook wil hê.\r
\r
barebones-imported =\r
    Ingevoer { $name } { $version }: { $count } { $count ->\r
        [one] oorskryf-lêer\r
       *[other] oorskryf-lêers\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [een] gelysde modlêer was\r
       *[ander] gelysde modlêers was\r
    } nie afgelaai nie — voeg 'n CurseForge API-sleutel by in Instellings > API-sleutels om hulle outomaties op te haal.\r
\r
barebones-import-filter = CurseForge-modpakket\r
\r
barebones-import-title = Invoer 'n CurseForge-modpakket-zip\r
\r
## Install prompts\r
\r
install-modpack-title = Installeer Modpack\r
\r
install-modpack-drop = Laat hier 'n .mrpack of .twpack val.\r
\r
install-modpack-or-paste = of plak sy pad / URL hieronder\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack | https://modrinth.com/…\r
\r
install-modpack-installing = … -installasie\r
\r
install-modpack-install = Installeer .mrpack\r
\r
delete-title = Verwyder instansie\r
\r
delete-body = Verwyder { $name } en al sy speletjie-lêers?\r
\r
delete-move-trash = Skuif na asblik\r
\r
delete-move-trash-title = Skuif die vouer na .twilight-trash langs die instansie se wortel\r
\r
delete-permanently = Verwyder permanent\r
\r
delete-permanently-title = Verwyder hierdie instansiegids permanent\r
\r
prompt-rename-title = Herbenoem instansie\r
\r
prompt-rename-message = Kies 'n nuwe vertoonnaam vir { $name}.\r
\r
prompt-rename-placeholder = Instanzienaam\r
\r
prompt-rename-confirm = Herbenoem\r
\r
dialog-export-instance = Eksporteer instansie\r
\r
dialog-export-twpack = Exporteer instansie as .twpack\r
\r
dialog-export-zip = Eksporteer instansie as .zip\r
\r
filter-zip-archive = Gipsargief\r
\r
filter-twilight-pack = Skemerpak\r
\r
filter-images = Beelde\r
\r
filter-mods = Mods\r
\r
edit-add-mods-title = Voeg mods by\r
\r
dev-warning-banner = Nie-ondersteun / Ontwikkelaarsmodus: Ontekenede ontwikkelaar-opboues, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 en --developer-single-player word nie ondersteun nie en kan wêrelde korrupteer of spaarte korrupteer.\r
\r
dev-copy-command-unredacted = Kopieer ongeredigeerde lanseringsbevel (bevat tokens)\r
\r
dev-copied-command-unredacted = Onveranderde lanseringsbevel gekopieer — hou dit privaat.\r
\r
dev-unredacted-warning = Hierdie opdrag bevat lewendige sessie-tokens. Kopieer dit slegs vir plaaslike foutsporing en deel dit nooit.\r
\r
dev-provenance = Oorsprong\r
\r
settings-dev-horizon = Horizon-ontwikkelaar vlae\r
\r
settings-dev-horizon-desc = Hierdie vlae beïnvloed slegs Horizon (inheemse Rust)-lanserings en word slegs ingespuit terwyl Ontwikkelaarsmodus aangeskakel is.\r
\r
settings-dev-horizon-offline = Stel HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 in (bou-van-bron / ongeteken)\r
\r
settings-dev-horizon-single-player = Gaan voort --ontwikkelaar-enkel-speler\r
\r
settings-dev-horizon-allow-unsigned = Magtig ongetekende of plaaslike brongeboude Horizon-binarie-lêers.\r
\r
settings-dev-rss = Lanseringsproses RSS\r
\r
settings-dev-cas-blobs = CAS-blobs\r
\r
settings-dev-cas-size = CAS-grootte\r
\r
settings-dev-last-launch = Laaste lanseringsfases\r
\r
settings-dev-phase-preflight = Voorvlug\r
\r
settings-dev-phase-assets = Bates\r
\r
settings-dev-phase-natives = Inboorlinge\r
\r
settings-dev-phase-spawn = Geboor\r
\r
settings-dev-phase-total = Totaal\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Nog geen lansering gemeet nie.\r
\r
settings-dev-history = Ontwikkelaar se lanseringsgeskiedenis\r
\r
settings-dev-history-desc = Beperkte oorspronglog vir lanserings wat in Ontwikkelaar-modus gemaak is.\r
\r
settings-dev-history-clear = Verwyder geskiedenis\r
\r
settings-dev-history-clear-confirm = Verwyder alle opgeneemde ontwikkelaar-lanserings?\r
\r
settings-dev-history-cleared = Ontwikkelaar se lanseringsgeskiedenis uitgewis.\r
\r
settings-dev-history-empty = Geen ontwikkelaar-lanserings is aangeteken nie.\r
\r
settings-dev-history-flags = Vlae\r
\r
settings-dev-config-redacted = Sensitiewe sleutels en tokens word outomaties vervaag.\r
\r
dev-mode-tap-hint = Tik { $remaining } nog meer keer om Ontwikkelaarsmodus oop te sluit.\r
\r
dev-mode-disabled = Ontwikkelaarsmodus uitgeskakel.\r
\r
dev-mode-active = Ontwikkelaar-modus\r
\r
dev-mode-badge = Ontwikkelaar\r
\r
settings-dev-master = Aktiveer app-ontwikkelaar-modus\r
\r
settings-dev-master-desc = Hoofskakelaar vir diagnostiek, foutopsporingvlae en Horizon-ontwikkelaarherkoms. As dit afgeskakel word, verberg dit onmiddellik elke ontwikkelaarinstrument.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Werksruimte v{ $version}\r
\r
about-host = Gasheer { $os } / { $arch}\r
\r
about-updates-title = Opdaterings\r
\r
about-updates-desc = Opdaterings is altyd jou keuse: TwilightMC vra nooit in die agtergrond 'n bediener af nie en installeer niks sonder jou klik nie.\r
\r
about-updates-deferred = 'n Handmatige, kanaalbewuste "Opdaterings nagaan"-knoppie is op die voor-Beta-wegkaart. Tot dan gebruik die vrystellingsbladsy om etikette en kontroleopsommings na te gaan.\r
\r
about-update-channel = Kanaal opdateer\r
\r
about-update-check = Kontroleer vir opdaterings\r
\r
about-update-checking = Gaan GitHub-vrystellings na…\r
\r
about-update-current = Huidige weergawe: { $version}\r
\r
about-update-latest = Laatstige nuus oor { $channel }: { $tag}\r
\r
about-update-newer = 'n nuwer vrystelling is beskikbaar.\r
\r
about-update-current-ok = Jy is op datum oor hierdie kanaal.\r
\r
about-update-open = Maak die vrystellingsbladsy oop\r
\r
about-update-notes = Vrystellingsnotas\r
\r
about-update-error = Opdateringskontrole misluk: { $error}\r
\r
about-update-checksums = Verifieer checksums.sha256 voordat jy enige afgelaaide opbou uitvoer.\r
\r
about-channels-title = Kanaal oorsig\r
\r
about-channel-stable = Stal\r
\r
about-channel-stable-desc = Volledig ondersteunde vrystellings; foutregstellings beland slegs op die nuutste Stable-minor.\r
\r
about-channel-star = Ster (Beta)\r
\r
about-channel-star-desc = Kenmerk-volledige vriespunt vanaf die beta-tak; daar beland slegs foutregstellings en verfynings.\r
\r
about-channel-bolide = Bolide (Alfa)\r
\r
about-channel-bolide-desc = Vinnig-bewegende voorskou-opbou; formate en vlae kan tussen weergawes verander.\r
\r
about-channel-snapshot = Oomblikopname\r
\r
about-channel-snapshot-desc = Rollende opbou vanaf die hoof, vervang by elke stoot; nooit gepatch nie.\r
\r
about-ecosystem-title = Ekosisteem en ondersteuning\r
\r
about-link-issues = Meld 'n fout\r
\r
about-link-crowdin = Crowdin-vertalings\r
\r
about-link-cas = twilight-cas op crates.io\r
\r
about-link-discord = Discord-gemeenskap\r
\r
about-support-title = Vrywillige ondersteuning\r
\r
about-support-desc = TwilightMC is gratis, sonder advertensies en sonder telemetrie: kosmetiese items word nooit verkoop nie. Ko-fi-bydraes is vrywillig en gaan na toekomstige koste vir kode-ondertekening.\r
\r
about-security-title = Sekuriteit en lisensiëring\r
\r
about-security-desc = Binaria is ongetekend. Verifieer aflaaie teen sha256-kontrolesomme en reproduseer dit vanaf die openbare GitHub Actions-werkvloei voordat jy dit uitvoer.\r
\r
about-license-desc = Meervlaklisensiëring: nutskiste (insluitend twilight-kas) is Apache-2.0; die launcher en app-kiste is AGPL-3.0-of-later.\r
\r
about-credits-desc = Krediete: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin en Twitter Twemoji (CC-BY 4.0); dankie aan cheryy_on_top en mimoji vir die toeganklikheidsinspirasie vir blindes en doofes.\r
\r
about-credits-discord = Sabatank Discord\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Laai Java outomaties af\r
\r
settings-java-autodownload-desc = Laai 'n geverifieerde JDK/JRE van amptelike verskaffers af in die gekonfigureerde Java Runtimes-gids. Gepubliseerde kontroleopsommings word voor uittrekking geverifieer.\r
\r
java-download-major = Java-weergawe\r
\r
java-download-action = Laai af en installeer\r
\r
java-download-working = Aflaai Java { $major }.\r
\r
java-download-done = Installeer Java { $major }:{ $path}\r
\r
java-download-error = Aflaai misluk: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Anonieme botsingsverslae\r
\r
settings-crash-desc = Standaard uitgeskakel. Niks word in die agtergrond versamel of gestuur nie. As dit vasloop, open dit 'n voorskou van die geredigeerde verslag en jy besluit of jy dit wil kopieer, 'n probleem wil inlig of wil stuur.\r
\r
settings-crash-enabled = Aktiveer voorbesigtings van vasloopverslae\r
\r
settings-crash-prompt = Vra voordat jy 'n foutverslag stuur\r
\r
settings-crash-endpoint = Meld eindpunt\r
\r
settings-crash-endpoint-hint = Opsionele HTTPS-eindpunt wat deur die Stuur-knoppie gebruik word.\r
\r
settings-crash-saved = Instellings vir botsingsverslag opgespaar.\r
\r
crash-title = Ongelukverslag (geanonimiseer)\r
\r
crash-warning = Gaan elke reël hieronder na. Niks word gestuur nie, tensy jy op Stuur klik.\r
\r
crash-no-endpoint = Geen eindpunt gekonfigureer — kopieer die verslag of maak eerder 'n issue oop.\r
\r
crash-disable = Moenie weer vra nie\r
\r
crash-copy = Kopieer verslag\r
\r
crash-copied = Na die knipbord gekopieer.\r
\r
crash-issues = Oop kwessie-opsporer\r
\r
crash-send = Stuur verslag\r
\r
## Developer debug protocol\r
\r
crash-sending = Stuur '…\r
\r
crash-sent = Verslag gestuur.\r
\r
crash-error = Stuur misluk: { $error}\r
\r
crash-close = Sluit\r
\r
header-back-home = Terug na tuisblad\r
\r
nav-back-home-title = Terug na tuis\r
\r
client-oneclient-attribution = Gemeenskaps-modpakket deur Polyfrost • Opgehaal via Modrinth\r
\r
client-oneclient-attribution-polyfrost = Gemeenskaps-modpakket deur Polyfrost • Opgehaal vanaf Polyfrost CDN\r
\r
client-oneclient-mc-version = Minecraft-weergawe\r
\r
client-oneclient-fetching = Haal een kliëntweergawes…\r
\r
client-oneclient-fetching-detail = Lees die gesigneerde katalogus van Modrinth\r
\r
client-oneclient-refresh = Verfris die OneClient-katalogus\r
\r
client-oneclient-empty = Geen OneClient-weergawes is tans beskikbaar nie.\r
\r
client-oneclient-install = Installeer en begin\r
\r
client-oneclient-installing = Instel…\r
\r
client-oneclient-update = Opdatering en bekendstelling\r
\r
client-oneclient-installed = Geïnstalleer { $name}\r
\r
client-twilightmc-client-title = TwilightMC-kliëntmodpakket\r
\r
client-twilightmc-client-desc = Amptelike vanilla+ optimalisering- en HUD-suite\r
\r
client-twilightmc-client-coming-soon = Binnekort\r
\r
## Accounts\r
\r
settings-wallpaper = Agtergrondprent\r
\r
settings-wallpaper-desc = Wys 'n agtergrond agter die lanseerder: kies 'n ingeslote toneel of gebruik jou eie beeld.\r
\r
settings-wallpaper-none = Geen muurpapier\r
\r
settings-wallpaper-custom = Pasgemaakte beeld\r
\r
settings-wallpaper-choose-image = Kies beeld\r
\r
settings-wallpaper-remove = Verwyder muurpapier\r
\r
settings-wallpaper-dim = Oorlegsterkte\r
\r
settings-wallpaper-blur = Vag\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Skemer\r
\r
settings-wallpaper-preset-ocean = Oseaan\r
\r
settings-wallpaper-preset-forest = Woud\r
\r
settings-emoji-pack = Emoji-pakket\r
\r
settings-emoji-pack-desc = Die kunswerk wat vir emoji regoor die launcher gebruik word. Glyfe wat ontbreek, val terug op Twemoji.\r
\r
emoji-pack-twemoji = Tweemoji\r
\r
emoji-pack-hint-twemoji = Twitter-kunswerk · die verstek\r
\r
emoji-pack-noto = Noto-kleur-emoji\r
\r
emoji-pack-hint-noto = Google-kunswerk · plat kleur\r
\r
emoji-pack-fluent-3d = Vloeiende 3D\r
\r
emoji-pack-hint-fluent-3d = Microsoft-kunswerk · glansende 3D\r
\r
emoji-pack-fluent-color = Vloeiende kleur\r
\r
emoji-pack-hint-fluent-color = Microsoft-kunswerk · plat kleur\r
\r
emoji-pack-fluent-flat = Vloeiende Vlak\r
\r
emoji-pack-hint-fluent-flat = Microsoft-kunswerk · minimaal plat\r
\r
emoji-pack-fluent-high-contrast = Vloeiend hoë kontras\r
\r
emoji-pack-hint-fluent-high-contrast = Microsoft-kunswerk · vet kontras\r
\r
cas-stats-reflinks = Reflinks: { $count }\r
\r
cas-stats-hardlinks = Hardskakels: { $count }\r
\r
cas-stats-junctions = Knooppunte: { $count}\r
\r
cas-stats-symlinks = Simskakels: { $count }\r
\r
cas-stats-copies = Kopieë: { $count}\r
\r
server-tab-overview = Oorsig\r
\r
server-tab-analytics = Analise\r
\r
server-tab-filesystem = Lêerstelsel\r
\r
server-tab-snapshots = Oomblikopnames\r
\r
server-tab-schedules = Skedules\r
\r
server-tab-resources = Hulpbronne\r
\r
server-tab-settings = Instellings\r
\r
server-tab-activity = Aktiwiteit\r
\r
server-overview-loader = Laaier\r
\r
server-overview-software = Sagteware\r
\r
server-overview-version = Weergawe\r
\r
server-overview-java = Java-uitvoeromgewing\r
\r
server-overview-java-auto = Outomaties opgespoor\r
\r
server-overview-port = Porthaven\r
\r
server-overview-disk-of = van { $total}\r
\r
server-overview-recent = Laatse aktiwiteit\r
\r
server-overview-no-activity = Nog geen aktiwiteit aangeteken nie.\r
\r
server-analytics-desc = Lewende monsters terwyl die bediener loop; die geskiedenis word vir hierdie sessie bewaar.\r
\r
server-analytics-cpu = Sentrale verwerkingsenjin\r
\r
server-analytics-memory = Geheue (MiB)\r
\r
server-analytics-disk = Skyf\r
\r
server-analytics-uptime = Beskikbaarheid\r
\r
server-analytics-samples = { $count } monsters\r
\r
server-analytics-avg = gemiddeld\r
\r
server-analytics-peak = piek\r
\r
server-analytics-session = sessie\r
\r
server-analytics-empty-title = Nog geen monsters nie\r
\r
server-analytics-empty = Begin die bediener om lewendige CPU-, geheue-, skyf- en bedryfstydmonsters in te samel.\r
\r
server-snapshots-desc = Liggewig \`snapshots/\` tydstip-snapshots (weergawe, grootte, tydstempel, nota, diff); onderskeie van \`backups/\`.\r
\r
server-snapshots-create = Skep 'n snapshot\r
\r
server-snapshots-created-toast = Oomblikopname geskep.\r
\r
server-snapshots-empty = Nog geen snapshotte nie.\r
\r
server-snapshots-restore = Herstel snapshot?\r
\r
server-snapshots-restore-confirm = Restoureer { $name } oor die huidige bedienerlêers?\r
\r
server-snapshots-restored = Snapshot herstel — herbegin die bediener om dit toe te pas.\r
\r
server-snapshots-delete-confirm = Verwyder { $name}?\r
\r
server-schedules-desc = Herhalende take wat die lanseerder uitvoer terwyl die bediener aan die gang is.\r
\r
server-schedules-add = Voeg skedule by\r
\r
server-schedules-empty = Nog geen skedules nie.\r
\r
server-schedules-action = Handeling\r
\r
server-schedules-command = Stuur konsoleopdrag\r
\r
server-schedules-snapshot = Skep 'n snapshot\r
\r
server-schedules-restart = Herbegin bediener\r
\r
server-schedules-command-label = Konsolbevel\r
\r
server-schedules-interval = Elke (sekondes)\r
\r
server-schedules-interval-hint = Minimum 10 sekondes.\r
\r
server-schedules-enabled = Geskakel\r
\r
server-schedules-run-now = Hardloop nou\r
\r
server-schedules-executed = Skedule uitgevoer.\r
\r
server-schedules-created = Skedule bygevoeg.\r
\r
server-schedules-deleted = Skedule verwyder.\r
\r
server-schedules-needs-command = Voer die konsole-opdrag in om te stuur.\r
\r
server-schedules-never = Nooit\r
\r
server-schedules-on = Op\r
\r
server-schedules-off = Af\r
\r
server-schedules-toggle = Skakel hierdie skedule aan of af\r
\r
server-schedules-delete-confirm = Verwyder die { $action } skedule?\r
\r
server-schedules-col-action = Handeling\r
\r
server-schedules-col-interval = Interval\r
\r
server-schedules-col-last = Laaste rit\r
\r
server-schedules-col-state = Staat\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Skedules word slegs uitgevoer terwyl die bediener aan die gang is.\r
\r
server-resources-desc = Visuele bediener-konfigurasie en die geïnstalleerde inproppe/mods.\r
\r
server-resources-config = Bedienerkonfigurasie\r
\r
server-resources-port = Porthaven\r
\r
server-resources-max-players = Max spelers\r
\r
server-resources-motd = Man van die dag\r
\r
server-resources-difficulty = Moeilikheid\r
\r
server-resources-gamemode = Spelmodus\r
\r
server-resources-online-mode = Aanlynmodus\r
\r
server-resources-online-hint = Aanlynmodus verwerp nie-geauthentiseerde kliënte. Om dit uit te skakel, is AuthMeReloaded nodig.\r
\r
server-resources-saved = Konfigurasie gestoor — herbegin die bediener om dit toe te pas.\r
\r
server-resources-content = Inproppe en mods\r
\r
server-resources-content-empty = Geen .jar-lêers is nog geïnstalleer nie.\r
\r
server-resources-content-hint = Skakel 'n jar aan of af; voer werklike jars in om inhoud by te voeg.\r
\r
server-resources-import = Invoer .jar\r
\r
server-resources-imported = { $count } pot(te) ingevoer.\r
\r
server-resources-enabled = Geskakel\r
\r
server-resources-disabled = Gestremd\r
\r
server-resources-folder = Gids\r
\r
server-settings-identity = Bedieneridentiteit\r
\r
server-settings-name = Bedienernaam\r
\r
server-settings-name-hint = Herbenaming skuif die bediener vouer — stop eers die bediener.\r
\r
server-settings-rename = Herbenoem\r
\r
server-settings-renamed = Bediener hernoem.\r
\r
server-settings-maintenance = onderhoud\r
\r
server-settings-auto-eula = Aanvaar die EULA outomaties\r
\r
server-settings-auto-eula-hint = Skryf eula=true by elke begin.\r
\r
server-settings-orphan-none = Geen weeskindersproses nie.\r
\r
server-settings-orphan-clean = Maak die weeskind skoon\r
\r
server-settings-danger = Gevaarsone\r
\r
server-settings-delete-hint = Verwyder die bediener-gids en elke lêer daarin.\r
\r
server-activity-desc = Volgehoue ouditlog van launcher-aksies vir hierdie bediener (laaste 200 inskrywings).\r
\r
server-activity-empty = Nog geen aktiwiteit aangeteken nie.\r
\r
server-activity-col-time = Tyd\r
\r
server-activity-col-event = Geleentheid\r
\r
server-activity-col-detail = Detail\r
\r
server-activity-refresh = Verfris\r
\r
server-activity-started = Bediener het begin\r
\r
server-activity-stopped = Bediener gestop\r
\r
server-activity-killed = Bediener is doodgemaak\r
\r
server-activity-orphan_cleaned = Wees skoongemaak\r
\r
server-activity-command = Bevel gestuur\r
\r
server-activity-snapshot_created = Oomblikskoot geskep\r
\r
server-activity-snapshot_restored = Oomblikopname herstel\r
\r
server-activity-file_modified = Lêer gewysig\r
\r
server-activity-file_uploaded = Lêer opgelaai\r
\r
server-activity-schedule_executed = Skedule uitgevoer\r
\r
server-activity-schedule_failed = Skedule misluk\r
\r
server-activity-renamed = Bediener hernoem\r
\r
server-activity-eula = EULA-instelling verander\r
\r
about-link-tangled = Verwarde spieël (lees-alleen)\r
\r
about-credits-emoji = Emoji-kunswerk: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) en Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Laai Java outomaties af...\r
\r
java-download-vendor = Verskaffer\r
\r
java-download-image-type = Pakket tipe\r
\r
nav-home = Tuis\r
\r
page-home-title = Tuis\r
\r
page-home-subtitle = Jou biblioteek op 'n oogopslag\r
\r
home-eyebrow = TwilightMC-lansering\r
\r
home-welcome = Welkom terug, { $name}\r
\r
home-welcome-guest = Welkom by TwilightMC\r
\r
home-resume-hint = Jou laaste sessie: { $name}\r
\r
home-resume-empty = Kies 'n instansie om mee te begin speel.\r
\r
home-resume-title = Laai die mees onlangs gespeelde instansie op\r
\r
home-resume = Hervat laaste gespeel\r
\r
home-recent = Spring weer in\r
\r
home-open-library = Oop biblioteek\r
\r
home-play = Speel\r
\r
home-open = Oop\r
\r
home-open-title = Maak die instansie-lêergids oop\r
\r
home-never-played = Het nog nooit gespeel nie\r
\r
home-playtime-minutes = { $count } minute gespeel\r
\r
home-playtime-hours = { $count } het gespeel\r
\r
home-no-recent = Nog geen onlangs gespeelde instansies nie. Voeg een uit die biblioteek by om te begin.\r
\r
home-discover = Ontdek op Modrinth\r
\r
home-discover-desc = Trendende gemeenskapsprojekte, op aanvraag opgeroep. Geen advertensies, geen borge.\r
\r
home-filter-mods = Mods\r
\r
home-filter-modpacks = Modpakkette\r
\r
home-discover-loading = Laai projekte…\r
\r
home-discover-offline = Nie aanlyn nie — Modrinth kon nie bereik word nie.\r
\r
home-discover-empty = Niks is tans gewild nie.\r
\r
home-retry = Probeer weer\r
\r
home-install = Installeer\r
\r
home-installed = Geïnstalleer { $name}\r
\r
home-need-instance = Skep eers 'n instansie, installeer dan mods vanaf Home.\r
\r
home-view-project = Kyk\r
\r
home-system = Stelsel-oomblikskoot\r
\r
home-servers-card = Bedieners en P2P\r
\r
home-servers-card-desc = Bestuur jou bedieners en gelykwaardige verbindings\r
\r
home-cas-card = CAS ruimte bespaar\r
\r
home-cas-card-desc = { $size } in die gedeelde skakelwinkel\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Foutopsporingsprotokol\r
\r
settings-dev-debug-protocol-warning = Ontwikkelaarsmodus slegs. Hierdie eindpunte maak plaaslike launcher-toestand bloot — koppel dit aan localhost en vereis 'n API-sleutel voordat jy dit iewers blootstel.\r
\r
settings-dev-debug-http-plain-warning = Gewone HTTP: verkeer is nie versleuteld nie.\r
\r
settings-dev-debug-no-auth-warning = Geen API-sleutel is ingestel nie: elke plaaslike oproeper word vertrou.\r
\r
settings-dev-debug-http-enabled = Aktiveer HTTP-foutopsporings-eindpunt\r
\r
settings-dev-debug-protocol-port = Porthaven\r
\r
settings-dev-debug-http-tls = Gebruik TLS\r
\r
settings-dev-debug-http-bind = Gebind aan 127.0.0.1 standaard.\r
\r
settings-dev-debug-mcp-enabled = Aktiveer MCP-eindpunt\r
\r
settings-dev-debug-mcp-port = MCP-poort\r
\r
settings-dev-debug-mcp-bind = Gebind aan 127.0.0.1 standaard.\r
\r
settings-dev-debug-require-key = Vereis API-sleutel\r
\r
settings-dev-debug-no-key = Geen sleutel gegenereer nie\r
\r
settings-dev-debug-generate-key = Génereer sleutel\r
\r
settings-dev-debug-clear-key = Klaar\r
\r
settings-dev-debug-copy-key = Kopieer\r
\r
settings-dev-debug-cert = Sertifikaat\r
\r
settings-dev-debug-cert-pending = nog nie gegenereer nie\r
\r
settings-dev-debug-copy-cert = Kopieer pad\r
\r
settings-dev-debug-scopes = Lees omvang\r
\r
settings-dev-debug-copy-mcp = Kopieer MCP-konfigurasie\r
\r
settings-dev-debug-protocol-refresh = Verfris\r
\r
settings-dev-debug-protocol-export = Eksporteer spoor\r
\r
settings-dev-debug-skill-path = Foutopsporingvaardigheid\r
\r
settings-dev-debug-protocol-empty = Nog geen foutopsporingsgebeurtenisse vasgevang nie.\r
\r
settings-dev-debug-key-generated = API-sleutel gegenereer.\r
\r
settings-dev-debug-copied = Na die knipbord gekopieer.\r
\r
## Packs\r
\r
packs-delete-title = Verwyder { $name}\r
\r
wizard-modrinth-packs = Modrinth Modpakkette\r
\r
wizard-modrinth-search = Soek Modrinth modpakkette…\r
\r
wizard-technic-packs = Tegniese Modpakkette\r
\r
wizard-technic-search = Soek Technic modpakkette…\r
\r
wizard-atlauncher-packs = ATLauncher Modpakkette\r
\r
wizard-atlauncher-search = Soek ATLauncher-modpakkette…\r
\r
wizard-atlauncher-loading = Laai ATLauncher-modpakkette…\r
\r
wizard-atlauncher-empty = Geen ATLauncher-modpakkette pas by hierdie soektog nie.\r
\r
wizard-atlauncher-mc = Minecraft { $version }\r
\r
wizard-ftb-title = Voer die Beest\r
\r
wizard-ftb-import-only = FTB-pakkette is slegs vir invoer. Laai die pakket af met die FTB-app of vanaf feed-the-beast.com, en voer dan die argief hier in. TwilightMC gebruik nie 'n FTB API-sleutel nie.\r
\r
wizard-ftb-import-action = Voer 'n FTB-pakket in\r
\r
wizard-pack-version = Weergawe\r
\r
wizard-pack-install = Installeer\r
\r
wizard-pack-installing = … -installasie\r
\r
settings-services-pastebin = Pastebin-diens\r
\r
settings-services-pastebin-desc = Opsionele log-/crash-oplaai en deel. Tipe, basis-URL en token word gestoor; 'n leë basis-URL gebruik die diens se verstekwaarde.\r
\r
settings-pastebin-type = Plak diens tipe\r
\r
settings-pastebin-base-url = Basislink\r
\r
settings-pastebin-token = API-token\r
\r
settings-pastebin-token-placeholder = Opsioneel\r
\r
settings-services-servers = Diensbedieners\r
\r
settings-metadata-server = Metagegewensbediener\r
\r
settings-metadata-server-desc = Pasgemaakte Meta v1-basis-URL; leeg = standaard Mojang/Prism/Freesm-failoverketting.\r
\r
settings-assets-server = Batesbediener\r
\r
settings-fml-libraries-server = Legacy FML-biblioteke-bediener\r
\r
settings-fml-libraries-server-desc = Pasgemaakte Legacy Forge/FML-biblioteekbasis-URL (Minecraft 1.5.2 en vroeër); leeg = standaard.\r
\r
settings-user-agent = Gebruikeragent\r
\r
settings-use-default = Gebruik verstek\r
\r
settings-services-api-keys = API-sleutels\r
\r
settings-msa-client-id = Microsoft-verifikasie (MSA-kliënt-ID)\r
\r
settings-msa-client-id-desc = Pasgemaakte oorskrywing; leeg = ingeboude verstekwaarde.\r
\r
settings-modrinth-token = Modrinth (Modrinth-token)\r
\r
settings-modrinth-token-placeholder = Opsionele persoonlike token\r
\r
settings-modrinth-token-desc = Opsionele persoonlike token aangeheg via Magtiging wanneer dit gekonfigureer is; leeg = sonder sleutel. Word nooit weer gewys nadat dit gestoor is nie.\r
\r
settings-technic-key = Tegnies (Tegniese API / Platformsleutel)\r
\r
settings-technic-api-base = Technic API-basis-URL\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus-URL\r
\r
settings-services-saved = Dienste gestoor.\r
\r
wizard-curseforge-packs = CurseForge-modpakkette\r
\r
wizard-curseforge-search = Soek CurseForge-modpakkette…\r
\r
wizard-curseforge-keyless = CurseForge benodig 'n API-sleutel en 'n geaktiveerde integrasie. Konfigureer dit in Instellings -> Dienste -> API-sleutels -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Maak in 'n blaaier oop om handmatig af te laai.\r
\r
worlds-browse-curseforge = Blaai deur CurseForge-wêrelde\r
\r
worlds-curseforge-title = CurseForge-wêrelde\r
\r
worlds-curseforge-notice = CurseForge-wêrelde benodig CurseForge-ondersteuning en 'n API-sleutel. As 'n wêreld vir verspreiding geblokkeer is, maak dit in jou blaaier oop en voer dit handmatig in.\r
\r
worlds-curseforge-install = Installeer\r
\r
worlds-curseforge-blocked = Geblokkeer vir verspreiding\r
\r
worlds-curseforge-installed = CurseForge-wêreld geïnstalleer.\r
\r
settings-pastebin-type-custom = Pasgemaak\r
\r
platform-custom = Pasgemaak\r
\r
platform-import = Invoer\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = FlukeForge\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrinth\r
\r
platform-technic = Tegnies\r
\r
loader-none = Geen\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Smedery\r
\r
loader-fabric = stof\r
\r
loader-quilt = Lapkombers\r
\r
loader-ornithe = Voël\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Skoonkamer\r
\r
loader-legacy-fabric = Legacy Stof\r
\r
loader-horizon = Horison (Roes)\r
\r
browse-search-worlds-curseforge = Soek CurseForge-wêrelde.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Slegs aflaaibaar\r
\r
browse-worlds-no-downloadable = Geen aflaaibare wêrelde pas by hierdie filter nie.\r
\r
browse-worlds-searching = Soek op CurseForge.\r
\r
browse-worlds-files-loading = Laai wêreldlêers.\r
\r
browse-worlds-select = Kies 'n wêreld om dit te ondersoek.\r
\r
browse-worlds-files-empty = Geen lêers gelys vir hierdie wêreld nie.\r
\r
browse-worlds-file-version = Wêreldlêer\r
\r
browse-worlds-download-install = Laai en installeer wêreld\r
\r
browse-worlds-installing = Installeer wêreld.\r
\r
browse-worlds-blocked-fallback = Hierdie wêreld is geblokkeer vir verspreiding. Open sy CurseForge-bladsy in jou blaaier om dit handmatig af te laai.\r
\r
browse-worlds-open-page = Open CurseForge-bladsy\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Geblokkeer vir verspreiding\r
\r
download-stage-downloading = Aflaai\r
\r
download-stage-installing = Installeer\r
\r
download-stage-resolving = Oplossing\r
\r
download-stage-extracting = Onttrekking\r
\r
edit-components-loader-version = Laaierweergawe: { $version}\r
\r
edit-components-loader-latest = nuutste skuur\r
\r
edit-loader-title = Verander modlaaier\r
\r
edit-loader-desc = Aktualiseer die metadata van hierdie instansie. Laaierartefakte word by die begin afgelaai; geen lêers word nou gekopieer nie.\r
\r
edit-loader-horizon-note = Horizon is 'n inheemse Rust-enjin en kan hiervandaan nie geskakel word nie.\r
\r
edit-select-loader = Modlaaier\r
\r
edit-loader-version = Laaierweergawe (leeg = nuutste stabiele)\r
\r
edit-loader-save = Pas laaier toe\r
\r
edit-loader-saving = Toepassing.\r
\r
edit-loader-saved = Modlaaier is opgedateer.\r
\r
edit-vanilla-title = Geen modlaaier geïnstalleer nie\r
\r
edit-vanilla-desc = Vanilla- en Horizon-instansies kan nie mods laat loop nie. Installeer Fabric, Quilt, Forge, NeoForge of 'n ander ondersteunde loader in Version Components, en kom dan terug om mods by te voeg.\r
\r
edit-vanilla-install = Installeer 'n modlaaier\r
\r
edit-download-mods-vanilla = Installeer 'n mod-laaier voordat jy mods aflaai.\r
\r
edit-show-incompatible = Wys onverenigbaar\r
\r
edit-sort-enabled = Geskakel\r
\r
edit-sort-name = Naam\r
\r
edit-sort-version = Weergawe\r
\r
edit-sort-size = Grootte\r
\r
edit-sort-modified = Gewysig\r
\r
edit-mods-no-match = Geen geïnstalleerde mods pas by hierdie filter nie.\r
\r
edit-mod-actions = Handelinge\r
\r
edit-mod-details = Modbesonderhede\r
\r
edit-mod-enabled = Gevestig\r
\r
edit-mod-disabled = Gestremd\r
\r
edit-mod-description-empty = Hierdie mod se metadata bevat geen beskrywing nie.\r
\r
edit-mod-mc-version = Minekruft\r
\r
edit-mod-filename = Lêer\r
\r
edit-mod-incompatible-badge = Onverenigbaar\r
\r
edit-mod-incompatible-version = Hierdie mod is nie gebou vir Minecraft { $version } nie.\r
\r
edit-select-mod-hint = Kies 'n mod om sy metadata te besigtig en om dit in te skakel, uit te skakel of te verwyder.\r
\r
edit-view-configs = Beskou konfigurasies\r
\r
edit-view-configs-title = Maak die instansie-konfigurasie-lêergids oop\r
\r
mod-show-incompatible = Wys onverenigbaar\r
\r
mod-incompatible = Onverenigbaar\r
\r
mod-incompatible-title = Onverenigbare weergawe\r
\r
mod-incompatible-confirm = Hierdie weergawe stem nie ooreen met die instansie se Minecraft-weergawe of laaier nie. Installeer dit tog?\r
\r
mod-install-anyway = Installeer tog\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Sommige mods kon nie outomaties afgelaai word nie.\r
\r
curse-blocked-explain = Hierdie CurseForge-mods is geblokkeer vir derdeparty-verspreiding of kon nie opgelos word nie. Laai hulle in jou blaaier af, dan installeer TwilightMC ooreenstemmende .jar-lêers outomaties in minecraft/mods.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Oop\r
\r
curse-blocked-open-all = Open almal\r
\r
curse-blocked-downloads-watcher = Hou jou Downloads-gids dop vir ooreenstemmende .jar-lêers\r
\r
curse-blocked-watching = Kyk na aflaaie\r
\r
curse-blocked-installed = Geïnstalleer\r
\r
curse-blocked-still-missing = Nog steeds vermis\r
\r
curse-blocked-exact-url = Presiese aflaaipad\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Sekuriteitsdata deur Modgrade\r
\r
modgrade-view-page = Kyk op Modgrade\r
\r
modgrade-confirmed-malware = Bevestigde wanware\r
\r
modgrade-warning = Sekuriteitswaarskuwing\r
\r
modgrade-blocked-download = Aflaai geblokkeer: malware op hierdie platform bevestig\r
\r
modgrade-not-checked = Nie gekontroleer nie\r
\r
modgrade-offline = Ofline: gebruik van gekacheerde sekuriteitsdata\r
\r
modgrade-feed-enabled = Modgrade wanware-voer (aflyn, geen telemetrie)\r
\r
modgrade-live-lookup-enabled = Modgrade lewendige projekopsoek (opt-in)\r
\r
modgrade-settings-section = Modgrade Sekuriteit\r
\r
settings-instances-source = Instantie-gidsbron\r
\r
settings-instances-source-twilightmc = TwilightMC-gids\r
\r
settings-instances-source-prism = Prism / MultiMC-gids\r
\r
settings-instances-source-freesm = Freesm-gids\r
\r
settings-instances-source-auto = Outomaties (voorkeur Prism/Freesm)\r
\r
dialog-export-mrpack = Eksporteer Modrinth-pakket\r
\r
filter-mrpack = Modrinth-pak (.mrpack)\r
\r
edit-export-mrpack = Eksporteer .mrpack\r
\r
settings-unlocked-secrets = Ontsluit geheimenisse\r
\r
settings-unlocked-secrets-desc = Geheime temas wat jy ontdek het.\r
\r
settings-secret-theme = Geheime tema\r
\r
easter-egg-unlocked = Geheime tema ontsluit: { $name}\r
\r
badapple-title = Slegte appel!!\r
\r
badapple-play = Speel\r
\r
badapple-pause = Pouse\r
\r
badapple-reset = Herset\r
\r
badapple-close = Sluit\r
\r
badapple-canvas-label = Slegte appel-silhoeëtanimasie\r
\r
badapple-note = 'n monokromatiese silhoeët-huldeblyk. Geen klank is ingesluit nie.\r
\r
theme-preset-christmas-dark = Kersdonker\r
\r
theme-preset-christmas-light = Kerslig\r
\r
settings-seasonal-theme = Seisoenale tema (Outomatiese Kersfees in Desember)\r
\r
settings-seasonal-theme-desc = Skakel outomaties gedurende Desember oor na Kersdonker of Kerslig.\r
\r
settings-seasonal-enabled = Seisoenale tema geaktiveer.\r
\r
settings-seasonal-disabled = Seisoenale tema gedeaktiveer.\r
\r
settings-december-banner = Dit is Desember — probeer Kersdonker / Kerslig?\r
\r
settings-december-apply = Pas 'n Kers-tema toe\r
\r
settings-december-dismiss = Verwerp\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Laai komponente.\r
\r
vc-filter-placeholder = Filtreer komponente.\r
\r
vc-col-name = Naam\r
\r
vc-col-version = Weergawe\r
\r
vc-col-type = Tipe\r
\r
vc-kind-minecraft = Minekruft\r
\r
vc-kind-loader = Modlaaier\r
\r
vc-kind-intermediary = Tussenpartymappings\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Pot-modifikasie\r
\r
vc-kind-custom = Pasgemaak\r
\r
vc-badge-custom = Pasgemaak\r
\r
vc-badge-disabled = Gestremd\r
\r
vc-toggle-enabled = Skakelaar aangeskakel\r
\r
vc-saved = Komponent gestoor.\r
\r
vc-removed = Komponent verwyder.\r
\r
vc-customized = Komponent in 'n plaaslike patch aangepas.\r
\r
vc-reverted = Plaaslike patch teruggedraai.\r
\r
vc-version-changed = Weergawe ingestel op { $version}.\r
\r
vc-patch-saved = Lap opgespaar.\r
\r
vc-added = Komponent bygevoeg.\r
\r
vc-jarmod-added = Jar-mod bygevoeg.\r
\r
vc-install-loader = Installeer laaier...\r
\r
vc-change-version = Verander weergawe...\r
\r
vc-move-up = Gaan op\r
\r
vc-move-down = Skuiwe af\r
\r
vc-remove = Verwyder\r
\r
vc-customize = Pas aan\r
\r
vc-revert = Keer terug\r
\r
vc-edit-json = Bewerk JSON...\r
\r
vc-add-empty = Voeg leeg by...\r
\r
vc-add-jarmod = Voeg by Minecraft.jar...\r
\r
vc-download-all = Laai alles af\r
\r
vc-reload = Laai weer in\r
\r
vc-apply = Pas toe\r
\r
vc-add = Voeg by\r
\r
vc-loader-installed = Laaier geïnstalleer.\r
\r
vc-loader-note = Ooreenstemmende tussengangerskaarte en LWJGL word outomaties bygevoeg wanneer dit nodig is.\r
\r
vc-mapping-version = Tussenvorm (leeg = ooreenstem met Minecraft)\r
\r
vc-mapping-version-hint = pas Minecraft aan\r
\r
vc-change-version-title = Verander weergawe: { $name}\r
\r
vc-version-search = Soek weergawes.\r
\r
vc-version-manual = Of voer 'n weergawe handmatig in.\r
\r
vc-no-versions = Geen weergawes gevind nie.\r
\r
vc-type-release = Vrystelling\r
\r
vc-type-snapshot = Oomblikopname\r
\r
vc-type-old-beta = Ou Beta\r
\r
vc-type-old-alpha = Ou Alfa\r
\r
vc-recommended = aanbeveel\r
\r
vc-detail-kind = Vriendelik\r
\r
vc-detail-local-patch = Plaaslike pleister\r
\r
vc-detail-requires = Vereis\r
\r
vc-edit-json-hint = Bewerk die plaaslike patches/<uid>.json-oorskrywing. UID kan nie verander word nie.\r
\r
vc-empty-name = Komponentnaam\r
\r
vc-download-all-done = Gehou­wel { $count } komponente.\r
\r
vc-detail-provenance = Oorsprong\r
\r
vc-provenance-upstream = Opwaartse Meta\r
\r
vc-detail-conflicts = Konflikte\r
\r
common-copied = Gekopieer\r
\r
server-copy-failed = Kon nie kopieer nie\r
\r
server-state-crashed = Gestort\r
\r
server-section-minecraft = Minekruft\r
\r
server-tab-software = Sagteware\r
\r
server-tab-plugins = Inproppe\r
\r
server-address = Bedieneradres\r
\r
server-backups-open = Oop\r
\r
server-snapshots-note = Nota\r
\r
server-snapshots-meta = Weergawe / lêers\r
\r
server-snapshots-created = Oomblikopname geskep.\r
\r
server-software-desc = Skakel oor, gradeer op, gradeer af of installeer bedienersoftware en die Minecraft-weergawe op die plek weer. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\` en \`eula.txt\` word behou.\r
\r
server-software-current = huidige\r
\r
server-software-label = Bedienersoftware\r
\r
server-software-version = Minecraft-weergawe\r
\r
server-software-loader-version = Laaierweergawe (opsioneel)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` word behou; die verouderde artefak word weer opgelos.\r
\r
server-software-blocked-running = Stop die bediener voordat jy die sagteware verander.\r
\r
server-software-applying = Toepassing.\r
\r
server-software-apply = Pas sagteware toe\r
\r
server-software-updated = Bedienersoftware is opgedateer.\r
\r
server-plugins-desc = Bestuur \`.jar\`-lêers in \`plugins/\` (Paper/Purpur/Velocity) of \`mods/\` (Fabric/Forge/NeoForge); aktiveer/deaktiveer (\` .jar.disabled \`), oplaai, verwyder en installeer met een klik vanaf Modrinth. Modgrade-veiligheid gekontroleer.\r
\r
server-plugins-add-local = Laai .jar op\r
\r
server-plugins-empty = Geen inproppe/mods geïnstalleer nie.\r
\r
server-plugins-added = Inprop bygevoeg.\r
\r
server-plugins-installed = Inprop geïnstalleer.\r
\r
server-plugins-delete-confirm = Verwyder { $name}?\r
\r
server-plugins-enable = Aktiveer\r
\r
server-plugins-disable = Onaktiwiseer\r
\r
server-plugins-search-placeholder = Soek Modrinth-inproppe / mods...\r
\r
server-plugins-no-results = Geen resultate.\r
\r
server-plugins-install = Installeer\r
\r
server-stop = Stop\r
\r
security-passed = Veilig / Geslaag\r
\r
security-warning = Waarskuwing\r
\r
security-confirmed-malware = Bevestigde wanware\r
\r
security-unverified = Onbevestig / Verwyder\r
\r
security-not-checked = Nie gekontroleer nie\r
\r
security-scan-safety = Skandeer Veiligheid\r
\r
security-scan-plugins-safety = Skandeer inproppe vir veiligheid\r
\r
security-scanning = Skandering.\r
\r
security-scanned = Veiligheidskandering voltooi.\r
\r
security-scan-failed = Skandering het misluk.\r
\r
security-attribution = Sekuriteitsdata deur Modgrade.\r
\r
security-section = Sekuriteit en wanware-skandering\r
\r
security-offline-note = Die aflyn-malware.json-feed gebruik geen telemetrie per mod nie; die lewendige opsoek vra slegs openbare Modrinth/CurseForge-ID's of gekose lêer-hashes wanneer dit geaktiveer word.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Oflin-malware-feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Modrinth-hashverifikasie (weergawe-lêer SHA-1)\r
\r
security-block-malware = Bevestigde malware kan nie afgelaai word nie.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java en geheue\r
\r
inst-settings-tab-window = Venster en konsole\r
\r
inst-settings-tab-env = Omgewing en opdragte\r
\r
inst-settings-tab-notes = Aantekeninge\r
\r
inst-settings-override = Oorskry wêreldwye instellings\r
\r
inst-settings-reset = Stel terug na wêreldwye verstekwaardes\r
\r
inst-settings-save = Bewaar instellings\r
\r
inst-settings-saved = Instellingsinstellings opgespaar.\r
\r
inst-settings-reset-done = Instanziële oorskrywings word teruggestel na wêreldwye verstekwaardes.\r
\r
inst-settings-loading = Laai instansie-instellings...\r
\r
inst-settings-save-failed = Konn nie instansie-instellings stoor nie.\r
\r
inst-settings-using-global = Gebruik wêreldwye lanseerderinstellings.\r
\r
inst-settings-java-title = Java-installasie\r
\r
inst-settings-java-select = Java-uitvoeromgewing ontdek\r
\r
inst-settings-java-auto = Outomatiese opsporing / Globale verstekwaarde\r
\r
inst-settings-java-path = Pasgemaakte Java-uitvoerbaar\r
\r
inst-settings-java-path-placeholder = Pad na javaw / Java-uitvoerbaar\r
\r
inst-settings-java-browse = Deurblaai...\r
\r
inst-settings-java-skip-compat = Slaan Java-verenigbaarheidstoets oor\r
\r
inst-settings-memory-title = Geheue en vullisversamelaar\r
\r
inst-settings-memory-min = Minimum geheue (MiB)\r
\r
inst-settings-memory-max = Maximum geheue (MiB)\r
\r
inst-settings-gc-preset = GC-voorsetting\r
\r
inst-settings-gc-default = Standaard\r
\r
inst-settings-gc-auto = Outomaties\r
\r
inst-settings-gc-zgc = Generasie ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = Aikar se G1GC\r
\r
inst-settings-gc-custom = Pasgemaak\r
\r
inst-settings-jvm-args-title = Bykomende JVM-argumente\r
\r
inst-settings-jvm-mode = Argumenttoepassing\r
\r
inst-settings-jvm-mode-replace = Vervang wêreldwye JVM-argumente\r
\r
inst-settings-jvm-mode-append = Voeg by die wêreldwye JVM-argumente\r
\r
inst-settings-jvm-args-placeholder = bv. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Speletjie-venster\r
\r
inst-settings-window-maximized = Begin gemaksimeer / volskerm\r
\r
inst-settings-window-width = Vensterbreedte (px)\r
\r
inst-settings-window-height = Vensterhoogte (px)\r
\r
inst-settings-console-title = Konsole en rekening\r
\r
inst-settings-console-inherit = Fout: Die globale veranderlike 'global' is nie gedefinieer nie.\r
\r
inst-settings-console-yes = Ja\r
\r
inst-settings-console-no = Nee\r
\r
inst-settings-show-console = Wys die konsole terwyl dit loop\r
\r
inst-settings-auto-close-console = Sluit die konsole outomaties wanneer die spel netjies uitgaan\r
\r
inst-settings-account-label = Voorkeurrekening\r
\r
inst-settings-account-global = Gebruik aktiewe wêreldwye rekening\r
\r
inst-settings-env-title = Omgewingsveranderlikes\r
\r
inst-settings-env-desc = Pasgemaakte omgewingsveranderlikes wat aan die Minecraft-kindproses oorgedra word.\r
\r
inst-settings-env-key = Variabelname\r
\r
inst-settings-env-value = Waarde\r
\r
inst-settings-env-add = Voeg veranderlike by\r
\r
inst-settings-env-empty = Geen omgewingsveranderlikes per instansie gedefinieer nie.\r
\r
inst-settings-commands-title = Lanseringbevele en haakpunte\r
\r
inst-settings-commands-warning = Sekuriteitsnota: Wrapper-, pre-lancering- en post-uitgang-opdragte word direk met jou plaaslike gebruikersvoorregte uitgevoer. Voer slegs opdragte in wat jy vertrou.\r
\r
inst-settings-wrapper-cmd = Omwikkelingsopdrag\r
\r
inst-settings-wrapper-placeholder = bv. gamemoderun of mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Voorlanceringbevel\r
\r
inst-settings-prelaunch-placeholder = Word uitgevoer voordat Minecraft begin (nie-nul-uitgang kanselleer die opstart)\r
\r
inst-settings-postexit-cmd = Bevel ná uittrede\r
\r
inst-settings-postexit-placeholder = Hardloop ná Minecraft uitgaan\r
\r
inst-settings-commands-vars-hint = Beskikbare veranderlikes: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR $INST_JAVA\r
\r
inst-settings-notes-title = Instantie-notas\r
\r
inst-settings-notes-desc = Persoonlike aantekeninge, modpak-herinnerings of bedieneradresse vir hierdie instansie.\r
\r
inst-settings-notes-placeholder = Neem notas vir hierdie geval...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Optimaliseer en dedupliseer outomaties na installasies\r
\r
cas-auto-deduplicate-desc = Voer nie-blokkerende agtergrond-deduplisering van mods/, resourcepacks/ en shaderpacks/ in die globale CAS-stoor uit wanneer nulkopie-skakeling geaktiveer is.\r
\r
security-partly-checked = Deels nagegaan\r
\r
security-modgrade-lookup = Modgrade-opsoek\r
\r
security-modgrade-lookup-title = Voer Modgrade-projek-opsoek-API-kontrole uit\r
\r
security-modgrade-looking-up = Opkyk...\r
\r
security-modgrade-lookup-done = Modgrade lookup complete ({ $count } item(s) checked).\r
\r
security-modgrade-lookup-failed = Modgrade-opsoek het misluk.\r
\r
security-modgrade-view-page = Kyk op Modgrade\r
`;export{e as default};
