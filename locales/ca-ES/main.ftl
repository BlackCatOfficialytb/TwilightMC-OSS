# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Cancel·lar

common-save = Desa

common-close = Tanca

common-open = Obert

common-reset = Restablir

common-restore = Restablix

common-delete = Suprimeix

common-clear = Clar

common-copy = Copia

common-rename = Canvia el nom

common-back = Enrere

common-next = Següent

common-add = Afegeix

common-retry = Tornar a provar

common-refresh = Actualitzar

common-loading = Cargant…

common-unknown = desconegut

common-none = Cap

common-on = en

common-off = apagat

common-active = Actiu

common-default = per defecte

common-custom = personalitzat

common-ok = D'acord

backend-unavailable = El backend de Tauri no està disponible en aquesta previsualització.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Avís

alert-cancel = Cancel·lar

alert-ok = D'acord

toast-dismiss = Feu clic per descartar

toast-region-label = Notificacions

toast-logs-copied = Registres copiats al porta-retalls.

toast-copy-failed = La còpia ha fallat: { $error}

toast-launch-failed = El llançament ha fallat: { $error}

toast-renamed = Renombrat com a { $name}.

toast-rename-failed = El canvi de nom ha fallat: { $error}

toast-exported-twpack = Exportat { $name } com a .twpack.

toast-export-failed = L'exportació ha fallat: { $error}

toast-shortcut-created = Caminet creat: { $path }

toast-shortcut-failed = El camí curt ha fallat: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Instances

nav-servers = Servidors i P2P

nav-downloads = Descàrregues

nav-settings = Configuració

nav-accounts = Comptes

nav-add-instance = Afegeix instància

nav-manage-accounts = Gestiona comptes

nav-manage-signin = gestionar i iniciar sessió

nav-expand-sidebar = Expandir la barra lateral

nav-collapse-sidebar = Tanca la barra lateral

nav-back-instances-title = Tornar a la biblioteca d'instàncies

mode-launcher = Lançador

mode-client = Client

status-ready = A punt

status-launching = Executant { $name }…

status-launching-server = Executant { $name } → { $server }…

status-launching-world = Executant { $name } → món "{ $world }"…

status-launch-failed = El llançament ha fracassat

status-modpack-installed = Modpack instal·lat.

status-instance-trash = Instance traslladada a la paperera.

status-instance-deleted = Instance eliminada.

status-moved-group = Mou { $name } a { $group}.

status-ungrouped = { $name } no està agrupat.

status-copied = Copiat { $name}.

status-copy-failed = La còpia ha fallat: { $error}

status-renamed = Renombrat { $name } a { $newName}.

status-exported = Exportat a { $path}.

status-packing = Com comprimir amb 7z…

status-shortcut-created = Cortatges creats: { $path}

status-instance-created = Instance { $name } creada.

status-twpack-imported = .twpack importat.

status-file-picker-unavailable = El selector de fitxers no està disponible en aquesta compilació.

status-java-saved = Configuració de Java desada.

status-folders-updated = Les carpetes s'han actualitzat.

status-staging-cleaned = Escenari net.

page-instances-title = Instances

page-instances-subtitle = La teva biblioteca — obre l'assistent o deixa caure un paquet.

page-servers-title = Servidors i P2P

page-servers-subtitle = Crea i executa servidors locals amb el túnel Minekube Connect.

page-downloads-title = Descàrregues

page-downloads-subtitle = Les descàrregues directes arribaran en una fita posterior.

header-back-instances = Tornar a instàncies

action-add-instance = Afegeix instància

action-instance-folder = carpeta d'instància

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Configuració

filter-instances = Filtre d'instàncies…

console-title = Caixó de la consola (Registres en temps real)

console-running = corren

console-clear = Clar

console-copy = Copia

console-kill = Mata

console-hide = Amagar

console-collapse = Tanca la consola

console-expand = Expandir consola

console-collapse-short = Col·lapse

console-kill-title = Mata el procés del joc

console-empty = La sortida del joc apareix aquí un cop el llances.

console-kill-requested = Assassinat sol·licitat

console-exit-code = El llançador va descobrir que el procés s'havia acabat amb el codi de sortida { $code } o 0x{ $hex}.

## Instance grid and card

grid-aria = Instances

grid-no-match = Cap instància no coincideix amb "{ $query}".

grid-empty-title = Encara no hi ha cap instància

grid-empty-body = Crea'n un a partir d'una llista de versions, o deixa caure un .mrpack / .twpack al assistent.

grid-add = Afegeix instància

instance-never-played = Mai no he jugat

instance-menu = Menú

instance-play = Reprodueix

instance-edit = Edita instància

instance-open-folder = Obre la carpeta

instance-view-logs = Veure registres

instance-delete = Suprimeix

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, darrera partida el { $date }, total de partides { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } instal·lat

instance-name = Nom de l'instància

## Instance context panel

ctx-aria = Detalls de l'instància seleccionada

ctx-close-title = Tanca el panell (Esc)

ctx-close-aria = Selecció clara i tanca el panell d'instància

ctx-change-icon-title = Canvia la icona de l'instància

ctx-change-icon-aria = Canvia la icona d'aquesta instància

ctx-rename-title = Renombrar instància

ctx-rename-aria = Renombrar instància

ctx-group = Grup

ctx-launch-title = Llançament { $name}

ctx-launch-running = Un joc ja s'està executant

ctx-kill-title = Atura el joc de curses

ctx-change-group-title = Mou aquesta instància a un altre grup

ctx-group-none = Cap grup

ctx-new-group = Nou grup…

ctx-add-group = Afegeix

ctx-folder-title = Obre la carpeta de l'instància

ctx-folder-unknown = Emmagatzematge desconegut

ctx-export-zip-title = Exporta aquesta instància com a .zip

ctx-export-twpack-title = Exporta aquesta instància com un .twpack comprimit (7z)

ctx-copy-title = Clona aquesta instància

ctx-shortcut-title = Crea un atzucac de sobretaula que iniciï aquesta instància

action-launch = Llançament

action-kill = Mata

action-edit = Edita

action-change-group = Canviar grup

action-folder = Cartera

action-export = Exportar

action-export-twpack = Exporta .twpack

action-copy = Copia

action-delete = Suprimeix

action-shortcut = Crea un accés directe

action-rename = Canvia el nom

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [un] { $hours } hora
       *[altre] { $hours } hores
    }

duration-minutes =
    { $minutes ->
        [un] { $minutes } minut
       *[altre] { $minutes } minuts
    }

duration-seconds =
    { $seconds ->
        [un] { $seconds } segon
       *[altre] { $seconds } segons
    }

## Client mode

client-no-account = Cap compte seleccionat

client-no-account-body = Tria o crea un compte per veure el teu personatge aquí.

client-open-accounts = Obre el gestor de comptes

client-skin-title = Canvia la imatge PNG de la pell

client-cape-title = Canvia el PNG de la capa

client-reset-title = Tornar a l'aspecte predeterminat

client-skin = Pell…

client-cape = Capa…

client-reset = Restablir

client-quick-launch = Inici ràpid

client-no-instances = Encara no hi ha cap instància

client-console-title = Obre el calaix de la consola

client-console = Consola

client-launch = LLANÇA EL JOC

client-game-running = GAME RUNNING…

client-no-instance = No s'ha seleccionat cap instància

client-my-servers = Els meus servidors

client-servers-note = Només tu decideixes què viu aquí.

client-join = Uneix-te

client-join-title = Uneix { $address } amb { $instance}

client-remove-pin = Elimina dels meus servidors

client-no-pins = Encara no hi ha cap servidor fixat — afegeix-ne un a continuació.

client-pin-name = Nom

client-pin-address = amfitrió.o.ip[:port]

client-pin = Fixar

client-pin-invalid = L'adreça ha de ser un nom d'amfitrió (opcionalment amfitrió:port).

accounts-overview = Visió general

accounts-add = Afegeix compte

accounts-saved = Comptes salvats

accounts-sections-aria = Seccions de comptes

accounts-overview-title = Visió general del compte

accounts-overview-desc = Els llançaments de personatges fan ús de l'equipament, incloent-hi la capa exterior de barret i jaqueta.

accounts-preview-title = Previsualització { $name }

accounts-active-badge = Actiu

accounts-uuid = UUID del perfil

accounts-skin-source = Font de la pell

accounts-cape = Capa

accounts-renewable = Fitxa renovable

accounts-skin-default = per defecte (Steve/Alex)

accounts-skin-custom = pèl personalitzat

accounts-cape-custom = capa personalitzada

accounts-none = Cap

accounts-token-yes = sí — actualització silenciosa disponible

accounts-token-no = no

accounts-empty-title = Encara no hi ha cap compte

accounts-empty-body = Afegeix un perfil sense connexió, inicia la sessió amb Ely.by o Microsoft, o apunta a qualsevol servidor Yggdrasil personalitzat — tot es troba a la secció Afegeix compte.

accounts-add-one = Afegeix un compte

accounts-add-title = Afegeix compte

accounts-add-desc = Perfils fora de línia, Ely.by (codi del navegador o del dispositiu), Microsoft i servidors personalitzats de Yggdrasil.

accounts-saved-title = Comptes guardats

accounts-saved-desc = Estableix el perfil actiu, renova els tokens silenciosament, edita les skins — o elimina comptes.

account-type-offline = Fora de línia

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Pell i capa

account-refresh-title = Renova silenciosament el token d'aquest compte

account-refreshing = … refrescant

account-refresh = Token de renovació

account-set-active = Activa

account-remove = Eliminar

accounts-remove-confirm-title = Eliminar { $name}?

accounts-remove-confirm = Aquest compte i les seves dades de la pell desades s'eliminaran del llançador. Pots afegir-lo de nou més tard.

accounts-removed = Compte eliminat

account-no-accounts = Encara no hi ha cap compte — afegeix-ne un més amunt.

account-skin-label = Pell:

account-cape-label = Capa:

account-editor-save = Desa

account-editor-clear = Clar

choose-skin = Tria una imatge PNG

choose-cape = Tria un PNG de capa

filter-png-textures = Textures PNG

## Sign in

signin-tab-offline = Fora de línia

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Personalitzat

signin-offline-placeholder = Nom d'usuari fora de línia (3-16 lletres, xifres, _)

signin-offline-uuid = Previsualització de UUID v3 per a JVM:

signin-offline-note = Sense contrasenya, sense validació — el joc s'executa amb aquest nom d'usuari i un UUID determinístic fora de línia.

signin-add = Afegeix

signin-ms = Inicia la sessió amb Microsoft

signin-ms-note = Un codi de dispositiu obre l'inici de sessió a microsoft.com/link — cap contrasenya entra mai al llançador.

signin-requesting = Sol·licitant un codi de dispositiu…

signin-enter-code = Introdueix aquest codi a

signin-device-code = Codi del dispositiu

signin-copied = Copiat

signin-copy-code = Copiar codi

signin-restart = Reinicia

signin-waiting = Esperant que acabis de signar a…

signin-signed-in = Iniciat la sessió - compte desat.

signin-ely-done = Iniciat la sessió - el compte d'Ely.by està desat i actiu.

signin-another = Inicia la sessió amb un altre compte

signin-ely-title = Inicia la sessió amb Ely.by

signin-ely-browser = Inicia la sessió amb el navegador (recomanat)

signin-ely-waiting = Esperant el navegador…

signin-ely-browser-note = Obre account.ely.by al vostre navegador i hi torna automàticament — la contrasenya mai no entra al llançador.

signin-ely-device = Utilitza un codi de dispositiu en lloc d'això.

signin-ely-open = Obre la pàgina

signin-ely-classic = Inici de sessió clàssic (de fallback) — nom d'usuari i contrasenya

signin-ely-classic-note = La teva pell, capa i UUID provenen directament d'Ely.by. Els llançaments injecten l'agent verificat amb SHA-256 d'authlib-injector destinat a authserver.ely.by — sense cap URL per configurar.

signin-username-email = Ely.by nom d'usuari o adreça de correu electrònic

signin-password = Contrasenya

signin-signing-in = Iniciant sessió a…

signin-sign-in = Inicia la sessió

signin-custom-url = URL del servidor (authlib-injector)

signin-custom-username = Nom d'usuari (3-16 lletres, xifres, _)

signin-skin-png = PNG de la pell:

signin-cape-png = Capa PNG:

signin-add-custom = Afegeix un compte personalitzat

signin-custom-note = El llançador descarrega automàticament l'agent verificat SHA-256 d'injector authlib a <shared>/libraries/ en el pròxim llançament d'aquest compte.

## Settings

settings-sections-aria = Seccions de configuració

settings-back-title = Tornar a la biblioteca d'instàncies

settings-appearance = Aparença

