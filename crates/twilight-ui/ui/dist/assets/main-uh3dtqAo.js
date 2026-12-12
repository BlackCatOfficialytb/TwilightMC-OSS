const n=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Zrušit\r
\r
common-save = Uložit\r
\r
common-close = Zavřít\r
\r
common-open = Otevřít\r
\r
common-reset = Reset\r
\r
common-restore = Obnovit\r
\r
common-delete = Vymazat\r
\r
common-clear = Vyčistit\r
\r
common-copy = Kopírovat\r
\r
common-rename = Přejmenovat\r
\r
common-back = Zpět\r
\r
common-next = Další\r
\r
common-add = Přidat\r
\r
common-retry = Opakovat\r
\r
common-refresh = Aktualizovat\r
\r
common-loading = Načítání…\r
\r
common-unknown = neznámé\r
\r
common-none = žádný\r
\r
common-on = dne\r
\r
common-off = vypnuto\r
\r
common-active = Aktivní\r
\r
common-default = výchozí\r
\r
common-custom = vlastní\r
\r
common-ok = OK\r
\r
backend-unavailable = Tauri backend není v tomto náhledu k dispozici.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Upozornění\r
\r
alert-cancel = Zrušit\r
\r
alert-ok = OK\r
\r
toast-dismiss = Kliknutím zavřete\r
\r
toast-region-label = Oznámení\r
\r
toast-logs-copied = Protokoly zkopírovány do schránky.\r
\r
toast-copy-failed = Kopírování selhalo: { $error}\r
\r
toast-launch-failed = Spuštění selhalo: { $error}\r
\r
toast-renamed = Přejmenováno na { $name}.\r
\r
toast-rename-failed = Přejmenování selhalo: { $error}\r
\r
toast-exported-twpack = Exportováno { $name } jako .twpack.\r
\r
toast-export-failed = Export selhal: { $error}\r
\r
toast-shortcut-created = Zástupce vytvořen: { $path}\r
\r
toast-shortcut-failed = Zástupce selhal: { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Instance\r
\r
nav-servers = Servery & P2P\r
\r
nav-downloads = Stahování\r
\r
nav-settings = Nastavení\r
\r
nav-accounts = Účty\r
\r
nav-add-instance = Přidat instanci\r
\r
nav-manage-accounts = Správa účtů\r
\r
nav-manage-signin = spravovat & přihlásit se\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Sbalit postranní panel\r
\r
nav-back-instances-title = Zpět do knihovny instancí\r
\r
mode-launcher = Spouštěč\r
\r
mode-client = Zákazník\r
\r
status-ready = Připraveno\r
\r
status-launching = Běží { $name }…\r
\r
status-launching-server = Běží { $name } → { $server }…\r
\r
status-launching-world = Běží { $name } → world "{ $world }"…\r
\r
status-launch-failed = Spuštění se nezdařilo\r
\r
status-modpack-installed = Modpack nainstalován.\r
\r
status-instance-trash = Instance se přesunula do koše.\r
\r
status-instance-deleted = Instance smazána.\r
\r
status-moved-group = Přesunuto { $name } do { $group}.\r
\r
status-ungrouped = { $name } není seskupen.\r
\r
status-copied = Zkopírováno { $name}.\r
\r
status-copy-failed = Kopírování selhalo: { $error}\r
\r
status-renamed = Přejmenováno { $name } na { $newName}.\r
\r
status-exported = Exportováno do { $path}.\r
\r
status-packing = Balení s číslem 7z…\r
\r
status-shortcut-created = Zástupce vytvořen: { $path}\r
\r
status-instance-created = Instance { $name } vytvořena.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Výběr souborů není v tomto sestavení dostupný.\r
\r
status-java-saved = Nastavení Java uloženo.\r
\r
status-folders-updated = Složky byly aktualizovány.\r
\r
status-staging-cleaned = Probíhající čištění\r
\r
page-instances-title = Instance\r
\r
page-instances-subtitle = Vaše knihovna — otevřete průvodce nebo spusťte balíček.\r
\r
page-servers-title = Servery & P2P\r
\r
page-servers-subtitle = Vytvořte a spusťte místní servery pomocí Minekube Connect tunel.\r
\r
page-downloads-title = Stahování\r
\r
page-downloads-subtitle = Přímé stahování půdy v kilometrech později.\r
\r
header-back-instances = Zpět na instance\r
\r
action-add-instance = Přidat instanci\r
\r
action-instance-folder = Složka instance\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Nastavení\r
\r
filter-instances = Filtrovat instance…\r
\r
console-title = Panel konzoly (protokoly v reálném čase)\r
\r
console-running = běží\r
\r
console-clear = Vyčistit\r
\r
console-copy = Kopírovat\r
\r
console-kill = Ukončit\r
\r
console-hide = Skrýt\r
\r
console-collapse = Sbalit konzoli\r
\r
console-expand = Rozbalit konzoli\r
\r
console-collapse-short = Sbalit\r
\r
console-kill-title = Ukončit proces hry\r
\r
console-empty = Výstup hry se objeví zde, jakmile spustíte.\r
\r
console-kill-requested = zabít vyžádáno\r
\r
console-exit-code = Spouštěč zjistil, že proces skončil s výstupním kódem { $code }, nebo 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Instance\r
\r
grid-no-match = Žádné instance neodpovídají "{ $query}".\r
\r
grid-empty-title = Zatím žádné instance\r
\r
grid-empty-body = Vytvořte jeden ze seznamu verzí, nebo napište do průvodce .mrpack / .twppack.\r
\r
grid-add = Přidat instanci\r
\r
instance-never-played = Nikdy nehraje\r
\r
instance-menu = Menu\r
\r
instance-play = Hrát\r
\r
instance-edit = Upravit Instance\r
\r
instance-open-folder = Otevřít složku\r
\r
instance-view-logs = Zobrazit logy\r
\r
instance-delete = Vymazat\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, naposledy hrál na { $date }, celkem hráno na { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } nainstalováno\r
\r
instance-name = Název instance\r
\r
## Instance context panel\r
\r
ctx-aria = Detaily vybrané instance\r
\r
ctx-close-title = Zavřít panel (Esc)\r
\r
ctx-close-aria = Vymazat výběr a zavřít panel instance\r
\r
ctx-change-icon-title = Změnit ikonu instance\r
\r
ctx-change-icon-aria = Změnit ikonu pro tuto instanci\r
\r
ctx-rename-title = Přejmenovat instanci\r
\r
ctx-rename-aria = Přejmenovat instanci\r
\r
ctx-group = Skupina\r
\r
ctx-launch-title = Spustit { $name}\r
\r
ctx-launch-running = Hra je již spuštěna\r
\r
ctx-kill-title = Zastavit spuštěnou hru\r
\r
ctx-change-group-title = Přesunout tuto instanci do jiné skupiny\r
\r
ctx-group-none = Žádná skupina\r
\r
ctx-new-group = Nová skupina…\r
\r
ctx-add-group = Přidat\r
\r
ctx-folder-title = Otevře složku instance\r
\r
ctx-folder-unknown = Neznámé úložiště\r
\r
ctx-export-zip-title = Exportovat tuto instanci jako .zip\r
\r
ctx-export-twpack-title = Exportovat tuto instanci jako komprimovaný .twpack (7z)\r
\r
ctx-copy-title = Klonovat tuto instanci\r
\r
ctx-shortcut-title = Vytvořit zástupce na ploše který spustí tuto instanci\r
\r
action-launch = Spustit\r
\r
action-kill = Ukončit\r
\r
action-edit = Upravit\r
\r
action-change-group = Změnit skupinu\r
\r
action-folder = Složka\r
\r
action-export = Exportovat\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Kopírovat\r
\r
action-delete = Vymazat\r
\r
action-shortcut = Vytvořit zástupce\r
\r
action-rename = Přejmenovat\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [one] { $hours } hodina\r
       *[other] { $hours } hodin\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [one] { $minutes } minuta\r
       *[other] { $minutes } minut\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } second\r
       *[other] { $seconds } sekund\r
    }\r
