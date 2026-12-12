const e=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Cancel·lar\r
\r
common-save = Desa\r
\r
common-close = Tanca\r
\r
common-open = Obert\r
\r
common-reset = Restablir\r
\r
common-restore = Restablix\r
\r
common-delete = Suprimeix\r
\r
common-clear = Clar\r
\r
common-copy = Copia\r
\r
common-rename = Canvia el nom\r
\r
common-back = Enrere\r
\r
common-next = Següent\r
\r
common-add = Afegeix\r
\r
common-retry = Tornar a provar\r
\r
common-refresh = Actualitzar\r
\r
common-loading = Cargant…\r
\r
common-unknown = desconegut\r
\r
common-none = Cap\r
\r
common-on = en\r
\r
common-off = apagat\r
\r
common-active = Actiu\r
\r
common-default = per defecte\r
\r
common-custom = personalitzat\r
\r
common-ok = D'acord\r
\r
backend-unavailable = El backend de Tauri no està disponible en aquesta previsualització.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Avís\r
\r
alert-cancel = Cancel·lar\r
\r
alert-ok = D'acord\r
\r
toast-dismiss = Feu clic per descartar\r
\r
toast-region-label = Notificacions\r
\r
toast-logs-copied = Registres copiats al porta-retalls.\r
\r
toast-copy-failed = La còpia ha fallat: { $error}\r
\r
toast-launch-failed = El llançament ha fallat: { $error}\r
\r
toast-renamed = Renombrat com a { $name}.\r
\r
toast-rename-failed = El canvi de nom ha fallat: { $error}\r
\r
toast-exported-twpack = Exportat { $name } com a .twpack.\r
\r
toast-export-failed = L'exportació ha fallat: { $error}\r
\r
toast-shortcut-created = Caminet creat: { $path }\r
\r
toast-shortcut-failed = El camí curt ha fallat: { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Instances\r
\r
nav-servers = Servidors i P2P\r
\r
nav-downloads = Descàrregues\r
\r
nav-settings = Configuració\r
\r
nav-accounts = Comptes\r
\r
nav-add-instance = Afegeix instància\r
\r
nav-manage-accounts = Gestiona comptes\r
\r
nav-manage-signin = gestionar i iniciar sessió\r
\r
nav-expand-sidebar = Expandir la barra lateral\r
\r
nav-collapse-sidebar = Tanca la barra lateral\r
\r
nav-back-instances-title = Tornar a la biblioteca d'instàncies\r
\r
mode-launcher = Lançador\r
\r
mode-client = Client\r
\r
status-ready = A punt\r
\r
status-launching = Executant { $name }…\r
\r
status-launching-server = Executant { $name } → { $server }…\r
\r
status-launching-world = Executant { $name } → món "{ $world }"…\r
\r
status-launch-failed = El llançament ha fracassat\r
\r
status-modpack-installed = Modpack instal·lat.\r
\r
status-instance-trash = Instance traslladada a la paperera.\r
\r
status-instance-deleted = Instance eliminada.\r
\r
status-moved-group = Mou { $name } a { $group}.\r
\r
status-ungrouped = { $name } no està agrupat.\r
\r
status-copied = Copiat { $name}.\r
\r
status-copy-failed = La còpia ha fallat: { $error}\r
\r
status-renamed = Renombrat { $name } a { $newName}.\r
\r
status-exported = Exportat a { $path}.\r
\r
status-packing = Com comprimir amb 7z…\r
\r
status-shortcut-created = Cortatges creats: { $path}\r
\r
status-instance-created = Instance { $name } creada.\r
\r
status-twpack-imported = .twpack importat.\r
\r
status-file-picker-unavailable = El selector de fitxers no està disponible en aquesta compilació.\r
\r
status-java-saved = Configuració de Java desada.\r
\r
status-folders-updated = Les carpetes s'han actualitzat.\r
\r
status-staging-cleaned = Escenari net.\r
\r
page-instances-title = Instances\r
\r
page-instances-subtitle = La teva biblioteca — obre l'assistent o deixa caure un paquet.\r
\r
page-servers-title = Servidors i P2P\r
\r
page-servers-subtitle = Crea i executa servidors locals amb el túnel Minekube Connect.\r
\r
page-downloads-title = Descàrregues\r
\r
page-downloads-subtitle = Les descàrregues directes arribaran en una fita posterior.\r
\r
header-back-instances = Tornar a instàncies\r
\r
action-add-instance = Afegeix instància\r
\r
action-instance-folder = carpeta d'instància\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Configuració\r
\r
filter-instances = Filtre d'instàncies…\r
\r
console-title = Caixó de la consola (Registres en temps real)\r
\r
console-running = corren\r
\r
console-clear = Clar\r
\r
console-copy = Copia\r
\r
console-kill = Mata\r
\r
console-hide = Amagar\r
\r
console-collapse = Tanca la consola\r
\r
console-expand = Expandir consola\r
\r
console-collapse-short = Col·lapse\r
\r
console-kill-title = Mata el procés del joc\r
\r
console-empty = La sortida del joc apareix aquí un cop el llances.\r
\r
console-kill-requested = Assassinat sol·licitat\r
\r
console-exit-code = El llançador va descobrir que el procés s'havia acabat amb el codi de sortida { $code } o 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Instances\r
\r
grid-no-match = Cap instància no coincideix amb "{ $query}".\r
\r
grid-empty-title = Encara no hi ha cap instància\r
\r
grid-empty-body = Crea'n un a partir d'una llista de versions, o deixa caure un .mrpack / .twpack al assistent.\r
\r
grid-add = Afegeix instància\r
\r
instance-never-played = Mai no he jugat\r
\r
instance-menu = Menú\r
\r
instance-play = Reprodueix\r
\r
instance-edit = Edita instància\r
\r
instance-open-folder = Obre la carpeta\r
\r
instance-view-logs = Veure registres\r
\r
instance-delete = Suprimeix\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, darrera partida el { $date }, total de partides { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } instal·lat\r
\r
instance-name = Nom de l'instància\r
\r
## Instance context panel\r
\r
ctx-aria = Detalls de l'instància seleccionada\r
\r
ctx-close-title = Tanca el panell (Esc)\r
\r
ctx-close-aria = Selecció clara i tanca el panell d'instància\r
\r
ctx-change-icon-title = Canvia la icona de l'instància\r
\r
ctx-change-icon-aria = Canvia la icona d'aquesta instància\r
\r
ctx-rename-title = Renombrar instància\r
\r
ctx-rename-aria = Renombrar instància\r
\r
ctx-group = Grup\r
\r
ctx-launch-title = Llançament { $name}\r
\r
ctx-launch-running = Un joc ja s'està executant\r
\r
ctx-kill-title = Atura el joc de curses\r
\r
ctx-change-group-title = Mou aquesta instància a un altre grup\r
\r
ctx-group-none = Cap grup\r
\r
ctx-new-group = Nou grup…\r
\r
ctx-add-group = Afegeix\r
\r
ctx-folder-title = Obre la carpeta de l'instància\r
\r
ctx-folder-unknown = Emmagatzematge desconegut\r
\r
ctx-export-zip-title = Exporta aquesta instància com a .zip\r
\r
ctx-export-twpack-title = Exporta aquesta instància com un .twpack comprimit (7z)\r
\r
ctx-copy-title = Clona aquesta instància\r
\r
ctx-shortcut-title = Crea un atzucac de sobretaula que iniciï aquesta instància\r
\r
action-launch = Llançament\r
\r
action-kill = Mata\r
\r
action-edit = Edita\r
\r
action-change-group = Canviar grup\r
\r
action-folder = Cartera\r
\r
action-export = Exportar\r
\r
action-export-twpack = Exporta .twpack\r
\r
action-copy = Copia\r
\r
action-delete = Suprimeix\r
\r
action-shortcut = Crea un accés directe\r
\r
action-rename = Canvia el nom\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [un] { $hours } hora\r
       *[altre] { $hours } hores\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [un] { $minutes } minut\r
       *[altre] { $minutes } minuts\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [un] { $seconds } segon\r
       *[altre] { $seconds } segons\r
    }\r
