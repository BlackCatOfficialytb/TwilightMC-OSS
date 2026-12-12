# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Zrušit

common-save = Uložit

common-close = Zavřít

common-open = Otevřít

common-reset = Reset

common-restore = Obnovit

common-delete = Vymazat

common-clear = Vyčistit

common-copy = Kopírovat

common-rename = Přejmenovat

common-back = Zpět

common-next = Další

common-add = Přidat

common-retry = Opakovat

common-refresh = Aktualizovat

common-loading = Načítání…

common-unknown = neznámé

common-none = žádný

common-on = dne

common-off = vypnuto

common-active = Aktivní

common-default = výchozí

common-custom = vlastní

common-ok = OK

backend-unavailable = Tauri backend není v tomto náhledu k dispozici.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Upozornění

alert-cancel = Zrušit

alert-ok = OK

toast-dismiss = Kliknutím zavřete

toast-region-label = Oznámení

toast-logs-copied = Protokoly zkopírovány do schránky.

toast-copy-failed = Kopírování selhalo: { $error}

toast-launch-failed = Spuštění selhalo: { $error}

toast-renamed = Přejmenováno na { $name}.

toast-rename-failed = Přejmenování selhalo: { $error}

toast-exported-twpack = Exportováno { $name } jako .twpack.

toast-export-failed = Export selhal: { $error}

toast-shortcut-created = Zástupce vytvořen: { $path}

toast-shortcut-failed = Zástupce selhal: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Instance

nav-servers = Servery & P2P

nav-downloads = Stahování

nav-settings = Nastavení

nav-accounts = Účty

nav-add-instance = Přidat instanci

nav-manage-accounts = Správa účtů

nav-manage-signin = spravovat & přihlásit se

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Sbalit postranní panel

nav-back-instances-title = Zpět do knihovny instancí

mode-launcher = Spouštěč

mode-client = Zákazník

status-ready = Připraveno

status-launching = Běží { $name }…

status-launching-server = Běží { $name } → { $server }…

status-launching-world = Běží { $name } → world "{ $world }"…

status-launch-failed = Spuštění se nezdařilo

status-modpack-installed = Modpack nainstalován.

status-instance-trash = Instance se přesunula do koše.

status-instance-deleted = Instance smazána.

status-moved-group = Přesunuto { $name } do { $group}.

status-ungrouped = { $name } není seskupen.

status-copied = Zkopírováno { $name}.

status-copy-failed = Kopírování selhalo: { $error}

status-renamed = Přejmenováno { $name } na { $newName}.

status-exported = Exportováno do { $path}.

status-packing = Balení s číslem 7z…

status-shortcut-created = Zástupce vytvořen: { $path}

status-instance-created = Instance { $name } vytvořena.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Výběr souborů není v tomto sestavení dostupný.

status-java-saved = Nastavení Java uloženo.

status-folders-updated = Složky byly aktualizovány.

status-staging-cleaned = Probíhající čištění

page-instances-title = Instance

page-instances-subtitle = Vaše knihovna — otevřete průvodce nebo spusťte balíček.

page-servers-title = Servery & P2P

page-servers-subtitle = Vytvořte a spusťte místní servery pomocí Minekube Connect tunel.

page-downloads-title = Stahování

page-downloads-subtitle = Přímé stahování půdy v kilometrech později.

header-back-instances = Zpět na instance

action-add-instance = Přidat instanci

action-instance-folder = Složka instance

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Nastavení

filter-instances = Filtrovat instance…

console-title = Panel konzoly (protokoly v reálném čase)

console-running = běží

console-clear = Vyčistit

console-copy = Kopírovat

console-kill = Ukončit

console-hide = Skrýt

console-collapse = Sbalit konzoli

console-expand = Rozbalit konzoli

console-collapse-short = Sbalit

console-kill-title = Ukončit proces hry

console-empty = Výstup hry se objeví zde, jakmile spustíte.

console-kill-requested = zabít vyžádáno

console-exit-code = Spouštěč zjistil, že proces skončil s výstupním kódem { $code }, nebo 0x{ $hex}.

## Instance grid and card

grid-aria = Instance

grid-no-match = Žádné instance neodpovídají "{ $query}".

grid-empty-title = Zatím žádné instance

grid-empty-body = Vytvořte jeden ze seznamu verzí, nebo napište do průvodce .mrpack / .twppack.

grid-add = Přidat instanci

instance-never-played = Nikdy nehraje

instance-menu = Menu

instance-play = Hrát

instance-edit = Upravit Instance

instance-open-folder = Otevřít složku

instance-view-logs = Zobrazit logy

instance-delete = Vymazat

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, naposledy hrál na { $date }, celkem hráno na { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } nainstalováno

instance-name = Název instance

## Instance context panel

ctx-aria = Detaily vybrané instance

ctx-close-title = Zavřít panel (Esc)

ctx-close-aria = Vymazat výběr a zavřít panel instance

ctx-change-icon-title = Změnit ikonu instance

ctx-change-icon-aria = Změnit ikonu pro tuto instanci

ctx-rename-title = Přejmenovat instanci

ctx-rename-aria = Přejmenovat instanci

ctx-group = Skupina

ctx-launch-title = Spustit { $name}

ctx-launch-running = Hra je již spuštěna

ctx-kill-title = Zastavit spuštěnou hru

ctx-change-group-title = Přesunout tuto instanci do jiné skupiny

ctx-group-none = Žádná skupina

ctx-new-group = Nová skupina…

ctx-add-group = Přidat

ctx-folder-title = Otevře složku instance

ctx-folder-unknown = Neznámé úložiště

ctx-export-zip-title = Exportovat tuto instanci jako .zip

ctx-export-twpack-title = Exportovat tuto instanci jako komprimovaný .twpack (7z)

ctx-copy-title = Klonovat tuto instanci

ctx-shortcut-title = Vytvořit zástupce na ploše který spustí tuto instanci

action-launch = Spustit

action-kill = Ukončit

action-edit = Upravit

action-change-group = Změnit skupinu

action-folder = Složka

action-export = Exportovat

action-export-twpack = Export .twpack

action-copy = Kopírovat

action-delete = Vymazat

action-shortcut = Vytvořit zástupce

action-rename = Přejmenovat

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } hodina
       *[other] { $hours } hodin
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } minuta
       *[other] { $minutes } minut
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } second
       *[other] { $seconds } sekund
    }

## Client mode

client-no-account = Nebyl vybrán žádný účet

client-no-account-body = Vyberte si nebo vytvořte účet, abyste zde viděli svou postavu.

client-open-accounts = Založit správce účtu

client-skin-title = Prohodit PNG vzhledu

client-cape-title = Prohodit PNG kapsle

client-reset-title = Zpět na výchozí vzhled

client-skin = Skin…

client-cape = Kopie…

client-reset = Reset

client-quick-launch = Rychlé spuštění

client-no-instances = Zatím žádné instance

client-console-title = Otevřít zásuvku konzole

client-console = Konzole

client-launch = NÁZEV HRY

client-game-running = HRY ZAMĚSTNÁNÍ…

client-no-instance = žádná instance nebyla vybrána

client-my-servers = Mé servery

client-servers-note = pouze vy se rozhodnete, co zde žije

client-join = Připojit se

client-join-title = Připojte se k { $address } s { $instance}

client-remove-pin = Odstranit z mých serverů

client-no-pins = Žádné připnuté servery - přidejte jeden níže.

client-pin-name = Název

client-pin-address = host.or.ip[:port]

client-pin = Připnout

client-pin-invalid = Adresa musí být název hostitele (volitelně host:port).

accounts-overview = Přehled

accounts-add = Přidat účet

accounts-saved = Uložené účty

accounts-sections-aria = Profily ve tvaru I

accounts-overview-title = Přehled účtu

accounts-overview-desc = Znaky se spustí, s vnější vrstvou poklopu a bundy.

accounts-preview-title = Náhled { $name}

accounts-active-badge = AKTIVNÍ

accounts-uuid = UUID profilu

accounts-skin-source = Zdroj skinu

accounts-cape = Kůra

accounts-renewable = Obnovitelný token

accounts-skin-default = výchozí (teve/Alex)

accounts-skin-custom = vlastní skin

accounts-cape-custom = vlastní kapsa

accounts-none = žádný

accounts-token-yes = ano – tiché obnovení je k dispozici

accounts-token-no = Ne

accounts-empty-title = Zatím žádné účty

accounts-empty-body = Přidejte offline profil, přihlaste se pomocí Ely.by nebo Microsoftu nebo přihlaste na libovolný vlastní Yggdrasil server — vše žije v sekci Přidat účet.

accounts-add-one = Přidat účet

accounts-add-title = Přidat účet

accounts-add-desc = Offline profily, Ely.by (kód prohlížeče nebo zařízení), Microsoft a vlastní servery Yggdrasil.

accounts-saved-title = Uložené účty

accounts-saved-desc = Nastavte aktivní profil, obnovte tokeny tiše, upravte vzhledy — nebo odstraňte účty.

account-type-offline = Offline

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Kůže a kapsa

account-refresh-title = Tiche obnovit token tohoto účtu

account-refreshing = Obnovuji…

account-refresh = Obnovit token

account-set-active = Nastavit aktivní

account-remove = Odebrat

accounts-remove-confirm-title = Odstranit { $name}?

accounts-remove-confirm = Tento účet a jeho uložená data vzhledu budou odstraněna ze spouštěče. Můžete jej přidat později.

accounts-removed = Účet odstraněn

account-no-accounts = Zatím žádné účty – přidejte jeden výše.

account-skin-label = Vzhled:

account-cape-label = Sejma:

account-editor-save = Uložit

account-editor-clear = Vyčistit

choose-skin = Vyberte PNG vzhledu

choose-cape = Zvolte PNG kapsle

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Offline

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Vlastní

signin-offline-placeholder = Offline uživatelské jméno (3-16 písmen, číslic, _)

signin-offline-uuid = JVM UUID v3 náhled:

signin-offline-note = Žádné heslo, žádné ověření - hra běží jako toto uživatelské jméno s deterministickým offline UID.

signin-add = Přidat

signin-ms = Přihlásit se pomocí Microsoft

signin-ms-note = Kód zařízení otevře přihlášení na microsoft.com/link - žádné heslo nikdy nevstoupilo do spouštěče.

signin-requesting = Požadavek na kód zařízení…

signin-enter-code = Zadejte tento kód na

signin-device-code = Kód zařízení

signin-copied = Zkopírováno

signin-copy-code = Kopírovat kód

signin-restart = Restartovat

signin-waiting = Čekám na dokončení přihlášení v…

signin-signed-in = Přihlášen - účet byl uložen.

signin-ely-done = Přihlášen - účet Ely.by je uložen a aktivní.

signin-another = Přihlásit se k jinému účtu

signin-ely-title = Přihlásit se pomocí Ely.by

signin-ely-browser = Přihlásit se přes prohlížeč (doporučeno)

signin-ely-waiting = Čekání na prohlížeč…

signin-ely-browser-note = Otevře účet.ely.by ve vašem prohlížeči a vrátí se automaticky — žádné heslo nikdy nevstoupí do launcheru.

signin-ely-device = Místo toho použít kód zařízení

signin-ely-open = Otevřít stránku

signin-ely-classic = Klasické přihlášení (fallback) – uživatelské jméno a heslo

signin-ely-classic-note = Váš vzhled, kapsa a UUID přicházejí přímo z Ely.by. Spusťte sSHA-256 ověřeného agenta autentizačního injektoru zaměřeného na authserver.ely.by — žádná URL adresa ke konfiguraci.

signin-username-email = Ely.by uživatelské jméno nebo e-mail

signin-password = Heslo

signin-signing-in = Přihlašování…

signin-sign-in = Přihlásit se

signin-custom-url = URL serveru (authlib-injector)

signin-custom-username = Uživatelské jméno (3-16 písmen, číslic, _)

signin-skin-png = Skin PNG:

signin-cape-png = Kapské PNG:

signin-add-custom = Přidat vlastní účet

signin-custom-note = Spouštěč automaticky načítá SHA-256 ověřeného agenta autoplib-injektoru do <shared>/libraries/ při příštím spuštění tohoto účtu.