settings-java = Java i memòria

settings-horizon = Motor Horizon

settings-storage = Carpetes

settings-api = Serveis

settings-accessibility = Accessibilitat

settings-about = Sobre i actualitzacions

settings-accounts-title = Obre la pàgina de comptes dedicada

settings-appearance-title = Aparença

settings-appearance-desc = Mode de tema i l'accent que recoloreix tot el llançador.

settings-theme = Tema

settings-theme-ground-title = { $name }:{ $ground}

settings-dark-ground = Sòl fosc

settings-light-ground = Terreny lleuger

settings-accent = Color d'accent

settings-icon-pack = Paquet d'icones

settings-icon-pack-desc = El conjunt de glifos utilitzat a tot el llançador. Fluent (Auto) segueix el tema.

pack-hint-fluent-auto = Freesm Fluent · segueix el tema

pack-hint-fluent = Freesm Fluent · tinta lleugera

pack-hint-fluent_dark = Freesm Fluent · tinta blanca

pack-hint-breeze_dark = Prism · KDE Breeze fosc

pack-hint-breeze_light = Prism · KDE Breeze light

pack-hint-pe_colored = Prisma · PE a tot color

pack-hint-twemoji = Glics d'emoji · l'aspecte clàssic

theme-preset-twilight-dark = Crepuscle fosc

theme-preset-twilight-light = Llum crepuscular

theme-preset-catppuccin-latte = Gatpuccín latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catpuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Moca

theme-preset-nord = Nord

theme-preset-tokyo-night = Nit de Tòquio

theme-preset-gruvbox-dark = Gruvbox Fosc

theme-preset-gruvbox-light = Gruvbox Lleuger

theme-preset-high-contrast = Alto contrast

icon-pack-fluent-auto = Fluïent (Automàtic)

icon-pack-fluent = Llum fluida

icon-pack-fluent_dark = Fluïd fosc

icon-pack-breeze_dark = Brisa fosca

icon-pack-breeze_light = Vent lleu

icon-pack-pe_colored = Prism PE de color

icon-pack-twemoji = Twemoji

settings-custom-theme = Crea un tema personalitzat

settings-custom-theme-desc = Construeix la teva pròpia paleta; viu en aquest navegador i s'uneix a la quadrícula de dalt.

settings-theme-name = Nom del tema

settings-ground-type = Tipus de sòl

settings-dark = Fosc

settings-light = Llum

settings-token-bg1 = Lona

settings-token-bg2 = Superfície

settings-token-bg3 = Subtil

settings-token-border1 = Frontera

settings-token-fg1 = Text

settings-token-fg2 = Text atenuat

settings-token-accent1 = accent

settings-token-accent2 = accent d'estrella

settings-token-color-label = { $label } color

settings-token-hex-label = { $label } hex

settings-clone-theme = Clona el tema actiu

settings-save-theme = Desa el tema

settings-import-export = Importació / exportació

settings-theme-json = Pega aquí el JSON del tema exportat

settings-export-draft = Borrador d'exportació

settings-import-json = Importar des de JSON

settings-clone-title = Copieu els colors del tema actiu al constructor.

settings-export-title = Escriu l'esborrany del constructor al camp

settings-import-title = Desa el JSON al camp com a tema personalitzat i l'aplica

settings-custom-loaded = S'han carregat els tokens del tema actiu — ajusta i desa.

settings-theme-saved = Desa "{ $name }".

settings-theme-deleted = Tema eliminat.

settings-theme-exported = JSON del tema escrit a continuació — copia'l per compartir.

settings-theme-expected = S'esperava un objecte temàtic.

settings-theme-imported = Importat "{ $name}".

settings-theme-import-failed = L'importació ha fallat: { $error}

settings-delete-theme = Suprimeix { $name}

settings-language = Llengua

settings-language-desc = Tria l'idioma del llançador. Els canvis s'apliquen immediatament.

language-en-US = Anglès (EUA)

language-vi-VN = Vietnamita (En procés)

settings-language-translations-title = Ajuda a traduir TwilightMC

settings-language-fluent-desc = Totes les cadenes són fitxers Project Fluent .ftl a locals/<lang>/main.ftl. Les traduccions es gestionen per la comunitat a Crowdin — els idiomes que falten recorren a l'anglès.

settings-crowdin = Tradueix a Crowdin

settings-java-title = Java i memòria

settings-java-desc = Quin JVM executa el joc i quanta memòria obté.

settings-java-runtime = Entorn d'execució de Java

settings-java-auto = Descobriment automàtic (recomanat)

settings-java-option = Java { $major } — { $home }

settings-java-custom-option = Personalitzat — { $path}

settings-java-probing = Explorant les arrels del sistema…

settings-java-none = No s'han detectat cap temps d'execució.

settings-java-rescan = Torna a escanejar els JRE

settings-java-browse = Navega / Afegeix… Java personalitzat

settings-java-checking = Comprovant…

settings-java-apply = Aplica

settings-java-active = Durada activa:

settings-java-auto-lower = autodescobriment

