# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Kanselleer

common-save = Bewaar

common-close = Sluit

common-open = Oop

common-reset = Herset

common-restore = Restoureer

common-delete = Verwyder

common-clear = Klaar

common-copy = Kopieer

common-rename = Herbenoem

common-back = Terug

common-next = Volgende

common-add = Voeg by

common-retry = Probeer weer

common-refresh = Verfris

common-loading = Laai…

common-unknown = onbekend

common-none = geen

common-on = op

common-off = af

common-active = Aktief

common-default = standaard

common-custom = pasgemaak

common-ok = OK

backend-unavailable = Tauri-agterkant nie beskikbaar in hierdie voorskou nie.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Waarskuwing

alert-cancel = Kanselleer

alert-ok = OK

toast-dismiss = Klik om te verwerp

toast-region-label = Kennisgewings

toast-logs-copied = Logs gekopieer na die knipbord.

toast-copy-failed = Kopieer misluk: { $error}

toast-launch-failed = Lansering misluk: { $error}

toast-renamed = Herbenoem na { $name}.

toast-rename-failed = Herbenaming misluk: { $error}

toast-exported-twpack = Uitgevoer { $name } as .twpack.

toast-export-failed = Uitvoer misluk: { $error}

toast-shortcut-created = Snitpad geskep: { $path}

toast-shortcut-failed = Kortpad misluk: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Voorvalle

nav-servers = Bedieners en P2P

nav-downloads = Aflaaie

nav-settings = Instellings

nav-accounts = Rekeninge

nav-add-instance = Voeg instansie by

nav-manage-accounts = Bestuur rekeninge

nav-manage-signin = Bestuur en teken in

nav-expand-sidebar = Verruim die sybalk

nav-collapse-sidebar = Vou sybalk in

nav-back-instances-title = Terug na die instansiebiblioteek

mode-launcher = Lansierprogram

mode-client = Kliënt

status-ready = Gereed

status-launching = Loop { $name }…

status-launching-server = Loop { $name } → { $server }…

status-launching-world = Loop { $name } → wêreld "{ $world }"…

status-launch-failed = Lansering misluk

status-modpack-installed = Modpakket geïnstalleer.

status-instance-trash = Instantansie na asblik verskuif.

status-instance-deleted = Instantie verwyder.

status-moved-group = Geskuif { $name } na { $group}.

status-ungrouped = { $name } is ongegroepeer.

status-copied = Gekopieer { $name}.

status-copy-failed = Kopieer misluk: { $error}

status-renamed = Herbenoem { $name } na { $newName}.

status-exported = Geëksporteer na { $path}.

status-packing = Pak met 7z…

status-shortcut-created = Snitpad geskep: { $path}

status-instance-created = Instantie { $name } geskep.

status-twpack-imported = .twpack ingevoer.

status-file-picker-unavailable = Lêer-kieser is nie beskikbaar in hierdie opbou nie.

status-java-saved = Java-instellings is gestoor.

status-folders-updated = Mappe is opgedateer.

status-staging-cleaned = Berei voor. Gereinig.

page-instances-title = Voorvalle

page-instances-subtitle = Jou biblioteek — maak die towenaar oop of laat 'n pakkie val.

page-servers-title = Bedieners en P2P

page-servers-subtitle = Skep en bestuur plaaslike bedieners met die Minekube Connect-tunnel.

page-downloads-title = Aflaaie

page-downloads-subtitle = Direkte aflaaie beland in 'n latere mylpaal.

header-back-instances = Terug na instansies

action-add-instance = Voeg instansie by

action-instance-folder = Instantie-gids

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Instellings

filter-instances = Filter instansies…

console-title = Konsole-laai (reële-tyd-logs)

console-running = hardloop

console-clear = Klaar

console-copy = Kopieer

console-kill = Doodmaak

console-hide = Verberg

console-collapse = Vou die konsole in

console-expand = Verwyder konsole

console-collapse-short = Instorting

console-kill-title = Dood die speletjieproses

console-empty = Die speletjie-uitset verskyn hier sodra jy dit begin.

console-kill-requested = Dood op versoek

console-exit-code = Launcher discovered that the process had terminated, with exit code { $code }, or 0x{ $hex }.

## Instance grid and card

grid-aria = Voorvalle

grid-no-match = Geen voorbeelde stem ooreen met "{ $query}".

grid-empty-title = Nog geen voorvalle nie

grid-empty-body = Skep een vanaf 'n weergawelys, of sleep 'n .mrpack/.twpack in die towenaar.

grid-add = Voeg instansie by

instance-never-played = Het nog nooit gespeel nie

instance-menu = Spyskaart

instance-play = Speel

instance-edit = Bewerk instansie

instance-open-folder = Open vouer

instance-view-logs = Beskrywings

instance-delete = Verwyder

instance-meta-never = Minecraft { $version }

instance-meta-played = Minecraft { $version }, laas gespeel op { $date }, totaal gespeel vir { $duration}

instance-mods-count =
    { $count } { $count ->
        [een] mod
       *[ander] mods
    } geïnstalleer

instance-name = Instanzienaam

## Instance context panel

ctx-aria = Gekose instansie-besonderhede

ctx-close-title = Sluit paneel (Esc)

ctx-close-aria = Kies duidelik en sluit die instansie-paneel

ctx-change-icon-title = Verander instansie-ikoon

ctx-change-icon-aria = Verander die ikoon vir hierdie instansie

ctx-rename-title = Herbenoem instansie

ctx-rename-aria = Herbenoem instansie

ctx-group = Groep

ctx-launch-title = Lansering { $name}

ctx-launch-running = 'n spel is reeds aan die gang

ctx-kill-title = Stop die hardloopspel

ctx-change-group-title = Skuif hierdie instansie na 'n ander groep

ctx-group-none = Geen groep

ctx-new-group = Nuwe groep…

ctx-add-group = Voeg by

ctx-folder-title = Maak die instansie-lêergids oop

ctx-folder-unknown = Berging onbekend

ctx-export-zip-title = Eksporteer hierdie instansie as 'n .zip

ctx-export-twpack-title = Eksporteer hierdie instansie as 'n gekomprimeerde .twpack (7z)

ctx-copy-title = Kloon hierdie instansie

ctx-shortcut-title = Skep 'n lessenaar-kortpad wat hierdie instansie begin

action-launch = Lansering

action-kill = Doodmaak

action-edit = Redig

action-change-group = Groep verander

action-folder = Gids

action-export = Uitvoer

action-export-twpack = Eksporteer .twpack

action-copy = Kopieer

action-delete = Verwyder

action-shortcut = Skep kortpad

action-rename = Herbenoem

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [een] { $hours } uur
       *[ander] { $hours } ure
    }

duration-minutes =
    { $minutes ->
        [een] { $minutes } minuut
       *[ander] { $minutes } minute
    }

duration-seconds =
    { $seconds ->
        [een] { $seconds } sekonde
       *[ander] { $seconds } sekondes
    }

## Client mode

client-no-account = Geen rekening gekies nie

client-no-account-body = Kies of skep 'n rekening om jou karakter hier te sien.

client-open-accounts = Oop rekeningbestuurder

client-skin-title = Ruil die vel PNG

client-cape-title = Ruil die mantel PNG

client-reset-title = Terug na die standaard voorkoms

client-skin = Vel…

client-cape = Kaap…

client-reset = Herset

client-quick-launch = Vinnige lansering

client-no-instances = Nog geen voorvalle nie

client-console-title = Maak die konsolelaai oop

client-console = Konsole

client-launch = LOAD SPEL

client-game-running = SPELBESTURING…

client-no-instance = Geen instansie gekies

client-my-servers = My bedieners

client-servers-note = Slegs jy besluit wat hier woon

client-join = Sluit aan

client-join-title = Sluit aan by { $address } saam met { $instance}

client-remove-pin = Verwyder van my bedieners

client-no-pins = Nog geen vasgepinde bedieners nie — voeg een hieronder by.

client-pin-name = Naam

client-pin-address = gasheer.of.ip[:poort]

client-pin = Speld vas

client-pin-invalid = Adres moet 'n gasheernaam wees (opsioneel gasheer:poort).

accounts-overview = Oorsig

accounts-add = Voeg rekening by

accounts-saved = Gespaarde rekeninge

accounts-sections-aria = Rekeninge-afdelings

accounts-overview-title = Rekeningoorsig

accounts-overview-desc = Die karakter se lanseringsgebruik, met die hoed/baadjielaag ingesluit.

accounts-preview-title = Voorskou { $name }

accounts-active-badge = AKTIEF

accounts-uuid = Profiel-UUID

accounts-skin-source = Velbron

accounts-cape = Kaap

accounts-renewable = Herwinde token

accounts-skin-default = standaard (Steve/Alex)

accounts-skin-custom = pasgemaakte vel

accounts-cape-custom = pasgemaakte mantel

accounts-none = geen

accounts-token-yes = ja — stille opdateer beskikbaar

accounts-token-no = nee

accounts-empty-title = Nog geen rekeninge nie

accounts-empty-body = Voeg 'n vanlynprofiel by, teken aan met Ely.by of Microsoft, of wys na enige pasgemaakte Yggdrasil-bediener — alles is in die Afdeling Rekeningbyvoeging.

accounts-add-one = Voeg 'n rekening by

accounts-add-title = Voeg rekening by

accounts-add-desc = Aflynprofiele, Ely.by (blaaier- of toestelkode), Microsoft en pasgemaakte Yggdrasil-bedieners.

accounts-saved-title = Gespaarde rekeninge

accounts-saved-desc = Stel die aktiewe profiel in, vernuwe tokens geruisloos, wysig skins — of verwyder rekeninge.

account-type-offline = Nie aanlyn nie

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Vel en mantel

account-refresh-title = Vernuwe geruisloos die token van hierdie rekening

account-refreshing = Verfrissende…

account-refresh = Verfris-token

account-set-active = Stel aktief

account-remove = Verwyder

accounts-remove-confirm-title = Verwyder { $name}?

accounts-remove-confirm = Hierdie rekening en sy gestoorde veldata sal uit die lanseerder verwyder word. Jy kan dit later weer byvoeg.

accounts-removed = Rekening verwyder

account-no-accounts = Nog geen rekeninge nie — voeg een hierbo by.

account-skin-label = Vel:

account-cape-label = Kappie:

account-editor-save = Bewaar

account-editor-clear = Klaar

choose-skin = Kies 'n vel-PNG

choose-cape = Kies 'n mantel PNG

filter-png-textures = PNG-teksture

## Sign in

signin-tab-offline = Nie aanlyn nie

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Pasgemaak

signin-offline-placeholder = Oflinienaam (3–16 letters, syfers, _)

signin-offline-uuid = JVM UUID v3 voorskou:

signin-offline-note = Geen wagwoord, geen verifikasie — die spel loop as hierdie gebruikersnaam met 'n deterministiese aflyn-UUID.

signin-add = Voeg by

signin-ms = Meld aan met Microsoft

signin-ms-note = 'n toestelkode maak die aanmelding by microsoft.com/link oop — geen wagwoord kom ooit in die launcher in nie.

signin-requesting = Versoek 'n toestelkode…

signin-enter-code = Voer hierdie kode by

signin-device-code = Toestelkode

signin-copied = Gekopieer

signin-copy-code = Kopieer kode

signin-restart = Herbegin

signin-waiting = Ek wag vir jou om jou aanmelding by… te voltooi.

signin-signed-in = Ingeteken - rekening gestoor.

signin-ely-done = Ingelog - die Ely.by-rekening is gestoor en aktief.

signin-another = Meld aan by 'n ander rekening

signin-ely-title = Meld aan by Ely.by

signin-ely-browser = Meld aan met blaaier (aanbeveel)

signin-ely-waiting = Wag vir die blaaier…

signin-ely-browser-note = Open account.ely.by in jou blaaier en keer outomaties terug — geen wagwoord kom ooit in die launcher voor nie.

signin-ely-device = Gebruik eerder 'n toestelkode.

signin-ely-open = Maak bladsy oop

signin-ely-classic = Klassieke aanmelding (terugval) — gebruikersnaam en wagwoord

signin-ely-classic-note = Jou vel, mantel en UUID kom reguit van Ely.by. Launches inspuit die SHA-256-geverifieerde authlib-inspuitagent wat op authserver.ely.by gemik is — geen URL om te konfigureer nie.

signin-username-email = Ely.by gebruikersnaam of e-pos

signin-password = Wagwoord

signin-signing-in = Aanmelding by…

signin-sign-in = Teken aan

signin-custom-url = Bediener-URL (authlib-injector)

signin-custom-username = Gebruikersnaam (3–16 letters, syfers, _)

signin-skin-png = Vel PNG:

signin-cape-png = Kaap PNG:

signin-add-custom = Voeg pasgemaakte rekening by

signin-custom-note = Die lanseerder haal outomaties die SHA-256-geverifieerde authlib-injector-agent in na <shared>/libraries/ by die volgende lansering van hierdie rekening.

## Settings

settings-sections-aria = Instellingsafdelings

settings-back-title = Terug na die instansiebiblioteek

settings-appearance = Uiterlike voorkoms

settings-java = Java en geheue

settings-horizon = Horison-enjin