## Settings

settings-sections-aria = Nastavení sekcí

settings-back-title = Zpět do knihovny instancí

settings-appearance = Vzhled

settings-java = Jáva a paměť

settings-horizon = Horizontální motor

settings-storage = Složky

settings-api = Služby

settings-accessibility = Přístupnost

settings-about = O & aktualizacích

settings-accounts-title = Otevřete stránku vyhrazených účtů

settings-appearance-title = Vzhled

settings-appearance-desc = Režim motivu a zvýraznění, který reproduktoruje celý spouštěč.

settings-theme = Téma

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Tmavá půda

settings-light-ground = Světlá půda

settings-accent = Barva zvýraznění

settings-icon-pack = Balíček ikon

settings-icon-pack-desc = glyph nastavený napříč launcherem. Fluent (Auto) sleduje téma.

pack-hint-fluent-auto = Freesm Fluent · sleduje téma

pack-hint-fluent = Volný fluent · světle inkoustový

pack-hint-fluent_dark = Volný fluent · bílý inkoust

pack-hint-breeze_dark = Prismus · KDE Breeze tmavý

pack-hint-breeze_light = Prismus · KDE Breeze light

pack-hint-pe_colored = Vůz · plnobarevná PE

pack-hint-twemoji = Emoji glyfy · klasický vzhled

theme-preset-twilight-dark = Tmavý soumrak

theme-preset-twilight-light = Světlo soumraku

theme-preset-catppuccin-latte = Catppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Tmavý Gruvbox

theme-preset-gruvbox-light = Světlý Gruvbox

theme-preset-high-contrast = Vysoký kontrast

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Fluidní světlo

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Tmavé brnění

icon-pack-breeze_light = Světlý vánek

icon-pack-pe_colored = Prismus PE barevný

icon-pack-twemoji = Twemoji

settings-custom-theme = Vytvořit vlastní motiv

settings-custom-theme-desc = Vytvořte si vlastní paletu; žije v tomto prohlížeči a připojte se k mřížce výše.

settings-theme-name = Název šablony

settings-ground-type = Typ země

settings-dark = Tmavý

settings-light = Světlý

settings-token-bg1 = Plátno

settings-token-bg2 = Povrch

settings-token-bg3 = Jemný

settings-token-border1 = Border

settings-token-fg1 = Text

settings-token-fg2 = Ztlumený text

settings-token-accent1 = zvýraznění

settings-token-accent2 = Zvýraznění hvězdičky

settings-token-color-label = { $label } barva

settings-token-hex-label = { $label } hex

settings-clone-theme = Klonovat aktivní motiv

settings-save-theme = Uložit motiv

settings-import-export = Import / export

settings-theme-json = Sem vložte exportovaný motiv JSON

settings-export-draft = Exportovat koncept

settings-import-json = Importovat z JSON

settings-clone-title = Zkopírujte barvy aktivního motivu do tvůrce

settings-export-title = Zapíše koncept stavitele do pole

settings-import-title = Uloží JSON do pole jako vlastní motiv a použije ho

settings-custom-loaded = Načteny tokeny aktivní šablony – vyladění a úspory.

settings-theme-saved = Uloženo „{ $name}“.

settings-theme-deleted = Motiv byl smazán.

settings-theme-exported = Šablona JSON napsaná níže – zkopírujte ji ke sdílení.

settings-theme-expected = Očekáván objekt motivu.

settings-theme-imported = Importováno „{ $name}“.

settings-theme-import-failed = Import selhal: { $error}

settings-delete-theme = Odstranit { $name}

settings-language = Jazyk

settings-language-desc = Vyberte jazyk spouštěče. Změny platí okamžitě.

language-en-US = Čeština (USA)

language-vi-VN = Tie<unk> <unk> <unk> ng Vie<unk> <unk> t (probíhá)

settings-language-translations-title = Pomozte přeložit TwilightMC

settings-language-fluent-desc = Všechny řetězce jsou Project Fluent .ftl soubory v locales/<lang>/main.ftl. Překlady jsou řízeny komunitami na Crowdin — chybějící jazyky se vrátí do angličtiny.

settings-crowdin = Přeložit na Crowdin

settings-java-title = Jáva a paměť

settings-java-desc = Která JVM spustí hru a kolik paměti získá.

settings-java-runtime = Běh Javy

settings-java-auto = Automaticky objevovat (doporučeno)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Vlastní — { $path}

settings-java-probing = Probíhá kořeny systému…

settings-java-none = Nebyly zjištěny žádné runčasy.

settings-java-rescan = Rescan JREs

settings-java-browse = Procházet / přidat vlastní Java…

settings-java-checking = Kontrola…

settings-java-apply = Použít

settings-java-active = Aktivní provozní čas:

settings-java-auto-lower = automatické objevování

settings-java-not-applied = (výběr ještě nebyl použit)

settings-java-added = Přidáno Javy { $major } ({ $version})

settings-java-applied = Spouštění. Spuštění bude používat tento běh.

settings-java-reverted = Přepnuto k automatickému objevování.

settings-java-active-badge = aktivní

settings-memory-title = Přidělování paměti

settings-memory-hint = 0 = výchozí nastavení spouštěče. Doporučeno: 2048–4096.

settings-save-java = Uložit nastavení Java

settings-gc-preset = Předvolba kolektoru odpadků

settings-gc-default = Výchozí (JVM výchozí)

settings-gc-auto = Automaticky (smart)

settings-gc-zgc = Generace ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikarův G1GC

settings-gc-custom = Vlastní

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Náhled Live JVM vlajky

settings-gc-badge-15plus = Jáva 15 +

settings-gc-badge-21to23 = Java 21–23

settings-gc-badge-8to25 = Jáva 8-25

settings-gc-badge-8u20 = Jáva 8u20+

settings-choose-java = Vyberte spustitelný soubor Java

filter-java = Jáva

settings-horizon-title = Horizontální motor

settings-horizon-desc = Domácí motor Rrustu. instance vytvořené s vanilovými světy programu Horizont loader bez JVM; spouštěč stáhne a ověří majetek Mojangu do sdíleného obchodu před každým spuštěním. Binární soubor není nikdy balený - ukazujte spouštěč na tvé vlastní sestavení.

settings-horizon-store = horizont zdrojů / + assets/objects/…

settings-horizon-binary = binární horizont

settings-horizon-placeholder = C:\Horizon\horizon.exe (prázdné = nenastaveno)

settings-horizon-browse = Procházet…

settings-horizon-save = Uložit

settings-horizon-configured = Konfigurováno

settings-horizon-not-configured = Nenastaveno

settings-horizon-missing = (soubor nebyl nalezen)

settings-horizon-saved = Uloženo. Horizontální instance budou spuštěny s tímto binárním souborem.

settings-horizon-cleared = Vymazáno. Horizontální instance se nemohou spustit, dokud není nastaven binární soubor.

settings-horizon-contract = Spustit smlouvu:

settings-horizon-contract-note = Horizontální výstupní proudy do zásuvky konzol; zastavení motoru používá stejné procesorové zabití jako instance Java.

settings-horizon-contract-line = horizont --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Detekovat nainstalované

settings-horizon-detected = Detekováno sestavení

settings-horizon-none-detected = Nenalezena žádná místní sestavení.

settings-horizon-use = Použití

settings-horizon-releases = Dostupné verze

settings-horizon-latest = Nejnovější stabilní

settings-horizon-install = Instalovat vydání

settings-horizon-installed = Nainstalováno { $tag }. Nyní je aktivní Horizonální binár.

settings-horizon-no-platform = Pro tuto platformu neexistuje žádné publikované sestavení.

dev-mode-unlocked = Vývojářský režim odemčen.

settings-dev-title = Vývojář

settings-dev-desc = Pokročilé diagnostické a ladící nástroje pro vývojáře spouštěčů a módů. Změny zde ovlivňují každé spuštění JVM.

settings-dev-hint = Verze TwilightMC

settings-dev-mode = Vývojářský režim

settings-dev-mode-desc = Zruší nástroje vývojáře a umožní zástupce inspektora WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modding & ladění

settings-dev-jdwp = Debugger JDWP (spouštěče JVM)

settings-dev-jdwp-port = JDWP port

settings-dev-mixin = Mixin debug export + detailní logování

settings-dev-filesystem = Souborový systém a CAS diagnostika

settings-dev-symlinks = Neprivilegované symbolické odkazy

settings-dev-symlinks-na = Nepoužije se na této platformě

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Propojit strategii

settings-dev-refresh = Aktualizovat diagnostiku

settings-dev-storage = Úložiště a přípravné prostředí

settings-dev-inspect-config = Zkontrolovat twilight_config.json

settings-dev-config-title = Konfigurace surového launcheru

settings-dev-close = Zavřít

dev-actions-title = Vývojářské akce

dev-copy-command = Kopírovat příkaz pro spuštění

dev-copy-id = Kopírovat ID instance / Slug

dev-copy-path = Kopírovat cestu k úložišti

dev-copied-command = Příkaz k spuštění byl zkopírován.

dev-copied-id = ID instance zkopírováno.

dev-copied-path = Cesta k úložišti byla zkopírována.

settings-choose-horizon = Vyberte binární horizont

filter-executable = Spustitelný

settings-folders-title = Složky

settings-folders-desc = Kde jsou instance, knihovny, mody a stahování živé. Prázdné vstupy uchovávají výchozí nastavení v datové složce aplikace.

cas-title = Globální CAS & Zero-kopírovací odkazy

cas-desc = Sdílený obsah e-addressed store (uv-styl) odečítá jádra módu v různých případech při spuštění stále funguje — mods link od CAS místo duplikace.

cas-enable = Použít CAS hardlinky/symbolické odkazy/křižovatky

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = Velikost CAS: { $size}

cas-refresh = Aktualizovat

cas-optimize = Optimalizovat a naplánovat instance

cas-done-deduplicate = Optimalizoval soubor(y) { $files } - znovu použil { $size}.

cas-gc = Vyčistit nevyužitou mezipaměť (GC)

cas-done-gc = Odstraněno { $count } nepoužito blob(s) CAS ({ $size } relaimed).

settings-app-data = Složka dat aplikace

settings-open-app-data = Otevřít složku s daty aplikace v Průzkumníku souborů

settings-folder-default = (výchozí)

settings-folder-custom = (vlastní)

settings-folder-reset-title = Zpět do výchozího podadresáře aplikace

settings-folder-pick = Vyberte adresář

settings-folder-open = Otevřít tuto složku v Průzkumníku souborů

settings-staging = Traging: { $path}

settings-purge = Vyčistit přípravné prostředí

settings-purge-title = Vymaže přípravnou oblast

settings-purge-running = Nedostupné, zatímco hra běží

settings-folder-instances = Instance

settings-folder-instances-hint = Instance knihovna; přijímá existující prismus nebo FreesmLauncher obchod, pokud je přítomen

settings-folder-shared = Sdílené knihovny a položky

settings-folder-shared-hint = Knihovna artefaktů je vykreslena z

settings-folder-versions = Verze

settings-folder-versions-hint = Metadata a jary verze

settings-folder-mods = Modifikace

settings-folder-mods-hint = Střední složka modů / mezipaměť

settings-folder-icons = Ikony

settings-folder-icons-hint = Vlastní ikony instance

settings-folder-java = Jáva Runtimes

settings-folder-java-hint = Automaticky stáhnout Java

settings-folder-skins = Vzhledy

settings-folder-skins-hint = Místní skiny a volný obchod s kapsami

settings-folder-downloads = Stahování

settings-folder-downloads-hint = Stahování & dočasné umístění

settings-folder-servers = Servery

settings-folder-servers-hint = Kořenový správce serveru (jedna složka na server)

settings-api-title = Služby

settings-api-desc = Volitelné klíče pro API třetích stran. Launcher pracuje bez nich — každý výchozí tok je bez klíčů.

settings-cf-key = CurseForge API klíč

settings-cf-configured = (nastaveno)

settings-cf-not-set = (nenastaveno)