\r
## Client mode\r
\r
client-no-account = Cap compte seleccionat\r
\r
client-no-account-body = Tria o crea un compte per veure el teu personatge aquí.\r
\r
client-open-accounts = Obre el gestor de comptes\r
\r
client-skin-title = Canvia la imatge PNG de la pell\r
\r
client-cape-title = Canvia el PNG de la capa\r
\r
client-reset-title = Tornar a l'aspecte predeterminat\r
\r
client-skin = Pell…\r
\r
client-cape = Capa…\r
\r
client-reset = Restablir\r
\r
client-quick-launch = Inici ràpid\r
\r
client-no-instances = Encara no hi ha cap instància\r
\r
client-console-title = Obre el calaix de la consola\r
\r
client-console = Consola\r
\r
client-launch = LLANÇA EL JOC\r
\r
client-game-running = GAME RUNNING…\r
\r
client-no-instance = No s'ha seleccionat cap instància\r
\r
client-my-servers = Els meus servidors\r
\r
client-servers-note = Només tu decideixes què viu aquí.\r
\r
client-join = Uneix-te\r
\r
client-join-title = Uneix { $address } amb { $instance}\r
\r
client-remove-pin = Elimina dels meus servidors\r
\r
client-no-pins = Encara no hi ha cap servidor fixat — afegeix-ne un a continuació.\r
\r
client-pin-name = Nom\r
\r
client-pin-address = amfitrió.o.ip[:port]\r
\r
client-pin = Fixar\r
\r
client-pin-invalid = L'adreça ha de ser un nom d'amfitrió (opcionalment amfitrió:port).\r
\r
accounts-overview = Visió general\r
\r
accounts-add = Afegeix compte\r
\r
accounts-saved = Comptes salvats\r
\r
accounts-sections-aria = Seccions de comptes\r
\r
accounts-overview-title = Visió general del compte\r
\r
accounts-overview-desc = Els llançaments de personatges fan ús de l'equipament, incloent-hi la capa exterior de barret i jaqueta.\r
\r
accounts-preview-title = Previsualització { $name }\r
\r
accounts-active-badge = Actiu\r
\r
accounts-uuid = UUID del perfil\r
\r
accounts-skin-source = Font de la pell\r
\r
accounts-cape = Capa\r
\r
accounts-renewable = Fitxa renovable\r
\r
accounts-skin-default = per defecte (Steve/Alex)\r
\r
accounts-skin-custom = pèl personalitzat\r
\r
accounts-cape-custom = capa personalitzada\r
\r
accounts-none = Cap\r
\r
accounts-token-yes = sí — actualització silenciosa disponible\r
\r
accounts-token-no = no\r
\r
accounts-empty-title = Encara no hi ha cap compte\r
\r
accounts-empty-body = Afegeix un perfil sense connexió, inicia la sessió amb Ely.by o Microsoft, o apunta a qualsevol servidor Yggdrasil personalitzat — tot es troba a la secció Afegeix compte.\r
\r
accounts-add-one = Afegeix un compte\r
\r
accounts-add-title = Afegeix compte\r
\r
accounts-add-desc = Perfils fora de línia, Ely.by (codi del navegador o del dispositiu), Microsoft i servidors personalitzats de Yggdrasil.\r
\r
accounts-saved-title = Comptes guardats\r
\r
accounts-saved-desc = Estableix el perfil actiu, renova els tokens silenciosament, edita les skins — o elimina comptes.\r
\r
account-type-offline = Fora de línia\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Pell i capa\r
\r
account-refresh-title = Renova silenciosament el token d'aquest compte\r
\r
account-refreshing = … refrescant\r
\r
account-refresh = Token de renovació\r
\r
account-set-active = Activa\r
\r
account-remove = Eliminar\r
\r
accounts-remove-confirm-title = Eliminar { $name}?\r
\r
accounts-remove-confirm = Aquest compte i les seves dades de la pell desades s'eliminaran del llançador. Pots afegir-lo de nou més tard.\r
\r
accounts-removed = Compte eliminat\r
\r
account-no-accounts = Encara no hi ha cap compte — afegeix-ne un més amunt.\r
\r
account-skin-label = Pell:\r
\r
account-cape-label = Capa:\r
\r
account-editor-save = Desa\r
\r
account-editor-clear = Clar\r
\r
choose-skin = Tria una imatge PNG\r
\r
choose-cape = Tria un PNG de capa\r
\r
filter-png-textures = Textures PNG\r
\r
## Sign in\r
\r
signin-tab-offline = Fora de línia\r
\r
signin-tab-elyby = Ely.by\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Personalitzat\r
\r
signin-offline-placeholder = Nom d'usuari fora de línia (3-16 lletres, xifres, _)\r
\r
signin-offline-uuid = Previsualització de UUID v3 per a JVM:\r
\r
signin-offline-note = Sense contrasenya, sense validació — el joc s'executa amb aquest nom d'usuari i un UUID determinístic fora de línia.\r
\r
signin-add = Afegeix\r
\r
signin-ms = Inicia la sessió amb Microsoft\r
\r
signin-ms-note = Un codi de dispositiu obre l'inici de sessió a microsoft.com/link — cap contrasenya entra mai al llançador.\r
\r
signin-requesting = Sol·licitant un codi de dispositiu…\r
\r
signin-enter-code = Introdueix aquest codi a\r
\r
signin-device-code = Codi del dispositiu\r
\r
signin-copied = Copiat\r
\r
signin-copy-code = Copiar codi\r
\r
signin-restart = Reinicia\r
\r
signin-waiting = Esperant que acabis de signar a…\r
\r
signin-signed-in = Iniciat la sessió - compte desat.\r
\r
signin-ely-done = Iniciat la sessió - el compte d'Ely.by està desat i actiu.\r
\r
signin-another = Inicia la sessió amb un altre compte\r
\r
signin-ely-title = Inicia la sessió amb Ely.by\r
\r
signin-ely-browser = Inicia la sessió amb el navegador (recomanat)\r
\r
signin-ely-waiting = Esperant el navegador…\r
\r
signin-ely-browser-note = Obre account.ely.by al vostre navegador i hi torna automàticament — la contrasenya mai no entra al llançador.\r
\r
signin-ely-device = Utilitza un codi de dispositiu en lloc d'això.\r
\r
signin-ely-open = Obre la pàgina\r
\r
signin-ely-classic = Inici de sessió clàssic (de fallback) — nom d'usuari i contrasenya\r
\r
signin-ely-classic-note = La teva pell, capa i UUID provenen directament d'Ely.by. Els llançaments injecten l'agent verificat amb SHA-256 d'authlib-injector destinat a authserver.ely.by — sense cap URL per configurar.\r
\r
signin-username-email = Ely.by nom d'usuari o adreça de correu electrònic\r
\r
signin-password = Contrasenya\r
\r
signin-signing-in = Iniciant sessió a…\r
\r
signin-sign-in = Inicia la sessió\r
\r
signin-custom-url = URL del servidor (authlib-injector)\r
\r
signin-custom-username = Nom d'usuari (3-16 lletres, xifres, _)\r
\r
signin-skin-png = PNG de la pell:\r
\r
signin-cape-png = Capa PNG:\r
\r
signin-add-custom = Afegeix un compte personalitzat\r
\r
signin-custom-note = El llançador descarrega automàticament l'agent verificat SHA-256 d'injector authlib a <shared>/libraries/ en el pròxim llançament d'aquest compte.\r
\r
## Settings\r
\r
settings-sections-aria = Seccions de configuració\r
\r
settings-back-title = Tornar a la biblioteca d'instàncies\r
\r
settings-appearance = Aparença\r
\r
settings-java = Java i memòria\r
\r
settings-horizon = Motor Horizon\r
\r
settings-storage = Carpetes\r
\r
settings-api = Serveis\r
\r
settings-accessibility = Accessibilitat\r
\r
settings-about = Sobre i actualitzacions\r
\r
settings-accounts-title = Obre la pàgina de comptes dedicada\r
\r
settings-appearance-title = Aparença\r
\r
settings-appearance-desc = Mode de tema i l'accent que recoloreix tot el llançador.\r
\r
settings-theme = Tema\r
\r
settings-theme-ground-title = { $name }:{ $ground}\r
\r
settings-dark-ground = Sòl fosc\r
\r
settings-light-ground = Terreny lleuger\r
\r
settings-accent = Color d'accent\r
\r
settings-icon-pack = Paquet d'icones\r
\r
settings-icon-pack-desc = El conjunt de glifos utilitzat a tot el llançador. Fluent (Auto) segueix el tema.\r
\r
pack-hint-fluent-auto = Freesm Fluent · segueix el tema\r
\r
pack-hint-fluent = Freesm Fluent · tinta lleugera\r
\r
pack-hint-fluent_dark = Freesm Fluent · tinta blanca\r
\r
pack-hint-breeze_dark = Prism · KDE Breeze fosc\r
\r
pack-hint-breeze_light = Prism · KDE Breeze light\r
\r
pack-hint-pe_colored = Prisma · PE a tot color\r
\r
pack-hint-twemoji = Glics d'emoji · l'aspecte clàssic\r
\r
theme-preset-twilight-dark = Crepuscle fosc\r
\r
theme-preset-twilight-light = Llum crepuscular\r
\r
theme-preset-catppuccin-latte = Gatpuccín latte\r
\r
theme-preset-catppuccin-frappe = Catppuccin Frappé\r
\r
theme-preset-catppuccin-macchiato = Catpuccin Macchiato\r
\r
theme-preset-catppuccin-mocha = Catppuccin Moca\r
\r
theme-preset-nord = Nord\r
\r
theme-preset-tokyo-night = Nit de Tòquio\r
\r
theme-preset-gruvbox-dark = Gruvbox Fosc\r
\r
theme-preset-gruvbox-light = Gruvbox Lleuger\r
\r
theme-preset-high-contrast = Alto contrast\r
\r
icon-pack-fluent-auto = Fluïent (Automàtic)\r
\r
icon-pack-fluent = Llum fluida\r
\r
icon-pack-fluent_dark = Fluïd fosc\r
\r
icon-pack-breeze_dark = Brisa fosca\r
\r
icon-pack-breeze_light = Vent lleu\r
\r
icon-pack-pe_colored = Prism PE de color\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Crea un tema personalitzat\r
\r
settings-custom-theme-desc = Construeix la teva pròpia paleta; viu en aquest navegador i s'uneix a la quadrícula de dalt.\r
\r
settings-theme-name = Nom del tema\r
\r
settings-ground-type = Tipus de sòl\r
\r
settings-dark = Fosc\r
\r
settings-light = Llum\r
\r
settings-token-bg1 = Lona\r
\r
settings-token-bg2 = Superfície\r
\r
settings-token-bg3 = Subtil\r
\r
settings-token-border1 = Frontera\r
\r
settings-token-fg1 = Text\r
\r
settings-token-fg2 = Text atenuat\r
\r
settings-token-accent1 = accent\r
\r
settings-token-accent2 = accent d'estrella\r
\r
settings-token-color-label = { $label } color\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Clona el tema actiu\r
\r
settings-save-theme = Desa el tema\r
\r
settings-import-export = Importació / exportació\r
\r
settings-theme-json = Pega aquí el JSON del tema exportat\r
\r
settings-export-draft = Borrador d'exportació\r
\r
settings-import-json = Importar des de JSON\r
\r
settings-clone-title = Copieu els colors del tema actiu al constructor.\r
\r
settings-export-title = Escriu l'esborrany del constructor al camp\r
\r
settings-import-title = Desa el JSON al camp com a tema personalitzat i l'aplica\r
\r
settings-custom-loaded = S'han carregat els tokens del tema actiu — ajusta i desa.\r
\r
settings-theme-saved = Desa "{ $name }".\r
\r
settings-theme-deleted = Tema eliminat.\r
\r
settings-theme-exported = JSON del tema escrit a continuació — copia'l per compartir.\r
\r
settings-theme-expected = S'esperava un objecte temàtic.\r
\r
settings-theme-imported = Importat "{ $name}".\r
\r
settings-theme-import-failed = L'importació ha fallat: { $error}\r
\r
settings-delete-theme = Suprimeix { $name}\r
\r
settings-language = Llengua\r
\r
settings-language-desc = Tria l'idioma del llançador. Els canvis s'apliquen immediatament.\r
\r
language-en-US = Anglès (EUA)\r
\r
language-vi-VN = Vietnamita (En procés)\r
\r
settings-language-translations-title = Ajuda a traduir TwilightMC\r
\r
settings-language-fluent-desc = Totes les cadenes són fitxers Project Fluent .ftl a locals/<lang>/main.ftl. Les traduccions es gestionen per la comunitat a Crowdin — els idiomes que falten recorren a l'anglès.\r
\r
settings-crowdin = Tradueix a Crowdin\r
\r
settings-java-title = Java i memòria\r
\r
settings-java-desc = Quin JVM executa el joc i quanta memòria obté.\r
\r
settings-java-runtime = Entorn d'execució de Java\r
\r
settings-java-auto = Descobriment automàtic (recomanat)\r
\r
settings-java-option = Java { $major } — { $home }\r
\r
settings-java-custom-option = Personalitzat — { $path}\r
\r
settings-java-probing = Explorant les arrels del sistema…\r
\r
settings-java-none = No s'han detectat cap temps d'execució.\r
\r
settings-java-rescan = Torna a escanejar els JRE\r
\r
settings-java-browse = Navega / Afegeix… Java personalitzat\r
\r
settings-java-checking = Comprovant…\r
\r
settings-java-apply = Aplica\r
\r
settings-java-active = Durada activa:\r
\r
settings-java-auto-lower = autodescobriment\r
\r
settings-java-not-applied = (la selecció encara no s'ha aplicat)\r
\r
settings-java-added = S'ha afegit Java { $major } ({ $version})\r
\r
settings-java-applied = Aplicat. Els llançaments utilitzaran aquest entorn d'execució.\r
\r
settings-java-reverted = S'ha tornat a la detecció automàtica.\r
\r
settings-java-active-badge = actiu\r
\r
settings-memory-title = Assignació de memòria\r
\r
settings-memory-hint = 0 = llançador per defecte. Recomanat: 2048–4096.\r
\r
settings-save-java = Desa la configuració de Java\r
\r
settings-gc-preset = Preajust de recol·lector d'escombraries\r
\r
settings-gc-default = Predeterminat (predeterminat de la JVM)\r
\r
settings-gc-auto = Automàtic (intel·ligent)\r
\r
settings-gc-zgc = Generational ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = G1GC d'Aikar\r
\r
settings-gc-custom = Personalitzat\r
\r
settings-gc-extra = Arguments JVM addicionals\r
\r
settings-gc-preview = Previsualització en directe de les opcions de la JVM\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Seleccioneu un executable de Java\r
\r
filter-java = Java\r
\r
settings-horizon-title = Motor Horizon\r
\r
settings-horizon-desc = El motor nadiu de Rust. Les instàncies creades amb el carregador Horizon executen mons vanilla sense JVM; el llançador descarrega i verifica els actius de Mojang a l'emmagatzematge compartit abans de cada llançament. El binari mai s'inclou — apunta el llançador a la teva pròpia compilació.\r
\r
settings-horizon-store = horizon-resources/ + assets/objects/…\r
\r
settings-horizon-binary = Binaris horitzó\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (buid = no configurat)\r
\r
settings-horizon-browse = Navega per…\r
\r
settings-horizon-save = Desa\r
\r
settings-horizon-configured = Configurat\r
\r
settings-horizon-not-configured = No configurat\r
\r
settings-horizon-missing = (arxiu no trobat)\r
\r
settings-horizon-saved = Desa. Les instàncies d'Horizon s'iniciaran amb aquest binari.\r
\r
settings-horizon-cleared = Aprovat. Les instàncies Horizon no es poden iniciar fins que no s'estableixi un binari.\r
\r
settings-horizon-contract = Contracte de llançament:\r
\r
settings-horizon-contract-note = L'output de Horizon s'aboça al calaix de la consola; aturar el motor utilitza el mateix procés de matança de l'arbre de processos que les instàncies de Java.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Detectat instal·lat\r
\r
settings-horizon-detected = Versions detectades\r
\r
settings-horizon-none-detected = No s'ha trobat cap compilació local.\r
\r
settings-horizon-use = Ús\r
\r
settings-horizon-releases = Llançaments disponibles\r
\r
settings-horizon-latest = Última estaca\r
\r
settings-horizon-install = Instal·lar la versió\r
\r
settings-horizon-installed = S'ha instal·lat { $tag }. Ara és el binari actiu de Horizon.\r
\r
settings-horizon-no-platform = No existeix cap compilació publicada per a aquesta plataforma.\r
\r
dev-mode-unlocked = Mode de desenvolupador desbloquejat.\r
\r
settings-dev-title = Desenvolupador\r
\r
settings-dev-desc = Eines avançades de diagnòstic i depuració per a desenvolupadors de llançadors i mods. Els canvis aquí afecten cada execució de la JVM.\r
\r
settings-dev-hint = Versió de TwilightMC\r
\r
settings-dev-mode = Mode de desenvolupador\r
\r
settings-dev-mode-desc = Mostra les eines de desenvolupador i activa la drecera de l'inspector de WebView (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Obre les eines de desenvolupament de WebView\r
\r
settings-dev-debugging = Modificació i depuració\r
\r
settings-dev-jdwp = Depurador JDWP (arrencades de la JVM)\r
\r
settings-dev-jdwp-port = Port JDWP\r
\r
settings-dev-mixin = Mescla de depuració d'exportació i registre detallat\r
\r
settings-dev-filesystem = Diagnòstics del sistema de fitxers i CAS\r
\r
settings-dev-symlinks = Enllaços simbòlics no privilegiats\r
\r
settings-dev-symlinks-na = No aplicable en aquesta plataforma\r
\r
settings-dev-cas-root = CAS blob arrel\r
\r
settings-dev-link-strategy = Estratègia d'enllaços\r
\r
settings-dev-refresh = Refrescar diagnòstics\r
\r
settings-dev-storage = Emmagatzematge i preparació\r
\r
settings-dev-inspect-config = Inspecciona twilight_config.json\r
\r
settings-dev-config-title = Configuració de llançador en brut\r
\r
settings-dev-close = Tanca\r
\r
dev-actions-title = Accions del desenvolupador\r
\r
dev-copy-command = Copia el comandament d'inici Raw\r
\r
dev-copy-id = Copia l'ID d'instància / el slug\r
\r
dev-copy-path = Copiar el camí d'emmagatzematge\r
\r
dev-copied-command = Comandament d'arrencada en brut copiat.\r
\r
dev-copied-id = ID de l'instància copiada.\r
\r
dev-copied-path = El camí d'emmagatzematge s'ha copiat.\r
\r
settings-choose-horizon = Seleccioneu el binari del motor Horizon\r
\r
filter-executable = Executable\r
\r
settings-folders-title = Carpetes\r
\r
settings-folders-desc = On viuen les instàncies, les biblioteques, els mods i les descàrregues. Les entrades en blanc mantenen el valor per defecte dins de la carpeta de dades de l'aplicació.\r
\r
cas-title = Enllaços globals CAS i de còpia zero\r
\r
cas-desc = Un emmagatzematge compartit adreçat per contingut (estil uv) deduplica els mod jars a través de les instàncies mentre el launch continua funcionant — els mods s'enllacen des del CAS en lloc de duplicar-se.\r
\r
cas-enable = Utilitza enllaços durs/enllaços simbòlics/juncions de CAS\r
\r
cas-stats-blobs = Blobs de CAS: { $count}\r
\r
cas-stats-size = Mida CAS: { $size}\r
\r
cas-refresh = Actualitzar\r
\r
cas-optimize = Optimitzar i deduplicar instàncies\r
\r
cas-done-deduplicate = Fitxer(s) optimitzat(s) { $files } — recuperat { $size}.\r
\r
cas-gc = Netejar la memòria cau no utilitzada (GC)\r
\r
cas-done-gc = Eliminat { $count } blobs CAS no utilitzats ({ $size } recuperat).\r
\r
settings-app-data = Cartera de dades de l'aplicació\r
\r
settings-open-app-data = Obre la carpeta de dades de l'aplicació a l'explorador de fitxers.\r
\r
settings-folder-default = (per defecte)\r
\r
settings-folder-custom = (personalitzat)\r
\r
settings-folder-reset-title = Tornar al subdirectori per defecte d'aplicacions de dades\r
\r
settings-folder-pick = Tria una carpeta\r
\r
settings-folder-open = Obre aquesta carpeta a l'explorador de fitxers\r
\r
settings-staging = Estat: { $path}\r
\r
settings-purge = Escenari de purgament\r
\r
settings-purge-title = Purga l'àrea de preparació\r
\r
settings-purge-running = No disponible mentre s'està executant un joc\r
\r
settings-folder-instances = Instances\r
\r
settings-folder-instances-hint = Biblioteca d'instàncies; adopta una botiga existent de Prism o FreesmLauncher quan n'hi hagi una.\r
\r
settings-folder-shared = Biblioteques i actius compartits\r
\r
settings-folder-shared-hint = Les presentacions de llançament de la biblioteca d'artefactes s'inspiren en\r
\r
settings-folder-versions = Versions\r
\r
settings-folder-versions-hint = Metadades de la versió i jars\r
\r
settings-folder-mods = Moderadors\r
\r
settings-folder-mods-hint = Cartera de modificacions central / memòria cau\r
\r
settings-folder-icons = Icones\r
\r
settings-folder-icons-hint = Icones d'instància personalitzades\r
\r
settings-folder-java = Entorns d'execució de Java\r
\r
settings-folder-java-hint = Java descarregat automàticament\r
\r
settings-folder-skins = Pells\r
\r
settings-folder-skins-hint = Botiga local de pellers i capes gratuïtes\r
\r
settings-folder-downloads = Descàrregues\r
\r
settings-folder-downloads-hint = Descàrregues i entorn de proves temporal\r
\r
settings-folder-servers = Servidors\r
\r
settings-folder-servers-hint = Gestor de servidors root (una carpeta per servidor)\r
\r
settings-api-title = Serveis\r
\r
settings-api-desc = Claus opcionals per a API de tercers. El llançador funciona completament sense elles: tots els fluxos per defecte són sense claus.\r
\r
settings-cf-key = Clau de l'API de CurseForge\r
\r
settings-cf-configured = (configurat)\r
\r
settings-cf-not-set = (no establert)\r
\r
settings-cf-desc = Opcional: obtén la teva pròpia clau a CurseForge per a Studios, o bé aconsegueix-ne una a través de Freesm Launcher si ho prefereixes. S'utilitza pel navegador de mods de CurseForge dins de l'aplicació i per descarregar automàticament mods dels paquets importats de CurseForge; s'emmagatzema localment i mai no s'inclou.\r
\r
settings-cf-enabled = Activa la integració de CurseForge\r
\r
settings-cf-enabled-hint = Desactiva totes les crides a l'API de CurseForge. Les importacions sense clau i les descàrregues de Modrinth continuen funcionant.\r
\r
settings-cf-get-key = Obtén la teva clau de l'API de CurseForge a console.curseforge.com\r
\r
settings-cf-placeholder-saved = •••••••••••• (desat — enganxa una nova clau per substituir)\r
\r
settings-cf-placeholder = Pega la teva clau de l'API de CurseForge\r
\r
settings-cf-save-title = Desa la clau de l'API de CurseForge (un espai en blanc la neteja)\r
\r
settings-cf-saved = Desat. Els paquets importats de CurseForge resoldran les seves descàrregues de mods.\r
\r
settings-cf-cleared = Aprovat. El flux de clau zero (modificacions del nucli Modrinth + importació manual) es manté actiu.\r
\r
settings-a11y-title = Accessibilitat\r
\r
settings-a11y-desc = Perfiles d'assistència que adapten suggeriments, instal·lacions i la configuració prèvia d'arrencada per a usuaris de lectors d' pantalla i de subtítols.\r
\r
settings-blind-title = Modi cec\r
\r
settings-blind-desc = Lector d' pantalla i navegació per àudio. Suggereix mods d'accés i d'àudio espacialitzat per a Minecraft a Fabric; es recomana fermament Fabric en lloc de Vanilla o Horizon.\r
\r
settings-blind-aria = Modo cec (lector d' pantalla i navegació per àudio): suggereix Minecraft Access on Fabric i recomana Fabric en lloc de Vanilla o Horizon\r
\r
settings-blind-toggle = Canvia el mode d'escriptor\r
\r
settings-deaf-title = Mode sord\r
\r
settings-deaf-desc = Subtítols tancats i indicadors visuals de so. Força showSubtitles:true en options.txt abans de cada execució i suggereix modificacions visuals i sonores del Fabric.\r
\r
settings-deaf-aria = Mode sord (subtítols tancats i indicadors visuals de so): obliga a establir showSubtitles a true en el fitxer options.txt abans de l'execució i suggereix modificacions visuals i sonores del Fabric.\r
\r
settings-deaf-toggle = Activa el mode per a persones sordes\r
\r
settings-a11y-status = El mode cec és { $blind }. El mode sord és { $deaf}.\r
\r
settings-about-title = Sobre i actualitzacions\r
\r
settings-about-desc = Informació de la construcció i enllaços del projecte.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = Repositori de GitHub\r
\r
settings-releases = Alliberaments (versions estables)\r
\r
settings-report = Notifica un problema\r
\r
settings-kofi = Suport a Ko-fi\r
\r
settings-about-footer = Un llançador de Minecraft de codi obert. Avui amb Vanilla, Fabric i Quilt; més carregadors arribaran en futures versions.\r
\r
## Edit instance\r
\r
edit-sections-aria = Seccions d'instància\r
\r
edit-back = Tornar a l'inici\r
\r
edit-components = Components de la versió\r
\r
edit-mods = Moderadors\r
\r
edit-screenshots = Captures de pantalla\r
\r
edit-logs = Registres\r
\r
edit-settings = Configuració\r
\r
edit-components-title = Components de la versió\r
\r
edit-components-desc = La pila de versions amb la qual s'inicia aquesta instància.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Cargador: { $loader}\r
\r
edit-components-last = Últimament jugat: { $date}\r
\r
edit-components-never = mai\r
\r
edit-components-future = El canvi de component de versió (actualització/retrogradació amb progressió) s'inclourà en una fita posterior.\r
\r
edit-mods-desc = Cada .jar a la carpeta de mods d'aquesta instància; en alternar-lo, se'n canvia el nom in situ.\r
\r
edit-mods-installed = Instal·lat ({ $count})\r
\r
edit-filter-mods = Filtre d'instal·lacions…\r
\r
edit-get-more-mods-title = Navega i instal·la mods directament des de Modrinth\r
\r
edit-get-more-mods = Aconsegueix més mods\r
\r
edit-enable = Activar\r
\r
edit-disable = Desactivar\r
\r
edit-delete-mod = Suprimeix { $name}\r
\r
edit-mods-loading = Cargant mods…\r
\r
edit-mods-empty = No s'ha instal·lat cap mod — utilitza "Afegeix mod" per triar fitxers .jar o "Obtén més mods".\r
\r
edit-add-mod = Afegeix mòd\r
\r
edit-open-mods = Obre la carpeta de mods\r
\r
edit-open-mods-title = Obre la carpeta de mods de l'instància\r
\r
edit-worlds = Móns\r
\r
edit-worlds-title = Móns\r
\r
edit-worlds-desc = Móns per a un sol jugador a Minecraft/salvaguardes. Les còpies de seguretat són arxius zip a la carpeta Instance Backups.\r
\r
worlds-installed = Móns ({ $count})\r
\r
worlds-launch = Reprodueix\r
\r
worlds-launch-title = Lança el joc directament a { $name}\r
\r
worlds-backup = Còpia de seguretat\r
\r
worlds-backup-title = Zips { $name } a la carpeta de còpies de seguretat\r
\r
worlds-backup-done = Arxiu de { $name } → { $path}\r
\r
worlds-loading = Cargant mons…\r
\r
worlds-empty = Encara no hi ha cap món — crea'n un al joc i apareixerà aquí.\r
\r
worlds-backups = Copies de seguretat ({ $count})\r
\r
worlds-backups-empty = Encara no hi ha cap còpia de seguretat — utilitza Backup per comprimir un món en un fitxer zip.\r
\r
worlds-open-backups = Obre la carpeta de còpies de seguretat\r
\r
worlds-open-backups-title = Obre la carpeta de còpies de seguretat de l'instància\r
\r
worlds-restore-title = Restura el món dins de { $name } a la carpeta de salvaments.\r
\r
worlds-restore-confirm-title = Restablim aquest backup?\r
\r
worlds-restore-confirm = Restablir el món dins de { $name } substitueix la carpeta de món actual amb el mateix nom. El joc no ha d'estar en execució.\r
\r
worlds-restore-done = Restablia el món des de { $name}.\r
\r
edit-resourcepacks = Paquets de recursos\r
\r
edit-resourcepacks-title = Paquets de recursos\r
\r
edit-resourcepacks-desc = Arxiva els paquets a minecraft/resourcepacks, el més nou primer.\r
\r
edit-shaderpacks = Paquets de shaders\r
\r
edit-shaderpacks-title = Paquets de shaders\r
\r
edit-shaderpacks-desc = Arxius de shaders a minecraft/shaderpacks, els més nous primer.\r
\r
packs-installed = Instal·lat ({ $count})\r
\r
packs-loading = Càrrega de paquets…\r
\r
packs-empty = Encara no hi ha cap paquet — descarrega'n un de Modrinth o importa un fitxer .zip.\r
\r
packs-browse-packs = Explora paquets de recursos a Modrinth\r
\r
packs-browse-shaders = Explora paquets de shaders a Modrinth\r
\r
packs-browse-title = Cerca a Modrinth paquets compatibles amb aquesta compilació\r
\r
packs-add = Importar .zip…\r
\r
packs-add-title = Seleccioneu els arxius de pack per importar\r
\r
packs-open-packs = Obre la carpeta de paquets de recursos\r
\r
packs-open-packs-title = Obre la carpeta de paquets de recursos\r
\r
packs-open-shaders = Obre la carpeta de paquets de shaders\r
\r
packs-open-shaders-title = Obre la carpeta de paquets de shaders\r
\r
packs-download = Descarrega\r
\r
packs-download-title = Descarrega el paquet seleccionat a la carpeta de paquets.\r
\r
packs-downloaded = Descarregat { $name}.\r
\r
packs-delete-confirm-title = Eliminar aquest paquet?\r
\r
packs-delete-confirm = Elimina { $name } de la carpeta de paquets per sempre.\r
\r
packs-fonts-confirm-title = El paquet de recursos conté fonts\r
\r
packs-fonts-confirm =\r
    { $name } conté { $count } { $count ->\r
        [un] fitxer de font\r
       *[altres] fitxers de font\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 i versions posteriors pot executar codi des d'un font .ttf maliciós en un paquet de recursos (Minecraft2Shell). Només importa paquets de confiança.\r
\r
packs-fonts-confirm-action = Importar de totes maneres\r
\r
packs-fonts-cancelled = Import cancel·lat: { $name } conté fonts i no s'ha copiat.\r
\r
screenshots-copy-image = Copiar imatge\r
\r
screenshots-copy-path = Copiar camí\r
\r
screenshots-copied-image = Imatge copiada al porta-retalls.\r
\r
screenshots-copied-path = El camí s'ha copiat al porta-retalls.\r
\r
screenshots-open-folder = Obre la carpeta\r
\r
screenshots-copy-image-error = La captura de pantalla encara no s'ha carregat.\r
\r
screenshots-preview-unavailable = Previsualització no disponible\r
\r
logs-copy-log = Còpia del registre\r
\r
logs-copied-log = El registre s'ha copiat al porta-retalls.\r
\r
logs-empty-content = (arxiu de registre buit)\r
\r
logs-select-hint = Seleccioneu un registre o un informe d'error per veure'n el contingut.\r
\r
screenshots-delete-confirm-title = Eliminar aquesta captura de pantalla?\r
\r
screenshots-delete-confirm = Elimina { $name } de la carpeta de captures de pantalla per sempre.\r
\r
screenshots-deleted = Captura de pantalla eliminada.\r
\r
edit-screenshots-title = Captures de pantalla\r
\r
edit-screenshots-desc = Cada PNG de Minecraft/captures de pantalla, els més nous primer.\r
\r
edit-screenshots-loading = Cargant captures de pantalla…\r
\r
edit-screenshots-empty = Encara no hi ha captures de pantalla — premeu F2 dins del joc per fer-ne una.\r
\r
edit-open-screenshots = Obre la carpeta de captures de pantalla\r
\r
edit-open-screenshots-title = Obre la carpeta de captures de pantalla\r
\r
edit-logs-title = Registres\r
\r
edit-logs-desc = Fitxers de registre a minecraft/logs, els més nous primer. La sortida en directe del joc es renderitza al calaix de la consola.\r
\r
edit-logs-loading = Cargant registres…\r
\r
edit-logs-empty = Encara no hi ha fitxers de registre — els registres apareixen després del primer llançament.\r
\r
edit-open-log-title = Obre aquest fitxer de registre\r
\r
edit-open-console = Obre la consola\r
\r
edit-open-logs = Obre la carpeta de registres\r
\r
edit-open-logs-title = Obre la carpeta de registres\r
\r
edit-open-crash-reports = Informes d'accidents\r
\r
edit-open-crash-reports-title = Obre la carpeta dels informes d'errors\r
\r
edit-settings-title = Configuració de l'instància\r
\r
edit-settings-desc = Disposició en disc d'aquesta instància.\r
\r
edit-name = Nom de l'instància\r
\r
edit-name-desc = El nom que es mostra a la graella i al panell de context; l'ID de la carpeta es manté.\r
\r
edit-game-folder = Cartera de jocs: { $path}\r
\r
edit-mods-folder = carpeta mods: { $path}\r
\r
edit-icon-title = Icona d'instància\r
\r
edit-icon-desc = Tria una icona de llançador agrupada, un Twemoji o una imatge personalitzada.\r
\r
edit-change-icon = Canvia l'icóna…\r
\r
edit-export-title = Exportar\r
\r
edit-export-desc = Un .zip conserva tots els fitxers tal qual. Un .twpack és un paquet 7z de mods, configuracions, paquets de recursos i shaders — s'exclouen els registres, els informes de crasqueig i els fitxers natius.\r
\r
edit-export-zip = Exporta .zip\r
\r
edit-export-twpack = Exporta .twpack\r
\r
edit-cleanroom-title = Avís (Usuaris avançats)\r
\r
edit-cleanroom-body = CleanroomMC funciona amb la versió 1.12.2 en Java modern (21+). No l'utilitzeu si no enteneu com funciona: és propens a bloquejos i només un subconjunt limitat de mods de Forge el suporten.\r
\r
edit-future = El canvi de nom, la commutació de carregadors i les sobreescriptures de Java per instància s'incorporaran en una fita posterior; utilitzeu el panell de context per a grups i còpies.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] és\r
       *[other] són\r
    } encara no estan instal·lats — recomanats per al teu perfil d'accessibilitat. Les dependències requerides (p. ex. Fabric API) s'instal·len automàticament.\r
\r
edit-assist-install = Instal·la els mods d'accessibilitat recomanats\r
\r
edit-assist-installing = Instal·lació d…\r
\r
edit-assist-installed = Mods d'accessibilitat instal·lats.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Publicacions\r
\r
wizard-type-snapshots = Retalls\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alfas\r
\r
wizard-type-experiments = Experiments\r
\r
wizard-loader-none = Cap\r
\r
wizard-choose-icon = Tria una icona d'instància\r
\r
wizard-change = Canvi\r
\r
wizard-icon = Icona\r
\r
wizard-instance-name-version = Nom de l'instància ({ $version})\r
\r
wizard-instance-name = Nom de l'instància\r
\r
wizard-group = Grup\r
\r
wizard-no-group = Cap grup\r
\r
wizard-loading-versions = Cargant la llista de versions…\r
\r
wizard-retry = Tornar a provar\r
\r
wizard-type-release = Alliberament\r
\r
wizard-type-snapshot = Imatge instantània\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Alfa\r
\r
wizard-type-experiment = Experiment\r
\r
wizard-version = Versió\r
\r
wizard-released = Publicat\r
\r
wizard-type = Tipus\r
\r
wizard-latest = últim\r
\r
wizard-no-versions = Cap versió no coincideix amb aquest filtre.\r
\r
wizard-search = Cerca versions…\r
\r
wizard-shown = { $count } mostrat\r
\r
wizard-types = Tipus\r
\r
wizard-mod-loader = Cargador de mods\r
\r
wizard-unsupported = Aquest carregador de mods encara no està suportat.\r
\r
wizard-no-loader = No s'ha seleccionat cap carregador de mods.\r
\r
wizard-horizon-note = Motor Rust nadiu: llança mons vanilla sense Java, utilitzant l'asset store verificat. Configura la ruta binària de Horizon a Configuració > Motor Horizon abans del primer llançament.\r
\r
wizard-cleanroom-title = Avís (Usuaris avançats)\r
\r
wizard-cleanroom-body = CleanroomMC funciona amb la versió 1.12.2 en Java modern (21+). No l'utilitzeu si no enteneu com funciona: és propens a bloquejos i només un subconjunt limitat de mods de Forge el suporten.\r
\r
wizard-cleanroom-version = La sala neta només executa Minecraft 1.12.2 — selecciona aquesta versió per continuar.\r
\r
wizard-legacy-warning = Legacy Fabric targets Minecraft { $version } and older; newer versions should use regular Fabric.\r
\r
wizard-legacy-recommended = Minecraft { $version } antecedeix el Fabric modern — Legacy Fabric és el carregador recomanat per a ell.\r
\r
wizard-blind-notice = Avís del mode a cegues: el Narrador integrat de Minecraft Vanilla no disposa de navegació 3D pel món ni d'inspecció de blocs. Recomanem fermament seleccionar Fabric o Quilt amb Minecraft Access.\r
\r
wizard-a11y-mods = Mods d'accessibilitat\r
\r
wizard-a11y-installed = Instal·lat just després que s'ha creat l'instància.\r
\r
wizard-a11y-qfapi = Les dependències es resolen mitjançant QFAPI.\r
\r
wizard-loader-version = Versió del carregador\r
\r
wizard-loading-builds = Cargant les compilacions…\r
\r
wizard-build-placeholder = versió (buida = l'última estable)\r
\r
wizard-build-unavailable = Llista de construcció no disponible — introdueix una versió.\r
\r
wizard-latest-stable = Última estaca\r
\r
wizard-unstable = (inestable)\r
\r
wizard-help = Ajuda\r
\r
wizard-help-title = Obre el README del projecte\r
\r
wizard-selected = Minecraft seleccionat { $version }\r
\r
wizard-pick = Tria una versió per continuar\r
\r
wizard-create-title = Crea l'instància\r
\r
wizard-creating = Creant…\r
\r
wizard-warning-icon = Instance creada, però no s'ha pogut aplicar la icona: { $error}\r
\r
wizard-warning-group = Instance creada, però no s'ha pogut establir el grup: { $error}\r
\r
wizard-warning-group-append = El grup no es va poder establir: { $error}\r
\r
wizard-warning-mod = Instance creada, però { $mod } no s'ha pogut instal·lar: { $error }\r
\r
wizard-warning-mod-append = { $mod } no es va poder instal·lar: { $error}\r
\r
wizard-platforms-aria = Fonts d'instància\r
\r
wizard-custom = Personalitzat\r
\r
wizard-import = Importar\r
\r
wizard-import-title = Importar un arxiu d'instància\r
\r
wizard-import-filter = Arxius d'instàncies\r
\r
wizard-import-note = Inspeccioneu un .zip de Prism/MultiMC o de CurseForge, o un .mrpack / .twpack, i després trieu el nom de l'instància i el grup.\r
\r
wizard-import-url = Caminada o URL d'arxiu\r
\r
wizard-import-inspect = Inspeccionar\r
\r
wizard-import-inspecting = Inspecció d…\r
\r
wizard-import-browse = Navega per…\r
\r
wizard-import-source-required = Tria primer un arxiu o enganxa una URL.\r
\r
wizard-import-preview-hint = Inspecciona un arxiu per previsualitzar-ne el format, la versió de Minecraft i el carregador de mods.\r
\r
wizard-import-format-prism = Prism / MultiMC\r
\r
wizard-import-format-curseforge = CurseForge\r
\r
wizard-import-format-modrinth = Modrinth\r
\r
wizard-import-format-twpack = Paquet del crepuscle\r
\r
wizard-import-loader-none = Vainilla\r
\r
wizard-import-loader-fabric = Tela\r
\r
wizard-import-loader-quilt = Cobrellit\r
\r
wizard-import-loader-forge = Farga\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Teixit de llegat\r
\r
wizard-import-loader-cleanroom = Sala blanca\r
\r
wizard-import-loader-horizon = Horitzó\r
\r
wizard-import-entries = Fitxers { $count}\r
\r
wizard-import-overrides = { $count } sobreescriu\r
\r
wizard-import-missing-title = Mods que requereixen una descàrrega manual\r
\r
wizard-import-missing-hint = No s'ha configurat cap clau de l'API de CurseForge, o bé l'autor bloqueja les descàrregues de tercers. Obre cada projecte al teu navegador i col·loca els jars a la carpeta de mods de l'instància.\r
\r
wizard-import-open-mod = Obre el projecte { $id}\r
\r
wizard-import-required = requerit\r
\r
wizard-import-success = Importat "{ $name}".\r
\r
wizard-import-missing-status = { $count } Els mods encara necessiten una descàrrega manual.\r
\r
wizard-import-finish = Acabat\r
\r
wizard-import-install = Importar instància\r
\r
wizard-import-installing = Important…\r
\r
wizard-coming-soon = Pròximament\r
\r
wizard-soon = Ben aviat\r
\r
wizard-refresh = Actualitzar\r
\r
wizard-refresh-versions-title = Recarregar la llista de versions de Minecraft\r
\r
wizard-refresh-loaders-title = Recarregar les compilacions del carregador de mods\r
\r
wizard-loader-none-label = Cap\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Horitzó (Oxidació)\r
\r
wizard-unsupported-short = No suportat\r
\r
assist-minecraft-access-hint = Nucli: lector d' pantalla i navegació espacial 3D\r
\r
assist-sound-physics-hint = Opcional: acústica espacial i ecos direccionals\r
\r
assist-echosight-hint = Radar de so direccional i subtítols de prioritat\r
\r
assist-subtitles-hint = Marcadors de subtítols direccionals dins del món\r
\r
assist-visible-sound-hint = Destacats de so de blocs/entitats dins del món\r
\r
assist-soundsight-hint = Anell de menaça visual i subtítols millorats\r
\r
## Modrinth browser\r
\r
modrinth-title = Navega i descarrega mods\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }\r
\r
modrinth-categories = Categories\r
\r
modrinth-sort = Ordenar\r
\r
modrinth-sort-relevance = Relevància\r
\r
modrinth-sort-downloads = Més descarregats\r
\r
modrinth-sort-updated = Actualitzat recentment\r
\r
modrinth-sort-newest = El més nou\r
\r
modrinth-search = Cerca mods de Modrinth…\r
\r
browser-search-modrinth-mod = Cerca mods de Modrinth…\r
\r
browser-search-modrinth-resourcepack = Cerca paquets de recursos de Modrinth…\r
\r
browser-search-modrinth-shader = Cerca shaders Modrinth…\r
\r
browser-search-curseforge-mod = Cerca mods de CurseForge…\r
\r
browser-search-curseforge-resourcepack = Cerca paquets de recursos de CurseForge…\r
\r
browser-search-curseforge-shader = Cerca shaders a CurseForge…\r
\r
modrinth-searching = Cercant Modrinth…\r
\r
modrinth-type-to-search = Tipus per cercar.\r
\r
modrinth-no-results = No mods for MC { $version }{ $loader } match “{ $query }”.\r
\r
modrinth-installed = instal·lat\r
\r
modrinth-queued = en cua\r
\r
modrinth-by = per { $author } · { $downloads } descàrregues\r
\r
modrinth-by-author = per { $author}\r
\r
modrinth-download-count = { $downloads } descàrregues\r
\r
modrinth-unknown-author = desconegut\r
\r
modrinth-select = Seleccioneu un mòd per inspeccionar-lo.\r
\r
modrinth-version = Versió\r
\r
modrinth-loading-versions = Cargant versions…\r
\r
modrinth-latest = Últims ({ $version})\r
\r
modrinth-latest-compatible = Últim compatible\r
\r
modrinth-no-mods = No s'han seleccionat cap mod\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } seleccionat\r
\r
modrinth-clear = Clar\r
\r
modrinth-review = Revisar i confirmar…\r
\r
modrinth-review-title = Instaura cada mod a la cua, juntament amb les seves dependències requerides, per a confirmació.\r
\r
modrinth-filters = Filtres\r
\r
modrinth-selected-version = Versió seleccionada\r
\r
modrinth-select-for-download = Selecciona per a descarregar\r
\r
modrinth-remove-from-queue = Tret de la cua\r
\r
curseforge-key-required = La cerca de CurseForge necessita la teva clau d'API personal.\r
\r
curseforge-key-hint = Afegiu-ho a Configuració → Claus de l'API, o instal·leu mods manualment: descarregueu el fitxer .jar al vostre navegador i, a continuació, feu servir "Add" a la pestanya Mods.\r
\r
curseforge-install = Instal·lar\r
\r
curseforge-installed = Instal·lat { $name}.\r
\r
curseforge-imported = He importat { $name } a la carpeta mods.\r
\r
curseforge-blocked = Descarrega bloquejada\r
\r
curseforge-fallback-title = Es requereix la descàrrega manual\r
\r
curseforge-fallback-desc = { $name } està bloquejat per a distribució directa, de manera que el llançador no el pot descarregar. Obre'l al teu navegador per descarregar-lo i després importa el .jar descarregat.\r
\r
curseforge-open-browser = Obre al navegador\r
\r
curseforge-import-jar = Importar descarregat .jar…\r
\r
modrinth-category-optimization = Optimització\r
\r
modrinth-category-utility = Utilitat\r
\r
modrinth-category-library = Biblioteca\r
\r
modrinth-category-worldgen = Generació del món\r
\r
modrinth-category-accessibility = Accessibilitat\r
\r
modrinth-category-technology = Tecnologia\r
\r
modrinth-category-adventure = Aventura\r
\r
modrinth-category-decoration = Decoració\r
\r
modrinth-category-mobs = Mobs\r
\r
modrinth-category-equipment = Equipament\r
\r
modrinth-category-food = Menjar\r
\r
modrinth-category-storage = Emmagatzematge\r
\r
modrinth-category-transportation = Transport\r
\r
modrinth-category-game-mechanics = Mecàniques de joc\r
\r
## Mod download review\r
\r
review-title = Confirma la descàrrega\r
\r
review-desc = Estàs a punt de descarregar els mods següents — només es descarregaran les files amb una marca.\r
\r
review-resolving = Resoldre mòduls i les seves dependències…\r
\r
review-mod = Moderador\r
\r
review-version = Versió\r
\r
review-file = Fitxer\r
\r
review-source = Font\r
\r
review-size = Mida\r
\r
review-required-by = requisit de { $mods}\r
\r
review-already-installed = ja instal·lat\r
\r
review-selection = la teva selecció\r
\r
review-advisory = Omitit: { $note }\r
\r
review-empty = La cua està buida.\r
\r
review-downloading =\r
    Downloading { $count } { $count ->\r
        [one] file\r
       *[other] files\r
    }…\r
\r
review-will-download = { $selected } de { $total } files es descarregaran\r
\r
review-back = Enrere\r
\r
review-confirm = Confirma i descarrega\r
\r
review-confirm-button = Descarregant…\r
\r
review-confirm-title = Descarrega tots els fitxers revisats (verificats amb SHA-1) a la carpeta de mods d'aquesta instància.\r
\r
review-downloaded =\r
    Descarregat { $count } { $count ->\r
        [un] fitxer de mod\r
       *[altres] fitxers de mod\r
    }.\r
\r
review-download-failed = La descàrrega s'ha completat amb èxit: { $error}\r
\r
## Pack install modals\r
\r
install-title = Instal·la el modpack\r
\r
install-reading = Paquet de lectura…\r
\r
install-instance-name = Nom de l'instància\r
\r
install-busy = Instal·lació d…\r
\r
install-confirm = Instal·la el modpack\r
\r
install-title-attr = Orquestra les descàrregues i les sobreescriptures del paquet en una nova instància.\r
\r
install-files = Fitxers { $count}\r
\r
install-downloaded-title = { $downloads } descarregat, { $overrides } substitucions extretes\r
\r
install-vanilla = Vainilla\r
\r
install-latest-stable = (última estable)\r
\r
twpack-title = Importa .twpack\r
\r
twpack-reading = Paquet de lectura…\r
\r
twpack-desc = El paquet envia mods, configuracions, paquets de recursos i paquets de shaders — mai registres, informes de bloqueig ni fitxers nadius. Cada ruta d'arxiu es valida abans de l'extracció.\r
\r
twpack-import-busy = Important…\r
\r
twpack-import = Importa .twpack\r
\r
twpack-import-title = Valida cada ruta d'arxiu i després en extreu el contingut en una instància nova.\r
\r
twpack-entries = { $count } entrades\r
\r
## Icon picker\r
\r
icons-title = Icona d'instància\r
\r
icons-close = Tanca\r
\r
icons-close-aria = Tanca l'escollidor d'icones\r
\r
icons-sources-aria = Fonts d'icones\r
\r
icons-tab-prism = Prism / Freesm\r
\r
icons-tab-legacy = Clàssic (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Imatge personalitzada…\r
\r
icons-choose-aria = Tria una icona d'instància\r
\r
icons-custom-desc = Tria un PNG, JPG, SVG, WEBP o ICO des del disc. El fitxer es copia al directori de l'instància, de manera que aquesta es manté autosuficient.\r
\r
icons-copying = Copiant…\r
\r
icons-choose-file = Trieu el fitxer…\r
\r
## Accent picker\r
\r
accent-builtin = integrat\r
\r
accent-preset-title = { $name } accent\r
\r
accent-preset-aria = { $name } color d'accent\r
\r
accent-custom = Color d'accent personalitzat\r
\r
accent-hex = Valor hexadecimal de l'accent\r
\r
accent-invalid = hexàdig invàlid\r
\r
accent-live = Previsualització en directe\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = Previsualització 3D no disponible\r
\r
skin-outer-toggle = Canvia la capa exterior de gorra o jaqueta\r
\r
skin-outer = Capa exterior: { $state}\r
\r
## Servers\r
\r
servers-title = Servidors i P2P\r
\r
servers-new = Nou servidor\r
\r
servers-scanning = Escaneig de servidors…\r
\r
servers-empty-title = Encara no hi ha servidors locals\r
\r
servers-empty-body = Crea'n un amb l'assistent — Vanilla, Paper, Purpur, Fabric o el nadiu de Rust, PumpkinMC.\r
\r
server-state-running = Corrent\r
\r
server-state-starting = Començant\r
\r
server-state-stopping = Aturant\r
\r
server-state-stopped = Aturat\r
\r
server-connect = Minekube Connect\r
\r
server-tunnel-active = Túnel actiu\r
\r
server-waiting-endpoint = Esperant l'extrem…\r
\r
server-offline = Fora de línia\r
\r
server-copy-share = Copia Enllaç de compartir\r
\r
server-start-tunnel = Comenceu a activar el túnel\r
\r
server-reinstall-connect = Instal·la (o reinstal·la) el connector Connect\r
\r
server-offline-notice = Avís de servidor fora de línia: amb online-mode=false, qualsevol pot connectar fent servir qualsevol nom d'usuari o falsificant els UUID d'administrador.\r
\r
server-install-authme = Instal·la AuthMeReloaded (Recomanat per a servidors fora de línia)\r
\r
server-graceful-stop = Aturada gràcil\r
\r
server-start = Inicia\r
\r
server-restart = Reinicia\r
\r
server-open-folder = Obre la carpeta\r
\r
server-edit-properties = Edita les propietats\r
\r
server-delete = Suprimeix\r
\r
server-no-output = Encara no hi ha cap sortida — engega el servidor.\r
\r
server-console-running = Comanda de consola…\r
\r
server-console-stopped = En primer lloc, engega el servidor.\r
\r
server-props-aria = Edita les propietats del servidor\r
\r
server-props-title = server.properties — { $id }\r
\r
server-props-saved = Propietats desades — reinicieu el servidor per aplicar-les.\r
\r
server-action-failed = L'acció del servidor ha fallat\r
\r
server-save-failed = L'emmagatzematge ha fallat\r
\r
server-authme-installed = AuthMeReloaded s'ha instal·lat a plugins/.\r
\r
server-connect-installed = El connector Minekube Connect s'ha instal·lat a plugins/.\r
\r
server-share-copied = Adreça de compartir copiada — envia-la als teus amics!\r
\r
server-share-copy-failed = La còpia ha fallat — seleccioneu l'adreça manualment.\r
\r
server-delete-title = Eliminar servidor?\r
\r
server-delete-message = Això elimina el directori del servidor i tots els fitxers que hi ha dins.\r
\r
server-created = Servidor { $name } creat.\r
\r
server-orphaned-badge = Orfe (en cursa)\r
\r
server-kill-orphaned = Mata el procés orfe\r
\r
server-connect-status-disabled = Discapacitat\r
\r
server-connect-instructions = Els amics s'uneixen a través d'internet mitjançant l'adreça compartida mentre el servidor està en funcionament — sense enrutament de ports. L'adreça sembla la teva_nom.connect.minekube.net.\r
\r
server-connect-enable = Activa Connectar\r
\r
server-connect-disable = Desactiva Connecta\r
\r
server-connect-install = Instal·la el connector\r
\r
server-connect-remove = Elimina Connecta\r
\r
server-connect-enabled-toast = Minekube Connect habilitat — el connector s'instal·la en el proper inici del servidor.\r
\r
server-connect-disabled-toast = Minekube Connect desactivat.\r
\r
server-connect-removed = El connector Minekube Connect ha estat eliminat.\r
# server control panel\r
\r
servers-manage = Gestionar\r
\r
server-tab-console = Consola\r
\r
server-tab-files = Fitxers\r
\r
server-tab-properties = Propietats\r
\r
server-tab-startup = Empresa emergent\r
\r
server-tab-backups = Copies de seguretat\r
\r
server-tab-network = Xarxa\r
\r
server-metric-cpu = Unitat de processament central\r
\r
server-metric-memory = Memòria\r
\r
server-metric-disk = Disc\r
\r
server-metric-uptime = Temps d'activitat\r
\r
server-metric-state = Estat\r
\r
server-metric-disk-hint = Mida total de la carpeta del servidor.\r
\r
server-address-label = Adreça del servidor\r
\r
server-address-copied = Adreça del servidor copiada.\r
\r
server-copy-address = Copiar adreça del servidor\r
\r
server-props-native-hint = Els servidors natius mantenen el seu port a Pumpkin.toml — només s'aplica el port del servidor.\r
\r
server-startup-preview = Comanda d'inici\r
\r
server-startup-memory-min = Memòria mínima (MiB)\r
\r
server-startup-memory-max = Memòria màxima (MiB)\r
\r
server-startup-port = Port\r
\r
server-startup-jvm-flags = Paràmetres personalitzats de la JVM\r
\r
server-startup-jvm-hint = Separats per espais; inserits abans de les banderes de memòria.\r
\r
server-startup-java = Entorn d'execució de Java\r
\r
server-startup-java-hint = Blank tria el millor entorn d'execució detectat automàticament per a la versió del servidor.\r
\r
server-startup-eula = Acceptar automàticament l'EULA\r
\r
server-startup-eula-hint = Escriu eula=true a l'inici; off manté l'acceptació pendent fins que editis eula.txt.\r
\r
server-startup-running-block = Atureu el servidor abans d'editar la seva arrencada.\r
\r
server-startup-saved = Startup salvada — s'aplica en el pròxim inici.\r
\r
server-files-name = Nom\r
\r
server-files-size = Mida\r
\r
server-files-modified = Modificat\r
\r
server-files-new-folder = Nova carpeta\r
\r
server-files-folder-name = Nom de la carpeta\r
\r
server-files-folder-created = Cartera creada.\r
\r
server-files-upload = Puja fitxers\r
\r
server-files-uploaded = { $count } fitxer(s) pujat(s).\r
\r
server-files-archive = Arxiu seleccionat\r
\r
server-files-archived = Arxivat a { $name}\r
\r
server-files-delete-selected = Suprimeix la selecció\r
\r
server-files-delete-confirm = Suprimir les entrades seleccionades { $count}?\r
\r
server-files-deleted = { $count } s'han eliminat elements.\r
\r
server-files-not-editable = Només es poden editar aquí les configuracions de text — utilitza Obre carpeta per a altres fitxers.\r
\r
server-files-empty = Aquesta carpeta està buida.\r
\r
server-files-editor-title = Editor de text\r
\r
server-files-unsaved = Canvis no desats\r
\r
server-files-discard = Descartar\r
\r
server-files-saved = Fitxer desat.\r
\r
server-backups-desc = Les còpies de seguretat comprimeixen els fitxers de configuració del món i de la identitat en la carpeta de còpies de seguretat del servidor.\r
\r
server-backups-create = Crea còpia de seguretat\r
\r
server-backups-created = Creat\r
\r
server-backups-created-toast = Còpia de seguretat creada.\r
\r
server-backups-empty = Encara no hi ha cap còpia de seguretat.\r
\r
server-backups-restore = Restablir còpia de seguretat?\r
\r
server-backups-restore-confirm = Restablir { $name } sobre els fitxers del servidor actual?\r
\r
server-backups-restored = Còpia de seguretat restaurada — reinicieu el servidor per aplicar-ho.\r
\r
server-backups-delete-confirm = Eliminar { $name}?\r
\r
server-network-connect-desc = Minekube Connect proporciona a aquest servidor una adreça de compartició pública. Activa-la a l'assistent de creació.\r
\r
## New server wizard\r
\r
newserver-title = Nou servidor\r
\r
newserver-aria = Nou servidor\r
\r
newserver-step1 = Tria el programari del servidor.\r
\r
newserver-checking = Comprovar les versions disponibles…\r
\r
newserver-cpu = Objectiu de la CPU amfitriona: { $target } — s'hi associen les compilacions natives ({ $label}).\r
\r
newserver-step2 = Tria la versió per a { $software}.\r
\r
newserver-fetching = Obtenint les versions…\r
\r
newserver-step3 = Nom, port i memòria.\r
\r
newserver-name = Nom del servidor\r
\r
newserver-name-placeholder = El meu servidor\r
\r
newserver-port = Port\r
\r
newserver-memory = Memòria: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = La memòria màxima és inferior a la mínima — s'omete la marca.\r
\r
newserver-step4 = Qui pot accedir al servidor?\r
\r
newserver-local = Només local\r
\r
newserver-local-desc = LAN i localhost — cap túnel.\r
\r
newserver-connect = Activa el túnel de Minekube Connect\r
\r
newserver-connect-desc = Els amics s'uneixen a través d'internet sense enrere de port (connect.minekube.com).\r
\r
newserver-offline = Mode sense connexió (mode-en-línia=false)\r
\r
newserver-offline-desc = Permet clients modificats o de tercers. TwilightMC recomana AuthMeReloaded per a aquests servidors.\r
\r
newserver-offline-warning = Avís de servidor fora de línia: amb online-mode=false, qualsevol persona pot connectar fent servir qualsevol nom d'usuari o falsificant els UUID d'administrador. Després, pots instal·lar AuthMeReloaded amb un sol clic des de la targeta del servidor.\r
\r
newserver-create = Crea servidor\r
\r
newserver-creating = Creant…\r
\r
newserver-next-networking = Següent: Xarxa de contactes\r
\r
newserver-next = Següent\r
\r
newserver-back = Enrere\r
\r
software-paper-note = Servidor Bukkit d'alt rendiment\r
\r
software-purpur-note = Forquilla de paper, màxima configurabilitat\r
\r
software-vanilla-note = Servei oficial de Mojang\r
\r
software-fabric-note = Cargador de mods lleuger\r
\r
software-pumpkin-note = Servidor natiu multithread\r
\r
software-velocity-note = Procurador modern (sense món)\r
\r
software-forge-note = Mod loader — instal·lador automàtic\r
\r
software-neoforge-note = Cargador de mods, instal·lador automàtic\r
\r
software-steel-note = Servidor nadiu, descàrrega automàtica\r
\r
## BareBones gate\r
\r
barebones-title = Es necessita la plantilla BareBones\r
\r
barebones-aria = Es necessita la plantilla BareBones\r
\r
barebones-message = CleanroomMC requereix els mods BareBones Template (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) per iniciar la versió 1.12.2 de manera segura.\r
\r
barebones-install = Instal·la els mods principals de Modrinth — no es necessita cap clau.\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime per a 1.12.2 (forge)\r
\r
barebones-import = Importar descarregat .zip…\r
\r
barebones-import-note = Fitxer zip del paquet de CurseForge (manifest.json + overrides/)\r
\r
barebones-open = Obre el plantilla BareBones a CurseForge\r
\r
barebones-open-note = Descarrega el fitxer zip d'allà, després importa'l més amunt.\r
\r
barebones-scalar = Scalar Legacy és només per a CurseForge: la instal·lació d'un sol clic inclou els altres tres i la porta es passa sense ella.\r
\r
barebones-close = Tanca\r
\r
barebones-launch = Llançament 1.12.2\r
\r
barebones-installed =\r
    Installed { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy és només per a CurseForge i s'ha descartat — la porta es compleix sense ell. Importa també el zip complet de BareBones si ho desitges.\r
\r
barebones-imported =\r
    Importat { $name } { $version }: { $count } { $count ->\r
        [one] fitxer d'override\r
       *[other] fitxers d'override\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [un] dels fitxers de mod llistats era\r
       *[altres] dels fitxers de mod llistats eren\r
    } no s'han descarregat — afegeix una clau de l'API de CurseForge a Configuració > Claus de l'API per obtenir-los automàticament.\r
\r
barebones-import-filter = Paquet de mods de CurseForge\r
\r
barebones-import-title = Importa un zip de modpack de CurseForge\r
\r
## Install prompts\r
\r
install-modpack-title = Instal·la el modpack\r
\r
install-modpack-drop = Arrossega un fitxer .mrpack o .twpack aquí\r
\r
install-modpack-or-paste = o enganxa la seva ruta / URL a continuació\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack | https://modrinth.com/…\r
\r
install-modpack-installing = Instal·lació d…\r
\r
install-modpack-install = Instal·la el .mrpack\r
\r
delete-title = Suprimeix instància\r
\r
delete-body = Eliminar { $name } i tots els seus fitxers de joc?\r
\r
delete-move-trash = Mou a les escombraries\r
\r
delete-move-trash-title = Mou la carpeta a .twilight-trash, al costat de l'arrel de l'instància.\r
\r
delete-permanently = Suprimir permanentment\r
\r
delete-permanently-title = Elimina permanentment aquest directori d'instància\r
\r
prompt-rename-title = Renombrar instància\r
\r
prompt-rename-message = Tria un nou nom d'exhibició per a { $name}.\r
\r
prompt-rename-placeholder = Nom de l'instància\r
\r
prompt-rename-confirm = Canvia el nom\r
\r
dialog-export-instance = Exportar instància\r
\r
dialog-export-twpack = Exporta l'instància com a .twpack\r
\r
dialog-export-zip = Exporta l'instància com a .zip\r
\r
filter-zip-archive = Arxiu zip\r
\r
filter-twilight-pack = Paquet crepuscular\r
\r
filter-images = Imatges\r
\r
filter-mods = Moderadors\r
\r
edit-add-mods-title = Afegeix mods\r
\r
dev-warning-banner = No admès / Mode de desenvolupador: les compilacions de desenvolupador no signades, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 i --developer-single-player no estan admeses i poden corrompre mons o trencar les partides.\r
\r
dev-copy-command-unredacted = Copia l'ordre d'inici sense redacció (conté tokens)\r
\r
dev-copied-command-unredacted = Comanda de llançament no redactada copiada — mantingueu-la privada.\r
\r
dev-unredacted-warning = Aquest comandament conté tokens de sessió en directe. Copieu-lo només per a depuració local i no el compartiu mai.\r
\r
dev-provenance = Provinença\r
\r
settings-dev-horizon = Banderes del desenvolupador d'Horizon\r
\r
settings-dev-horizon-desc = Aquestes banderes només afecten els llançaments d'Horizon (nadiu en Rust) i s'injecten només mentre el mode de desenvolupador està habilitat.\r
\r
settings-dev-horizon-offline = Establiu HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (construcció des de codi font / sense signar)\r
\r
settings-dev-horizon-single-player = Passar --desenvolupador-jugador-senzill\r
\r
settings-dev-horizon-allow-unsigned = Permetre binaris Horizon sense signar o locals construïts des de la font\r
\r
settings-dev-rss = Procés d'inici RSS\r
\r
settings-dev-cas-blobs = Blobs CAS\r
\r
settings-dev-cas-size = Mida CAS\r
\r
settings-dev-last-launch = Últimes fases de llançament\r
\r
settings-dev-phase-preflight = Prevol\r
\r
settings-dev-phase-assets = Actius\r
\r
settings-dev-phase-natives = Indígenes\r
\r
settings-dev-phase-spawn = Naixement\r
\r
settings-dev-phase-total = Total\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Cap llançament mesurat fins ara.\r
\r
settings-dev-history = Historial de llançaments de desenvolupadors\r
\r
settings-dev-history-desc = Registre de procedència limitat per a arrencades realitzades en mode desenvolupador.\r
\r
settings-dev-history-clear = Esborrar l'historial\r
\r
settings-dev-history-clear-confirm = Eliminar tots els llançaments de desenvolupador enregistrats?\r
\r
settings-dev-history-cleared = Historial d'inicis de desenvolupador esborrat.\r
\r
settings-dev-history-empty = No s'ha registrat cap llançament de desenvolupador.\r
\r
settings-dev-history-flags = Banderes\r
\r
settings-dev-config-redacted = Les claus i els tokens sensibles s'amaguen automàticament.\r
\r
dev-mode-tap-hint = Toca { $remaining } més vegades per desbloquejar el mode de desenvolupador.\r
\r
dev-mode-disabled = Mode de desenvolupador desactivat.\r
\r
dev-mode-active = Mode de desenvolupador\r
\r
dev-mode-badge = Desenvolupador\r
\r
settings-dev-master = Activa el mode de desenvolupador d'aplicacions\r
\r
settings-dev-master-desc = Interruptor principal per a diagnòstics, banderes de depuració i procedència del desenvolupador d'Horizon. Desactivar-lo amaga immediatament totes les eines de desenvolupador.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Espai de treball v{ $version }\r
\r
about-host = Amfitrió { $os } / { $arch}\r
\r
about-updates-title = Actualitzacions\r
\r
about-updates-desc = Les actualitzacions sempre són la teva elecció: TwilightMC mai no consulta un servidor en segon pla ni instal·la res sense el teu clic.\r
\r
about-updates-deferred = Un botó manual de "Comprovar actualitzacions" conscient dels canals està previst en la roadmap prèvia a la beta. Fins llavors, utilitza la pàgina de versions per revisar les etiquetes i els sumaris de comprovació.\r
\r
about-update-channel = Actualitzar canal\r
\r
about-update-check = Comprovar actualitzacions\r
\r
about-update-checking = Comprovant les versions de GitHub…\r
\r
about-update-current = Versió actual: { $version}\r
\r
about-update-latest = Últimes notícies sobre { $channel }: { $tag}\r
\r
about-update-newer = Hi ha una versió més recent disponible.\r
\r
about-update-current-ok = Estàs al dia en aquest canal.\r
\r
about-update-open = Obre la pàgina de llançament\r
\r
about-update-notes = Notes de la versió\r
\r
about-update-error = Comprovació d'actualització fallida: { $error}\r
\r
about-update-checksums = Verifiqueu els checksums.sha256 abans d'executar qualsevol compilació descarregada.\r
\r
about-channels-title = Visió general del canal\r
\r
about-channel-stable = Estable\r
\r
about-channel-stable-desc = Llançaments totalment compatibles; les correccions d'errors només s'inclouen en l'última versió menor estable.\r
\r
about-channel-star = Estel (Beta)\r
\r
about-channel-star-desc = Congelació amb totes les funcionalitats des de la branca beta; només s'hi inclouen correccions d'errors i retocs.\r
\r
about-channel-bolide = Bolide (Alfa)\r
\r
about-channel-bolide-desc = Les versions de previsualització es desenvolupen ràpidament; els formats i les opcions poden canviar entre versions.\r
\r
about-channel-snapshot = Imatge instantània\r
\r
about-channel-snapshot-desc = Construcció progressiva des de la branca principal, substituïda a cada empenta; mai no s'ha aplicat cap pegat.\r
\r
about-ecosystem-title = Ecosistema i suport\r
\r
about-link-issues = Informa d'un error\r
\r
about-link-crowdin = Traduccions de Crowdin\r
\r
about-link-cas = twilight-cas a crates.io\r
\r
about-link-discord = Comunitat de Discord\r
\r
about-support-title = Suport voluntari\r
\r
about-support-desc = TwilightMC és gratuït, sense publicitat i sense telemetria: mai no es venen articles cosmètics. Les contribucions a Ko-fi són voluntàries i es destinen als futurs costos de signatura de codi.\r
\r
about-security-title = Seguretat i llicències\r
\r
about-security-desc = Els binaris són sense signe. Verifiqueu les descàrregues amb els checksums.sha256 i reprodueu-les a partir dels fluxos de treball públics de GitHub Actions abans d'executar-los.\r
\r
about-license-desc = Llicència multinivell: les caixes de servei (incloses les caixes twilight-cas) són Apache-2.0; les caixes del llançador i de l'aplicació són AGPL-3.0-o-posterior.\r
\r
about-credits-desc = Crèdits: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin i Twitter Twemoji (CC-BY 4.0); gràcies a cheryy_on_top i mimoji per la inspiració en l'accessibilitat per a persones cegues i sordes.\r
\r
about-credits-discord = Discord de Sabatank\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Descarrega automàtica de Java\r
\r
settings-java-autodownload-desc = Descarregueu un JDK/JRE verificat de proveïdors oficials a la carpeta Java Runtimes configurada. Les sumes de comprovació publicades es verifiquen abans de l'extracció.\r
\r
java-download-major = Versió de Java\r
\r
java-download-action = Descarrega i instal·la\r
\r
java-download-working = Descarregant Java { $major }.\r
\r
java-download-done = S'ha instal·lat Java { $major }: { $path }\r
\r
java-download-error = La descàrrega s'ha completat amb èxit: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Informes d'accidents anònims\r
\r
settings-crash-desc = Desactivat per defecte. No es recull ni s'envia res en segon pla. Quan es produeix un error, s'obre una previsualització de l'informe redactat i tu decideixes si copiar-lo, obrir un problema o enviar-lo.\r
\r
settings-crash-enabled = Activa les previsualitzacions dels informes d'error\r
\r
settings-crash-prompt = Pregunteu abans d'enviar un informe d'error.\r
\r
settings-crash-endpoint = Informar del punt final\r
\r
settings-crash-endpoint-hint = Punt final HTTPS opcional utilitzat pel botó Envia.\r
\r
settings-crash-saved = Configuració del informe de crida desada.\r
\r
crash-title = Informe de crida a recollida (anomatitzat)\r
\r
crash-warning = Revisa cada línia a continuació. Res s'enviarà fins que facis clic a Envia.\r
\r
crash-no-endpoint = No s'ha configurat cap punt final — copia l'informe o obre un problema en lloc d'això.\r
\r
crash-disable = No tornis a preguntar\r
\r
crash-copy = Copiar informe\r
\r
crash-copied = Copiat al porta-retalls.\r
\r
crash-issues = Obre el seguidor d'incidències\r
\r
crash-send = Envia l'informe\r
\r
## Developer debug protocol\r
\r
crash-sending = Enviant…\r
\r
crash-sent = Informe enviat.\r
\r
crash-error = Enviat amb error: { $error}\r
\r
crash-close = Tanca\r
\r
header-back-home = Tornar a l'inici\r
\r
nav-back-home-title = Tornar a l'inici\r
\r
client-oneclient-attribution = Modpack comunitari de Polyfrost • Obtingut via Modrinth\r
\r
client-oneclient-attribution-polyfrost = Modpack comunitari de Polyfrost • Obtingut del CDN de Polyfrost\r
\r
client-oneclient-mc-version = Versió de Minecraft\r
\r
client-oneclient-fetching = Obtenint les versions de OneClient…\r
\r
client-oneclient-fetching-detail = Llegint el catàleg signat de Modrinth\r
\r
client-oneclient-refresh = Actualitzar el catàleg de OneClient\r
\r
client-oneclient-empty = No hi ha cap versió de OneClient disponible ara mateix.\r
\r
client-oneclient-install = Instal·la i llança\r
\r
client-oneclient-installing = Instal·lació d…\r
\r
client-oneclient-update = Actualització i llançament\r
\r
client-oneclient-installed = Instal·lat { $name}\r
\r
client-twilightmc-client-title = TwilightMC Paquet de mods per al client\r
\r
client-twilightmc-client-desc = Suite oficial d'optimització i HUD vanilla+\r
\r
client-twilightmc-client-coming-soon = Pròximament\r
\r
## Accounts\r
\r
settings-wallpaper = Fons d'escriptori\r
\r
settings-wallpaper-desc = Mostra un fons darrere de l'arrencador: tria una escena inclosa o fes servir la teva pròpia imatge.\r
\r
settings-wallpaper-none = Sense paper pintat\r
\r
settings-wallpaper-custom = Imatge personalitzada\r
\r
settings-wallpaper-choose-image = Tria imatge\r
\r
settings-wallpaper-remove = Retira el paper pintat\r
\r
settings-wallpaper-dim = Resistència de la superposició\r
\r
settings-wallpaper-blur = Desenfocat\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Tardor\r
\r
settings-wallpaper-preset-ocean = Oceà\r
\r
settings-wallpaper-preset-forest = Bosc\r
\r
settings-emoji-pack = Paquet d'emojis\r
\r
settings-emoji-pack-desc = L'art que s'utilitza per als emoji a tot el llançador. Els glifs que falten recorren a Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Il·lustració de Twitter · la predeterminada\r
\r
emoji-pack-noto = Emoji de color Noto\r
\r
emoji-pack-hint-noto = Il·lustració de Google · color pla\r
\r
emoji-pack-fluent-3d = Fluïda 3D\r
\r
emoji-pack-hint-fluent-3d = Il·lustració de Microsoft · 3D brillant\r
\r
emoji-pack-fluent-color = Color Fluent\r
\r
emoji-pack-hint-fluent-color = Il·lustració de Microsoft · color pla\r
\r
emoji-pack-fluent-flat = Fluent Flat\r
\r
emoji-pack-hint-fluent-flat = Il·lustració de Microsoft · minimalista i plana\r
\r
emoji-pack-fluent-high-contrast = Fluït d'alt contrast\r
\r
emoji-pack-hint-fluent-high-contrast = Il·lustració de Microsoft · contrast audaç\r
\r
cas-stats-reflinks = Enllaços de referència: { $count }\r
\r
cas-stats-hardlinks = Enllaços durs: { $count}\r
\r
cas-stats-junctions = Enllaços: { $count }\r
\r
cas-stats-symlinks = Enllaços simbòlics: { $count }\r
\r
cas-stats-copies = Còpies: { $count}\r
\r
server-tab-overview = Visió general\r
\r
server-tab-analytics = Anàlisi\r
\r
server-tab-filesystem = Sistema de fitxers\r
\r
server-tab-snapshots = Retalls\r
\r
server-tab-schedules = Horaris\r
\r
server-tab-resources = Recursos\r
\r
server-tab-settings = Configuració\r
\r
server-tab-activity = Activitat\r
\r
server-overview-loader = Cargador\r
\r
server-overview-software = Programari\r
\r
server-overview-version = Versió\r
\r
server-overview-java = Entorn d'execució de Java\r
\r
server-overview-java-auto = Detectat automàticament\r
\r
server-overview-port = Port\r
\r
server-overview-disk-of = de { $total}\r
\r
server-overview-recent = Activitat més recent\r
\r
server-overview-no-activity = Encara no s'ha registrat cap activitat.\r
\r
server-analytics-desc = Mostres en directe mentre el servidor està en funcionament; es conserva l'historial d'aquesta sessió.\r
\r
server-analytics-cpu = Unitat de processament central\r
\r
server-analytics-memory = Memòria (MiB)\r
\r
server-analytics-disk = Disc\r
\r
server-analytics-uptime = Temps d'activitat\r
\r
server-analytics-samples = { $count } mostres\r
\r
server-analytics-avg = mitjana\r
\r
server-analytics-peak = cim\r
\r
server-analytics-session = sessió\r
\r
server-analytics-empty-title = Encara no hi ha mostres\r
\r
server-analytics-empty = Inicieu el servidor per recollir mostres en temps real de la CPU, de la memòria, del disc i del temps d'activitat.\r
\r
server-snapshots-desc = Còpies de seguretat puntuals lleugeres en \`snapshots/\` (versió, mida, segell de temps, nota, diff); diferents de les de \`backups/\`.\r
\r
server-snapshots-create = Crea instantània\r
\r
server-snapshots-created-toast = S'ha creat la instantània.\r
\r
server-snapshots-empty = Encara no hi ha instantànies.\r
\r
server-snapshots-restore = Restablimentsnapshot?\r
\r
server-snapshots-restore-confirm = Restablir { $name } sobre els fitxers del servidor actual?\r
\r
server-snapshots-restored = Restabliment de la instantània — reinicieu el servidor per aplicar-ho.\r
\r
server-snapshots-delete-confirm = Eliminar { $name}?\r
\r
server-schedules-desc = Tàscoles recurrents que el llançador executa mentre el servidor està en funcionament.\r
\r
server-schedules-add = Afegir horari\r
\r
server-schedules-empty = Encara no hi ha horaris.\r
\r
server-schedules-action = Acció\r
\r
server-schedules-command = Envia el comandament de consola\r
\r
server-schedules-snapshot = Crea una instantània\r
\r
server-schedules-restart = Reinicia el servidor\r
\r
server-schedules-command-label = Comanda de consola\r
\r
server-schedules-interval = Cada (segons)\r
\r
server-schedules-interval-hint = Mínim de 10 segons.\r
\r
server-schedules-enabled = Activat\r
\r
server-schedules-run-now = Córrer ara\r
\r
server-schedules-executed = Horari executat.\r
\r
server-schedules-created = S'ha afegit l'horari.\r
\r
server-schedules-deleted = Horari eliminat.\r
\r
server-schedules-needs-command = Introdueix la comanda de consola per enviar.\r
\r
server-schedules-never = Mai\r
\r
server-schedules-on = A\r
\r
server-schedules-off = Apagat\r
\r
server-schedules-toggle = Toca aquest horari\r
\r
server-schedules-delete-confirm = Eliminar l'horari { $action}?\r
\r
server-schedules-col-action = Acció\r
\r
server-schedules-col-interval = Interval\r
\r
server-schedules-col-last = Última cursa\r
\r
server-schedules-col-state = Estat\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Els programes només s'executen mentre el servidor està en funcionament.\r
\r
server-resources-desc = Configuració visual del servidor i els complements/mods instal·lats.\r
\r
server-resources-config = Configuració del servidor\r
\r
server-resources-port = Port\r
\r
server-resources-max-players = Max de jugadors\r
\r
server-resources-motd = Home de la setmana\r
\r
server-resources-difficulty = Dificultat\r
\r
server-resources-gamemode = Mode de joc\r
\r
server-resources-online-mode = Mode en línia\r
\r
server-resources-online-hint = El mode en línia rebutja els clients no autenticats. Per desactivar-lo cal AuthMeReloaded.\r
\r
server-resources-saved = Configuració desada — reinicieu el servidor per aplicar-la.\r
\r
server-resources-content = Plugins i mods\r
\r
server-resources-content-empty = Encara no s'han instal·lat cap fitxer .jar.\r
\r
server-resources-content-hint = Activa o desactiva un jar fent-hi clic; importa jars reals per afegir-hi contingut.\r
\r
server-resources-import = Importar .jar\r
\r
server-resources-imported = { $count } ampolles importades.\r
\r
server-resources-enabled = Activat\r
\r
server-resources-disabled = Discapacitat\r
\r
server-resources-folder = Cartera\r
\r
server-settings-identity = Identitat del servidor\r
\r
server-settings-name = Nom del servidor\r
\r
server-settings-name-hint = Renombrar desplaça la carpeta del servidor — atura primer el servidor.\r
\r
server-settings-rename = Canvia el nom\r
\r
server-settings-renamed = El servidor ha estat renomenat.\r
\r
server-settings-maintenance = Manteniment\r
\r
server-settings-auto-eula = Acceptar automàticament l'EULA\r
\r
server-settings-auto-eula-hint = Escriu eula=true a cada inici.\r
\r
server-settings-orphan-none = Cap procés orfe.\r
\r
server-settings-orphan-clean = Neteja l'orfà\r
\r
server-settings-danger = Zona de perill\r
\r
server-settings-delete-hint = Elimina el directori del servidor i tots els fitxers que hi ha dins.\r
\r
server-activity-desc = Registri d'auditoria persistit d'accions del llançador per a aquest servidor (últimes 200 entrades).\r
\r
server-activity-empty = Encara no s'ha registrat cap activitat.\r
\r
server-activity-col-time = Temps\r
\r
server-activity-col-event = Esdeveniment\r
\r
server-activity-col-detail = Detall\r
\r
server-activity-refresh = Actualitzar\r
\r
server-activity-started = El servidor s'ha iniciat\r
\r
server-activity-stopped = El servidor s'ha aturat\r
\r
server-activity-killed = El servidor ha estat eliminat\r
\r
server-activity-orphan_cleaned = Orfe es va netejar\r
\r
server-activity-command = Comanda enviada\r
\r
server-activity-snapshot_created = S'ha creat la instantània\r
\r
server-activity-snapshot_restored = Restabliment de la instantània\r
\r
server-activity-file_modified = Fitxer modificat\r
\r
server-activity-file_uploaded = Fitxer pujat\r
\r
server-activity-schedule_executed = Horari executat\r
\r
server-activity-schedule_failed = L'horari s'ha fallat\r
\r
server-activity-renamed = El servidor ha estat renomenat\r
\r
server-activity-eula = S'ha canviat la configuració de l'EULA\r
\r
about-link-tangled = Mirall entrellaçat (només de lectura)\r
\r
about-credits-emoji = Art d'emojis: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) i Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Descarrega automàtica de Java...\r
\r
java-download-vendor = Venedor\r
\r
java-download-image-type = Tipus d'embalatge\r
\r
nav-home = Inici\r
\r
page-home-title = Inici\r
\r
page-home-subtitle = La teva biblioteca d'un cop d'ull\r
\r
home-eyebrow = Llançador de TwilightMC\r
\r
home-welcome = Benvingut de nou, { $name}\r
\r
home-welcome-guest = Benvinguts a TwilightMC\r
\r
home-resume-hint = La teva última sessió: { $name }\r
\r
home-resume-empty = Tria una instància per començar a jugar\r
\r
home-resume-title = Inicia l'instància més recentment jugada\r
\r
home-resume = Reprendre l'última partida jugada\r
\r
home-recent = Tornar-hi\r
\r
home-open-library = Obre la biblioteca\r
\r
home-play = Reprodueix\r
\r
home-open = Obert\r
\r
home-open-title = Obre la carpeta de l'instància\r
\r
home-never-played = Mai no he jugat\r
\r
home-playtime-minutes = { $count } min jugats\r
\r
home-playtime-hours = { $count } ha jugat\r
\r
home-no-recent = Encara no hi ha cap instància jugada recentment. Afegeix-ne una de la biblioteca per començar.\r
\r
home-discover = Descobreix a Modrinth\r
\r
home-discover-desc = Projectes comunitaris de tendència, obtinguts a demanda. Sense anuncis, sense patrocinadors.\r
\r
home-filter-mods = Moderadors\r
\r
home-filter-modpacks = Modpacks\r
\r
home-discover-loading = Cargant projectes…\r
\r
home-discover-offline = Fora de línia — No es va poder contactar amb Modrinth.\r
\r
home-discover-empty = Res no està de moda ara mateix.\r
\r
home-retry = Tornar a provar\r
\r
home-install = Instal·lar\r
\r
home-installed = Instal·lat { $name}\r
\r
home-need-instance = Crea primer una instància, després instal·la mods des de Home.\r
\r
home-view-project = Vista\r
\r
home-system = Còpia del sistema\r
\r
home-servers-card = Servidors i P2P\r
\r
home-servers-card-desc = Gestiona els teus servidors i connexions amb parells\r
\r
home-cas-card = Espai CAS estalviat\r
\r
home-cas-card-desc = { $size } a la botiga d'enllaços compartits\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Protocol de depuració\r
\r
settings-dev-debug-protocol-warning = Només en mode de desenvolupador. Aquests punts finals exposen l'estat local del llançador — vinculeu-los a localhost i exigiu una clau d'API abans d'exposar-los enlloc.\r
\r
settings-dev-debug-http-plain-warning = HTTP senzill: el trànsit no està xifrat.\r
\r
settings-dev-debug-no-auth-warning = No s'ha establert cap clau d'API: tots els cridadors locals són de confiança.\r
\r
settings-dev-debug-http-enabled = Activa el punt final de depuració HTTP\r
\r
settings-dev-debug-protocol-port = Port\r
\r
settings-dev-debug-http-tls = Utilitzeu TLS\r
\r
settings-dev-debug-http-bind = Per defecte, està vinculat a 127.0.0.1.\r
\r
settings-dev-debug-mcp-enabled = Activa el punt final MCP\r
\r
settings-dev-debug-mcp-port = Port MCP\r
\r
settings-dev-debug-mcp-bind = Per defecte, està vinculat a 127.0.0.1.\r
\r
settings-dev-debug-require-key = Es requereix clau API\r
\r
settings-dev-debug-no-key = No s'ha generat cap clau\r
\r
settings-dev-debug-generate-key = Genera clau\r
\r
settings-dev-debug-clear-key = Clar\r
\r
settings-dev-debug-copy-key = Copia\r
\r
settings-dev-debug-cert = Certificat\r
\r
settings-dev-debug-cert-pending = Encara no s'ha generat\r
\r
settings-dev-debug-copy-cert = Copiar camí\r
\r
settings-dev-debug-scopes = Llegir abastos\r
\r
settings-dev-debug-copy-mcp = Copiar configuració MCP\r
\r
settings-dev-debug-protocol-refresh = Actualitzar\r
\r
settings-dev-debug-protocol-export = Exporta el rastreig\r
\r
settings-dev-debug-skill-path = Habilitat de depuració\r
\r
settings-dev-debug-protocol-empty = Encara no s'han capturat esdeveniments de depuració.\r
\r
settings-dev-debug-key-generated = Clau de l'API generada.\r
\r
settings-dev-debug-copied = Copiat al portapapers.\r
\r
## Packs\r
\r
packs-delete-title = Elimina { $name}\r
\r
wizard-modrinth-packs = Modpacks Modrinth\r
\r
wizard-modrinth-search = Cerca modpacks de Modrinth…\r
\r
wizard-technic-packs = Modpacks tècnics\r
\r
wizard-technic-search = Cerca modpacks de Technic…\r
\r
wizard-atlauncher-packs = ATLauncher Modpacks\r
\r
wizard-atlauncher-search = Cerca modpacks d'ATLauncher…\r
\r
wizard-atlauncher-loading = Cargant els modpacks d'ATLauncher…\r
\r
wizard-atlauncher-empty = No hi ha cap modpack d'ATLauncher que coincideixi amb aquesta cerca.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Alimenta la bèstia\r
\r
wizard-ftb-import-only = Els paquets FTB són només d'importació. Descarrega el paquet amb l'aplicació FTB o des de feed-the-beast.com, després importa l'arxiu aquí. TwilightMC no utilitza cap clau API d'FTB.\r
\r
wizard-ftb-import-action = Importar un paquet FTB\r
\r
wizard-pack-version = Versió\r
\r
wizard-pack-install = Instal·lar\r
\r
wizard-pack-installing = Instal·lació d…\r
\r
settings-services-pastebin = Servei de Pastebin\r
\r
settings-services-pastebin-desc = Càrrega i compartició opcionals del registre / informe d'errors. El tipus, la URL base i el token es conserven; si la URL base està en blanc, s'utilitza el valor per defecte del servei.\r
\r
settings-pastebin-type = Pega el tipus de servei\r
\r
settings-pastebin-base-url = URL base\r
\r
settings-pastebin-token = Token de l'API\r
\r
settings-pastebin-token-placeholder = opcional\r
\r
settings-services-servers = Servidors de servei\r
\r
settings-metadata-server = Servei de metadades\r
\r
settings-metadata-server-desc = URL base personalitzada de Meta v1; buit = cadena de conmutació per error predeterminada de Mojang/Prism/Freesm.\r
\r
settings-assets-server = Servei d'Actius\r
\r
settings-fml-libraries-server = Servidor de les biblioteques FML Legacy\r
\r
settings-fml-libraries-server-desc = URL base personalitzada de les biblioteques Legacy Forge/FML (Minecraft 1.5.2 i versions anteriors); buit = per defecte.\r
\r
settings-user-agent = Agent d'usuari\r
\r
settings-use-default = Utilitza el predeterminat\r
\r
settings-services-api-keys = Claus d'API\r
\r
settings-msa-client-id = Autenticació de Microsoft (ID de client MSA)\r
\r
settings-msa-client-id-desc = Sobreescriptura personalitzada; buit = predeterminat integrat.\r
\r
settings-modrinth-token = Modrinth (Fitxa de Modrinth)\r
\r
settings-modrinth-token-placeholder = Fitxa personal opcional\r
\r
settings-modrinth-token-desc = Fitxa personal opcional adjunta mitjançant autorització quan està configurada; en blanc = sense clau. No es mostrarà mai més després de desar.\r
\r
settings-technic-key = Tècnic (API de tècnic / clau de plataforma)\r
\r
settings-technic-api-base = URL base de l'API de Technic\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = URL de PolyPlus\r
\r
settings-services-saved = Serveis desats.\r
\r
wizard-curseforge-packs = CurseForge Modpacks\r
\r
wizard-curseforge-search = Cerca paquets de mods a CurseForge…\r
\r
wizard-curseforge-keyless = CurseForge necessita una clau API i la integració habilitada. Configura-ho a Configuració -> Serveis -> Claus API -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Obre en un navegador per descarregar manualment\r
\r
worlds-browse-curseforge = Explora els mons de CurseForge\r
\r
worlds-curseforge-title = Móns de CurseForge\r
\r
worlds-curseforge-notice = Els mons de CurseForge necessiten que CurseForge estigui habilitat i disposin d'una clau d'API. Si un món està bloquejat per a la distribució, obre'l al teu navegador i importa'l manualment.\r
\r
worlds-curseforge-install = Instal·lar\r
\r
worlds-curseforge-blocked = Bloquejat per a distribució\r
\r
worlds-curseforge-installed = El món de CurseForge està instal·lat.\r
\r
settings-pastebin-type-custom = Personalitzat\r
\r
platform-custom = Personalitzat\r
\r
platform-import = Importar\r
\r
platform-atlauncher = Llançador ATL\r
\r
platform-curseforge = Forja de malediccions\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrinth\r
\r
platform-technic = Tècnic\r
\r
loader-none = Cap\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Farga\r
\r
loader-fabric = Tela\r
\r
loader-quilt = Cobrellit\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = Càrrega lleugera\r
\r
loader-cleanroom = Sala neta\r
\r
loader-legacy-fabric = Teixit de llegat\r
\r
loader-horizon = Horitzó (Oxidació)\r
\r
browse-search-worlds-curseforge = Cerca els mons de CurseForge.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }\r
\r
browse-worlds-filter = Només per descarregar\r
\r
browse-worlds-no-downloadable = No hi ha cap món descarregable que coincideixi amb aquest filtre.\r
\r
browse-worlds-searching = Cercant a CurseForge.\r
\r
browse-worlds-files-loading = Cargant els fitxers del món.\r
\r
browse-worlds-select = Seleccioneu un món per inspeccionar-lo.\r
\r
browse-worlds-files-empty = No s'han trobat fitxers per a aquest món.\r
\r
browse-worlds-file-version = Fitxer mundial\r
\r
browse-worlds-download-install = Descarrega i instal·la el món\r
\r
browse-worlds-installing = Instal·lant el món.\r
\r
browse-worlds-blocked-fallback = Aquest món està bloquejat per a la distribució. Obre la seva pàgina a CurseForge al teu navegador per descarregar-lo manualment.\r
\r
browse-worlds-open-page = Obre la pàgina de CurseForge\r
\r
browse-worlds-file-meta = MC { $versions } - { $date }\r
\r
browse-worlds-blocked-file = Bloquejat per a distribució\r
\r
download-stage-downloading = Descarregant\r
\r
download-stage-installing = Instal·lant\r
\r
download-stage-resolving = Resoldre\r
\r
download-stage-extracting = Extreint\r
\r
edit-components-loader-version = Versió del carregador: { $version}\r
\r
edit-components-loader-latest = última estable\r
\r
edit-loader-title = Canvia el carregador de mods\r
\r
edit-loader-desc = Actualitza els metadades d'aquesta instància. Els artefactes del carregador es descarreguen en iniciar-se; ara no es copien fitxers.\r
\r
edit-loader-horizon-note = Horizon és un motor natiu de Rust i no es pot canviar des d'aquí.\r
\r
edit-select-loader = Cargador de mods\r
\r
edit-loader-version = Versió del carregador (espai en blanc = última estable)\r
\r
edit-loader-save = Aplica el carregador\r
\r
edit-loader-saving = Aplicant\r
\r
edit-loader-saved = El carregador de mods s'ha actualitzat.\r
\r
edit-vanilla-title = No s'ha instal·lat cap carregador de mods\r
\r
edit-vanilla-desc = Les instàncies de Vanilla i Horizon no poden executar mods. Instal·la Fabric, Quilt, Forge, NeoForge o un altre carregador compatible a Version Components i després torna per afegir mods.\r
\r
edit-vanilla-install = Instal·la un carregador de mods\r
\r
edit-download-mods-vanilla = Instal·la un carregador de mods abans de descarregar mods.\r
\r
edit-show-incompatible = Mostra incompatibles\r
\r
edit-sort-enabled = Activat\r
\r
edit-sort-name = Nom\r
\r
edit-sort-version = Versió\r
\r
edit-sort-size = Mida\r
\r
edit-sort-modified = Modificat\r
\r
edit-mods-no-match = No hi ha cap mod instal·lat que coincideixi amb aquest filtre.\r
\r
edit-mod-actions = Accions\r
\r
edit-mod-details = Detalls del mòdul\r
\r
edit-mod-enabled = Activat\r
\r
edit-mod-disabled = Discapacitat\r
\r
edit-mod-description-empty = Les metadades d'aquest mod no contenen cap descripció.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Fitxer\r
\r
edit-mod-incompatible-badge = Incompatible\r
\r
edit-mod-incompatible-version = Aquest mod no ha estat creat per a Minecraft { $version }.\r
\r
edit-select-mod-hint = Seleccioneu un mod per inspeccionar-ne les metadades i activar-lo, desactivar-lo o suprimir-lo.\r
\r
edit-view-configs = Veure configuracions\r
\r
edit-view-configs-title = Obre la carpeta de configuració de l'instància\r
\r
mod-show-incompatible = Mostra incompatibles\r
\r
mod-incompatible = Incompatible\r
\r
mod-incompatible-title = Versió incompatible\r
\r
mod-incompatible-confirm = Aquesta versió no coincideix amb la versió de Minecraft de l'instància ni amb el carregador. Instal·lar-la igualment?\r
\r
mod-install-anyway = Instal·lar igualment\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Alguns mods no es van poder descarregar automàticament.\r
\r
curse-blocked-explain = Aquests mods de CurseForge estan bloquejats per a la distribució de tercers o no s'han pogut resoldre. Descarrega'ls al teu navegador i, a continuació, TwilightMC instal·larà automàticament els jars corresponents a minecraft/mods.\r
\r
curse-blocked-mod-name = Moderador\r
\r
curse-blocked-open = Obert\r
\r
curse-blocked-open-all = Obre-ho tot\r
\r
curse-blocked-downloads-watcher = Supervisant la carpeta Descàrregues per a fitxers .jar coincidents\r
\r
curse-blocked-watching = Veure descàrregues\r
\r
curse-blocked-installed = Instal·lat\r
\r
curse-blocked-still-missing = Encara desaparegut\r
\r
curse-blocked-exact-url = URL de descàrrega exacta\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Dades de seguretat de Modgrade\r
\r
modgrade-view-page = Veure a Modgrade\r
\r
modgrade-confirmed-malware = Malware confirmat\r
\r
modgrade-warning = Avís de seguretat\r
\r
modgrade-blocked-download = Descarregament bloquejat: s'ha confirmat programari maliciós en aquesta plataforma\r
\r
modgrade-not-checked = No revisat\r
\r
modgrade-offline = Fora de línia: s'utilitzen dades de seguretat emmagatzemades en memòria cau\r
\r
modgrade-feed-enabled = Canal de programari maliciós Modgrade (fora de línia, telemetria zero)\r
\r
modgrade-live-lookup-enabled = Consulta de projectes en viu de Modgrade (amb consentiment)\r
\r
modgrade-settings-section = Modgrade Seguretat\r
\r
settings-instances-source = Directori d'instància font\r
\r
settings-instances-source-twilightmc = Directori de TwilightMC\r
\r
settings-instances-source-prism = Directori Prism / MultiMC\r
\r
settings-instances-source-freesm = Directori Freesm\r
\r
settings-instances-source-auto = Auto (preferir Prism/Freesm)\r
\r
dialog-export-mrpack = Exportar paquet Modrinth\r
\r
filter-mrpack = Paquet Modrinth (.mrpack)\r
\r
edit-export-mrpack = Exporta .mrpack\r
\r
settings-unlocked-secrets = Secrets desblocats\r
\r
settings-unlocked-secrets-desc = Temes secrets que has descobert.\r
\r
settings-secret-theme = Tema secret\r
\r
easter-egg-unlocked = Tema secret desbloquejat: { $name}\r
\r
badapple-title = Poma dolenta!!\r
\r
badapple-play = Reprodueix\r
\r
badapple-pause = Pausa\r
\r
badapple-reset = Restablir\r
\r
badapple-close = Tanca\r
\r
badapple-canvas-label = Animació de silueta de la poma podrida\r
\r
badapple-note = Un homenatge en silueta monocroma. No s'inclou cap àudio.\r
\r
theme-preset-christmas-dark = Fosc de Nadal\r
\r
theme-preset-christmas-light = Llum de Nadal\r
\r
settings-seasonal-theme = Tema estacional (Auto Nadal en desembre)\r
\r
settings-seasonal-theme-desc = Canvia automàticament a fosc o clar nadalenc durant el desembre.\r
\r
settings-seasonal-enabled = Tema estacional activat.\r
\r
settings-seasonal-disabled = Tema estacional desactivat.\r
\r
settings-december-banner = És desembre — prova el fosc/clar de Nadal?\r
\r
settings-december-apply = Aplica el tema de Nadal\r
\r
settings-december-dismiss = Descartar\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Cargant components.\r
\r
vc-filter-placeholder = Filtre components.\r
\r
vc-col-name = Nom\r
\r
vc-col-version = Versió\r
\r
vc-col-type = Tipus\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Mapes d'intermediaris\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Mod de bossa\r
\r
vc-kind-custom = Personalitzat\r
\r
vc-badge-custom = Personalitzat\r
\r
vc-badge-disabled = Discapacitat\r
\r
vc-toggle-enabled = Canvi activat\r
\r
vc-saved = Component desat.\r
\r
vc-removed = Component eliminat.\r
\r
vc-customized = El component s'ha personalitzat en un pegat local.\r
\r
vc-reverted = Revertit el pegat local.\r
\r
vc-version-changed = Versió establerta a { $version}.\r
\r
vc-patch-saved = Pedaç desat.\r
\r
vc-added = S'ha afegit el component.\r
\r
vc-jarmod-added = S'ha afegit el mod Jar.\r
\r
vc-install-loader = Instal·la el carregador...\r
\r
vc-change-version = Canvia de versió...\r
\r
vc-move-up = Pujar\r
\r
vc-move-down = Desplaça cap avall\r
\r
vc-remove = Eliminar\r
\r
vc-customize = Personalitza\r
\r
vc-revert = Restablir\r
\r
vc-edit-json = Edita JSON...\r
\r
vc-add-empty = Afegeix buit...\r
\r
vc-add-jarmod = Afegeix a Minecraft.jar...\r
\r
vc-download-all = Descarrega-ho tot\r
\r
vc-reload = Recarregar\r
\r
vc-apply = Aplica\r
\r
vc-add = Afegeix\r
\r
vc-loader-installed = Cargador instal·lat.\r
\r
vc-loader-note = Les mapejades intermediàries i LWJGL s'afegeixen automàticament quan cal.\r
\r
vc-mapping-version = Versió intermediària (en blanc = coincideix amb Minecraft)\r
\r
vc-mapping-version-hint = encaixar Minecraft\r
\r
vc-change-version-title = Canvia la versió: { $name}\r
\r
vc-version-search = Cerca versions.\r
\r
vc-version-manual = O bé introdueix una versió manualment.\r
\r
vc-no-versions = No s'han trobat versions.\r
\r
vc-type-release = Alliberament\r
\r
vc-type-snapshot = Imatge instantània\r
\r
vc-type-old-beta = Beta antic\r
\r
vc-type-old-alpha = Vell Alfa\r
\r
vc-recommended = recomanat\r
\r
vc-detail-kind = Amable\r
\r
vc-detail-local-patch = Pedaç local\r
\r
vc-detail-requires = Requereix\r
\r
vc-edit-json-hint = Editant els pegats locals /<uid>.json de sobreescriptura. El UID no es pot canviar.\r
\r
vc-empty-name = Nom del component\r
\r
vc-download-all-done = S'han recuperat els components { $count}.\r
\r
vc-detail-provenance = Provinença\r
\r
vc-provenance-upstream = Meta a contracorrent\r
\r
vc-detail-conflicts = Conflictes\r
\r
common-copied = Copiat\r
\r
server-copy-failed = No s'ha pogut copiar\r
\r
server-state-crashed = Crashat\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Programari\r
\r
server-tab-plugins = Plugins\r
\r
server-address = Adreça del servidor\r
\r
server-backups-open = Obert\r
\r
server-snapshots-note = Nota\r
\r
server-snapshots-meta = Versió / fitxers\r
\r
server-snapshots-created = S'ha creat la instantània.\r
\r
server-software-desc = Canvia, actualitza, retorna a una versió anterior o reinstal·la el programari del servidor i la versió de Minecraft al seu lloc. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\` i \`eula.txt\` es conserven.\r
\r
server-software-current = Actual\r
\r
server-software-label = Programari de servidor\r
\r
server-software-version = Versió de Minecraft\r
\r
server-software-loader-version = Versió del carregador (opcional)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` es conserven; l'artefacte obsolet es resol de nou.\r
\r
server-software-blocked-running = Atureu el servidor abans de canviar el programari.\r
\r
server-software-applying = Aplicant\r
\r
server-software-apply = Aplicar programari\r
\r
server-software-updated = El programari del servidor s'ha actualitzat.\r
\r
server-plugins-desc = Gestiona els \`.jar\`s a \`plugins/\` (Paper/Purpur/Velocity) o \`mods/\` (Fabric/Forge/NeoForge); activa/desactiva (\`.jar.disabled\`), puja, elimina i instal·la amb un sol clic des de Modrinth. Comprovat la seguretat de Modgrade.\r
\r
server-plugins-add-local = Puja .jar\r
\r
server-plugins-empty = No s'han instal·lat cap complement ni mod.\r
\r
server-plugins-added = El connector s'ha afegit.\r
\r
server-plugins-installed = Plugin instal·lat.\r
\r
server-plugins-delete-confirm = Eliminar { $name}?\r
\r
server-plugins-enable = Activar\r
\r
server-plugins-disable = Desactivar\r
\r
server-plugins-search-placeholder = Cerca complements / mods de Modrinth...\r
\r
server-plugins-no-results = Cap resultat.\r
\r
server-plugins-install = Instal·lar\r
\r
server-stop = Atura't\r
\r
security-passed = Segur / Aprobat\r
\r
security-warning = Avís\r
\r
security-confirmed-malware = Malware confirmat\r
\r
security-unverified = No verificat / Esborrat\r
\r
security-not-checked = No revisat\r
\r
security-scan-safety = Escaneig de seguretat\r
\r
security-scan-plugins-safety = Seguretat dels connectors de l'escàner\r
\r
security-scanning = Escaneig.\r
\r
security-scanned = Escaneig de seguretat completat.\r
\r
security-scan-failed = L'escaneig ha fallat.\r
\r
security-attribution = Dades de seguretat de Modgrade.\r
\r
security-section = Escaneig de seguretat i de programari maliciós\r
\r
security-offline-note = El feed offline de malware.json utilitza telemetria zero per a cada mòdul; la consulta en directe només consulta els ID públics de Modrinth/CurseForge o els hash de fitxers seleccionats quan s'activa.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Feed de programari maliciós fora de línia (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Verificació de hash Modrinth (SHA-1 del fitxer de versió)\r
\r
security-block-malware = El programari maliciós confirmat no es pot descarregar.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java i memòria\r
\r
inst-settings-tab-window = Finestra i consola\r
\r
inst-settings-tab-env = Entorn i comandes\r
\r
inst-settings-tab-notes = Notes\r
\r
inst-settings-override = Sobreescriure la configuració global\r
\r
inst-settings-reset = Restablir als valors per defecte globals\r
\r
inst-settings-save = Desa la configuració\r
\r
inst-settings-saved = Configuració de l'instància desada.\r
\r
inst-settings-reset-done = Les sobreescriptures d'instància es restablixen als valors globals per defecte.\r
\r
inst-settings-loading = Carregant la configuració de l'instància...\r
\r
inst-settings-save-failed = No s'han pogut desar la configuració de l'instància.\r
\r
inst-settings-using-global = Utilitzant la configuració global del llançador.\r
\r
inst-settings-java-title = Instal·lació de Java\r
\r
inst-settings-java-select = S'ha descobert l'entorn d'execució de Java\r
\r
inst-settings-java-auto = Detecció automàtica / Configuració predeterminada global\r
\r
inst-settings-java-path = Executable de Java personalitzat\r
\r
inst-settings-java-path-placeholder = Caminada a javaw / executable de java\r
\r
inst-settings-java-browse = Navega...\r
\r
inst-settings-java-skip-compat = Omet la comprovació de compatibilitat amb Java\r
\r
inst-settings-memory-title = Memòria i recol·lector d'escombraries\r
\r
inst-settings-memory-min = Memòria mínima (MiB)\r
\r
inst-settings-memory-max = Memòria màxima (MiB)\r
\r
inst-settings-gc-preset = Preajust GC\r
\r
inst-settings-gc-default = Predeterminat\r
\r
inst-settings-gc-auto = Automàtic\r
\r
inst-settings-gc-zgc = Generational ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = G1GC d'Aikar\r
\r
inst-settings-gc-custom = Personalitzat\r
\r
inst-settings-jvm-args-title = Arguments addicionals de la JVM\r
\r
inst-settings-jvm-mode = Aplicació de l'argument\r
\r
inst-settings-jvm-mode-replace = Substituir els arguments globals de la JVM\r
\r
inst-settings-jvm-mode-append = Afegir a les arguments globals de la JVM\r
\r
inst-settings-jvm-args-placeholder = p. ex. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Finestra del joc\r
\r
inst-settings-window-maximized = Inicia en màxim / a pantalla completa\r
\r
inst-settings-window-width = Amplada de la finestra (px)\r
\r
inst-settings-window-height = Alçada de la finestra (px)\r
\r
inst-settings-console-title = Consola i compte\r
\r
inst-settings-console-inherit = Heretar global\r
\r
inst-settings-console-yes = Sí\r
\r
inst-settings-console-no = No\r
\r
inst-settings-show-console = Mostra la consola mentre s'executa\r
\r
inst-settings-auto-close-console = Tanca automàticament la consola quan el joc surt correctament\r
\r
inst-settings-account-label = Compte preferit\r
\r
inst-settings-account-global = Utilitza el compte global actiu\r
\r
inst-settings-env-title = Variables d'entorn\r
\r
inst-settings-env-desc = Variables d'entorn personalitzades passades al procés fill de Minecraft.\r
\r
inst-settings-env-key = Nom de la variable\r
\r
inst-settings-env-value = Valor\r
\r
inst-settings-env-add = Afegeix variable\r
\r
inst-settings-env-empty = No s'han definit cap variable d'entorn per a cada instància.\r
\r
inst-settings-commands-title = Comandes i ganxos d'arrencada\r
\r
inst-settings-commands-warning = Nota de seguretat: els comandaments de Wrapper, de pre-llançament i de post-sortida s'executen directament amb els privilegis del vostre usuari local. Introduïu només els comandaments de confiança.\r
\r
inst-settings-wrapper-cmd = Comanda de l'embolcall\r
\r
inst-settings-wrapper-placeholder = p. ex. gamemoderun o mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Comanda de pre-llançament\r
\r
inst-settings-prelaunch-placeholder = S'executa abans que s'iniciï Minecraft (una sortida no nula aborta l'inici)\r
\r
inst-settings-postexit-cmd = Comanda post-sortida\r
\r
inst-settings-postexit-placeholder = S'executa després que Minecraft es tanqui\r
\r
inst-settings-commands-vars-hint = Variables disponibles: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR $INST_JAVA\r
\r
inst-settings-notes-title = Notes de l'instància\r
\r
inst-settings-notes-desc = Notes personals, recordatoris del modpack o adreces del servidor per a aquesta instància.\r
\r
inst-settings-notes-placeholder = Escriu notes per a aquesta instància...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Optimitzar i deduplicar automàticament després de les instal·lacions\r
\r
cas-auto-deduplicate-desc = Efectua una deduplicació no bloquejant en segon pla de mods/, resourcepacks/ i shaderpacks/ a l'emmagatzematge global de CAS sempre que s'hagi habilitat l'enllaç sense còpia.\r
\r
security-partly-checked = Verificat parcialment\r
\r
security-modgrade-lookup = Cerça de Modgrade\r
\r
security-modgrade-lookup-title = Executa la comprovació de l'API de cerca de projectes Modgrade\r
\r
security-modgrade-looking-up = Mirant amunt...\r
\r
security-modgrade-lookup-done = Cerça de Modgrade completada ({ $count } articles comprovats).\r
\r
security-modgrade-lookup-failed = La cerca de Modgrade ha fallat.\r
\r
security-modgrade-view-page = Veure a Modgrade\r
`;export{e as default};
