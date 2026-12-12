const e=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = annuleren\r
\r
common-save = Opslaan\r
\r
common-close = Afsluiten\r
\r
common-open = Open\r
\r
common-reset = Reset\r
\r
common-restore = Herstellen\r
\r
common-delete = Verwijderen\r
\r
common-clear = Verwijderen\r
\r
common-copy = Kopiëren\r
\r
common-rename = Hernoem\r
\r
common-back = Achterzijde\r
\r
common-next = Volgende\r
\r
common-add = Toevoegen\r
\r
common-retry = Opnieuw\r
\r
common-refresh = Vernieuwen\r
\r
common-loading = … wordt geladen\r
\r
common-unknown = Onbekend\r
\r
common-none = Geen\r
\r
common-on = op\r
\r
common-off = Uit\r
\r
common-active = actief\r
\r
common-default = standaard\r
\r
common-custom = Aangepast\r
\r
common-ok = Ok\r
\r
backend-unavailable = Tauri backend niet beschikbaar in dit voorbeeld.\r
\r
app-document-title = WilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Waarschuwing\r
\r
alert-cancel = annuleren\r
\r
alert-ok = Ok\r
\r
toast-dismiss = Klik om te sluiten\r
\r
toast-region-label = Notificaties\r
\r
toast-logs-copied = Logboeken gekopieerd naar klembord.\r
\r
toast-copy-failed = Kopiëren mislukt: { $error}\r
\r
toast-launch-failed = Starten mislukt: { $error}\r
\r
toast-renamed = Hernoemd naar { $name}.\r
\r
toast-rename-failed = Hernoemen mislukt: { $error}\r
\r
toast-exported-twpack = { $name } geëxporteerd als .twpack.\r
\r
toast-export-failed = Exporteren mislukt: { $error}\r
\r
toast-shortcut-created = Snelkoppeling gemaakt: { $path}\r
\r
toast-shortcut-failed = Snelkoppeling mislukt: { $error}\r
\r
## Application shell\r
\r
app-name = WilightMC\r
\r
app-channel = Bèta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Voorbeelden\r
\r
nav-servers = Servers & P2P\r
\r
nav-downloads = downloads\r
\r
nav-settings = Instellingen\r
\r
nav-accounts = Rekeningen\r
\r
nav-add-instance = Instantie toevoegen\r
\r
nav-manage-accounts = Accounts beheren\r
\r
nav-manage-signin = beheren & inloggen\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Zijbalk inklappen\r
\r
nav-back-instances-title = Terug naar de instance library\r
\r
mode-launcher = Loper\r
\r
mode-client = Klant\r
\r
status-ready = Klaar\r
\r
status-launching = Bezig met { $name }…\r
\r
status-launching-server = { $name } → { $server }…\r
\r
status-launching-world = { $name } → wereld "{ $world }"…\r
\r
status-launch-failed = Starten mislukt\r
\r
status-modpack-installed = Modpack geïnstalleerd.\r
\r
status-instance-trash = Instantie verplaatst naar de vuilnisbak.\r
\r
status-instance-deleted = Instance verwijderd.\r
\r
status-moved-group = { $name } is verplaatst naar { $group}.\r
\r
status-ungrouped = { $name } is niet gegroepeerd.\r
\r
status-copied = { $name } gekopieerd.\r
\r
status-copy-failed = Kopiëren mislukt: { $error}\r
\r
status-renamed = { $name } hernoemd naar { $newName}.\r
\r
status-exported = Geëxporteerd naar { $path}.\r
\r
status-packing = Onderbreken met 7z…\r
\r
status-shortcut-created = Snelkoppeling gemaakt: { $path}\r
\r
status-instance-created = Instance { $name } aangemaakt.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Bestandskiezer niet beschikbaar in deze build.\r
\r
status-java-saved = Java instellingen opgeslagen.\r
\r
status-folders-updated = Mappen bijgewerkt.\r
\r
status-staging-cleaned = Testging schoongemaakt.\r
\r
page-instances-title = Voorbeelden\r
\r
page-instances-subtitle = Je bibliotheek - open de wizard of laat een pakket vallen.\r
\r
page-servers-title = Servers & P2P\r
\r
page-servers-subtitle = Maak en voer lokale servers uit met de Minekube verbindingtunnel.\r
\r
page-downloads-title = downloads\r
\r
page-downloads-subtitle = Directe downloads land in een latere mijlpaal.\r
\r
header-back-instances = Terug naar instanties\r
\r
action-add-instance = Instantie toevoegen\r
\r
action-instance-folder = Instantie map\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Instellingen\r
\r
filter-instances = Filterinstanties…\r
\r
console-title = Console lade (Real-time logs)\r
\r
console-running = actief\r
\r
console-clear = Verwijderen\r
\r
console-copy = Kopiëren\r
\r
console-kill = Beëindigen\r
\r
console-hide = Verbergen\r
\r
console-collapse = Console samenvouwen\r
\r
console-expand = Console uitvouwen\r
\r
console-collapse-short = Samenvouwen\r
\r
console-kill-title = Dood het spel proces\r
\r
console-empty = Game output verschijnt hier zodra je opstart.\r
\r
console-kill-requested = beëindigen gevraagd\r
\r
console-exit-code = Launcher heeft ontdekt dat het proces was beëindigd, met exit code { $code }, of 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Voorbeelden\r
\r
grid-no-match = Er komen geen instanties overeen met "{ $query}".\r
\r
grid-empty-title = Nog geen instanties\r
\r
grid-empty-body = Maak er een aan van een versielijst, of plaats een .mrpack / .twpack naar de wizard.\r
\r
grid-add = Instantie toevoegen\r
\r
instance-never-played = Nooit afgespeeld\r
\r
instance-menu = Menu\r
\r
instance-play = Afspelen\r
\r
instance-edit = Instantie bewerken\r
\r
instance-open-folder = Map openen\r
\r
instance-view-logs = Logboeken bekijken\r
\r
instance-delete = Verwijderen\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, laatst gespeeld op { $date }, totaal gespeeld voor { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } geïnstalleerd\r
\r
instance-name = Naam instantie\r
\r
## Instance context panel\r
\r
ctx-aria = Geselecteerde exemplaar details\r
\r
ctx-close-title = Sluit paneel (Esc)\r
\r
ctx-close-aria = Selectie wissen en sluiten van het instantiescherm\r
\r
ctx-change-icon-title = Instantie-pictogram wijzigen\r
\r
ctx-change-icon-aria = Het pictogram van deze instantie wijzigen\r
\r
ctx-rename-title = Hernoem exemplaar\r
\r
ctx-rename-aria = Hernoem exemplaar\r
\r
ctx-group = Groeperen\r
\r
ctx-launch-title = { $name } starten\r
\r
ctx-launch-running = Er is al een spel bezig\r
\r
ctx-kill-title = Stop het lopende spel\r
\r
ctx-change-group-title = Verplaats deze instantie naar een andere groep\r
\r
ctx-group-none = Geen groep\r
\r
ctx-new-group = Nieuwe groep…\r
\r
ctx-add-group = Toevoegen\r
\r
ctx-folder-title = Opent de instance map\r
\r
ctx-folder-unknown = Onbekend geheugen\r
\r
ctx-export-zip-title = Dit exemplaar exporteren als een .zip\r
\r
ctx-export-twpack-title = Dit exemplaar exporteren als een gecomprimeerde .twpack (7z)\r
\r
ctx-copy-title = Kopieer deze instance\r
\r
ctx-shortcut-title = Maak een desktop-snelkoppeling die deze instantie start\r
\r
action-launch = Starten\r
\r
action-kill = Beëindigen\r
\r
action-edit = Bewerken\r
\r
action-change-group = Wijzig groep\r
\r
action-folder = Map\r
\r
action-export = Exporteren\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Kopiëren\r
\r
action-delete = Verwijderen\r
\r
action-shortcut = Snelkoppeling maken\r
\r
action-rename = Hernoem\r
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
client-no-account = Geen account geselecteerd\r
\r
client-no-account-body = Kies of maak een account aan om het personage hier te zien.\r
\r
client-open-accounts = Accountbeheer openen\r
\r
client-skin-title = Wissel de skin PNG\r
\r
client-cape-title = Wissel de cape PNG\r
\r
client-reset-title = Terug naar de standaard look\r
\r
client-skin = Huid…\r
\r
client-cape = Kaap…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Snelle start\r
\r
client-no-instances = Nog geen instanties\r
\r
client-console-title = Console lade openen\r
\r
client-console = Console\r
\r
client-launch = LANCH SPEL\r
\r
client-game-running = SPEL…\r
\r
client-no-instance = geen exemplaar geselecteerd\r
\r
client-my-servers = Mijn servers\r
\r
client-servers-note = alleen jij bepaalt wat hier woont\r
\r
client-join = Deelnemen\r
\r
client-join-title = Join { $address } met { $instance}\r
\r
client-remove-pin = Verwijderen van mijn servers\r
\r
client-no-pins = Nog geen vastgezette servers — voeg er hieronder een toe.\r
\r
client-pin-name = naam\r
\r
client-pin-address = host.or.ip[:poort]\r
\r
client-pin = Vastzetten\r
\r
client-pin-invalid = Adres moet een hostnaam zijn (optioneel host:poort).\r
\r
accounts-overview = Overzicht.\r
\r
accounts-add = Account toevoegen\r
\r
accounts-saved = Opgeslagen accounts\r
\r
accounts-sections-aria = Klanten secties\r
\r
accounts-overview-title = Account overzicht\r
\r
accounts-overview-desc = Het karakter wordt gebruikt, inclusief de buitenlaag van hoes/jas.\r
\r
accounts-preview-title = Voorbeeld { $name}\r
\r
accounts-active-badge = ACTIEF\r
\r
accounts-uuid = Profiel UUID\r
\r
accounts-skin-source = Bron interface-ontwerp\r
\r
accounts-cape = Kaap\r
\r
accounts-renewable = Hernieuwbaar token\r
\r
accounts-skin-default = standaard (Gevoel/Alex)\r
\r
accounts-skin-custom = aangepaste skin\r
\r
accounts-cape-custom = aangepaste cape\r
\r
accounts-none = Geen\r
\r
accounts-token-yes = yes — stille vernieuwing beschikbaar\r
\r
accounts-token-no = Nee\r
\r
accounts-empty-title = Nog geen accounts\r
\r
accounts-empty-body = Voeg een offline profiel toe, log in met Ely.by of Microsoft, of richt zich op elke aangepaste Yggdrasil server - alles leeft in de Account sectie.\r
\r
accounts-add-one = Account toevoegen\r
\r
accounts-add-title = Account toevoegen\r
\r
accounts-add-desc = Offline profielen, Ely.by (browser of apparaat code), Microsoft en aangepaste Yggdrasil servers.\r
\r
accounts-saved-title = Opgeslagen accounts\r
\r
accounts-saved-desc = Stel het actieve profiel in, vernieuw tokens op stilte, bewerk skins - of verwijder accounts.\r
\r
account-type-offline = Offline\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Bv.\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Skin & cape\r
\r
account-refresh-title = Vernieuw de token van deze account stil\r
\r
account-refreshing = Verfrissend…\r
\r
account-refresh = Vernieuwen token\r
\r
account-set-active = Stel actief in\r
\r
account-remove = Verwijderen\r
\r
accounts-remove-confirm-title = { $name } verwijderen?\r
\r
accounts-remove-confirm = Dit account en de opgeslagen skin data worden verwijderd uit de launcher. U kunt het later opnieuw toevoegen.\r
\r
accounts-removed = Account verwijderd\r
\r
account-no-accounts = Nog geen accounts — voeg hierboven een toe.\r
\r
account-skin-label = Thema:\r
\r
account-cape-label = Kaap:\r
\r
account-editor-save = Opslaan\r
\r
account-editor-clear = Verwijderen\r
\r
choose-skin = Kies een skin PNG\r
\r
choose-cape = Kies cape PNG\r
\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = Offline\r
\r
signin-tab-elyby = Bv.\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Aangepaste\r
\r
signin-offline-placeholder = Offline gebruikersnaam (3-16 letters, cijfers, _)\r
\r
signin-offline-uuid = JVM UUID v3 preview:\r
\r
signin-offline-note = Geen wachtwoord, geen validatie - het spel wordt uitgevoerd als deze gebruikersnaam met een deterministische, offline UUID.\r
\r
signin-add = Toevoegen\r
\r
signin-ms = Aanmelden met Microsoft\r
\r
signin-ms-note = Een apparaatcode opent de aanmelding op microsoft.com/link - er wordt nooit een wachtwoord ingevoerd voor de launcher.\r
\r
signin-requesting = Een apparaatcode aanvragen…\r
\r
signin-enter-code = Voer deze code in om\r
\r
signin-device-code = Apparaat code\r
\r
signin-copied = Gekoppeld\r
\r
signin-copy-code = Code kopiëren\r
\r
signin-restart = Herstarten\r
\r
signin-waiting = Wachten tot je je aanmeld…\r
\r
signin-signed-in = Aangemeld - account opgeslagen.\r
\r
signin-ely-done = Aangemeld - het Ely.by-account is opgeslagen en actief.\r
\r
signin-another = Ander account aanmelden\r
\r
signin-ely-title = Meld je aan met Ely.by\r
\r
signin-ely-browser = Aanmelden met browser (aanbevolen)\r
\r
signin-ely-waiting = Wachten op de browser…\r
\r
signin-ely-browser-note = Opent account.ely.by in uw browser en keert automatisch terug - er wordt nooit een wachtwoord ingevoerd voor de launcher.\r
\r
signin-ely-device = Gebruik in plaats daarvan een apparaatcode\r
\r
signin-ely-open = Pagina openen\r
\r
signin-ely-classic = Klassieke login (fallback) - gebruikersnaam en wachtwoord\r
\r
signin-ely-classic-note = Je skin, cape en UUID komen rechtstreeks uit Ely.by. Lanceert de SHA-256 verified authlib-injector agent gericht op authentieke server.ely.by — geen URL om te configureren.\r
\r
signin-username-email = Ely.by gebruikersnaam of e-mailadres\r
\r
signin-password = Wachtwoord\r
\r
signin-signing-in = Aanmelden…\r
\r
signin-sign-in = Log in\r
\r
signin-custom-url = Server-URL (authlib-injector)\r
\r
signin-custom-username = Gebruikersnaam (3-16 letters, cijfers, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Kaapse PNG:\r
\r
signin-add-custom = Aangepaste account toevoegen\r
\r
signin-custom-note = De launcher haalt automatisch de SHA-256 geverifieerde authlib-injector agent op naar <shared>/libraries/ bij de volgende lancering van dit account.\r
\r
## Settings\r
\r
settings-sections-aria = Instellingen secties\r
\r
settings-back-title = Terug naar de instance library\r
\r
settings-appearance = Uiterlijk\r
\r
settings-java = Java & Geheugen\r
\r
settings-horizon = Horizon Motor\r
\r
settings-storage = Mappen\r
\r
settings-api = Voorzieningen\r
\r
settings-accessibility = Toegankelijkheid\r
\r
settings-about = Over & Updates\r
\r
settings-accounts-title = Open de toegewijde Accounts pagina\r
\r
settings-appearance-title = Uiterlijk\r
\r
settings-appearance-desc = Thema-modus en accenten herschikken de hele launcher.\r
\r
settings-theme = Thema\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Donkere grond\r
\r
settings-light-ground = Lichte grond\r
\r
settings-accent = Accent kleur\r
\r
settings-icon-pack = Pictogram pakket\r
\r
settings-icon-pack-desc = De glazen set voor de launcher. Fluent (Auto) volgt het thema.\r
\r
pack-hint-fluent-auto = Freesm Fluent · volgt het thema\r
\r
pack-hint-fluent = Freesm Lijm · lichtinkt\r
\r
pack-hint-fluent_dark = Freesm Lijm · witte inkt\r
\r
pack-hint-breeze_dark = Gevangenis · KDE Breeze donker\r
\r
pack-hint-breeze_light = Gevangenis · KDE Breeze licht\r
\r
pack-hint-pe_colored = Prisma · full-color PE\r
\r
pack-hint-twemoji = Emoji symbolen · de klassieke uitstraling\r
\r
theme-preset-twilight-dark = Schemering donker\r
\r
theme-preset-twilight-light = Schemering Licht\r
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
theme-preset-gruvbox-dark = Gruvbox donker\r
\r
theme-preset-gruvbox-light = Gruvbox Licht\r
\r
theme-preset-high-contrast = Hoog contrast\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Vloeiend Licht\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Donker inademen\r
\r
icon-pack-breeze_light = Breeze Licht\r
\r
icon-pack-pe_colored = Prisma PE Gekleurd\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Maak een aangepast thema\r
\r
settings-custom-theme-desc = Bouw je eigen palet, het woont in deze browser en sluit zich aan bij het raster hierboven.\r
\r
settings-theme-name = Thema naam\r
\r
settings-ground-type = Grond type\r
\r
settings-dark = Donker\r
\r
settings-light = Licht\r
\r
settings-token-bg1 = Canvas\r
\r
settings-token-bg2 = Oppervlak\r
\r
settings-token-bg3 = Subtiel\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Tekstveld\r
\r
settings-token-fg2 = Gedempte tekst\r
\r
settings-token-accent1 = Accent\r
\r
settings-token-accent2 = Ster accentkleuren\r
\r
settings-token-color-label = { $label } kleur\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Kloon actief thema\r
\r
settings-save-theme = Thema opslaan\r
\r
settings-import-export = Importeren / exporteren\r
\r
settings-theme-json = Plak hier een geëxporteerd thema JSON\r
\r
settings-export-draft = Concept exporteren\r
\r
settings-import-json = Importeren uit JSON\r
\r
settings-clone-title = Kopieer de kleuren van het actieve thema in de bouwer\r
\r
settings-export-title = Schrijft de bouwer in het veld\r
\r
settings-import-title = Slaat JSON op in het veld als een aangepast thema en past het toe\r
\r
settings-custom-loaded = Tokens van het actieve thema geladen - aanpassingen en opslaan.\r
\r
settings-theme-saved = “{ $name }” opgeslagen.\r
\r
settings-theme-deleted = Thema verwijderd.\r
\r
settings-theme-exported = Thema JSON hieronder geschreven - kopieer het om te delen.\r
\r
settings-theme-expected = Verwachte thema object.\r
\r
settings-theme-imported = “{ $name }” geïmporteerd.\r
\r
settings-theme-import-failed = Importeren mislukt: { $error}\r
\r
settings-delete-theme = Verwijder { $name}\r
\r
settings-language = Taal\r
\r
settings-language-desc = Kies de launcher taal. Wijzigingen zijn direct van toepassing.\r
\r
language-en-US = Engels (VS)\r
\r
language-vi-VN = Tiewwng Vieľt (in uitvoering)\r
\r
settings-language-translations-title = Help TwilightMC te vertalen\r
\r
settings-language-fluent-desc = Alle tekenreeksen zijn Project Fluent .ftl bestanden in locales/<lang>/main.ftl. Vertalingen worden door de community op Crowdin gedreven - ontbrekende talen vallen terug in het Engels.\r
\r
settings-crowdin = Vertalen op Crowdin\r
\r
settings-java-title = Java & Geheugen\r
\r
settings-java-desc = Welke JVM voert het spel uit en hoeveel geheugen het krijgt.\r
\r
settings-java-runtime = Java runtime\r
\r
settings-java-auto = Automatisch ontdekken (aanbevolen)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Aangepast — { $path}\r
\r
settings-java-probing = Systeemwortels…\r
\r
settings-java-none = Geen runtime gedetecteerd.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Bladeren / Toevoegen van Custom Java…\r
\r
settings-java-checking = … controleren\r
\r
settings-java-apply = Toepassen\r
\r
settings-java-active = Actieve runtime:\r
\r
settings-java-auto-lower = auto-ontdekking\r
\r
settings-java-not-applied = (selectie nog niet toegepast)\r
\r
settings-java-added = Java { $major } ({ $version }) toegevoegd\r
\r
settings-java-applied = Toegepakt. Lanceringen zullen deze runtime gebruiken.\r
\r
settings-java-reverted = Teruggedraaid naar auto-discovery.\r
\r
settings-java-active-badge = Actief\r
\r
settings-memory-title = Geheugen toewijzing\r
\r
settings-memory-hint = 0 = launcher standaard. Aanbevolen: 2048-4096.\r
\r
settings-save-java = Java instellingen opslaan\r
\r
settings-gc-preset = Garbage verzamelaar voorinstelling\r
\r
settings-gc-default = Standaard (JVM standaard)\r
\r
settings-gc-auto = Automatisch (slim)\r
\r
settings-gc-zgc = Generationele ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = Aikar's G1GC\r
\r
settings-gc-custom = Aangepaste\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Live JVM vlaggen voorbeeld\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Selecteer een uitvoerbaar Java-programma\r
\r
filter-java = Java\r
\r
settings-horizon-title = Horizon Motor\r
\r
settings-horizon-desc = De oorspronkelijke Rust motor. Instanties gemaakt met de horizon laader draaien vanilla werelden zonder een JVM; de launcher downloadt en verifieert de assets van Mojang in de gedeelde winkel voor elke start. Het binary is nooit gebundeld - richt de launcher op je eigen gebouw.\r
\r
settings-horizon-store = horizon-resources/ + assets/objecten /…\r
\r
settings-horizon-binary = Horizon binary\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (leeg = niet geconfigureerd)\r
\r
settings-horizon-browse = Bekijk…\r
\r
settings-horizon-save = Opslaan\r
\r
settings-horizon-configured = Geconfigureerd\r
\r
settings-horizon-not-configured = Niet geconfigureerd\r
\r
settings-horizon-missing = (bestand niet gevonden)\r
\r
settings-horizon-saved = Opgeslagen. Horizon instanties zullen starten met deze binary.\r
\r
settings-horizon-cleared = Opgeruimd. Horizoninstanties kunnen niet starten totdat een binary is ingesteld.\r
\r
settings-horizon-contract = Start contract:\r
\r
settings-horizon-contract-note = Horizon uitvoer streams naar de console-lade; het stoppen van de motor gebruikt dezelfde process-tree als Java instanties.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Detecteer geïnstalleerd\r
\r
settings-horizon-detected = Gedetecteerde builds\r
\r
settings-horizon-none-detected = Geen lokale build gevonden.\r
\r
settings-horizon-use = Gebruik\r
\r
settings-horizon-releases = Beschikbare releases\r
\r
settings-horizon-latest = Laatste stabiel\r
\r
settings-horizon-install = Installeer versie\r
\r
settings-horizon-installed = { $tag } is geïnstalleerd. Het is nu de actieve Horizon binary.\r
\r
settings-horizon-no-platform = Er bestaat geen gepubliceerde build voor dit platform.\r
\r
dev-mode-unlocked = Ontwikkelaarsmodus ontgrendeld.\r
\r
settings-dev-title = Ontwikkelaar\r
\r
settings-dev-desc = Geavanceerde diagnostiek en debugging tools voor launcher en mod ontwikkelaars. Wijzigingen hier hebben invloed op elke JVM lancering.\r
\r
settings-dev-hint = TwilightMC versie\r
\r
settings-dev-mode = Ontwikkelaar Modus\r
\r
settings-dev-mode-desc = Laat ontwikkelaarshulpmiddelen zien en activeert de WebView inspector snelkoppeling (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modding & foutopsporing\r
\r
settings-dev-jdwp = JDWP debugger (JVM launches)\r
\r
settings-dev-jdwp-port = JDWP poort\r
\r
settings-dev-mixin = Mixin debug export + uitgebreide logging\r
\r
settings-dev-filesystem = Bestandssysteem & CAS-diagnostiek\r
\r
settings-dev-symlinks = Onbevoorrechte symlinks\r
\r
settings-dev-symlinks-na = Niet van toepassing op dit platform\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Link strategie\r
\r
settings-dev-refresh = Diagnose vernieuwen\r
\r
settings-dev-storage = Opslag & staging\r
\r
settings-dev-inspect-config = Controleer twilight_config.json\r
\r
settings-dev-config-title = Ruwe launcher configuratie\r
\r
settings-dev-close = Afsluiten\r
\r
dev-actions-title = Acties voor ontwikkelaars\r
\r
dev-copy-command = Kopieer Raw Launch Commando\r
\r
dev-copy-id = Kopieer Instantie ID / Slug\r
\r
dev-copy-path = Opslagpad kopiëren\r
\r
dev-copied-command = Ruwe lancering opdracht gekopieerd.\r
\r
dev-copied-id = Instantie-ID gekopieerd.\r
\r
dev-copied-path = Opslagpad gekopieerd.\r
\r
settings-choose-horizon = Selecteer de binary Horizon\r
\r
filter-executable = Uitvoerbaar\r
\r
settings-folders-title = Mappen\r
\r
settings-folders-desc = Waar instanties, bibliotheken, verplaatsen en downloaden. Lege invoer behoudt de standaard in de app gegevensmap.\r
\r
cas-title = Globale CAS & Zero-Copy Links\r
\r
cas-desc = Een gedeelde content-address store (uv-stijl) dedupliceert mod jars over tijden dat de start blijft werken — mods link in de CAS in plaats van te dupliceren.\r
\r
cas-enable = CAS hardlinks/symlinks/kruisingen gebruiken\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = CAS grootte: { $size}\r
\r
cas-refresh = Vernieuwen\r
\r
cas-optimize = Optimaliseer & Deduplicate instanties\r
\r
cas-done-deduplicate = Geoptimaliseerd { $files } bestand(en) — teruggevorderd { $size}.\r
\r
cas-gc = Ongebruikte cache opschonen (GC)\r
\r
cas-done-gc = { $count } ongebruikte CAS blob(s) ({ $size } teruggekregen).\r
\r
settings-app-data = App gegevensmap\r
\r
settings-open-app-data = Open de app data map in de bestandsverkenner\r
\r
settings-folder-default = (standaard)\r
\r
settings-folder-custom = (aangepast)\r
\r
settings-folder-reset-title = Terug naar de standaard app-data submap\r
\r
settings-folder-pick = Kies een map\r
\r
settings-folder-open = Open deze map in de bestandsverkenner\r
\r
settings-staging = Staging: { $path}\r
\r
settings-purge = Staging verwijderen\r
\r
settings-purge-title = Verwijder het haltegebied\r
\r
settings-purge-running = Niet beschikbaar wanneer een spel wordt uitgevoerd\r
\r
settings-folder-instances = Voorbeelden\r
\r
settings-folder-instances-hint = Instance library; accepteert een bestaande Prism of FreesmLauncher winkel wanneer aanwezig\r
\r
settings-folder-shared = Gedeelde bibliotheken & Assets\r
\r
settings-folder-shared-hint = De artefactbibliotheek lanceert een teken van\r
\r
settings-folder-versions = versies\r
\r
settings-folder-versions-hint = Versie metadata & jars\r
\r
settings-folder-mods = Aanpassingen\r
\r
settings-folder-mods-hint = Centrale mods map / cache\r
\r
settings-folder-icons = Pictogrammen\r
\r
settings-folder-icons-hint = Aangepaste instance iconen\r
\r
settings-folder-java = Java Runtimes\r
\r
settings-folder-java-hint = Automatisch gedownload Java\r
\r
settings-folder-skins = Vormgeving\r
\r
settings-folder-skins-hint = Lokale skins & gratis capes store\r
\r
settings-folder-downloads = downloads\r
\r
settings-folder-downloads-hint = Downloads & tijdelijke staging\r
\r
settings-folder-servers = Servers\r
\r
settings-folder-servers-hint = Server manager root (één map per server)\r
\r
settings-api-title = Voorzieningen\r
\r
settings-api-desc = Optionele sleutels voor externe APIs. De launcher werkt volledig zonder deze - elke standaard stroom is sleutelloos.\r
\r
settings-cf-key = CurseForge API-sleutel\r
\r
settings-cf-configured = (geconfigureerd)\r
\r
settings-cf-not-set = (niet ingesteld)\r
\r
settings-cf-desc = Optioneel: verkrijg je eigen sleutel van CurseForge voor Studios, of verkrijg er een via Freesm Launcher als je dat wilt. Gebruikt door de in-app CurseForge mod browser en om mods van geïmporteerde CurseForge pakketten automatisch te downloaden; lokaal opgeslagen en nooit gebundeld.\r
\r
settings-cf-enabled = Schakel CurseForge integratie in\r
\r
settings-cf-enabled-hint = Schakelt elke CurseForge API-oproep uit. Sleutelloze import en Modrinth downloads blijven werken.\r
\r
settings-cf-get-key = Krijg uw CurseForge API-sleutel op console.curseforge.com\r
\r
settings-cf-placeholder-saved = • • ••••••••• • • • • opgeslagen (plak een nieuwe sleutel om te vervangen)\r
\r
settings-cf-placeholder = Plak uw CurseForge API-sleutel\r
\r
settings-cf-save-title = Sla de CurseForge API-sleutel op (leeg verwijdert)\r
\r
settings-cf-saved = Opgeslagen. Geïmporteerde CurseForge pakketten lossen de mod downloads op.\r
\r
settings-cf-cleared = Opgeruimd. De nul-toets flow (Modrinth core mods + handmatige import) blijft actief.\r
\r
settings-a11y-title = Toegankelijkheid\r
\r
settings-a11y-desc = Assistieve profielen die suggesties, installaties en pre-lanceringsinstellingen aanpassen voor schermlezer en bijschrift gebruikers.\r
\r
settings-blind-title = Blinde modus\r
\r
settings-blind-desc = Schermlezer & audio navigatie. Suggereert Minecraft toegang en ruimtelijke audio mods op Stof; Stof wordt sterk aanbevolen via Vanilla of Horizon.\r
\r
settings-blind-aria = Blindmodus (schermlezer en audionavigatie): stelt Minecraft toegang op Fabrice voor en beveelt Fabrice aan via Vanilla of Horizon\r
\r
settings-blind-toggle = Schakel Blind Modus\r
\r
settings-deaf-title = Daf Modus\r
\r
settings-deaf-desc = Gesloten bijschriften & visueel geluid cuts. Geeft showSubtitles:true in optis.txt voor elke lancering en stelt visueel geluid Fabriek modi voor.\r
\r
settings-deaf-aria = Deaf Modus (gesloten ondertitelingen en visuele geluidsmaten): zorgt voor showondertitels waar in opties.txt voordat u start en stelt visual-sound Fabric mods voor\r
\r
settings-deaf-toggle = Schakel Deaf Modus\r
\r
settings-a11y-status = Blind Mode is { $blind }. Deaf Mode is { $deaf}.\r
\r
settings-about-title = Over & Updates\r
\r
settings-about-desc = Bouw info en project links.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Bèta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Releases (stabiele builds)\r
\r
settings-report = Meld een probleem\r
\r
settings-kofi = Ondersteuning voor Ko-fi\r
\r
settings-about-footer = Een open source Minecraft launcher. Vanilla, Stoffen en Quilt, meer laders landen in latere mijlpalen.\r
\r
## Edit instance\r
\r
edit-sections-aria = Instantie secties\r
\r
edit-back = Terug naar startpagina\r
\r
edit-components = Versie Componenten\r
\r
edit-mods = Aanpassingen\r
\r
edit-screenshots = Schermafbeeldingen\r
\r
edit-logs = Logboeken\r
\r
edit-settings = Instellingen\r
\r
edit-components-title = Versie Componenten\r
\r
edit-components-desc = De versie stack deze instance start mee.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Lader: { $loader}\r
\r
edit-components-last = Laatst gespeeld: { $date}\r
\r
edit-components-never = Nooit\r
\r
edit-components-future = Versie-component wisselen (omhoog/downgrade met progressie) landen in een latere mijlpaal.\r
\r
edit-mods-desc = Elke .jar in deze instantie mods map; naamsvermeldingen op zijn plaats.\r
\r
edit-mods-installed = Geïnstalleerd ({ $count})\r
\r
edit-filter-mods = Mods filteren op…\r
\r
edit-get-more-mods-title = Blader en installeer mods rechtstreeks vanuit Modrinth\r
\r
edit-get-more-mods = Meer mods krijgen\r
\r
edit-enable = Inschakelen\r
\r
edit-disable = Uitschakelen\r
\r
edit-delete-mod = Verwijder { $name}\r
\r
edit-mods-loading = Mods laden…\r
\r
edit-mods-empty = Geen mods geïnstalleerd — gebruik Voeg Mod toe om .jar bestanden te kiezen of krijg meer Mods.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Modmap openen\r
\r
edit-open-mods-title = Opent de map van de instantie mods\r
\r
edit-worlds = Werelden\r
\r
edit-worlds-title = Werelden\r
\r
edit-worlds-desc = Singleplayer werelden in minecraft/saves. Backups zijn zip-archieven in de map backups.\r
\r
worlds-installed = Werelden ({ $count})\r
\r
worlds-launch = Afspelen\r
\r
worlds-launch-title = Lanceert het spel direct in { $name}\r
\r
worlds-backup = Back-up\r
\r
worlds-backup-title = Zips { $name } in de backups map\r
\r
worlds-backup-done = { $name } is geback-upt → { $path}\r
\r
worlds-loading = Werelden laden…\r
\r
worlds-empty = Nog geen werelden - maak er een aan in het spel en het verschijnt hier.\r
\r
worlds-backups = Back-ups ({ $count})\r
\r
worlds-backups-empty = Nog geen back-ups - back-up gebruiken om een wereld te posten.\r
\r
worlds-open-backups = Open de back-upmap\r
\r
worlds-open-backups-title = Opent de server back-ups map\r
\r
worlds-restore-title = Herstelt de wereld binnen { $name } terug in de map saves\r
\r
worlds-restore-confirm-title = Herstel deze back-up?\r
\r
worlds-restore-confirm = Het herstellen van de wereld binnen { $name } vervangt de huidige wereld map van dezelfde naam. Het spel mag niet worden uitgevoerd.\r
\r
worlds-restore-done = De wereld is hersteld van { $name}.\r
\r
edit-resourcepacks = Hulpbronpakketten\r
\r
edit-resourcepacks-title = Hulpbronpakketten\r
\r
edit-resourcepacks-desc = Pakket archieven in minecraft/resourcepacks, eerst nieuwste eerst.\r
\r
edit-shaderpacks = Shader Pakketten\r
\r
edit-shaderpacks-title = Shader Pakketten\r
\r
edit-shaderpacks-desc = Shader archieven in minecraft/shaderpacks, eerst\r
\r
packs-installed = Geïnstalleerd ({ $count})\r
\r
packs-loading = Pakketten worden geladen…\r
\r
packs-empty = Nog geen pakketten - download er een van Modrinth of importeer een .zip.\r
\r
packs-browse-packs = Bekijk hulpbronpakketten op Modrinth\r
\r
packs-browse-shaders = Blader door Shader Packs op Modrinth\r
\r
packs-browse-title = Zoekt Modrinth voor pakketten compatibel met deze build\r
\r
packs-add = Importeer .zip…\r
\r
packs-add-title = Kies pakketarchieven om te importeren\r
\r
packs-open-packs = Open Resource Pakketten Map\r
\r
packs-open-packs-title = Opent de map met resourcepacks\r
\r
packs-open-shaders = Open map Shader Packs\r
\r
packs-open-shaders-title = Opent de map shaderpacks\r
\r
packs-download = downloaden\r
\r
packs-download-title = Download het geselecteerde pakket naar de pakketmap\r
\r
packs-downloaded = { $name } gedownload.\r
\r
packs-delete-confirm-title = Dit pakket verwijderen?\r
\r
packs-delete-confirm = Verwijdert { $name } voorgoed uit de pakketmap.\r
\r
packs-fonts-confirm-title = Bronpakket bevat lettertypen\r
\r
packs-fonts-confirm =\r
    { $name } bevat { $count } { $count ->\r
        [one] lettertype bestand\r
       *[other] lettertype bestanden\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 en nieuwer kunnen code uitvoeren van een kwaadaardig .ttf lettertype in een bronpakket (Minecraft2Shell). Alleen importeer pakketten die je vertrouwt.\r
\r
packs-fonts-confirm-action = Toch importeren\r
\r
packs-fonts-cancelled = Import geannuleerd: { $name } bevat lettertypen en is niet gekopieerd.\r
\r
screenshots-copy-image = Afbeelding kopiëren\r
\r
screenshots-copy-path = Pad kopiëren\r
\r
screenshots-copied-image = Afbeelding gekopieerd naar het klembord.\r
\r
screenshots-copied-path = Pad naar het klembord gekopieerd.\r
\r
screenshots-open-folder = Map openen\r
\r
screenshots-copy-image-error = Schermafbeelding is nog niet geladen.\r
\r
screenshots-preview-unavailable = Voorbeeld niet beschikbaar\r
\r
logs-copy-log = Logboek kopiëren\r
\r
logs-copied-log = Log naar het klembord gekopieerd.\r
\r
logs-empty-content = (leeg logboekbestand)\r
\r
logs-select-hint = Selecteer een logboek of crashrapport om de inhoud te bekijken.\r
\r
screenshots-delete-confirm-title = Deze schermafbeelding verwijderen?\r
\r
screenshots-delete-confirm = Verwijdert { $name } uit de map van screenshots voorgoed.\r
\r
screenshots-deleted = Schermafbeelding verwijderd.\r
\r
edit-screenshots-title = Schermafbeeldingen\r
\r
edit-screenshots-desc = Elke PNG in minecraft/screenshots, nieuwste eerst.\r
\r
edit-screenshots-loading = Screenshots worden geladen…\r
\r
edit-screenshots-empty = Geen schermafbeeldingen nog — druk op F2 in het spel om er een te maken.\r
\r
edit-open-screenshots = Open map voor schermafbeeldingen\r
\r
edit-open-screenshots-title = Opent de map van schermafbeeldingen\r
\r
edit-logs-title = Logboeken\r
\r
edit-logs-desc = Log bestanden in minecraft/logs, nieuwste eerst. Live spel renders in het console lade.\r
\r
edit-logs-loading = Logbestanden laden…\r
\r
edit-logs-empty = Nog geen logbestanden — logs verschijnen na de eerste start.\r
\r
edit-open-log-title = Opent dit logboekbestand\r
\r
edit-open-console = Console openen\r
\r
edit-open-logs = Open de logmap\r
\r
edit-open-logs-title = Opent de logmap\r
\r
edit-open-crash-reports = Crash Rapporten\r
\r
edit-open-crash-reports-title = Opent de map crashrapporten\r
\r
edit-settings-title = Instantie Instellingen\r
\r
edit-settings-desc = On-disk lay-out van deze instantie.\r
\r
edit-name = Naam instantie\r
\r
edit-name-desc = De weergavenaam in het raster en het contextpaneel; de map-id blijft ingesteld.\r
\r
edit-game-folder = Spelmap: { $path}\r
\r
edit-mods-folder = Mods map: { $path}\r
\r
edit-icon-title = Instance pictogram\r
\r
edit-icon-desc = Kies een bundelde launcher icoon, een Twemoji, of een aangepaste afbeelding.\r
\r
edit-change-icon = Pictogram wijzigen…\r
\r
edit-export-title = Exporteren\r
\r
edit-export-desc = Een .zip houdt elk bestand verbatim. A . wpack is een 7z pakket van mods, configs, resource en shader packs — logs, crashrapporten en inheemse pakketten worden overgeslagen.\r
\r
edit-export-zip = Exporteer .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Waarschuwing (geavanceerde gebruikers)\r
\r
edit-cleanroom-body = CleanroomMC draait 1.12.2 op moderne Java (21+). Gebruik het NIET tenzij je begrijpt hoe het werkt — het is vatbaar voor crashes en slechts een beperkte subset van Forge mods die het ondersteunen.\r
\r
edit-future = Hernoeming, lader schakelt over en per instantie java overschrijft land in een latere mijlpaal; gebruik het contextpaneel voor groepen en kopieën.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] is\r
       *[other] are\r
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.\r
\r
edit-assist-install = Installeer aanbevolen ToegankelijkheidsMods\r
\r
edit-assist-installing = Installeren…\r
\r
edit-assist-installed = Toegankelijkheidsmods geïnstalleerd.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Releases\r
\r
wizard-type-snapshots = Momentopnamen\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Experimenten\r
\r
wizard-loader-none = geen\r
\r
wizard-choose-icon = Kies een exemplaar icoon\r
\r
wizard-change = Veranderen\r
\r
wizard-icon = Pictogram\r
\r
wizard-instance-name-version = Instantienaam ({ $version})\r
\r
wizard-instance-name = Naam instantie\r
\r
wizard-group = Groeperen\r
\r
wizard-no-group = Geen groep\r
\r
wizard-loading-versions = Versielijst laden…\r
\r
wizard-retry = Opnieuw\r
\r
wizard-type-release = Vrijgeven\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Bèta\r
\r
wizard-type-alpha = Transparantie\r
\r
wizard-type-experiment = Experimenteer\r
\r
wizard-version = Versie\r
\r
wizard-released = Uitgebracht\r
\r
wizard-type = Type\r
\r
wizard-latest = nieuwste\r
\r
wizard-no-versions = Er zijn geen versies die met dit filter overeenkomen.\r
\r
wizard-search = Zoek versies…\r
\r
wizard-shown = { $count } wordt weergegeven\r
\r
wizard-types = Typen\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Deze mod loader wordt nog niet ondersteund.\r
\r
wizard-no-loader = Er is geen mod loader geselecteerd.\r
\r
wizard-horizon-note = Native Rust engine: lanceert vanilla werelden zonder Java, met behulp van de geverifieerde assetwinkel. Het pad naar de horizon instellen in instellingen > Horizon motor voor de eerste start.\r
\r
wizard-cleanroom-title = Waarschuwing (geavanceerde gebruikers)\r
\r
wizard-cleanroom-body = CleanroomMC draait 1.12.2 op moderne Java (21+). Gebruik het NIET tenzij je begrijpt hoe het werkt — het is vatbaar voor crashes en slechts een beperkte subset van Forge mods die het ondersteunen.\r
\r
wizard-cleanroom-version = Schoonmaakkamer draait alleen op Minecraft 1.12.2 — selecteer die versie om door te gaan.\r
\r
wizard-legacy-warning = Oudere Fabriek doelen op Minecraft { $version } en ouder; nieuwere versies zouden gewone stof moeten gebruiken.\r
\r
wizard-legacy-recommended = Minecraft { $version } voordateert van moderne Fabriek — Legacy Fabric is de aanbevolen lader.\r
\r
wizard-blind-notice = Blindmodus waarschuwing: Vanilla Minecraft's ingebouwde Narrator heeft geen 3D wereld navigatie en blok-inspectie. Het is raadzaam om Fabriek of Quilt met Minecraft toegang te selecteren.\r
\r
wizard-a11y-mods = Toegankelijkheid mods\r
\r
wizard-a11y-installed = Direct geïnstalleerd nadat de instance is gemaakt.\r
\r
wizard-a11y-qfapi = Afhankelijkheden oplossen via QFAPI.\r
\r
wizard-loader-version = Lader versie\r
\r
wizard-loading-builds = Builds worden geladen…\r
\r
wizard-build-placeholder = versie (leeg = laatste stabiel)\r
\r
wizard-build-unavailable = Bouw lijst niet beschikbaar — typ een versie.\r
\r
wizard-latest-stable = Laatste stabiel\r
\r
wizard-unstable = (onstabiel)\r
\r
wizard-help = Hulp\r
\r
wizard-help-title = Opent het project README\r
\r
wizard-selected = Minecraft { $version } geselecteerd\r
\r
wizard-pick = Kies een versie om door te gaan\r
\r
wizard-create-title = Maak een instance\r
\r
wizard-creating = … maken\r
\r
wizard-warning-icon = Instantie aangemaakt, maar het pictogram kon niet worden toegepast: { $error}\r
\r
wizard-warning-group = Instantie aangemaakt, maar de groep kon niet worden ingesteld: { $error}\r
\r
wizard-warning-group-append = De groep kon niet worden ingesteld: { $error}\r
\r
wizard-warning-mod = Instance aangemaakt, maar { $mod } kon niet worden geïnstalleerd: { $error}\r
\r
wizard-warning-mod-append = { $mod } kon niet worden geïnstalleerd: { $error}\r
\r
wizard-platforms-aria = Instantie bronnen\r
\r
wizard-custom = Aangepaste\r
\r
wizard-import = Importeren\r
\r
wizard-import-title = Importeer een exemplarisch archief\r
\r
wizard-import-filter = Instance archieven\r
\r
wizard-import-note = Controleer een Gevangenis/MultiMC of CurseForge .zip, of een .mrpack / .twpack, en kies daarna de instantienaam en groep.\r
\r
wizard-import-url = Archief pad of URL\r
\r
wizard-import-inspect = Inspecteren\r
\r
wizard-import-inspecting = … bekijken\r
\r
wizard-import-browse = Bekijk…\r
\r
wizard-import-source-required = Kies eerst een archief of plak een URL\r
\r
wizard-import-preview-hint = Controleer een archief om zijn formaat, Minecraft-versie en mod loader te bekijken.\r
\r
wizard-import-format-prism = Prisma / MultiMC\r
\r
wizard-import-format-curseforge = CurseSmeed\r
\r
wizard-import-format-modrinth = Modrint\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Stof\r
\r
wizard-import-loader-quilt = Kilt\r
\r
wizard-import-loader-forge = Smederij\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Oude stof\r
\r
wizard-import-loader-cleanroom = Schoonkamer\r
\r
wizard-import-loader-horizon = horizon\r
\r
wizard-import-entries = { $count } bestanden\r
\r
wizard-import-overrides = { $count } overschrijvingen\r
\r
wizard-import-missing-title = Mods waarvoor een handmatige download nodig is\r
\r
wizard-import-missing-hint = Geen CurseForge API-sleutel geconfigureerd, of de auteur blokkeert downloads van derden. Open elk project in je browser en plaats de Jars in de map mods van het instantie.\r
\r
wizard-import-open-mod = Open project { $id}\r
\r
wizard-import-required = verplicht\r
\r
wizard-import-success = “{ $name }” geïmporteerd.\r
\r
wizard-import-missing-status = { $count } mod(s) hebben nog steeds een handmatige download nodig.\r
\r
wizard-import-finish = Beëindigen\r
\r
wizard-import-install = Importeer instantie\r
\r
wizard-import-installing = … importeren\r
\r
wizard-coming-soon = Binnenkort beschikbaar\r
\r
wizard-soon = Binnenkort\r
\r
wizard-refresh = Vernieuwen\r
\r
wizard-refresh-versions-title = Herlaad de Minecraft-versielijst\r
\r
wizard-refresh-loaders-title = Herlaad de mod lader builds\r
\r
wizard-loader-none-label = geen\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Horizon (Rust)\r
\r
wizard-unsupported-short = niet-ondersteund\r
\r
assist-minecraft-access-hint = Core: schermlezer & 3D ruimtelijke navigatie\r
\r
assist-sound-physics-hint = Optioneel: ruimtelijke akoestiek & richtingsechoes\r
\r
assist-echosight-hint = Directionele geluidsradar & prioritaire ondertitelingen\r
\r
assist-subtitles-hint = In-world directionele ondertitelingsmarkers\r
\r
assist-visible-sound-hint = In-world blok/entiteit geluid hoogtepunten\r
\r
assist-soundsight-hint = Visuele dreigingsring & verbeterde ondertiteling\r
\r
## Modrinth browser\r
\r
modrinth-title = Blader & Download Mods\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Categoriechar@@0n\r
\r
modrinth-sort = Sorteren\r
\r
modrinth-sort-relevance = Relevantie\r
\r
modrinth-sort-downloads = Meest gedownload\r
\r
modrinth-sort-updated = Onlangs bijgewerkt\r
\r
modrinth-sort-newest = Nieuwste\r
\r
modrinth-search = Zoek Modrinth mods…\r
\r
browser-search-modrinth-mod = Zoek Modrinth mods…\r
\r
browser-search-modrinth-resourcepack = Zoek in Modrinth bronpakketten…\r
\r
browser-search-modrinth-shader = Zoek Modrinth shaders…\r
\r
browser-search-curseforge-mod = Zoek naar CurseForge-mods…\r
\r
browser-search-curseforge-resourcepack = Zoek naar resource packs op CurseForge…\r
\r
browser-search-curseforge-shader = Zoek naar shaders op CurseForge…\r
\r
modrinth-searching = Modrint zoeken…\r
\r
modrinth-type-to-search = Typ om te zoeken.\r
\r
modrinth-no-results = Geen mods voor MC { $version }{ $loader } match "{ $query}".\r
\r
modrinth-installed = geïnstalleerd\r
\r
modrinth-queued = in wachtrij\r
\r
modrinth-by = door { $author } · { $downloads } downloads\r
\r
modrinth-by-author = door { $author}\r
\r
modrinth-download-count = { $downloads } downloads\r
\r
modrinth-unknown-author = Onbekend\r
\r
modrinth-select = Selecteer een mod om deze te inspecteren.\r
\r
modrinth-version = Versie\r
\r
modrinth-loading-versions = Versies laden…\r
\r
modrinth-latest = Laatste ({ $version})\r
\r
modrinth-latest-compatible = Meest recente compatible\r
\r
modrinth-no-mods = Geen mods geselecteerd\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } selected\r
\r
modrinth-clear = Verwijderen\r
\r
modrinth-review = Review en bevestig…\r
\r
modrinth-review-title = Fasen elke mod in de wachtrij plus de vereiste afhankelijkheden voor bevestiging\r
\r
modrinth-filters = Filters\r
\r
modrinth-selected-version = Geselecteerde versie\r
\r
modrinth-select-for-download = Selecteer voor download\r
\r
modrinth-remove-from-queue = Verwijderen uit wachtrij\r
\r
curseforge-key-required = CurseForge zoeken heeft uw persoonlijke API-sleutel nodig.\r
\r
curseforge-key-hint = Voeg het toe in Instellingen → API Keys, of installeer mods handmatig: download het .jar in uw browser, en gebruik daarna Toevoegen in het tabblad Mods.\r
\r
curseforge-install = Installeren\r
\r
curseforge-installed = { $name } is geïnstalleerd.\r
\r
curseforge-imported = { $name } is geïmporteerd in de map mods.\r
\r
curseforge-blocked = Geblokkeerde download\r
\r
curseforge-fallback-title = Handmatige download vereist\r
\r
curseforge-fallback-desc = { $name } is geblokkeerd voor directe distributie, zodat de launcher deze niet kan downloaden. Open het in je browser om te downloaden, en importeer dan de gedownloade .jar.\r
\r
curseforge-open-browser = Open in browser\r
\r
curseforge-import-jar = Gedownloade .jar… importeren\r
\r
modrinth-category-optimization = Optimalisatie\r
\r
modrinth-category-utility = Hulpprogramma's\r
\r
modrinth-category-library = Bibliotheek\r
\r
modrinth-category-worldgen = Wereld generatie\r
\r
modrinth-category-accessibility = Toegankelijkheid\r
\r
modrinth-category-technology = Technologie\r
\r
modrinth-category-adventure = Avontuur\r
\r
modrinth-category-decoration = Decoratie\r
\r
modrinth-category-mobs = Monsters\r
\r
modrinth-category-equipment = Uitrusting\r
\r
modrinth-category-food = Voedsel\r
\r
modrinth-category-storage = Opslagruimte\r
\r
modrinth-category-transportation = Vervoer\r
\r
modrinth-category-game-mechanics = Spel mechanica\r
\r
## Mod download review\r
\r
review-title = Download bevestigen\r
\r
review-desc = Je staat op het punt om de volgende mods te downloaden — alleen rijen met een controle worden gedownload.\r
\r
review-resolving = Mods en hun afhankelijkheden… oplossen\r
\r
review-mod = Mod\r
\r
review-version = Versie\r
\r
review-file = Bestand\r
\r
review-source = Bron\r
\r
review-size = Grootte\r
\r
review-required-by = vereist door { $mods}\r
\r
review-already-installed = reeds geïnstalleerd\r
\r
review-selection = je selectie\r
\r
review-advisory = Overgeslagen: { $note}\r
\r
review-empty = De wachtrij is leeg.\r
\r
review-downloading =\r
    { $count } { $count ->\r
        [one] bestand\r
       *[other] bestanden\r
    }…\r
\r
review-will-download = { $selected } van { $total } rijen wordt gedownload\r
\r
review-back = Achterzijde\r
\r
review-confirm = Bevestigen & downloaden\r
\r
review-confirm-button = … downloaden\r
\r
review-confirm-title = Download elk gecontroleerd bestand (SHA-1 geverifieerd) naar de map van de mod van deze instantie\r
\r
review-downloaded =\r
    Gedownloade { $count } { $count ->\r
        [one] mod bestand\r
       *[other] mod bestanden\r
    }.\r
\r
review-download-failed = Download mislukt: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Leespakket…\r
\r
install-instance-name = Naam instantie\r
\r
install-busy = Installeren…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Zet de downloads en overschrijvingen van het pakket naar een nieuwe instantie\r
\r
install-files = { $count } bestanden\r
\r
install-downloaded-title = { $downloads } gedownload, { $overrides } overschrijvingen uitgepakt\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (nieuwste stabiel)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Leespakket…\r
\r
twpack-desc = Het pakket stuurt mods, configuraties, bronpakketten en shader pakketten — nooit logs, crashrapporten of niet-instellingen. Elk archief pad wordt gevalideerd voordat het wordt geëxtraheerd.\r
\r
twpack-import-busy = … importeren\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Valideert elk archiefpad en extraheert vervolgens in een nieuwe instantie\r
\r
twpack-entries = { $count } invoergegevens\r
\r
## Icon picker\r
\r
icons-title = Instance pictogram\r
\r
icons-close = Afsluiten\r
\r
icons-close-aria = Sluit pictogram kiezer\r
\r
icons-sources-aria = Pictogram bronnen\r
\r
icons-tab-prism = Prisma / Freesm\r
\r
icons-tab-legacy = Klassiek (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Aangepaste afbeelding…\r
\r
icons-choose-aria = Kies een exemplaar icoon\r
\r
icons-custom-desc = Kies een PNG, JPG, SVG, WEBP of ICO van schijf. Het bestand wordt gekopieerd naar de instantie directory, zodat de instantie zichzelf bevat.\r
\r
icons-copying = … kopiëren\r
\r
icons-choose-file = Kies het bestand…\r
\r
## Accent picker\r
\r
accent-builtin = ingebouwd\r
\r
accent-preset-title = { $name } accent\r
\r
accent-preset-aria = { $name } accentkleur\r
\r
accent-custom = Aangepaste accentkleur\r
\r
accent-hex = Accent hex waarde\r
\r
accent-invalid = ongeldige hex\r
\r
accent-live = live voorbeeld\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = 3D voorbeeld niet beschikbaar\r
\r
skin-outer-toggle = De buitenste hoes/jasje aan/uit\r
\r
skin-outer = Buitenlaag: { $state}\r
\r
## Servers\r
\r
servers-title = Servers & P2P\r
\r
servers-new = Nieuwe Server\r
\r
servers-scanning = Scanservers…\r
\r
servers-empty-title = Nog geen lokale servers\r
\r
servers-empty-body = Maak er een met de wizard - Vanilla, Papier, Stof of de Rust-native PumpkinMC.\r
\r
server-state-running = Lopend\r
\r
server-state-starting = Starten\r
\r
server-state-stopping = Stoppen\r
\r
server-state-stopped = Gestopt\r
\r
server-connect = Minekube Connect\r
\r
server-tunnel-active = Tunnel actief\r
\r
server-waiting-endpoint = Wachten op eindpunt…\r
\r
server-offline = Offline\r
\r
server-copy-share = Kopieer link naar delen\r
\r
server-start-tunnel = Start om de tunnel te activeren\r
\r
server-reinstall-connect = (Her)installeer Connect plugin\r
\r
server-offline-notice = Offline Server Notitie: Met online-mode=false, kan iedereen verbinden met een gebruikersnaam of spoof beheerder UUIDs.\r
\r
server-install-authme = Installeren AuthMeReloaded (aanbevolen voor Offline Servers)\r
\r
server-graceful-stop = Goede halte\r
\r
server-start = Beginnen\r
\r
server-restart = Herstarten\r
\r
server-open-folder = Map openen\r
\r
server-edit-properties = Eigenschappen bewerken\r
\r
server-delete = Verwijderen\r
\r
server-no-output = Nog geen uitvoer - start de server.\r
\r
server-console-running = console commando…\r
\r
server-console-stopped = start de server eerst\r
\r
server-props-aria = Servereigenschappen bewerken\r
\r
server-props-title = server.properties — { $id}\r
\r
server-props-saved = Eigenschappen opgeslagen - herstart de server om toe te passen.\r
\r
server-action-failed = Server actie mislukt\r
\r
server-save-failed = Opslaan mislukt\r
\r
server-authme-installed = AuthMeReloaded geïnstalleerd op plugins/.\r
\r
server-connect-installed = Minekube Connect plugin geïnstalleerd op plugins/.\r
\r
server-share-copied = Deel adres gekopieerd - stuur het naar je vrienden!\r
\r
server-share-copy-failed = Kopiëren mislukt - selecteer het adres handmatig.\r
\r
server-delete-title = Server verwijderen?\r
\r
server-delete-message = Dit verwijdert de server map en elk bestand erin.\r
\r
server-created = Server { $name } aangemaakt.\r
\r
server-orphaned-badge = Versierd (actief)\r
\r
server-kill-orphaned = Vermoord proces\r
\r
server-connect-status-disabled = Uitgeschakeld\r
\r
server-connect-instructions = Vrienden verbinden via het gedeelde adres terwijl de server draait - geen poort forwarding. Het adres ziet eruit als jouwnaam.connect.minekube.net.\r
\r
server-connect-enable = Connectie inschakelen\r
\r
server-connect-disable = Verbinden uitschakelen\r
\r
server-connect-install = Installeer Plugin\r
\r
server-connect-remove = Connect verwijderen\r
\r
server-connect-enabled-toast = Minekube Connect ingeschakeld - de plugin installeert bij de volgende server.\r
\r
server-connect-disabled-toast = Minekube Connect uitgeschakeld.\r
\r
server-connect-removed = Minekube Connect plugin verwijderd.\r
# server control panel\r
\r
servers-manage = Beheren\r
\r
server-tab-console = Console\r
\r
server-tab-files = Bestanden\r
\r
server-tab-properties = Eigenschappen\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Back-ups\r
\r
server-tab-network = Netwerk\r
\r
server-metric-cpu = CPU\r
\r
server-metric-memory = Geheugen\r
\r
server-metric-disk = Schijf\r
\r
server-metric-uptime = Actief\r
\r
server-metric-state = Provincie\r
\r
server-metric-disk-hint = Totale grootte van de server map.\r
\r
server-address-label = Server Adres\r
\r
server-address-copied = Serveradres gekopieerd.\r
\r
server-copy-address = Serveradres kopiëren\r
\r
server-props-native-hint = Oorspronkelijke servers behouden hun poort in Pumpkin.toml - alleen server-port wordt hier toegepast.\r
\r
server-startup-preview = Opstart opdracht\r
\r
server-startup-memory-min = Min geheugen (MiB)\r
\r
server-startup-memory-max = Max geheugen (MiB)\r
\r
server-startup-port = Poort\r
\r
server-startup-jvm-flags = Aangepaste JVM vlaggen\r
\r
server-startup-jvm-hint = Ruimte-gescheiden; ingevoegd voor het geheugen markeren.\r
\r
server-startup-java = Java runtime\r
\r
server-startup-java-hint = Lege selectie van de beste auto-gedetecteerde runtime voor de serverversie.\r
\r
server-startup-eula = Accepteer de gebruikersovereenkomst automatisch\r
\r
server-startup-eula-hint = Schrijft eula=waar bij het opstarten, je blijft in afwachting van het bewerken van eula.txt.\r
\r
server-startup-running-block = Stop de server voordat u de start wijzigt.\r
\r
server-startup-saved = Opstarten opgeslagen - toegepast bij de volgende opstart.\r
\r
server-files-name = naam\r
\r
server-files-size = Grootte\r
\r
server-files-modified = Gewijzigd\r
\r
server-files-new-folder = Folder toevoegen\r
\r
server-files-folder-name = Folder Name\r
\r
server-files-folder-created = Map aangemaakt.\r
\r
server-files-upload = Bestanden uploaden\r
\r
server-files-uploaded = { $count } bestand(en) geüpload.\r
\r
server-files-archive = Archief geselecteerd\r
\r
server-files-archived = Gearchiveerd op { $name}\r
\r
server-files-delete-selected = Geselecteerde verwijderen\r
\r
server-files-delete-confirm = { $count } geselecteerde invoer verwijderen?\r
\r
server-files-deleted = { $count } item(s) verwijderd.\r
\r
server-files-not-editable = Alleen tekstconfiguraties kunnen hier worden bewerkt — gebruik Open Map voor andere bestanden.\r
\r
server-files-empty = Deze map is leeg.\r
\r
server-files-editor-title = Tekst editor\r
\r
server-files-unsaved = Niet-opgeslagen wijzigingen\r
\r
server-files-discard = Weggooien\r
\r
server-files-saved = Bestand opgeslagen.\r
\r
server-backups-desc = Back-ups van zip naar de wereld en identiteit configuraties in de backups map van de server.\r
\r
server-backups-create = Reservekopie maken\r
\r
server-backups-created = Aangemaakt\r
\r
server-backups-created-toast = Backup aangemaakt.\r
\r
server-backups-empty = Nog geen back-ups.\r
\r
server-backups-restore = Back-up terugzetten?\r
\r
server-backups-restore-confirm = { $name } over de huidige serverbestanden terugzetten?\r
\r
server-backups-restored = Back-up teruggezet — herstart de server om toe te passen.\r
\r
server-backups-delete-confirm = { $name } verwijderen?\r
\r
server-network-connect-desc = Minekube Connect geeft deze server een openbaar deeladres. Inschakelen in de aanmaak wizard.\r
\r
## New server wizard\r
\r
newserver-title = Nieuwe Server\r
\r
newserver-aria = Nieuwe server\r
\r
newserver-step1 = Kies de server software.\r
\r
newserver-checking = Controleren van beschikbare versies…\r
\r
newserver-cpu = Host CPU-doel: { $target } - inheemse versies worden ermee vergeleken ({ $label}).\r
\r
newserver-step2 = Kies de versie voor { $software}.\r
\r
newserver-fetching = Versies… ophalen\r
\r
newserver-step3 = Naam, poort en geheugen.\r
\r
newserver-name = Server naam\r
\r
newserver-name-placeholder = Mijn Server\r
\r
newserver-port = Poort\r
\r
newserver-memory = Geheugen: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = Max geheugen is onder min - de vlag wordt overgeslagen.\r
\r
newserver-step4 = Wie kan de server bereiken?\r
\r
newserver-local = Enkel lokaal\r
\r
newserver-local-desc = LAN en localhost - geen tunnel.\r
\r
newserver-connect = Schakel Minekube Connect Tunnel in\r
\r
newserver-connect-desc = Vrienden verbinden via het internet zonder poort doorsturen (connect.minekube.com).\r
\r
newserver-offline = Offline-modus (online-modus=false)\r
\r
newserver-offline-desc = Toestaan gescheurde / externe clients. TwilightMC beveelt AuthMeReloaded aan voor deze servers.\r
\r
newserver-offline-warning = Offline Server Kennisgeving: Met online-mode=false, kan iedereen verbinden met een gebruikersnaam of spoed van beheerder UUIDs. U kunt 1-klik op installeren AuthMeReloaded van de server kaart achteraf.\r
\r
newserver-create = Maak Server\r
\r
newserver-creating = … maken\r
\r
newserver-next-networking = Volgende: netwerken\r
\r
newserver-next = Volgende\r
\r
newserver-back = Achterzijde\r
\r
software-paper-note = Hoge prestaties Bukkit server\r
\r
software-purpur-note = Papieren vork, maximale configureerbaarheid\r
\r
software-vanilla-note = Officiële Mojang server\r
\r
software-fabric-note = Lichtgewicht mod lader\r
\r
software-pumpkin-note = Multithreaded native server\r
\r
software-velocity-note = Moderne proxy (geen wereld)\r
\r
software-forge-note = Mod Lader - auto-installer\r
\r
software-neoforge-note = Mod loader, auto-installer\r
\r
software-steel-note = Oorspronkelijke server, automatisch downloaden\r
\r
## BareBones gate\r
\r
barebones-title = Sjabloon voor zones vereist\r
\r
barebones-aria = Sjabloon voor zones vereist\r
\r
barebones-message = CleanroomMC vereist de BareBones Template (Cleanroom) mods (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) om 1.12.2 veilig op te starten.\r
\r
barebones-install = Installeer de core mods van Modrinth - geen sleutel nodig\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime voor 1.12.2 (forge)\r
\r
barebones-import = Importeer het gedownloade .zip-…\r
\r
barebones-import-note = CurseForge pack zip (manifest.json + overrides/)\r
\r
barebones-open = Open BareBones Template op CurseForge\r
\r
barebones-open-note = Download de zip daar, importeer deze dan hierboven\r
\r
barebones-scalar = Scalar Legacy is CurseForge-slecht: de 1-klik installatie dekt de andere drie en de poort passes zonder.\r
\r
barebones-close = Afsluiten\r
\r
barebones-launch = Start 1.12.2\r
\r
barebones-installed =\r
    { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy is CurseForge-only en is overgeslagen — de poort is tevreden zonder deze. Importeer de volledige BareBones zip als u dat ook wilt.\r
\r
barebones-imported =\r
    Geïmporteerde { $name } { $version }: { $count } { $count ->\r
        [one] override file\r
       *[other] override files\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] vermelde mod bestand is\r
       *[other] weergegeven mod bestanden zijn\r
    } niet gedownload — voeg een CurseForge API sleutel toe in Instellingen > API Keys om ze automatisch op te halen.\r
\r
barebones-import-filter = CurseForge modpack\r
\r
barebones-import-title = Importeer een CurseForge modpack zip\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Sleep een .mrpack of .twpack hiernaartoe\r
\r
install-modpack-or-paste = of plak het pad / URL hieronder\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack: https://modrinth.com/…\r
\r
install-modpack-installing = Installeren…\r
\r
install-modpack-install = Installeer .mrpack\r
\r
delete-title = Server verwijderen\r
\r
delete-body = { $name } en al zijn spelbestanden verwijderen?\r
\r
delete-move-trash = Naar prullenbak verplaatsen\r
\r
delete-move-trash-title = Verplaatst de map naar .twilight-prullenbak naast de hoofdmap\r
\r
delete-permanently = Permanent verwijderen\r
\r
delete-permanently-title = Verwijdert deze instantiesmap permanent\r
\r
prompt-rename-title = Hernoem exemplaar\r
\r
prompt-rename-message = Kies een nieuwe weergavenaam voor { $name}.\r
\r
prompt-rename-placeholder = Naam instantie\r
\r
prompt-rename-confirm = Hernoem\r
\r
dialog-export-instance = Server exporteren\r
\r
dialog-export-twpack = Server exporteren als .twpack\r
\r
dialog-export-zip = Server exporteren als .zip\r
\r
filter-zip-archive = Zip archief\r
\r
filter-twilight-pack = Schemering pakket\r
\r
filter-images = Afbeeldingen\r
\r
filter-mods = Aanpassingen\r
\r
edit-add-mods-title = Mods toevoegen\r
\r
dev-warning-banner = Niet-ondersteunde / Developer Modus: Niet-ondertekende developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 en --developer-single-player worden niet ondersteund en kunnen beschadigde werelden of breken met op.\r
\r
dev-copy-command-unredacted = Kopieer onredacte Launch Commando (bevat tokens)\r
\r
dev-copied-command-unredacted = Onredact lanceringscommando gekopieerd - houd het privé.\r
\r
dev-unredacted-warning = Dit commando bevat live sessie-tokens. Kopieer het alleen voor lokale debugging en deel het nooit.\r
\r
dev-provenance = Verkomst\r
\r
settings-dev-horizon = Horizon ontwikkelaarsvlaggen\r
\r
settings-dev-horizon-desc = Deze vlaggen hebben alleen effect op Horizon (native Rust) lanceringen en zijn alleen geïnjecteerd wanneer de ontwikkelaarsmodus is ingeschakeld.\r
\r
settings-dev-horizon-offline = Stel HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 in (build-van-bron / niet-ondertekend)\r
\r
settings-dev-horizon-single-player = Voltooi --ontwikkelaar-enkelvoudige speler\r
\r
settings-dev-horizon-allow-unsigned = Niet-ondertekende of lokale build-from-source Horizon binaries toestaan\r
\r
settings-dev-rss = Launcher-proces RSS\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Laatste start fases\r
\r
settings-dev-phase-preflight = Preflight\r
\r
settings-dev-phase-assets = Activa\r
\r
settings-dev-phase-natives = Inheemse Inheemse\r
\r
settings-dev-phase-spawn = Spawn\r
\r
settings-dev-phase-total = Totaal\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Nog geen lancering gemeten.\r
\r
settings-dev-history = Ontwikkelaar start geschiedenis\r
\r
settings-dev-history-desc = Begrensingslogboek voor lanceringen gemaakt in de ontwikkelaarsmodus.\r
\r
settings-dev-history-clear = Geschiedenis verwijderen\r
\r
settings-dev-history-clear-confirm = Alle opgenomen ontwikkelaarstarters wissen?\r
\r
settings-dev-history-cleared = Ontwikkelaar start geschiedenis gewist.\r
\r
settings-dev-history-empty = Er is geen ontwikkelaar start geregistreerd.\r
\r
settings-dev-history-flags = Vlaggen\r
\r
settings-dev-config-redacted = Gevoelige sleutels en tokens worden automatisch gewijzigd.\r
\r
dev-mode-tap-hint = Tik nog een paar keer op { $remaining } om de ontwikkelaarsmodus te ontgrendelen.\r
\r
dev-mode-disabled = Ontwikkelaarsmodus uitgeschakeld.\r
\r
dev-mode-active = Ontwikkelaar Modus\r
\r
dev-mode-badge = Ontwikkelaar\r
\r
settings-dev-master = App Developer Mode inschakelen\r
\r
settings-dev-master-desc = Master switch voor de diagnostiek, foutopsporing en herkomst van ontwikkelaarshouder. Zet het uit om elke ontwikkelaarshulpfunctie onmiddellijk uit te schakelen.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Workspace v{ $version}\r
\r
about-host = Host { $os } / { $arch}\r
\r
about-updates-title = Bijwerken\r
\r
about-updates-desc = Updates zijn altijd jouw keuze: TwilightMC polt nooit een server op de achtergrond of installeert iets zonder je klik.\r
\r
about-updates-deferred = Een handmatige, channel-bewuste "Controleren op updates" knop is op de pre-Beta roadmap. Voor die tijd gebruikt u de releases pagina om labels en checkups te bekijken.\r
\r
about-update-channel = Kanaal bijwerken\r
\r
about-update-check = Controleren op updates\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Huidige versie: { $version}\r
\r
about-update-latest = Laatste op { $channel }: { $tag}\r
\r
about-update-newer = Er is een nieuwere versie beschikbaar.\r
\r
about-update-current-ok = Je bent up to date in dit kanaal.\r
\r
about-update-open = Open Release Pagina\r
\r
about-update-notes = Release notities\r
\r
about-update-error = Updatecontrole mislukt: { $error}\r
\r
about-update-checksums = Controleer checksums.sha256 voordat u een gedownloade versie uitvoert.\r
\r
about-channels-title = Kanaal overzicht\r
\r
about-channel-stable = Stabiel\r
\r
about-channel-stable-desc = Volledig ondersteunde releases; bug fixes land alleen op de nieuwste Stable minor.\r
\r
about-channel-star = Ster (Beta)\r
\r
about-channel-star-desc = Functie complete bevriezing van de bèta-branch; alleen bugfixes en pooieren land daar.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Snel voorbeeld builds; formaten en markeringen kunnen veranderen tussen versies.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Rolbouw vanaf het hoofd; niet op elke push; nooit patched.\r
\r
about-ecosystem-title = ecosysteem & ondersteuning\r
\r
about-link-issues = Meld een bug\r
\r
about-link-crowdin = Crowdin vertalingen\r
\r
about-link-cas = twilight-cas op crates.io\r
\r
about-link-discord = Discord gemeenschap\r
\r
about-support-title = Vrijwillige ondersteuning\r
\r
about-support-desc = TwilightMC is gratis, advertentievrij en telemetrisch: cosmetica worden nooit verkocht. Ko-fi bijdragen zijn vrijwillig en gaan naar toekomstige code-ondertekeningskosten.\r
\r
about-security-title = Beveiliging & licentie\r
\r
about-security-desc = Binaries zijn vrijgegeven. Controleer downloads tegen checksums.sha256 en reproduceer ze van de openbare GitHub acties workflows voordat ze worden uitgevoerd.\r
\r
about-license-desc = Multi-tier licenties: utility crates (inclusief twilight-cas) zijn Apache-2.0; de launcher en app crates zijn AGPL-3.0-of-later.\r
\r
about-credits-desc = Credits: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin en Twitter Twemoji (CC-BY 4.0); met dank aan cheryy_on_top en mimoji voor de Blind/Deaf toegankelijkheidsinspiratie.\r
\r
about-credits-discord = Sabatank Discord\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Java automatisch downloaden\r
\r
settings-java-autodownload-desc = Download een geverifieerde JDK/JRE van officiële leveranciers naar de geconfigureerde Java Runtimes map. Gepubliceerde checksums zijn geverifieerd voordat extractie.\r
\r
java-download-major = Java versie\r
\r
java-download-action = Downloaden & installeren\r
\r
java-download-working = Java { $major } aan het downloaden.\r
\r
java-download-done = Java { $major }: { $path } geïnstalleerd\r
\r
java-download-error = Download mislukt: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Anonieme crashrapporten\r
\r
settings-crash-desc = Standaard wordt er niets verzameld of verzonden op de achtergrond. Een crash opent een voorvertoning van het redacte rapport en je beslist het te kopiëren, openen of versturen.\r
\r
settings-crash-enabled = Zet crashrapporten previews aan\r
\r
settings-crash-prompt = Vraag voor het verzenden van een crashrapport\r
\r
settings-crash-endpoint = Rapporteer eindpunt\r
\r
settings-crash-endpoint-hint = Optioneel HTTPS-eindpunt gebruikt door de verzendknop.\r
\r
settings-crash-saved = Crashrapporten instellingen opgeslagen.\r
\r
crash-title = Crashrapport (geanonimiseerd)\r
\r
crash-warning = Controleer elke regel hieronder. Niets wordt verzonden tenzij u op Verzenden klikt.\r
\r
crash-no-endpoint = Geen eindpunt geconfigureerd — kopieer het rapport of open in plaats daarvan een probleem.\r
\r
crash-disable = Niet meer vragen\r
\r
crash-copy = Rapport kopiëren\r
\r
crash-copied = Gekopieerd naar klembord.\r
\r
crash-issues = Open issue tracker\r
\r
crash-send = Rapport verzenden\r
\r
## Developer debug protocol\r
\r
crash-sending = … verzenden\r
\r
crash-sent = Rapport verzonden.\r
\r
crash-error = Verzenden mislukt: { $error}\r
\r
crash-close = Afsluiten\r
\r
header-back-home = Terug naar startpagina\r
\r
nav-back-home-title = Terug naar home\r
\r
client-oneclient-attribution = Community modpack door Polyfrost • Opgepakt via Modrinth\r
\r
client-oneclient-attribution-polyfrost = Gemeenschap modpack door Polyfrost • Opgepakt van Polyfrost CDN\r
\r
client-oneclient-mc-version = Minecraft versie\r
\r
client-oneclient-fetching = OneClient versies… ophalen\r
\r
client-oneclient-fetching-detail = Lees de ondertekende catalogus van Modrinth\r
\r
client-oneclient-refresh = Vernieuw OneClient catalogus\r
\r
client-oneclient-empty = Er zijn momenteel geen OneClient versies beschikbaar.\r
\r
client-oneclient-install = Installeren en starten\r
\r
client-oneclient-installing = Installeren…\r
\r
client-oneclient-update = Bijwerken & starten\r
\r
client-oneclient-installed = { $name } is geïnstalleerd\r
\r
client-twilightmc-client-title = TwilightMC Client Modpack\r
\r
client-twilightmc-client-desc = Officiële vanilla+ optimalisatie & HUD suite\r
\r
client-twilightmc-client-coming-soon = Binnenkort beschikbaar\r
\r
## Accounts\r
\r
settings-wallpaper = Achtergrond\r
\r
settings-wallpaper-desc = Toon een achtergrond achter de launcher: kies een gebundelde scène of gebruik je eigen afbeelding.\r
\r
settings-wallpaper-none = Geen achtergrond\r
\r
settings-wallpaper-custom = Aangepaste afbeelding\r
\r
settings-wallpaper-choose-image = Afbeelding kiezen\r
\r
settings-wallpaper-remove = Achtergrond verwijderen\r
\r
settings-wallpaper-dim = Overlay sterkte\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Schemering\r
\r
settings-wallpaper-preset-ocean = Oceaan\r
\r
settings-wallpaper-preset-forest = Bos\r
\r
settings-emoji-pack = Emoji pakket\r
\r
settings-emoji-pack-desc = De bestanden gebruikt voor emoji in de launcher. Ontbrekende gletjes vallen terug op Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Twitter artwork · de standaard\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google artwork · platte kleur\r
\r
emoji-pack-fluent-3d = Vloeiend 3D\r
\r
emoji-pack-hint-fluent-3d = Microsoft artwork · glanzend 3D\r
\r
emoji-pack-fluent-color = Vloeistof kleur\r
\r
emoji-pack-hint-fluent-color = Microsoft artwork · platte kleur\r
\r
emoji-pack-fluent-flat = Fluent vlak\r
\r
emoji-pack-hint-fluent-flat = Microsoft artwork · nauwelijks plat\r
\r
emoji-pack-fluent-high-contrast = Vloeiend hoog contrast\r
\r
emoji-pack-hint-fluent-high-contrast = Microsoft artwork · vet contrast\r
\r
cas-stats-reflinks = Reflinks: { $count}\r
\r
cas-stats-hardlinks = Hardlinks: { $count}\r
\r
cas-stats-junctions = Junces: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Kopieën: { $count}\r
\r
server-tab-overview = Overzicht.\r
\r
server-tab-analytics = Analyses\r
\r
server-tab-filesystem = Bestandssysteem\r
\r
server-tab-snapshots = Momentopnamen\r
\r
server-tab-schedules = Schema's\r
\r
server-tab-resources = Hulpmiddelen\r
\r
server-tab-settings = Instellingen\r
\r
server-tab-activity = Activiteit\r
\r
server-overview-loader = Lader\r
\r
server-overview-software = Software\r
\r
server-overview-version = Versie\r
\r
server-overview-java = Java runtime\r
\r
server-overview-java-auto = Automatisch-gedetecteerd\r
\r
server-overview-port = Poort\r
\r
server-overview-disk-of = van { $total}\r
\r
server-overview-recent = Laatste activiteit\r
\r
server-overview-no-activity = Nog geen activiteit opgenomen.\r
\r
server-analytics-desc = Live samples terwijl de server loopt; geschiedenis wordt bewaard voor deze sessie.\r
\r
server-analytics-cpu = CPU\r
\r
server-analytics-memory = Geheugen (MiB)\r
\r
server-analytics-disk = Schijf\r
\r
server-analytics-uptime = Actief\r
\r
server-analytics-samples = { $count } voorbeelden\r
\r
server-analytics-avg = gem\r
\r
server-analytics-peak = piek\r
\r
server-analytics-session = sessie\r
\r
server-analytics-empty-title = Nog geen voorbeelden\r
\r
server-analytics-empty = Start de server om live CPU, geheugen, schijf en uptime monsters te verzamelen.\r
\r
server-snapshots-desc = Lichtgewicht 'snapshots/' point-in-time snapshots (versie, grootte, tijdstempel, diff); in vergelijking met 'backups/' (\`.\r
\r
server-snapshots-create = Momentopname maken\r
\r
server-snapshots-created-toast = Snapshot gemaakt.\r
\r
server-snapshots-empty = Nog geen snapshots.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = { $name } over de huidige serverbestanden terugzetten?\r
\r
server-snapshots-restored = Snapshot hersteld - herstart de server om toe te passen.\r
\r
server-snapshots-delete-confirm = { $name } verwijderen?\r
\r
server-schedules-desc = Terugkerende taken die door de launcher worden uitgevoerd terwijl de server actief is.\r
\r
server-schedules-add = Schema toevoegen\r
\r
server-schedules-empty = Nog geen schema's.\r
\r
server-schedules-action = actie\r
\r
server-schedules-command = Console opdracht verzenden\r
\r
server-schedules-snapshot = Maak momentopname\r
\r
server-schedules-restart = Server herstarten\r
\r
server-schedules-command-label = Console opdracht\r
\r
server-schedules-interval = Elke (seconden)\r
\r
server-schedules-interval-hint = Minimaal 10 seconden.\r
\r
server-schedules-enabled = Ingeschakeld\r
\r
server-schedules-run-now = Nu uitvoeren\r
\r
server-schedules-executed = Schedule uitgevoerd.\r
\r
server-schedules-created = Planning toegevoegd.\r
\r
server-schedules-deleted = Schema verwijderd.\r
\r
server-schedules-needs-command = Voer de console-opdracht om te verzenden in.\r
\r
server-schedules-never = Nooit\r
\r
server-schedules-on = op\r
\r
server-schedules-off = UIT\r
\r
server-schedules-toggle = Dit schema in-/uitschakelen\r
\r
server-schedules-delete-confirm = Verwijder het { $action } schema?\r
\r
server-schedules-col-action = actie\r
\r
server-schedules-col-interval = Interval\r
\r
server-schedules-col-last = Laatst uitgevoerd\r
\r
server-schedules-col-state = Provincie\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Schedules vuren alleen terwijl de server draait.\r
\r
server-resources-desc = Visuele server config en de geïnstalleerde plugins/mods.\r
\r
server-resources-config = Server configuratie\r
\r
server-resources-port = Poort\r
\r
server-resources-max-players = Maximaal aantal spelers\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Moeilijkheidsgraad\r
\r
server-resources-gamemode = Spelmodus\r
\r
server-resources-online-mode = Online modus\r
\r
server-resources-online-hint = Online modus verwerpt ongeauthenticeerde clients. Het uitschakelen ervan vereist AuthMeReload.\r
\r
server-resources-saved = Configuratie opgeslagen - herstart de server om toe te passen.\r
\r
server-resources-content = Plugins & mods\r
\r
server-resources-content-empty = Geen .jar bestanden geïnstalleerd.\r
\r
server-resources-content-hint = Schakel een jar aan om hem in of uit te schakelen; importeer echte jars om inhoud toe te voegen.\r
\r
server-resources-import = .jar importeren\r
\r
server-resources-imported = { $count } jar(en) geïmporteerd.\r
\r
server-resources-enabled = Ingeschakeld\r
\r
server-resources-disabled = Uitgeschakeld\r
\r
server-resources-folder = Map\r
\r
server-settings-identity = Server identiteit\r
\r
server-settings-name = Server naam\r
\r
server-settings-name-hint = Hernoemen verplaatst de server map — stop eerst de server.\r
\r
server-settings-rename = Hernoem\r
\r
server-settings-renamed = Server hernoemd.\r
\r
server-settings-maintenance = Onderhoud\r
\r
server-settings-auto-eula = Accepteer de gebruikersovereenkomst automatisch\r
\r
server-settings-auto-eula-hint = Schrijft eula=waar bij elke start.\r
\r
server-settings-orphan-none = Geen weesproces.\r
\r
server-settings-orphan-clean = Opschonen van wezen\r
\r
server-settings-danger = Gevaarlijke zone\r
\r
server-settings-delete-hint = Verwijdert de server map en elk bestand erin.\r
\r
server-activity-desc = Aangehouden audit log van launcher acties voor deze server (laatste 200 items).\r
\r
server-activity-empty = Nog geen activiteit opgenomen.\r
\r
server-activity-col-time = Tijd\r
\r
server-activity-col-event = Gebeurtenis\r
\r
server-activity-col-detail = Detail\r
\r
server-activity-refresh = Vernieuwen\r
\r
server-activity-started = Server gestart\r
\r
server-activity-stopped = Server gestopt\r
\r
server-activity-killed = Server beëindigd\r
\r
server-activity-orphan_cleaned = Weesse schoongemaakt\r
\r
server-activity-command = Opdracht verzonden\r
\r
server-activity-snapshot_created = Momentopname gemaakt\r
\r
server-activity-snapshot_restored = Snapshot hersteld\r
\r
server-activity-file_modified = Bestand gewijzigd\r
\r
server-activity-file_uploaded = Bestand geüpload\r
\r
server-activity-schedule_executed = Uitgevoerd plannen\r
\r
server-activity-schedule_failed = Schema is mislukt\r
\r
server-activity-renamed = Server hernoemd\r
\r
server-activity-eula = Gebruikersovereenkomst instelling gewijzigd\r
\r
about-link-tangled = Gekleurde spiegel (alleen-lezen)\r
\r
about-credits-emoji = Emoji artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) en Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Automatisch downloaden Java...\r
\r
java-download-vendor = Leverancier\r
\r
java-download-image-type = Pakket type\r
\r
nav-home = Startpagina\r
\r
page-home-title = Startpagina\r
\r
page-home-subtitle = Je bibliotheek in een oogopslag\r
\r
home-eyebrow = TwilightMC Launcher\r
\r
home-welcome = Welkom terug, { $name}\r
\r
home-welcome-guest = Welkom bij TwilightMC\r
\r
home-resume-hint = Je laatste sessie: { $name}\r
\r
home-resume-empty = Kies een instantie om het afspelen te starten\r
\r
home-resume-title = Start de meest recent gespeelde instantie\r
\r
home-resume = Laatst Gespeelde Hervatten\r
\r
home-recent = Spring terug in\r
\r
home-open-library = Bibliotheek openen\r
\r
home-play = Afspelen\r
\r
home-open = Open\r
\r
home-open-title = Open de map van de instantie\r
\r
home-never-played = Nooit afgespeeld\r
\r
home-playtime-minutes = { $count } min gespeeld\r
\r
home-playtime-hours = { $count } uur gespeeld\r
\r
home-no-recent = Nog geen recent afgespeelde voorbeelden. Voeg er een uit de bibliotheek toe om aan de slag te gaan.\r
\r
home-discover = Ontdek op Modrint\r
\r
home-discover-desc = Populaire gemeenschapsprojecten, op aanvraag opgespoord. Geen advertenties, geen sponsors.\r
\r
home-filter-mods = Aanpassingen\r
\r
home-filter-modpacks = Modpacks\r
\r
home-discover-loading = Projecten laden…\r
\r
home-discover-offline = Offline — Modrinth kon niet worden bereikt.\r
\r
home-discover-empty = Niets trending op dit moment.\r
\r
home-retry = Opnieuw\r
\r
home-install = Installeren\r
\r
home-installed = { $name } is geïnstalleerd\r
\r
home-need-instance = Maak eerst een exemplaar aan, daarna mods installeren vanaf Home.\r
\r
home-view-project = Bekijken\r
\r
home-system = Systeem snapshot\r
\r
home-servers-card = Servers & P2P\r
\r
home-servers-card-desc = Beheer je servers en peer connecties\r
\r
home-cas-card = CAS-ruimte opgeslagen\r
\r
home-cas-card-desc = { $size } in de gedeelde link winkel\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Alleen de ontwikkelaarsmodus. Deze eindpunten stellen de lokale launcher staat bloot - binden aan localhost en vereisen een API-sleutel voordat ze overal worden blootgesteld.\r
\r
settings-dev-debug-http-plain-warning = Plain HTTP: verkeer is niet versleuteld.\r
\r
settings-dev-debug-no-auth-warning = Geen API-sleutel ingesteld: elke lokale beller wordt vertrouwd.\r
\r
settings-dev-debug-http-enabled = Inschakelen HTTP debug eindpunt\r
\r
settings-dev-debug-protocol-port = Poort\r
\r
settings-dev-debug-http-tls = TLS gebruiken\r
\r
settings-dev-debug-http-bind = Standaard gebonden aan 127.0.0.1\r
\r
settings-dev-debug-mcp-enabled = MCP eindpunt inschakelen\r
\r
settings-dev-debug-mcp-port = MCP poort\r
\r
settings-dev-debug-mcp-bind = Standaard gebonden aan 127.0.0.1\r
\r
settings-dev-debug-require-key = API-sleutel vereisen\r
\r
settings-dev-debug-no-key = Geen sleutel gegenereerd\r
\r
settings-dev-debug-generate-key = Sleutel genereren\r
\r
settings-dev-debug-clear-key = Verwijderen\r
\r
settings-dev-debug-copy-key = Kopiëren\r
\r
settings-dev-debug-cert = Certificaat\r
\r
settings-dev-debug-cert-pending = nog niet gegenereerd\r
\r
settings-dev-debug-copy-cert = Pad kopiëren\r
\r
settings-dev-debug-scopes = Lees scopes\r
\r
settings-dev-debug-copy-mcp = MCP configuratie kopiëren\r
\r
settings-dev-debug-protocol-refresh = Vernieuwen\r
\r
settings-dev-debug-protocol-export = Exporteer trace\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Nog geen debug gebeurtenissen vastgelegd.\r
\r
settings-dev-debug-key-generated = API-sleutel gegenereerd.\r
\r
settings-dev-debug-copied = Gekopieerd naar klembord.\r
\r
## Packs\r
\r
packs-delete-title = Verwijder { $name}\r
\r
wizard-modrinth-packs = Modpacks voor modulen\r
\r
wizard-modrinth-search = Zoek Modrinth modpacks…\r
\r
wizard-technic-packs = Technische Modpacks\r
\r
wizard-technic-search = Zoek naar Technic-modpacks…\r
\r
wizard-atlauncher-packs = ATLauncher Modpacks\r
\r
wizard-atlauncher-search = Zoek naar ATLauncher-modpacks…\r
\r
wizard-atlauncher-loading = ATLauncher-modpacks laden…\r
\r
wizard-atlauncher-empty = Er komen geen ATLauncher modpacks overeen met deze zoekopdracht.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Voed het Beest\r
\r
wizard-ftb-import-only = FTB pakketten zijn alleen geïmporteerd. Download het pakket met de FTB app of van feed-the-beast. om, importeer het archief hier. TwilightMC gebruikt geen FTB API-sleutel.\r
\r
wizard-ftb-import-action = Importeer een FTB pakket\r
\r
wizard-pack-version = Versie\r
\r
wizard-pack-install = Installeren\r
\r
wizard-pack-installing = Installeren…\r
\r
settings-services-pastebin = Pastebin Service\r
\r
settings-services-pastebin-desc = Optionele log / crash upload & share. Type, base URL en token blijven bestaan en lege base URL gebruikt de standaard service.\r
\r
settings-pastebin-type = Soort service plakken\r
\r
settings-pastebin-base-url = Basis URL\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = optioneel\r
\r
settings-services-servers = Service servers\r
\r
settings-metadata-server = Metagegevens server\r
\r
settings-metadata-server-desc = Aangepaste Meta v1 basisURL; leeg = standaard Mojang/Prism/Freesm fout over keten.\r
\r
settings-assets-server = Assets Server\r
\r
settings-fml-libraries-server = Oude FML Libraries Server\r
\r
settings-fml-libraries-server-desc = Aangepaste Legacy Forge/FML bibliotheken basis URL (Minecraft 1.5.2 en eerder); leeg = standaard.\r
\r
settings-user-agent = User Agent\r
\r
settings-use-default = Standaard gebruiken\r
\r
settings-services-api-keys = API sleutels\r
\r
settings-msa-client-id = Microsoft Authenticatie (MSA Client ID)\r
\r
settings-msa-client-id-desc = Aangepaste override; leeg = ingebouwde standaard.\r
\r
settings-modrinth-token = Modrinth (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = optionele persoonlijke token\r
\r
settings-modrinth-token-desc = Optionele persoonlijke token gekoppeld via authorisatie wanneer geconfigureerd; leeg = sleutelloos. Nooit meer getoond na opslaan.\r
\r
settings-technic-key = Techniek (Technische API / Platform Key)\r
\r
settings-technic-api-base = Technische API basisURL\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Services opgeslagen.\r
\r
wizard-curseforge-packs = CurseForge Modpacks\r
\r
wizard-curseforge-search = Zoek naar modpacks op CurseForge…\r
\r
wizard-curseforge-keyless = CurseForge heeft een API-sleutel nodig en integratie ingeschakeld. Configureer het in Instellingen -> Diensten-> API Keys -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Open in de browser om handmatig te downloaden\r
\r
worlds-browse-curseforge = Blader door CurseForge Werelden\r
\r
worlds-curseforge-title = CurseForge Werelden\r
\r
worlds-curseforge-notice = CurseForge werelden hebben CurseForge ingeschakeld + een API key nodig. Als een wereld is geblokkeerd voor distributie, open deze in uw browser en importeer deze handmatig.\r
\r
worlds-curseforge-install = Installeren\r
\r
worlds-curseforge-blocked = Geblokkeerd voor distributie\r
\r
worlds-curseforge-installed = CurseForge wereld geïnstalleerd.\r
\r
settings-pastebin-type-custom = Aangepaste\r
\r
platform-custom = Aangepaste\r
\r
platform-import = Importeren\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = CurseSmeed\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrint\r
\r
platform-technic = Techniek\r
\r
loader-none = geen\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Smederij\r
\r
loader-fabric = Stof\r
\r
loader-quilt = Kilt\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Schoonkamer\r
\r
loader-legacy-fabric = Oude stof\r
\r
loader-horizon = Horizon (Rust)\r
\r
browse-search-worlds-curseforge = Zoek in CurseForge werelden.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Alleen downloadbaar\r
\r
browse-worlds-no-downloadable = Geen downloadbare werelden gevonden met dit filter.\r
\r
browse-worlds-searching = CurseForge zoeken.\r
\r
browse-worlds-files-loading = Laden van wereldbestanden.\r
\r
browse-worlds-select = Selecteer een wereld om het te inspecteren.\r
\r
browse-worlds-files-empty = Er zijn geen bestanden weergegeven voor deze wereld.\r
\r
browse-worlds-file-version = Wereld bestand\r
\r
browse-worlds-download-install = Download & installeer wereld\r
\r
browse-worlds-installing = Wereld wordt geïnstalleerd.\r
\r
browse-worlds-blocked-fallback = Deze wereld is geblokkeerd voor distributie. Open de CurseForge pagina in uw browser om deze handmatig te downloaden.\r
\r
browse-worlds-open-page = CurseForge pagina openen\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Geblokkeerd voor distributie\r
\r
download-stage-downloading = Downloaden\r
\r
download-stage-installing = Installeren\r
\r
download-stage-resolving = Oplossen\r
\r
download-stage-extracting = Uitpakken\r
\r
edit-components-loader-version = Loader versie: { $version}\r
\r
edit-components-loader-latest = laatste keer stabiel\r
\r
edit-loader-title = Wijzig mod lader\r
\r
edit-loader-desc = Werkt de metadata van deze instantie bij. Loader artefacten worden gedownload in het launch; geen bestanden worden nu gekopieerd.\r
\r
edit-loader-horizon-note = Horizon is een native Rust motor en kan hier niet worden gewisseld.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Loader versie (leeg = laatste stabiel)\r
\r
edit-loader-save = Pas lader toe\r
\r
edit-loader-saving = Toepassen.\r
\r
edit-loader-saved = Mod lader bijgewerkt.\r
\r
edit-vanilla-title = Geen mod loader geïnstalleerd\r
\r
edit-vanilla-desc = Vanilla en Horizon instanties kunnen geen mods uitvoeren. Installeer Fabriek, Quilt, Forge, NeoForge of een andere ondersteunde lader in versie componenten, en kom daarna terug om mods toe te voegen.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Installeer een mod loader voordat u mods downloadt.\r
\r
edit-show-incompatible = Toon niet-compatibele\r
\r
edit-sort-enabled = Ingeschakeld\r
\r
edit-sort-name = naam\r
\r
edit-sort-version = Versie\r
\r
edit-sort-size = Grootte\r
\r
edit-sort-modified = Gewijzigd\r
\r
edit-mods-no-match = Geen geïnstalleerde mods komen overeen met dit filter.\r
\r
edit-mod-actions = acties\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Ingeschakeld\r
\r
edit-mod-disabled = Uitgeschakeld\r
\r
edit-mod-description-empty = De metagegevens van deze modus bevatten geen beschrijving.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Bestand\r
\r
edit-mod-incompatible-badge = Incompatibel\r
\r
edit-mod-incompatible-version = Deze mod is niet gemaakt voor Minecraft { $version}.\r
\r
edit-select-mod-hint = Selecteer een mod om de metadata ervan te inspecteren en deze in te schakelen, uitschakelen of verwijderen.\r
\r
edit-view-configs = Bekijk configuraties\r
\r
edit-view-configs-title = Opent de instantie configuratie map\r
\r
mod-show-incompatible = Toon niet-compatibele\r
\r
mod-incompatible = Incompatibel\r
\r
mod-incompatible-title = Incompatibele versie\r
\r
mod-incompatible-confirm = Deze versie komt niet overeen met de versie van Minecraft of loader. Toch installeren?\r
\r
mod-install-anyway = Toch installeren\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Sommige mods kunnen niet automatisch worden gedownload\r
\r
curse-blocked-explain = Deze CurseForge mods zijn geblokkeerd voor de distributie van derden of kunnen niet worden opgelost. Download ze in uw browser, en installeert TwilightMC die overeenkomen met jars automatisch in minecraft/mods\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Open\r
\r
curse-blocked-open-all = Alles openen\r
\r
curse-blocked-downloads-watcher = Bekijkt uw Downloads map voor overeenkomende .jar bestanden\r
\r
curse-blocked-watching = Downloads bekijken\r
\r
curse-blocked-installed = Geinstalleerd\r
\r
curse-blocked-still-missing = Nog steeds ontbreekt\r
\r
curse-blocked-exact-url = Exacte download URL\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Beveiligingsgegevens per Modgrade\r
\r
modgrade-view-page = Bekijk op Modgrade\r
\r
modgrade-confirmed-malware = Bevestigde malware\r
\r
modgrade-warning = Beveiliging waarschuwing\r
\r
modgrade-blocked-download = Download geblokkeerd: malware bevestigd op dit platform\r
\r
modgrade-not-checked = Niet gecontroleerd\r
\r
modgrade-offline = Offline: met behulp van veiligheidsgegevens in de cache\r
\r
modgrade-feed-enabled = Modgrade malware feed (offline, nul-telemetry)\r
\r
modgrade-live-lookup-enabled = Modgrade live project opzoeken (opt-in)\r
\r
modgrade-settings-section = Modgrade Beveiliging\r
\r
settings-instances-source = Instance directory bron\r
\r
settings-instances-source-twilightmc = TwilightMC map\r
\r
settings-instances-source-prism = Prisma / MultiMC map\r
\r
settings-instances-source-freesm = Freesm map\r
\r
settings-instances-source-auto = Automatisch (prefereert Prism/Freesm)\r
\r
dialog-export-mrpack = Modrintiepakket exporteren\r
\r
filter-mrpack = Modrine-pakket (.mrpack)\r
\r
edit-export-mrpack = Exporteer .mrpack\r
\r
settings-unlocked-secrets = Ontgrendelde Geheimen\r
\r
settings-unlocked-secrets-desc = Geheime thema's die je hebt ontdekt.\r
\r
settings-secret-theme = Geheim thema\r
\r
easter-egg-unlocked = Geheim thema ontgrendeld: { $name}\r
\r
badapple-title = Slechte app!!\r
\r
badapple-play = Afspelen\r
\r
badapple-pause = Onderbreken\r
\r
badapple-reset = Reset\r
\r
badapple-close = Afsluiten\r
\r
badapple-canvas-label = Slechte Apple silhouet animatie\r
\r
badapple-note = Een monochrome silhouette tribute. Er wordt geen audio gebundeld.\r
\r
theme-preset-christmas-dark = Kerstmis Donker\r
\r
theme-preset-christmas-light = Kerstmis Licht\r
\r
settings-seasonal-theme = Seizoensgebonden Thema (Auto Kerstmis in december)\r
\r
settings-seasonal-theme-desc = Schakel in december automatisch over naar Kerstmis donker of licht.\r
\r
settings-seasonal-enabled = Seizoensgebonden thema ingeschakeld.\r
\r
settings-seasonal-disabled = Seizoensgebonden thema uitgeschakeld.\r
\r
settings-december-banner = Het is december — probeer Kerstmis Donker / Licht?\r
\r
settings-december-apply = Pas kerstthema toe\r
\r
settings-december-dismiss = Uitschakelen\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Onderdelen laden.\r
\r
vc-filter-placeholder = Filter componenten.\r
\r
vc-col-name = naam\r
\r
vc-col-version = Versie\r
\r
vc-col-type = Type\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Tussentijdse toewijzingen\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Aangepaste\r
\r
vc-badge-custom = Aangepaste\r
\r
vc-badge-disabled = Uitgeschakeld\r
\r
vc-toggle-enabled = Schakelaar ingeschakeld\r
\r
vc-saved = Onderdeel opgeslagen.\r
\r
vc-removed = Onderdeel verwijderd.\r
\r
vc-customized = Component aangepast in een lokale patch.\r
\r
vc-reverted = Lokale patch teruggedraaid.\r
\r
vc-version-changed = Versie ingesteld op { $version}.\r
\r
vc-patch-saved = Patch opgeslagen.\r
\r
vc-added = Onderdeel toegevoegd.\r
\r
vc-jarmod-added = Jar mod toegevoegd.\r
\r
vc-install-loader = Installeer Loader...\r
\r
vc-change-version = Versie... wijzigen\r
\r
vc-move-up = Omhoog verplaatsen\r
\r
vc-move-down = Omlaag verplaatsen\r
\r
vc-remove = Verwijderen\r
\r
vc-customize = Aanpassen\r
\r
vc-revert = Terugzetten\r
\r
vc-edit-json = Bewerk JSON...\r
\r
vc-add-empty = Leeg toevoegen...\r
\r
vc-add-jarmod = Toevoegen aan Minecraft.jar...\r
\r
vc-download-all = Alles downloaden\r
\r
vc-reload = Reload\r
\r
vc-apply = Toepassen\r
\r
vc-add = Toevoegen\r
\r
vc-loader-installed = Lader geïnstalleerd.\r
\r
vc-loader-note = Overeenkomende tussenliggende toewijzingen en LWJGL worden automatisch toegevoegd indien nodig.\r
\r
vc-mapping-version = Intermediaire versie (leeg = match Minecraft)\r
\r
vc-mapping-version-hint = match Minecraft\r
\r
vc-change-version-title = Verandering: { $name}\r
\r
vc-version-search = Zoek versies.\r
\r
vc-version-manual = Of voer een versie handmatig in.\r
\r
vc-no-versions = Geen versies gevonden.\r
\r
vc-type-release = Vrijgeven\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Oude bèta\r
\r
vc-type-old-alpha = Oude Alfa\r
\r
vc-recommended = Aanbevolen\r
\r
vc-detail-kind = Vriendelijk\r
\r
vc-detail-local-patch = Lokale patch\r
\r
vc-detail-requires = Vereist\r
\r
vc-edit-json-hint = Lokale patches/<uid>.json override. UID kan niet worden gewijzigd.\r
\r
vc-empty-name = Naam onderdeel\r
\r
vc-download-all-done = { $count } componenten opgehaald.\r
\r
vc-detail-provenance = Verkomst\r
\r
vc-provenance-upstream = Stroomopwaarts Meta\r
\r
vc-detail-conflicts = Conflicten\r
\r
common-copied = Gekoppeld\r
\r
server-copy-failed = Kon niet kopiëren\r
\r
server-state-crashed = Gecrasht\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Software\r
\r
server-tab-plugins = Plug-ins\r
\r
server-address = Server Adres\r
\r
server-backups-open = Open\r
\r
server-snapshots-note = Notitie\r
\r
server-snapshots-meta = Versie / bestanden\r
\r
server-snapshots-created = Snapshot gemaakt.\r
\r
server-software-desc = Switch, upgrade, downgrade, of herinstalleer server software en Minecraft versie in plaats. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\` en \`eula.txt\` worden behouden.\r
\r
server-software-current = Stroom\r
\r
server-software-label = Server software\r
\r
server-software-version = Minecraft versie\r
\r
server-software-loader-version = Loader versie (optioneel)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` worden bewaard; het stale artefact is opnieuw opgelost.\r
\r
server-software-blocked-running = Stop de server voordat je software verandert.\r
\r
server-software-applying = Toepassen.\r
\r
server-software-apply = Pas software toe\r
\r
server-software-updated = Server software bijgewerkt.\r
\r
server-plugins-desc = Beheer \`.jar\`s in \`plugins/\` (Paper/Purpur/Velocity) of \`mods/\` (Fabric/Forge/NeoForge); enable/disable (\`.jar.disabled\`), uploaden, verwijderen en 1-klik installeren vanaf Modrinth. Modgrade safety checked.\r
\r
server-plugins-add-local = Upload .jar\r
\r
server-plugins-empty = Geen plugins/mods geïnstalleerd.\r
\r
server-plugins-added = Plugin toegevoegd.\r
\r
server-plugins-installed = Plugin geïnstalleerd.\r
\r
server-plugins-delete-confirm = { $name } verwijderen?\r
\r
server-plugins-enable = Inschakelen\r
\r
server-plugins-disable = Uitschakelen\r
\r
server-plugins-search-placeholder = Zoek Modrinth plugins / mods...\r
\r
server-plugins-no-results = Geen resultaten.\r
\r
server-plugins-install = Installeren\r
\r
server-stop = Stoppen\r
\r
security-passed = Veilig / Doorgegeven\r
\r
security-warning = Waarschuwing\r
\r
security-confirmed-malware = Bevestigde Malware\r
\r
security-unverified = Ongeverifieerd / Verwijderd\r
\r
security-not-checked = Niet gecontroleerd\r
\r
security-scan-safety = Veiligheid scannen\r
\r
security-scan-plugins-safety = Scan Plug-ins Veiligheid\r
\r
security-scanning = Scannen.\r
\r
security-scanned = Veiligheidsscan voltooid.\r
\r
security-scan-failed = Scannen mislukt.\r
\r
security-attribution = Beveiligingsgegevens per Modgrade.\r
\r
security-section = Beveiliging & Malware Scannen\r
\r
security-offline-note = Offline malware.json feed gebruikt nul per mod telemetry; live lookup alleen query's public Modrinth/CurseForge IDs of geselecteerde bestandshashes wanneer getriggerd.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Modrinth hash verificatie (version_file SHA-1)\r
\r
security-block-malware = Bevestigde malware kan niet worden gedownload.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & Geheugen\r
\r
inst-settings-tab-window = Venster & Console\r
\r
inst-settings-tab-env = Omgeving & Commando's\r
\r
inst-settings-tab-notes = Opmerkingen\r
\r
inst-settings-override = Algemene instellingen overschrijven\r
\r
inst-settings-reset = Standaardinstellingen herstellen\r
\r
inst-settings-save = Instellingen opslaan\r
\r
inst-settings-saved = Instantie instellingen opgeslagen.\r
\r
inst-settings-reset-done = Instantie overschrijft naar globale standaardwaarden teruggezet.\r
\r
inst-settings-loading = Instanties laden...\r
\r
inst-settings-save-failed = Kan instance instellingen niet opslaan.\r
\r
inst-settings-using-global = Globale launcher instellingen gebruiken.\r
\r
inst-settings-java-title = Java Installatie\r
\r
inst-settings-java-select = Ontdekt Java Runtime\r
\r
inst-settings-java-auto = Automatisch detecteren / Globale standaard\r
\r
inst-settings-java-path = Aangepaste Java uitvoerbaar\r
\r
inst-settings-java-path-placeholder = Pad naar javaw / java uitvoerbaar\r
\r
inst-settings-java-browse = Bladeren...\r
\r
inst-settings-java-skip-compat = Controle van Java compatibiliteit overslaan\r
\r
inst-settings-memory-title = Geheugen & Garbage Collector\r
\r
inst-settings-memory-min = Minimaal geheugen (MiB)\r
\r
inst-settings-memory-max = Maximum geheugen (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Standaard\r
\r
inst-settings-gc-auto = Automatisch\r
\r
inst-settings-gc-zgc = Generationele ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = Aikar's G1GC\r
\r
inst-settings-gc-custom = Aangepaste\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Argument applicatie\r
\r
inst-settings-jvm-mode-replace = Vervang globale JVM-argumenten\r
\r
inst-settings-jvm-mode-append = Toevoegen aan globale JVM-argumenten\r
\r
inst-settings-jvm-args-placeholder = bijv. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Spel venster\r
\r
inst-settings-window-maximized = Start gemaximaliseerd / volledig scherm\r
\r
inst-settings-window-width = Vensterbreedte (px)\r
\r
inst-settings-window-height = Vensterhoogte (px)\r
\r
inst-settings-console-title = Console & Account\r
\r
inst-settings-console-inherit = Globaal overnemen\r
\r
inst-settings-console-yes = ja\r
\r
inst-settings-console-no = Neen\r
\r
inst-settings-show-console = Console weergeven tijdens het uitvoeren\r
\r
inst-settings-auto-close-console = Sluit de console automatisch als het spel schoon afsluit\r
\r
inst-settings-account-label = Voorkeur account\r
\r
inst-settings-account-global = Actieve globale account gebruiken\r
\r
inst-settings-env-title = Omgeving variabelen\r
\r
inst-settings-env-desc = Aangepaste omgevingsvariabelen doorgegeven aan het Minecraft-subproces.\r
\r
inst-settings-env-key = Variabele naam\r
\r
inst-settings-env-value = Waarde\r
\r
inst-settings-env-add = Variabele toevoegen\r
\r
inst-settings-env-empty = Geen omgevingsvariabelen per instantie gedefinieerd.\r
\r
inst-settings-commands-title = Start commando's & hooks\r
\r
inst-settings-commands-warning = Beveiligingsnotitie: Wrapper, pre-launch, en post-exit commando's worden direct uitgevoerd met uw lokale gebruikersrechten. Voer alleen commando's in die u vertrouwt.\r
\r
inst-settings-wrapper-cmd = Omslag Opdracht\r
\r
inst-settings-wrapper-placeholder = bijv. gamemoderun of mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Voorstart opdracht\r
\r
inst-settings-prelaunch-placeholder = Werkt voordat Minecraft start (start zonder nul verlaten abortussen starten)\r
\r
inst-settings-postexit-cmd = Opdracht na afsluiten\r
\r
inst-settings-postexit-placeholder = Loopt uit na Minecraft afsluiten\r
\r
inst-settings-commands-vars-hint = Beschikbare variabelen: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Instantie notities\r
\r
inst-settings-notes-desc = Persoonlijke notities, modpack herinneringen of serveradressen voor deze instantie.\r
\r
inst-settings-notes-placeholder = Schrijf notities voor deze instantie...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Automatisch optimaliseren & dedupliceren na installaties\r
\r
cas-auto-deduplicate-desc = Voert niet-blokkerende achtergrondontduplicatie uit van mods/, resourcepacks/, en shaderpacks/ in de algemene CAS-winkel wanneer koppeling met nul-kopiëren is ingeschakeld.\r
\r
security-partly-checked = deels gecontroleerd\r
\r
security-modgrade-lookup = Modgrade zoeken\r
\r
security-modgrade-lookup-title = Voer Modgrade Project Lookup API controle uit\r
\r
security-modgrade-looking-up = Aan het kijken...\r
\r
security-modgrade-lookup-done = Modgrade opzoeken voltooid ({ $count } item(s) gecontroleerd).\r
\r
security-modgrade-lookup-failed = Modgrade opzoeken is mislukt.\r
\r
security-modgrade-view-page = Bekijk op Modgrade\r
`;export{e as default};