settings-cf-desc = Volitelné: získejte vlastní klíč z CurseForge pro Studios, nebo ho získejte přes Freesm Launcher, pokud chcete. Používá se pro prohlížeč CurseForge mód v aplikaci a pro automatické stahování módů z importovaných balíčků CurseForge. Uloženo lokálně a nikdy nepřipojeno.

settings-cf-enabled = Povolit integraci CurseForge

settings-cf-enabled-hint = Vypne každý CurseForge API. Importy klíčů a stahování Modrinth stále fungují.

settings-cf-get-key = Získejte svůj CurseForge API klíč na console.curseforge.com

settings-cf-placeholder-saved = • • • • • • • • (uloženo — vložit nový klíč k nahrazení)

settings-cf-placeholder = Vložte svůj CurseForge API klíč

settings-cf-save-title = Uložit CurseForge API klíč (prázdné jej vymaže)

settings-cf-saved = Uloženo. Importované sady CurseForge vyřeší jejich stahování.

settings-cf-cleared = Vymazáno. Proud s nulovým klíčem (Modrinth core mods + ruční import) zůstává aktivní.

settings-a11y-title = Přístupnost

settings-a11y-desc = Asistenční profily, které upravují návrhy, instalace a předstartování pro uživatele čtečky obrazovky a titulků.

settings-blind-title = Slepý režim

settings-blind-desc = Čtečka obrazovky a audio navigace. Navrhuje přístup k Minecraftu a pokročilý audio mód na Fabrice; Fabric je důrazně doporučeno přes Vanilla nebo Horizon.

settings-blind-aria = Slepý režim (čtečka obrazovky a zvuková navigace): navrhuje přístup Minecraft na Fabric a doporučuje Fabric nad Vanilou nebo Horizontem

settings-blind-toggle = Přepnout režim slepé

settings-deaf-title = Režim hlučnosti

settings-deaf-desc = Uzavřené titulky a vizuální zvukové narážky. Vynutí zobrazování titulků:true v nastaveních.txt před každým spuštěním a navrhuje zrakově zvukové módy.

settings-deaf-aria = Hluboký režim (zavřené titulky a vizuální zvukové podněty): vynutí zobrazení titulků pravdivých v možnostech.txt před spuštěním a navrhuje zrakově zvukové módy

settings-deaf-toggle = Zapnout režim hlubinného listu

settings-a11y-status = Slepý režim je { $blind }. Deaf Mode je { $deaf}.

settings-about-title = O & aktualizacích

settings-about-desc = Informace o sestavení a odkazy na projekt.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = GitHub repository

settings-releases = Vydání (stabilní sestavení)

settings-report = Nahlásit problém

settings-kofi = Podpora na Ko-fi

settings-about-footer = Otevřený spouštěč Minecraftu s otevřeným zdrojem. Vanilla, abric a Quilt dnes; více nakladačů se nachází v pozdějších milnících.

## Edit instance

edit-sections-aria = Sekce instance

edit-back = Zpět na domovskou stránku

edit-components = Komponenty verze

edit-mods = Modifikace

edit-screenshots = Snímek obrazovky

edit-logs = Logy

edit-settings = Nastavení

edit-components-title = Komponenty verze

edit-components-desc = Verze zásobníku této instance se spustí.

edit-components-mc = Minecraft { $version}

edit-components-loader = Loader: { $loader}

edit-components-last = Poslední hraní: { $date}

edit-components-never = nikdy

edit-components-future = Přepínání komponent verze (nahoru/klesání s postupem) země v pozdější etapě.

edit-mods-desc = Každý .jar v této instanční složce modů; přepíná přejmenování na místě.

edit-mods-installed = Nainstalováno ({ $count})

edit-filter-mods = Filtrovat nainstalované mody…

edit-get-more-mods-title = Procházet a instalovat módy přímo z Modrinth

edit-get-more-mods = Získat více módů

edit-enable = Povolit

edit-disable = Zakázat

edit-delete-mod = Odstranit { $name}

edit-mods-loading = Načítání modů…

edit-mods-empty = Žádné nainstalované mody - použijte Add Mod pro výběr .jar souborů nebo Získejte více Modů.

edit-add-mod = Add Mod

edit-open-mods = Otevřít složku Modů

edit-open-mods-title = Otevře složku s mody

edit-worlds = Světy

edit-worlds-title = Světy

edit-worlds-desc = Svět jednoho hráče v minecraftu/uložení. Zálohy jsou zip archivy ve složce zálohy instance.

worlds-installed = Světy ({ $count})

worlds-launch = Hrát

worlds-launch-title = Spustí hru přímo do { $name}

worlds-backup = Záloha

worlds-backup-title = Zips { $name } do složky zálohy

worlds-backup-done = Zálohováno { $name } → { $path}

worlds-loading = Načítání světů…

worlds-empty = Zatím žádné světy - vytvořte je ve hře a objeví se zde.

worlds-backups = Zálohy ({ $count})

worlds-backups-empty = Zatím žádné zálohy - použijte zálohu pro zip svět.

worlds-open-backups = Otevřít složku záloh

worlds-open-backups-title = Otevře složku záloh instance

worlds-restore-title = Obnoví svět uvnitř { $name } zpět do složky s uložením

worlds-restore-confirm-title = Obnovit tuto zálohu?

worlds-restore-confirm = Obnovení světa uvnitř { $name } nahrazuje aktuální světovou složku se stejným názvem. Hra by neměla běžet.

worlds-restore-done = Obnovil svět z { $name}.

edit-resourcepacks = Balíčky zdrojů

edit-resourcepacks-title = Balíčky zdrojů

edit-resourcepacks-desc = Zabalte archivy v minecraft/resourcepacks, nejnovější.

edit-shaderpacks = Balíčky shaderů

edit-shaderpacks-title = Balíčky shaderů

edit-shaderpacks-desc = Shader archivy v minecraft/shaderpacks, nejnovější.

packs-installed = Nainstalováno ({ $count})

packs-loading = Načítání balíčků…

packs-empty = Zatím žádné balíčky — stáhněte si jeden z Modrinth nebo importujte .zip.

packs-browse-packs = Procházet balíčky dokumentů v Modrint

packs-browse-shaders = Procházet balíčky Shaderů v Modrintu

packs-browse-title = Vyhledá Modrinth pro balíčky kompatibilní s tímto sestavením

packs-add = Importovat .zip…

packs-add-title = Vyberte archivy balíčků k importu

packs-open-packs = Otevřít složku balíčků dokumentů

packs-open-packs-title = Otevře složku zdrojových balíčků

packs-open-shaders = Otevřít složku balíčků Shaderu

packs-open-shaders-title = Otevře složku se shaderpacks

packs-download = Stáhnout

packs-download-title = Stahuje vybraný balíček do složky balíčků

packs-downloaded = Staženo { $name}.

packs-delete-confirm-title = Smazat tento balíček?

packs-delete-confirm = Odstraní { $name } ze složky balíčků dobře.

packs-fonts-confirm-title = Balíček zdrojů obsahuje písma