settings-java-not-applied = (la selecció encara no s'ha aplicat)

settings-java-added = S'ha afegit Java { $major } ({ $version})

settings-java-applied = Aplicat. Els llançaments utilitzaran aquest entorn d'execució.

settings-java-reverted = S'ha tornat a la detecció automàtica.

settings-java-active-badge = actiu

settings-memory-title = Assignació de memòria

settings-memory-hint = 0 = llançador per defecte. Recomanat: 2048–4096.

settings-save-java = Desa la configuració de Java

settings-gc-preset = Preajust de recol·lector d'escombraries

settings-gc-default = Predeterminat (predeterminat de la JVM)

settings-gc-auto = Automàtic (intel·ligent)

settings-gc-zgc = Generational ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = G1GC d'Aikar

settings-gc-custom = Personalitzat

settings-gc-extra = Arguments JVM addicionals

settings-gc-preview = Previsualització en directe de les opcions de la JVM

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Seleccioneu un executable de Java

filter-java = Java

settings-horizon-title = Motor Horizon

settings-horizon-desc = El motor nadiu de Rust. Les instàncies creades amb el carregador Horizon executen mons vanilla sense JVM; el llançador descarrega i verifica els actius de Mojang a l'emmagatzematge compartit abans de cada llançament. El binari mai s'inclou — apunta el llançador a la teva pròpia compilació.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Binaris horitzó

settings-horizon-placeholder = C:\Horizon\horizon.exe (buid = no configurat)

settings-horizon-browse = Navega per…

settings-horizon-save = Desa

settings-horizon-configured = Configurat

settings-horizon-not-configured = No configurat

settings-horizon-missing = (arxiu no trobat)

settings-horizon-saved = Desa. Les instàncies d'Horizon s'iniciaran amb aquest binari.

settings-horizon-cleared = Aprovat. Les instàncies Horizon no es poden iniciar fins que no s'estableixi un binari.

settings-horizon-contract = Contracte de llançament:

settings-horizon-contract-note = L'output de Horizon s'aboça al calaix de la consola; aturar el motor utilitza el mateix procés de matança de l'arbre de processos que les instàncies de Java.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Detectat instal·lat

settings-horizon-detected = Versions detectades

settings-horizon-none-detected = No s'ha trobat cap compilació local.

settings-horizon-use = Ús

settings-horizon-releases = Llançaments disponibles

settings-horizon-latest = Última estaca

settings-horizon-install = Instal·lar la versió

settings-horizon-installed = S'ha instal·lat { $tag }. Ara és el binari actiu de Horizon.

settings-horizon-no-platform = No existeix cap compilació publicada per a aquesta plataforma.

dev-mode-unlocked = Mode de desenvolupador desbloquejat.

settings-dev-title = Desenvolupador

settings-dev-desc = Eines avançades de diagnòstic i depuració per a desenvolupadors de llançadors i mods. Els canvis aquí afecten cada execució de la JVM.

settings-dev-hint = Versió de TwilightMC

settings-dev-mode = Mode de desenvolupador

settings-dev-mode-desc = Mostra les eines de desenvolupador i activa la drecera de l'inspector de WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Obre les eines de desenvolupament de WebView

settings-dev-debugging = Modificació i depuració

settings-dev-jdwp = Depurador JDWP (arrencades de la JVM)

settings-dev-jdwp-port = Port JDWP

settings-dev-mixin = Mescla de depuració d'exportació i registre detallat

settings-dev-filesystem = Diagnòstics del sistema de fitxers i CAS

settings-dev-symlinks = Enllaços simbòlics no privilegiats

settings-dev-symlinks-na = No aplicable en aquesta plataforma

settings-dev-cas-root = CAS blob arrel

settings-dev-link-strategy = Estratègia d'enllaços

settings-dev-refresh = Refrescar diagnòstics

settings-dev-storage = Emmagatzematge i preparació

settings-dev-inspect-config = Inspecciona twilight_config.json

settings-dev-config-title = Configuració de llançador en brut

settings-dev-close = Tanca

dev-actions-title = Accions del desenvolupador

dev-copy-command = Copia el comandament d'inici Raw

dev-copy-id = Copia l'ID d'instància / el slug

dev-copy-path = Copiar el camí d'emmagatzematge

dev-copied-command = Comandament d'arrencada en brut copiat.

dev-copied-id = ID de l'instància copiada.

dev-copied-path = El camí d'emmagatzematge s'ha copiat.

settings-choose-horizon = Seleccioneu el binari del motor Horizon

filter-executable = Executable

settings-folders-title = Carpetes

settings-folders-desc = On viuen les instàncies, les biblioteques, els mods i les descàrregues. Les entrades en blanc mantenen el valor per defecte dins de la carpeta de dades de l'aplicació.

cas-title = Enllaços globals CAS i de còpia zero

cas-desc = Un emmagatzematge compartit adreçat per contingut (estil uv) deduplica els mod jars a través de les instàncies mentre el launch continua funcionant — els mods s'enllacen des del CAS en lloc de duplicar-se.

cas-enable = Utilitza enllaços durs/enllaços simbòlics/juncions de CAS

cas-stats-blobs = Blobs de CAS: { $count}

cas-stats-size = Mida CAS: { $size}

cas-refresh = Actualitzar

cas-optimize = Optimitzar i deduplicar instàncies

cas-done-deduplicate = Fitxer(s) optimitzat(s) { $files } — recuperat { $size}.

cas-gc = Netejar la memòria cau no utilitzada (GC)

cas-done-gc = Eliminat { $count } blobs CAS no utilitzats ({ $size } recuperat).

settings-app-data = Cartera de dades de l'aplicació

settings-open-app-data = Obre la carpeta de dades de l'aplicació a l'explorador de fitxers.

settings-folder-default = (per defecte)

settings-folder-custom = (personalitzat)

settings-folder-reset-title = Tornar al subdirectori per defecte d'aplicacions de dades

settings-folder-pick = Tria una carpeta

settings-folder-open = Obre aquesta carpeta a l'explorador de fitxers

settings-staging = Estat: { $path}

settings-purge = Escenari de purgament

settings-purge-title = Purga l'àrea de preparació

settings-purge-running = No disponible mentre s'està executant un joc

settings-folder-instances = Instances

settings-folder-instances-hint = Biblioteca d'instàncies; adopta una botiga existent de Prism o FreesmLauncher quan n'hi hagi una.

settings-folder-shared = Biblioteques i actius compartits

settings-folder-shared-hint = Les presentacions de llançament de la biblioteca d'artefactes s'inspiren en

settings-folder-versions = Versions

settings-folder-versions-hint = Metadades de la versió i jars

settings-folder-mods = Moderadors

settings-folder-mods-hint = Cartera de modificacions central / memòria cau

settings-folder-icons = Icones

settings-folder-icons-hint = Icones d'instància personalitzades

settings-folder-java = Entorns d'execució de Java

settings-folder-java-hint = Java descarregat automàticament

settings-folder-skins = Pells

settings-folder-skins-hint = Botiga local de pellers i capes gratuïtes

settings-folder-downloads = Descàrregues

settings-folder-downloads-hint = Descàrregues i entorn de proves temporal

settings-folder-servers = Servidors

settings-folder-servers-hint = Gestor de servidors root (una carpeta per servidor)

settings-api-title = Serveis

settings-api-desc = Claus opcionals per a API de tercers. El llançador funciona completament sense elles: tots els fluxos per defecte són sense claus.

settings-cf-key = Clau de l'API de CurseForge

settings-cf-configured = (configurat)

settings-cf-not-set = (no establert)

settings-cf-desc = Opcional: obtén la teva pròpia clau a CurseForge per a Studios, o bé aconsegueix-ne una a través de Freesm Launcher si ho prefereixes. S'utilitza pel navegador de mods de CurseForge dins de l'aplicació i per descarregar automàticament mods dels paquets importats de CurseForge; s'emmagatzema localment i mai no s'inclou.

settings-cf-enabled = Activa la integració de CurseForge

settings-cf-enabled-hint = Desactiva totes les crides a l'API de CurseForge. Les importacions sense clau i les descàrregues de Modrinth continuen funcionant.

settings-cf-get-key = Obtén la teva clau de l'API de CurseForge a console.curseforge.com

settings-cf-placeholder-saved = •••••••••••• (desat — enganxa una nova clau per substituir)

settings-cf-placeholder = Pega la teva clau de l'API de CurseForge

settings-cf-save-title = Desa la clau de l'API de CurseForge (un espai en blanc la neteja)

settings-cf-saved = Desat. Els paquets importats de CurseForge resoldran les seves descàrregues de mods.

settings-cf-cleared = Aprovat. El flux de clau zero (modificacions del nucli Modrinth + importació manual) es manté actiu.

settings-a11y-title = Accessibilitat

settings-a11y-desc = Perfiles d'assistència que adapten suggeriments, instal·lacions i la configuració prèvia d'arrencada per a usuaris de lectors d' pantalla i de subtítols.

settings-blind-title = Modi cec

settings-blind-desc = Lector d' pantalla i navegació per àudio. Suggereix mods d'accés i d'àudio espacialitzat per a Minecraft a Fabric; es recomana fermament Fabric en lloc de Vanilla o Horizon.

settings-blind-aria = Modo cec (lector d' pantalla i navegació per àudio): suggereix Minecraft Access on Fabric i recomana Fabric en lloc de Vanilla o Horizon

settings-blind-toggle = Canvia el mode d'escriptor

settings-deaf-title = Mode sord

settings-deaf-desc = Subtítols tancats i indicadors visuals de so. Força showSubtitles:true en options.txt abans de cada execució i suggereix modificacions visuals i sonores del Fabric.

settings-deaf-aria = Mode sord (subtítols tancats i indicadors visuals de so): obliga a establir showSubtitles a true en el fitxer options.txt abans de l'execució i suggereix modificacions visuals i sonores del Fabric.

settings-deaf-toggle = Activa el mode per a persones sordes

settings-a11y-status = El mode cec és { $blind }. El mode sord és { $deaf}.

settings-about-title = Sobre i actualitzacions

settings-about-desc = Informació de la construcció i enllaços del projecte.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = Repositori de GitHub

settings-releases = Alliberaments (versions estables)

settings-report = Notifica un problema

settings-kofi = Suport a Ko-fi

settings-about-footer = Un llançador de Minecraft de codi obert. Avui amb Vanilla, Fabric i Quilt; més carregadors arribaran en futures versions.

## Edit instance

edit-sections-aria = Seccions d'instància

edit-back = Tornar a l'inici

edit-components = Components de la versió

edit-mods = Moderadors

edit-screenshots = Captures de pantalla

edit-logs = Registres

edit-settings = Configuració

edit-components-title = Components de la versió

edit-components-desc = La pila de versions amb la qual s'inicia aquesta instància.

edit-components-mc = Minecraft { $version}

edit-components-loader = Cargador: { $loader}

edit-components-last = Últimament jugat: { $date}

edit-components-never = mai

edit-components-future = El canvi de component de versió (actualització/retrogradació amb progressió) s'inclourà en una fita posterior.

edit-mods-desc = Cada .jar a la carpeta de mods d'aquesta instància; en alternar-lo, se'n canvia el nom in situ.

edit-mods-installed = Instal·lat ({ $count})

edit-filter-mods = Filtre d'instal·lacions…

edit-get-more-mods-title = Navega i instal·la mods directament des de Modrinth

edit-get-more-mods = Aconsegueix més mods

edit-enable = Activar

edit-disable = Desactivar

edit-delete-mod = Suprimeix { $name}

edit-mods-loading = Cargant mods…

edit-mods-empty = No s'ha instal·lat cap mod — utilitza "Afegeix mod" per triar fitxers .jar o "Obtén més mods".

edit-add-mod = Afegeix mòd

edit-open-mods = Obre la carpeta de mods

edit-open-mods-title = Obre la carpeta de mods de l'instància

edit-worlds = Móns

edit-worlds-title = Móns

edit-worlds-desc = Móns per a un sol jugador a Minecraft/salvaguardes. Les còpies de seguretat són arxius zip a la carpeta Instance Backups.

worlds-installed = Móns ({ $count})

worlds-launch = Reprodueix

worlds-launch-title = Lança el joc directament a { $name}

worlds-backup = Còpia de seguretat

worlds-backup-title = Zips { $name } a la carpeta de còpies de seguretat

worlds-backup-done = Arxiu de { $name } → { $path}

worlds-loading = Cargant mons…

worlds-empty = Encara no hi ha cap món — crea'n un al joc i apareixerà aquí.

worlds-backups = Copies de seguretat ({ $count})

worlds-backups-empty = Encara no hi ha cap còpia de seguretat — utilitza Backup per comprimir un món en un fitxer zip.

worlds-open-backups = Obre la carpeta de còpies de seguretat

worlds-open-backups-title = Obre la carpeta de còpies de seguretat de l'instància

worlds-restore-title = Restura el món dins de { $name } a la carpeta de salvaments.

worlds-restore-confirm-title = Restablim aquest backup?

worlds-restore-confirm = Restablir el món dins de { $name } substitueix la carpeta de món actual amb el mateix nom. El joc no ha d'estar en execució.

worlds-restore-done = Restablia el món des de { $name}.

edit-resourcepacks = Paquets de recursos

edit-resourcepacks-title = Paquets de recursos

edit-resourcepacks-desc = Arxiva els paquets a minecraft/resourcepacks, el més nou primer.

edit-shaderpacks = Paquets de shaders

edit-shaderpacks-title = Paquets de shaders

edit-shaderpacks-desc = Arxius de shaders a minecraft/shaderpacks, els més nous primer.

packs-installed = Instal·lat ({ $count})

packs-loading = Càrrega de paquets…

packs-empty = Encara no hi ha cap paquet — descarrega'n un de Modrinth o importa un fitxer .zip.

packs-browse-packs = Explora paquets de recursos a Modrinth

packs-browse-shaders = Explora paquets de shaders a Modrinth

packs-browse-title = Cerca a Modrinth paquets compatibles amb aquesta compilació

packs-add = Importar .zip…

packs-add-title = Seleccioneu els arxius de pack per importar

packs-open-packs = Obre la carpeta de paquets de recursos

packs-open-packs-title = Obre la carpeta de paquets de recursos

packs-open-shaders = Obre la carpeta de paquets de shaders

packs-open-shaders-title = Obre la carpeta de paquets de shaders

packs-download = Descarrega

packs-download-title = Descarrega el paquet seleccionat a la carpeta de paquets.

packs-downloaded = Descarregat { $name}.

packs-delete-confirm-title = Eliminar aquest paquet?

packs-delete-confirm = Elimina { $name } de la carpeta de paquets per sempre.

packs-fonts-confirm-title = El paquet de recursos conté fonts

packs-fonts-confirm =
    { $name } conté { $count } { $count ->
        [un] fitxer de font
       *[altres] fitxers de font
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 i versions posteriors pot executar codi des d'un font .ttf maliciós en un paquet de recursos (Minecraft2Shell). Només importa paquets de confiança.

packs-fonts-confirm-action = Importar de totes maneres

packs-fonts-cancelled = Import cancel·lat: { $name } conté fonts i no s'ha copiat.

screenshots-copy-image = Copiar imatge

screenshots-copy-path = Copiar camí

screenshots-copied-image = Imatge copiada al porta-retalls.

screenshots-copied-path = El camí s'ha copiat al porta-retalls.

screenshots-open-folder = Obre la carpeta

screenshots-copy-image-error = La captura de pantalla encara no s'ha carregat.

screenshots-preview-unavailable = Previsualització no disponible

logs-copy-log = Còpia del registre

logs-copied-log = El registre s'ha copiat al porta-retalls.

logs-empty-content = (arxiu de registre buit)

logs-select-hint = Seleccioneu un registre o un informe d'error per veure'n el contingut.

screenshots-delete-confirm-title = Eliminar aquesta captura de pantalla?

screenshots-delete-confirm = Elimina { $name } de la carpeta de captures de pantalla per sempre.

screenshots-deleted = Captura de pantalla eliminada.

edit-screenshots-title = Captures de pantalla

edit-screenshots-desc = Cada PNG de Minecraft/captures de pantalla, els més nous primer.

edit-screenshots-loading = Cargant captures de pantalla…

edit-screenshots-empty = Encara no hi ha captures de pantalla — premeu F2 dins del joc per fer-ne una.

edit-open-screenshots = Obre la carpeta de captures de pantalla

edit-open-screenshots-title = Obre la carpeta de captures de pantalla

edit-logs-title = Registres

edit-logs-desc = Fitxers de registre a minecraft/logs, els més nous primer. La sortida en directe del joc es renderitza al calaix de la consola.

edit-logs-loading = Cargant registres…

edit-logs-empty = Encara no hi ha fitxers de registre — els registres apareixen després del primer llançament.

edit-open-log-title = Obre aquest fitxer de registre

edit-open-console = Obre la consola

edit-open-logs = Obre la carpeta de registres

edit-open-logs-title = Obre la carpeta de registres

edit-open-crash-reports = Informes d'accidents

edit-open-crash-reports-title = Obre la carpeta dels informes d'errors

edit-settings-title = Configuració de l'instància

edit-settings-desc = Disposició en disc d'aquesta instància.

edit-name = Nom de l'instància

edit-name-desc = El nom que es mostra a la graella i al panell de context; l'ID de la carpeta es manté.

edit-game-folder = Cartera de jocs: { $path}

edit-mods-folder = carpeta mods: { $path}

edit-icon-title = Icona d'instància

edit-icon-desc = Tria una icona de llançador agrupada, un Twemoji o una imatge personalitzada.

edit-change-icon = Canvia l'icóna…

edit-export-title = Exportar

edit-export-desc = Un .zip conserva tots els fitxers tal qual. Un .twpack és un paquet 7z de mods, configuracions, paquets de recursos i shaders — s'exclouen els registres, els informes de crasqueig i els fitxers natius.

edit-export-zip = Exporta .zip

edit-export-twpack = Exporta .twpack

edit-cleanroom-title = Avís (Usuaris avançats)

edit-cleanroom-body = CleanroomMC funciona amb la versió 1.12.2 en Java modern (21+). No l'utilitzeu si no enteneu com funciona: és propens a bloquejos i només un subconjunt limitat de mods de Forge el suporten.

edit-future = El canvi de nom, la commutació de carregadors i les sobreescriptures de Java per instància s'incorporaran en una fita posterior; utilitzeu el panell de context per a grups i còpies.

edit-assist-missing =
    { $mods } { $count ->
        [one] és
       *[other] són
    } encara no estan instal·lats — recomanats per al teu perfil d'accessibilitat. Les dependències requerides (p. ex. Fabric API) s'instal·len automàticament.

edit-assist-install = Instal·la els mods d'accessibilitat recomanats

edit-assist-installing = Instal·lació d…

edit-assist-installed = Mods d'accessibilitat instal·lats.

## New instance wizard

wizard-type-releases = Publicacions

wizard-type-snapshots = Retalls

wizard-type-betas = Betas

wizard-type-alphas = Alfas

wizard-type-experiments = Experiments

wizard-loader-none = Cap

wizard-choose-icon = Tria una icona d'instància

wizard-change = Canvi

wizard-icon = Icona

wizard-instance-name-version = Nom de l'instància ({ $version})

wizard-instance-name = Nom de l'instància

wizard-group = Grup

wizard-no-group = Cap grup

wizard-loading-versions = Cargant la llista de versions…

wizard-retry = Tornar a provar

wizard-type-release = Alliberament

wizard-type-snapshot = Imatge instantània

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Experiment

wizard-version = Versió

wizard-released = Publicat

wizard-type = Tipus

wizard-latest = últim

wizard-no-versions = Cap versió no coincideix amb aquest filtre.

wizard-search = Cerca versions…

wizard-shown = { $count } mostrat

wizard-types = Tipus

wizard-mod-loader = Cargador de mods

wizard-unsupported = Aquest carregador de mods encara no està suportat.

wizard-no-loader = No s'ha seleccionat cap carregador de mods.

wizard-horizon-note = Motor Rust nadiu: llança mons vanilla sense Java, utilitzant l'asset store verificat. Configura la ruta binària de Horizon a Configuració > Motor Horizon abans del primer llançament.

wizard-cleanroom-title = Avís (Usuaris avançats)

wizard-cleanroom-body = CleanroomMC funciona amb la versió 1.12.2 en Java modern (21+). No l'utilitzeu si no enteneu com funciona: és propens a bloquejos i només un subconjunt limitat de mods de Forge el suporten.

wizard-cleanroom-version = La sala neta només executa Minecraft 1.12.2 — selecciona aquesta versió per continuar.

wizard-legacy-warning = Legacy Fabric targets Minecraft { $version } and older; newer versions should use regular Fabric.

wizard-legacy-recommended = Minecraft { $version } antecedeix el Fabric modern — Legacy Fabric és el carregador recomanat per a ell.

wizard-blind-notice = Avís del mode a cegues: el Narrador integrat de Minecraft Vanilla no disposa de navegació 3D pel món ni d'inspecció de blocs. Recomanem fermament seleccionar Fabric o Quilt amb Minecraft Access.

wizard-a11y-mods = Mods d'accessibilitat

wizard-a11y-installed = Instal·lat just després que s'ha creat l'instància.

wizard-a11y-qfapi = Les dependències es resolen mitjançant QFAPI.

wizard-loader-version = Versió del carregador

wizard-loading-builds = Cargant les compilacions…

wizard-build-placeholder = versió (buida = l'última estable)

wizard-build-unavailable = Llista de construcció no disponible — introdueix una versió.

wizard-latest-stable = Última estaca

wizard-unstable = (inestable)

wizard-help = Ajuda

wizard-help-title = Obre el README del projecte

wizard-selected = Minecraft seleccionat { $version }

wizard-pick = Tria una versió per continuar

wizard-create-title = Crea l'instància

wizard-creating = Creant…

wizard-warning-icon = Instance creada, però no s'ha pogut aplicar la icona: { $error}

wizard-warning-group = Instance creada, però no s'ha pogut establir el grup: { $error}

wizard-warning-group-append = El grup no es va poder establir: { $error}

wizard-warning-mod = Instance creada, però { $mod } no s'ha pogut instal·lar: { $error }

wizard-warning-mod-append = { $mod } no es va poder instal·lar: { $error}

wizard-platforms-aria = Fonts d'instància

wizard-custom = Personalitzat

wizard-import = Importar

wizard-import-title = Importar un arxiu d'instància

wizard-import-filter = Arxius d'instàncies

wizard-import-note = Inspeccioneu un .zip de Prism/MultiMC o de CurseForge, o un .mrpack / .twpack, i després trieu el nom de l'instància i el grup.

wizard-import-url = Caminada o URL d'arxiu

wizard-import-inspect = Inspeccionar

wizard-import-inspecting = Inspecció d…

wizard-import-browse = Navega per…

wizard-import-source-required = Tria primer un arxiu o enganxa una URL.

wizard-import-preview-hint = Inspecciona un arxiu per previsualitzar-ne el format, la versió de Minecraft i el carregador de mods.

wizard-import-format-prism = Prism / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Modrinth

wizard-import-format-twpack = Paquet del crepuscle

wizard-import-loader-none = Vainilla

wizard-import-loader-fabric = Tela

wizard-import-loader-quilt = Cobrellit

wizard-import-loader-forge = Farga

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Teixit de llegat

wizard-import-loader-cleanroom = Sala blanca

wizard-import-loader-horizon = Horitzó

wizard-import-entries = Fitxers { $count}

wizard-import-overrides = { $count } sobreescriu

wizard-import-missing-title = Mods que requereixen una descàrrega manual

wizard-import-missing-hint = No s'ha configurat cap clau de l'API de CurseForge, o bé l'autor bloqueja les descàrregues de tercers. Obre cada projecte al teu navegador i col·loca els jars a la carpeta de mods de l'instància.

wizard-import-open-mod = Obre el projecte { $id}

wizard-import-required = requerit

wizard-import-success = Importat "{ $name}".

wizard-import-missing-status = { $count } Els mods encara necessiten una descàrrega manual.

wizard-import-finish = Acabat

wizard-import-install = Importar instància

wizard-import-installing = Important…

wizard-coming-soon = Pròximament

wizard-soon = Ben aviat

wizard-refresh = Actualitzar

wizard-refresh-versions-title = Recarregar la llista de versions de Minecraft

wizard-refresh-loaders-title = Recarregar les compilacions del carregador de mods

wizard-loader-none-label = Cap

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horitzó (Oxidació)

wizard-unsupported-short = No suportat

assist-minecraft-access-hint = Nucli: lector d' pantalla i navegació espacial 3D

assist-sound-physics-hint = Opcional: acústica espacial i ecos direccionals

assist-echosight-hint = Radar de so direccional i subtítols de prioritat

assist-subtitles-hint = Marcadors de subtítols direccionals dins del món

assist-visible-sound-hint = Destacats de so de blocs/entitats dins del món

assist-soundsight-hint = Anell de menaça visual i subtítols millorats

## Modrinth browser

modrinth-title = Navega i descarrega mods

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }

modrinth-categories = Categories

modrinth-sort = Ordenar

modrinth-sort-relevance = Relevància

modrinth-sort-downloads = Més descarregats

modrinth-sort-updated = Actualitzat recentment

modrinth-sort-newest = El més nou

modrinth-search = Cerca mods de Modrinth…

browser-search-modrinth-mod = Cerca mods de Modrinth…

browser-search-modrinth-resourcepack = Cerca paquets de recursos de Modrinth…

browser-search-modrinth-shader = Cerca shaders Modrinth…

browser-search-curseforge-mod = Cerca mods de CurseForge…

browser-search-curseforge-resourcepack = Cerca paquets de recursos de CurseForge…

browser-search-curseforge-shader = Cerca shaders a CurseForge…

modrinth-searching = Cercant Modrinth…

modrinth-type-to-search = Tipus per cercar.

modrinth-no-results = No mods for MC { $version }{ $loader } match “{ $query }”.

modrinth-installed = instal·lat

modrinth-queued = en cua

modrinth-by = per { $author } · { $downloads } descàrregues

modrinth-by-author = per { $author}

modrinth-download-count = { $downloads } descàrregues

modrinth-unknown-author = desconegut

modrinth-select = Seleccioneu un mòd per inspeccionar-lo.

modrinth-version = Versió

modrinth-loading-versions = Cargant versions…

modrinth-latest = Últims ({ $version})

modrinth-latest-compatible = Últim compatible

modrinth-no-mods = No s'han seleccionat cap mod

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } seleccionat

modrinth-clear = Clar

modrinth-review = Revisar i confirmar…

modrinth-review-title = Instaura cada mod a la cua, juntament amb les seves dependències requerides, per a confirmació.

modrinth-filters = Filtres

modrinth-selected-version = Versió seleccionada

modrinth-select-for-download = Selecciona per a descarregar

modrinth-remove-from-queue = Tret de la cua

curseforge-key-required = La cerca de CurseForge necessita la teva clau d'API personal.

curseforge-key-hint = Afegiu-ho a Configuració → Claus de l'API, o instal·leu mods manualment: descarregueu el fitxer .jar al vostre navegador i, a continuació, feu servir "Add" a la pestanya Mods.

curseforge-install = Instal·lar

curseforge-installed = Instal·lat { $name}.

curseforge-imported = He importat { $name } a la carpeta mods.

curseforge-blocked = Descarrega bloquejada

curseforge-fallback-title = Es requereix la descàrrega manual

curseforge-fallback-desc = { $name } està bloquejat per a distribució directa, de manera que el llançador no el pot descarregar. Obre'l al teu navegador per descarregar-lo i després importa el .jar descarregat.

curseforge-open-browser = Obre al navegador

curseforge-import-jar = Importar descarregat .jar…

modrinth-category-optimization = Optimització

modrinth-category-utility = Utilitat

modrinth-category-library = Biblioteca

modrinth-category-worldgen = Generació del món

modrinth-category-accessibility = Accessibilitat

modrinth-category-technology = Tecnologia

modrinth-category-adventure = Aventura

modrinth-category-decoration = Decoració

modrinth-category-mobs = Mobs

modrinth-category-equipment = Equipament

modrinth-category-food = Menjar

modrinth-category-storage = Emmagatzematge

modrinth-category-transportation = Transport

modrinth-category-game-mechanics = Mecàniques de joc

## Mod download review

review-title = Confirma la descàrrega

review-desc = Estàs a punt de descarregar els mods següents — només es descarregaran les files amb una marca.

review-resolving = Resoldre mòduls i les seves dependències…

review-mod = Moderador

review-version = Versió

review-file = Fitxer

review-source = Font

review-size = Mida

review-required-by = requisit de { $mods}

review-already-installed = ja instal·lat

review-selection = la teva selecció

review-advisory = Omitit: { $note }

review-empty = La cua està buida.

review-downloading =
    Downloading { $count } { $count ->
        [one] file
       *[other] files
    }…

review-will-download = { $selected } de { $total } files es descarregaran

review-back = Enrere

review-confirm = Confirma i descarrega

review-confirm-button = Descarregant…

review-confirm-title = Descarrega tots els fitxers revisats (verificats amb SHA-1) a la carpeta de mods d'aquesta instància.

review-downloaded =
    Descarregat { $count } { $count ->
        [un] fitxer de mod
       *[altres] fitxers de mod
    }.

review-download-failed = La descàrrega s'ha completat amb èxit: { $error}

## Pack install modals

install-title = Instal·la el modpack

install-reading = Paquet de lectura…

install-instance-name = Nom de l'instància

install-busy = Instal·lació d…

install-confirm = Instal·la el modpack

install-title-attr = Orquestra les descàrregues i les sobreescriptures del paquet en una nova instància.

install-files = Fitxers { $count}

install-downloaded-title = { $downloads } descarregat, { $overrides } substitucions extretes

install-vanilla = Vainilla

install-latest-stable = (última estable)

twpack-title = Importa .twpack

twpack-reading = Paquet de lectura…

twpack-desc = El paquet envia mods, configuracions, paquets de recursos i paquets de shaders — mai registres, informes de bloqueig ni fitxers nadius. Cada ruta d'arxiu es valida abans de l'extracció.

twpack-import-busy = Important…

twpack-import = Importa .twpack

twpack-import-title = Valida cada ruta d'arxiu i després en extreu el contingut en una instància nova.

twpack-entries = { $count } entrades

## Icon picker

icons-title = Icona d'instància

icons-close = Tanca

icons-close-aria = Tanca l'escollidor d'icones

icons-sources-aria = Fonts d'icones

icons-tab-prism = Prism / Freesm

icons-tab-legacy = Clàssic (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Imatge personalitzada…

icons-choose-aria = Tria una icona d'instància

icons-custom-desc = Tria un PNG, JPG, SVG, WEBP o ICO des del disc. El fitxer es copia al directori de l'instància, de manera que aquesta es manté autosuficient.

icons-copying = Copiant…

icons-choose-file = Trieu el fitxer…

## Accent picker

accent-builtin = integrat

accent-preset-title = { $name } accent

accent-preset-aria = { $name } color d'accent

accent-custom = Color d'accent personalitzat

accent-hex = Valor hexadecimal de l'accent

accent-invalid = hexàdig invàlid

accent-live = Previsualització en directe

## 3D skin viewer

skin-3d-unavailable = Previsualització 3D no disponible

skin-outer-toggle = Canvia la capa exterior de gorra o jaqueta

skin-outer = Capa exterior: { $state}

## Servers

servers-title = Servidors i P2P

servers-new = Nou servidor

servers-scanning = Escaneig de servidors…

servers-empty-title = Encara no hi ha servidors locals

servers-empty-body = Crea'n un amb l'assistent — Vanilla, Paper, Purpur, Fabric o el nadiu de Rust, PumpkinMC.

server-state-running = Corrent

server-state-starting = Començant

server-state-stopping = Aturant

server-state-stopped = Aturat

server-connect = Minekube Connect

server-tunnel-active = Túnel actiu

server-waiting-endpoint = Esperant l'extrem…

server-offline = Fora de línia

server-copy-share = Copia Enllaç de compartir

server-start-tunnel = Comenceu a activar el túnel

server-reinstall-connect = Instal·la (o reinstal·la) el connector Connect

server-offline-notice = Avís de servidor fora de línia: amb online-mode=false, qualsevol pot connectar fent servir qualsevol nom d'usuari o falsificant els UUID d'administrador.

server-install-authme = Instal·la AuthMeReloaded (Recomanat per a servidors fora de línia)

server-graceful-stop = Aturada gràcil

server-start = Inicia

server-restart = Reinicia

server-open-folder = Obre la carpeta

server-edit-properties = Edita les propietats

server-delete = Suprimeix

server-no-output = Encara no hi ha cap sortida — engega el servidor.

server-console-running = Comanda de consola…

server-console-stopped = En primer lloc, engega el servidor.

server-props-aria = Edita les propietats del servidor

server-props-title = server.properties — { $id }

server-props-saved = Propietats desades — reinicieu el servidor per aplicar-les.

server-action-failed = L'acció del servidor ha fallat

server-save-failed = L'emmagatzematge ha fallat

server-authme-installed = AuthMeReloaded s'ha instal·lat a plugins/.

server-connect-installed = El connector Minekube Connect s'ha instal·lat a plugins/.

server-share-copied = Adreça de compartir copiada — envia-la als teus amics!

server-share-copy-failed = La còpia ha fallat — seleccioneu l'adreça manualment.

server-delete-title = Eliminar servidor?

server-delete-message = Això elimina el directori del servidor i tots els fitxers que hi ha dins.

server-created = Servidor { $name } creat.

server-orphaned-badge = Orfe (en cursa)

server-kill-orphaned = Mata el procés orfe

server-connect-status-disabled = Discapacitat

server-connect-instructions = Els amics s'uneixen a través d'internet mitjançant l'adreça compartida mentre el servidor està en funcionament — sense enrutament de ports. L'adreça sembla la teva_nom.connect.minekube.net.

server-connect-enable = Activa Connectar

server-connect-disable = Desactiva Connecta

server-connect-install = Instal·la el connector

server-connect-remove = Elimina Connecta

server-connect-enabled-toast = Minekube Connect habilitat — el connector s'instal·la en el proper inici del servidor.

server-connect-disabled-toast = Minekube Connect desactivat.

server-connect-removed = El connector Minekube Connect ha estat eliminat.
# server control panel

servers-manage = Gestionar

server-tab-console = Consola

server-tab-files = Fitxers

server-tab-properties = Propietats

server-tab-startup = Empresa emergent

server-tab-backups = Copies de seguretat

server-tab-network = Xarxa

server-metric-cpu = Unitat de processament central

server-metric-memory = Memòria

server-metric-disk = Disc

server-metric-uptime = Temps d'activitat

server-metric-state = Estat

server-metric-disk-hint = Mida total de la carpeta del servidor.

server-address-label = Adreça del servidor

server-address-copied = Adreça del servidor copiada.

server-copy-address = Copiar adreça del servidor

server-props-native-hint = Els servidors natius mantenen el seu port a Pumpkin.toml — només s'aplica el port del servidor.

server-startup-preview = Comanda d'inici

server-startup-memory-min = Memòria mínima (MiB)

server-startup-memory-max = Memòria màxima (MiB)

server-startup-port = Port

server-startup-jvm-flags = Paràmetres personalitzats de la JVM

server-startup-jvm-hint = Separats per espais; inserits abans de les banderes de memòria.

server-startup-java = Entorn d'execució de Java

server-startup-java-hint = Blank tria el millor entorn d'execució detectat automàticament per a la versió del servidor.

server-startup-eula = Acceptar automàticament l'EULA

server-startup-eula-hint = Escriu eula=true a l'inici; off manté l'acceptació pendent fins que editis eula.txt.

server-startup-running-block = Atureu el servidor abans d'editar la seva arrencada.

server-startup-saved = Startup salvada — s'aplica en el pròxim inici.

server-files-name = Nom

server-files-size = Mida

server-files-modified = Modificat

server-files-new-folder = Nova carpeta

server-files-folder-name = Nom de la carpeta

server-files-folder-created = Cartera creada.

server-files-upload = Puja fitxers

server-files-uploaded = { $count } fitxer(s) pujat(s).

server-files-archive = Arxiu seleccionat

server-files-archived = Arxivat a { $name}

server-files-delete-selected = Suprimeix la selecció

server-files-delete-confirm = Suprimir les entrades seleccionades { $count}?

server-files-deleted = { $count } s'han eliminat elements.

server-files-not-editable = Només es poden editar aquí les configuracions de text — utilitza Obre carpeta per a altres fitxers.

server-files-empty = Aquesta carpeta està buida.

server-files-editor-title = Editor de text

server-files-unsaved = Canvis no desats

server-files-discard = Descartar

server-files-saved = Fitxer desat.

server-backups-desc = Les còpies de seguretat comprimeixen els fitxers de configuració del món i de la identitat en la carpeta de còpies de seguretat del servidor.

server-backups-create = Crea còpia de seguretat

server-backups-created = Creat

server-backups-created-toast = Còpia de seguretat creada.

server-backups-empty = Encara no hi ha cap còpia de seguretat.

server-backups-restore = Restablir còpia de seguretat?

server-backups-restore-confirm = Restablir { $name } sobre els fitxers del servidor actual?

server-backups-restored = Còpia de seguretat restaurada — reinicieu el servidor per aplicar-ho.

server-backups-delete-confirm = Eliminar { $name}?

server-network-connect-desc = Minekube Connect proporciona a aquest servidor una adreça de compartició pública. Activa-la a l'assistent de creació.

## New server wizard

newserver-title = Nou servidor

newserver-aria = Nou servidor

newserver-step1 = Tria el programari del servidor.

newserver-checking = Comprovar les versions disponibles…

newserver-cpu = Objectiu de la CPU amfitriona: { $target } — s'hi associen les compilacions natives ({ $label}).

newserver-step2 = Tria la versió per a { $software}.

newserver-fetching = Obtenint les versions…

newserver-step3 = Nom, port i memòria.

newserver-name = Nom del servidor

newserver-name-placeholder = El meu servidor

newserver-port = Port

newserver-memory = Memòria: { $min }-{ $max } MiB

newserver-max-below-min = La memòria màxima és inferior a la mínima — s'omete la marca.

newserver-step4 = Qui pot accedir al servidor?

newserver-local = Només local

newserver-local-desc = LAN i localhost — cap túnel.

newserver-connect = Activa el túnel de Minekube Connect

newserver-connect-desc = Els amics s'uneixen a través d'internet sense enrere de port (connect.minekube.com).

newserver-offline = Mode sense connexió (mode-en-línia=false)

newserver-offline-desc = Permet clients modificats o de tercers. TwilightMC recomana AuthMeReloaded per a aquests servidors.

newserver-offline-warning = Avís de servidor fora de línia: amb online-mode=false, qualsevol persona pot connectar fent servir qualsevol nom d'usuari o falsificant els UUID d'administrador. Després, pots instal·lar AuthMeReloaded amb un sol clic des de la targeta del servidor.

newserver-create = Crea servidor

newserver-creating = Creant…

newserver-next-networking = Següent: Xarxa de contactes

newserver-next = Següent

newserver-back = Enrere

software-paper-note = Servidor Bukkit d'alt rendiment

software-purpur-note = Forquilla de paper, màxima configurabilitat

software-vanilla-note = Servei oficial de Mojang

software-fabric-note = Cargador de mods lleuger

software-pumpkin-note = Servidor natiu multithread

software-velocity-note = Procurador modern (sense món)

software-forge-note = Mod loader — instal·lador automàtic

software-neoforge-note = Cargador de mods, instal·lador automàtic

software-steel-note = Servidor nadiu, descàrrega automàtica

## BareBones gate

barebones-title = Es necessita la plantilla BareBones

barebones-aria = Es necessita la plantilla BareBones

barebones-message = CleanroomMC requereix els mods BareBones Template (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) per iniciar la versió 1.12.2 de manera segura.

barebones-install = Instal·la els mods principals de Modrinth — no es necessita cap clau.

barebones-install-note = Fugue, MixinBooter, ConfigAnytime per a 1.12.2 (forge)

barebones-import = Importar descarregat .zip…

barebones-import-note = Fitxer zip del paquet de CurseForge (manifest.json + overrides/)

barebones-open = Obre el plantilla BareBones a CurseForge

barebones-open-note = Descarrega el fitxer zip d'allà, després importa'l més amunt.

barebones-scalar = Scalar Legacy és només per a CurseForge: la instal·lació d'un sol clic inclou els altres tres i la porta es passa sense ella.

barebones-close = Tanca

barebones-launch = Llançament 1.12.2

barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy és només per a CurseForge i s'ha descartat — la porta es compleix sense ell. Importa també el zip complet de BareBones si ho desitges.

barebones-imported =
    Importat { $name } { $version }: { $count } { $count ->
        [one] fitxer d'override
       *[other] fitxers d'override
    }.

barebones-skipped =
    { $count } { $count ->
        [un] dels fitxers de mod llistats era
       *[altres] dels fitxers de mod llistats eren
    } no s'han descarregat — afegeix una clau de l'API de CurseForge a Configuració > Claus de l'API per obtenir-los automàticament.

barebones-import-filter = Paquet de mods de CurseForge

barebones-import-title = Importa un zip de modpack de CurseForge

## Install prompts

install-modpack-title = Instal·la el modpack

install-modpack-drop = Arrossega un fitxer .mrpack o .twpack aquí

install-modpack-or-paste = o enganxa la seva ruta / URL a continuació

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = Instal·lació d…

install-modpack-install = Instal·la el .mrpack

delete-title = Suprimeix instància

delete-body = Eliminar { $name } i tots els seus fitxers de joc?

delete-move-trash = Mou a les escombraries

delete-move-trash-title = Mou la carpeta a .twilight-trash, al costat de l'arrel de l'instància.

delete-permanently = Suprimir permanentment

delete-permanently-title = Elimina permanentment aquest directori d'instància

prompt-rename-title = Renombrar instància

prompt-rename-message = Tria un nou nom d'exhibició per a { $name}.

prompt-rename-placeholder = Nom de l'instància

prompt-rename-confirm = Canvia el nom

dialog-export-instance = Exportar instància

dialog-export-twpack = Exporta l'instància com a .twpack

dialog-export-zip = Exporta l'instància com a .zip

filter-zip-archive = Arxiu zip

filter-twilight-pack = Paquet crepuscular

filter-images = Imatges

filter-mods = Moderadors

edit-add-mods-title = Afegeix mods

dev-warning-banner = No admès / Mode de desenvolupador: les compilacions de desenvolupador no signades, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 i --developer-single-player no estan admeses i poden corrompre mons o trencar les partides.

dev-copy-command-unredacted = Copia l'ordre d'inici sense redacció (conté tokens)

dev-copied-command-unredacted = Comanda de llançament no redactada copiada — mantingueu-la privada.

dev-unredacted-warning = Aquest comandament conté tokens de sessió en directe. Copieu-lo només per a depuració local i no el compartiu mai.

dev-provenance = Provinença

settings-dev-horizon = Banderes del desenvolupador d'Horizon

settings-dev-horizon-desc = Aquestes banderes només afecten els llançaments d'Horizon (nadiu en Rust) i s'injecten només mentre el mode de desenvolupador està habilitat.

settings-dev-horizon-offline = Establiu HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (construcció des de codi font / sense signar)

settings-dev-horizon-single-player = Passar --desenvolupador-jugador-senzill

settings-dev-horizon-allow-unsigned = Permetre binaris Horizon sense signar o locals construïts des de la font

settings-dev-rss = Procés d'inici RSS

settings-dev-cas-blobs = Blobs CAS

settings-dev-cas-size = Mida CAS

settings-dev-last-launch = Últimes fases de llançament

settings-dev-phase-preflight = Prevol

settings-dev-phase-assets = Actius

settings-dev-phase-natives = Indígenes

settings-dev-phase-spawn = Naixement

settings-dev-phase-total = Total

settings-dev-ms = { $value } ms

settings-dev-no-launch = Cap llançament mesurat fins ara.

settings-dev-history = Historial de llançaments de desenvolupadors

settings-dev-history-desc = Registre de procedència limitat per a arrencades realitzades en mode desenvolupador.

settings-dev-history-clear = Esborrar l'historial

settings-dev-history-clear-confirm = Eliminar tots els llançaments de desenvolupador enregistrats?

settings-dev-history-cleared = Historial d'inicis de desenvolupador esborrat.

settings-dev-history-empty = No s'ha registrat cap llançament de desenvolupador.

settings-dev-history-flags = Banderes

settings-dev-config-redacted = Les claus i els tokens sensibles s'amaguen automàticament.

dev-mode-tap-hint = Toca { $remaining } més vegades per desbloquejar el mode de desenvolupador.

dev-mode-disabled = Mode de desenvolupador desactivat.

dev-mode-active = Mode de desenvolupador

dev-mode-badge = Desenvolupador

settings-dev-master = Activa el mode de desenvolupador d'aplicacions

settings-dev-master-desc = Interruptor principal per a diagnòstics, banderes de depuració i procedència del desenvolupador d'Horizon. Desactivar-lo amaga immediatament totes les eines de desenvolupador.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Espai de treball v{ $version }

about-host = Amfitrió { $os } / { $arch}

about-updates-title = Actualitzacions

about-updates-desc = Les actualitzacions sempre són la teva elecció: TwilightMC mai no consulta un servidor en segon pla ni instal·la res sense el teu clic.

about-updates-deferred = Un botó manual de "Comprovar actualitzacions" conscient dels canals està previst en la roadmap prèvia a la beta. Fins llavors, utilitza la pàgina de versions per revisar les etiquetes i els sumaris de comprovació.

about-update-channel = Actualitzar canal

about-update-check = Comprovar actualitzacions

about-update-checking = Comprovant les versions de GitHub…

about-update-current = Versió actual: { $version}

about-update-latest = Últimes notícies sobre { $channel }: { $tag}

about-update-newer = Hi ha una versió més recent disponible.

about-update-current-ok = Estàs al dia en aquest canal.

about-update-open = Obre la pàgina de llançament

about-update-notes = Notes de la versió

about-update-error = Comprovació d'actualització fallida: { $error}

about-update-checksums = Verifiqueu els checksums.sha256 abans d'executar qualsevol compilació descarregada.

about-channels-title = Visió general del canal

about-channel-stable = Estable

about-channel-stable-desc = Llançaments totalment compatibles; les correccions d'errors només s'inclouen en l'última versió menor estable.

about-channel-star = Estel (Beta)

about-channel-star-desc = Congelació amb totes les funcionalitats des de la branca beta; només s'hi inclouen correccions d'errors i retocs.

about-channel-bolide = Bolide (Alfa)

about-channel-bolide-desc = Les versions de previsualització es desenvolupen ràpidament; els formats i les opcions poden canviar entre versions.

about-channel-snapshot = Imatge instantània

about-channel-snapshot-desc = Construcció progressiva des de la branca principal, substituïda a cada empenta; mai no s'ha aplicat cap pegat.

about-ecosystem-title = Ecosistema i suport

about-link-issues = Informa d'un error

about-link-crowdin = Traduccions de Crowdin

about-link-cas = twilight-cas a crates.io

about-link-discord = Comunitat de Discord

about-support-title = Suport voluntari

about-support-desc = TwilightMC és gratuït, sense publicitat i sense telemetria: mai no es venen articles cosmètics. Les contribucions a Ko-fi són voluntàries i es destinen als futurs costos de signatura de codi.

about-security-title = Seguretat i llicències

about-security-desc = Els binaris són sense signe. Verifiqueu les descàrregues amb els checksums.sha256 i reprodueu-les a partir dels fluxos de treball públics de GitHub Actions abans d'executar-los.

about-license-desc = Llicència multinivell: les caixes de servei (incloses les caixes twilight-cas) són Apache-2.0; les caixes del llançador i de l'aplicació són AGPL-3.0-o-posterior.

about-credits-desc = Crèdits: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin i Twitter Twemoji (CC-BY 4.0); gràcies a cheryy_on_top i mimoji per la inspiració en l'accessibilitat per a persones cegues i sordes.

about-credits-discord = Discord de Sabatank

## Java auto-download

settings-java-autodownload-title = Descarrega automàtica de Java

settings-java-autodownload-desc = Descarregueu un JDK/JRE verificat de proveïdors oficials a la carpeta Java Runtimes configurada. Les sumes de comprovació publicades es verifiquen abans de l'extracció.

java-download-major = Versió de Java

java-download-action = Descarrega i instal·la

java-download-working = Descarregant Java { $major }.

java-download-done = S'ha instal·lat Java { $major }: { $path }

java-download-error = La descàrrega s'ha completat amb èxit: { $error}

## Launcher Home

settings-crash-title = Informes d'accidents anònims

settings-crash-desc = Desactivat per defecte. No es recull ni s'envia res en segon pla. Quan es produeix un error, s'obre una previsualització de l'informe redactat i tu decideixes si copiar-lo, obrir un problema o enviar-lo.

settings-crash-enabled = Activa les previsualitzacions dels informes d'error

settings-crash-prompt = Pregunteu abans d'enviar un informe d'error.

settings-crash-endpoint = Informar del punt final

settings-crash-endpoint-hint = Punt final HTTPS opcional utilitzat pel botó Envia.

settings-crash-saved = Configuració del informe de crida desada.

crash-title = Informe de crida a recollida (anomatitzat)

crash-warning = Revisa cada línia a continuació. Res s'enviarà fins que facis clic a Envia.

crash-no-endpoint = No s'ha configurat cap punt final — copia l'informe o obre un problema en lloc d'això.

crash-disable = No tornis a preguntar

crash-copy = Copiar informe

crash-copied = Copiat al porta-retalls.

crash-issues = Obre el seguidor d'incidències

crash-send = Envia l'informe

## Developer debug protocol

crash-sending = Enviant…

crash-sent = Informe enviat.

crash-error = Enviat amb error: { $error}

crash-close = Tanca

header-back-home = Tornar a l'inici

nav-back-home-title = Tornar a l'inici

client-oneclient-attribution = Modpack comunitari de Polyfrost • Obtingut via Modrinth

client-oneclient-attribution-polyfrost = Modpack comunitari de Polyfrost • Obtingut del CDN de Polyfrost

client-oneclient-mc-version = Versió de Minecraft

client-oneclient-fetching = Obtenint les versions de OneClient…

client-oneclient-fetching-detail = Llegint el catàleg signat de Modrinth

client-oneclient-refresh = Actualitzar el catàleg de OneClient

client-oneclient-empty = No hi ha cap versió de OneClient disponible ara mateix.

client-oneclient-install = Instal·la i llança

client-oneclient-installing = Instal·lació d…

client-oneclient-update = Actualització i llançament

client-oneclient-installed = Instal·lat { $name}

client-twilightmc-client-title = TwilightMC Paquet de mods per al client

client-twilightmc-client-desc = Suite oficial d'optimització i HUD vanilla+

client-twilightmc-client-coming-soon = Pròximament

## Accounts

settings-wallpaper = Fons d'escriptori

settings-wallpaper-desc = Mostra un fons darrere de l'arrencador: tria una escena inclosa o fes servir la teva pròpia imatge.

settings-wallpaper-none = Sense paper pintat

settings-wallpaper-custom = Imatge personalitzada

settings-wallpaper-choose-image = Tria imatge

settings-wallpaper-remove = Retira el paper pintat

settings-wallpaper-dim = Resistència de la superposició

settings-wallpaper-blur = Desenfocat

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Tardor

settings-wallpaper-preset-ocean = Oceà

settings-wallpaper-preset-forest = Bosc

settings-emoji-pack = Paquet d'emojis

settings-emoji-pack-desc = L'art que s'utilitza per als emoji a tot el llançador. Els glifs que falten recorren a Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Il·lustració de Twitter · la predeterminada

emoji-pack-noto = Emoji de color Noto

emoji-pack-hint-noto = Il·lustració de Google · color pla

emoji-pack-fluent-3d = Fluïda 3D

emoji-pack-hint-fluent-3d = Il·lustració de Microsoft · 3D brillant

emoji-pack-fluent-color = Color Fluent

emoji-pack-hint-fluent-color = Il·lustració de Microsoft · color pla

emoji-pack-fluent-flat = Fluent Flat

emoji-pack-hint-fluent-flat = Il·lustració de Microsoft · minimalista i plana

emoji-pack-fluent-high-contrast = Fluït d'alt contrast

emoji-pack-hint-fluent-high-contrast = Il·lustració de Microsoft · contrast audaç

cas-stats-reflinks = Enllaços de referència: { $count }

cas-stats-hardlinks = Enllaços durs: { $count}

cas-stats-junctions = Enllaços: { $count }

cas-stats-symlinks = Enllaços simbòlics: { $count }

cas-stats-copies = Còpies: { $count}

server-tab-overview = Visió general

server-tab-analytics = Anàlisi

server-tab-filesystem = Sistema de fitxers

server-tab-snapshots = Retalls

server-tab-schedules = Horaris

server-tab-resources = Recursos

server-tab-settings = Configuració

server-tab-activity = Activitat

server-overview-loader = Cargador

server-overview-software = Programari

server-overview-version = Versió

server-overview-java = Entorn d'execució de Java

server-overview-java-auto = Detectat automàticament

server-overview-port = Port

server-overview-disk-of = de { $total}

server-overview-recent = Activitat més recent

server-overview-no-activity = Encara no s'ha registrat cap activitat.

server-analytics-desc = Mostres en directe mentre el servidor està en funcionament; es conserva l'historial d'aquesta sessió.

server-analytics-cpu = Unitat de processament central

server-analytics-memory = Memòria (MiB)

server-analytics-disk = Disc

server-analytics-uptime = Temps d'activitat

server-analytics-samples = { $count } mostres

server-analytics-avg = mitjana

server-analytics-peak = cim

server-analytics-session = sessió

server-analytics-empty-title = Encara no hi ha mostres

server-analytics-empty = Inicieu el servidor per recollir mostres en temps real de la CPU, de la memòria, del disc i del temps d'activitat.

server-snapshots-desc = Còpies de seguretat puntuals lleugeres en `snapshots/` (versió, mida, segell de temps, nota, diff); diferents de les de `backups/`.

server-snapshots-create = Crea instantània

server-snapshots-created-toast = S'ha creat la instantània.

server-snapshots-empty = Encara no hi ha instantànies.

server-snapshots-restore = Restablimentsnapshot?

server-snapshots-restore-confirm = Restablir { $name } sobre els fitxers del servidor actual?

server-snapshots-restored = Restabliment de la instantània — reinicieu el servidor per aplicar-ho.

server-snapshots-delete-confirm = Eliminar { $name}?

server-schedules-desc = Tàscoles recurrents que el llançador executa mentre el servidor està en funcionament.

server-schedules-add = Afegir horari

server-schedules-empty = Encara no hi ha horaris.

server-schedules-action = Acció

server-schedules-command = Envia el comandament de consola

server-schedules-snapshot = Crea una instantània

server-schedules-restart = Reinicia el servidor

server-schedules-command-label = Comanda de consola

server-schedules-interval = Cada (segons)

server-schedules-interval-hint = Mínim de 10 segons.

server-schedules-enabled = Activat

server-schedules-run-now = Córrer ara

server-schedules-executed = Horari executat.

server-schedules-created = S'ha afegit l'horari.

server-schedules-deleted = Horari eliminat.

server-schedules-needs-command = Introdueix la comanda de consola per enviar.

server-schedules-never = Mai

server-schedules-on = A

server-schedules-off = Apagat

server-schedules-toggle = Toca aquest horari

server-schedules-delete-confirm = Eliminar l'horari { $action}?

server-schedules-col-action = Acció

server-schedules-col-interval = Interval

server-schedules-col-last = Última cursa

server-schedules-col-state = Estat

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Els programes només s'executen mentre el servidor està en funcionament.

server-resources-desc = Configuració visual del servidor i els complements/mods instal·lats.

server-resources-config = Configuració del servidor

server-resources-port = Port

server-resources-max-players = Max de jugadors

server-resources-motd = Home de la setmana

server-resources-difficulty = Dificultat

server-resources-gamemode = Mode de joc

server-resources-online-mode = Mode en línia

server-resources-online-hint = El mode en línia rebutja els clients no autenticats. Per desactivar-lo cal AuthMeReloaded.

server-resources-saved = Configuració desada — reinicieu el servidor per aplicar-la.

server-resources-content = Plugins i mods

server-resources-content-empty = Encara no s'han instal·lat cap fitxer .jar.

server-resources-content-hint = Activa o desactiva un jar fent-hi clic; importa jars reals per afegir-hi contingut.

server-resources-import = Importar .jar

server-resources-imported = { $count } ampolles importades.

server-resources-enabled = Activat

server-resources-disabled = Discapacitat

server-resources-folder = Cartera

server-settings-identity = Identitat del servidor

server-settings-name = Nom del servidor

server-settings-name-hint = Renombrar desplaça la carpeta del servidor — atura primer el servidor.

server-settings-rename = Canvia el nom

server-settings-renamed = El servidor ha estat renomenat.

server-settings-maintenance = Manteniment

server-settings-auto-eula = Acceptar automàticament l'EULA

server-settings-auto-eula-hint = Escriu eula=true a cada inici.

server-settings-orphan-none = Cap procés orfe.

server-settings-orphan-clean = Neteja l'orfà

server-settings-danger = Zona de perill

server-settings-delete-hint = Elimina el directori del servidor i tots els fitxers que hi ha dins.

server-activity-desc = Registri d'auditoria persistit d'accions del llançador per a aquest servidor (últimes 200 entrades).

server-activity-empty = Encara no s'ha registrat cap activitat.

server-activity-col-time = Temps

server-activity-col-event = Esdeveniment

server-activity-col-detail = Detall

server-activity-refresh = Actualitzar

server-activity-started = El servidor s'ha iniciat

server-activity-stopped = El servidor s'ha aturat

server-activity-killed = El servidor ha estat eliminat

server-activity-orphan_cleaned = Orfe es va netejar

server-activity-command = Comanda enviada

server-activity-snapshot_created = S'ha creat la instantània

server-activity-snapshot_restored = Restabliment de la instantània

server-activity-file_modified = Fitxer modificat

server-activity-file_uploaded = Fitxer pujat

server-activity-schedule_executed = Horari executat

server-activity-schedule_failed = L'horari s'ha fallat

server-activity-renamed = El servidor ha estat renomenat

server-activity-eula = S'ha canviat la configuració de l'EULA

about-link-tangled = Mirall entrellaçat (només de lectura)

about-credits-emoji = Art d'emojis: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) i Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Descarrega automàtica de Java...

java-download-vendor = Venedor

java-download-image-type = Tipus d'embalatge

nav-home = Inici

page-home-title = Inici

page-home-subtitle = La teva biblioteca d'un cop d'ull

home-eyebrow = Llançador de TwilightMC

home-welcome = Benvingut de nou, { $name}

home-welcome-guest = Benvinguts a TwilightMC

home-resume-hint = La teva última sessió: { $name }

home-resume-empty = Tria una instància per començar a jugar

home-resume-title = Inicia l'instància més recentment jugada

home-resume = Reprendre l'última partida jugada

home-recent = Tornar-hi

home-open-library = Obre la biblioteca

home-play = Reprodueix

home-open = Obert

home-open-title = Obre la carpeta de l'instància

home-never-played = Mai no he jugat

home-playtime-minutes = { $count } min jugats

home-playtime-hours = { $count } ha jugat

home-no-recent = Encara no hi ha cap instància jugada recentment. Afegeix-ne una de la biblioteca per començar.

home-discover = Descobreix a Modrinth

home-discover-desc = Projectes comunitaris de tendència, obtinguts a demanda. Sense anuncis, sense patrocinadors.

home-filter-mods = Moderadors

home-filter-modpacks = Modpacks

home-discover-loading = Cargant projectes…

home-discover-offline = Fora de línia — No es va poder contactar amb Modrinth.

home-discover-empty = Res no està de moda ara mateix.

home-retry = Tornar a provar

home-install = Instal·lar

home-installed = Instal·lat { $name}

home-need-instance = Crea primer una instància, després instal·la mods des de Home.

home-view-project = Vista

home-system = Còpia del sistema

home-servers-card = Servidors i P2P

home-servers-card-desc = Gestiona els teus servidors i connexions amb parells

home-cas-card = Espai CAS estalviat

home-cas-card-desc = { $size } a la botiga d'enllaços compartits

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Protocol de depuració

settings-dev-debug-protocol-warning = Només en mode de desenvolupador. Aquests punts finals exposen l'estat local del llançador — vinculeu-los a localhost i exigiu una clau d'API abans d'exposar-los enlloc.

settings-dev-debug-http-plain-warning = HTTP senzill: el trànsit no està xifrat.

settings-dev-debug-no-auth-warning = No s'ha establert cap clau d'API: tots els cridadors locals són de confiança.

settings-dev-debug-http-enabled = Activa el punt final de depuració HTTP

settings-dev-debug-protocol-port = Port

settings-dev-debug-http-tls = Utilitzeu TLS

settings-dev-debug-http-bind = Per defecte, està vinculat a 127.0.0.1.

settings-dev-debug-mcp-enabled = Activa el punt final MCP

settings-dev-debug-mcp-port = Port MCP

settings-dev-debug-mcp-bind = Per defecte, està vinculat a 127.0.0.1.

settings-dev-debug-require-key = Es requereix clau API

settings-dev-debug-no-key = No s'ha generat cap clau

settings-dev-debug-generate-key = Genera clau

settings-dev-debug-clear-key = Clar

settings-dev-debug-copy-key = Copia

settings-dev-debug-cert = Certificat

settings-dev-debug-cert-pending = Encara no s'ha generat

settings-dev-debug-copy-cert = Copiar camí

settings-dev-debug-scopes = Llegir abastos

settings-dev-debug-copy-mcp = Copiar configuració MCP

settings-dev-debug-protocol-refresh = Actualitzar

settings-dev-debug-protocol-export = Exporta el rastreig

settings-dev-debug-skill-path = Habilitat de depuració

settings-dev-debug-protocol-empty = Encara no s'han capturat esdeveniments de depuració.

settings-dev-debug-key-generated = Clau de l'API generada.

settings-dev-debug-copied = Copiat al portapapers.

## Packs

packs-delete-title = Elimina { $name}

wizard-modrinth-packs = Modpacks Modrinth

wizard-modrinth-search = Cerca modpacks de Modrinth…

wizard-technic-packs = Modpacks tècnics

wizard-technic-search = Cerca modpacks de Technic…

wizard-atlauncher-packs = ATLauncher Modpacks

wizard-atlauncher-search = Cerca modpacks d'ATLauncher…

wizard-atlauncher-loading = Cargant els modpacks d'ATLauncher…

wizard-atlauncher-empty = No hi ha cap modpack d'ATLauncher que coincideixi amb aquesta cerca.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Alimenta la bèstia

wizard-ftb-import-only = Els paquets FTB són només d'importació. Descarrega el paquet amb l'aplicació FTB o des de feed-the-beast.com, després importa l'arxiu aquí. TwilightMC no utilitza cap clau API d'FTB.

wizard-ftb-import-action = Importar un paquet FTB

wizard-pack-version = Versió

wizard-pack-install = Instal·lar

wizard-pack-installing = Instal·lació d…

settings-services-pastebin = Servei de Pastebin

settings-services-pastebin-desc = Càrrega i compartició opcionals del registre / informe d'errors. El tipus, la URL base i el token es conserven; si la URL base està en blanc, s'utilitza el valor per defecte del servei.

settings-pastebin-type = Pega el tipus de servei

settings-pastebin-base-url = URL base

settings-pastebin-token = Token de l'API

settings-pastebin-token-placeholder = opcional

settings-services-servers = Servidors de servei

settings-metadata-server = Servei de metadades

settings-metadata-server-desc = URL base personalitzada de Meta v1; buit = cadena de conmutació per error predeterminada de Mojang/Prism/Freesm.

settings-assets-server = Servei d'Actius

settings-fml-libraries-server = Servidor de les biblioteques FML Legacy

settings-fml-libraries-server-desc = URL base personalitzada de les biblioteques Legacy Forge/FML (Minecraft 1.5.2 i versions anteriors); buit = per defecte.

settings-user-agent = Agent d'usuari

settings-use-default = Utilitza el predeterminat

settings-services-api-keys = Claus d'API

settings-msa-client-id = Autenticació de Microsoft (ID de client MSA)

settings-msa-client-id-desc = Sobreescriptura personalitzada; buit = predeterminat integrat.

settings-modrinth-token = Modrinth (Fitxa de Modrinth)

settings-modrinth-token-placeholder = Fitxa personal opcional

settings-modrinth-token-desc = Fitxa personal opcional adjunta mitjançant autorització quan està configurada; en blanc = sense clau. No es mostrarà mai més després de desar.

settings-technic-key = Tècnic (API de tècnic / clau de plataforma)

settings-technic-api-base = URL base de l'API de Technic

settings-polyplus = PolyPlus

settings-polyplus-url = URL de PolyPlus

settings-services-saved = Serveis desats.

wizard-curseforge-packs = CurseForge Modpacks

wizard-curseforge-search = Cerca paquets de mods a CurseForge…

wizard-curseforge-keyless = CurseForge necessita una clau API i la integració habilitada. Configura-ho a Configuració -> Serveis -> Claus API -> CurseForge.

wizard-curseforge-manual-fallback = Obre en un navegador per descarregar manualment

worlds-browse-curseforge = Explora els mons de CurseForge

worlds-curseforge-title = Móns de CurseForge

worlds-curseforge-notice = Els mons de CurseForge necessiten que CurseForge estigui habilitat i disposin d'una clau d'API. Si un món està bloquejat per a la distribució, obre'l al teu navegador i importa'l manualment.

worlds-curseforge-install = Instal·lar

worlds-curseforge-blocked = Bloquejat per a distribució

worlds-curseforge-installed = El món de CurseForge està instal·lat.

settings-pastebin-type-custom = Personalitzat

platform-custom = Personalitzat

platform-import = Importar

platform-atlauncher = Llançador ATL

platform-curseforge = Forja de malediccions

platform-ftb = FTB

platform-modrinth = Modrinth

platform-technic = Tècnic

loader-none = Cap

loader-neoforge = NeoForge

loader-forge = Farga

loader-fabric = Tela

loader-quilt = Cobrellit

loader-ornithe = Ornithe

loader-liteloader = Càrrega lleugera

loader-cleanroom = Sala neta

loader-legacy-fabric = Teixit de llegat

loader-horizon = Horitzó (Oxidació)

browse-search-worlds-curseforge = Cerca els mons de CurseForge.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }

browse-worlds-filter = Només per descarregar

browse-worlds-no-downloadable = No hi ha cap món descarregable que coincideixi amb aquest filtre.

browse-worlds-searching = Cercant a CurseForge.

browse-worlds-files-loading = Cargant els fitxers del món.

browse-worlds-select = Seleccioneu un món per inspeccionar-lo.

browse-worlds-files-empty = No s'han trobat fitxers per a aquest món.

browse-worlds-file-version = Fitxer mundial

browse-worlds-download-install = Descarrega i instal·la el món

browse-worlds-installing = Instal·lant el món.

browse-worlds-blocked-fallback = Aquest món està bloquejat per a la distribució. Obre la seva pàgina a CurseForge al teu navegador per descarregar-lo manualment.

browse-worlds-open-page = Obre la pàgina de CurseForge

browse-worlds-file-meta = MC { $versions } - { $date }

browse-worlds-blocked-file = Bloquejat per a distribució

download-stage-downloading = Descarregant

download-stage-installing = Instal·lant

download-stage-resolving = Resoldre

download-stage-extracting = Extreint

edit-components-loader-version = Versió del carregador: { $version}

edit-components-loader-latest = última estable

edit-loader-title = Canvia el carregador de mods

edit-loader-desc = Actualitza els metadades d'aquesta instància. Els artefactes del carregador es descarreguen en iniciar-se; ara no es copien fitxers.

edit-loader-horizon-note = Horizon és un motor natiu de Rust i no es pot canviar des d'aquí.

edit-select-loader = Cargador de mods

edit-loader-version = Versió del carregador (espai en blanc = última estable)

edit-loader-save = Aplica el carregador

edit-loader-saving = Aplicant

edit-loader-saved = El carregador de mods s'ha actualitzat.

edit-vanilla-title = No s'ha instal·lat cap carregador de mods

edit-vanilla-desc = Les instàncies de Vanilla i Horizon no poden executar mods. Instal·la Fabric, Quilt, Forge, NeoForge o un altre carregador compatible a Version Components i després torna per afegir mods.

edit-vanilla-install = Instal·la un carregador de mods

edit-download-mods-vanilla = Instal·la un carregador de mods abans de descarregar mods.

edit-show-incompatible = Mostra incompatibles

edit-sort-enabled = Activat

edit-sort-name = Nom

edit-sort-version = Versió

edit-sort-size = Mida

edit-sort-modified = Modificat

edit-mods-no-match = No hi ha cap mod instal·lat que coincideixi amb aquest filtre.

edit-mod-actions = Accions

edit-mod-details = Detalls del mòdul

edit-mod-enabled = Activat

edit-mod-disabled = Discapacitat

edit-mod-description-empty = Les metadades d'aquest mod no contenen cap descripció.

edit-mod-mc-version = Minecraft

edit-mod-filename = Fitxer

edit-mod-incompatible-badge = Incompatible

edit-mod-incompatible-version = Aquest mod no ha estat creat per a Minecraft { $version }.

edit-select-mod-hint = Seleccioneu un mod per inspeccionar-ne les metadades i activar-lo, desactivar-lo o suprimir-lo.

edit-view-configs = Veure configuracions

edit-view-configs-title = Obre la carpeta de configuració de l'instància

mod-show-incompatible = Mostra incompatibles

mod-incompatible = Incompatible

mod-incompatible-title = Versió incompatible

mod-incompatible-confirm = Aquesta versió no coincideix amb la versió de Minecraft de l'instància ni amb el carregador. Instal·lar-la igualment?

mod-install-anyway = Instal·lar igualment
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Alguns mods no es van poder descarregar automàticament.

curse-blocked-explain = Aquests mods de CurseForge estan bloquejats per a la distribució de tercers o no s'han pogut resoldre. Descarrega'ls al teu navegador i, a continuació, TwilightMC instal·larà automàticament els jars corresponents a minecraft/mods.

curse-blocked-mod-name = Moderador

curse-blocked-open = Obert

curse-blocked-open-all = Obre-ho tot

curse-blocked-downloads-watcher = Supervisant la carpeta Descàrregues per a fitxers .jar coincidents

curse-blocked-watching = Veure descàrregues

curse-blocked-installed = Instal·lat

curse-blocked-still-missing = Encara desaparegut

curse-blocked-exact-url = URL de descàrrega exacta
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Dades de seguretat de Modgrade

modgrade-view-page = Veure a Modgrade

modgrade-confirmed-malware = Malware confirmat

modgrade-warning = Avís de seguretat

modgrade-blocked-download = Descarregament bloquejat: s'ha confirmat programari maliciós en aquesta plataforma

modgrade-not-checked = No revisat

modgrade-offline = Fora de línia: s'utilitzen dades de seguretat emmagatzemades en memòria cau

modgrade-feed-enabled = Canal de programari maliciós Modgrade (fora de línia, telemetria zero)

modgrade-live-lookup-enabled = Consulta de projectes en viu de Modgrade (amb consentiment)

modgrade-settings-section = Modgrade Seguretat

settings-instances-source = Directori d'instància font

settings-instances-source-twilightmc = Directori de TwilightMC

settings-instances-source-prism = Directori Prism / MultiMC

settings-instances-source-freesm = Directori Freesm

settings-instances-source-auto = Auto (preferir Prism/Freesm)

dialog-export-mrpack = Exportar paquet Modrinth

filter-mrpack = Paquet Modrinth (.mrpack)

edit-export-mrpack = Exporta .mrpack

settings-unlocked-secrets = Secrets desblocats

settings-unlocked-secrets-desc = Temes secrets que has descobert.

settings-secret-theme = Tema secret

easter-egg-unlocked = Tema secret desbloquejat: { $name}

badapple-title = Poma dolenta!!

badapple-play = Reprodueix

badapple-pause = Pausa

badapple-reset = Restablir

badapple-close = Tanca

badapple-canvas-label = Animació de silueta de la poma podrida

badapple-note = Un homenatge en silueta monocroma. No s'inclou cap àudio.

theme-preset-christmas-dark = Fosc de Nadal

theme-preset-christmas-light = Llum de Nadal

settings-seasonal-theme = Tema estacional (Auto Nadal en desembre)

settings-seasonal-theme-desc = Canvia automàticament a fosc o clar nadalenc durant el desembre.

settings-seasonal-enabled = Tema estacional activat.

settings-seasonal-disabled = Tema estacional desactivat.

settings-december-banner = És desembre — prova el fosc/clar de Nadal?

settings-december-apply = Aplica el tema de Nadal

settings-december-dismiss = Descartar
# Version Components (Prism-style component stack)

vc-loading = Cargant components.

vc-filter-placeholder = Filtre components.

vc-col-name = Nom

vc-col-version = Versió

vc-col-type = Tipus

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mapes d'intermediaris

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Mod de bossa

vc-kind-custom = Personalitzat

vc-badge-custom = Personalitzat

vc-badge-disabled = Discapacitat

vc-toggle-enabled = Canvi activat

vc-saved = Component desat.

vc-removed = Component eliminat.

vc-customized = El component s'ha personalitzat en un pegat local.

vc-reverted = Revertit el pegat local.

vc-version-changed = Versió establerta a { $version}.

vc-patch-saved = Pedaç desat.

vc-added = S'ha afegit el component.

vc-jarmod-added = S'ha afegit el mod Jar.

vc-install-loader = Instal·la el carregador...

vc-change-version = Canvia de versió...

vc-move-up = Pujar

vc-move-down = Desplaça cap avall

vc-remove = Eliminar

vc-customize = Personalitza

vc-revert = Restablir

vc-edit-json = Edita JSON...

vc-add-empty = Afegeix buit...

vc-add-jarmod = Afegeix a Minecraft.jar...

vc-download-all = Descarrega-ho tot

vc-reload = Recarregar

vc-apply = Aplica

vc-add = Afegeix

vc-loader-installed = Cargador instal·lat.

vc-loader-note = Les mapejades intermediàries i LWJGL s'afegeixen automàticament quan cal.

vc-mapping-version = Versió intermediària (en blanc = coincideix amb Minecraft)

vc-mapping-version-hint = encaixar Minecraft

vc-change-version-title = Canvia la versió: { $name}

vc-version-search = Cerca versions.

vc-version-manual = O bé introdueix una versió manualment.

vc-no-versions = No s'han trobat versions.

vc-type-release = Alliberament

vc-type-snapshot = Imatge instantània

vc-type-old-beta = Beta antic

vc-type-old-alpha = Vell Alfa

vc-recommended = recomanat

vc-detail-kind = Amable

vc-detail-local-patch = Pedaç local

vc-detail-requires = Requereix

vc-edit-json-hint = Editant els pegats locals /<uid>.json de sobreescriptura. El UID no es pot canviar.

vc-empty-name = Nom del component

vc-download-all-done = S'han recuperat els components { $count}.

vc-detail-provenance = Provinença

vc-provenance-upstream = Meta a contracorrent

vc-detail-conflicts = Conflictes

common-copied = Copiat

server-copy-failed = No s'ha pogut copiar

server-state-crashed = Crashat

server-section-minecraft = Minecraft

server-tab-software = Programari

server-tab-plugins = Plugins

server-address = Adreça del servidor

server-backups-open = Obert

server-snapshots-note = Nota

server-snapshots-meta = Versió / fitxers

server-snapshots-created = S'ha creat la instantània.

server-software-desc = Canvia, actualitza, retorna a una versió anterior o reinstal·la el programari del servidor i la versió de Minecraft al seu lloc. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` i `eula.txt` es conserven.

server-software-current = Actual

server-software-label = Programari de servidor

server-software-version = Versió de Minecraft

server-software-loader-version = Versió del carregador (opcional)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` es conserven; l'artefacte obsolet es resol de nou.

server-software-blocked-running = Atureu el servidor abans de canviar el programari.

server-software-applying = Aplicant

server-software-apply = Aplicar programari

server-software-updated = El programari del servidor s'ha actualitzat.

server-plugins-desc = Gestiona els `.jar`s a `plugins/` (Paper/Purpur/Velocity) o `mods/` (Fabric/Forge/NeoForge); activa/desactiva (`.jar.disabled`), puja, elimina i instal·la amb un sol clic des de Modrinth. Comprovat la seguretat de Modgrade.

server-plugins-add-local = Puja .jar

server-plugins-empty = No s'han instal·lat cap complement ni mod.

server-plugins-added = El connector s'ha afegit.

server-plugins-installed = Plugin instal·lat.

server-plugins-delete-confirm = Eliminar { $name}?

server-plugins-enable = Activar

server-plugins-disable = Desactivar

server-plugins-search-placeholder = Cerca complements / mods de Modrinth...

server-plugins-no-results = Cap resultat.

server-plugins-install = Instal·lar

server-stop = Atura't

security-passed = Segur / Aprobat

security-warning = Avís

security-confirmed-malware = Malware confirmat

security-unverified = No verificat / Esborrat

security-not-checked = No revisat

security-scan-safety = Escaneig de seguretat

security-scan-plugins-safety = Seguretat dels connectors de l'escàner

security-scanning = Escaneig.

security-scanned = Escaneig de seguretat completat.

security-scan-failed = L'escaneig ha fallat.

security-attribution = Dades de seguretat de Modgrade.

security-section = Escaneig de seguretat i de programari maliciós

security-offline-note = El feed offline de malware.json utilitza telemetria zero per a cada mòdul; la consulta en directe només consulta els ID públics de Modrinth/CurseForge o els hash de fitxers seleccionats quan s'activa.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Feed de programari maliciós fora de línia (malware.json, ETag)

modrinth-hash-check-enabled = Verificació de hash Modrinth (SHA-1 del fitxer de versió)

security-block-malware = El programari maliciós confirmat no es pot descarregar.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java i memòria

inst-settings-tab-window = Finestra i consola

inst-settings-tab-env = Entorn i comandes

inst-settings-tab-notes = Notes

inst-settings-override = Sobreescriure la configuració global

inst-settings-reset = Restablir als valors per defecte globals

inst-settings-save = Desa la configuració

inst-settings-saved = Configuració de l'instància desada.

inst-settings-reset-done = Les sobreescriptures d'instància es restablixen als valors globals per defecte.

inst-settings-loading = Carregant la configuració de l'instància...

inst-settings-save-failed = No s'han pogut desar la configuració de l'instància.

inst-settings-using-global = Utilitzant la configuració global del llançador.

inst-settings-java-title = Instal·lació de Java

inst-settings-java-select = S'ha descobert l'entorn d'execució de Java

inst-settings-java-auto = Detecció automàtica / Configuració predeterminada global

inst-settings-java-path = Executable de Java personalitzat

inst-settings-java-path-placeholder = Caminada a javaw / executable de java

inst-settings-java-browse = Navega...

inst-settings-java-skip-compat = Omet la comprovació de compatibilitat amb Java

inst-settings-memory-title = Memòria i recol·lector d'escombraries

inst-settings-memory-min = Memòria mínima (MiB)

inst-settings-memory-max = Memòria màxima (MiB)

inst-settings-gc-preset = Preajust GC

inst-settings-gc-default = Predeterminat

inst-settings-gc-auto = Automàtic

inst-settings-gc-zgc = Generational ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = G1GC d'Aikar

inst-settings-gc-custom = Personalitzat

inst-settings-jvm-args-title = Arguments addicionals de la JVM

inst-settings-jvm-mode = Aplicació de l'argument

inst-settings-jvm-mode-replace = Substituir els arguments globals de la JVM

inst-settings-jvm-mode-append = Afegir a les arguments globals de la JVM

inst-settings-jvm-args-placeholder = p. ex. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Finestra del joc

inst-settings-window-maximized = Inicia en màxim / a pantalla completa

inst-settings-window-width = Amplada de la finestra (px)

inst-settings-window-height = Alçada de la finestra (px)

inst-settings-console-title = Consola i compte

inst-settings-console-inherit = Heretar global

inst-settings-console-yes = Sí

inst-settings-console-no = No

inst-settings-show-console = Mostra la consola mentre s'executa

inst-settings-auto-close-console = Tanca automàticament la consola quan el joc surt correctament

inst-settings-account-label = Compte preferit

inst-settings-account-global = Utilitza el compte global actiu

inst-settings-env-title = Variables d'entorn

inst-settings-env-desc = Variables d'entorn personalitzades passades al procés fill de Minecraft.

inst-settings-env-key = Nom de la variable

inst-settings-env-value = Valor

inst-settings-env-add = Afegeix variable

inst-settings-env-empty = No s'han definit cap variable d'entorn per a cada instància.

inst-settings-commands-title = Comandes i ganxos d'arrencada

inst-settings-commands-warning = Nota de seguretat: els comandaments de Wrapper, de pre-llançament i de post-sortida s'executen directament amb els privilegis del vostre usuari local. Introduïu només els comandaments de confiança.

inst-settings-wrapper-cmd = Comanda de l'embolcall

inst-settings-wrapper-placeholder = p. ex. gamemoderun o mangohud --dlsym

inst-settings-prelaunch-cmd = Comanda de pre-llançament

inst-settings-prelaunch-placeholder = S'executa abans que s'iniciï Minecraft (una sortida no nula aborta l'inici)

inst-settings-postexit-cmd = Comanda post-sortida

inst-settings-postexit-placeholder = S'executa després que Minecraft es tanqui

inst-settings-commands-vars-hint = Variables disponibles: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR $INST_JAVA

inst-settings-notes-title = Notes de l'instància

inst-settings-notes-desc = Notes personals, recordatoris del modpack o adreces del servidor per a aquesta instància.

inst-settings-notes-placeholder = Escriu notes per a aquesta instància...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Optimitzar i deduplicar automàticament després de les instal·lacions

cas-auto-deduplicate-desc = Efectua una deduplicació no bloquejant en segon pla de mods/, resourcepacks/ i shaderpacks/ a l'emmagatzematge global de CAS sempre que s'hagi habilitat l'enllaç sense còpia.

security-partly-checked = Verificat parcialment

security-modgrade-lookup = Cerça de Modgrade

security-modgrade-lookup-title = Executa la comprovació de l'API de cerca de projectes Modgrade

security-modgrade-looking-up = Mirant amunt...

security-modgrade-lookup-done = Cerça de Modgrade completada ({ $count } articles comprovats).

security-modgrade-lookup-failed = La cerca de Modgrade ha fallat.

security-modgrade-view-page = Veure a Modgrade