\r
## Client mode\r
\r
client-no-account = Nebyl vybrán žádný účet\r
\r
client-no-account-body = Vyberte si nebo vytvořte účet, abyste zde viděli svou postavu.\r
\r
client-open-accounts = Založit správce účtu\r
\r
client-skin-title = Prohodit PNG vzhledu\r
\r
client-cape-title = Prohodit PNG kapsle\r
\r
client-reset-title = Zpět na výchozí vzhled\r
\r
client-skin = Skin…\r
\r
client-cape = Kopie…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Rychlé spuštění\r
\r
client-no-instances = Zatím žádné instance\r
\r
client-console-title = Otevřít zásuvku konzole\r
\r
client-console = Konzole\r
\r
client-launch = NÁZEV HRY\r
\r
client-game-running = HRY ZAMĚSTNÁNÍ…\r
\r
client-no-instance = žádná instance nebyla vybrána\r
\r
client-my-servers = Mé servery\r
\r
client-servers-note = pouze vy se rozhodnete, co zde žije\r
\r
client-join = Připojit se\r
\r
client-join-title = Připojte se k { $address } s { $instance}\r
\r
client-remove-pin = Odstranit z mých serverů\r
\r
client-no-pins = Žádné připnuté servery - přidejte jeden níže.\r
\r
client-pin-name = Název\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = Připnout\r
\r
client-pin-invalid = Adresa musí být název hostitele (volitelně host:port).\r
\r
accounts-overview = Přehled\r
\r
accounts-add = Přidat účet\r
\r
accounts-saved = Uložené účty\r
\r
accounts-sections-aria = Profily ve tvaru I\r
\r
accounts-overview-title = Přehled účtu\r
\r
accounts-overview-desc = Znaky se spustí, s vnější vrstvou poklopu a bundy.\r
\r
accounts-preview-title = Náhled { $name}\r
\r
accounts-active-badge = AKTIVNÍ\r
\r
accounts-uuid = UUID profilu\r
\r
accounts-skin-source = Zdroj skinu\r
\r
accounts-cape = Kůra\r
\r
accounts-renewable = Obnovitelný token\r
\r
accounts-skin-default = výchozí (teve/Alex)\r
\r
accounts-skin-custom = vlastní skin\r
\r
accounts-cape-custom = vlastní kapsa\r
\r
accounts-none = žádný\r
\r
accounts-token-yes = ano – tiché obnovení je k dispozici\r
\r
accounts-token-no = Ne\r
\r
accounts-empty-title = Zatím žádné účty\r
\r
accounts-empty-body = Přidejte offline profil, přihlaste se pomocí Ely.by nebo Microsoftu nebo přihlaste na libovolný vlastní Yggdrasil server — vše žije v sekci Přidat účet.\r
\r
accounts-add-one = Přidat účet\r
\r
accounts-add-title = Přidat účet\r
\r
accounts-add-desc = Offline profily, Ely.by (kód prohlížeče nebo zařízení), Microsoft a vlastní servery Yggdrasil.\r
\r
accounts-saved-title = Uložené účty\r
\r
accounts-saved-desc = Nastavte aktivní profil, obnovte tokeny tiše, upravte vzhledy — nebo odstraňte účty.\r
\r
account-type-offline = Offline\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Kůže a kapsa\r
\r
account-refresh-title = Tiche obnovit token tohoto účtu\r
\r
account-refreshing = Obnovuji…\r
\r
account-refresh = Obnovit token\r
\r
account-set-active = Nastavit aktivní\r
\r
account-remove = Odebrat\r
\r
accounts-remove-confirm-title = Odstranit { $name}?\r
\r
accounts-remove-confirm = Tento účet a jeho uložená data vzhledu budou odstraněna ze spouštěče. Můžete jej přidat později.\r
\r
accounts-removed = Účet odstraněn\r
\r
account-no-accounts = Zatím žádné účty – přidejte jeden výše.\r
\r
account-skin-label = Vzhled:\r
\r
account-cape-label = Sejma:\r
\r
account-editor-save = Uložit\r
\r
account-editor-clear = Vyčistit\r
\r
choose-skin = Vyberte PNG vzhledu\r
\r
choose-cape = Zvolte PNG kapsle\r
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
signin-tab-custom = Vlastní\r
\r
signin-offline-placeholder = Offline uživatelské jméno (3-16 písmen, číslic, _)\r
\r
signin-offline-uuid = JVM UUID v3 náhled:\r
\r
signin-offline-note = Žádné heslo, žádné ověření - hra běží jako toto uživatelské jméno s deterministickým offline UID.\r
\r
signin-add = Přidat\r
\r
signin-ms = Přihlásit se pomocí Microsoft\r
\r
signin-ms-note = Kód zařízení otevře přihlášení na microsoft.com/link - žádné heslo nikdy nevstoupilo do spouštěče.\r
\r
signin-requesting = Požadavek na kód zařízení…\r
\r
signin-enter-code = Zadejte tento kód na\r
\r
signin-device-code = Kód zařízení\r
\r
signin-copied = Zkopírováno\r
\r
signin-copy-code = Kopírovat kód\r
\r
signin-restart = Restartovat\r
\r
signin-waiting = Čekám na dokončení přihlášení v…\r
\r
signin-signed-in = Přihlášen - účet byl uložen.\r
\r
signin-ely-done = Přihlášen - účet Ely.by je uložen a aktivní.\r
\r
signin-another = Přihlásit se k jinému účtu\r
\r
signin-ely-title = Přihlásit se pomocí Ely.by\r
\r
signin-ely-browser = Přihlásit se přes prohlížeč (doporučeno)\r
\r
signin-ely-waiting = Čekání na prohlížeč…\r
\r
signin-ely-browser-note = Otevře účet.ely.by ve vašem prohlížeči a vrátí se automaticky — žádné heslo nikdy nevstoupí do launcheru.\r
\r
signin-ely-device = Místo toho použít kód zařízení\r
\r
signin-ely-open = Otevřít stránku\r
\r
signin-ely-classic = Klasické přihlášení (fallback) – uživatelské jméno a heslo\r
\r
signin-ely-classic-note = Váš vzhled, kapsa a UUID přicházejí přímo z Ely.by. Spusťte sSHA-256 ověřeného agenta autentizačního injektoru zaměřeného na authserver.ely.by — žádná URL adresa ke konfiguraci.\r
\r
signin-username-email = Ely.by uživatelské jméno nebo e-mail\r
\r
signin-password = Heslo\r
\r
signin-signing-in = Přihlašování…\r
\r
signin-sign-in = Přihlásit se\r
\r
signin-custom-url = URL serveru (authlib-injector)\r
\r
signin-custom-username = Uživatelské jméno (3-16 písmen, číslic, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Kapské PNG:\r
\r
signin-add-custom = Přidat vlastní účet\r
\r
signin-custom-note = Spouštěč automaticky načítá SHA-256 ověřeného agenta autoplib-injektoru do <shared>/libraries/ při příštím spuštění tohoto účtu.\r
\r
## Settings\r
\r
settings-sections-aria = Nastavení sekcí\r
\r
settings-back-title = Zpět do knihovny instancí\r
\r
settings-appearance = Vzhled\r
\r
settings-java = Jáva a paměť\r
\r
settings-horizon = Horizontální motor\r
\r
settings-storage = Složky\r
\r
settings-api = Služby\r
\r
settings-accessibility = Přístupnost\r
\r
settings-about = O & aktualizacích\r
\r
settings-accounts-title = Otevřete stránku vyhrazených účtů\r
\r
settings-appearance-title = Vzhled\r
\r
settings-appearance-desc = Režim motivu a zvýraznění, který reproduktoruje celý spouštěč.\r
\r
settings-theme = Téma\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Tmavá půda\r
\r
settings-light-ground = Světlá půda\r
\r
settings-accent = Barva zvýraznění\r
\r
settings-icon-pack = Balíček ikon\r
\r
settings-icon-pack-desc = glyph nastavený napříč launcherem. Fluent (Auto) sleduje téma.\r
\r
pack-hint-fluent-auto = Freesm Fluent · sleduje téma\r
\r
pack-hint-fluent = Volný fluent · světle inkoustový\r
\r
pack-hint-fluent_dark = Volný fluent · bílý inkoust\r
\r
pack-hint-breeze_dark = Prismus · KDE Breeze tmavý\r
\r
pack-hint-breeze_light = Prismus · KDE Breeze light\r
\r
pack-hint-pe_colored = Vůz · plnobarevná PE\r
\r
pack-hint-twemoji = Emoji glyfy · klasický vzhled\r
\r
theme-preset-twilight-dark = Tmavý soumrak\r
\r
theme-preset-twilight-light = Světlo soumraku\r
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
theme-preset-gruvbox-dark = Tmavý Gruvbox\r
\r
theme-preset-gruvbox-light = Světlý Gruvbox\r
\r
theme-preset-high-contrast = Vysoký kontrast\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Fluidní světlo\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Tmavé brnění\r
\r
icon-pack-breeze_light = Světlý vánek\r
\r
icon-pack-pe_colored = Prismus PE barevný\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Vytvořit vlastní motiv\r
\r
settings-custom-theme-desc = Vytvořte si vlastní paletu; žije v tomto prohlížeči a připojte se k mřížce výše.\r
\r
settings-theme-name = Název šablony\r
\r
settings-ground-type = Typ země\r
\r
settings-dark = Tmavý\r
\r
settings-light = Světlý\r
\r
settings-token-bg1 = Plátno\r
\r
settings-token-bg2 = Povrch\r
\r
settings-token-bg3 = Jemný\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Text\r
\r
settings-token-fg2 = Ztlumený text\r
\r
settings-token-accent1 = zvýraznění\r
\r
settings-token-accent2 = Zvýraznění hvězdičky\r
\r
settings-token-color-label = { $label } barva\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Klonovat aktivní motiv\r
\r
settings-save-theme = Uložit motiv\r
\r
settings-import-export = Import / export\r
\r
settings-theme-json = Sem vložte exportovaný motiv JSON\r
\r
settings-export-draft = Exportovat koncept\r
\r
settings-import-json = Importovat z JSON\r
\r
settings-clone-title = Zkopírujte barvy aktivního motivu do tvůrce\r
\r
settings-export-title = Zapíše koncept stavitele do pole\r
\r
settings-import-title = Uloží JSON do pole jako vlastní motiv a použije ho\r
\r
settings-custom-loaded = Načteny tokeny aktivní šablony – vyladění a úspory.\r
\r
settings-theme-saved = Uloženo „{ $name}“.\r
\r
settings-theme-deleted = Motiv byl smazán.\r
\r
settings-theme-exported = Šablona JSON napsaná níže – zkopírujte ji ke sdílení.\r
\r
settings-theme-expected = Očekáván objekt motivu.\r
\r
settings-theme-imported = Importováno „{ $name}“.\r
\r
settings-theme-import-failed = Import selhal: { $error}\r
\r
settings-delete-theme = Odstranit { $name}\r
\r
settings-language = Jazyk\r
\r
settings-language-desc = Vyberte jazyk spouštěče. Změny platí okamžitě.\r
\r
language-en-US = Čeština (USA)\r
\r
language-vi-VN = Tie<unk> <unk> <unk> ng Vie<unk> <unk> t (probíhá)\r
\r
settings-language-translations-title = Pomozte přeložit TwilightMC\r
\r
settings-language-fluent-desc = Všechny řetězce jsou Project Fluent .ftl soubory v locales/<lang>/main.ftl. Překlady jsou řízeny komunitami na Crowdin — chybějící jazyky se vrátí do angličtiny.\r
\r
settings-crowdin = Přeložit na Crowdin\r
\r
settings-java-title = Jáva a paměť\r
\r
settings-java-desc = Která JVM spustí hru a kolik paměti získá.\r
\r
settings-java-runtime = Běh Javy\r
\r
settings-java-auto = Automaticky objevovat (doporučeno)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Vlastní — { $path}\r
\r
settings-java-probing = Probíhá kořeny systému…\r
\r
settings-java-none = Nebyly zjištěny žádné runčasy.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Procházet / přidat vlastní Java…\r
\r
settings-java-checking = Kontrola…\r
\r
settings-java-apply = Použít\r
\r
settings-java-active = Aktivní provozní čas:\r
\r
settings-java-auto-lower = automatické objevování\r
\r
settings-java-not-applied = (výběr ještě nebyl použit)\r
\r
settings-java-added = Přidáno Javy { $major } ({ $version})\r
\r
settings-java-applied = Spouštění. Spuštění bude používat tento běh.\r
\r
settings-java-reverted = Přepnuto k automatickému objevování.\r
\r
settings-java-active-badge = aktivní\r
\r
settings-memory-title = Přidělování paměti\r
\r
settings-memory-hint = 0 = výchozí nastavení spouštěče. Doporučeno: 2048–4096.\r
\r
settings-save-java = Uložit nastavení Java\r
\r
settings-gc-preset = Předvolba kolektoru odpadků\r
\r
settings-gc-default = Výchozí (JVM výchozí)\r
\r
settings-gc-auto = Automaticky (smart)\r
\r
settings-gc-zgc = Generace ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = Aikarův G1GC\r
\r
settings-gc-custom = Vlastní\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Náhled Live JVM vlajky\r
\r
settings-gc-badge-15plus = Jáva 15 +\r
\r
settings-gc-badge-21to23 = Java 21–23\r
\r
settings-gc-badge-8to25 = Jáva 8-25\r
\r
settings-gc-badge-8u20 = Jáva 8u20+\r
\r
settings-choose-java = Vyberte spustitelný soubor Java\r
\r
filter-java = Jáva\r
\r
settings-horizon-title = Horizontální motor\r
\r
settings-horizon-desc = Domácí motor Rrustu. instance vytvořené s vanilovými světy programu Horizont loader bez JVM; spouštěč stáhne a ověří majetek Mojangu do sdíleného obchodu před každým spuštěním. Binární soubor není nikdy balený - ukazujte spouštěč na tvé vlastní sestavení.\r
\r
settings-horizon-store = horizont zdrojů / + assets/objects/…\r
\r
settings-horizon-binary = binární horizont\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (prázdné = nenastaveno)\r
\r
settings-horizon-browse = Procházet…\r
\r
settings-horizon-save = Uložit\r
\r
settings-horizon-configured = Konfigurováno\r
\r
settings-horizon-not-configured = Nenastaveno\r
\r
settings-horizon-missing = (soubor nebyl nalezen)\r
\r
settings-horizon-saved = Uloženo. Horizontální instance budou spuštěny s tímto binárním souborem.\r
\r
settings-horizon-cleared = Vymazáno. Horizontální instance se nemohou spustit, dokud není nastaven binární soubor.\r
\r
settings-horizon-contract = Spustit smlouvu:\r
\r
settings-horizon-contract-note = Horizontální výstupní proudy do zásuvky konzol; zastavení motoru používá stejné procesorové zabití jako instance Java.\r
\r
settings-horizon-contract-line = horizont --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Detekovat nainstalované\r
\r
settings-horizon-detected = Detekováno sestavení\r
\r
settings-horizon-none-detected = Nenalezena žádná místní sestavení.\r
\r
settings-horizon-use = Použití\r
\r
settings-horizon-releases = Dostupné verze\r
\r
settings-horizon-latest = Nejnovější stabilní\r
\r
settings-horizon-install = Instalovat vydání\r
\r
settings-horizon-installed = Nainstalováno { $tag }. Nyní je aktivní Horizonální binár.\r
\r
settings-horizon-no-platform = Pro tuto platformu neexistuje žádné publikované sestavení.\r
\r
dev-mode-unlocked = Vývojářský režim odemčen.\r
\r
settings-dev-title = Vývojář\r
\r
settings-dev-desc = Pokročilé diagnostické a ladící nástroje pro vývojáře spouštěčů a módů. Změny zde ovlivňují každé spuštění JVM.\r
\r
settings-dev-hint = Verze TwilightMC\r
\r
settings-dev-mode = Vývojářský režim\r
\r
settings-dev-mode-desc = Zruší nástroje vývojáře a umožní zástupce inspektora WebView (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modding & ladění\r
\r
settings-dev-jdwp = Debugger JDWP (spouštěče JVM)\r
\r
settings-dev-jdwp-port = JDWP port\r
\r
settings-dev-mixin = Mixin debug export + detailní logování\r
\r
settings-dev-filesystem = Souborový systém a CAS diagnostika\r
\r
settings-dev-symlinks = Neprivilegované symbolické odkazy\r
\r
settings-dev-symlinks-na = Nepoužije se na této platformě\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Propojit strategii\r
\r
settings-dev-refresh = Aktualizovat diagnostiku\r
\r
settings-dev-storage = Úložiště a přípravné prostředí\r
\r
settings-dev-inspect-config = Zkontrolovat twilight_config.json\r
\r
settings-dev-config-title = Konfigurace surového launcheru\r
\r
settings-dev-close = Zavřít\r
\r
dev-actions-title = Vývojářské akce\r
\r
dev-copy-command = Kopírovat příkaz pro spuštění\r
\r
dev-copy-id = Kopírovat ID instance / Slug\r
\r
dev-copy-path = Kopírovat cestu k úložišti\r
\r
dev-copied-command = Příkaz k spuštění byl zkopírován.\r
\r
dev-copied-id = ID instance zkopírováno.\r
\r
dev-copied-path = Cesta k úložišti byla zkopírována.\r
\r
settings-choose-horizon = Vyberte binární horizont\r
\r
filter-executable = Spustitelný\r
\r
settings-folders-title = Složky\r
\r
settings-folders-desc = Kde jsou instance, knihovny, mody a stahování živé. Prázdné vstupy uchovávají výchozí nastavení v datové složce aplikace.\r
\r
cas-title = Globální CAS & Zero-kopírovací odkazy\r
\r
cas-desc = Sdílený obsah e-addressed store (uv-styl) odečítá jádra módu v různých případech při spuštění stále funguje — mods link od CAS místo duplikace.\r
\r
cas-enable = Použít CAS hardlinky/symbolické odkazy/křižovatky\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = Velikost CAS: { $size}\r
\r
cas-refresh = Aktualizovat\r
\r
cas-optimize = Optimalizovat a naplánovat instance\r
\r
cas-done-deduplicate = Optimalizoval soubor(y) { $files } - znovu použil { $size}.\r
\r
cas-gc = Vyčistit nevyužitou mezipaměť (GC)\r
\r
cas-done-gc = Odstraněno { $count } nepoužito blob(s) CAS ({ $size } relaimed).\r
\r
settings-app-data = Složka dat aplikace\r
\r
settings-open-app-data = Otevřít složku s daty aplikace v Průzkumníku souborů\r
\r
settings-folder-default = (výchozí)\r
\r
settings-folder-custom = (vlastní)\r
\r
settings-folder-reset-title = Zpět do výchozího podadresáře aplikace\r
\r
settings-folder-pick = Vyberte adresář\r
\r
settings-folder-open = Otevřít tuto složku v Průzkumníku souborů\r
\r
settings-staging = Traging: { $path}\r
\r
settings-purge = Vyčistit přípravné prostředí\r
\r
settings-purge-title = Vymaže přípravnou oblast\r
\r
settings-purge-running = Nedostupné, zatímco hra běží\r
\r
settings-folder-instances = Instance\r
\r
settings-folder-instances-hint = Instance knihovna; přijímá existující prismus nebo FreesmLauncher obchod, pokud je přítomen\r
\r
settings-folder-shared = Sdílené knihovny a položky\r
\r
settings-folder-shared-hint = Knihovna artefaktů je vykreslena z\r
\r
settings-folder-versions = Verze\r
\r
settings-folder-versions-hint = Metadata a jary verze\r
\r
settings-folder-mods = Modifikace\r
\r
settings-folder-mods-hint = Střední složka modů / mezipaměť\r
\r
settings-folder-icons = Ikony\r
\r
settings-folder-icons-hint = Vlastní ikony instance\r
\r
settings-folder-java = Jáva Runtimes\r
\r
settings-folder-java-hint = Automaticky stáhnout Java\r
\r
settings-folder-skins = Vzhledy\r
\r
settings-folder-skins-hint = Místní skiny a volný obchod s kapsami\r
\r
settings-folder-downloads = Stahování\r
\r
settings-folder-downloads-hint = Stahování & dočasné umístění\r
\r
settings-folder-servers = Servery\r
\r
settings-folder-servers-hint = Kořenový správce serveru (jedna složka na server)\r
\r
settings-api-title = Služby\r
\r
settings-api-desc = Volitelné klíče pro API třetích stran. Launcher pracuje bez nich — každý výchozí tok je bez klíčů.\r
\r
settings-cf-key = CurseForge API klíč\r
\r
settings-cf-configured = (nastaveno)\r
\r
settings-cf-not-set = (nenastaveno)\r
\r
settings-cf-desc = Volitelné: získejte vlastní klíč z CurseForge pro Studios, nebo ho získejte přes Freesm Launcher, pokud chcete. Používá se pro prohlížeč CurseForge mód v aplikaci a pro automatické stahování módů z importovaných balíčků CurseForge. Uloženo lokálně a nikdy nepřipojeno.\r
\r
settings-cf-enabled = Povolit integraci CurseForge\r
\r
settings-cf-enabled-hint = Vypne každý CurseForge API. Importy klíčů a stahování Modrinth stále fungují.\r
\r
settings-cf-get-key = Získejte svůj CurseForge API klíč na console.curseforge.com\r
\r
settings-cf-placeholder-saved = • • • • • • • • (uloženo — vložit nový klíč k nahrazení)\r
\r
settings-cf-placeholder = Vložte svůj CurseForge API klíč\r
\r
settings-cf-save-title = Uložit CurseForge API klíč (prázdné jej vymaže)\r
\r
settings-cf-saved = Uloženo. Importované sady CurseForge vyřeší jejich stahování.\r
\r
settings-cf-cleared = Vymazáno. Proud s nulovým klíčem (Modrinth core mods + ruční import) zůstává aktivní.\r
\r
settings-a11y-title = Přístupnost\r
\r
settings-a11y-desc = Asistenční profily, které upravují návrhy, instalace a předstartování pro uživatele čtečky obrazovky a titulků.\r
\r
settings-blind-title = Slepý režim\r
\r
settings-blind-desc = Čtečka obrazovky a audio navigace. Navrhuje přístup k Minecraftu a pokročilý audio mód na Fabrice; Fabric je důrazně doporučeno přes Vanilla nebo Horizon.\r
\r
settings-blind-aria = Slepý režim (čtečka obrazovky a zvuková navigace): navrhuje přístup Minecraft na Fabric a doporučuje Fabric nad Vanilou nebo Horizontem\r
\r
settings-blind-toggle = Přepnout režim slepé\r
\r
settings-deaf-title = Režim hlučnosti\r
\r
settings-deaf-desc = Uzavřené titulky a vizuální zvukové narážky. Vynutí zobrazování titulků:true v nastaveních.txt před každým spuštěním a navrhuje zrakově zvukové módy.\r
\r
settings-deaf-aria = Hluboký režim (zavřené titulky a vizuální zvukové podněty): vynutí zobrazení titulků pravdivých v možnostech.txt před spuštěním a navrhuje zrakově zvukové módy\r
\r
settings-deaf-toggle = Zapnout režim hlubinného listu\r
\r
settings-a11y-status = Slepý režim je { $blind }. Deaf Mode je { $deaf}.\r
\r
settings-about-title = O & aktualizacích\r
\r
settings-about-desc = Informace o sestavení a odkazy na projekt.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Vydání (stabilní sestavení)\r
\r
settings-report = Nahlásit problém\r
\r
settings-kofi = Podpora na Ko-fi\r
\r
settings-about-footer = Otevřený spouštěč Minecraftu s otevřeným zdrojem. Vanilla, abric a Quilt dnes; více nakladačů se nachází v pozdějších milnících.\r
\r
## Edit instance\r
\r
edit-sections-aria = Sekce instance\r
\r
edit-back = Zpět na domovskou stránku\r
\r
edit-components = Komponenty verze\r
\r
edit-mods = Modifikace\r
\r
edit-screenshots = Snímek obrazovky\r
\r
edit-logs = Logy\r
\r
edit-settings = Nastavení\r
\r
edit-components-title = Komponenty verze\r
\r
edit-components-desc = Verze zásobníku této instance se spustí.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Loader: { $loader}\r
\r
edit-components-last = Poslední hraní: { $date}\r
\r
edit-components-never = nikdy\r
\r
edit-components-future = Přepínání komponent verze (nahoru/klesání s postupem) země v pozdější etapě.\r
\r
edit-mods-desc = Každý .jar v této instanční složce modů; přepíná přejmenování na místě.\r
\r
edit-mods-installed = Nainstalováno ({ $count})\r
\r
edit-filter-mods = Filtrovat nainstalované mody…\r
\r
edit-get-more-mods-title = Procházet a instalovat módy přímo z Modrinth\r
\r
edit-get-more-mods = Získat více módů\r
\r
edit-enable = Povolit\r
\r
edit-disable = Zakázat\r
\r
edit-delete-mod = Odstranit { $name}\r
\r
edit-mods-loading = Načítání modů…\r
\r
edit-mods-empty = Žádné nainstalované mody - použijte Add Mod pro výběr .jar souborů nebo Získejte více Modů.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Otevřít složku Modů\r
\r
edit-open-mods-title = Otevře složku s mody\r
\r
edit-worlds = Světy\r
\r
edit-worlds-title = Světy\r
\r
edit-worlds-desc = Svět jednoho hráče v minecraftu/uložení. Zálohy jsou zip archivy ve složce zálohy instance.\r
\r
worlds-installed = Světy ({ $count})\r
\r
worlds-launch = Hrát\r
\r
worlds-launch-title = Spustí hru přímo do { $name}\r
\r
worlds-backup = Záloha\r
\r
worlds-backup-title = Zips { $name } do složky zálohy\r
\r
worlds-backup-done = Zálohováno { $name } → { $path}\r
\r
worlds-loading = Načítání světů…\r
\r
worlds-empty = Zatím žádné světy - vytvořte je ve hře a objeví se zde.\r
\r
worlds-backups = Zálohy ({ $count})\r
\r
worlds-backups-empty = Zatím žádné zálohy - použijte zálohu pro zip svět.\r
\r
worlds-open-backups = Otevřít složku záloh\r
\r
worlds-open-backups-title = Otevře složku záloh instance\r
\r
worlds-restore-title = Obnoví svět uvnitř { $name } zpět do složky s uložením\r
\r
worlds-restore-confirm-title = Obnovit tuto zálohu?\r
\r
worlds-restore-confirm = Obnovení světa uvnitř { $name } nahrazuje aktuální světovou složku se stejným názvem. Hra by neměla běžet.\r
\r
worlds-restore-done = Obnovil svět z { $name}.\r
\r
edit-resourcepacks = Balíčky zdrojů\r
\r
edit-resourcepacks-title = Balíčky zdrojů\r
\r
edit-resourcepacks-desc = Zabalte archivy v minecraft/resourcepacks, nejnovější.\r
\r
edit-shaderpacks = Balíčky shaderů\r
\r
edit-shaderpacks-title = Balíčky shaderů\r
\r
edit-shaderpacks-desc = Shader archivy v minecraft/shaderpacks, nejnovější.\r
\r
packs-installed = Nainstalováno ({ $count})\r
\r
packs-loading = Načítání balíčků…\r
\r
packs-empty = Zatím žádné balíčky — stáhněte si jeden z Modrinth nebo importujte .zip.\r
\r
packs-browse-packs = Procházet balíčky dokumentů v Modrint\r
\r
packs-browse-shaders = Procházet balíčky Shaderů v Modrintu\r
\r
packs-browse-title = Vyhledá Modrinth pro balíčky kompatibilní s tímto sestavením\r
\r
packs-add = Importovat .zip…\r
\r
packs-add-title = Vyberte archivy balíčků k importu\r
\r
packs-open-packs = Otevřít složku balíčků dokumentů\r
\r
packs-open-packs-title = Otevře složku zdrojových balíčků\r
\r
packs-open-shaders = Otevřít složku balíčků Shaderu\r
\r
packs-open-shaders-title = Otevře složku se shaderpacks\r
\r
packs-download = Stáhnout\r
\r
packs-download-title = Stahuje vybraný balíček do složky balíčků\r
\r
packs-downloaded = Staženo { $name}.\r
\r
packs-delete-confirm-title = Smazat tento balíček?\r
\r
packs-delete-confirm = Odstraní { $name } ze složky balíčků dobře.\r
\r
packs-fonts-confirm-title = Balíček zdrojů obsahuje písma\r
\r
packs-fonts-confirm =\r
    { $name } obsahuje { $count } { $count ->\r
        [one] font soubor\r
       *[other] font soubory\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 a novější může spustit kód ze škodlivého písma .ttf v balíčku zdrojů (Minecraft2Shell). Věřte pouze importování balíčků.\r
\r
packs-fonts-confirm-action = Přesto importovat\r
\r
packs-fonts-cancelled = Import zrušen: { $name } obsahuje fonty a nebyl zkopírován.\r
\r
screenshots-copy-image = Kopírovat obrázek\r
\r
screenshots-copy-path = Kopírovat cestu\r
\r
screenshots-copied-image = Obrázek zkopírován do schránky.\r
\r
screenshots-copied-path = Cesta zkopírována do schránky.\r
\r
screenshots-open-folder = Otevřít složku\r
\r
screenshots-copy-image-error = Snímek obrazovky ještě není načten.\r
\r
screenshots-preview-unavailable = Náhled není k dispozici\r
\r
logs-copy-log = Kopírovat protokol\r
\r
logs-copied-log = Protokol zkopírován do schránky.\r
\r
logs-empty-content = (prázdný soubor protokolu)\r
\r
logs-select-hint = Vyberte protokol nebo zprávu o selhání pro zobrazení obsahu.\r
\r
screenshots-delete-confirm-title = Smazat tento snímek obrazovky?\r
\r
screenshots-delete-confirm = Odstraní { $name } ze složky se snímky obrazovky dobře.\r
\r
screenshots-deleted = Snímek obrazovky byl smazán.\r
\r
edit-screenshots-title = Snímek obrazovky\r
\r
edit-screenshots-desc = Každý PNG v minecraftu/screenshotech jako poslední.\r
\r
edit-screenshots-loading = Načítání snímků obrazovky…\r
\r
edit-screenshots-empty = Zatím žádné snímky obrazovky - zmáčkněte F2 ve hře pro zachycení.\r
\r
edit-open-screenshots = Otevřít složku snímků obrazovky\r
\r
edit-open-screenshots-title = Otevře složku se snímky obrazovky\r
\r
edit-logs-title = Logy\r
\r
edit-logs-desc = Zaznamenejte soubory v minecraft/logs, nejnovější první. Live herní výstup se vykresluje v zásuvce konzoly.\r
\r
edit-logs-loading = Načítání logů…\r
\r
edit-logs-empty = Žádné soubory protokolů - protokoly se objeví po prvním spuštění.\r
\r
edit-open-log-title = Otevře tento soubor protokolu\r
\r
edit-open-console = Otevřít konzoli\r
\r
edit-open-logs = Otevřít složku protokolů\r
\r
edit-open-logs-title = Otevře složku protokolů\r
\r
edit-open-crash-reports = Hlášení o pádech\r
\r
edit-open-crash-reports-title = Otevře složku se zprávami o pádech\r
\r
edit-settings-title = Nastavení instance\r
\r
edit-settings-desc = Rozložení této instance na disku.\r
\r
edit-name = Název instance\r
\r
edit-name-desc = Zobrazovaný název v mřížce a kontextovém panelu; zůstává umístěn id složky.\r
\r
edit-game-folder = Herní složka: { $path}\r
\r
edit-mods-folder = Složka s mody: { $path}\r
\r
edit-icon-title = Ikona instance\r
\r
edit-icon-desc = Vyberte ikonu svazku spouštěče, Twemoji nebo vlastní obrázek.\r
\r
edit-change-icon = Změnit ikonu…\r
\r
edit-export-title = Exportovat\r
\r
edit-export-desc = .zip udržuje každý soubor doslov. A . wpack is the 7z pack of mods, configs, resource and shader packs — logs, crash reports and natives are přeskočen.\r
\r
edit-export-zip = Exportovat .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Varování (pokročilí uživatelé)\r
\r
edit-cleanroom-body = CleanroomMC běží 1.12.2 na moderním Javě (21+). Nepoužívejte ji, pokud nechcete pochopit, jak to funguje — je náchylné k pádům a podporuje to pouze omezený podsoubor módů Forge.\r
\r
edit-future = Přejmenování, přepínání zavaděče a java pro každou instanci přepíše půdu v pozdější etapě; použijte kontextový panel pro skupiny a kopie.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] je\r
       *[other] are\r
    } ještě není nainstalováno – doporučuje se pro váš profil přístupnosti. Požadované závislosti (např. Fabric API) nainstalujte automaticky.\r
\r
edit-assist-install = Instalovat doporučené módy usnadnění\r
\r
edit-assist-installing = Instalace…\r
\r
edit-assist-installed = Režimy usnadnění nainstalovány.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Vydání\r
\r
wizard-type-snapshots = Snímky\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Experimenty\r
\r
wizard-loader-none = Nic\r
\r
wizard-choose-icon = Vyberte ikonu instance\r
\r
wizard-change = Změnit\r
\r
wizard-icon = Ikona\r
\r
wizard-instance-name-version = Název instance ({ $version})\r
\r
wizard-instance-name = Název instance\r
\r
wizard-group = Skupina\r
\r
wizard-no-group = Žádná skupina\r
\r
wizard-loading-versions = Načítání seznamu verzí…\r
\r
wizard-retry = Opakovat\r
\r
wizard-type-release = Vydání\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Alfa\r
\r
wizard-type-experiment = Experimentální\r
\r
wizard-version = Verze\r
\r
wizard-released = Vydáno\r
\r
wizard-type = Typ\r
\r
wizard-latest = poslední\r
\r
wizard-no-versions = Tomuto filtru neodpovídají žádné verze.\r
\r
wizard-search = Hledat verze…\r
\r
wizard-shown = { $count } zobrazeno\r
\r
wizard-types = Typy\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Tento mod loader ještě není podporován.\r
\r
wizard-no-loader = Není vybrán žádný mod loader.\r
\r
wizard-horizon-note = Native Rust engine: spustí vanilla světy bez Javy, pomocí ověřeného obchodu s aktivy. Nastavte binární cestu horizontu v Nastavení > Horizon Engine před prvním spuštěním.\r
\r
wizard-cleanroom-title = Varování (pokročilí uživatelé)\r
\r
wizard-cleanroom-body = CleanroomMC běží 1.12.2 na moderním Javě (21+). Nepoužívejte ji, pokud nechcete pochopit, jak to funguje — je náchylné k pádům a podporuje to pouze omezený podsoubor módů Forge.\r
\r
wizard-cleanroom-version = Cleanroom běží pouze na Minecraft 1.12.2 — pro pokračování zvolte tuto verzi.\r
\r
wizard-legacy-warning = Starší Fabric cíle Minecraft { $version } a starší; novější verze by měly používat standardní Fabric.\r
\r
wizard-legacy-recommended = Minecraft { $version } předchází modernímu Fabric – Legacy Fabric je pro něj doporučený zavaděč.\r
\r
wizard-blind-notice = Upozornění na černý režim: Vanilla Minecraftu má vestavěnou narrator 3D světovou navigaci a blokovou kontrolu. Důrazně doporučujeme vybrat Fabric nebo Quilt s Minecraft Access.\r
\r
wizard-a11y-mods = Usnadnění módu\r
\r
wizard-a11y-installed = Nainstalováno ihned po vytvoření instance.\r
\r
wizard-a11y-qfapi = Řešení závislostí prostřednictvím QFAPI.\r
\r
wizard-loader-version = Verze Loader\r
\r
wizard-loading-builds = Načítání sestavení…\r
\r
wizard-build-placeholder = verze (prázdná = nejnovější stabilní)\r
\r
wizard-build-unavailable = Seznam sestavení není k dispozici – zadejte verzi.\r
\r
wizard-latest-stable = Nejnovější stabilní\r
\r
wizard-unstable = (nestabilní)\r
\r
wizard-help = Nápověda\r
\r
wizard-help-title = Otevře projekt README\r
\r
wizard-selected = Vybraný Minecraft { $version}\r
\r
wizard-pick = Vyberte verzi pro pokračování\r
\r
wizard-create-title = Vytvořit instanci\r
\r
wizard-creating = Vytváření…\r
\r
wizard-warning-icon = Instance vytvořena, ale ikonu nelze použít: { $error}\r
\r
wizard-warning-group = Instance vytvořena, ale nelze nastavit skupinu: { $error}\r
\r
wizard-warning-group-append = Skupinu nelze nastavit: { $error}\r
\r
wizard-warning-mod = Instance vytvořena, ale { $mod } nelze nainstalovat: { $error}\r
\r
wizard-warning-mod-append = { $mod } nemohl být nainstalován: { $error}\r
\r
wizard-platforms-aria = Zdroje instance\r
\r
wizard-custom = Vlastní\r
\r
wizard-import = Importovat\r
\r
wizard-import-title = Importovat archiv instance\r
\r
wizard-import-filter = Archivy instance\r
\r
wizard-import-note = Prozkoumejte Prism/MultiMC nebo CurseForge .zip, nebo .mrpack / .twpack, pak vyberte název instance a skupinu.\r
\r
wizard-import-url = Cesta k archivu nebo URL\r
\r
wizard-import-inspect = Kontrolovat\r
\r
wizard-import-inspecting = Kontrola…\r
\r
wizard-import-browse = Procházet…\r
\r
wizard-import-source-required = Nejprve vyberte archiv nebo vložte URL adresu.\r
\r
wizard-import-preview-hint = Prozkoumejte archiv pro náhled jeho formátu, verze Minecraftu a sběrače módů.\r
\r
wizard-import-format-prism = Prizmus / MultiMC\r
\r
wizard-import-format-curseforge = CurseForge\r
\r
wizard-import-format-modrinth = Modrý\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Textilie\r
\r
wizard-import-loader-quilt = Křepelka\r
\r
wizard-import-loader-forge = Forge\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Stará tkanina\r
\r
wizard-import-loader-cleanroom = Úklidový pokoj\r
\r
wizard-import-loader-horizon = Horizontální\r
\r
wizard-import-entries = { $count } soubory\r
\r
wizard-import-overrides = { $count } přepsá\r
\r
wizard-import-missing-title = Mody, které vyžadují ruční stahování\r
\r
wizard-import-missing-hint = Není nakonfigurován žádný CurseForge API klíč nebo autor blokuje stahování třetích stran. Otevřete každý projekt ve vašem prohlížeči a umístěte jars do složky s mody.\r
\r
wizard-import-open-mod = Otevřít projekt { $id}\r
\r
wizard-import-required = vyžadováno\r
\r
wizard-import-success = Importováno „{ $name}“.\r
\r
wizard-import-missing-status = { $count } módy stále vyžadují ruční stažení.\r
\r
wizard-import-finish = Dokončit\r
\r
wizard-import-install = Importovat instanci\r
\r
wizard-import-installing = Importuji…\r
\r
wizard-coming-soon = Již brzy\r
\r
wizard-soon = Brzy\r
\r
wizard-refresh = Aktualizovat\r
\r
wizard-refresh-versions-title = Znovu načíst seznam verzí Minecraftu\r
\r
wizard-refresh-loaders-title = Znovu načíst sestavení módu\r
\r
wizard-loader-none-label = Nic\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Horizont (Rust)\r
\r
wizard-unsupported-short = nepodporováno\r
\r
assist-minecraft-access-hint = Hlavní funkce: čtečka obrazovky a 3D prostorová navigace\r
\r
assist-sound-physics-hint = Volitelně: prostorová akustika a směrová ozvěna\r
\r
assist-echosight-hint = Směrový zvukový radar a prioritní titulky\r
\r
assist-subtitles-hint = Uvnitř světa směrové značky titulků\r
\r
assist-visible-sound-hint = Zvýraznění zvukových bloků ve světě\r
\r
assist-soundsight-hint = Vizuální hrozba kroužek a rozšířené titulky\r
\r
## Modrinth browser\r
\r
modrinth-title = Procházet a stahovat módy\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Kategorie\r
\r
modrinth-sort = Seřadit\r
\r
modrinth-sort-relevance = Význam\r
\r
modrinth-sort-downloads = Nejstahovanější\r
\r
modrinth-sort-updated = Nedávno aktualizované\r
\r
modrinth-sort-newest = Nejnovější\r
\r
modrinth-search = Hledat modifikace…\r
\r
browser-search-modrinth-mod = Hledat modifikace…\r
\r
browser-search-modrinth-resourcepack = Hledat balíčky moderních zdrojů…\r
\r
browser-search-modrinth-shader = Vyhledávání moderních stínů…\r
\r
browser-search-curseforge-mod = Hledat módy CurseForge…\r
\r
browser-search-curseforge-resourcepack = Hledat balíčky zdrojů CurseForge…\r
\r
browser-search-curseforge-shader = Hledat kurzseForge stínů…\r
\r
modrinth-searching = Vyhledávání Modrinth…\r
\r
modrinth-type-to-search = Zadejte hledání.\r
\r
modrinth-no-results = Žádné mody pro MC { $version }{ $loader } neodpovídají "{ $query}".\r
\r
modrinth-installed = nainstalováno\r
\r
modrinth-queued = ve frontě\r
\r
modrinth-by = by { $author } · { $downloads } stažení\r
\r
modrinth-by-author = od { $author}\r
\r
modrinth-download-count = { $downloads } stáhne\r
\r
modrinth-unknown-author = neznámé\r
\r
modrinth-select = Vyberte mód pro kontrolu.\r
\r
modrinth-version = Verze\r
\r
modrinth-loading-versions = Načítání verzí…\r
\r
modrinth-latest = Nejnovější ({ $version})\r
\r
modrinth-latest-compatible = Poslední kompatibilní\r
\r
modrinth-no-mods = Nebyly vybrány žádné mody\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } vybrán\r
\r
modrinth-clear = Vyčistit\r
\r
modrinth-review = Přezkoumat a potvrdit…\r
\r
modrinth-review-title = Fáze každého modu ve frontě plus jeho požadované závislosti pro potvrzení\r
\r
modrinth-filters = Filtry\r
\r
modrinth-selected-version = Vybraná verze\r
\r
modrinth-select-for-download = Vyberte ke stažení\r
\r
modrinth-remove-from-queue = Odebrat z fronty\r
\r
curseforge-key-required = CurseForge vyhledávání vyžaduje váš osobní API klíč.\r
\r
curseforge-key-hint = Přidejte ji do Nastavení → API klíče, nebo nainstalujte mody ručně: stáhněte si .jar ve vašem prohlížeči a poté použijte Přidat v záložce Mody.\r
\r
curseforge-install = Instalovat\r
\r
curseforge-installed = Nainstalováno { $name}.\r
\r
curseforge-imported = Importováno { $name } do složky modů.\r
\r
curseforge-blocked = Blokované stahování\r
\r
curseforge-fallback-title = Vyžadováno ruční stažení\r
\r
curseforge-fallback-desc = { $name } je zablokován pro přímou distribuci, takže jej spouštěč nemůže stáhnout. Otevřete jej ve vašem prohlížeči ke stažení, poté importujte stažený .jar.\r
\r
curseforge-open-browser = Otevřít v prohlížeči\r
\r
curseforge-import-jar = Importovat stažený .jar…\r
\r
modrinth-category-optimization = Optimalizace\r
\r
modrinth-category-utility = Nástroj\r
\r
modrinth-category-library = Knihovna\r
\r
modrinth-category-worldgen = Světová generace\r
\r
modrinth-category-accessibility = Přístupnost\r
\r
modrinth-category-technology = Technologie\r
\r
modrinth-category-adventure = Dobrodružství\r
\r
modrinth-category-decoration = Dekorace\r
\r
modrinth-category-mobs = Moby\r
\r
modrinth-category-equipment = Vybavení\r
\r
modrinth-category-food = Jídlo\r
\r
modrinth-category-storage = Úložiště\r
\r
modrinth-category-transportation = Přeprava\r
\r
modrinth-category-game-mechanics = Herní mechanika\r
\r
## Mod download review\r
\r
review-title = Potvrdit stažení\r
\r
review-desc = Chystáte se stáhnout následující mody — budou staženy pouze řádky se kontrolou.\r
\r
review-resolving = Řešení modů a jejich závislostí…\r
\r
review-mod = Mod\r
\r
review-version = Verze\r
\r
review-file = Soubor\r
\r
review-source = Zdroj\r
\r
review-size = Velikost\r
\r
review-required-by = vyžadováno { $mods}\r
\r
review-already-installed = již nainstalováno\r
\r
review-selection = Váš výběr\r
\r
review-advisory = Přeskočeno: { $note}\r
\r
review-empty = Fronta je prázdná.\r
\r
review-downloading =\r
    Stahování { $count } { $count ->\r
        [one] souboru\r
       *[other] souborů\r
    }…\r