settings-storage = Mappe

settings-api = Dienste

settings-accessibility = Toeganklikheid

settings-about = Oor & Opdaterings

settings-accounts-title = Maak die toegewyde rekeningsbladsy oop.

settings-appearance-title = Uiterlike voorkoms

settings-appearance-desc = Temamodus en die aksent wat die hele lanseerder herkleur.

settings-theme = Tema

settings-theme-ground-title = { $name }:{ $ground}

settings-dark-ground = Donker grond

settings-light-ground = Ligte grond

settings-accent = Akzentkleur

settings-icon-pack = Ikona-pakket

settings-icon-pack-desc = Die glysetsel wat regoor die lanseerder gebruik word. Fluent (Outomaties) volg die tema.

pack-hint-fluent-auto = Freesm Vloeiend · volg die tema

pack-hint-fluent = Freesm Vloeiend · ligte ink

pack-hint-fluent_dark = Freesm Vloeiend · wit ink

pack-hint-breeze_dark = Prism · KDE Breeze donker

pack-hint-breeze_light = Prism · KDE Breeze lig

pack-hint-pe_colored = Prisma · volkleur PE

pack-hint-twemoji = Emoji-glyfe · die klassieke voorkoms

theme-preset-twilight-dark = Skemerduisternis

theme-preset-twilight-light = Skemerlig

theme-preset-catppuccin-latte = Katpuppel Latte

theme-preset-catppuccin-frappe = Katpuprisj Frappé

theme-preset-catppuccin-macchiato = Katpuppinkie-makiato

theme-preset-catppuccin-mocha = Katpuppink-mocha

theme-preset-nord = Noord

theme-preset-tokyo-night = Tokio Nag

theme-preset-gruvbox-dark = Gruvbox Donker

theme-preset-gruvbox-light = Gruvbox Lig

theme-preset-high-contrast = Hoë kontras

icon-pack-fluent-auto = Vloeiend (Outomaties)

icon-pack-fluent = Vloeiende lig

icon-pack-fluent_dark = Vloeiend donker

icon-pack-breeze_dark = Breeze Donker

icon-pack-breeze_light = Breezelig

icon-pack-pe_colored = Prism PE gekleurd

icon-pack-twemoji = Tweemoji

settings-custom-theme = Skep 'n pasgemaakte tema

settings-custom-theme-desc = Bou jou eie palet; dit leef in hierdie blaaier en sluit by die rooster hierbo aan.

settings-theme-name = Tema-naam

settings-ground-type = Grondtipe

settings-dark = Donker

settings-light = Lig

settings-token-bg1 = Doek

settings-token-bg2 = Oppervlakte

settings-token-bg3 = Fyn

settings-token-border1 = Grenze

settings-token-fg1 = Teks

settings-token-fg2 = Verswakte teks

settings-token-accent1 = Klem

settings-token-accent2 = Steraksent

settings-token-color-label = { $label } kleur

settings-token-hex-label = { $label } heks

settings-clone-theme = Kloon aktiewe tema

settings-save-theme = Bewaar tema

settings-import-export = Invoer / uitvoer

settings-theme-json = Plak 'n uitgevoerde tema-JSON hier

settings-export-draft = Uitvoer-wetsontwerp

settings-import-json = Invoer vanaf JSON

settings-clone-title = Kopieer die kleure van die aktiewe tema in die bouwer.

settings-export-title = Skryf die bouer-ontwerp in die veld

settings-import-title = Bewaar die JSON in die veld as 'n pasgemaakte tema en pas dit toe.

settings-custom-loaded = Laai die tokens van die aktiewe tema — pas aan en stoor.

settings-theme-saved = Gespaar "{ $name}".

settings-theme-deleted = Tema verwyder.

settings-theme-exported = Tema-JSON hieronder geskryf — kopieer dit om te deel.

settings-theme-expected = 'n tema-voorwerp is verwag.

settings-theme-imported = Ingevoer "{ $name}".

settings-theme-import-failed = Invoer misluk: { $error}

settings-delete-theme = Verwyder { $name}

settings-language = Taal

settings-language-desc = Kies die taal van die lanseerder. Veranderings tree onmiddellik in werking.

language-en-US = Engels (VSA)

language-vi-VN = Vietnamese (in proses)

settings-language-translations-title = Help om TwilightMC te vertaal

settings-language-fluent-desc = Alle snare is Project Fluent .ftl-lêers in locales/<lang>/main.ftl. Vertalings word deur die gemeenskap op Crowdin aangedryf — ontbrekende tale val terug op Engels.

settings-crowdin = Vertaal op Crowdin

settings-java-title = Java & Geheue

settings-java-desc = Watter JVM laat die spel loop en hoeveel geheue dit kry.

settings-java-runtime = Java-uitvoeromgewing

settings-java-auto = Outomatiese ontdekking (aanbeveel)

settings-java-option = Java { $major } — { $home }

settings-java-custom-option = Pasgemaak — { $path}

settings-java-probing = Ondersoek stelselwortels…

settings-java-none = Geen uitvoertye opgespoor nie.

settings-java-rescan = Herlaai JRE's

settings-java-browse = Blaai / Voeg pasgemaakte Java-… by

settings-java-checking = … nagaan

settings-java-apply = Pas toe

settings-java-active = Aktiewe uitvoeringstyd:

settings-java-auto-lower = outodeteksie

settings-java-not-applied = (keuse nog nie toegepas nie)

settings-java-added = Bygevoeg Java { $major } ({ $version})

settings-java-applied = Getoepas. Ontplooïings sal hierdie uitvoeringstyd gebruik.

settings-java-reverted = Teruggeskakel na outo-ontdekking.

settings-java-active-badge = aktief

settings-memory-title = Geheue-toewysing

settings-memory-hint = 0 = standaardlanserder. Aanbeveel: 2048–4096.

settings-save-java = Bewaar Java-instellings

settings-gc-preset = Vullisversamelaar-voorsetting

settings-gc-default = Standaard (JVM-standaard)

settings-gc-auto = Outomaties (slim)

settings-gc-zgc = Generasie ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikar se G1GC

settings-gc-custom = Pasgemaak

settings-gc-extra = Bykomende JVM-argumente

settings-gc-preview = Regstreekse voorskou van JVM-vlae

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Kies 'n Java-uitvoerbaar

filter-java = Java

settings-horizon-title = Horison-enjin

settings-horizon-desc = Die inheemse Rust-enjin. Instellings wat met die Horizon-laaier geskep word, laat vanilla-wêrelde sonder 'n JVM loop; die lanseerder laai en verifieer Mojang se bates in die gedeelde stoor voor elke lansering. Die binêre lêer word nooit saamgebundel nie — rig die lanseerder op jou eie bou.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Horison binaire

settings-horizon-placeholder = C:\Horizon\horizon.exe (leeg = nie gekonfigureer nie)

settings-horizon-browse = Blaai deur…

settings-horizon-save = Bewaar

settings-horizon-configured = Gekonfigureer

settings-horizon-not-configured = Nie gekonfigureer nie

settings-horizon-missing = (lêer nie gevind nie)

settings-horizon-saved = Gespaar. Horizon-instellings sal met hierdie binaire begin.

settings-horizon-cleared = Geklaar. Horizon-instansies kan nie begin totdat 'n binêre lêer ingestel is nie.

settings-horizon-contract = Lanseringsooreenkoms:

settings-horizon-contract-note = Horizon-uitset vloei in die konsolelaai; om die enjin te stop gebruik dieselfde prosesboom-doodmaak as Java-instansies.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Opsporing geïnstalleer

settings-horizon-detected = Opgespoorde bouwerk

settings-horizon-none-detected = Geen plaaslike opbou gevind nie.

settings-horizon-use = Gebruik

settings-horizon-releases = Beskikbare uitgawes

settings-horizon-latest = Laaste stal

settings-horizon-install = Installeer vrystelling

settings-horizon-installed = Het { $tag } geïnstalleer. Dit is nou die aktiewe Horizon-binaire lêer.

settings-horizon-no-platform = Daar bestaan geen gepubliseerde opbou vir hierdie platform nie.

dev-mode-unlocked = Ontwikkelaarsmodus ontsluit.

settings-dev-title = Ontwikkelaar

settings-dev-desc = Gevorderde diagnostiek- en foutsporingstoerusting vir ontwikkelaars van launchers en mods. Veranderings hier beïnvloed elke JVM-lancering.

settings-dev-hint = TwilightMC-weergawe

settings-dev-mode = Ontwikkelaar-modus

settings-dev-mode-desc = Onthul ontwikkelaar-gereedskap en maak die WebView-inspekteur-kortpad (F12 / Ctrl+Shift+I) moontlik.

settings-dev-open-devtools = Open Webview-ontwikkelaar-gereedskap

settings-dev-debugging = Modding en foutsporing

settings-dev-jdwp = JDWP-foutopspoor (JVM-lanceringe)

settings-dev-jdwp-port = JDWP-poort

settings-dev-mixin = Mixin-foutopsporing uitvoer + uitgebreide logboekregistrasie

settings-dev-filesystem = Lêerstelsel- en CAS-diagnostiek

settings-dev-symlinks = Nie-bevoorregte simskakels

settings-dev-symlinks-na = Nie op hierdie platform van toepassing nie

settings-dev-cas-root = CAS blob-wortel

settings-dev-link-strategy = Skakel strategie

settings-dev-refresh = Verfris diagnostiek

settings-dev-storage = Stooring en aanbieding

settings-dev-inspect-config = Inspekteer twilight_config.json

settings-dev-config-title = Raw-lanserkonfigurasie

settings-dev-close = Sluit

dev-actions-title = Ontwikkelaaraksies

dev-copy-command = Kopieer die Raw-opstartopdrag

dev-copy-id = Kopieer instansie-ID / slug

dev-copy-path = Kopieer bergingspad

dev-copied-command = Raw-lanceringbevel gekopieer.

dev-copied-id = Instanz-ID gekopieer.

dev-copied-path = Stoorpad gekopieer.

settings-choose-horizon = Kies die Horizon-enjinbinaire

filter-executable = Uitvoerbaar

settings-folders-title = Mappe

settings-folders-desc = Waar voorbeelde, biblioteke, mods en aflaaie woon. Leë insette hou die verstek onder die app-databestandmap.

cas-title = Globale CAS & Nulkopie-skakels

cas-desc = 'n gedeelde inhoudsgeadresseerde berging (uv-styl) dedupliseer mod-jars oor instansies terwyl Launch aanhou werk — mods koppel in vanaf die CAS in plaas daarvan om te dupliseer.

cas-enable = Gebruik CAS-hardskakels/simboolskakels/verbindinge

cas-stats-blobs = CAS-blobs: { $count}

cas-stats-size = CAS-grootte: { $size}

cas-refresh = Verfris

cas-optimize = Optimaliseer en dedupliseer instansies

cas-done-deduplicate = Geoptimaliseerde { $files } lêer(e) — herwonne { $size}.

cas-gc = Skoonmaak van ongebruikte kas (GC)

cas-done-gc = Verwyder { $count } onbenutte CAS-blob(s) ({ $size } herwin).

settings-app-data = App-databestandsgids

settings-open-app-data = Maak die app-databestands vouer in die lêerverkenner oop.

settings-folder-default = (standaard)

settings-folder-custom = (pasgemaak)

settings-folder-reset-title = Terug na die standaard-app-databystoedirectory

settings-folder-pick = Kies 'n gids

settings-folder-open = Maak hierdie vouer in die lêerverkenner oop

settings-staging = Staging: { $path }

settings-purge = Uitvee-staging

settings-purge-title = Suiwer die opstelgebied

settings-purge-running = Nie beskikbaar terwyl 'n spel aan die gang is nie

settings-folder-instances = Voorvalle

settings-folder-instances-hint = Instanzebiblioteek; neem 'n bestaande Prism- of FreesmLauncher-stoor oor wanneer dit beskikbaar is

settings-folder-shared = Gedeelde Biblioteke & Bate

settings-folder-shared-hint = Die bekendstellings van die artefakbiblioteek put uit

settings-folder-versions = Weergawes

settings-folder-versions-hint = Weergawe-metagegewens en jars

settings-folder-mods = Mods

settings-folder-mods-hint = Sentrale mods-gids / kas

settings-folder-icons = Ikone

settings-folder-icons-hint = Pasgemaakte instansie-ikone

settings-folder-java = Java-uitvoeromgewings

settings-folder-java-hint = Outomaties afgelaaide Java

settings-folder-skins = Velletjies

settings-folder-skins-hint = Plaaslike velletjies en gratis mantelswinkel

settings-folder-downloads = Aflaaie

settings-folder-downloads-hint = Aflaaie en tydelike opstelarea

settings-folder-servers = Bedieners

settings-folder-servers-hint = Bedienerbeheerder root (een vouer per bediener)

settings-api-title = Dienste

settings-api-desc = Opsionele sleutels vir derdeparty-API's. Die launcher werk heeltemal sonder hulle — elke standaardvloei is sleutelvry.

settings-cf-key = CurseForge API-sleutel

settings-cf-configured = (geconfigureer)

settings-cf-not-set = (nie ingestel nie)