packs-fonts-confirm =
    { $name } obsahuje { $count } { $count ->
        [one] font soubor
       *[other] font soubory
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 a novější může spustit kód ze škodlivého písma .ttf v balíčku zdrojů (Minecraft2Shell). Věřte pouze importování balíčků.

packs-fonts-confirm-action = Přesto importovat

packs-fonts-cancelled = Import zrušen: { $name } obsahuje fonty a nebyl zkopírován.

screenshots-copy-image = Kopírovat obrázek

screenshots-copy-path = Kopírovat cestu

screenshots-copied-image = Obrázek zkopírován do schránky.

screenshots-copied-path = Cesta zkopírována do schránky.

screenshots-open-folder = Otevřít složku

screenshots-copy-image-error = Snímek obrazovky ještě není načten.

screenshots-preview-unavailable = Náhled není k dispozici

logs-copy-log = Kopírovat protokol

logs-copied-log = Protokol zkopírován do schránky.

logs-empty-content = (prázdný soubor protokolu)

logs-select-hint = Vyberte protokol nebo zprávu o selhání pro zobrazení obsahu.

screenshots-delete-confirm-title = Smazat tento snímek obrazovky?

screenshots-delete-confirm = Odstraní { $name } ze složky se snímky obrazovky dobře.

screenshots-deleted = Snímek obrazovky byl smazán.

edit-screenshots-title = Snímek obrazovky

edit-screenshots-desc = Každý PNG v minecraftu/screenshotech jako poslední.

edit-screenshots-loading = Načítání snímků obrazovky…

edit-screenshots-empty = Zatím žádné snímky obrazovky - zmáčkněte F2 ve hře pro zachycení.

edit-open-screenshots = Otevřít složku snímků obrazovky

edit-open-screenshots-title = Otevře složku se snímky obrazovky

edit-logs-title = Logy

edit-logs-desc = Zaznamenejte soubory v minecraft/logs, nejnovější první. Live herní výstup se vykresluje v zásuvce konzoly.

edit-logs-loading = Načítání logů…

edit-logs-empty = Žádné soubory protokolů - protokoly se objeví po prvním spuštění.

edit-open-log-title = Otevře tento soubor protokolu

edit-open-console = Otevřít konzoli

edit-open-logs = Otevřít složku protokolů

edit-open-logs-title = Otevře složku protokolů

edit-open-crash-reports = Hlášení o pádech

edit-open-crash-reports-title = Otevře složku se zprávami o pádech

edit-settings-title = Nastavení instance

edit-settings-desc = Rozložení této instance na disku.

edit-name = Název instance

edit-name-desc = Zobrazovaný název v mřížce a kontextovém panelu; zůstává umístěn id složky.

edit-game-folder = Herní složka: { $path}

edit-mods-folder = Složka s mody: { $path}

edit-icon-title = Ikona instance

edit-icon-desc = Vyberte ikonu svazku spouštěče, Twemoji nebo vlastní obrázek.

edit-change-icon = Změnit ikonu…

edit-export-title = Exportovat

edit-export-desc = .zip udržuje každý soubor doslov. A . wpack is the 7z pack of mods, configs, resource and shader packs — logs, crash reports and natives are přeskočen.

edit-export-zip = Exportovat .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Varování (pokročilí uživatelé)

edit-cleanroom-body = CleanroomMC běží 1.12.2 na moderním Javě (21+). Nepoužívejte ji, pokud nechcete pochopit, jak to funguje — je náchylné k pádům a podporuje to pouze omezený podsoubor módů Forge.

edit-future = Přejmenování, přepínání zavaděče a java pro každou instanci přepíše půdu v pozdější etapě; použijte kontextový panel pro skupiny a kopie.

edit-assist-missing =
    { $mods } { $count ->
        [one] je
       *[other] are
    } ještě není nainstalováno – doporučuje se pro váš profil přístupnosti. Požadované závislosti (např. Fabric API) nainstalujte automaticky.

edit-assist-install = Instalovat doporučené módy usnadnění

edit-assist-installing = Instalace…

edit-assist-installed = Režimy usnadnění nainstalovány.

## New instance wizard

wizard-type-releases = Vydání

wizard-type-snapshots = Snímky

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Experimenty

wizard-loader-none = Nic

wizard-choose-icon = Vyberte ikonu instance

wizard-change = Změnit

wizard-icon = Ikona

wizard-instance-name-version = Název instance ({ $version})

wizard-instance-name = Název instance

wizard-group = Skupina

wizard-no-group = Žádná skupina

wizard-loading-versions = Načítání seznamu verzí…

wizard-retry = Opakovat

wizard-type-release = Vydání

wizard-type-snapshot = Snapshot

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Experimentální

wizard-version = Verze

wizard-released = Vydáno

wizard-type = Typ

wizard-latest = poslední

wizard-no-versions = Tomuto filtru neodpovídají žádné verze.

wizard-search = Hledat verze…

wizard-shown = { $count } zobrazeno

wizard-types = Typy

wizard-mod-loader = Mod loader

wizard-unsupported = Tento mod loader ještě není podporován.

wizard-no-loader = Není vybrán žádný mod loader.

wizard-horizon-note = Native Rust engine: spustí vanilla světy bez Javy, pomocí ověřeného obchodu s aktivy. Nastavte binární cestu horizontu v Nastavení > Horizon Engine před prvním spuštěním.

wizard-cleanroom-title = Varování (pokročilí uživatelé)

wizard-cleanroom-body = CleanroomMC běží 1.12.2 na moderním Javě (21+). Nepoužívejte ji, pokud nechcete pochopit, jak to funguje — je náchylné k pádům a podporuje to pouze omezený podsoubor módů Forge.

wizard-cleanroom-version = Cleanroom běží pouze na Minecraft 1.12.2 — pro pokračování zvolte tuto verzi.

wizard-legacy-warning = Starší Fabric cíle Minecraft { $version } a starší; novější verze by měly používat standardní Fabric.

wizard-legacy-recommended = Minecraft { $version } předchází modernímu Fabric – Legacy Fabric je pro něj doporučený zavaděč.

wizard-blind-notice = Upozornění na černý režim: Vanilla Minecraftu má vestavěnou narrator 3D světovou navigaci a blokovou kontrolu. Důrazně doporučujeme vybrat Fabric nebo Quilt s Minecraft Access.

wizard-a11y-mods = Usnadnění módu

wizard-a11y-installed = Nainstalováno ihned po vytvoření instance.

wizard-a11y-qfapi = Řešení závislostí prostřednictvím QFAPI.

wizard-loader-version = Verze Loader

wizard-loading-builds = Načítání sestavení…

wizard-build-placeholder = verze (prázdná = nejnovější stabilní)

wizard-build-unavailable = Seznam sestavení není k dispozici – zadejte verzi.

wizard-latest-stable = Nejnovější stabilní

wizard-unstable = (nestabilní)

wizard-help = Nápověda

wizard-help-title = Otevře projekt README

wizard-selected = Vybraný Minecraft { $version}

wizard-pick = Vyberte verzi pro pokračování

wizard-create-title = Vytvořit instanci

wizard-creating = Vytváření…

wizard-warning-icon = Instance vytvořena, ale ikonu nelze použít: { $error}

wizard-warning-group = Instance vytvořena, ale nelze nastavit skupinu: { $error}

wizard-warning-group-append = Skupinu nelze nastavit: { $error}

wizard-warning-mod = Instance vytvořena, ale { $mod } nelze nainstalovat: { $error}

wizard-warning-mod-append = { $mod } nemohl být nainstalován: { $error}

wizard-platforms-aria = Zdroje instance

wizard-custom = Vlastní

wizard-import = Importovat

wizard-import-title = Importovat archiv instance

wizard-import-filter = Archivy instance

wizard-import-note = Prozkoumejte Prism/MultiMC nebo CurseForge .zip, nebo .mrpack / .twpack, pak vyberte název instance a skupinu.

wizard-import-url = Cesta k archivu nebo URL

wizard-import-inspect = Kontrolovat

wizard-import-inspecting = Kontrola…

wizard-import-browse = Procházet…

wizard-import-source-required = Nejprve vyberte archiv nebo vložte URL adresu.

wizard-import-preview-hint = Prozkoumejte archiv pro náhled jeho formátu, verze Minecraftu a sběrače módů.

wizard-import-format-prism = Prizmus / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Modrý

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Textilie

wizard-import-loader-quilt = Křepelka

wizard-import-loader-forge = Forge

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Stará tkanina

wizard-import-loader-cleanroom = Úklidový pokoj

wizard-import-loader-horizon = Horizontální

wizard-import-entries = { $count } soubory

wizard-import-overrides = { $count } přepsá

wizard-import-missing-title = Mody, které vyžadují ruční stahování

wizard-import-missing-hint = Není nakonfigurován žádný CurseForge API klíč nebo autor blokuje stahování třetích stran. Otevřete každý projekt ve vašem prohlížeči a umístěte jars do složky s mody.

wizard-import-open-mod = Otevřít projekt { $id}

wizard-import-required = vyžadováno

wizard-import-success = Importováno „{ $name}“.

wizard-import-missing-status = { $count } módy stále vyžadují ruční stažení.

wizard-import-finish = Dokončit

wizard-import-install = Importovat instanci

wizard-import-installing = Importuji…

wizard-coming-soon = Již brzy

wizard-soon = Brzy

wizard-refresh = Aktualizovat

wizard-refresh-versions-title = Znovu načíst seznam verzí Minecraftu

wizard-refresh-loaders-title = Znovu načíst sestavení módu

wizard-loader-none-label = Nic

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horizont (Rust)

wizard-unsupported-short = nepodporováno

assist-minecraft-access-hint = Hlavní funkce: čtečka obrazovky a 3D prostorová navigace

assist-sound-physics-hint = Volitelně: prostorová akustika a směrová ozvěna

assist-echosight-hint = Směrový zvukový radar a prioritní titulky

assist-subtitles-hint = Uvnitř světa směrové značky titulků

assist-visible-sound-hint = Zvýraznění zvukových bloků ve světě

assist-soundsight-hint = Vizuální hrozba kroužek a rozšířené titulky

## Modrinth browser

modrinth-title = Procházet a stahovat módy

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Kategorie

modrinth-sort = Seřadit

modrinth-sort-relevance = Význam

modrinth-sort-downloads = Nejstahovanější

modrinth-sort-updated = Nedávno aktualizované

modrinth-sort-newest = Nejnovější

modrinth-search = Hledat modifikace…

browser-search-modrinth-mod = Hledat modifikace…

browser-search-modrinth-resourcepack = Hledat balíčky moderních zdrojů…

browser-search-modrinth-shader = Vyhledávání moderních stínů…

browser-search-curseforge-mod = Hledat módy CurseForge…

browser-search-curseforge-resourcepack = Hledat balíčky zdrojů CurseForge…

browser-search-curseforge-shader = Hledat kurzseForge stínů…

modrinth-searching = Vyhledávání Modrinth…

modrinth-type-to-search = Zadejte hledání.

modrinth-no-results = Žádné mody pro MC { $version }{ $loader } neodpovídají "{ $query}".

modrinth-installed = nainstalováno

modrinth-queued = ve frontě

modrinth-by = by { $author } · { $downloads } stažení

modrinth-by-author = od { $author}

modrinth-download-count = { $downloads } stáhne

modrinth-unknown-author = neznámé

modrinth-select = Vyberte mód pro kontrolu.

modrinth-version = Verze

modrinth-loading-versions = Načítání verzí…

modrinth-latest = Nejnovější ({ $version})

modrinth-latest-compatible = Poslední kompatibilní

modrinth-no-mods = Nebyly vybrány žádné mody

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } vybrán

modrinth-clear = Vyčistit

modrinth-review = Přezkoumat a potvrdit…

modrinth-review-title = Fáze každého modu ve frontě plus jeho požadované závislosti pro potvrzení

modrinth-filters = Filtry

modrinth-selected-version = Vybraná verze

modrinth-select-for-download = Vyberte ke stažení

modrinth-remove-from-queue = Odebrat z fronty

curseforge-key-required = CurseForge vyhledávání vyžaduje váš osobní API klíč.

curseforge-key-hint = Přidejte ji do Nastavení → API klíče, nebo nainstalujte mody ručně: stáhněte si .jar ve vašem prohlížeči a poté použijte Přidat v záložce Mody.

curseforge-install = Instalovat

curseforge-installed = Nainstalováno { $name}.

curseforge-imported = Importováno { $name } do složky modů.

curseforge-blocked = Blokované stahování

curseforge-fallback-title = Vyžadováno ruční stažení

curseforge-fallback-desc = { $name } je zablokován pro přímou distribuci, takže jej spouštěč nemůže stáhnout. Otevřete jej ve vašem prohlížeči ke stažení, poté importujte stažený .jar.

curseforge-open-browser = Otevřít v prohlížeči

curseforge-import-jar = Importovat stažený .jar…

modrinth-category-optimization = Optimalizace

modrinth-category-utility = Nástroj

modrinth-category-library = Knihovna

modrinth-category-worldgen = Světová generace

modrinth-category-accessibility = Přístupnost

modrinth-category-technology = Technologie

modrinth-category-adventure = Dobrodružství

modrinth-category-decoration = Dekorace

modrinth-category-mobs = Moby

modrinth-category-equipment = Vybavení

modrinth-category-food = Jídlo

modrinth-category-storage = Úložiště

modrinth-category-transportation = Přeprava

modrinth-category-game-mechanics = Herní mechanika

## Mod download review

review-title = Potvrdit stažení

review-desc = Chystáte se stáhnout následující mody — budou staženy pouze řádky se kontrolou.

review-resolving = Řešení modů a jejich závislostí…

review-mod = Mod

review-version = Verze

review-file = Soubor

review-source = Zdroj

review-size = Velikost

review-required-by = vyžadováno { $mods}

review-already-installed = již nainstalováno

review-selection = Váš výběr

review-advisory = Přeskočeno: { $note}

review-empty = Fronta je prázdná.

review-downloading =
    Stahování { $count } { $count ->
        [one] souboru
       *[other] souborů
    }…

review-will-download = { $selected } z { $total } se stáhne

review-back = Zpět

review-confirm = Potvrdit a stáhnout

review-confirm-button = Stahování…

review-confirm-title = Stahuje každý zaškrtnutý soubor (SHA-1 ověřeno) do složky modů této instance

review-downloaded =
    Stáhnuto { $count } { $count ->
        [one] soubor modů
       *[other] souborů modů
    }.

review-download-failed = Stahování selhalo: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Čtení balíčku…

install-instance-name = Název instance

install-busy = Instalace…

install-confirm = Install Modpack

install-title-attr = Funguje stahování balíčku a přepisuje jej do nové instance

install-files = { $count } soubory

install-downloaded-title = { $downloads } stažen, { $overrides } přepsání extrahováno

install-vanilla = Vanilla

install-latest-stable = (nejnovější stabilní)

twpack-title = Import .twpack

twpack-reading = Čtení balíčku…

twpack-desc = Sbalit lodní mody, konfigurace, balíčky zdrojů a stínovací balíčky – nikdy nelogovat, hlásit pády nebo nativce. Každá cesta archivu je ověřena před rozbalováním.

twpack-import-busy = Importuji…

twpack-import = Import .twpack

twpack-import-title = Ověřuje každou cestu archivu a pak extrahuje do nové instance

twpack-entries = { $count } položky

## Icon picker

icons-title = Ikona instance

icons-close = Zavřít

icons-close-aria = Zavřít výběr ikony

icons-sources-aria = Zdroje ikon

icons-tab-prism = Prismus / volnost