\r
review-will-download = { $selected } z { $total } se stáhne\r
\r
review-back = Zpět\r
\r
review-confirm = Potvrdit a stáhnout\r
\r
review-confirm-button = Stahování…\r
\r
review-confirm-title = Stahuje každý zaškrtnutý soubor (SHA-1 ověřeno) do složky modů této instance\r
\r
review-downloaded =\r
    Stáhnuto { $count } { $count ->\r
        [one] soubor modů\r
       *[other] souborů modů\r
    }.\r
\r
review-download-failed = Stahování selhalo: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Čtení balíčku…\r
\r
install-instance-name = Název instance\r
\r
install-busy = Instalace…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Funguje stahování balíčku a přepisuje jej do nové instance\r
\r
install-files = { $count } soubory\r
\r
install-downloaded-title = { $downloads } stažen, { $overrides } přepsání extrahováno\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (nejnovější stabilní)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Čtení balíčku…\r
\r
twpack-desc = Sbalit lodní mody, konfigurace, balíčky zdrojů a stínovací balíčky – nikdy nelogovat, hlásit pády nebo nativce. Každá cesta archivu je ověřena před rozbalováním.\r
\r
twpack-import-busy = Importuji…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Ověřuje každou cestu archivu a pak extrahuje do nové instance\r
\r
twpack-entries = { $count } položky\r
\r
## Icon picker\r
\r
icons-title = Ikona instance\r
\r
icons-close = Zavřít\r
\r
icons-close-aria = Zavřít výběr ikony\r
\r
icons-sources-aria = Zdroje ikon\r
\r
icons-tab-prism = Prismus / volnost\r
\r
icons-tab-legacy = Klasické (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Vlastní obrázek…\r
\r
icons-choose-aria = Vyberte ikonu instance\r
\r
icons-custom-desc = Vyberte si z disku PNG, JPG, SVG, WEBP nebo ICO. Soubor je zkopírován do adresáře instance, takže instance zůstane soběstačná.\r
\r
icons-copying = Kopírování…\r
\r
icons-choose-file = Vybrat soubor…\r
\r
## Accent picker\r
\r
accent-builtin = vestavěný\r
\r
accent-preset-title = { $name } zvýraznění\r
\r
accent-preset-aria = { $name } zvýrazňující barva\r
\r
accent-custom = Vlastní barva zvýraznění\r
\r
accent-hex = hexadecimální hodnota zvýraznění\r
\r
accent-invalid = neplatný hex\r
\r
accent-live = živý náhled\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = Náhled 3D není k dispozici\r
\r
skin-outer-toggle = Přepnout vnější vrstvu poklopu\r
\r
skin-outer = Vnější vrstva: { $state}\r
\r
## Servers\r
\r
servers-title = Servery & P2P\r
\r
servers-new = Nový server\r
\r
servers-scanning = Skenování serverů…\r
\r
servers-empty-title = Zatím žádné místní servery\r
\r
servers-empty-body = Vytvořte si jeden s průvodcem – Vanilla, Paper, Purpur, Fabric nebo Rust-native PumpkinMC.\r
\r
server-state-running = Běh\r
\r
server-state-starting = Začíná\r
\r
server-state-stopping = Zastavování\r
\r
server-state-stopped = Zastaveno\r
\r
server-connect = Minekube připojení\r
\r
server-tunnel-active = Tunel je aktivní\r
\r
server-waiting-endpoint = Čekání na koncový bod…\r
\r
server-offline = Offline\r
\r
server-copy-share = Kopírovat odkaz na sdílení\r
\r
server-start-tunnel = Začněte aktivovat tunel\r
\r
server-reinstall-connect = (Re)install Connect plugin\r
\r
server-offline-notice = Poznámka k offline serveru: S online-mode=false se může kdokoliv připojit pomocí libovolného uživatelského jména nebo UUID správce obsahu.\r
\r
server-install-authme = Instalovat AuthMeReloaded (Doporučeno pro Offline servery)\r
\r
server-graceful-stop = Slavná přestavba\r
\r
server-start = Začít\r
\r
server-restart = Restartovat\r
\r
server-open-folder = Otevřít složku\r
\r
server-edit-properties = Upravit vlastnosti\r
\r
server-delete = Vymazat\r
\r
server-no-output = Zatím žádný výstup – spusťte server.\r
\r
server-console-running = příkaz konzole…\r
\r
server-console-stopped = nejprve spusťte server\r
\r
server-props-aria = Upravit vlastnosti serveru\r
\r
server-props-title = server.properties — { $id}\r
\r
server-props-saved = Vlastnosti byly uloženy - pro použití restartujte server.\r
\r
server-action-failed = Akce serveru selhala\r
\r
server-save-failed = Uložení se nezdařilo\r
\r
server-authme-installed = AuthMeReloaded nainstalován do pluginů/.\r
\r
server-connect-installed = Minekube Connect plugin nainstalován do pluginů/.\r
\r
server-share-copied = Sdílet zkopírovanou adresu — pošlete ji svým přátelům!\r
\r
server-share-copy-failed = Kopírování selhalo — vyberte adresu ručně.\r
\r
server-delete-title = Smazat server?\r
\r
server-delete-message = Tím se odstraní adresář serveru a každý soubor uvnitř něj.\r
\r
server-created = Server { $name } byl vytvořen.\r
\r
server-orphaned-badge = Osiřelé (Running)\r
\r
server-kill-orphaned = Ukončit Osiřelý proces\r
\r
server-connect-status-disabled = Zakázáno\r
\r
server-connect-instructions = Přátelé se připojili k internetu prostřednictvím sdílené adresy při běhu serveru - žádná přeposílání portu. Adresa vypadá jako vaše jméno.connect.minekube.net.\r
\r
server-connect-enable = Povolit připojení\r
\r
server-connect-disable = Zakázat připojení\r
\r
server-connect-install = Instalovat plugin\r
\r
server-connect-remove = Odstranit připojení\r
\r
server-connect-enabled-toast = Minekube Connect povoleno - zásuvný modul se nainstaluje při příštím spuštění serveru.\r
\r
server-connect-disabled-toast = Minekube Connect zakázáno.\r
\r
server-connect-removed = Minekube Connect plugin odstraněn.\r
# server control panel\r
\r
servers-manage = Spravovat\r
\r
server-tab-console = Konzole\r
\r
server-tab-files = Soubory\r
\r
server-tab-properties = Vlastnosti\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Zálohy\r
\r
server-tab-network = Síť\r
\r
server-metric-cpu = CPU\r
\r
server-metric-memory = Paměť\r
\r
server-metric-disk = Disk\r
\r
server-metric-uptime = Doba provozu\r
\r
server-metric-state = Stát\r
\r
server-metric-disk-hint = Celková velikost složky serveru.\r
\r
server-address-label = Adresa serveru\r
\r
server-address-copied = Adresa serveru byla zkopírována.\r
\r
server-copy-address = Kopírovat adresu serveru\r
\r
server-props-native-hint = Domácí servery uchovávají svůj port v Pumpkin.toml – zde je použit pouze port serveru.\r
\r
server-startup-preview = Příkaz spuštění\r
\r
server-startup-memory-min = Min. paměť (MiB)\r
\r
server-startup-memory-max = Maximální paměť (MiB)\r
\r
server-startup-port = Přístav\r
\r
server-startup-jvm-flags = Vlastní JVM vlajky\r
\r
server-startup-jvm-hint = Prostor oddělený; vložen před znaky paměti.\r
\r
server-startup-java = Běh Javy\r
\r
server-startup-java-hint = Prázdné vybere nejlepší automaticky rozpoznaný běh verze serveru.\r
\r
server-startup-eula = Automaticky přijmout EULA\r
\r
server-startup-eula-hint = Napíše eula=true=při startu; vypíše přijímání dokud neupravíte eula.txt.\r
\r
server-startup-running-block = Zastavit server před úpravou jeho spuštění.\r
\r
server-startup-saved = Spuštění uloženo - aplikováno při příštím spuštění.\r
\r
server-files-name = Název\r
\r
server-files-size = Velikost\r
\r
server-files-modified = Upraveno\r
\r
server-files-new-folder = Nová složka\r
\r
server-files-folder-name = Název složky\r
\r
server-files-folder-created = Složka vytvořena.\r
\r
server-files-upload = Nahrát soubory\r
\r
server-files-uploaded = { $count } byly nahrány.\r
\r
server-files-archive = Archivovat vybrané\r
\r
server-files-archived = Archivováno do { $name}\r
\r
server-files-delete-selected = Odstranit vybrané\r
\r
server-files-delete-confirm = Smazat vybrané položky { $count}?\r
\r
server-files-deleted = { $count } položka(y) smazána.\r
\r
server-files-not-editable = Zde lze upravit pouze textové konfigurace — použijte Otevřenou složku pro ostatní soubory.\r
\r
server-files-empty = Tato složka je prázdná.\r
\r
server-files-editor-title = Textový editor\r
\r
server-files-unsaved = Neuložené změny\r
\r
server-files-discard = Zahodit\r
\r
server-files-saved = Soubor uložen.\r
\r
server-backups-desc = Zálohuje zip svět a identitu do složky záloh serveru.\r
\r
server-backups-create = Vytvořit zálohu\r
\r
server-backups-created = Vytvořeno\r
\r
server-backups-created-toast = Záloha vytvořena.\r
\r
server-backups-empty = Zatím žádné zálohy.\r
\r
server-backups-restore = Obnovit zálohu?\r
\r
server-backups-restore-confirm = Obnovit { $name } přes aktuální soubory serveru?\r
\r
server-backups-restored = Zálohování obnoveno - restartujte server, aby se použil.\r
\r
server-backups-delete-confirm = Smazat { $name}?\r
\r
server-network-connect-desc = Minekube Connect dává tomuto serveru veřejnou adresu pro sdílení. Povolte ji ve vývojářském průvodci.\r
\r
## New server wizard\r
\r
newserver-title = Nový server\r
\r
newserver-aria = Nový server\r
\r
newserver-step1 = Vyberte software serveru.\r
\r
newserver-checking = Kontrola dostupných verzí…\r
\r
newserver-cpu = Cíl hostitele CPU: { $target } — nativní sestavení jsou shodné s ním ({ $label}).\r
\r
newserver-step2 = Vyberte verzi pro { $software}.\r
\r
newserver-fetching = Načítání verzí…\r
\r
newserver-step3 = Název, přístav a paměť.\r
\r
newserver-name = Název serveru\r
\r
newserver-name-placeholder = Můj server\r
\r
newserver-port = Přístav\r
\r
newserver-memory = Paměť: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = Maximální počet paměti je nižší než min - vlajka je přeskočena.\r
\r
newserver-step4 = Kdo může vstoupit na server?\r
\r
newserver-local = Pouze místní\r
\r
newserver-local-desc = LAN a localhost – žádný tunel.\r
\r
newserver-connect = Povolit Minekube Connect tunel\r
\r
newserver-connect-desc = Přátelé se připojují k internetu bez přesměrování portů (connect.minekube.com).\r
\r
newserver-offline = Offline režim (online-mode=false)\r
\r
newserver-offline-desc = Umožňuje trhliny / klienty třetích stran. TwilightMC doporučuje AuthMeReloaded pro tyto servery.\r
\r
newserver-offline-warning = Upozornění na Offline server: S online-mode=false se může kdokoliv připojit pomocí libovolného uživatelského jména nebo UUID správce obsahu. Poté můžete kliknout na tlačítko AuthMeReloaded z karty serveru.\r
\r
newserver-create = Vytvořit server\r
\r
newserver-creating = Vytváření…\r
\r
newserver-next-networking = Další: Síť\r
\r
newserver-next = Další\r
\r
newserver-back = Zpět\r
\r
software-paper-note = Vysoký výkon serveru Bukkkit\r
\r
software-purpur-note = Papírové vidlice, maximální konfigurovatelnost\r
\r
software-vanilla-note = Oficiální Mojang server\r
\r
software-fabric-note = Lehký mód zavaděč\r
\r
software-pumpkin-note = Vícenásobný nativní server\r
\r
software-velocity-note = Moderní proxy (bez světa)\r
\r
software-forge-note = Nakladač modů – automatický instalátor\r
\r
software-neoforge-note = Nahrávač modů, automatický instalátor\r
\r
software-steel-note = Nativní server, automatické stahování\r
\r
## BareBones gate\r
\r
barebones-title = Šablona BareBones je povinná\r
\r
barebones-aria = Šablona BareBones je povinná\r
\r
barebones-message = CleanroomMC vyžaduje bezpečné zavedení 1.12.2 šablony BareBones (pokoje) módy (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy).\r
\r
barebones-install = Instalovat základní mody z Modrinth — není potřeba žádný klíč\r
\r
barebones-install-note = Fugue, MixinBooter, Konfigurace kdykoliv pro 1.12.2 (zcizení)\r
\r
barebones-import = Importovat stažené .zip…\r
\r
barebones-import-note = CurseForge balíček (manifest.json + přepsání/)\r
\r
barebones-open = Otevřít BareBones šablonu na CurseForge\r
\r
barebones-open-note = Stáhněte sem zip a poté ho importujte výše\r
\r
barebones-scalar = Scalar Legacy je pouze CurseForge: Instalace jedním kliknutím pokrývá další tři a brána bez něj.\r
\r
barebones-close = Zavřít\r
\r
barebones-launch = Spustit 1.12.2\r
\r
barebones-installed =\r
    Nainstalováno { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy je pouze CurseForge-a byla přeskočena — brána je bez ní spokojena. Importujte kompletní BareBones zip, pokud chcete.\r
\r
barebones-imported =\r
    Importováno { $name } { $version }: { $count } { $count ->\r
        [one] přepsat soubor\r
       *[other] přepsat soubory\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] listed mod file byl\r
       *[other] listed mod soubory byly\r
    } nestaženy — přidejte CurseForge API klíč v Nastavení > API klíče, abyste je mohli automaticky stáhnout.\r
\r
barebones-import-filter = CurseForge modpack\r
\r
barebones-import-title = Importovat zip modpack z CurseForge\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Sem přetáhněte .mrpack nebo .twpack\r
\r
install-modpack-or-paste = nebo vložte svou cestu / URL níže\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack | https://modrinth.com/…\r
\r
install-modpack-installing = Instalace…\r
\r
install-modpack-install = Nainstalovat .mrpack\r
\r
delete-title = Odstranit instanci\r
\r
delete-body = Smazat { $name } a všechny jeho herní soubory?\r
\r
delete-move-trash = Přesunout do koše\r
\r
delete-move-trash-title = Přesune složku do .twilight-koše vedle root instancí\r
\r
delete-permanently = Trvale odstranit\r
\r
delete-permanently-title = Trvale odstraňuje tento adresář instance\r
\r
prompt-rename-title = Přejmenovat instanci\r
\r
prompt-rename-message = Vyberte nové zobrazované jméno pro { $name}.\r
\r
prompt-rename-placeholder = Název instance\r
\r
prompt-rename-confirm = Přejmenovat\r
\r
dialog-export-instance = Exportovat instanci\r
\r
dialog-export-twpack = Exportovat instanci jako .twpack\r
\r
dialog-export-zip = Export instance jako .zip\r
\r
filter-zip-archive = Archiv Zip\r
\r
filter-twilight-pack = Soumrak\r
\r
filter-images = Obrázky\r
\r
filter-mods = Modifikace\r
\r
edit-add-mods-title = Přidat mody\r
\r
dev-warning-banner = Nepodporovaný / Vývojářský režim: Nepodepsané vývojářské sestavení, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 a --developer-single-player nejsou podporovány a mohou narušit světy nebo přerušit úspory.\r
\r
dev-copy-command-unredacted = Kopírovat příkaz pro spuštění bez redakce (obsahuje tokens)\r
\r
dev-copied-command-unredacted = Neupravený spouštěcí příkaz byl zkopírován - udržujte ho v soukromí.\r
\r
dev-unredacted-warning = Tento příkaz obsahuje tokeny živé relace. Zkopírujte jej pouze pro lokální ladění a nikdy jej nesdílejte.\r
\r
dev-provenance = Provincie\r
\r
settings-dev-horizon = Označky pro vývojáře programu Horizont\r
\r
settings-dev-horizon-desc = Tyto vlajky ovlivňují pouze spuštění programu Horizont (native Rust) a jsou vstřikovány pouze v případě, že je povolen vývojářský režim.\r
\r
settings-dev-horizon-offline = Nastavit HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)\r
\r
settings-dev-horizon-single-player = Pass --developer-single-player\r
\r
settings-dev-horizon-allow-unsigned = Povolit nepodepsané nebo místní vestavěné binary Horizontu ze zdroje\r
\r
settings-dev-rss = Spouštěč proces RSS\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Poslední fáze spuštění\r
\r
settings-dev-phase-preflight = Předlétat\r
\r
settings-dev-phase-assets = Aktiva\r
\r
settings-dev-phase-natives = Nativci\r
\r
settings-dev-phase-spawn = Vejce\r
\r
settings-dev-phase-total = Celkem\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Zatím není měřeno žádné vypouštění.\r
\r
settings-dev-history = Historie spuštění vývojáře\r
\r
settings-dev-history-desc = Zakázaný protokol provenience pro spuštění ve vývojářském režimu.\r
\r
settings-dev-history-clear = Vymazat historii\r
\r
settings-dev-history-clear-confirm = Vymazat všechny nahrávané vývojáře?\r
\r
settings-dev-history-cleared = Historie spuštění vývojáře vymazána.\r
\r
settings-dev-history-empty = Žádný vývojář nezaznamenal.\r
\r
settings-dev-history-flags = Vlajky\r
\r
settings-dev-config-redacted = Citlivé klíče a žetony jsou automaticky opraveny.\r
\r
dev-mode-tap-hint = Pro odemknutí vývojářského režimu klepněte na { $remaining}.\r
\r
dev-mode-disabled = Vývojářský režim zakázán.\r
\r
dev-mode-active = Vývojářský režim\r
\r
dev-mode-badge = Vývojář\r
\r
settings-dev-master = Povolit režim vývojáře aplikací\r
\r
settings-dev-master-desc = Hlavní přepínač pro diagnostiku, indikátory ladění a provenienci vývojáře programu Horizont a okamžité vypnutí skrývá každý vývojářský nástroj.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Pracovní prostor v{ $version}\r
\r
about-host = Hostitel { $os } / { $arch}\r
\r
about-updates-title = Aktualizace\r
\r
about-updates-desc = Aktualizace jsou vždy vaší volbou: TwilightMC nikdy neprovádí anketu na pozadí nebo bez vašeho kliknutí nic neinstaluje.\r
\r
about-updates-deferred = Ruční tlačítko "Zkontrolovat aktualizace" je na předbetní mapě. Do té doby použijte stránku release pro kontrolu značek a kontrolních součtů.\r
\r
about-update-channel = Aktualizovat kanál\r
\r
about-update-check = Zkontrolovat aktualizace\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Aktuální verze: { $version}\r
\r
about-update-latest = Poslední na { $channel }: { $tag}\r
\r
about-update-newer = Je k dispozici novější verze.\r
\r
about-update-current-ok = Na tomto kanálu jsi aktuální.\r
\r
about-update-open = Otevřít stránku s vydáním\r
\r
about-update-notes = Poznámky k vydání\r
\r
about-update-error = Kontrola aktualizací selhala: { $error}\r
\r
about-update-checksums = Ověřte kontrolní sums.sha256 před spuštěním staženého sestavení.\r
\r
about-channels-title = Přehled kanálů\r
\r
about-channel-stable = Stabilní\r
\r
about-channel-stable-desc = Plně podporované vydání; opravy chyb jsou pouze na nejnovější verzi Stable minor.\r
\r
about-channel-star = Hvězdička (Beta)\r
\r
about-channel-star-desc = Feature-complete freeze z beta větve; pouze opravy chyb a leštění území tam.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Rychle se pohybující sestavení náhledu; formáty a vlajky se mohou mezi verzemi měnit.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Rolovací stavba z hlavy, vyměňovaná při každém tlačení; nikdy neupravená.\r
\r
about-ecosystem-title = Ekosystém & podpora\r
\r
about-link-issues = Nahlásit chybu\r
\r
about-link-crowdin = Překlady Crowdin\r
\r
about-link-cas = twilight-cas na crates.io\r
\r
about-link-discord = Discord komunita\r
\r
about-support-title = Dobrovolná podpora\r
\r
about-support-desc = TwilightMC je zdarma, bez reklam a telemetrie: kosmetika se nikdy neprodává. Ko-fi příspěvky jsou dobrovolné a směřují k budoucím nákladům na podepisování kodexu.\r
\r
about-security-title = Zabezpečení a licence\r
\r
about-security-desc = Binary jsou nepodepsané. Ověřte stažení proti checksums.sha256 a reprodukujte je z veřejných GitHub akcí před spuštěním.\r
\r
about-license-desc = Víceúrovňové licencování: bedny pro služby (včetně twilight-cas) jsou Apache-2.0; spouštěč a bedny aplikací jsou AGPL-3.0 nebo novější.\r
\r
about-credits-desc = Kredity: Prismus Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin a Twitter Twemoji (CC-BY 4.0); díky cheryy_on_top a mimoji inspiraci pro přístupnost hluku.\r
\r
about-credits-discord = Sabatank Discord\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Automatické stahování Java\r
\r
settings-java-autodownload-desc = Stáhněte si ověřený JDK/JRE od oficiálních prodejců do složky nakonfigurovaného Java Runtimes . Zveřejněné kontrolní součty jsou ověřeny před extrakcí.\r
\r
java-download-major = Verze Java\r
\r
java-download-action = Stáhnout a nainstalovat\r
\r
java-download-working = Stahování Java { $major}.\r
\r
java-download-done = Nainstalováno Java { $major }: { $path}\r
\r
java-download-error = Stahování selhalo: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Anonymní zprávy o pádech\r
\r
settings-crash-desc = Ve výchozím nastavení vypnuto. Nic není shromažďováno nebo odesláno na pozadí. Pád otevře náhled červené zprávy a vy se rozhodnete, zda ji zkopírujete, otevřete problém nebo jej pošlete.\r
\r
settings-crash-enabled = Povolit náhledy hlášení o selhání\r
\r
settings-crash-prompt = Zeptat se před odesláním zprávy o selhání\r
\r
settings-crash-endpoint = Nahlásit koncový bod\r
\r
settings-crash-endpoint-hint = Volitelný koncový bod HTTPS použitý tlačítkem Odeslat.\r
\r
settings-crash-saved = Nastavení hlášení o pádu uloženo.\r
\r
crash-title = Zpráva o pádu (anonymizovaná)\r
\r
crash-warning = Zkontrolujte každý řádek níže. Nic není odesláno dokud neklepnete na tlačítko Odeslat.\r
\r
crash-no-endpoint = Není nakonfigurován žádný koncový bod – zkopírujte zprávu nebo otevřete problém.\r
\r
crash-disable = Již se neptat\r
\r
crash-copy = Kopírovat report\r
\r
crash-copied = Zkopírováno do schránky.\r
\r
crash-issues = Otevřít systém úkolů\r
\r
crash-send = Odeslat zprávu\r
\r
## Developer debug protocol\r
\r
crash-sending = Odesílání…\r
\r
crash-sent = Zpráva odeslána.\r
\r
crash-error = Odeslání selhalo: { $error}\r
\r
crash-close = Zavřít\r
\r
header-back-home = Zpět na domovskou stránku\r
\r
nav-back-home-title = Zpět na domovskou stránku\r
\r
client-oneclient-attribution = Komunitní modpack od Polyfrost • Nalezeno přes Modrinth\r
\r
client-oneclient-attribution-polyfrost = Komunitní modpack. Polyfrost • Nalezeno z Polyfrost CDN\r
\r
client-oneclient-mc-version = Verze Minecraftu\r
\r
client-oneclient-fetching = Načítání OneClient verze…\r
\r
client-oneclient-fetching-detail = Čtení podepsaného katalogu z Modrint\r
\r
client-oneclient-refresh = Obnovit katalog OneClient\r
\r
client-oneclient-empty = Žádné OneClient verze nejsou momentálně k dispozici.\r
\r
client-oneclient-install = Instalovat a spustit\r
\r
client-oneclient-installing = Instalace…\r
\r
client-oneclient-update = Aktualizovat a spustit\r
\r
client-oneclient-installed = Nainstalováno { $name}\r
\r
client-twilightmc-client-title = Modpack TwilightMC klient\r
\r
client-twilightmc-client-desc = Oficiální vanilla+ optimalizace & HUD suite\r
\r
client-twilightmc-client-coming-soon = Již brzy\r
\r
## Accounts\r
\r
settings-wallpaper = Tapeta\r
\r
settings-wallpaper-desc = Zobrazit pozadí za launcherem: vyberte propojenou scénu nebo použijte vlastní obrázek.\r
\r
settings-wallpaper-none = Žádná tapeta\r
\r
settings-wallpaper-custom = Vlastní obrázek\r
\r
settings-wallpaper-choose-image = Vybrat obrázek\r
\r
settings-wallpaper-remove = Odstranit tapetu\r
\r
settings-wallpaper-dim = Síla potahů\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Dusek\r
\r
settings-wallpaper-preset-ocean = Oceán\r
\r
settings-wallpaper-preset-forest = Lesy\r
\r
settings-emoji-pack = Balíček Emoji\r
\r
settings-emoji-pack-desc = Umělecká díla používaná pro emoji napříč odpalovacím zařízením. Chybějící glyfy se vrátí zpět na Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Twitter artwork · výchozí\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google artwork · plochá barva\r
\r
emoji-pack-fluent-3d = Fluor 3D\r
\r
emoji-pack-hint-fluent-3d = Ukázka Microsoft · glosovat 3D\r
\r
emoji-pack-fluent-color = Barva Fluent\r
\r
emoji-pack-hint-fluent-color = Microsoft artwork · plochá barva\r
\r
emoji-pack-fluent-flat = Fluent rovný\r
\r
emoji-pack-hint-fluent-flat = Microsoft artwork · minimální plochá\r
\r
emoji-pack-fluent-high-contrast = Fluidní vysoký kontrast\r
\r
emoji-pack-hint-fluent-high-contrast = Microsoft artwork · tučný kontrast\r
\r
cas-stats-reflinks = Reflinks: { $count}\r
\r
cas-stats-hardlinks = Hardlinks: { $count}\r
\r
cas-stats-junctions = Junkce: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Kopíry: { $count}\r
\r
server-tab-overview = Přehled\r
\r
server-tab-analytics = Analytici\r
\r
server-tab-filesystem = Souborový systém\r
\r
server-tab-snapshots = Snímky\r
\r
server-tab-schedules = Plány\r
\r
server-tab-resources = Zdroje\r
\r
server-tab-settings = Nastavení\r
\r
server-tab-activity = Aktivita\r
\r
server-overview-loader = Loader\r
\r
server-overview-software = Programové vybavení\r
\r
server-overview-version = Verze\r
\r
server-overview-java = Běh Javy\r
\r
server-overview-java-auto = Automaticky rozpoznáno\r
\r
server-overview-port = Přístav\r
\r
server-overview-disk-of = z { $total}\r
\r
server-overview-recent = Poslední aktivita\r
\r
server-overview-no-activity = Zatím nebyla zaznamenána žádná aktivita.\r
\r
server-analytics-desc = Živé vzorky během běhu serveru; historie je uchována pro tuto relaci.\r
\r
server-analytics-cpu = CPU\r
\r
server-analytics-memory = Paměť (MiB)\r
\r
server-analytics-disk = Disk\r
\r
server-analytics-uptime = Doba provozu\r
\r
server-analytics-samples = { $count } vzorky\r
\r
server-analytics-avg = Průměr\r
\r
server-analytics-peak = vrchol\r
\r
server-analytics-session = relace\r
\r
server-analytics-empty-title = Zatím žádné vzorky\r
\r
server-analytics-empty = Spusťte server pro sběr živých procesorů, paměti, disku a vzorků.\r
\r
server-snapshots-desc = Lehká \`snapshots/\` bod-in-time snapshoty (verze, velikost, časové značky, rozdíl, odlišná od \`backups/\`.\r
\r
server-snapshots-create = Vytvořit snímek\r
\r
server-snapshots-created-toast = Snímek byl vytvořen.\r
\r
server-snapshots-empty = Zatím žádné snímky.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Obnovit { $name } přes aktuální soubory serveru?\r
\r
server-snapshots-restored = Snímek obnoven - pro použití restartujte server.\r
\r
server-snapshots-delete-confirm = Smazat { $name}?\r
\r
server-schedules-desc = Opakování úloh, které spouštěč při spuštění serveru.\r
\r
server-schedules-add = Přidat plán\r
\r
server-schedules-empty = Zatím žádné plány.\r
\r
server-schedules-action = Akce\r
\r
server-schedules-command = Odeslat příkaz konzole\r
\r
server-schedules-snapshot = Vytvořit snímek\r
\r
server-schedules-restart = Restartovat server\r
\r
server-schedules-command-label = Příkaz konzole\r
\r
server-schedules-interval = Každé (sekundy)\r
\r
server-schedules-interval-hint = Minimálně 10 sekund.\r
\r
server-schedules-enabled = Povoleno\r
\r
server-schedules-run-now = Spustit nyní\r
\r
server-schedules-executed = Plánování provedeno.\r
\r
server-schedules-created = Plán byl přidán.\r
\r
server-schedules-deleted = Rozvrh odstraněn.\r
\r
server-schedules-needs-command = Zadejte příkaz konzole pro odeslání.\r
\r
server-schedules-never = Nikdy\r
\r
server-schedules-on = Zapnuto\r
\r
server-schedules-off = Vypnuto\r
\r
server-schedules-toggle = Přepnout tento plán\r
\r
server-schedules-delete-confirm = Smazat plán { $action}?\r
\r
server-schedules-col-action = Akce\r
\r
server-schedules-col-interval = Interval\r
\r
server-schedules-col-last = Poslední spuštění\r
\r
server-schedules-col-state = Stát\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Naplánuje palbu pouze během běhu serveru.\r
\r
server-resources-desc = Nastavení vizuálního serveru a nainstalovaných pluginů/modů.\r
\r
server-resources-config = Konfigurace serveru\r
\r
server-resources-port = Přístav\r
\r
server-resources-max-players = Maximální počet hráčů\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Obtížnost\r
\r
server-resources-gamemode = Herní mód\r
\r
server-resources-online-mode = Online režim\r
\r
server-resources-online-hint = Online režim odmítá neověřené klienty. Vypnutí vyžaduje AuthMeReloaded.\r
\r
server-resources-saved = Konfigurace uložena - pro použití restartujte server.\r
\r
server-resources-content = Pluginy a mody\r
\r
server-resources-content-empty = Nejsou nainstalovány žádné .jar soubory.\r
\r
server-resources-content-hint = Přepnout jar pro povolení nebo zakázání; importovat skutečné jary pro přidání obsahu.\r
\r
server-resources-import = Importovat .jar\r
\r
server-resources-imported = { $count } jar(s) importováno.\r
\r
server-resources-enabled = Povoleno\r
\r
server-resources-disabled = Zakázáno\r
\r
server-resources-folder = Složka\r
\r
server-settings-identity = Identita serveru\r
\r
server-settings-name = Název serveru\r
\r
server-settings-name-hint = Přejmenování přesunuje složku serveru - nejdříve zastavte server.\r
\r
server-settings-rename = Přejmenovat\r
\r
server-settings-renamed = Server přejmenován.\r
\r
server-settings-maintenance = Údržba\r
\r
server-settings-auto-eula = Automaticky přijmout EULA\r
\r
server-settings-auto-eula-hint = Napíše eula=true na každém začátku.\r
\r
server-settings-orphan-none = Žádný osiřelý proces.\r
\r
server-settings-orphan-clean = Vyčistit sirotka\r
\r
server-settings-danger = Nebezpečná zóna\r
\r
server-settings-delete-hint = Odstraní adresář serveru a každý soubor uvnitř něj.\r
\r
server-activity-desc = Trvalý záznam o akcích spouštěče pro tento server (posledních 200 položek).\r
\r
server-activity-empty = Zatím nebyla zaznamenána žádná aktivita.\r
\r
server-activity-col-time = Čas\r
\r
server-activity-col-event = Událost\r
\r
server-activity-col-detail = Detail\r
\r
server-activity-refresh = Aktualizovat\r
\r
server-activity-started = Server spuštěn\r
\r
server-activity-stopped = Server zastaven\r
\r
server-activity-killed = Server ukončen\r
\r
server-activity-orphan_cleaned = Osiřelé vyčištěné\r
\r
server-activity-command = Příkaz odeslán\r
\r
server-activity-snapshot_created = Snímek vytvořen\r
\r
server-activity-snapshot_restored = Snímek obnoven\r
\r
server-activity-file_modified = Soubor upraven\r
\r
server-activity-file_uploaded = Soubor nahrán\r
\r
server-activity-schedule_executed = Plán byl proveden\r
\r
server-activity-schedule_failed = Rozvrh selhal\r
\r
server-activity-renamed = Server přejmenován\r
\r
server-activity-eula = Nastavení EULA bylo změněno\r
\r
about-link-tangled = Tangled zrcadlo (pouze pro čtení)\r
\r
about-credits-emoji = Emoji artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) a Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Automaticky stahovat...\r
\r
java-download-vendor = Dodavatel\r
\r
java-download-image-type = Typ balíčku\r
\r
nav-home = Domů\r
\r
page-home-title = Domů\r
\r
page-home-subtitle = Vaše knihovna na pohled\r
\r
home-eyebrow = TwilightMC Launcher\r
\r
home-welcome = Vítejte zpět, { $name}\r
\r
home-welcome-guest = Vítejte v TwilightMC\r
\r
home-resume-hint = Vaše poslední relace: { $name}\r
\r
home-resume-empty = Vyberte instanci, abyste mohli začít hrát\r
\r
home-resume-title = Spustit poslední přehrávanou instanci\r
\r
home-resume = Pokračovat v posledním hraní\r
\r
home-recent = Přeskočit zpět\r
\r
home-open-library = Otevřít knihovnu\r
\r
home-play = Hrát\r
\r
home-open = Otevřít\r
\r
home-open-title = Otevřít složku instance\r
\r
home-never-played = Nikdy nehraje\r
\r
home-playtime-minutes = { $count } min hráno\r
\r
home-playtime-hours = { $count } h přehrál\r
\r
home-no-recent = Zatím žádné nedávno přehrávané instance. Přidejte jednu z knihovny a začněte.\r
\r
home-discover = Objevte na Modrint\r
\r
home-discover-desc = Populární komunitní projekty, načteny na požádání. Žádné reklamy, žádný sponzor.\r
\r
home-filter-mods = Modifikace\r
\r
home-filter-modpacks = Modpacky\r
\r
home-discover-loading = Načítání projektů…\r
\r
home-discover-offline = Offline – Modrinth se nepodařilo dosáhnout.\r
\r
home-discover-empty = Nic trendující právě teď.\r
\r
home-retry = Opakovat\r
\r
home-install = Instalovat\r
\r
home-installed = Nainstalováno { $name}\r
\r
home-need-instance = Nejprve vytvořte instanci, poté nainstalujte módy z Home.\r
\r
home-view-project = Zobrazit\r
\r
home-system = Systémový snímek\r
\r
home-servers-card = Servery & P2P\r
\r
home-servers-card-desc = Spravujte své servery a připojení klientů\r
\r
home-cas-card = Prostor CAS uložen\r
\r
home-cas-card-desc = { $size } v obchodě sdílených odkazů\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Pouze vývojářský režim. Tyto koncové body odhalují místní stav spouštěče - zavazují je k lokálnímu hostu a před jejich odhalením vyžadují klíč API.\r
\r
settings-dev-debug-http-plain-warning = Prostý HTTP: provoz není šifrován.\r
\r
settings-dev-debug-no-auth-warning = Není nastaven žádný API klíč: každý místní volající je důvěryhodný.\r
\r
settings-dev-debug-http-enabled = Povolit koncový bod ladění HTTP\r
\r
settings-dev-debug-protocol-port = Přístav\r
\r
settings-dev-debug-http-tls = Použít TLS\r
\r
settings-dev-debug-http-bind = Ve výchozím nastavení vázáno na 127.0.0.1.\r
\r
settings-dev-debug-mcp-enabled = Povolit koncový bod MCP\r
\r
settings-dev-debug-mcp-port = MCP port\r
\r
settings-dev-debug-mcp-bind = Ve výchozím nastavení vázáno na 127.0.0.1.\r
\r
settings-dev-debug-require-key = Vyžadovat API klíč\r
\r
settings-dev-debug-no-key = Nevygenerován žádný klíč\r
\r
settings-dev-debug-generate-key = Generovat klíč\r
\r
settings-dev-debug-clear-key = Vyčistit\r
\r
settings-dev-debug-copy-key = Kopírovat\r
\r
settings-dev-debug-cert = Osvědčení\r
\r
settings-dev-debug-cert-pending = ještě nevygenerováno\r
\r
settings-dev-debug-copy-cert = Kopírovat cestu\r
\r
settings-dev-debug-scopes = Číst rozsahy\r
\r
settings-dev-debug-copy-mcp = Kopírovat nastavení MCP\r
\r
settings-dev-debug-protocol-refresh = Aktualizovat\r
\r
settings-dev-debug-protocol-export = Exportovat trasu\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Zatím nebyly zachyceny žádné události ladění.\r
\r
settings-dev-debug-key-generated = API klíč vygenerován.\r
\r
settings-dev-debug-copied = Zkopírováno do schránky.\r
\r
## Packs\r
\r
packs-delete-title = Odstranit { $name}\r
\r
wizard-modrinth-packs = Modré modpacky\r
\r
wizard-modrinth-search = Hledat modpacky…\r
\r
wizard-technic-packs = Technic Modpacks\r
\r
wizard-technic-search = Hledat Modpacky Technic…\r
\r
wizard-atlauncher-packs = ATLauncher Modpacky\r
\r
wizard-atlauncher-search = Hledat v modech ATLauncher…\r
\r
wizard-atlauncher-loading = Načítání modpacků ATLauncher…\r
\r
wizard-atlauncher-empty = Tomuto hledání neodpovídají žádné modpacky ATLauncheru.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Krmit Beast\r
\r
wizard-ftb-import-only = Balíčky FTB jsou pouze pro import. Stáhněte si balíček s FTB aplikací nebo z feed-the-beast. zde, pak zde importujte archiv. TwilightMC nepoužívá FTB API klíč.\r
\r
wizard-ftb-import-action = Importovat balíček FTB\r
\r
wizard-pack-version = Verze\r
\r
wizard-pack-install = Instalovat\r
\r
wizard-pack-installing = Instalace…\r
\r
settings-services-pastebin = Pastebin služba\r
\r
settings-services-pastebin-desc = Volitelný log / crash upload & share. Typ, základní URL a token jsou zachovány; prázdná základní URL adresa používá výchozí nastavení služby.\r
\r
settings-pastebin-type = Vložit typ služby\r
\r
settings-pastebin-base-url = Základní URL\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = volitelné\r
\r
settings-services-servers = Servisní server\r
\r
settings-metadata-server = Server metadat\r
\r
settings-metadata-server-desc = Vlastní Meta v1 základní URL; prázdné = výchozí Mojang/Prism/Freesm zhroucení.\r
\r
settings-assets-server = Server majetku\r
\r
settings-fml-libraries-server = Starší FML server knihoven\r
\r
settings-fml-libraries-server-desc = URL základy vlastních knihoven Forge/FML (Minecraft 1.5.2 a dříve); prázdné = výchozí.\r
\r
settings-user-agent = Uživatelský agent\r
\r
settings-use-default = Použít výchozí\r
\r
settings-services-api-keys = API klíče\r
\r
settings-msa-client-id = Autentizace Microsoft (MSA Client ID)\r
\r
settings-msa-client-id-desc = Vlastní přepsání; prázdné = vestavěné.\r
\r
settings-modrinth-token = Modrý (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = volitelný osobní token\r
\r
settings-modrinth-token-desc = Volitelný osobní token připojený přes autorizaci; prázdný = neklíčový. Po uložení se již nezobrazuje.\r
\r
settings-technic-key = Technic (Technic API / Platform klíč)\r
\r
settings-technic-api-base = Technic API základní URL\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Služby uloženy.\r
\r
wizard-curseforge-packs = CurseForge Modpacks\r
\r
wizard-curseforge-search = Hledat CurseForge modpacks…\r
\r
wizard-curseforge-keyless = CurseForge potřebuje API klíč a povolenou integraci. Konfigurace v Nastavení -> Služby -> API klíče -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Otevřete v prohlížeči pro ruční stahování\r
\r
worlds-browse-curseforge = Procházet CurseForge světy\r
\r
worlds-curseforge-title = CurseForge světy\r
\r
worlds-curseforge-notice = CurseForge světy potřebují povolit CurseForge + API klíč. Pokud je svět zablokován pro distribuci, otevřete jej ve vašem prohlížeči a importujte ručně.\r
\r
worlds-curseforge-install = Instalovat\r
\r
worlds-curseforge-blocked = Zablokováno pro distribuci\r
\r
worlds-curseforge-installed = CurseForge svět nainstalován.\r
\r
settings-pastebin-type-custom = Vlastní\r
\r
platform-custom = Vlastní\r
\r
platform-import = Importovat\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = CurseForge\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrý\r
\r
platform-technic = Technika\r
\r
loader-none = Nic\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Forge\r
\r
loader-fabric = Textilie\r
\r
loader-quilt = Křepelka\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Úklidový pokoj\r
\r
loader-legacy-fabric = Stará tkanina\r
\r
loader-horizon = Horizont (Rust)\r
\r
browse-search-worlds-curseforge = Vyhledej CurseForge světy.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Pouze ke stažení\r
\r
browse-worlds-no-downloadable = Tohoto filtru neodpovídají žádné stažitelné světy.\r
\r
browse-worlds-searching = Hledání CurseForge.\r
\r
browse-worlds-files-loading = Načítání souborů světa.\r
\r
browse-worlds-select = Vyberte svět pro kontrolu.\r
\r
browse-worlds-files-empty = Pro tento svět nejsou žádné soubory.\r
\r
browse-worlds-file-version = Soubor světa\r
\r
browse-worlds-download-install = Stáhnout a nainstalovat svět\r
\r
browse-worlds-installing = Instalace světa.\r
\r
browse-worlds-blocked-fallback = Tento svět je zablokován pro distribuci. Otevřete svou stránku CurseForge ve vašem prohlížeči a stáhněte si ji ručně.\r
\r
browse-worlds-open-page = Otevřít stránku CurseForge\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Zablokováno pro distribuci\r
\r
download-stage-downloading = Stahování\r
\r
download-stage-installing = Instalace\r
\r
download-stage-resolving = Řešení\r
\r
download-stage-extracting = Extrahování\r
\r
edit-components-loader-version = Verze Loader: { $version}\r
\r
edit-components-loader-latest = poslední stabilní\r
\r
edit-loader-title = Změnit mod loader\r
\r
edit-loader-desc = Aktualizuje metadata této instance. Při spouštění se stahují artifakty; nyní nejsou kopírovány žádné soubory.\r
\r
edit-loader-horizon-note = Horizont je rodilý motor Rust a nelze z něj přepnout.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Loader verze (prázdná = nejnovější stabilní)\r
\r
edit-loader-save = Použít nakladač\r
\r
edit-loader-saving = Aplikuji.\r
\r
edit-loader-saved = Nahrávač modů aktualizován.\r
\r
edit-vanilla-title = Není nainstalován žádný mod loader\r
\r
edit-vanilla-desc = Instance Vanilla a Horizontu nemohou spustit mody. Nainstalujte Fabric, Quilt, Forge, NeoForge nebo jiný podporovaný loader v komponentách verze, poté se vraťte a přidejte mody.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Nainstalujte mod loader před stažením modů.\r
\r
edit-show-incompatible = Zobrazit nekompatibilní\r
\r
edit-sort-enabled = Povoleno\r
\r
edit-sort-name = Název\r
\r
edit-sort-version = Verze\r
\r
edit-sort-size = Velikost\r
\r
edit-sort-modified = Upraveno\r
\r
edit-mods-no-match = Tomuto filtru neodpovídají žádné nainstalované mody.\r
\r
edit-mod-actions = Akce\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Povoleno\r
\r
edit-mod-disabled = Zakázáno\r
\r
edit-mod-description-empty = Metadata tohoto modu neobsahuje žádný popis.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Soubor\r
\r
edit-mod-incompatible-badge = Nekompatibilní\r
\r
edit-mod-incompatible-version = Tento mod nebyl vytvořen pro Minecraft { $version}.\r
\r
edit-select-mod-hint = Vyberte mód pro kontrolu jeho metadat a povolte, zakažte nebo odstraníte.\r
\r
edit-view-configs = Zobrazit konfigurace\r
\r
edit-view-configs-title = Otevře složku s konfigurací instance\r
\r
mod-show-incompatible = Zobrazit nekompatibilní\r
\r
mod-incompatible = Nekompatibilní\r
\r
mod-incompatible-title = Nekompatibilní verze\r
\r
mod-incompatible-confirm = Tato verze neodpovídá verzi Minecraftu nebo nakladače instance. Přesto ji nainstalovat?\r
\r
mod-install-anyway = Přesto nainstalovat\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Některé mody nelze stáhnout automaticky\r
\r
curse-blocked-explain = Tyto CurseForge mody jsou blokovány pro distribuci třetích stran nebo nelze je vyřešit. Stáhněte si je ve svém prohlížeči, poté TwilightMC nainstaluje odpovídající žar do minecraft/mods.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Otevřít\r
\r
curse-blocked-open-all = Otevřít vše\r
\r
curse-blocked-downloads-watcher = Sledování složky ke stažení pro odpovídající soubory .jar\r
\r
curse-blocked-watching = Sledování stahování\r
\r
curse-blocked-installed = Nainstalováno\r
\r
curse-blocked-still-missing = Stále chybí\r
\r
curse-blocked-exact-url = Přesná URL adresa ke stažení\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Bezpečnostní data podle Modgrade\r
\r
modgrade-view-page = Zobrazit v Modgrade\r
\r
modgrade-confirmed-malware = Potvrzený malware\r
\r
modgrade-warning = Bezpečnostní varování\r
\r
modgrade-blocked-download = Stahování bylo zablokováno: malware byl potvrzen na této platformě\r
\r
modgrade-not-checked = Nezaškrtnuto\r
\r
modgrade-offline = Offline: použití bezpečnostních údajů v mezipaměti\r
\r
modgrade-feed-enabled = Modgrade malware feed (offline, nulová telemetrie)\r
\r
modgrade-live-lookup-enabled = Modgrade live project vyhledávání (opt-in)\r
\r
modgrade-settings-section = Zabezpečení modifikace\r
\r
settings-instances-source = Zdroj adresáře instance\r
\r
settings-instances-source-twilightmc = TwilightMC adresář\r
\r
settings-instances-source-prism = Prismus / MultiMC adresář\r
\r
settings-instances-source-freesm = Volný adresář\r
\r
settings-instances-source-auto = Automaticky (preferovat vězení/volno)\r
\r
dialog-export-mrpack = Exportovat Modrinth balíček\r
\r
filter-mrpack = Modré balení (.mrpack)\r
\r
edit-export-mrpack = Exportovat .mrpack\r
\r
settings-unlocked-secrets = Odemknuté tajemství\r
\r
settings-unlocked-secrets-desc = Tajná témata, která jste objevili.\r
\r
settings-secret-theme = Tajný motiv\r
\r
easter-egg-unlocked = Tajný motiv odemčen: { $name}\r
\r
badapple-title = Špatný Apple!!\r
\r
badapple-play = Hrát\r
\r
badapple-pause = Pozastavit\r
\r
badapple-reset = Reset\r
\r
badapple-close = Zavřít\r
\r
badapple-canvas-label = Špatná animace Apple silhouette\r
\r
badapple-note = Monochromatický silhouette tribule. Není připojen žádný zvuk.\r
\r
theme-preset-christmas-dark = Vánoční tmavý\r
\r
theme-preset-christmas-light = Vánoční světlo\r
\r
settings-seasonal-theme = Sezónní téma (Auto Vánoce v prosinci)\r
\r
settings-seasonal-theme-desc = Automaticky přepnout na Vánoční tmavé nebo světlo během prosince.\r
\r
settings-seasonal-enabled = Sezónní téma povoleno.\r
\r
settings-seasonal-disabled = Sezónní šablona zakázána.\r
\r
settings-december-banner = Je prosinec — vyzkoušejte Vánoční tmavý / Světle?\r
\r
settings-december-apply = Použít vánoční motiv\r
\r
settings-december-dismiss = Odmítnout\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Zatěžovací součásti.\r
\r
vc-filter-placeholder = Filtrovat komponenty.\r
\r
vc-col-name = Název\r
\r
vc-col-version = Verze\r
\r
vc-col-type = Typ\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Mezilehlé mapování\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Vlastní\r
\r
vc-badge-custom = Vlastní\r
\r
vc-badge-disabled = Zakázáno\r
\r
vc-toggle-enabled = Přepínač povolen\r
\r
vc-saved = Komponenta uložena.\r
\r
vc-removed = Komponenta odstraněna.\r
\r
vc-customized = Komponenta přizpůsobena do lokálního záplatu.\r
\r
vc-reverted = Místní záplata byla zrušena.\r
\r
vc-version-changed = Verze nastavena na { $version}.\r
\r
vc-patch-saved = Patch uložen.\r
\r
vc-added = Komponenta přidána.\r
\r
vc-jarmod-added = Jar mod přidán.\r
\r
vc-install-loader = Instalovat Loader...\r
\r
vc-change-version = Změnit verzi...\r
\r
vc-move-up = Přesunout nahoru\r
\r
vc-move-down = Posunout dolů\r
\r
vc-remove = Odebrat\r
\r
vc-customize = Přizpůsobit\r
\r
vc-revert = Vrátit\r
\r
vc-edit-json = Upravit JSON...\r
\r
vc-add-empty = Přidat mezeru...\r
\r
vc-add-jarmod = Přidat do Minecraft.jar...\r
\r
vc-download-all = Stáhnout vše\r
\r
vc-reload = Reload\r
\r
vc-apply = Použít\r
\r
vc-add = Přidat\r
\r
vc-loader-installed = Loader nainstalován.\r
\r
vc-loader-note = V případě potřeby se automaticky přidávají zprostředkovaná mapování a LWJGL.\r
\r
vc-mapping-version = Mezilehlá verze (prázdná = shoda Minecraft)\r
\r
vc-mapping-version-hint = shoda Minecraftu\r
\r
vc-change-version-title = Změnit verzi: { $name}\r
\r
vc-version-search = Hledat verze.\r
\r
vc-version-manual = Nebo zadejte verzi ručně.\r
\r
vc-no-versions = Nebyly nalezeny žádné verze.\r
\r
vc-type-release = Vydání\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Stará beta\r
\r
vc-type-old-alpha = Stará alfa\r
\r
vc-recommended = doporučeno\r
\r
vc-detail-kind = Druh\r
\r
vc-detail-local-patch = Místní oprava\r
\r
vc-detail-requires = Vyžaduje\r
\r
vc-edit-json-hint = Editace místních patches/<uid>.json přepsání. UID nelze změnit.\r
\r
vc-empty-name = Název komponenty\r
\r
vc-download-all-done = Nalezeny komponenty { $count}.\r
\r
vc-detail-provenance = Provincie\r
\r
vc-provenance-upstream = Předchozí Meta\r
\r
vc-detail-conflicts = Konflikty\r
\r
common-copied = Zkopírováno\r
\r
server-copy-failed = Nelze kopírovat\r
\r
server-state-crashed = Pád\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Programové vybavení\r
\r
server-tab-plugins = Pluginy\r
\r
server-address = Adresa serveru\r
\r
server-backups-open = Otevřít\r
\r
server-snapshots-note = Poznámka\r
\r
server-snapshots-meta = Verze / soubory\r
\r
server-snapshots-created = Snímek byl vytvořen.\r
\r
server-software-desc = Přepínejte, aktualizujte, přeinstalujte serverový software a verzi Minecraftu. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, a \`eula.txt\` jsou zachovány.\r
\r
server-software-current = Aktuální\r
\r
server-software-label = Software serveru\r
\r
server-software-version = Verze Minecraftu\r
\r
server-software-loader-version = Verze Loaderu (volitelné)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` jsou zachovány; stale artifact je znovu vyřešen.\r
\r
server-software-blocked-running = Zastavit server před změnou softwaru.\r
\r
server-software-applying = Aplikuji.\r
\r
server-software-apply = Aplikovat software\r
\r
server-software-updated = Software serveru aktualizován.\r
\r
server-plugins-desc = Spravujte \`.jar\`s v \`plugins/\` (Paper/Purpur/Velocity) nebo \`mods/\` (Fabric/Forge/NeoForge); Povolit/zakázat (\`.jar.disabled\`), upload, delete a 1-click install z Modrinth. Modrinth bezpečnost byla kontrolována.\r
\r
server-plugins-add-local = Nahrát .jar\r
\r
server-plugins-empty = Nejsou nainstalovány žádné pluginy/mody.\r
\r
server-plugins-added = Plugin přidán.\r
\r
server-plugins-installed = Plugin nainstalován.\r
\r
server-plugins-delete-confirm = Smazat { $name}?\r
\r
server-plugins-enable = Povolit\r
\r
server-plugins-disable = Zakázat\r
\r
server-plugins-search-placeholder = Hledat Modré pluginy / mody...\r
\r
server-plugins-no-results = Žádné výsledky.\r
\r
server-plugins-install = Instalovat\r
\r
server-stop = Zastavit\r
\r
security-passed = Bezpečný / prošel\r
\r
security-warning = Varování\r
\r
security-confirmed-malware = Potvrzený malware\r
\r
security-unverified = Neověřené / vymazané\r
\r
security-not-checked = Nezaškrtnuto\r
\r
security-scan-safety = Skenovat bezpečnost\r
\r
security-scan-plugins-safety = Skenovat bezpečnost pluginů\r
\r
security-scanning = Skenování.\r
\r
security-scanned = Bezpečnostní skenování dokončeno.\r
\r
security-scan-failed = Skenování se nezdařilo.\r
\r
security-attribution = Bezpečnostní údaje podle módu.\r
\r
security-section = Skenování zabezpečení a malware\r
\r
security-offline-note = Offline kanál malware.json používá nulovou telemetrii. Při spuštění se aktivní vyhledávání dotazuje pouze na veřejné Modrinth/CurseForge ID nebo na vybrané hashy souborů.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Ověření Modrinth hash (version_file SHA-1)\r
\r
security-block-malware = Potvrzený malware nelze stáhnout.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Jáva a paměť\r
\r
inst-settings-tab-window = Okno a konzole\r
\r
inst-settings-tab-env = Životní prostředí a příkazy\r
\r
inst-settings-tab-notes = Poznámky\r
\r
inst-settings-override = Přepsat globální nastavení\r
\r
inst-settings-reset = Obnovit výchozí nastavení\r
\r
inst-settings-save = Uložit nastavení\r
\r
inst-settings-saved = Nastavení instance bylo uloženo.\r
\r
inst-settings-reset-done = Instance přepsá na výchozí hodnoty.\r
\r
inst-settings-loading = Načítání nastavení instance...\r
\r
inst-settings-save-failed = Nastavení instance nelze uložit.\r
\r
inst-settings-using-global = Používá se nastavení globálního spouštěče.\r
\r
inst-settings-java-title = Instalace Javy\r
\r
inst-settings-java-select = Objevený Java běh\r
\r
inst-settings-java-auto = Automaticky detekovat / globální výchozí\r
\r
inst-settings-java-path = Vlastní spustitelný Java\r
\r
inst-settings-java-path-placeholder = Cesta k provedení javaw / java\r
\r
inst-settings-java-browse = Procházet...\r
\r
inst-settings-java-skip-compat = Přeskočit kontrolu kompatibility s Javy\r
\r
inst-settings-memory-title = Sběrač paměti a odpadků\r
\r
inst-settings-memory-min = Minimální paměť (MiB)\r
\r
inst-settings-memory-max = Maximální paměť (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Výchozí\r
\r
inst-settings-gc-auto = Automaticky\r
\r
inst-settings-gc-zgc = Generace ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = Aikarův G1GC\r
\r
inst-settings-gc-custom = Vlastní\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Argument aplikace\r
\r
inst-settings-jvm-mode-replace = Nahradit globální JVM servery\r
\r
inst-settings-jvm-mode-append = Připojit k celosvětovému JVM nabíjení\r
\r
inst-settings-jvm-args-placeholder = např. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Herní okno\r
\r
inst-settings-window-maximized = Spustit maximalizované / Celá obrazovka\r
\r
inst-settings-window-width = Šířka okna (px)\r
\r
inst-settings-window-height = Výška okna (px)\r
\r
inst-settings-console-title = Konzole a účet\r
\r
inst-settings-console-inherit = Zdědit globální\r
\r
inst-settings-console-yes = Ano\r
\r
inst-settings-console-no = Ne\r
\r
inst-settings-show-console = Zobrazit konzoli při běhu\r
\r
inst-settings-auto-close-console = Automaticky zavřít konzoli při čistém ukončení hry\r
\r
inst-settings-account-label = Preferovaný účet\r
\r
inst-settings-account-global = Použít aktivní globální účet\r
\r
inst-settings-env-title = Proměnné prostředí\r
\r
inst-settings-env-desc = Vlastní proměnné prostředí předané dětskému procesu Minecraftu.\r
\r
inst-settings-env-key = Název proměnné\r
\r
inst-settings-env-value = Hodnota\r
\r
inst-settings-env-add = Přidat proměnnou\r
\r
inst-settings-env-empty = Nebyly definovány žádné proměnné prostředí pro jednotlivé instance.\r
\r
inst-settings-commands-title = Spustit příkazy a háčky\r
\r
inst-settings-commands-warning = Bezpečnostní poznámka: Příkazy Wrapper, před spuštěním a po ukončení provedou přímo s místními uživatelskými oprávněními. Vložte pouze příkazy, kterým důvěřujete.\r
\r
inst-settings-wrapper-cmd = Příkaz wrapperu\r
\r
inst-settings-wrapper-placeholder = např. gamemoderun nebo mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Příkaz před spuštěním\r
\r
inst-settings-prelaunch-placeholder = Spustí před spuštěním Minecraftu (nenulový konec přerušil spuštění)\r
\r
inst-settings-postexit-cmd = Příkaz po opuštění\r
\r
inst-settings-postexit-placeholder = Spustí po ukončení Minecraftu\r
\r
inst-settings-commands-vars-hint = Dostupné proměnné: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Poznámky instance\r
\r
inst-settings-notes-desc = Osobní poznámky, připomenutí modpack nebo adresy serveru pro tuto instanci.\r
\r
inst-settings-notes-placeholder = Napsat poznámky pro tuto instanci...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Automaticky optimalizovat a odečíst po instalaci\r
\r
cas-auto-deduplicate-desc = Spustí neblokující odečítání modů/, zdrojových balíčků/, a shaderpacků/do globálního obchodu CAS při zapnutí nulového kopírování.\r
\r
security-partly-checked = Částečně zkontrolované\r
\r
security-modgrade-lookup = Modgrade vyhledávání\r
\r
security-modgrade-lookup-title = Spustit Modgrade Prohlížeč API\r
\r
security-modgrade-looking-up = Vyhledávání...\r
\r
security-modgrade-lookup-done = Modgrade vyhledávání dokončeno ({ $count } položka(y) zaškrtnuta).\r
\r
security-modgrade-lookup-failed = Modgrade vyhledávání se nezdařilo.\r
\r
security-modgrade-view-page = Zobrazit v Modgrade\r
`;export{n as default};