settings-cf-desc = Opsioneel: kry jou eie sleutel by CurseForge vir Studios, of verkry een via Freesm Launcher as jy dit verkies. Word gebruik deur die in-app CurseForge-modblaaier en om mods outomaties af te laai vanaf ingevoerde CurseForge-pakkette; plaaslik gestoor en nooit saamgebundel nie.

settings-cf-enabled = Aktiveer CurseForge-integrasie

settings-cf-enabled-hint = Skakel elke CurseForge API-oproep uit. Sleutellose invoere en Modrinth-aflaaie bly werk.

settings-cf-get-key = Kry jou CurseForge API-sleutel by console.curseforge.com

settings-cf-placeholder-saved = •••••••••••• (gelaai — plak 'n nuwe sleutel om te vervang)

settings-cf-placeholder = Plak jou CurseForge API-sleutel

settings-cf-save-title = Bewaar die CurseForge API-sleutel (leeg maak dit skoon)

settings-cf-saved = Gespaar. Ingevoerde CurseForge-pakkette sal hul mod-aflaaie oplos.

settings-cf-cleared = Geklaar. Die nul-sleutelvloei (Modrinth-kernwysigings + handmatige invoer) bly aktief.

settings-a11y-title = Toeganklikheid

settings-a11y-desc = Assistiewe profiele wat voorstelle aanpas, installasies en vooraf-opstelling vir skermlees- en onderskrifgebruikers instel.

settings-blind-title = Blinde modus

settings-blind-desc = Skermleeser en klanknavigasie. Beveel Minecraft Access en ruimtelike klankmods op Fabric aan; Fabric word sterk aanbeveel bo Vanilla of Horizon.

settings-blind-aria = Blindmodus (skermleeser en klanknavigasie): stel Minecraft Access op Fabric voor en beveel Fabric bo Vanilla of Horizon aan.

settings-blind-toggle = Skakel blinde modus aan/af

settings-deaf-title = Doof-modus

settings-deaf-desc = Geslote onderskrifte en visuele klankaanwysers. Dwing showSubtitles:true in options.txt voor elke lansering af en stel visuele-klank-Fabric-modifikasies voor.

settings-deaf-aria = Doof-modus (geslote onderskrifte en visuele klankaanwysers): stel showSubtitles op waar in options.txt voor die bekendstelling en stel visuele-klank-Fabric-modifikasies voor.

settings-deaf-toggle = Skakel Dowe-modus aan/af

settings-a11y-status = Blindemodus is { $blind }. Doofemodus is { $deaf}.

settings-about-title = Oor & Opdaterings

settings-about-desc = Bou-inligting en projekskakels.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = GitHub-bewaarplek

settings-releases = Uitgawes (stabiele bouwerk)

settings-report = Meld 'n probleem

settings-kofi = Ondersteuning op Ko-fi

settings-about-footer = 'n oopbron-Minecraft-lansierprogram. Vandag Vanilla, Fabric en Quilt; meer laaiers verskyn in latere mylpale.

## Edit instance

edit-sections-aria = Instanzesekties

edit-back = Terug na tuisblad

edit-components = Weergawekomponente

edit-mods = Mods

edit-screenshots = Skermkiekies

edit-logs = Houtstamme

edit-settings = Instellings

edit-components-title = Weergawekomponente

edit-components-desc = Die weergawestapel waarmee hierdie instansie geloods word.

edit-components-mc = Minecraft { $version }

edit-components-loader = Laaier: { $loader}

edit-components-last = Laas gespeel: { $date}

edit-components-never = nooit

edit-components-future = Komponentverandering vir weergawes (op- en afgradering met vooruitgang) kom in 'n latere mylpaal voor.

edit-mods-desc = Elke .jar in hierdie instansie se mods-gids; om te skakel hernoem dit op sy plek.

edit-mods-installed = Installeer ({ $count})

edit-filter-mods = Geïnstalleerde mods gefiltreer…

edit-get-more-mods-title = Blaai en installeer mods direk vanaf Modrinth

edit-get-more-mods = Kry meer mods

edit-enable = Aktiveer

edit-disable = Onaktiwiseer

edit-delete-mod = Verwyder { $name}

edit-mods-loading = Laai mods…

edit-mods-empty = Geen mods geïnstalleer — gebruik Voeg Mod by om .jar-lêers te kies, of Kry Meer Mods.

edit-add-mod = Voeg Mod by

edit-open-mods = Maak die mods-gids oop

edit-open-mods-title = Maak die instance-mods-gids oop

edit-worlds = Wêrelde

edit-worlds-title = Wêrelde

edit-worlds-desc = Enspelerswêrelde in Minecraft/bewaarstate. Rugsteune is zip-argiewe in die instance backups-gids.

worlds-installed = Wêrelde ({ $count})

worlds-launch = Speel

worlds-launch-title = Laai die spel direk in { $name}

worlds-backup = Rugsteun

worlds-backup-title = Zips { $name } in die rugsteun-gids

worlds-backup-done = Gearchiveer { $name } → { $path}

worlds-loading = Laai wêrelde…

worlds-empty = Nog geen wêrelde nie — skep een in die spel en dit verskyn hier.

worlds-backups = Rugsteun ({ $count})

worlds-backups-empty = Nog geen rugsteun nie — gebruik Backup om 'n wêreld te zip.

worlds-open-backups = Maak die rugsteun-gids oop

worlds-open-backups-title = Maak die instansie-rugsteun-lêergids oop

worlds-restore-title = Stel die wêreld binne { $name } terug in die saves-gids.

worlds-restore-confirm-title = Herstel hierdie rugsteun?

worlds-restore-confirm = Die herstel van die wêreld binne { $name } vervang die huidige wêreldgids met dieselfde naam. Die spel mag nie aan die gang wees nie.

worlds-restore-done = Het die wêreld herstel vanaf { $name}.

edit-resourcepacks = Hulpbronpakkette

edit-resourcepacks-title = Hulpbronpakkette

edit-resourcepacks-desc = Pak argiewe in minecraft/resourcepacks, nuutste eerste.

edit-shaderpacks = Skadu-pakkette

edit-shaderpacks-title = Skadu-pakkette

edit-shaderpacks-desc = Shader-argiewe in minecraft/shaderpacks, nuutste eerste.

packs-installed = Installeer ({ $count })

packs-loading = Laai pakkette…

packs-empty = Nog geen pakkette nie — laai een vanaf Modrinth af of voer 'n .zip in.

packs-browse-packs = Blaai deur hulpbronpakkette op Modrinth

packs-browse-shaders = Blaai deur Shader-pakkette op Modrinth

packs-browse-title = Soek in Modrinth na pakkette wat met hierdie opstelling versoenbaar is

packs-add = Invoer .zip…

packs-add-title = Kies pakkargargiewe om in te voer

packs-open-packs = Open vouer vir hulpbronpakkette

packs-open-packs-title = Maak die resourcepacks-gids oop

packs-open-shaders = Open die Shader-pakkette-gids

packs-open-shaders-title = Maak die shaderpacks-lêergids oop

packs-download = Aflaai

packs-download-title = Laai die geselekteerde pakket af in die pakkette-gids

packs-downloaded = Afgelaai { $name}.

packs-delete-confirm-title = Verwyder hierdie pakket?

packs-delete-confirm = Verwyder { $name } permanent uit die packs-gids.

packs-fonts-confirm-title = Hulpbronpakket bevat lettertipes

packs-fonts-confirm =
    { $name } bevat { $count } { $count ->
        [een] lettertipe-lêer
       *[ander] lettertipe-lêers
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 en nuwer kan kode uitvoer vanaf 'n kwaadwillige .ttf-lettertipe in 'n hulpbronpakket (Minecraft2Shell). Voer slegs pakkette in wat jy vertrou.

packs-fonts-confirm-action = Voer tog in

packs-fonts-cancelled = Invoer gekanselleer: { $name } bevat lettertipes en is nie gekopieer nie.

screenshots-copy-image = Kopieer beeld

screenshots-copy-path = Kopieer pad

screenshots-copied-image = Beeld gekopieer na die knipbord.

screenshots-copied-path = Pad na die knipbord gekopieer.

screenshots-open-folder = Open vouer

screenshots-copy-image-error = Skermkiekie is nog nie gelaai nie.

screenshots-preview-unavailable = Voorskou nie beskikbaar nie

logs-copy-log = Kopieer log

logs-copied-log = Log na die knipbord gekopieer.

logs-empty-content = (leë loglêer)

logs-select-hint = Kies 'n log- of foutverslag om die inhoud daarvan te besigtig.

screenshots-delete-confirm-title = Verwyder hierdie skermkiekie?

screenshots-delete-confirm = Verwyder { $name } permanent uit die skermkiekies-gids.

screenshots-deleted = Skermkiekie verwyder.

edit-screenshots-title = Skermkiekies

edit-screenshots-desc = Elke PNG in Minecraft/skermskote, nuutste eerste.

edit-screenshots-loading = Laai skermkiekies…

edit-screenshots-empty = Nog geen skermskote nie — druk F2 in die spel om een vas te lê.

edit-open-screenshots = Open die skermkiekiesgids

edit-open-screenshots-title = Maak die skermkiekiesgids oop

edit-logs-title = Houtstamme

edit-logs-desc = Loglêers in minecraft/logs, nuutste eerste. Lewende speletjie-uitsette word in die konsole-laai vertoon.

edit-logs-loading = Laai logs…

edit-logs-empty = Nog geen loglêers nie — loglêers verskyn ná die eerste opstart.

edit-open-log-title = Maak hierdie loglêer oop

edit-open-console = Oop konsole

edit-open-logs = Maak die loglêergids oop

edit-open-logs-title = Maak die loglêergids oop

edit-open-crash-reports = Ongelukverslae

edit-open-crash-reports-title = Maak die vouer vir botsingsverslae oop

edit-settings-title = Instanzinstellings

edit-settings-desc = Op-skyf-uitleg van hierdie instansie.

edit-name = Instanzienaam

edit-name-desc = Die vertoonnaam oor die rooster en die kontekspaneel; die vouer-ID bly dieselfde.

edit-game-folder = Speletjie-lêergids: { $path}

edit-mods-folder = Mods-gids: { $path}

edit-icon-title = Instanzikoon

edit-icon-desc = Kies 'n ingeslote launcher-ikoon, 'n Twemoji of 'n pasgemaakte beeld.

edit-change-icon = Verander ikoon…

edit-export-title = Uitvoer

edit-export-desc = 'n .zip-lêer behou elke lêer woordeliks. 'n .twpack is 'n 7z-pakket van mods, konfigurasies, hulpbron- en shaderpakkette — loglêers, vasloopverslae en natives word oorgeslaan.

edit-export-zip = Eksporteer .zip

edit-export-twpack = Eksporteer .twpack

edit-cleanroom-title = Waarskuwing (Gevorderde gebruikers)

edit-cleanroom-body = CleanroomMC draai 1.12.2 op moderne Java (21+). Moenie dit gebruik tensy jy verstaan hoe dit werk nie — dit is geneig tot vasloop en slegs 'n beperkte stel Forge-mods ondersteun dit.

edit-future = Herbenaming, laaierverandering en per-instansie Java-oorheersings sal in 'n latere mylpaal ingesluit word; gebruik die kontekspaneel vir groepe en kopieë.

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.

edit-assist-install = Installeer aanbevole toeganklikheidsmods

edit-assist-installing = Instel…

edit-assist-installed = Toeganklikheidsmods geïnstalleer.

## New instance wizard

wizard-type-releases = Uitgawes

wizard-type-snapshots = Oomblikopnames

wizard-type-betas = Betas

wizard-type-alphas = Alfabete

wizard-type-experiments = Eksperimente

wizard-loader-none = Geen

wizard-choose-icon = Kies 'n instansie-ikoon

wizard-change = Verandering

wizard-icon = Ikone

wizard-instance-name-version = Instanzienaam ({ $version})

wizard-instance-name = Instanzienaam

wizard-group = Groep

wizard-no-group = Geen groep

wizard-loading-versions = Laai weergawelys…

wizard-retry = Probeer weer

wizard-type-release = Vrystelling

wizard-type-snapshot = Oomblikopname

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Eksperimenteer

wizard-version = Weergawe

wizard-released = Vrygestel

wizard-type = Tipe

wizard-latest = nuutste

wizard-no-versions = Geen weergawes pas by hierdie filter nie.

wizard-search = Soek weergawes…

wizard-shown = { $count } gewys

wizard-types = Tipes

wizard-mod-loader = Modlaaier

wizard-unsupported = Hierdie modlaaier word nog nie ondersteun nie.

wizard-no-loader = Geen modlaaier is gekies nie.

wizard-horizon-note = Inheemse Rust-enjin: loods standaardwêrelde sonder Java, deur die geverifieerde bateswinkel te gebruik. Stel die Horizon-binaire pad in Instellings > Horizon-enjin in voordat jy die eerste keer begin.

wizard-cleanroom-title = Waarskuwing (Gevorderde gebruikers)

wizard-cleanroom-body = CleanroomMC gebruik 1.12.2 op moderne Java (21+). Moenie dit gebruik tensy jy verstaan hoe dit werk nie — dit is geneig tot vasloop en slegs 'n beperkte stel Forge-mods ondersteun dit.

wizard-cleanroom-version = Die skoonkamer draai slegs Minecraft 1.12.2 — kies daardie weergawe om voort te gaan.

wizard-legacy-warning = Legacy Fabric is gerig op Minecraft { $version } en ouer; nuwer weergawes moet gewone Fabric gebruik.

wizard-legacy-recommended = Minecraft { $version } is ouer as die moderne Fabric — Legacy Fabric is die aanbevole laaier daarvoor.

wizard-blind-notice = Kennisgewing oor Blindmodus: Vanilla Minecraft se ingeboude Verteller het nie 3D-wereldnavigasie en blokinspeksie nie. Ons beveel sterk aan om Fabric of Quilt met Minecraft Access te kies.

wizard-a11y-mods = Toeganklikheidsmodifikasies

wizard-a11y-installed = Installeer onmiddellik nadat die instansie geskep is.

wizard-a11y-qfapi = Afhanklikhede word via QFAPI opgelos.

wizard-loader-version = Laaierweergawe

wizard-loading-builds = Laai bouwerk op…

wizard-build-placeholder = weergawe (leeg = nuutste stabiele)

wizard-build-unavailable = Boulys nie beskikbaar nie — tik 'n weergawe in.

wizard-latest-stable = Laaste stal

wizard-unstable = (onstabiel)

wizard-help = Hulp

wizard-help-title = Open die projek README

wizard-selected = Gekose Minecraft { $version}

wizard-pick = Kies 'n weergawe om voort te gaan

wizard-create-title = Skep die instansie

wizard-creating = Skep '…

wizard-warning-icon = Instantie geskep, maar die ikoon kon nie toegepas word nie: { $error}

wizard-warning-group = Instantie geskep, maar die groep kon nie ingestel word nie: { $error}

wizard-warning-group-append = Die groep kon nie ingestel word nie: { $error}

wizard-warning-mod = Instantie geskep, maar { $mod } kon nie geïnstalleer word nie: { $error}

wizard-warning-mod-append = { $mod } kon nie geïnstalleer word nie: { $error}

wizard-platforms-aria = Voorbeeldbronne

wizard-custom = Pasgemaak

wizard-import = Invoer

wizard-import-title = Voer 'n instansie-argief in

wizard-import-filter = Instantie-argiewe

wizard-import-note = Inspekteer 'n Prism/MultiMC- of CurseForge- .zip, of 'n .mrpack/ .twpack, en kies dan die instansienaam en groep.

wizard-import-url = Argiefpad of URL

wizard-import-inspect = Inspekteer

wizard-import-inspecting = Inspekteer…

wizard-import-browse = Blaai deur…

wizard-import-source-required = Kies eers 'n argief of plak 'n URL.

wizard-import-preview-hint = Inspekteer 'n argief om sy formaat, Minecraft-weergawe en modlaaier voor te besien.

wizard-import-format-prism = Prism / MultiMC

wizard-import-format-curseforge = FlukseForge

wizard-import-format-modrinth = Modrinth

wizard-import-format-twpack = TwilightPak

wizard-import-loader-none = Vanielje

wizard-import-loader-fabric = stof

wizard-import-loader-quilt = Lapkombers

wizard-import-loader-forge = Smedery

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Legacy Stof

wizard-import-loader-cleanroom = Skoonkamer

wizard-import-loader-horizon = Horison

wizard-import-entries = { $count } lêers

wizard-import-overrides = { $count } oorskry

wizard-import-missing-title = Mods wat 'n handmatige aflaai benodig

wizard-import-missing-hint = Geen CurseForge API-sleutel is gekonfigureer nie, of die outeur blokkeer aflaaie van derde partye. Open elke projek in jou blaaier en plaas die jars in die instansie se mods-gids.

wizard-import-open-mod = Open projek { $id}

wizard-import-required = vereis

wizard-import-success = Ingevoer "{ $name}".

wizard-import-missing-status = { $count } mod(s) moet steeds met die hand afgelaai word.

wizard-import-finish = Eindig

wizard-import-install = Invoer instansie

wizard-import-installing = Invoer van…

wizard-coming-soon = Binnekort

wizard-soon = Binnekort

wizard-refresh = Verfris

wizard-refresh-versions-title = Laai die lys van Minecraft-weergawes weer in

wizard-refresh-loaders-title = Laai die modlaaier-bouwerke weer in

wizard-loader-none-label = Geen

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horison (Roes)

wizard-unsupported-short = Nie ondersteun nie

assist-minecraft-access-hint = Kern: skermleeser en 3D-ruimtelike navigasie

assist-sound-physics-hint = Opsioneel: ruimtelike akoestiek en rigtinggehoorspel

assist-echosight-hint = Rigtingklankradar en prioriteitsondertitels

assist-subtitles-hint = In-wêreld rigtinggewende onderskrifmerkers

assist-visible-sound-hint = In-wêreld blok-/entiteit klankuitligte

assist-soundsight-hint = Visuele dreunring en verbeterde onderskrifte

## Modrinth browser

modrinth-title = Blaai en laai mods af

modrinth-subtitle = Modrinth · { $instance } · MC { $version } { $loader}

modrinth-categories = Kategorieë

modrinth-sort = Sorteer

modrinth-sort-relevance = Relevansie

modrinth-sort-downloads = Meeste afgelaai

modrinth-sort-updated = Onlangs opgedateer

modrinth-sort-newest = Nuutste

modrinth-search = Soek Modrinth-mods…

browser-search-modrinth-mod = Soek Modrinth-mods…

browser-search-modrinth-resourcepack = Soek Modrinth-hulpbronpakkette…

browser-search-modrinth-shader = Soek Modrinth-skaduwees…

browser-search-curseforge-mod = Soek CurseForge-mods…

browser-search-curseforge-resourcepack = Soek CurseForge-hulpbronpakkette…

browser-search-curseforge-shader = Soek CurseForge-skaduwees…

modrinth-searching = Soek Modrinth…

modrinth-type-to-search = Tik om te soek.

modrinth-no-results = No mods for MC { $version }{ $loader } match “{ $query }”.

modrinth-installed = geïnstalleer

modrinth-queued = in die ry

modrinth-by = deur { $author } · { $downloads } aflaaie

modrinth-by-author = deur { $author}

modrinth-download-count = { $downloads } aflaaie

modrinth-unknown-author = onbekend

modrinth-select = Kies 'n mod om dit te inspekteer.

modrinth-version = Weergawe

modrinth-loading-versions = Laai weergawes…

modrinth-latest = Laatst ({ $version})

modrinth-latest-compatible = Laatstige versoenbare

modrinth-no-mods = Geen mods gekies

modrinth-selected =
    { $count } { $count ->
        [een] mod
       *[ander] mods
    } gekies

modrinth-clear = Klaar

modrinth-review = Oorsig en bevestig…

modrinth-review-title = Stel elke in die ry geplaasde mod en sy vereiste afhanklikhede vir bevestiging op.

modrinth-filters = Filters

modrinth-selected-version = Gekose weergawe

modrinth-select-for-download = Kies vir aflaai

modrinth-remove-from-queue = Verwyder uit die ry

curseforge-key-required = CurseForge-soektog benodig jou persoonlike API-sleutel.

curseforge-key-hint = Voeg dit by Instellings → API-sleutels, of installeer mods handmatig: laai die .jar in jou blaaier af, en gebruik dan Voeg by in die Mods-oortjie.

curseforge-install = Installeer

curseforge-installed = Installeer { $name}.

curseforge-imported = Ingevoer { $name } in die mods-gids.

curseforge-blocked = Geblokkeerde aflaai

curseforge-fallback-title = Handmatige aflaai benodig

curseforge-fallback-desc = { $name } is geblokkeer vir direkte verspreiding, so die launcher kan dit nie aflaai nie. Open dit in jou blaaier om af te laai, en voer dan die afgelaaide .jar in.

curseforge-open-browser = Open in blaaier

curseforge-import-jar = Invoer afgelaaide .jar…

modrinth-category-optimization = Optimalisering

modrinth-category-utility = nutsdiens

modrinth-category-library = Biblioteek

modrinth-category-worldgen = Wêreldgenerasie

modrinth-category-accessibility = Toeganklikheid

modrinth-category-technology = Tegnologie

modrinth-category-adventure = Avontuur

modrinth-category-decoration = Versiering

modrinth-category-mobs = Mobs

modrinth-category-equipment = Toerusting

modrinth-category-food = Voedsel

modrinth-category-storage = Berging

modrinth-category-transportation = Vervoer

modrinth-category-game-mechanics = Speletjiesmeganika

## Mod download review

review-title = Bevestig aflaai

review-desc = Jy gaan die volgende mods aflaai — slegs rye met 'n merk sal afgelaai word.

review-resolving = Oplossing van mods en hul afhanklikhede…

review-mod = Mod

review-version = Weergawe

review-file = Lêer

review-source = Bron

review-size = Grootte

review-required-by = vereis deur { $mods}

review-already-installed = alreeds geïnstalleer

review-selection = jou keuse

review-advisory = Oorgeslaan: { $note}

review-empty = Die tou is leeg.

review-downloading =
    Aflaai { $count } { $count ->
        [een] lêer
       *[ander] lêers
    }…

review-will-download = { $selected } van { $total } rye sal aflaai

review-back = Terug

review-confirm = Bevestig en aflaai

review-confirm-button = … aflaai

review-confirm-title = Laai elke gekontroleerde lêer (SHA-1-geverifieer) af in die mods-gids van hierdie instansie.

review-downloaded =
    Afgelaai { $count } { $count ->
        [een] mod-lêer
       *[ander] mod-lêers
    }

review-download-failed = Aflaai misluk: { $error}

## Pack install modals

install-title = Installeer Modpack

install-reading = Leespakket…

install-instance-name = Instanzienaam

install-busy = … -installasie

install-confirm = Installeer Modpack

install-title-attr = Orkestreer die pakket se aflaaie en oorskrywings in 'n nuwe instansie.

install-files = { $count } lêers

install-downloaded-title = { $downloads } afgelaai, { $overrides } oortref onttrek

install-vanilla = Vanielje

install-latest-stable = (nuutste stal)

twpack-title = Invoer .twpack

twpack-reading = Leespakket…

twpack-desc = Die pakket verskeep mods, konfigurasies, hulpbronpakkette en shader-pakkette — nooit loglêers, vasloopverslae of inheemse lêers nie. Elke argiefpad word voor uittrekking gevalideer.

twpack-import-busy = Invoer van…

twpack-import = Invoer .twpack

twpack-import-title = Valideer elke argiefpad, en onttrek dan na 'n nuwe instansie.

twpack-entries = { $count } inskrywings

## Icon picker

icons-title = Instanzikoon

icons-close = Sluit

icons-close-aria = Sluit ikoontjiekieser

icons-sources-aria = Ikona bronne

icons-tab-prism = Prism / Freesm

icons-tab-legacy = Klassiek (Freesm 32×32)

icons-tab-twemoji = Tweemoji

icons-tab-custom = Pasgemaakte beeld…

icons-choose-aria = Kies 'n instansie-ikoon

icons-custom-desc = Kies 'n PNG, JPG, SVG, WEBP of ICO vanaf die skyf. Die lêer word in die instansiegids gekopieer, sodat die instansie selfstandig bly.

icons-copying = Kopieer…

icons-choose-file = Kies lêer…

## Accent picker

accent-builtin = ingeboude

accent-preset-title = { $name } aksent

accent-preset-aria = { $name } aksentkleur

accent-custom = Pasgemaakte aksentkleur

accent-hex = Beklemtoon heksadesimaalwaarde

accent-invalid = ongeldige heksadesimaal

accent-live = lewendige voorskou

## 3D skin viewer

skin-3d-unavailable = 3D-voorskou nie beskikbaar nie

skin-outer-toggle = Skakel die hoed/baadjielaag om

skin-outer = Buitelaag: { $state}

## Servers

servers-title = Bedieners en P2P

servers-new = Nuwe bediener

servers-scanning = Skandeer bedieners…

servers-empty-title = Nog geen plaaslike bedieners nie

servers-empty-body = Skep een met die towenaar — Vanilla, Paper, Purpur, Fabric of die Rust-inheemse PumpkinMC.

server-state-running = hardloop

server-state-starting = Begin

server-state-stopping = Stop

server-state-stopped = Gestop

server-connect = Minekube Koppel

server-tunnel-active = Tonnel aktief

server-waiting-endpoint = Wag vir eindpunt…

server-offline = Nie aanlyn nie

server-copy-share = Kopieer Deel Skakel

server-start-tunnel = Begin om die tonnel te aktiveer

server-reinstall-connect = (Her)installeer die Connect-inprop

server-offline-notice = Kennisgewing vir aflynbediener: Met online-mode=false kan enigiemand met enige gebruikersnaam verbind en administrateur-UUID's vervals.

server-install-authme = Installeer AuthMeReloaded (Aanbeveel vir aflynbedieners)

server-graceful-stop = Sierlike stop

server-start = Begin

server-restart = Herbegin

server-open-folder = Open vouer

server-edit-properties = Bewerk eienskappe

server-delete = Verwyder

server-no-output = Nog geen uitset nie — begin die bediener.

server-console-running = Konsolbevel…

server-console-stopped = Begin eers die bediener.

server-props-aria = Bewerk bedienereienskappe

server-props-title = server.properties — { $id }

server-props-saved = Eienskappe gestoor — herbegin die bediener om dit toe te pas.

server-action-failed = Bedieningsopdrag het misluk

server-save-failed = Bewaring het misluk

server-authme-installed = AuthMeReloaded is geïnstalleer in plugins/.

server-connect-installed = Minekube Connect-inprop geïnstalleer in plugins/.

server-share-copied = Deeladres gekopieer — stuur dit aan jou vriende!

server-share-copy-failed = Kopieer het misluk — kies die adres handmatig.

server-delete-title = Verwyder bediener?

server-delete-message = Dit verwyder die bediener-gids en elke lêer daarin.

server-created = Bediener { $name } geskep.

server-orphaned-badge = Wees (hardloop)

server-kill-orphaned = Beëindig weeskindproses

server-connect-status-disabled = Gestremd

server-connect-instructions = Vriende sluit via die gedeelde adres aan terwyl die bediener loop — geen poortdoorstuur nie. Die adres lyk soos jounaam.connect.minekube.net.

server-connect-enable = Aktiveer Connect

server-connect-disable = Skakel af

server-connect-install = Installeer inprop

server-connect-remove = Verwyder Connect

server-connect-enabled-toast = Minekube Connect geaktiveer — die inprop word by die volgende bedieneropstart geïnstalleer.

server-connect-disabled-toast = Minekube Connect gedeaktiveer.

server-connect-removed = Minekube Connect-inprop verwyder.
# server control panel

servers-manage = Bestuur

server-tab-console = Konsole

server-tab-files = Lêers

server-tab-properties = Eienskappe

server-tab-startup = Opstart

server-tab-backups = Rugsteun

server-tab-network = Netwerk

server-metric-cpu = Sentrale verwerkingsenjin

server-metric-memory = Gedagtenis

server-metric-disk = Skyf

server-metric-uptime = Beskikbaarheid

server-metric-state = Staat

server-metric-disk-hint = Totaal grootte van die bediener-lêergids.

server-address-label = Bedieneradres

server-address-copied = Bedieneradres gekopieer.

server-copy-address = Kopieer bedieneradres

server-props-native-hint = Inheemse bedieners hou hul poort in Pumpkin.toml — hier word slegs die bediener-poort toegepas.

server-startup-preview = Beginopdrag

server-startup-memory-min = Min geheue (MiB)

server-startup-memory-max = Maximum geheue (MiB)

server-startup-port = Porthaven

server-startup-jvm-flags = Pasgemaakte JVM-vlae

server-startup-jvm-hint = Ruimte-geskei; ingevoeg voor die geheuevlae.

server-startup-java = Java-uitvoeromgewing

server-startup-java-hint = Blank kies die beste outomaties opgespoorde uitvoeringstyd vir die bedienerweergawe.

server-startup-eula = Aanvaar die EULA outomaties

server-startup-eula-hint = Skryf eula=true by die begin; off hou die aanvaarding hangende totdat jy eula.txt wysig.

server-startup-running-block = Stop die bediener voordat jy sy opstartredigeer.

server-startup-saved = Opstart bewaar — toegepas by die volgende opstart.

server-files-name = Naam

server-files-size = Grootte

server-files-modified = Gewysig

server-files-new-folder = Nuwe vouer

server-files-folder-name = Vouernaam

server-files-folder-created = Geeskep.

server-files-upload = Laai lêers op

server-files-uploaded = { $count } lêer(s) opgelaai.

server-files-archive = Argief gekies

server-files-archived = Geargiveer na { $name}

server-files-delete-selected = Verwyder gekies

server-files-delete-confirm = Verwyder { $count } geselekteerde inskrywings?

server-files-deleted = { $count } item(s) verwyder.

server-files-not-editable = Slegs teks-konfigurasies kan hier redigeer word — gebruik Open Folder vir ander lêers.

server-files-empty = Hierdie vouer is leeg.

server-files-editor-title = Teksredigeerder

server-files-unsaved = Onbewaarde veranderinge

server-files-discard = Gooi weg

server-files-saved = Lêer gestoor.

server-backups-desc = Rugsteun komprimeer die wêreld- en identiteitkonfigurasies in die bediener se rugsteunmap.

server-backups-create = Skep rugsteun

server-backups-created = Geskep

server-backups-created-toast = Rugsteun geskep.

server-backups-empty = Nog geen rugsteun nie.

server-backups-restore = Herstel rugsteun?

server-backups-restore-confirm = Restoureer { $name } oor die huidige bedienerlêers?

server-backups-restored = Rugsteun herstel — herbegin die bediener om dit toe te pas.

server-backups-delete-confirm = Verwyder { $name}?

server-network-connect-desc = Minekube Connect gee hierdie bediener 'n openbare deeladres. Aktiveer dit in die skeppingsgids.

## New server wizard

newserver-title = Nuwe bediener

newserver-aria = Nuwe bediener

newserver-step1 = Kies die bedienersoftware.

newserver-checking = Kontroleer beskikbare weergawes…

newserver-cpu = Gasheer-CPU-teiken: { $target } — inheemse boue word daaraan gekoppel ({ $label}).

newserver-step2 = Kies die weergawe vir { $software}.

newserver-fetching = Haal weergawes…

newserver-step3 = Naam, hawe en geheue.

newserver-name = Bedienernaam

newserver-name-placeholder = My bediener

newserver-port = Porthaven

newserver-memory = Geheue: { $min }–{ $max } MiB

newserver-max-below-min = Max-geheue is onder die minimum — die vlag word oorgeslaan.

newserver-step4 = Wie kan die bediener bereik?

newserver-local = Slegs plaaslik

newserver-local-desc = LAN en localhost — geen tonnel nie.

newserver-connect = Aktiveer die Minekube Connect-tunnel

newserver-connect-desc = Vriende sluit via die internet aan sonder poortdoorstuur (connect.minekube.com).

newserver-offline = Oflin-modus (aanlynmodus=valse)

newserver-offline-desc = Toelaat gekraakte/derdeparty-kliënte. TwilightMC beveel AuthMeReloaded aan vir hierdie bedieners.

newserver-offline-warning = Kennisgewing vir aflynbediener: Met online-mode=false kan enigiemand met enige gebruikersnaam aansluit en administrateur-UUID's vervals. Jy kan daarna AuthMeReloaded met een klik vanaf die bedienerkartjie installeer.

newserver-create = Skep bediener

newserver-creating = Skep '…

newserver-next-networking = Volgende: Netwerkvorming

newserver-next = Volgende

newserver-back = Terug

software-paper-note = Hoëpresterende Bukkit-bediener

software-purpur-note = Papiervurk, maksimum konfigureerbaarheid

software-vanilla-note = Amptelike Mojang-bediener

software-fabric-note = Liggewig modlaaier

software-pumpkin-note = Veeldraadse inheemse bediener

software-velocity-note = Moderne proxy (geen wêreld)

software-forge-note = Modlaaier — outo-installeerder

software-neoforge-note = Modlaaier, outomatiese installateur

software-steel-note = Inheemse bediener, outomatiese aflaai

## BareBones gate

barebones-title = BareBones-sjabloon benodig

barebones-aria = BareBones-sjabloon benodig

barebones-message = CleanroomMC vereis die BareBones Template (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) om 1.12.2 veilig te laat begin.

barebones-install = Installeer kernmods van Modrinth — geen sleutel nodig

barebones-install-note = Fugue, MixinBooter, ConfigAnytime vir 1.12.2 (forge)

barebones-import = Invoer afgelaai .zip…

barebones-import-note = CurseForge-pakket-zip (manifest.json + overrides/)

barebones-open = Open BareBones-sjabloon op CurseForge

barebones-open-note = Laai die zip daar af, en voer dit dan hierbo in.

barebones-scalar = Scalar Legacy is slegs op CurseForge beskikbaar: die eenklik-installasie dek die ander drie en die poort kom daarmee deur.

barebones-close = Sluit

barebones-launch = Lansering 1.12.2

barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy is slegs op CurseForge en is oorgeslaan — die poort word sonder dit bevredig. Voer die volledige BareBones-zip in as jy dit ook wil hê.

barebones-imported =
    Ingevoer { $name } { $version }: { $count } { $count ->
        [one] oorskryf-lêer
       *[other] oorskryf-lêers
    }.

barebones-skipped =
    { $count } { $count ->
        [een] gelysde modlêer was
       *[ander] gelysde modlêers was
    } nie afgelaai nie — voeg 'n CurseForge API-sleutel by in Instellings > API-sleutels om hulle outomaties op te haal.

barebones-import-filter = CurseForge-modpakket

barebones-import-title = Invoer 'n CurseForge-modpakket-zip

## Install prompts

install-modpack-title = Installeer Modpack

install-modpack-drop = Laat hier 'n .mrpack of .twpack val.

install-modpack-or-paste = of plak sy pad / URL hieronder

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = … -installasie

install-modpack-install = Installeer .mrpack

delete-title = Verwyder instansie

delete-body = Verwyder { $name } en al sy speletjie-lêers?

delete-move-trash = Skuif na asblik

delete-move-trash-title = Skuif die vouer na .twilight-trash langs die instansie se wortel

delete-permanently = Verwyder permanent

delete-permanently-title = Verwyder hierdie instansiegids permanent

prompt-rename-title = Herbenoem instansie

prompt-rename-message = Kies 'n nuwe vertoonnaam vir { $name}.

prompt-rename-placeholder = Instanzienaam

prompt-rename-confirm = Herbenoem

dialog-export-instance = Eksporteer instansie

dialog-export-twpack = Exporteer instansie as .twpack

dialog-export-zip = Eksporteer instansie as .zip

filter-zip-archive = Gipsargief

filter-twilight-pack = Skemerpak

filter-images = Beelde

filter-mods = Mods

edit-add-mods-title = Voeg mods by

dev-warning-banner = Nie-ondersteun / Ontwikkelaarsmodus: Ontekenede ontwikkelaar-opboues, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 en --developer-single-player word nie ondersteun nie en kan wêrelde korrupteer of spaarte korrupteer.

dev-copy-command-unredacted = Kopieer ongeredigeerde lanseringsbevel (bevat tokens)

dev-copied-command-unredacted = Onveranderde lanseringsbevel gekopieer — hou dit privaat.

dev-unredacted-warning = Hierdie opdrag bevat lewendige sessie-tokens. Kopieer dit slegs vir plaaslike foutsporing en deel dit nooit.

dev-provenance = Oorsprong

settings-dev-horizon = Horizon-ontwikkelaar vlae

settings-dev-horizon-desc = Hierdie vlae beïnvloed slegs Horizon (inheemse Rust)-lanserings en word slegs ingespuit terwyl Ontwikkelaarsmodus aangeskakel is.

settings-dev-horizon-offline = Stel HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 in (bou-van-bron / ongeteken)

settings-dev-horizon-single-player = Gaan voort --ontwikkelaar-enkel-speler

settings-dev-horizon-allow-unsigned = Magtig ongetekende of plaaslike brongeboude Horizon-binarie-lêers.

settings-dev-rss = Lanseringsproses RSS

settings-dev-cas-blobs = CAS-blobs

settings-dev-cas-size = CAS-grootte

settings-dev-last-launch = Laaste lanseringsfases

settings-dev-phase-preflight = Voorvlug

settings-dev-phase-assets = Bates

settings-dev-phase-natives = Inboorlinge

settings-dev-phase-spawn = Geboor

settings-dev-phase-total = Totaal

settings-dev-ms = { $value } ms

settings-dev-no-launch = Nog geen lansering gemeet nie.

settings-dev-history = Ontwikkelaar se lanseringsgeskiedenis

settings-dev-history-desc = Beperkte oorspronglog vir lanserings wat in Ontwikkelaar-modus gemaak is.

settings-dev-history-clear = Verwyder geskiedenis

settings-dev-history-clear-confirm = Verwyder alle opgeneemde ontwikkelaar-lanserings?

settings-dev-history-cleared = Ontwikkelaar se lanseringsgeskiedenis uitgewis.

settings-dev-history-empty = Geen ontwikkelaar-lanserings is aangeteken nie.

settings-dev-history-flags = Vlae

settings-dev-config-redacted = Sensitiewe sleutels en tokens word outomaties vervaag.

dev-mode-tap-hint = Tik { $remaining } nog meer keer om Ontwikkelaarsmodus oop te sluit.

dev-mode-disabled = Ontwikkelaarsmodus uitgeskakel.

dev-mode-active = Ontwikkelaar-modus

dev-mode-badge = Ontwikkelaar

settings-dev-master = Aktiveer app-ontwikkelaar-modus

settings-dev-master-desc = Hoofskakelaar vir diagnostiek, foutopsporingvlae en Horizon-ontwikkelaarherkoms. As dit afgeskakel word, verberg dit onmiddellik elke ontwikkelaarinstrument.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Werksruimte v{ $version}

about-host = Gasheer { $os } / { $arch}

about-updates-title = Opdaterings

about-updates-desc = Opdaterings is altyd jou keuse: TwilightMC vra nooit in die agtergrond 'n bediener af nie en installeer niks sonder jou klik nie.

about-updates-deferred = 'n Handmatige, kanaalbewuste "Opdaterings nagaan"-knoppie is op die voor-Beta-wegkaart. Tot dan gebruik die vrystellingsbladsy om etikette en kontroleopsommings na te gaan.

about-update-channel = Kanaal opdateer

about-update-check = Kontroleer vir opdaterings

about-update-checking = Gaan GitHub-vrystellings na…

about-update-current = Huidige weergawe: { $version}

about-update-latest = Laatstige nuus oor { $channel }: { $tag}

about-update-newer = 'n nuwer vrystelling is beskikbaar.

about-update-current-ok = Jy is op datum oor hierdie kanaal.

about-update-open = Maak die vrystellingsbladsy oop

about-update-notes = Vrystellingsnotas

about-update-error = Opdateringskontrole misluk: { $error}

about-update-checksums = Verifieer checksums.sha256 voordat jy enige afgelaaide opbou uitvoer.

about-channels-title = Kanaal oorsig

about-channel-stable = Stal

about-channel-stable-desc = Volledig ondersteunde vrystellings; foutregstellings beland slegs op die nuutste Stable-minor.

about-channel-star = Ster (Beta)

about-channel-star-desc = Kenmerk-volledige vriespunt vanaf die beta-tak; daar beland slegs foutregstellings en verfynings.

about-channel-bolide = Bolide (Alfa)

about-channel-bolide-desc = Vinnig-bewegende voorskou-opbou; formate en vlae kan tussen weergawes verander.

about-channel-snapshot = Oomblikopname

about-channel-snapshot-desc = Rollende opbou vanaf die hoof, vervang by elke stoot; nooit gepatch nie.

about-ecosystem-title = Ekosisteem en ondersteuning

about-link-issues = Meld 'n fout

about-link-crowdin = Crowdin-vertalings

about-link-cas = twilight-cas op crates.io

about-link-discord = Discord-gemeenskap

about-support-title = Vrywillige ondersteuning

about-support-desc = TwilightMC is gratis, sonder advertensies en sonder telemetrie: kosmetiese items word nooit verkoop nie. Ko-fi-bydraes is vrywillig en gaan na toekomstige koste vir kode-ondertekening.

about-security-title = Sekuriteit en lisensiëring

about-security-desc = Binaria is ongetekend. Verifieer aflaaie teen sha256-kontrolesomme en reproduseer dit vanaf die openbare GitHub Actions-werkvloei voordat jy dit uitvoer.

about-license-desc = Meervlaklisensiëring: nutskiste (insluitend twilight-kas) is Apache-2.0; die launcher en app-kiste is AGPL-3.0-of-later.

about-credits-desc = Krediete: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin en Twitter Twemoji (CC-BY 4.0); dankie aan cheryy_on_top en mimoji vir die toeganklikheidsinspirasie vir blindes en doofes.

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Laai Java outomaties af

settings-java-autodownload-desc = Laai 'n geverifieerde JDK/JRE van amptelike verskaffers af in die gekonfigureerde Java Runtimes-gids. Gepubliseerde kontroleopsommings word voor uittrekking geverifieer.

java-download-major = Java-weergawe

java-download-action = Laai af en installeer

java-download-working = Aflaai Java { $major }.

java-download-done = Installeer Java { $major }:{ $path}

java-download-error = Aflaai misluk: { $error}

## Launcher Home

settings-crash-title = Anonieme botsingsverslae

settings-crash-desc = Standaard uitgeskakel. Niks word in die agtergrond versamel of gestuur nie. As dit vasloop, open dit 'n voorskou van die geredigeerde verslag en jy besluit of jy dit wil kopieer, 'n probleem wil inlig of wil stuur.

settings-crash-enabled = Aktiveer voorbesigtings van vasloopverslae

settings-crash-prompt = Vra voordat jy 'n foutverslag stuur

settings-crash-endpoint = Meld eindpunt

settings-crash-endpoint-hint = Opsionele HTTPS-eindpunt wat deur die Stuur-knoppie gebruik word.

settings-crash-saved = Instellings vir botsingsverslag opgespaar.

crash-title = Ongelukverslag (geanonimiseer)

crash-warning = Gaan elke reël hieronder na. Niks word gestuur nie, tensy jy op Stuur klik.

crash-no-endpoint = Geen eindpunt gekonfigureer — kopieer die verslag of maak eerder 'n issue oop.

crash-disable = Moenie weer vra nie

crash-copy = Kopieer verslag

crash-copied = Na die knipbord gekopieer.

crash-issues = Oop kwessie-opsporer

crash-send = Stuur verslag

## Developer debug protocol

crash-sending = Stuur '…

crash-sent = Verslag gestuur.

crash-error = Stuur misluk: { $error}

crash-close = Sluit

header-back-home = Terug na tuisblad

nav-back-home-title = Terug na tuis

client-oneclient-attribution = Gemeenskaps-modpakket deur Polyfrost • Opgehaal via Modrinth

client-oneclient-attribution-polyfrost = Gemeenskaps-modpakket deur Polyfrost • Opgehaal vanaf Polyfrost CDN

client-oneclient-mc-version = Minecraft-weergawe

client-oneclient-fetching = Haal een kliëntweergawes…

client-oneclient-fetching-detail = Lees die gesigneerde katalogus van Modrinth

client-oneclient-refresh = Verfris die OneClient-katalogus

client-oneclient-empty = Geen OneClient-weergawes is tans beskikbaar nie.

client-oneclient-install = Installeer en begin

client-oneclient-installing = Instel…

client-oneclient-update = Opdatering en bekendstelling

client-oneclient-installed = Geïnstalleer { $name}

client-twilightmc-client-title = TwilightMC-kliëntmodpakket

client-twilightmc-client-desc = Amptelike vanilla+ optimalisering- en HUD-suite

client-twilightmc-client-coming-soon = Binnekort

## Accounts

settings-wallpaper = Agtergrondprent

settings-wallpaper-desc = Wys 'n agtergrond agter die lanseerder: kies 'n ingeslote toneel of gebruik jou eie beeld.

settings-wallpaper-none = Geen muurpapier

settings-wallpaper-custom = Pasgemaakte beeld

settings-wallpaper-choose-image = Kies beeld

settings-wallpaper-remove = Verwyder muurpapier

settings-wallpaper-dim = Oorlegsterkte

settings-wallpaper-blur = Vag

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Skemer

settings-wallpaper-preset-ocean = Oseaan

settings-wallpaper-preset-forest = Woud

settings-emoji-pack = Emoji-pakket

settings-emoji-pack-desc = Die kunswerk wat vir emoji regoor die launcher gebruik word. Glyfe wat ontbreek, val terug op Twemoji.

emoji-pack-twemoji = Tweemoji

emoji-pack-hint-twemoji = Twitter-kunswerk · die verstek

emoji-pack-noto = Noto-kleur-emoji

emoji-pack-hint-noto = Google-kunswerk · plat kleur

emoji-pack-fluent-3d = Vloeiende 3D

emoji-pack-hint-fluent-3d = Microsoft-kunswerk · glansende 3D

emoji-pack-fluent-color = Vloeiende kleur

emoji-pack-hint-fluent-color = Microsoft-kunswerk · plat kleur

emoji-pack-fluent-flat = Vloeiende Vlak

emoji-pack-hint-fluent-flat = Microsoft-kunswerk · minimaal plat

emoji-pack-fluent-high-contrast = Vloeiend hoë kontras

emoji-pack-hint-fluent-high-contrast = Microsoft-kunswerk · vet kontras

cas-stats-reflinks = Reflinks: { $count }

cas-stats-hardlinks = Hardskakels: { $count }

cas-stats-junctions = Knooppunte: { $count}

cas-stats-symlinks = Simskakels: { $count }

cas-stats-copies = Kopieë: { $count}

server-tab-overview = Oorsig

server-tab-analytics = Analise

server-tab-filesystem = Lêerstelsel

server-tab-snapshots = Oomblikopnames

server-tab-schedules = Skedules

server-tab-resources = Hulpbronne

server-tab-settings = Instellings

server-tab-activity = Aktiwiteit

server-overview-loader = Laaier

server-overview-software = Sagteware

server-overview-version = Weergawe

server-overview-java = Java-uitvoeromgewing

server-overview-java-auto = Outomaties opgespoor

server-overview-port = Porthaven

server-overview-disk-of = van { $total}

server-overview-recent = Laatse aktiwiteit

server-overview-no-activity = Nog geen aktiwiteit aangeteken nie.

server-analytics-desc = Lewende monsters terwyl die bediener loop; die geskiedenis word vir hierdie sessie bewaar.

server-analytics-cpu = Sentrale verwerkingsenjin

server-analytics-memory = Geheue (MiB)

server-analytics-disk = Skyf

server-analytics-uptime = Beskikbaarheid

server-analytics-samples = { $count } monsters

server-analytics-avg = gemiddeld

server-analytics-peak = piek

server-analytics-session = sessie

server-analytics-empty-title = Nog geen monsters nie

server-analytics-empty = Begin die bediener om lewendige CPU-, geheue-, skyf- en bedryfstydmonsters in te samel.

server-snapshots-desc = Liggewig `snapshots/` tydstip-snapshots (weergawe, grootte, tydstempel, nota, diff); onderskeie van `backups/`.

server-snapshots-create = Skep 'n snapshot

server-snapshots-created-toast = Oomblikopname geskep.

server-snapshots-empty = Nog geen snapshotte nie.

server-snapshots-restore = Herstel snapshot?

server-snapshots-restore-confirm = Restoureer { $name } oor die huidige bedienerlêers?

server-snapshots-restored = Snapshot herstel — herbegin die bediener om dit toe te pas.

server-snapshots-delete-confirm = Verwyder { $name}?

server-schedules-desc = Herhalende take wat die lanseerder uitvoer terwyl die bediener aan die gang is.

server-schedules-add = Voeg skedule by

server-schedules-empty = Nog geen skedules nie.

server-schedules-action = Handeling

server-schedules-command = Stuur konsoleopdrag

server-schedules-snapshot = Skep 'n snapshot

server-schedules-restart = Herbegin bediener

server-schedules-command-label = Konsolbevel

server-schedules-interval = Elke (sekondes)

server-schedules-interval-hint = Minimum 10 sekondes.

server-schedules-enabled = Geskakel

server-schedules-run-now = Hardloop nou

server-schedules-executed = Skedule uitgevoer.

server-schedules-created = Skedule bygevoeg.

server-schedules-deleted = Skedule verwyder.

server-schedules-needs-command = Voer die konsole-opdrag in om te stuur.

server-schedules-never = Nooit

server-schedules-on = Op

server-schedules-off = Af

server-schedules-toggle = Skakel hierdie skedule aan of af

server-schedules-delete-confirm = Verwyder die { $action } skedule?

server-schedules-col-action = Handeling

server-schedules-col-interval = Interval

server-schedules-col-last = Laaste rit

server-schedules-col-state = Staat

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Skedules word slegs uitgevoer terwyl die bediener aan die gang is.

server-resources-desc = Visuele bediener-konfigurasie en die geïnstalleerde inproppe/mods.

server-resources-config = Bedienerkonfigurasie

server-resources-port = Porthaven

server-resources-max-players = Max spelers

server-resources-motd = Man van die dag

server-resources-difficulty = Moeilikheid

server-resources-gamemode = Spelmodus

server-resources-online-mode = Aanlynmodus

server-resources-online-hint = Aanlynmodus verwerp nie-geauthentiseerde kliënte. Om dit uit te skakel, is AuthMeReloaded nodig.

server-resources-saved = Konfigurasie gestoor — herbegin die bediener om dit toe te pas.

server-resources-content = Inproppe en mods

server-resources-content-empty = Geen .jar-lêers is nog geïnstalleer nie.

server-resources-content-hint = Skakel 'n jar aan of af; voer werklike jars in om inhoud by te voeg.

server-resources-import = Invoer .jar

server-resources-imported = { $count } pot(te) ingevoer.

server-resources-enabled = Geskakel

server-resources-disabled = Gestremd

server-resources-folder = Gids

server-settings-identity = Bedieneridentiteit

server-settings-name = Bedienernaam

server-settings-name-hint = Herbenaming skuif die bediener vouer — stop eers die bediener.

server-settings-rename = Herbenoem

server-settings-renamed = Bediener hernoem.

server-settings-maintenance = onderhoud

server-settings-auto-eula = Aanvaar die EULA outomaties

server-settings-auto-eula-hint = Skryf eula=true by elke begin.

server-settings-orphan-none = Geen weeskindersproses nie.

server-settings-orphan-clean = Maak die weeskind skoon

server-settings-danger = Gevaarsone

server-settings-delete-hint = Verwyder die bediener-gids en elke lêer daarin.

server-activity-desc = Volgehoue ouditlog van launcher-aksies vir hierdie bediener (laaste 200 inskrywings).

server-activity-empty = Nog geen aktiwiteit aangeteken nie.

server-activity-col-time = Tyd

server-activity-col-event = Geleentheid

server-activity-col-detail = Detail

server-activity-refresh = Verfris

server-activity-started = Bediener het begin

server-activity-stopped = Bediener gestop

server-activity-killed = Bediener is doodgemaak

server-activity-orphan_cleaned = Wees skoongemaak

server-activity-command = Bevel gestuur

server-activity-snapshot_created = Oomblikskoot geskep

server-activity-snapshot_restored = Oomblikopname herstel

server-activity-file_modified = Lêer gewysig

server-activity-file_uploaded = Lêer opgelaai

server-activity-schedule_executed = Skedule uitgevoer

server-activity-schedule_failed = Skedule misluk

server-activity-renamed = Bediener hernoem

server-activity-eula = EULA-instelling verander

about-link-tangled = Verwarde spieël (lees-alleen)

about-credits-emoji = Emoji-kunswerk: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) en Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Laai Java outomaties af...

java-download-vendor = Verskaffer

java-download-image-type = Pakket tipe

nav-home = Tuis

page-home-title = Tuis

page-home-subtitle = Jou biblioteek op 'n oogopslag

home-eyebrow = TwilightMC-lansering

home-welcome = Welkom terug, { $name}

home-welcome-guest = Welkom by TwilightMC

home-resume-hint = Jou laaste sessie: { $name}

home-resume-empty = Kies 'n instansie om mee te begin speel.

home-resume-title = Laai die mees onlangs gespeelde instansie op

home-resume = Hervat laaste gespeel

home-recent = Spring weer in

home-open-library = Oop biblioteek

home-play = Speel

home-open = Oop

home-open-title = Maak die instansie-lêergids oop

home-never-played = Het nog nooit gespeel nie

home-playtime-minutes = { $count } minute gespeel

home-playtime-hours = { $count } het gespeel

home-no-recent = Nog geen onlangs gespeelde instansies nie. Voeg een uit die biblioteek by om te begin.

home-discover = Ontdek op Modrinth

home-discover-desc = Trendende gemeenskapsprojekte, op aanvraag opgeroep. Geen advertensies, geen borge.

home-filter-mods = Mods

home-filter-modpacks = Modpakkette

home-discover-loading = Laai projekte…

home-discover-offline = Nie aanlyn nie — Modrinth kon nie bereik word nie.

home-discover-empty = Niks is tans gewild nie.

home-retry = Probeer weer

home-install = Installeer

home-installed = Geïnstalleer { $name}

home-need-instance = Skep eers 'n instansie, installeer dan mods vanaf Home.

home-view-project = Kyk

home-system = Stelsel-oomblikskoot

home-servers-card = Bedieners en P2P

home-servers-card-desc = Bestuur jou bedieners en gelykwaardige verbindings

home-cas-card = CAS ruimte bespaar

home-cas-card-desc = { $size } in die gedeelde skakelwinkel

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Foutopsporingsprotokol

settings-dev-debug-protocol-warning = Ontwikkelaarsmodus slegs. Hierdie eindpunte maak plaaslike launcher-toestand bloot — koppel dit aan localhost en vereis 'n API-sleutel voordat jy dit iewers blootstel.

settings-dev-debug-http-plain-warning = Gewone HTTP: verkeer is nie versleuteld nie.

settings-dev-debug-no-auth-warning = Geen API-sleutel is ingestel nie: elke plaaslike oproeper word vertrou.

settings-dev-debug-http-enabled = Aktiveer HTTP-foutopsporings-eindpunt

settings-dev-debug-protocol-port = Porthaven

settings-dev-debug-http-tls = Gebruik TLS

settings-dev-debug-http-bind = Gebind aan 127.0.0.1 standaard.

settings-dev-debug-mcp-enabled = Aktiveer MCP-eindpunt

settings-dev-debug-mcp-port = MCP-poort

settings-dev-debug-mcp-bind = Gebind aan 127.0.0.1 standaard.

settings-dev-debug-require-key = Vereis API-sleutel

settings-dev-debug-no-key = Geen sleutel gegenereer nie

settings-dev-debug-generate-key = Génereer sleutel

settings-dev-debug-clear-key = Klaar

settings-dev-debug-copy-key = Kopieer

settings-dev-debug-cert = Sertifikaat

settings-dev-debug-cert-pending = nog nie gegenereer nie

settings-dev-debug-copy-cert = Kopieer pad

settings-dev-debug-scopes = Lees omvang

settings-dev-debug-copy-mcp = Kopieer MCP-konfigurasie

settings-dev-debug-protocol-refresh = Verfris

settings-dev-debug-protocol-export = Eksporteer spoor

settings-dev-debug-skill-path = Foutopsporingvaardigheid

settings-dev-debug-protocol-empty = Nog geen foutopsporingsgebeurtenisse vasgevang nie.

settings-dev-debug-key-generated = API-sleutel gegenereer.

settings-dev-debug-copied = Na die knipbord gekopieer.

## Packs

packs-delete-title = Verwyder { $name}

wizard-modrinth-packs = Modrinth Modpakkette

wizard-modrinth-search = Soek Modrinth modpakkette…

wizard-technic-packs = Tegniese Modpakkette

wizard-technic-search = Soek Technic modpakkette…

wizard-atlauncher-packs = ATLauncher Modpakkette

wizard-atlauncher-search = Soek ATLauncher-modpakkette…

wizard-atlauncher-loading = Laai ATLauncher-modpakkette…

wizard-atlauncher-empty = Geen ATLauncher-modpakkette pas by hierdie soektog nie.

wizard-atlauncher-mc = Minecraft { $version }

wizard-ftb-title = Voer die Beest

wizard-ftb-import-only = FTB-pakkette is slegs vir invoer. Laai die pakket af met die FTB-app of vanaf feed-the-beast.com, en voer dan die argief hier in. TwilightMC gebruik nie 'n FTB API-sleutel nie.

wizard-ftb-import-action = Voer 'n FTB-pakket in

wizard-pack-version = Weergawe

wizard-pack-install = Installeer

wizard-pack-installing = … -installasie

settings-services-pastebin = Pastebin-diens

settings-services-pastebin-desc = Opsionele log-/crash-oplaai en deel. Tipe, basis-URL en token word gestoor; 'n leë basis-URL gebruik die diens se verstekwaarde.

settings-pastebin-type = Plak diens tipe

settings-pastebin-base-url = Basislink

settings-pastebin-token = API-token

settings-pastebin-token-placeholder = Opsioneel

settings-services-servers = Diensbedieners

settings-metadata-server = Metagegewensbediener

settings-metadata-server-desc = Pasgemaakte Meta v1-basis-URL; leeg = standaard Mojang/Prism/Freesm-failoverketting.

settings-assets-server = Batesbediener

settings-fml-libraries-server = Legacy FML-biblioteke-bediener

settings-fml-libraries-server-desc = Pasgemaakte Legacy Forge/FML-biblioteekbasis-URL (Minecraft 1.5.2 en vroeër); leeg = standaard.

settings-user-agent = Gebruikeragent

settings-use-default = Gebruik verstek

settings-services-api-keys = API-sleutels

settings-msa-client-id = Microsoft-verifikasie (MSA-kliënt-ID)

settings-msa-client-id-desc = Pasgemaakte oorskrywing; leeg = ingeboude verstekwaarde.

settings-modrinth-token = Modrinth (Modrinth-token)

settings-modrinth-token-placeholder = Opsionele persoonlike token

settings-modrinth-token-desc = Opsionele persoonlike token aangeheg via Magtiging wanneer dit gekonfigureer is; leeg = sonder sleutel. Word nooit weer gewys nadat dit gestoor is nie.

settings-technic-key = Tegnies (Tegniese API / Platformsleutel)

settings-technic-api-base = Technic API-basis-URL

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus-URL

settings-services-saved = Dienste gestoor.

wizard-curseforge-packs = CurseForge-modpakkette

wizard-curseforge-search = Soek CurseForge-modpakkette…

wizard-curseforge-keyless = CurseForge benodig 'n API-sleutel en 'n geaktiveerde integrasie. Konfigureer dit in Instellings -> Dienste -> API-sleutels -> CurseForge.

wizard-curseforge-manual-fallback = Maak in 'n blaaier oop om handmatig af te laai.

worlds-browse-curseforge = Blaai deur CurseForge-wêrelde

worlds-curseforge-title = CurseForge-wêrelde

worlds-curseforge-notice = CurseForge-wêrelde benodig CurseForge-ondersteuning en 'n API-sleutel. As 'n wêreld vir verspreiding geblokkeer is, maak dit in jou blaaier oop en voer dit handmatig in.

worlds-curseforge-install = Installeer

worlds-curseforge-blocked = Geblokkeer vir verspreiding

worlds-curseforge-installed = CurseForge-wêreld geïnstalleer.

settings-pastebin-type-custom = Pasgemaak

platform-custom = Pasgemaak

platform-import = Invoer

platform-atlauncher = ATLauncher

platform-curseforge = FlukeForge

platform-ftb = FTB

platform-modrinth = Modrinth

platform-technic = Tegnies

loader-none = Geen

loader-neoforge = NeoForge

loader-forge = Smedery

loader-fabric = stof

loader-quilt = Lapkombers

loader-ornithe = Voël

loader-liteloader = LiteLoader

loader-cleanroom = Skoonkamer

loader-legacy-fabric = Legacy Stof

loader-horizon = Horison (Roes)

browse-search-worlds-curseforge = Soek CurseForge-wêrelde.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Slegs aflaaibaar

browse-worlds-no-downloadable = Geen aflaaibare wêrelde pas by hierdie filter nie.

browse-worlds-searching = Soek op CurseForge.

browse-worlds-files-loading = Laai wêreldlêers.

browse-worlds-select = Kies 'n wêreld om dit te ondersoek.

browse-worlds-files-empty = Geen lêers gelys vir hierdie wêreld nie.

browse-worlds-file-version = Wêreldlêer

browse-worlds-download-install = Laai en installeer wêreld

browse-worlds-installing = Installeer wêreld.

browse-worlds-blocked-fallback = Hierdie wêreld is geblokkeer vir verspreiding. Open sy CurseForge-bladsy in jou blaaier om dit handmatig af te laai.

browse-worlds-open-page = Open CurseForge-bladsy

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Geblokkeer vir verspreiding

download-stage-downloading = Aflaai

download-stage-installing = Installeer

download-stage-resolving = Oplossing

download-stage-extracting = Onttrekking

edit-components-loader-version = Laaierweergawe: { $version}

edit-components-loader-latest = nuutste skuur

edit-loader-title = Verander modlaaier

edit-loader-desc = Aktualiseer die metadata van hierdie instansie. Laaierartefakte word by die begin afgelaai; geen lêers word nou gekopieer nie.

edit-loader-horizon-note = Horizon is 'n inheemse Rust-enjin en kan hiervandaan nie geskakel word nie.

edit-select-loader = Modlaaier

edit-loader-version = Laaierweergawe (leeg = nuutste stabiele)

edit-loader-save = Pas laaier toe

edit-loader-saving = Toepassing.

edit-loader-saved = Modlaaier is opgedateer.

edit-vanilla-title = Geen modlaaier geïnstalleer nie

edit-vanilla-desc = Vanilla- en Horizon-instansies kan nie mods laat loop nie. Installeer Fabric, Quilt, Forge, NeoForge of 'n ander ondersteunde loader in Version Components, en kom dan terug om mods by te voeg.

edit-vanilla-install = Installeer 'n modlaaier

edit-download-mods-vanilla = Installeer 'n mod-laaier voordat jy mods aflaai.

edit-show-incompatible = Wys onverenigbaar

edit-sort-enabled = Geskakel

edit-sort-name = Naam

edit-sort-version = Weergawe

edit-sort-size = Grootte

edit-sort-modified = Gewysig

edit-mods-no-match = Geen geïnstalleerde mods pas by hierdie filter nie.

edit-mod-actions = Handelinge

edit-mod-details = Modbesonderhede

edit-mod-enabled = Gevestig

edit-mod-disabled = Gestremd

edit-mod-description-empty = Hierdie mod se metadata bevat geen beskrywing nie.

edit-mod-mc-version = Minekruft

edit-mod-filename = Lêer

edit-mod-incompatible-badge = Onverenigbaar

edit-mod-incompatible-version = Hierdie mod is nie gebou vir Minecraft { $version } nie.

edit-select-mod-hint = Kies 'n mod om sy metadata te besigtig en om dit in te skakel, uit te skakel of te verwyder.

edit-view-configs = Beskou konfigurasies

edit-view-configs-title = Maak die instansie-konfigurasie-lêergids oop

mod-show-incompatible = Wys onverenigbaar

mod-incompatible = Onverenigbaar

mod-incompatible-title = Onverenigbare weergawe

mod-incompatible-confirm = Hierdie weergawe stem nie ooreen met die instansie se Minecraft-weergawe of laaier nie. Installeer dit tog?

mod-install-anyway = Installeer tog
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Sommige mods kon nie outomaties afgelaai word nie.

curse-blocked-explain = Hierdie CurseForge-mods is geblokkeer vir derdeparty-verspreiding of kon nie opgelos word nie. Laai hulle in jou blaaier af, dan installeer TwilightMC ooreenstemmende .jar-lêers outomaties in minecraft/mods.

curse-blocked-mod-name = Mod

curse-blocked-open = Oop

curse-blocked-open-all = Open almal

curse-blocked-downloads-watcher = Hou jou Downloads-gids dop vir ooreenstemmende .jar-lêers

curse-blocked-watching = Kyk na aflaaie

curse-blocked-installed = Geïnstalleer

curse-blocked-still-missing = Nog steeds vermis

curse-blocked-exact-url = Presiese aflaaipad
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Sekuriteitsdata deur Modgrade

modgrade-view-page = Kyk op Modgrade

modgrade-confirmed-malware = Bevestigde wanware

modgrade-warning = Sekuriteitswaarskuwing

modgrade-blocked-download = Aflaai geblokkeer: malware op hierdie platform bevestig

modgrade-not-checked = Nie gekontroleer nie

modgrade-offline = Ofline: gebruik van gekacheerde sekuriteitsdata

modgrade-feed-enabled = Modgrade wanware-voer (aflyn, geen telemetrie)

modgrade-live-lookup-enabled = Modgrade lewendige projekopsoek (opt-in)

modgrade-settings-section = Modgrade Sekuriteit

settings-instances-source = Instantie-gidsbron

settings-instances-source-twilightmc = TwilightMC-gids

settings-instances-source-prism = Prism / MultiMC-gids

settings-instances-source-freesm = Freesm-gids

settings-instances-source-auto = Outomaties (voorkeur Prism/Freesm)

dialog-export-mrpack = Eksporteer Modrinth-pakket

filter-mrpack = Modrinth-pak (.mrpack)

edit-export-mrpack = Eksporteer .mrpack

settings-unlocked-secrets = Ontsluit geheimenisse

settings-unlocked-secrets-desc = Geheime temas wat jy ontdek het.

settings-secret-theme = Geheime tema

easter-egg-unlocked = Geheime tema ontsluit: { $name}

badapple-title = Slegte appel!!

badapple-play = Speel

badapple-pause = Pouse

badapple-reset = Herset

badapple-close = Sluit

badapple-canvas-label = Slegte appel-silhoeëtanimasie

badapple-note = 'n monokromatiese silhoeët-huldeblyk. Geen klank is ingesluit nie.

theme-preset-christmas-dark = Kersdonker

theme-preset-christmas-light = Kerslig

settings-seasonal-theme = Seisoenale tema (Outomatiese Kersfees in Desember)

settings-seasonal-theme-desc = Skakel outomaties gedurende Desember oor na Kersdonker of Kerslig.

settings-seasonal-enabled = Seisoenale tema geaktiveer.

settings-seasonal-disabled = Seisoenale tema gedeaktiveer.

settings-december-banner = Dit is Desember — probeer Kersdonker / Kerslig?

settings-december-apply = Pas 'n Kers-tema toe

settings-december-dismiss = Verwerp
# Version Components (Prism-style component stack)

vc-loading = Laai komponente.

vc-filter-placeholder = Filtreer komponente.

vc-col-name = Naam

vc-col-version = Weergawe

vc-col-type = Tipe

vc-kind-minecraft = Minekruft

vc-kind-loader = Modlaaier

vc-kind-intermediary = Tussenpartymappings

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Pot-modifikasie

vc-kind-custom = Pasgemaak

vc-badge-custom = Pasgemaak

vc-badge-disabled = Gestremd

vc-toggle-enabled = Skakelaar aangeskakel

vc-saved = Komponent gestoor.

vc-removed = Komponent verwyder.

vc-customized = Komponent in 'n plaaslike patch aangepas.

vc-reverted = Plaaslike patch teruggedraai.

vc-version-changed = Weergawe ingestel op { $version}.

vc-patch-saved = Lap opgespaar.

vc-added = Komponent bygevoeg.

vc-jarmod-added = Jar-mod bygevoeg.

vc-install-loader = Installeer laaier...

vc-change-version = Verander weergawe...

vc-move-up = Gaan op

vc-move-down = Skuiwe af

vc-remove = Verwyder

vc-customize = Pas aan

vc-revert = Keer terug

vc-edit-json = Bewerk JSON...

vc-add-empty = Voeg leeg by...

vc-add-jarmod = Voeg by Minecraft.jar...

vc-download-all = Laai alles af

vc-reload = Laai weer in

vc-apply = Pas toe

vc-add = Voeg by

vc-loader-installed = Laaier geïnstalleer.

vc-loader-note = Ooreenstemmende tussengangerskaarte en LWJGL word outomaties bygevoeg wanneer dit nodig is.

vc-mapping-version = Tussenvorm (leeg = ooreenstem met Minecraft)

vc-mapping-version-hint = pas Minecraft aan

vc-change-version-title = Verander weergawe: { $name}

vc-version-search = Soek weergawes.

vc-version-manual = Of voer 'n weergawe handmatig in.

vc-no-versions = Geen weergawes gevind nie.

vc-type-release = Vrystelling

vc-type-snapshot = Oomblikopname

vc-type-old-beta = Ou Beta

vc-type-old-alpha = Ou Alfa

vc-recommended = aanbeveel

vc-detail-kind = Vriendelik

vc-detail-local-patch = Plaaslike pleister

vc-detail-requires = Vereis

vc-edit-json-hint = Bewerk die plaaslike patches/<uid>.json-oorskrywing. UID kan nie verander word nie.

vc-empty-name = Komponentnaam

vc-download-all-done = Gehou­wel { $count } komponente.

vc-detail-provenance = Oorsprong

vc-provenance-upstream = Opwaartse Meta

vc-detail-conflicts = Konflikte

common-copied = Gekopieer

server-copy-failed = Kon nie kopieer nie

server-state-crashed = Gestort

server-section-minecraft = Minekruft

server-tab-software = Sagteware

server-tab-plugins = Inproppe

server-address = Bedieneradres

server-backups-open = Oop

server-snapshots-note = Nota

server-snapshots-meta = Weergawe / lêers

server-snapshots-created = Oomblikopname geskep.

server-software-desc = Skakel oor, gradeer op, gradeer af of installeer bedienersoftware en die Minecraft-weergawe op die plek weer. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` en `eula.txt` word behou.

server-software-current = huidige

server-software-label = Bedienersoftware

server-software-version = Minecraft-weergawe

server-software-loader-version = Laaierweergawe (opsioneel)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` word behou; die verouderde artefak word weer opgelos.

server-software-blocked-running = Stop die bediener voordat jy die sagteware verander.

server-software-applying = Toepassing.

server-software-apply = Pas sagteware toe

server-software-updated = Bedienersoftware is opgedateer.

server-plugins-desc = Bestuur `.jar`-lêers in `plugins/` (Paper/Purpur/Velocity) of `mods/` (Fabric/Forge/NeoForge); aktiveer/deaktiveer (` .jar.disabled `), oplaai, verwyder en installeer met een klik vanaf Modrinth. Modgrade-veiligheid gekontroleer.

server-plugins-add-local = Laai .jar op

server-plugins-empty = Geen inproppe/mods geïnstalleer nie.

server-plugins-added = Inprop bygevoeg.

server-plugins-installed = Inprop geïnstalleer.

server-plugins-delete-confirm = Verwyder { $name}?

server-plugins-enable = Aktiveer

server-plugins-disable = Onaktiwiseer

server-plugins-search-placeholder = Soek Modrinth-inproppe / mods...

server-plugins-no-results = Geen resultate.

server-plugins-install = Installeer

server-stop = Stop

security-passed = Veilig / Geslaag

security-warning = Waarskuwing

security-confirmed-malware = Bevestigde wanware

security-unverified = Onbevestig / Verwyder

security-not-checked = Nie gekontroleer nie

security-scan-safety = Skandeer Veiligheid

security-scan-plugins-safety = Skandeer inproppe vir veiligheid

security-scanning = Skandering.

security-scanned = Veiligheidskandering voltooi.

security-scan-failed = Skandering het misluk.

security-attribution = Sekuriteitsdata deur Modgrade.

security-section = Sekuriteit en wanware-skandering

security-offline-note = Die aflyn-malware.json-feed gebruik geen telemetrie per mod nie; die lewendige opsoek vra slegs openbare Modrinth/CurseForge-ID's of gekose lêer-hashes wanneer dit geaktiveer word.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Oflin-malware-feed (malware.json, ETag)

modrinth-hash-check-enabled = Modrinth-hashverifikasie (weergawe-lêer SHA-1)

security-block-malware = Bevestigde malware kan nie afgelaai word nie.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java en geheue

inst-settings-tab-window = Venster en konsole

inst-settings-tab-env = Omgewing en opdragte

inst-settings-tab-notes = Aantekeninge

inst-settings-override = Oorskry wêreldwye instellings

inst-settings-reset = Stel terug na wêreldwye verstekwaardes

inst-settings-save = Bewaar instellings

inst-settings-saved = Instellingsinstellings opgespaar.

inst-settings-reset-done = Instanziële oorskrywings word teruggestel na wêreldwye verstekwaardes.

inst-settings-loading = Laai instansie-instellings...

inst-settings-save-failed = Konn nie instansie-instellings stoor nie.

inst-settings-using-global = Gebruik wêreldwye lanseerderinstellings.

inst-settings-java-title = Java-installasie

inst-settings-java-select = Java-uitvoeromgewing ontdek

inst-settings-java-auto = Outomatiese opsporing / Globale verstekwaarde

inst-settings-java-path = Pasgemaakte Java-uitvoerbaar

inst-settings-java-path-placeholder = Pad na javaw / Java-uitvoerbaar

inst-settings-java-browse = Deurblaai...

inst-settings-java-skip-compat = Slaan Java-verenigbaarheidstoets oor

inst-settings-memory-title = Geheue en vullisversamelaar

inst-settings-memory-min = Minimum geheue (MiB)

inst-settings-memory-max = Maximum geheue (MiB)

inst-settings-gc-preset = GC-voorsetting

inst-settings-gc-default = Standaard

inst-settings-gc-auto = Outomaties

inst-settings-gc-zgc = Generasie ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikar se G1GC

inst-settings-gc-custom = Pasgemaak

inst-settings-jvm-args-title = Bykomende JVM-argumente

inst-settings-jvm-mode = Argumenttoepassing

inst-settings-jvm-mode-replace = Vervang wêreldwye JVM-argumente

inst-settings-jvm-mode-append = Voeg by die wêreldwye JVM-argumente

inst-settings-jvm-args-placeholder = bv. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Speletjie-venster

inst-settings-window-maximized = Begin gemaksimeer / volskerm

inst-settings-window-width = Vensterbreedte (px)

inst-settings-window-height = Vensterhoogte (px)

inst-settings-console-title = Konsole en rekening

inst-settings-console-inherit = Fout: Die globale veranderlike 'global' is nie gedefinieer nie.

inst-settings-console-yes = Ja

inst-settings-console-no = Nee

inst-settings-show-console = Wys die konsole terwyl dit loop

inst-settings-auto-close-console = Sluit die konsole outomaties wanneer die spel netjies uitgaan

inst-settings-account-label = Voorkeurrekening

inst-settings-account-global = Gebruik aktiewe wêreldwye rekening

inst-settings-env-title = Omgewingsveranderlikes

inst-settings-env-desc = Pasgemaakte omgewingsveranderlikes wat aan die Minecraft-kindproses oorgedra word.

inst-settings-env-key = Variabelname

inst-settings-env-value = Waarde

inst-settings-env-add = Voeg veranderlike by

inst-settings-env-empty = Geen omgewingsveranderlikes per instansie gedefinieer nie.

inst-settings-commands-title = Lanseringbevele en haakpunte

inst-settings-commands-warning = Sekuriteitsnota: Wrapper-, pre-lancering- en post-uitgang-opdragte word direk met jou plaaslike gebruikersvoorregte uitgevoer. Voer slegs opdragte in wat jy vertrou.

inst-settings-wrapper-cmd = Omwikkelingsopdrag

inst-settings-wrapper-placeholder = bv. gamemoderun of mangohud --dlsym

inst-settings-prelaunch-cmd = Voorlanceringbevel

inst-settings-prelaunch-placeholder = Word uitgevoer voordat Minecraft begin (nie-nul-uitgang kanselleer die opstart)

inst-settings-postexit-cmd = Bevel ná uittrede

inst-settings-postexit-placeholder = Hardloop ná Minecraft uitgaan

inst-settings-commands-vars-hint = Beskikbare veranderlikes: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR $INST_JAVA

inst-settings-notes-title = Instantie-notas

inst-settings-notes-desc = Persoonlike aantekeninge, modpak-herinnerings of bedieneradresse vir hierdie instansie.

inst-settings-notes-placeholder = Neem notas vir hierdie geval...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Optimaliseer en dedupliseer outomaties na installasies

cas-auto-deduplicate-desc = Voer nie-blokkerende agtergrond-deduplisering van mods/, resourcepacks/ en shaderpacks/ in die globale CAS-stoor uit wanneer nulkopie-skakeling geaktiveer is.

security-partly-checked = Deels nagegaan

security-modgrade-lookup = Modgrade-opsoek

security-modgrade-lookup-title = Voer Modgrade-projek-opsoek-API-kontrole uit

security-modgrade-looking-up = Opkyk...

security-modgrade-lookup-done = Modgrade lookup complete ({ $count } item(s) checked).

security-modgrade-lookup-failed = Modgrade-opsoek het misluk.

security-modgrade-view-page = Kyk op Modgrade