icons-tab-legacy = Klasické (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Vlastní obrázek…

icons-choose-aria = Vyberte ikonu instance

icons-custom-desc = Vyberte si z disku PNG, JPG, SVG, WEBP nebo ICO. Soubor je zkopírován do adresáře instance, takže instance zůstane soběstačná.

icons-copying = Kopírování…

icons-choose-file = Vybrat soubor…

## Accent picker

accent-builtin = vestavěný

accent-preset-title = { $name } zvýraznění

accent-preset-aria = { $name } zvýrazňující barva

accent-custom = Vlastní barva zvýraznění

accent-hex = hexadecimální hodnota zvýraznění

accent-invalid = neplatný hex

accent-live = živý náhled

## 3D skin viewer

skin-3d-unavailable = Náhled 3D není k dispozici

skin-outer-toggle = Přepnout vnější vrstvu poklopu

skin-outer = Vnější vrstva: { $state}

## Servers

servers-title = Servery & P2P

servers-new = Nový server

servers-scanning = Skenování serverů…

servers-empty-title = Zatím žádné místní servery

servers-empty-body = Vytvořte si jeden s průvodcem – Vanilla, Paper, Purpur, Fabric nebo Rust-native PumpkinMC.

server-state-running = Běh

server-state-starting = Začíná

server-state-stopping = Zastavování

server-state-stopped = Zastaveno

server-connect = Minekube připojení

server-tunnel-active = Tunel je aktivní

server-waiting-endpoint = Čekání na koncový bod…

server-offline = Offline

server-copy-share = Kopírovat odkaz na sdílení

server-start-tunnel = Začněte aktivovat tunel

server-reinstall-connect = (Re)install Connect plugin

server-offline-notice = Poznámka k offline serveru: S online-mode=false se může kdokoliv připojit pomocí libovolného uživatelského jména nebo UUID správce obsahu.

server-install-authme = Instalovat AuthMeReloaded (Doporučeno pro Offline servery)

server-graceful-stop = Slavná přestavba

server-start = Začít

server-restart = Restartovat

server-open-folder = Otevřít složku

server-edit-properties = Upravit vlastnosti

server-delete = Vymazat

server-no-output = Zatím žádný výstup – spusťte server.

server-console-running = příkaz konzole…

server-console-stopped = nejprve spusťte server

server-props-aria = Upravit vlastnosti serveru

server-props-title = server.properties — { $id}

server-props-saved = Vlastnosti byly uloženy - pro použití restartujte server.

server-action-failed = Akce serveru selhala

server-save-failed = Uložení se nezdařilo

server-authme-installed = AuthMeReloaded nainstalován do pluginů/.

server-connect-installed = Minekube Connect plugin nainstalován do pluginů/.

server-share-copied = Sdílet zkopírovanou adresu — pošlete ji svým přátelům!

server-share-copy-failed = Kopírování selhalo — vyberte adresu ručně.

server-delete-title = Smazat server?

server-delete-message = Tím se odstraní adresář serveru a každý soubor uvnitř něj.

server-created = Server { $name } byl vytvořen.

server-orphaned-badge = Osiřelé (Running)

server-kill-orphaned = Ukončit Osiřelý proces

server-connect-status-disabled = Zakázáno

server-connect-instructions = Přátelé se připojili k internetu prostřednictvím sdílené adresy při běhu serveru - žádná přeposílání portu. Adresa vypadá jako vaše jméno.connect.minekube.net.

server-connect-enable = Povolit připojení

server-connect-disable = Zakázat připojení

server-connect-install = Instalovat plugin

server-connect-remove = Odstranit připojení

server-connect-enabled-toast = Minekube Connect povoleno - zásuvný modul se nainstaluje při příštím spuštění serveru.

server-connect-disabled-toast = Minekube Connect zakázáno.

server-connect-removed = Minekube Connect plugin odstraněn.
# server control panel

servers-manage = Spravovat

server-tab-console = Konzole

server-tab-files = Soubory

server-tab-properties = Vlastnosti

server-tab-startup = Startup

server-tab-backups = Zálohy

server-tab-network = Síť

server-metric-cpu = CPU

server-metric-memory = Paměť

server-metric-disk = Disk

server-metric-uptime = Doba provozu

server-metric-state = Stát

server-metric-disk-hint = Celková velikost složky serveru.

server-address-label = Adresa serveru

server-address-copied = Adresa serveru byla zkopírována.

server-copy-address = Kopírovat adresu serveru

server-props-native-hint = Domácí servery uchovávají svůj port v Pumpkin.toml – zde je použit pouze port serveru.

server-startup-preview = Příkaz spuštění

server-startup-memory-min = Min. paměť (MiB)

server-startup-memory-max = Maximální paměť (MiB)

server-startup-port = Přístav

server-startup-jvm-flags = Vlastní JVM vlajky

server-startup-jvm-hint = Prostor oddělený; vložen před znaky paměti.

server-startup-java = Běh Javy

server-startup-java-hint = Prázdné vybere nejlepší automaticky rozpoznaný běh verze serveru.

server-startup-eula = Automaticky přijmout EULA

server-startup-eula-hint = Napíše eula=true=při startu; vypíše přijímání dokud neupravíte eula.txt.

server-startup-running-block = Zastavit server před úpravou jeho spuštění.

server-startup-saved = Spuštění uloženo - aplikováno při příštím spuštění.

server-files-name = Název

server-files-size = Velikost

server-files-modified = Upraveno

server-files-new-folder = Nová složka

server-files-folder-name = Název složky

server-files-folder-created = Složka vytvořena.

server-files-upload = Nahrát soubory

server-files-uploaded = { $count } byly nahrány.

server-files-archive = Archivovat vybrané

server-files-archived = Archivováno do { $name}

server-files-delete-selected = Odstranit vybrané

server-files-delete-confirm = Smazat vybrané položky { $count}?

server-files-deleted = { $count } položka(y) smazána.

server-files-not-editable = Zde lze upravit pouze textové konfigurace — použijte Otevřenou složku pro ostatní soubory.

server-files-empty = Tato složka je prázdná.

server-files-editor-title = Textový editor

server-files-unsaved = Neuložené změny

server-files-discard = Zahodit

server-files-saved = Soubor uložen.

server-backups-desc = Zálohuje zip svět a identitu do složky záloh serveru.

server-backups-create = Vytvořit zálohu

server-backups-created = Vytvořeno

server-backups-created-toast = Záloha vytvořena.

server-backups-empty = Zatím žádné zálohy.

server-backups-restore = Obnovit zálohu?

server-backups-restore-confirm = Obnovit { $name } přes aktuální soubory serveru?

server-backups-restored = Zálohování obnoveno - restartujte server, aby se použil.

server-backups-delete-confirm = Smazat { $name}?

server-network-connect-desc = Minekube Connect dává tomuto serveru veřejnou adresu pro sdílení. Povolte ji ve vývojářském průvodci.

## New server wizard

newserver-title = Nový server

newserver-aria = Nový server

newserver-step1 = Vyberte software serveru.

newserver-checking = Kontrola dostupných verzí…

newserver-cpu = Cíl hostitele CPU: { $target } — nativní sestavení jsou shodné s ním ({ $label}).

newserver-step2 = Vyberte verzi pro { $software}.

newserver-fetching = Načítání verzí…

newserver-step3 = Název, přístav a paměť.

newserver-name = Název serveru

newserver-name-placeholder = Můj server

newserver-port = Přístav

newserver-memory = Paměť: { $min }-{ $max } MiB

newserver-max-below-min = Maximální počet paměti je nižší než min - vlajka je přeskočena.

newserver-step4 = Kdo může vstoupit na server?

newserver-local = Pouze místní

newserver-local-desc = LAN a localhost – žádný tunel.

newserver-connect = Povolit Minekube Connect tunel

newserver-connect-desc = Přátelé se připojují k internetu bez přesměrování portů (connect.minekube.com).

newserver-offline = Offline režim (online-mode=false)

newserver-offline-desc = Umožňuje trhliny / klienty třetích stran. TwilightMC doporučuje AuthMeReloaded pro tyto servery.

newserver-offline-warning = Upozornění na Offline server: S online-mode=false se může kdokoliv připojit pomocí libovolného uživatelského jména nebo UUID správce obsahu. Poté můžete kliknout na tlačítko AuthMeReloaded z karty serveru.

newserver-create = Vytvořit server

newserver-creating = Vytváření…

newserver-next-networking = Další: Síť

newserver-next = Další

newserver-back = Zpět

software-paper-note = Vysoký výkon serveru Bukkkit

software-purpur-note = Papírové vidlice, maximální konfigurovatelnost

software-vanilla-note = Oficiální Mojang server

software-fabric-note = Lehký mód zavaděč

software-pumpkin-note = Vícenásobný nativní server

software-velocity-note = Moderní proxy (bez světa)

software-forge-note = Nakladač modů – automatický instalátor

software-neoforge-note = Nahrávač modů, automatický instalátor

software-steel-note = Nativní server, automatické stahování

## BareBones gate

barebones-title = Šablona BareBones je povinná

barebones-aria = Šablona BareBones je povinná

barebones-message = CleanroomMC vyžaduje bezpečné zavedení 1.12.2 šablony BareBones (pokoje) módy (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy).

barebones-install = Instalovat základní mody z Modrinth — není potřeba žádný klíč

barebones-install-note = Fugue, MixinBooter, Konfigurace kdykoliv pro 1.12.2 (zcizení)

barebones-import = Importovat stažené .zip…

barebones-import-note = CurseForge balíček (manifest.json + přepsání/)

barebones-open = Otevřít BareBones šablonu na CurseForge

barebones-open-note = Stáhněte sem zip a poté ho importujte výše

barebones-scalar = Scalar Legacy je pouze CurseForge: Instalace jedním kliknutím pokrývá další tři a brána bez něj.

barebones-close = Zavřít

barebones-launch = Spustit 1.12.2

barebones-installed =
    Nainstalováno { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy je pouze CurseForge-a byla přeskočena — brána je bez ní spokojena. Importujte kompletní BareBones zip, pokud chcete.

barebones-imported =
    Importováno { $name } { $version }: { $count } { $count ->
        [one] přepsat soubor
       *[other] přepsat soubory
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listed mod file byl
       *[other] listed mod soubory byly
    } nestaženy — přidejte CurseForge API klíč v Nastavení > API klíče, abyste je mohli automaticky stáhnout.

barebones-import-filter = CurseForge modpack

barebones-import-title = Importovat zip modpack z CurseForge

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Sem přetáhněte .mrpack nebo .twpack

install-modpack-or-paste = nebo vložte svou cestu / URL níže

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = Instalace…

install-modpack-install = Nainstalovat .mrpack

delete-title = Odstranit instanci

delete-body = Smazat { $name } a všechny jeho herní soubory?

delete-move-trash = Přesunout do koše

delete-move-trash-title = Přesune složku do .twilight-koše vedle root instancí

delete-permanently = Trvale odstranit

delete-permanently-title = Trvale odstraňuje tento adresář instance

prompt-rename-title = Přejmenovat instanci

prompt-rename-message = Vyberte nové zobrazované jméno pro { $name}.

prompt-rename-placeholder = Název instance

prompt-rename-confirm = Přejmenovat

dialog-export-instance = Exportovat instanci

dialog-export-twpack = Exportovat instanci jako .twpack

dialog-export-zip = Export instance jako .zip

filter-zip-archive = Archiv Zip

filter-twilight-pack = Soumrak

filter-images = Obrázky

filter-mods = Modifikace

edit-add-mods-title = Přidat mody

dev-warning-banner = Nepodporovaný / Vývojářský režim: Nepodepsané vývojářské sestavení, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 a --developer-single-player nejsou podporovány a mohou narušit světy nebo přerušit úspory.

dev-copy-command-unredacted = Kopírovat příkaz pro spuštění bez redakce (obsahuje tokens)

dev-copied-command-unredacted = Neupravený spouštěcí příkaz byl zkopírován - udržujte ho v soukromí.

dev-unredacted-warning = Tento příkaz obsahuje tokeny živé relace. Zkopírujte jej pouze pro lokální ladění a nikdy jej nesdílejte.

dev-provenance = Provincie

settings-dev-horizon = Označky pro vývojáře programu Horizont

settings-dev-horizon-desc = Tyto vlajky ovlivňují pouze spuštění programu Horizont (native Rust) a jsou vstřikovány pouze v případě, že je povolen vývojářský režim.

settings-dev-horizon-offline = Nastavit HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)

settings-dev-horizon-single-player = Pass --developer-single-player

settings-dev-horizon-allow-unsigned = Povolit nepodepsané nebo místní vestavěné binary Horizontu ze zdroje

settings-dev-rss = Spouštěč proces RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Poslední fáze spuštění

settings-dev-phase-preflight = Předlétat

settings-dev-phase-assets = Aktiva

settings-dev-phase-natives = Nativci

settings-dev-phase-spawn = Vejce

settings-dev-phase-total = Celkem

settings-dev-ms = { $value } ms

settings-dev-no-launch = Zatím není měřeno žádné vypouštění.

settings-dev-history = Historie spuštění vývojáře

settings-dev-history-desc = Zakázaný protokol provenience pro spuštění ve vývojářském režimu.

settings-dev-history-clear = Vymazat historii

settings-dev-history-clear-confirm = Vymazat všechny nahrávané vývojáře?

settings-dev-history-cleared = Historie spuštění vývojáře vymazána.

settings-dev-history-empty = Žádný vývojář nezaznamenal.

settings-dev-history-flags = Vlajky

settings-dev-config-redacted = Citlivé klíče a žetony jsou automaticky opraveny.

dev-mode-tap-hint = Pro odemknutí vývojářského režimu klepněte na { $remaining}.

dev-mode-disabled = Vývojářský režim zakázán.

dev-mode-active = Vývojářský režim

dev-mode-badge = Vývojář

settings-dev-master = Povolit režim vývojáře aplikací

settings-dev-master-desc = Hlavní přepínač pro diagnostiku, indikátory ladění a provenienci vývojáře programu Horizont a okamžité vypnutí skrývá každý vývojářský nástroj.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Pracovní prostor v{ $version}

about-host = Hostitel { $os } / { $arch}

about-updates-title = Aktualizace

about-updates-desc = Aktualizace jsou vždy vaší volbou: TwilightMC nikdy neprovádí anketu na pozadí nebo bez vašeho kliknutí nic neinstaluje.

about-updates-deferred = Ruční tlačítko "Zkontrolovat aktualizace" je na předbetní mapě. Do té doby použijte stránku release pro kontrolu značek a kontrolních součtů.

about-update-channel = Aktualizovat kanál

about-update-check = Zkontrolovat aktualizace

about-update-checking = Checking GitHub Releases…

about-update-current = Aktuální verze: { $version}

about-update-latest = Poslední na { $channel }: { $tag}

about-update-newer = Je k dispozici novější verze.

about-update-current-ok = Na tomto kanálu jsi aktuální.

about-update-open = Otevřít stránku s vydáním

about-update-notes = Poznámky k vydání

about-update-error = Kontrola aktualizací selhala: { $error}

about-update-checksums = Ověřte kontrolní sums.sha256 před spuštěním staženého sestavení.

about-channels-title = Přehled kanálů

about-channel-stable = Stabilní

about-channel-stable-desc = Plně podporované vydání; opravy chyb jsou pouze na nejnovější verzi Stable minor.

about-channel-star = Hvězdička (Beta)

about-channel-star-desc = Feature-complete freeze z beta větve; pouze opravy chyb a leštění území tam.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Rychle se pohybující sestavení náhledu; formáty a vlajky se mohou mezi verzemi měnit.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Rolovací stavba z hlavy, vyměňovaná při každém tlačení; nikdy neupravená.

about-ecosystem-title = Ekosystém & podpora

about-link-issues = Nahlásit chybu

about-link-crowdin = Překlady Crowdin

about-link-cas = twilight-cas na crates.io

about-link-discord = Discord komunita

about-support-title = Dobrovolná podpora

about-support-desc = TwilightMC je zdarma, bez reklam a telemetrie: kosmetika se nikdy neprodává. Ko-fi příspěvky jsou dobrovolné a směřují k budoucím nákladům na podepisování kodexu.

about-security-title = Zabezpečení a licence

about-security-desc = Binary jsou nepodepsané. Ověřte stažení proti checksums.sha256 a reprodukujte je z veřejných GitHub akcí před spuštěním.

about-license-desc = Víceúrovňové licencování: bedny pro služby (včetně twilight-cas) jsou Apache-2.0; spouštěč a bedny aplikací jsou AGPL-3.0 nebo novější.

about-credits-desc = Kredity: Prismus Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin a Twitter Twemoji (CC-BY 4.0); díky cheryy_on_top a mimoji inspiraci pro přístupnost hluku.

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Automatické stahování Java

settings-java-autodownload-desc = Stáhněte si ověřený JDK/JRE od oficiálních prodejců do složky nakonfigurovaného Java Runtimes . Zveřejněné kontrolní součty jsou ověřeny před extrakcí.

java-download-major = Verze Java

java-download-action = Stáhnout a nainstalovat

java-download-working = Stahování Java { $major}.

java-download-done = Nainstalováno Java { $major }: { $path}

java-download-error = Stahování selhalo: { $error}

## Launcher Home

settings-crash-title = Anonymní zprávy o pádech

settings-crash-desc = Ve výchozím nastavení vypnuto. Nic není shromažďováno nebo odesláno na pozadí. Pád otevře náhled červené zprávy a vy se rozhodnete, zda ji zkopírujete, otevřete problém nebo jej pošlete.

settings-crash-enabled = Povolit náhledy hlášení o selhání

settings-crash-prompt = Zeptat se před odesláním zprávy o selhání

settings-crash-endpoint = Nahlásit koncový bod

settings-crash-endpoint-hint = Volitelný koncový bod HTTPS použitý tlačítkem Odeslat.

settings-crash-saved = Nastavení hlášení o pádu uloženo.

crash-title = Zpráva o pádu (anonymizovaná)

crash-warning = Zkontrolujte každý řádek níže. Nic není odesláno dokud neklepnete na tlačítko Odeslat.

crash-no-endpoint = Není nakonfigurován žádný koncový bod – zkopírujte zprávu nebo otevřete problém.

crash-disable = Již se neptat

crash-copy = Kopírovat report

crash-copied = Zkopírováno do schránky.

crash-issues = Otevřít systém úkolů

crash-send = Odeslat zprávu

## Developer debug protocol

crash-sending = Odesílání…

crash-sent = Zpráva odeslána.

crash-error = Odeslání selhalo: { $error}

crash-close = Zavřít

header-back-home = Zpět na domovskou stránku

nav-back-home-title = Zpět na domovskou stránku

client-oneclient-attribution = Komunitní modpack od Polyfrost • Nalezeno přes Modrinth

client-oneclient-attribution-polyfrost = Komunitní modpack. Polyfrost • Nalezeno z Polyfrost CDN

client-oneclient-mc-version = Verze Minecraftu

client-oneclient-fetching = Načítání OneClient verze…

client-oneclient-fetching-detail = Čtení podepsaného katalogu z Modrint

client-oneclient-refresh = Obnovit katalog OneClient

client-oneclient-empty = Žádné OneClient verze nejsou momentálně k dispozici.

client-oneclient-install = Instalovat a spustit

client-oneclient-installing = Instalace…

client-oneclient-update = Aktualizovat a spustit

client-oneclient-installed = Nainstalováno { $name}

client-twilightmc-client-title = Modpack TwilightMC klient

client-twilightmc-client-desc = Oficiální vanilla+ optimalizace & HUD suite

client-twilightmc-client-coming-soon = Již brzy

## Accounts

settings-wallpaper = Tapeta

settings-wallpaper-desc = Zobrazit pozadí za launcherem: vyberte propojenou scénu nebo použijte vlastní obrázek.

settings-wallpaper-none = Žádná tapeta

settings-wallpaper-custom = Vlastní obrázek

settings-wallpaper-choose-image = Vybrat obrázek

settings-wallpaper-remove = Odstranit tapetu

settings-wallpaper-dim = Síla potahů

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Dusek

settings-wallpaper-preset-ocean = Oceán

settings-wallpaper-preset-forest = Lesy

settings-emoji-pack = Balíček Emoji

settings-emoji-pack-desc = Umělecká díla používaná pro emoji napříč odpalovacím zařízením. Chybějící glyfy se vrátí zpět na Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter artwork · výchozí

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google artwork · plochá barva

emoji-pack-fluent-3d = Fluor 3D

emoji-pack-hint-fluent-3d = Ukázka Microsoft · glosovat 3D

emoji-pack-fluent-color = Barva Fluent

emoji-pack-hint-fluent-color = Microsoft artwork · plochá barva

emoji-pack-fluent-flat = Fluent rovný

emoji-pack-hint-fluent-flat = Microsoft artwork · minimální plochá

emoji-pack-fluent-high-contrast = Fluidní vysoký kontrast

emoji-pack-hint-fluent-high-contrast = Microsoft artwork · tučný kontrast

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Junkce: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Kopíry: { $count}

server-tab-overview = Přehled

server-tab-analytics = Analytici

server-tab-filesystem = Souborový systém

server-tab-snapshots = Snímky

server-tab-schedules = Plány

server-tab-resources = Zdroje

server-tab-settings = Nastavení

server-tab-activity = Aktivita

server-overview-loader = Loader

server-overview-software = Programové vybavení

server-overview-version = Verze

server-overview-java = Běh Javy

server-overview-java-auto = Automaticky rozpoznáno

server-overview-port = Přístav

server-overview-disk-of = z { $total}

server-overview-recent = Poslední aktivita

server-overview-no-activity = Zatím nebyla zaznamenána žádná aktivita.

server-analytics-desc = Živé vzorky během běhu serveru; historie je uchována pro tuto relaci.

server-analytics-cpu = CPU

server-analytics-memory = Paměť (MiB)

server-analytics-disk = Disk

server-analytics-uptime = Doba provozu

server-analytics-samples = { $count } vzorky

server-analytics-avg = Průměr

server-analytics-peak = vrchol

server-analytics-session = relace

server-analytics-empty-title = Zatím žádné vzorky

server-analytics-empty = Spusťte server pro sběr živých procesorů, paměti, disku a vzorků.

server-snapshots-desc = Lehká `snapshots/` bod-in-time snapshoty (verze, velikost, časové značky, rozdíl, odlišná od `backups/`.

server-snapshots-create = Vytvořit snímek

server-snapshots-created-toast = Snímek byl vytvořen.

server-snapshots-empty = Zatím žádné snímky.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Obnovit { $name } přes aktuální soubory serveru?

server-snapshots-restored = Snímek obnoven - pro použití restartujte server.

server-snapshots-delete-confirm = Smazat { $name}?

server-schedules-desc = Opakování úloh, které spouštěč při spuštění serveru.

server-schedules-add = Přidat plán

server-schedules-empty = Zatím žádné plány.

server-schedules-action = Akce

server-schedules-command = Odeslat příkaz konzole

server-schedules-snapshot = Vytvořit snímek

server-schedules-restart = Restartovat server

server-schedules-command-label = Příkaz konzole

server-schedules-interval = Každé (sekundy)

server-schedules-interval-hint = Minimálně 10 sekund.

server-schedules-enabled = Povoleno

server-schedules-run-now = Spustit nyní

server-schedules-executed = Plánování provedeno.

server-schedules-created = Plán byl přidán.

server-schedules-deleted = Rozvrh odstraněn.

server-schedules-needs-command = Zadejte příkaz konzole pro odeslání.

server-schedules-never = Nikdy

server-schedules-on = Zapnuto

server-schedules-off = Vypnuto

server-schedules-toggle = Přepnout tento plán

server-schedules-delete-confirm = Smazat plán { $action}?

server-schedules-col-action = Akce

server-schedules-col-interval = Interval

server-schedules-col-last = Poslední spuštění

server-schedules-col-state = Stát

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Naplánuje palbu pouze během běhu serveru.

server-resources-desc = Nastavení vizuálního serveru a nainstalovaných pluginů/modů.

server-resources-config = Konfigurace serveru

server-resources-port = Přístav

server-resources-max-players = Maximální počet hráčů

server-resources-motd = MOTD

server-resources-difficulty = Obtížnost

server-resources-gamemode = Herní mód

server-resources-online-mode = Online režim

server-resources-online-hint = Online režim odmítá neověřené klienty. Vypnutí vyžaduje AuthMeReloaded.

server-resources-saved = Konfigurace uložena - pro použití restartujte server.

server-resources-content = Pluginy a mody

server-resources-content-empty = Nejsou nainstalovány žádné .jar soubory.

server-resources-content-hint = Přepnout jar pro povolení nebo zakázání; importovat skutečné jary pro přidání obsahu.

server-resources-import = Importovat .jar

server-resources-imported = { $count } jar(s) importováno.

server-resources-enabled = Povoleno

server-resources-disabled = Zakázáno

server-resources-folder = Složka

server-settings-identity = Identita serveru

server-settings-name = Název serveru

server-settings-name-hint = Přejmenování přesunuje složku serveru - nejdříve zastavte server.

server-settings-rename = Přejmenovat

server-settings-renamed = Server přejmenován.

server-settings-maintenance = Údržba

server-settings-auto-eula = Automaticky přijmout EULA

server-settings-auto-eula-hint = Napíše eula=true na každém začátku.

server-settings-orphan-none = Žádný osiřelý proces.

server-settings-orphan-clean = Vyčistit sirotka

server-settings-danger = Nebezpečná zóna

server-settings-delete-hint = Odstraní adresář serveru a každý soubor uvnitř něj.

server-activity-desc = Trvalý záznam o akcích spouštěče pro tento server (posledních 200 položek).

server-activity-empty = Zatím nebyla zaznamenána žádná aktivita.

server-activity-col-time = Čas

server-activity-col-event = Událost

server-activity-col-detail = Detail

server-activity-refresh = Aktualizovat

server-activity-started = Server spuštěn

server-activity-stopped = Server zastaven

server-activity-killed = Server ukončen

server-activity-orphan_cleaned = Osiřelé vyčištěné

server-activity-command = Příkaz odeslán

server-activity-snapshot_created = Snímek vytvořen

server-activity-snapshot_restored = Snímek obnoven

server-activity-file_modified = Soubor upraven

server-activity-file_uploaded = Soubor nahrán

server-activity-schedule_executed = Plán byl proveden

server-activity-schedule_failed = Rozvrh selhal

server-activity-renamed = Server přejmenován

server-activity-eula = Nastavení EULA bylo změněno

about-link-tangled = Tangled zrcadlo (pouze pro čtení)

about-credits-emoji = Emoji artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) a Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Automaticky stahovat...

java-download-vendor = Dodavatel

java-download-image-type = Typ balíčku

nav-home = Domů

page-home-title = Domů

page-home-subtitle = Vaše knihovna na pohled

home-eyebrow = TwilightMC Launcher

home-welcome = Vítejte zpět, { $name}

home-welcome-guest = Vítejte v TwilightMC

home-resume-hint = Vaše poslední relace: { $name}

home-resume-empty = Vyberte instanci, abyste mohli začít hrát

home-resume-title = Spustit poslední přehrávanou instanci

home-resume = Pokračovat v posledním hraní

home-recent = Přeskočit zpět

home-open-library = Otevřít knihovnu

home-play = Hrát

home-open = Otevřít

home-open-title = Otevřít složku instance

home-never-played = Nikdy nehraje

home-playtime-minutes = { $count } min hráno

home-playtime-hours = { $count } h přehrál

home-no-recent = Zatím žádné nedávno přehrávané instance. Přidejte jednu z knihovny a začněte.

home-discover = Objevte na Modrint

home-discover-desc = Populární komunitní projekty, načteny na požádání. Žádné reklamy, žádný sponzor.

home-filter-mods = Modifikace

home-filter-modpacks = Modpacky

home-discover-loading = Načítání projektů…

home-discover-offline = Offline – Modrinth se nepodařilo dosáhnout.

home-discover-empty = Nic trendující právě teď.

home-retry = Opakovat

home-install = Instalovat

home-installed = Nainstalováno { $name}

home-need-instance = Nejprve vytvořte instanci, poté nainstalujte módy z Home.

home-view-project = Zobrazit

home-system = Systémový snímek

home-servers-card = Servery & P2P

home-servers-card-desc = Spravujte své servery a připojení klientů

home-cas-card = Prostor CAS uložen

home-cas-card-desc = { $size } v obchodě sdílených odkazů

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Pouze vývojářský režim. Tyto koncové body odhalují místní stav spouštěče - zavazují je k lokálnímu hostu a před jejich odhalením vyžadují klíč API.

settings-dev-debug-http-plain-warning = Prostý HTTP: provoz není šifrován.

settings-dev-debug-no-auth-warning = Není nastaven žádný API klíč: každý místní volající je důvěryhodný.

settings-dev-debug-http-enabled = Povolit koncový bod ladění HTTP

settings-dev-debug-protocol-port = Přístav

settings-dev-debug-http-tls = Použít TLS

settings-dev-debug-http-bind = Ve výchozím nastavení vázáno na 127.0.0.1.

settings-dev-debug-mcp-enabled = Povolit koncový bod MCP

settings-dev-debug-mcp-port = MCP port

settings-dev-debug-mcp-bind = Ve výchozím nastavení vázáno na 127.0.0.1.

settings-dev-debug-require-key = Vyžadovat API klíč

settings-dev-debug-no-key = Nevygenerován žádný klíč

settings-dev-debug-generate-key = Generovat klíč

settings-dev-debug-clear-key = Vyčistit

settings-dev-debug-copy-key = Kopírovat

settings-dev-debug-cert = Osvědčení

settings-dev-debug-cert-pending = ještě nevygenerováno

settings-dev-debug-copy-cert = Kopírovat cestu

settings-dev-debug-scopes = Číst rozsahy

settings-dev-debug-copy-mcp = Kopírovat nastavení MCP

settings-dev-debug-protocol-refresh = Aktualizovat

settings-dev-debug-protocol-export = Exportovat trasu

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Zatím nebyly zachyceny žádné události ladění.

settings-dev-debug-key-generated = API klíč vygenerován.

settings-dev-debug-copied = Zkopírováno do schránky.

## Packs

packs-delete-title = Odstranit { $name}

wizard-modrinth-packs = Modré modpacky

wizard-modrinth-search = Hledat modpacky…

wizard-technic-packs = Technic Modpacks

wizard-technic-search = Hledat Modpacky Technic…

wizard-atlauncher-packs = ATLauncher Modpacky

wizard-atlauncher-search = Hledat v modech ATLauncher…

wizard-atlauncher-loading = Načítání modpacků ATLauncher…

wizard-atlauncher-empty = Tomuto hledání neodpovídají žádné modpacky ATLauncheru.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Krmit Beast

wizard-ftb-import-only = Balíčky FTB jsou pouze pro import. Stáhněte si balíček s FTB aplikací nebo z feed-the-beast. zde, pak zde importujte archiv. TwilightMC nepoužívá FTB API klíč.

wizard-ftb-import-action = Importovat balíček FTB

wizard-pack-version = Verze

wizard-pack-install = Instalovat

wizard-pack-installing = Instalace…

settings-services-pastebin = Pastebin služba

settings-services-pastebin-desc = Volitelný log / crash upload & share. Typ, základní URL a token jsou zachovány; prázdná základní URL adresa používá výchozí nastavení služby.

settings-pastebin-type = Vložit typ služby

settings-pastebin-base-url = Základní URL

settings-pastebin-token = API token

settings-pastebin-token-placeholder = volitelné

settings-services-servers = Servisní server

settings-metadata-server = Server metadat

settings-metadata-server-desc = Vlastní Meta v1 základní URL; prázdné = výchozí Mojang/Prism/Freesm zhroucení.

settings-assets-server = Server majetku

settings-fml-libraries-server = Starší FML server knihoven

settings-fml-libraries-server-desc = URL základy vlastních knihoven Forge/FML (Minecraft 1.5.2 a dříve); prázdné = výchozí.

settings-user-agent = Uživatelský agent

settings-use-default = Použít výchozí

settings-services-api-keys = API klíče

settings-msa-client-id = Autentizace Microsoft (MSA Client ID)

settings-msa-client-id-desc = Vlastní přepsání; prázdné = vestavěné.

settings-modrinth-token = Modrý (Modrinth Token)

settings-modrinth-token-placeholder = volitelný osobní token

settings-modrinth-token-desc = Volitelný osobní token připojený přes autorizaci; prázdný = neklíčový. Po uložení se již nezobrazuje.

settings-technic-key = Technic (Technic API / Platform klíč)

settings-technic-api-base = Technic API základní URL

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Služby uloženy.

wizard-curseforge-packs = CurseForge Modpacks

wizard-curseforge-search = Hledat CurseForge modpacks…

wizard-curseforge-keyless = CurseForge potřebuje API klíč a povolenou integraci. Konfigurace v Nastavení -> Služby -> API klíče -> CurseForge.

wizard-curseforge-manual-fallback = Otevřete v prohlížeči pro ruční stahování

worlds-browse-curseforge = Procházet CurseForge světy

worlds-curseforge-title = CurseForge světy

worlds-curseforge-notice = CurseForge světy potřebují povolit CurseForge + API klíč. Pokud je svět zablokován pro distribuci, otevřete jej ve vašem prohlížeči a importujte ručně.

worlds-curseforge-install = Instalovat

worlds-curseforge-blocked = Zablokováno pro distribuci

worlds-curseforge-installed = CurseForge svět nainstalován.

settings-pastebin-type-custom = Vlastní

platform-custom = Vlastní

platform-import = Importovat

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = Modrý

platform-technic = Technika

loader-none = Nic

loader-neoforge = NeoForge

loader-forge = Forge

loader-fabric = Textilie

loader-quilt = Křepelka

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Úklidový pokoj

loader-legacy-fabric = Stará tkanina

loader-horizon = Horizont (Rust)

browse-search-worlds-curseforge = Vyhledej CurseForge světy.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Pouze ke stažení

browse-worlds-no-downloadable = Tohoto filtru neodpovídají žádné stažitelné světy.

browse-worlds-searching = Hledání CurseForge.

browse-worlds-files-loading = Načítání souborů světa.

browse-worlds-select = Vyberte svět pro kontrolu.

browse-worlds-files-empty = Pro tento svět nejsou žádné soubory.

browse-worlds-file-version = Soubor světa

browse-worlds-download-install = Stáhnout a nainstalovat svět

browse-worlds-installing = Instalace světa.

browse-worlds-blocked-fallback = Tento svět je zablokován pro distribuci. Otevřete svou stránku CurseForge ve vašem prohlížeči a stáhněte si ji ručně.

browse-worlds-open-page = Otevřít stránku CurseForge

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Zablokováno pro distribuci

download-stage-downloading = Stahování

download-stage-installing = Instalace

download-stage-resolving = Řešení

download-stage-extracting = Extrahování

edit-components-loader-version = Verze Loader: { $version}

edit-components-loader-latest = poslední stabilní

edit-loader-title = Změnit mod loader

edit-loader-desc = Aktualizuje metadata této instance. Při spouštění se stahují artifakty; nyní nejsou kopírovány žádné soubory.

edit-loader-horizon-note = Horizont je rodilý motor Rust a nelze z něj přepnout.

edit-select-loader = Mod loader

edit-loader-version = Loader verze (prázdná = nejnovější stabilní)

edit-loader-save = Použít nakladač

edit-loader-saving = Aplikuji.

edit-loader-saved = Nahrávač modů aktualizován.

edit-vanilla-title = Není nainstalován žádný mod loader

edit-vanilla-desc = Instance Vanilla a Horizontu nemohou spustit mody. Nainstalujte Fabric, Quilt, Forge, NeoForge nebo jiný podporovaný loader v komponentách verze, poté se vraťte a přidejte mody.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Nainstalujte mod loader před stažením modů.

edit-show-incompatible = Zobrazit nekompatibilní

edit-sort-enabled = Povoleno

edit-sort-name = Název

edit-sort-version = Verze

edit-sort-size = Velikost

edit-sort-modified = Upraveno

edit-mods-no-match = Tomuto filtru neodpovídají žádné nainstalované mody.

edit-mod-actions = Akce

edit-mod-details = Mod details

edit-mod-enabled = Povoleno

edit-mod-disabled = Zakázáno

edit-mod-description-empty = Metadata tohoto modu neobsahuje žádný popis.

edit-mod-mc-version = Minecraft

edit-mod-filename = Soubor

edit-mod-incompatible-badge = Nekompatibilní

edit-mod-incompatible-version = Tento mod nebyl vytvořen pro Minecraft { $version}.

edit-select-mod-hint = Vyberte mód pro kontrolu jeho metadat a povolte, zakažte nebo odstraníte.

edit-view-configs = Zobrazit konfigurace

edit-view-configs-title = Otevře složku s konfigurací instance

mod-show-incompatible = Zobrazit nekompatibilní

mod-incompatible = Nekompatibilní

mod-incompatible-title = Nekompatibilní verze

mod-incompatible-confirm = Tato verze neodpovídá verzi Minecraftu nebo nakladače instance. Přesto ji nainstalovat?

mod-install-anyway = Přesto nainstalovat
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Některé mody nelze stáhnout automaticky

curse-blocked-explain = Tyto CurseForge mody jsou blokovány pro distribuci třetích stran nebo nelze je vyřešit. Stáhněte si je ve svém prohlížeči, poté TwilightMC nainstaluje odpovídající žar do minecraft/mods.

curse-blocked-mod-name = Mod

curse-blocked-open = Otevřít

curse-blocked-open-all = Otevřít vše

curse-blocked-downloads-watcher = Sledování složky ke stažení pro odpovídající soubory .jar

curse-blocked-watching = Sledování stahování

curse-blocked-installed = Nainstalováno

curse-blocked-still-missing = Stále chybí

curse-blocked-exact-url = Přesná URL adresa ke stažení
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Bezpečnostní data podle Modgrade

modgrade-view-page = Zobrazit v Modgrade

modgrade-confirmed-malware = Potvrzený malware

modgrade-warning = Bezpečnostní varování

modgrade-blocked-download = Stahování bylo zablokováno: malware byl potvrzen na této platformě

modgrade-not-checked = Nezaškrtnuto

modgrade-offline = Offline: použití bezpečnostních údajů v mezipaměti

modgrade-feed-enabled = Modgrade malware feed (offline, nulová telemetrie)

modgrade-live-lookup-enabled = Modgrade live project vyhledávání (opt-in)

modgrade-settings-section = Zabezpečení modifikace

settings-instances-source = Zdroj adresáře instance

settings-instances-source-twilightmc = TwilightMC adresář

settings-instances-source-prism = Prismus / MultiMC adresář

settings-instances-source-freesm = Volný adresář

settings-instances-source-auto = Automaticky (preferovat vězení/volno)

dialog-export-mrpack = Exportovat Modrinth balíček

filter-mrpack = Modré balení (.mrpack)

edit-export-mrpack = Exportovat .mrpack

settings-unlocked-secrets = Odemknuté tajemství

settings-unlocked-secrets-desc = Tajná témata, která jste objevili.

settings-secret-theme = Tajný motiv

easter-egg-unlocked = Tajný motiv odemčen: { $name}

badapple-title = Špatný Apple!!

badapple-play = Hrát

badapple-pause = Pozastavit

badapple-reset = Reset

badapple-close = Zavřít

badapple-canvas-label = Špatná animace Apple silhouette

badapple-note = Monochromatický silhouette tribule. Není připojen žádný zvuk.

theme-preset-christmas-dark = Vánoční tmavý

theme-preset-christmas-light = Vánoční světlo

settings-seasonal-theme = Sezónní téma (Auto Vánoce v prosinci)

settings-seasonal-theme-desc = Automaticky přepnout na Vánoční tmavé nebo světlo během prosince.

settings-seasonal-enabled = Sezónní téma povoleno.

settings-seasonal-disabled = Sezónní šablona zakázána.

settings-december-banner = Je prosinec — vyzkoušejte Vánoční tmavý / Světle?

settings-december-apply = Použít vánoční motiv

settings-december-dismiss = Odmítnout
# Version Components (Prism-style component stack)

vc-loading = Zatěžovací součásti.

vc-filter-placeholder = Filtrovat komponenty.

vc-col-name = Název

vc-col-version = Verze

vc-col-type = Typ

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mezilehlé mapování

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Vlastní

vc-badge-custom = Vlastní

vc-badge-disabled = Zakázáno

vc-toggle-enabled = Přepínač povolen

vc-saved = Komponenta uložena.

vc-removed = Komponenta odstraněna.

vc-customized = Komponenta přizpůsobena do lokálního záplatu.

vc-reverted = Místní záplata byla zrušena.

vc-version-changed = Verze nastavena na { $version}.

vc-patch-saved = Patch uložen.

vc-added = Komponenta přidána.

vc-jarmod-added = Jar mod přidán.

vc-install-loader = Instalovat Loader...

vc-change-version = Změnit verzi...

vc-move-up = Přesunout nahoru

vc-move-down = Posunout dolů

vc-remove = Odebrat

vc-customize = Přizpůsobit

vc-revert = Vrátit

vc-edit-json = Upravit JSON...

vc-add-empty = Přidat mezeru...

vc-add-jarmod = Přidat do Minecraft.jar...

vc-download-all = Stáhnout vše

vc-reload = Reload

vc-apply = Použít

vc-add = Přidat

vc-loader-installed = Loader nainstalován.

vc-loader-note = V případě potřeby se automaticky přidávají zprostředkovaná mapování a LWJGL.

vc-mapping-version = Mezilehlá verze (prázdná = shoda Minecraft)

vc-mapping-version-hint = shoda Minecraftu

vc-change-version-title = Změnit verzi: { $name}

vc-version-search = Hledat verze.

vc-version-manual = Nebo zadejte verzi ručně.

vc-no-versions = Nebyly nalezeny žádné verze.

vc-type-release = Vydání

vc-type-snapshot = Snapshot

vc-type-old-beta = Stará beta

vc-type-old-alpha = Stará alfa

vc-recommended = doporučeno

vc-detail-kind = Druh

vc-detail-local-patch = Místní oprava

vc-detail-requires = Vyžaduje

vc-edit-json-hint = Editace místních patches/<uid>.json přepsání. UID nelze změnit.

vc-empty-name = Název komponenty

vc-download-all-done = Nalezeny komponenty { $count}.

vc-detail-provenance = Provincie

vc-provenance-upstream = Předchozí Meta

vc-detail-conflicts = Konflikty

common-copied = Zkopírováno

server-copy-failed = Nelze kopírovat

server-state-crashed = Pád

server-section-minecraft = Minecraft

server-tab-software = Programové vybavení

server-tab-plugins = Pluginy

server-address = Adresa serveru

server-backups-open = Otevřít

server-snapshots-note = Poznámka

server-snapshots-meta = Verze / soubory

server-snapshots-created = Snímek byl vytvořen.

server-software-desc = Přepínejte, aktualizujte, přeinstalujte serverový software a verzi Minecraftu. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, a `eula.txt` jsou zachovány.

server-software-current = Aktuální

server-software-label = Software serveru

server-software-version = Verze Minecraftu

server-software-loader-version = Verze Loaderu (volitelné)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` jsou zachovány; stale artifact je znovu vyřešen.

server-software-blocked-running = Zastavit server před změnou softwaru.

server-software-applying = Aplikuji.

server-software-apply = Aplikovat software

server-software-updated = Software serveru aktualizován.

server-plugins-desc = Spravujte `.jar`s v `plugins/` (Paper/Purpur/Velocity) nebo `mods/` (Fabric/Forge/NeoForge); Povolit/zakázat (`.jar.disabled`), upload, delete a 1-click install z Modrinth. Modrinth bezpečnost byla kontrolována.

server-plugins-add-local = Nahrát .jar

server-plugins-empty = Nejsou nainstalovány žádné pluginy/mody.

server-plugins-added = Plugin přidán.

server-plugins-installed = Plugin nainstalován.

server-plugins-delete-confirm = Smazat { $name}?

server-plugins-enable = Povolit

server-plugins-disable = Zakázat

server-plugins-search-placeholder = Hledat Modré pluginy / mody...

server-plugins-no-results = Žádné výsledky.

server-plugins-install = Instalovat

server-stop = Zastavit

security-passed = Bezpečný / prošel

security-warning = Varování

security-confirmed-malware = Potvrzený malware

security-unverified = Neověřené / vymazané

security-not-checked = Nezaškrtnuto

security-scan-safety = Skenovat bezpečnost

security-scan-plugins-safety = Skenovat bezpečnost pluginů

security-scanning = Skenování.

security-scanned = Bezpečnostní skenování dokončeno.

security-scan-failed = Skenování se nezdařilo.

security-attribution = Bezpečnostní údaje podle módu.

security-section = Skenování zabezpečení a malware

security-offline-note = Offline kanál malware.json používá nulovou telemetrii. Při spuštění se aktivní vyhledávání dotazuje pouze na veřejné Modrinth/CurseForge ID nebo na vybrané hashy souborů.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Ověření Modrinth hash (version_file SHA-1)

security-block-malware = Potvrzený malware nelze stáhnout.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Jáva a paměť

inst-settings-tab-window = Okno a konzole

inst-settings-tab-env = Životní prostředí a příkazy

inst-settings-tab-notes = Poznámky

inst-settings-override = Přepsat globální nastavení

inst-settings-reset = Obnovit výchozí nastavení

inst-settings-save = Uložit nastavení

inst-settings-saved = Nastavení instance bylo uloženo.

inst-settings-reset-done = Instance přepsá na výchozí hodnoty.

inst-settings-loading = Načítání nastavení instance...

inst-settings-save-failed = Nastavení instance nelze uložit.

inst-settings-using-global = Používá se nastavení globálního spouštěče.

inst-settings-java-title = Instalace Javy

inst-settings-java-select = Objevený Java běh

inst-settings-java-auto = Automaticky detekovat / globální výchozí

inst-settings-java-path = Vlastní spustitelný Java

inst-settings-java-path-placeholder = Cesta k provedení javaw / java

inst-settings-java-browse = Procházet...

inst-settings-java-skip-compat = Přeskočit kontrolu kompatibility s Javy

inst-settings-memory-title = Sběrač paměti a odpadků

inst-settings-memory-min = Minimální paměť (MiB)

inst-settings-memory-max = Maximální paměť (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Výchozí

inst-settings-gc-auto = Automaticky

inst-settings-gc-zgc = Generace ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikarův G1GC

inst-settings-gc-custom = Vlastní

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Argument aplikace

inst-settings-jvm-mode-replace = Nahradit globální JVM servery

inst-settings-jvm-mode-append = Připojit k celosvětovému JVM nabíjení

inst-settings-jvm-args-placeholder = např. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Herní okno

inst-settings-window-maximized = Spustit maximalizované / Celá obrazovka

inst-settings-window-width = Šířka okna (px)

inst-settings-window-height = Výška okna (px)

inst-settings-console-title = Konzole a účet

inst-settings-console-inherit = Zdědit globální

inst-settings-console-yes = Ano

inst-settings-console-no = Ne

inst-settings-show-console = Zobrazit konzoli při běhu

inst-settings-auto-close-console = Automaticky zavřít konzoli při čistém ukončení hry

inst-settings-account-label = Preferovaný účet

inst-settings-account-global = Použít aktivní globální účet

inst-settings-env-title = Proměnné prostředí

inst-settings-env-desc = Vlastní proměnné prostředí předané dětskému procesu Minecraftu.

inst-settings-env-key = Název proměnné

inst-settings-env-value = Hodnota

inst-settings-env-add = Přidat proměnnou

inst-settings-env-empty = Nebyly definovány žádné proměnné prostředí pro jednotlivé instance.

inst-settings-commands-title = Spustit příkazy a háčky

inst-settings-commands-warning = Bezpečnostní poznámka: Příkazy Wrapper, před spuštěním a po ukončení provedou přímo s místními uživatelskými oprávněními. Vložte pouze příkazy, kterým důvěřujete.

inst-settings-wrapper-cmd = Příkaz wrapperu

inst-settings-wrapper-placeholder = např. gamemoderun nebo mangohud --dlsym

inst-settings-prelaunch-cmd = Příkaz před spuštěním

inst-settings-prelaunch-placeholder = Spustí před spuštěním Minecraftu (nenulový konec přerušil spuštění)

inst-settings-postexit-cmd = Příkaz po opuštění

inst-settings-postexit-placeholder = Spustí po ukončení Minecraftu

inst-settings-commands-vars-hint = Dostupné proměnné: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Poznámky instance

inst-settings-notes-desc = Osobní poznámky, připomenutí modpack nebo adresy serveru pro tuto instanci.

inst-settings-notes-placeholder = Napsat poznámky pro tuto instanci...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Automaticky optimalizovat a odečíst po instalaci

cas-auto-deduplicate-desc = Spustí neblokující odečítání modů/, zdrojových balíčků/, a shaderpacků/do globálního obchodu CAS při zapnutí nulového kopírování.

security-partly-checked = Částečně zkontrolované

security-modgrade-lookup = Modgrade vyhledávání

security-modgrade-lookup-title = Spustit Modgrade Prohlížeč API

security-modgrade-looking-up = Vyhledávání...

security-modgrade-lookup-done = Modgrade vyhledávání dokončeno ({ $count } položka(y) zaškrtnuta).

security-modgrade-lookup-failed = Modgrade vyhledávání se nezdařilo.

security-modgrade-view-page = Zobrazit v Modgrade
