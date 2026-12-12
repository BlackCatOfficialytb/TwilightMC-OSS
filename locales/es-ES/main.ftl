# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Cancelar

common-save = Guardar

common-close = Cerrar

common-open = Abrir

common-reset = Reset

common-restore = Restaurar

common-delete = Eliminar

common-clear = Claro

common-copy = Copiar

common-rename = Renombrar

common-back = Atrás

common-next = Siguiente

common-add = Añadir

common-retry = Reintentar

common-refresh = Refrescar

common-loading = Cargando…

common-unknown = desconocido

common-none = ninguno

common-on = en

common-off = apagado

common-active = Activo

common-default = por defecto

common-custom = costumbre

common-ok = Ok

backend-unavailable = El backend de Tauri no está disponible en esta vista previa.

app-document-title = CrepúsculoMC

## Alerts and toasts

alert-title = Alerta

alert-cancel = Cancelar

alert-ok = Ok

toast-dismiss = Clic para descartar

toast-region-label = Notificaciones

toast-logs-copied = Registros copiados al portapapeles.

toast-copy-failed = Copia fallida: { $error}

toast-launch-failed = Error al lanzar: { $error}

toast-renamed = Renombrado a { $name}.

toast-rename-failed = Renombrar fallido: { $error}

toast-exported-twpack = { $name } exportado como .twpack.

toast-export-failed = Exportación fallida: { $error}

toast-shortcut-created = Acceso directo creado: { $path}

toast-shortcut-failed = Falló el acceso directo: { $error}

## Application shell

app-name = CrepúsculoMC

app-channel = Beta

app-version = CrepúsculoMC { $version}

nav-instances = Instancias

nav-servers = Servidores y P2P

nav-downloads = Descargas

nav-settings = Ajustes

nav-accounts = Cuentas

nav-add-instance = Añadir instancia

nav-manage-accounts = Administrar cuentas

nav-manage-signin = administrar e iniciar sesión

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Colapsar barra lateral

nav-back-instances-title = Volver a la biblioteca de instancia

mode-launcher = Lanzador

mode-client = Cliente

status-ready = Listo

status-launching = Ejecutando { $name }…

status-launching-server = Ejecutando { $name } → { $server }…

status-launching-world = Ejecutando { $name } → mundo "{ $world }"…

status-launch-failed = Falló el lanzamiento

status-modpack-installed = Modpack instalado.

status-instance-trash = Instancia movida a la papelera.

status-instance-deleted = Instancia eliminada.

status-moved-group = Se movió { $name } a { $group}.

status-ungrouped = { $name } está desagrupado.

status-copied = Copiado { $name}.

status-copy-failed = Copia fallida: { $error}

status-renamed = Renombrado { $name } a { $newName}.

status-exported = Exportado a { $path}.

status-packing = Pagando con 7z…

status-shortcut-created = Acceso directo creado: { $path}

status-instance-created = Instancia { $name } creada.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Selector de archivos no disponible en esta compilación.

status-java-saved = Configuración de Java guardada.

status-folders-updated = Carpetas actualizadas.

status-staging-cleaned = Staging limpiado.

page-instances-title = Instancias

page-instances-subtitle = Tu biblioteca: abre el asistente o suelta un paquete.

page-servers-title = Servidores y P2P

page-servers-subtitle = Crea y ejecuta servidores locales con el túnel Minekube Connect.

page-downloads-title = Descargas

page-downloads-subtitle = Descarga directa tierra en un hito posterior.

header-back-instances = Volver a instancias

action-add-instance = Añadir instancia

action-instance-folder = Carpeta de instancia

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Ajustes

filter-instances = Filtrar instancias…

console-title = Canalizador de Consola (Registros en Tiempo Real)

console-running = corriendo

console-clear = Claro

console-copy = Copiar

console-kill = Matar

console-hide = Ocultar

console-collapse = Consola de colapso

console-expand = Expandir consola

console-collapse-short = Colapso

console-kill-title = Mata el proceso del juego

console-empty = La salida del juego aparece aquí una vez que inicias.

console-kill-requested = matar solicitado

console-exit-code = Launcher descubrió que el proceso había terminado, con código de salida { $code }, o 0x{ $hex}.

## Instance grid and card

grid-aria = Instancias

grid-no-match = Ninguna instancia coincide con "{ $query}".

grid-empty-title = Aún no hay instancias

grid-empty-body = Crea una desde una lista de versiones, o suelta un .mrpack / .twpack en el asistente.

grid-add = Añadir instancia

instance-never-played = Nunca jugado

instance-menu = Menú

instance-play = Jugar

instance-edit = Editar instancia

instance-open-folder = Abrir carpeta

instance-view-logs = Ver registros

instance-delete = Eliminar

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, última vez jugada en { $date }, total jugado para { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } instalados

instance-name = Nombre de instancia

## Instance context panel

ctx-aria = Detalles de la instancia seleccionada

ctx-close-title = Cerrar panel (Esc)

ctx-close-aria = Borrar selección y cerrar el panel de instancia

ctx-change-icon-title = Cambiar icono de instancia

ctx-change-icon-aria = Cambiar el icono de esta instancia

ctx-rename-title = Renombrar instancia

ctx-rename-aria = Renombrar instancia

ctx-group = Grupo

ctx-launch-title = Iniciar { $name}

ctx-launch-running = Un juego ya se está ejecutando

ctx-kill-title = Detener el juego en ejecución

ctx-change-group-title = Mover esta instancia a otro grupo

ctx-group-none = Ningún grupo

ctx-new-group = Nuevo grupo…

ctx-add-group = Añadir

ctx-folder-title = Abre la carpeta de instancia

ctx-folder-unknown = Almacenamiento desconocido

ctx-export-zip-title = Exportar esta instancia como un .zip

ctx-export-twpack-title = Exportar esta instancia como un .twpack comprimido (7z)

ctx-copy-title = Clonar esta instancia

ctx-shortcut-title = Crear un acceso directo de escritorio que lance esta instancia

action-launch = Iniciar

action-kill = Matar

action-edit = Editar

action-change-group = Cambiar grupo

action-folder = Carpeta

action-export = Exportar

action-export-twpack = Export .twpack

action-copy = Copiar

action-delete = Eliminar

action-shortcut = Crear acceso directo

action-rename = Renombrar

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } hour
       *[other] { $hours } hours
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } minute
       *[other] { $minutes } minutes
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } second
       *[other] { $seconds } seconds
    }

## Client mode

client-no-account = Ninguna cuenta seleccionada

client-no-account-body = Elige o crea una cuenta para ver a tu personaje aquí.

client-open-accounts = Abrir gestor de cuentas

client-skin-title = Intercambiar la piel PNG

client-cape-title = Intercambiar el PNG del cabo

client-reset-title = Volver a la apariencia predeterminada

client-skin = Piel…

client-cape = Cabo…

client-reset = Reset

client-quick-launch = Inicio rápido

client-no-instances = Aún no hay instancias

client-console-title = Abrir el cajón de consola

client-console = Consola

client-launch = JUEGO DE LAUNCH

client-game-running = RECOMPENDANDO…

client-no-instance = no hay instancia seleccionada

client-my-servers = Mis servidores

client-servers-note = sólo tú decides qué vidas aquí

client-join = Unirse

client-join-title = Únete a { $address } con { $instance}

client-remove-pin = Eliminar de mis servidores

client-no-pins = Aún no hay servidores fijos, añade uno a continuación.

client-pin-name = Nombre

client-pin-address = host.or.ip[:port]

client-pin = Fijar

client-pin-invalid = La dirección debe ser un nombre de host (opcionalmente host:port).

accounts-overview = Resumen

accounts-add = Añadir cuenta

accounts-saved = Cuentas guardadas

accounts-sections-aria = Secciones de clientes

accounts-overview-title = Vista general de la cuenta

accounts-overview-desc = El personaje lanza el uso, con la capa exterior del sombrero/quete incluida.

accounts-preview-title = Vista previa { $name}

accounts-active-badge = ACTIVO

accounts-uuid = Perfil UUID

accounts-skin-source = Fuente de piel

accounts-cape = Cabo

accounts-renewable = Token renovable

accounts-skin-default = por defecto (Steve/Alex)

accounts-skin-custom = skin personalizado

accounts-cape-custom = capa personalizada

accounts-none = ninguno

accounts-token-yes = sí — refresco silencioso disponible

accounts-token-no = no

accounts-empty-title = Aún no hay cuentas

accounts-empty-body = Añada un perfil sin conexión, inicie sesión con Ely.by o Microsoft, o apunte a cualquier servidor Yggdrasil personalizado — todo vive en la sección Agregar cuenta.

accounts-add-one = Añadir una cuenta

accounts-add-title = Añadir cuenta

accounts-add-desc = Perfiles sin conexión, Ely.by (código de navegador o dispositivo), Microsoft y servidores Yggdrasil personalizados.

accounts-saved-title = Cuentas guardadas

accounts-saved-desc = Establece el perfil activo, renueva las fichas de forma silenciosa, edite skins — o elimine las cuentas.

account-type-offline = Desconectado

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Piel y capa

account-refresh-title = Renovar silenciosamente el token de esta cuenta

account-refreshing = Actualizando…

account-refresh = Actualizar token

account-set-active = Establecer activo

account-remove = Eliminar

accounts-remove-confirm-title = Eliminar { $name}?

accounts-remove-confirm = Esta cuenta y sus datos guardados se eliminarán del lanzador. Puedes añadirlo de nuevo más tarde.

accounts-removed = Cuenta eliminada

account-no-accounts = Aún no hay cuentas — añade una anterior.

account-skin-label = Piel:

account-cape-label = Cabo:

account-editor-save = Guardar

account-editor-clear = Claro

choose-skin = Elige un PNG de skin

choose-cape = Elegir un PNG de capa

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Desconectado

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Personalizado

signin-offline-placeholder = Nombre de usuario sin conexión (3-16 letras, dígitos, _)

signin-offline-uuid = Vista previa de UUID de JVM:

signin-offline-note = No hay contraseña, no hay validación — el juego se ejecuta como este nombre de usuario con un UID sin conexión determinista.

signin-add = Añadir

signin-ms = Iniciar sesión con Microsoft

signin-ms-note = Un código de dispositivo abre el inicio de sesión en microsoft.com/link — ninguna contraseña entra en el lanzador.

signin-requesting = Solicitando un código…

signin-enter-code = Introduzca este código en

signin-device-code = Código del dispositivo

signin-copied = Copiado

signin-copy-code = Copiar código

signin-restart = Reiniciar

signin-waiting = Esperando a que termines de iniciar sesión en…

signin-signed-in = Conectado - cuenta guardada.

signin-ely-done = Iniciado sesión - la cuenta Ely.by está guardada y activa.

signin-another = Iniciar sesión en otra cuenta

signin-ely-title = Iniciar sesión con Ely.by

signin-ely-browser = Iniciar sesión con el navegador (recomendado)

signin-ely-waiting = Esperando al navegador…

signin-ely-browser-note = Abre account.ely.by en su navegador y regresa automáticamente — ninguna contraseña entra en el lanzador.

signin-ely-device = Usar un código de dispositivo en su lugar

signin-ely-open = Abrir página

signin-ely-classic = Inicio de sesión clásico (retrocedido) — nombre de usuario y contraseña

signin-ely-classic-note = Su piel, cabo y UUID vienen directamente de Ely.by. Launches inyecta el agente authlib-injector verificado SHA-256 dirigido a authserver.ely.by — no hay URL que configurar.

signin-username-email = Ely.by nombre de usuario o email

signin-password = Contraseña

signin-signing-in = Iniciar sesión en…

signin-sign-in = Iniciar sesión

signin-custom-url = URL del servidor (authlib-injector)

signin-custom-username = Nombre de usuario (3-16 letras, dígitos, _)

signin-skin-png = Skin PNG:

signin-cape-png = PNG:

signin-add-custom = Añadir cuenta personalizada

signin-custom-note = El lanzador auto-obtiene el agente authlib-injector verificado SHA-256 en <shared>/libraries/ en el próximo lanzamiento de esta cuenta.

## Settings

settings-sections-aria = Secciones de configuración

settings-back-title = Volver a la biblioteca de instancia

settings-appearance = Apariencia

settings-java = Java y memoria

settings-horizon = Motor Horizon

settings-storage = Carpetas

settings-api = Servicios

settings-accessibility = Accesibilidad

settings-about = Acerca de y actualizaciones

settings-accounts-title = Abrir la página de cuentas dedicada

settings-appearance-title = Apariencia

settings-appearance-desc = Modo de tema y el acento que vuelve a colorear todo el lanzador.

settings-theme = Tema

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Tierra oscura

settings-light-ground = Callejón claro

settings-accent = Color de acento

settings-icon-pack = Paquete de iconos

settings-icon-pack-desc = El conjunto de glifos usado a través del lanzador. Fluente (Auto) sigue el tema.

pack-hint-fluent-auto = Fluente Freesm · sigue el tema

pack-hint-fluent = Fluente libre · tinta ligera

pack-hint-fluent_dark = Fluente libre · tinta blanca

pack-hint-breeze_dark = Prisma · Brisa de KDE oscura

pack-hint-breeze_light = Prisma · Luz de brisa KDE

pack-hint-pe_colored = Prisma · PE a todo color

pack-hint-twemoji = Glifos emoji · la apariencia clásica

theme-preset-twilight-dark = Crepúsculo Oscuro

theme-preset-twilight-light = Luz Crepuscular

theme-preset-catppuccin-latte = Catpuccin latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox Oscuro

theme-preset-gruvbox-light = Luz Gruvbox

theme-preset-high-contrast = Alto contrato

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Luz fluida

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Brisa oscura

icon-pack-breeze_light = Luz de brisa

icon-pack-pe_colored = Prisma PE colorado

icon-pack-twemoji = Twemoji

settings-custom-theme = Crear un tema personalizado

settings-custom-theme-desc = Construye tu propia paleta; vive en este navegador y se une a la cuadrícula anterior.

settings-theme-name = Nombre del tema

settings-ground-type = Tipo de suelo

settings-dark = Oscuro

settings-light = Claro

settings-token-bg1 = Lona

settings-token-bg2 = Superficie

settings-token-bg3 = Sutil

settings-token-border1 = Border

settings-token-fg1 = Texto

settings-token-fg2 = Texto silenciado

settings-token-accent1 = Acento

settings-token-accent2 = Acto de estrella

settings-token-color-label = { $label } color

settings-token-hex-label = { $label } hexadecimal

settings-clone-theme = Clonar tema activo

settings-save-theme = Guardar tema

settings-import-export = Importar / exportar

settings-theme-json = Pegar un tema JSON exportado aquí

settings-export-draft = Exportar borrador

settings-import-json = Importar desde JSON

settings-clone-title = Copia los colores del tema activo en el constructor

settings-export-title = Escribe el borrador del constructor en el campo

settings-import-title = Guarda el JSON en el campo como un tema personalizado y lo aplica

settings-custom-loaded = Cargado los tokens del tema activo — ajuste y guarde.

settings-theme-saved = Guardado "{ $name}".

settings-theme-deleted = Tema eliminado.

settings-theme-exported = Tema JSON escrito a continuación — cópielo para compartir.

settings-theme-expected = Se esperaba un objeto de tema.

settings-theme-imported = Importado "{ $name}".

settings-theme-import-failed = Importación fallida: { $error}

settings-delete-theme = Eliminar { $name}

settings-language = Idioma

settings-language-desc = Elija el idioma del lanzador. Los cambios se aplican inmediatamente.

language-en-US = Inglés (US)

language-vi-VN = Visión de Tie�ng (En progreso)

settings-language-translations-title = Ayuda a traducir TwilightMC

settings-language-fluent-desc = Todas las cadenas son archivos .ftl fluidos del proyecto en locales/<lang>/main.ftl. Las traducciones están dirigidas por la comunidad en Crowdin, los idiomas que faltan vuelven al inglés.

settings-crowdin = Traducir en Crowdin

settings-java-title = Java y memoria

settings-java-desc = Qué JVM ejecuta el juego y cuánta memoria consigue.

settings-java-runtime = Tiempo de ejecución de Java

settings-java-auto = Auto-descubrimiento (recomendado)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Personalizado — { $path}

settings-java-probing = Probando raíces del sistema…

settings-java-none = No se han detectado tiempos de ejecución.

settings-java-rescan = Rescan JREs

settings-java-browse = Navegar / Añadir Java personalizado…

settings-java-checking = Comprobando…

settings-java-apply = Aplicar

settings-java-active = Tiempo de ejecución activo:

settings-java-auto-lower = autodescubrimiento

settings-java-not-applied = (selección no aplicada aún)

settings-java-added = Java { $major } añadido ({ $version})

settings-java-applied = Aplicado. Los lanzamientos usarán este tiempo de ejecución.

settings-java-reverted = Revertido en autodescubrimiento.

settings-java-active-badge = activo

settings-memory-title = Asignación de memoria

settings-memory-hint = 0 = launcher por defecto. Recomendado: 2048–4096.

settings-save-java = Guardar configuración de Java

settings-gc-preset = Preajuste de Colector de Basura

settings-gc-default = Por defecto (JVM por defecto)

settings-gc-auto = Auto (inteligente)

settings-gc-zgc = ZGC generacional

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = G1GC de Aikar

settings-gc-custom = Personalizado

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Vista previa de banderas JVM en vivo

settings-gc-badge-15plus = Java 15 +

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Seleccione un ejecutable de Java

filter-java = Java

settings-horizon-title = Motor Horizon

settings-horizon-desc = El motor de Rust nativo. Instancias creadas con el cargador Horizon ejecutan vainilla mundos sin JVM; el lanzador descarga y verifica los activos de Mojang en la tienda compartida antes de cada lanzamiento. El binario nunca está empaquetado — apunte el lanzador a su propia compilación.

settings-horizon-store = Recursos/ + activos/objetos/…

settings-horizon-binary = binario horizonte

settings-horizon-placeholder = C:\Horizon\horizon.exe (vacío = no configurado)

settings-horizon-browse = Navegar…

settings-horizon-save = Guardar

settings-horizon-configured = Configurado

settings-horizon-not-configured = No configurado

settings-horizon-missing = (archivo no encontrado)

settings-horizon-saved = Guardado. Las instancias horizontales se lanzarán con este binario.

settings-horizon-cleared = Limpiado. Las instancias horizontales no pueden lanzarse hasta que se establezca un binario.

settings-horizon-contract = Contrato de lanzamiento:

settings-horizon-contract-note = La salida horizontal se transmite en el cajón de la consola; detener el motor utiliza la misma matanza del árbol de procesos que las instancias de Java.

settings-horizon-contract-line = horizonte-cliente --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Detectar instalado

settings-horizon-detected = Versiones detectadas

settings-horizon-none-detected = No se encontró compilación local.

settings-horizon-use = Usar

settings-horizon-releases = Versiones disponibles

settings-horizon-latest = Último estable

settings-horizon-install = Instalar versión

settings-horizon-installed = Instalado { $tag }. Ahora es el binario de Horizon activo.

settings-horizon-no-platform = No existe una versión publicada para esta plataforma.

dev-mode-unlocked = Modo desarrollador desbloqueado.

settings-dev-title = Desarrollador

settings-dev-desc = Herramientas avanzadas de diagnóstico y depuración para desarrolladores de lanzadores y mod. Los cambios aquí afectan a cada lanzamiento de JVM.

settings-dev-hint = Versión de TwilightMC

settings-dev-mode = Modo desarrollador

settings-dev-mode-desc = Revela las herramientas del desarrollador y habilita el acceso directo del inspector de WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modificando y depurando

settings-dev-jdwp = Depurador JDWP (lanzamientos JVM)

settings-dev-jdwp-port = Puerto JDWP

settings-dev-mixin = Exportación de depuración de Mixin + registro detallado

settings-dev-filesystem = Diagnóstico CAS y sistema de archivos

settings-dev-symlinks = Enlaces simbólicos sin privilegios

settings-dev-symlinks-na = No aplicable en esta plataforma

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Estrategia de enlace

settings-dev-refresh = Actualizar diagnóstico

settings-dev-storage = Almacenamiento y escenario

settings-dev-inspect-config = Inspeccionar twilight_config.json

settings-dev-config-title = Configuración del lanzador Raw

settings-dev-close = Cerrar

dev-actions-title = Acciones del desarrollador

dev-copy-command = Copiar comando Raw Launch

dev-copy-id = Copiar instancia ID / Slug

dev-copy-path = Copiar ruta de almacenamiento

dev-copied-command = Comando de inicio Raw copiado.

dev-copied-id = ID de instancia copiado.

dev-copied-path = Ruta de almacenamiento copiada.

settings-choose-horizon = Seleccione el binario del motor Horizon

filter-executable = Ejecutable

settings-folders-title = Carpetas

settings-folders-desc = Donde viven las instancias, bibliotecas, mods y descargas. Las entradas en blanco mantienen el valor predeterminado bajo la carpeta de datos de la aplicación.

cas-title = CAS Global y enlaces de copia cero

cas-desc = Una tienda dirigida al contenido compartido (estilo uv) deduplica los tarros de mod a través de las instancias mientras que el lanzamiento sigue funcionando — enlaces de mods desde el CAS en lugar de duplicar.

cas-enable = Usar links/symlinks/junctions CAS

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = Tamaño CAS: { $size}

cas-refresh = Refrescar

cas-optimize = Optimizar y Deduplicar instancias

cas-done-deduplicate = Optimizado { $files } archivo(s) — reclaimed { $size}.

cas-gc = Limpiar caché no usada (GC)

cas-done-gc = { $count } blob(s) sin usar CAS ({ $size } reclaimed).

settings-app-data = Carpeta de datos de app

settings-open-app-data = Abrir la carpeta de datos de la aplicación en el explorador de archivos

settings-folder-default = (por defecto)

settings-folder-custom = (personalizado)

settings-folder-reset-title = Volver al subdirectorio de aplicación-datos por defecto

settings-folder-pick = Escoge un directorio

settings-folder-open = Abrir esta carpeta en el explorador de archivos

settings-staging = Estableciendo: { $path}

settings-purge = Purgar staging

settings-purge-title = Purga el área de puesta en escena

settings-purge-running = No disponible mientras se ejecuta un juego

settings-folder-instances = Instancias

settings-folder-instances-hint = Biblioteca de la instancia; adopta una tienda Prisma o FreesmLauncher cuando esté presente

settings-folder-shared = Bibliotecas y recursos compartidos

settings-folder-shared-hint = La biblioteca de artefactos lanza tablas desde

settings-folder-versions = Versiones

settings-folder-versions-hint = Versiones metadatos y jars

settings-folder-mods = Modos

settings-folder-mods-hint = Carpeta central de mods / caché

settings-folder-icons = Iconos

settings-folder-icons-hint = Iconos personalizados de instancia

settings-folder-java = Ejecutar Java

settings-folder-java-hint = Java descargado automáticamente

settings-folder-skins = Pieles

settings-folder-skins-hint = Tienda de skins locales y capes libres

settings-folder-downloads = Descargas

settings-folder-downloads-hint = Descargas y escenas temporales

settings-folder-servers = Servidores

settings-folder-servers-hint = Administrador de servidores raíz (una carpeta por servidor)

settings-api-title = Servicios

settings-api-desc = Claves opcionales para API de terceros. El lanzador funciona completamente sin ellos — cada flujo por defecto es sin llave.

settings-cf-key = Clave API de CurseForge

settings-cf-configured = (configurado)

settings-cf-not-set = (no establecido)

settings-cf-desc = Opcional: obtenga su propia clave de CurseForge for Studios, o obtenga una vía Freesm Launcher si lo prefiere. Utilizado por el navegador de mods CurseForge en la aplicación y para descargar mods de los paquetes de CurseForge importados; guardados localmente y nunca empaquetados.

settings-cf-enabled = Habilitar la integración con CurseForge

settings-cf-enabled-hint = Desactiva cada llamada de la API CurseForge. Las importaciones sin clave y las descargas de Modrinth siguen funcionando.

settings-cf-get-key = Obtenga su clave API de CurseForge en console.curseforge.com

settings-cf-placeholder-saved = ••••••••••••• (ahorrado — pega una nueva llave para reemplazar)

settings-cf-placeholder = Pegue su clave API CurseForge

settings-cf-save-title = Guardar la clave API de CurseForge (lo borra en blanco)

settings-cf-saved = Guardado. Los paquetes importados de CurseForge resolverán sus descargas de mods.

settings-cf-cleared = Limpiado. El flujo de teclas cero (mods del núcleo Modrinth + importación manual) se mantiene activo.

settings-a11y-title = Accesibilidad

settings-a11y-desc = Perfiles de asistencia que adaptan sugerencias, instalaciones y configuración de pre-lanzamiento para lectores de pantalla y usuarios de subtítulos.

settings-blind-title = Modo ciego

settings-blind-desc = Lector de pantalla y navegación de audio. Sugiere Minecraft Access y mods de audio espacial en Fabric; Fabric es muy recomendable sobre Vanilla o Horizon.

settings-blind-aria = Modo ciego (lector de pantalla y navegación de audio): sugiere acceso de Minecraft en la tela y recomienda la tela sobre Vanilla o Horizon

settings-blind-toggle = Cambiar modo ciego

settings-deaf-title = Modo sordo

settings-deaf-desc = Los subtítulos cerrados y las señales de sonido visual. Forza los subtítulos:verdadero en options.txt antes de cada lanzamiento y sugiere mods de tela de sonido visual.

settings-deaf-aria = Modo sordo (subtítulos cerrados y señales de sonido visual): obliga a mostrar los subtítulos verdaderos en options.txt antes del lanzamiento y sugiere mods de tela de sonido visual

settings-deaf-toggle = Cambiar modo sordo

settings-a11y-status = El modo ciego es { $blind }. El modo sordo es { $deaf}.

settings-about-title = Acerca de y actualizaciones

settings-about-desc = Construir información y enlaces al proyecto.

settings-about-version = CrepúsculoMC { $version}

settings-about-channel = Beta

settings-github = GitHub repository

settings-releases = Lanzamientos (versiones estables)

settings-report = Reportar un problema

settings-kofi = Soporte en Ko-fi

settings-about-footer = Un lanzador de Minecraft de código abierto. Vanilla, Fabrica y Quilt hoy; más cargadores aterrizan en hitos posteriores.

## Edit instance

edit-sections-aria = Secciones de instancia

edit-back = Volver a Inicio

edit-components = Componentes de versión

edit-mods = Modos

edit-screenshots = Capturas de pantalla

edit-logs = Registros

edit-settings = Ajustes

edit-components-title = Componentes de versión

edit-components-desc = La pila de versiones con la que se inicia esta instancia.

edit-components-mc = Minecraft { $version}

edit-components-loader = Cargador: { $loader}

edit-components-last = Última vez jugada: { $date}

edit-components-never = nunca

edit-components-future = El cambio de componente de versión (arriba/abajo con progresión) se produce en un hito posterior.

edit-mods-desc = Cada .jar en la carpeta mods de esta instancia; cambiar el nombre de la carpeta en su lugar.

edit-mods-installed = Instalado ({ $count})

edit-filter-mods = Filtrar mods instalados…

edit-get-more-mods-title = Navegar e instalar mods directamente desde Modrinth

edit-get-more-mods = Obtener más Mods

edit-enable = Activar

edit-disable = Desactivar

edit-delete-mod = Eliminar { $name}

edit-mods-loading = Cargando mods…

edit-mods-empty = No hay mods instalados — use Add Mod para seleccionar archivos .jar o Obtener más Mods.

edit-add-mod = Add Mod

edit-open-mods = Abrir carpeta de Mods

edit-open-mods-title = Abre la carpeta mods de instancia

edit-worlds = Mundos

edit-worlds-title = Mundos

edit-worlds-desc = Grupos de un jugador en minecraft/saves. Las copias de seguridad son archivos zip en la carpeta de copias de seguridad de la instancia.

worlds-installed = Mundos ({ $count})

worlds-launch = Jugar

worlds-launch-title = Lanza el juego directamente en { $name}

worlds-backup = Respaldo

worlds-backup-title = Zips { $name } en la carpeta de copias de seguridad

worlds-backup-done = Respaldado { $name } → { $path}

worlds-loading = Cargando mundos…

worlds-empty = Aún no hay mundos — crea uno en el juego y se muestra aquí.

worlds-backups = Copias de seguridad ({ $count})

worlds-backups-empty = Aún no hay copias de seguridad — utilice Backup para comprimir un mundo.

worlds-open-backups = Abrir carpeta de copias de seguridad

worlds-open-backups-title = Abre la carpeta de copias de seguridad de instancia

worlds-restore-title = Restaura el mundo dentro de { $name } de vuelta a la carpeta de guardado

worlds-restore-confirm-title = ¿Restaurar esta copia de seguridad?

worlds-restore-confirm = Restaurar el mundo dentro de { $name } reemplaza la carpeta actual del mundo con el mismo nombre. El juego no debe estar funcionando.

worlds-restore-done = Restaurado el mundo desde { $name}.

edit-resourcepacks = Paquetes de recursos

edit-resourcepacks-title = Paquetes de recursos

edit-resourcepacks-desc = Empacar archivos en minecraft/resourcepacks, los más recientes primero.

edit-shaderpacks = Paquetes de sombreado

edit-shaderpacks-title = Paquetes de sombreado

edit-shaderpacks-desc = Archivos de Shader en minecraft/shaderpacks, los más recientes primero.

packs-installed = Instalado ({ $count})

packs-loading = Cargando paquetes…

packs-empty = Aún no hay paquetes — descarga uno de Modrinth o importa un .zip.

packs-browse-packs = Ver paquetes de recursos en Modrinth

packs-browse-shaders = Navegar por Paquetes de Sombreado en Modrinth

packs-browse-title = Busca Modrinth para paquetes compatibles con esta versión

packs-add = Importar .zip…

packs-add-title = Elegir los archivos del paquete a importar

packs-open-packs = Abrir carpeta de paquetes de recursos

packs-open-packs-title = Abre la carpeta de recursos

packs-open-shaders = Abrir carpeta de paquetes de Shader

packs-open-shaders-title = Abre la carpeta shaderpacks

packs-download = Descargar

packs-download-title = Descargue el paquete seleccionado en la carpeta de paquetes

packs-downloaded = Descargado { $name}.

packs-delete-confirm-title = ¿Eliminar este paquete?

packs-delete-confirm = Elimina { $name } de la carpeta de paquetes para siempre.

packs-fonts-confirm-title = Paquete de recursos contiene fuentes

packs-fonts-confirm =
    { $name } contiene { $count } { $count ->
        [one] archivo de fuente
       *[other] archivos de fuente
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 y más recientes pueden ejecutar código desde una fuente .ttf maliciosa en un paquete de recursos (Minecraft2Shell). Sólo importa paquetes en los que confíes.

packs-fonts-confirm-action = Importar de todos modos

packs-fonts-cancelled = Importación cancelada: { $name } contiene fuentes y no ha sido copiada.

screenshots-copy-image = Copiar imagen

screenshots-copy-path = Copiar ruta

screenshots-copied-image = Imagen copiada al portapapeles.

screenshots-copied-path = Ruta copiada al portapapeles.

screenshots-open-folder = Abrir carpeta

screenshots-copy-image-error = La captura de pantalla no se ha cargado todavía.

screenshots-preview-unavailable = Vista previa no disponible

logs-copy-log = Copiar Log

logs-copied-log = Registro copiado al portapapeles.

logs-empty-content = (archivo de log vacío)

logs-select-hint = Seleccione un registro o informe de fallo para ver su contenido.

screenshots-delete-confirm-title = ¿Eliminar esta captura de pantalla?

screenshots-delete-confirm = Elimina { $name } de la carpeta capturas de pantalla para siempre.

screenshots-deleted = Captura de pantalla eliminada.

edit-screenshots-title = Capturas de pantalla

edit-screenshots-desc = Cada PNG en minecraft/capturas de pantalla, primero más reciente.

edit-screenshots-loading = Cargando capturas de pantalla…

edit-screenshots-empty = Aún no hay capturas de pantalla — presiona F2 en el juego para capturar una.

edit-open-screenshots = Abrir carpeta de capturas de pantalla

edit-open-screenshots-title = Abre la carpeta de capturas de pantalla

edit-logs-title = Registros

edit-logs-desc = Archivos de registro en minecraft/logs, el más reciente primero. La salida del juego en vivo se procesa en el cajón de la consola.

edit-logs-loading = Cargando registros…

edit-logs-empty = Aún no hay archivos de registro — los registros aparecen después del primer lanzamiento.

edit-open-log-title = Abre este archivo de registro

edit-open-console = Abrir consola

edit-open-logs = Abrir carpeta de registros

edit-open-logs-title = Abre la carpeta de registros

edit-open-crash-reports = Informes de fallos

edit-open-crash-reports-title = Abre la carpeta de informes de fallos

edit-settings-title = Configuración de Instancia

edit-settings-desc = Diseño en disco de esta instancia.

edit-name = Nombre de instancia

edit-name-desc = El nombre de la pantalla a través de la cuadrícula y el panel contextual; el id de la carpeta permanece puesto.

edit-game-folder = Carpeta del juego: { $path}

edit-mods-folder = Carpeta de modificaciones: { $path}

edit-icon-title = Icono de la instancia

edit-icon-desc = Elige un icono del lanzador, un Twemoji o una imagen personalizada.

edit-change-icon = Cambiar icono…

edit-export-title = Exportar

edit-export-desc = Un .zip mantiene todos los archivos literalmente. wpack es un paquete de 7z de paquetes de mods, configuraciones, recursos y shader — se omiten registros, informes de fallos y nativos.

edit-export-zip = Exportar .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Advertencia (usuarios avanzados)

edit-cleanroom-body = CleanroomMC funciona 1.12.2 en Java moderno (21+). NO lo use a menos que entienda cómo funciona — es propenso a los bloqueos y sólo un subconjunto limitado de mods de Forge lo soporta.

edit-future = El renombrado, el cambiador de cargador y por instancia de java anulan la tierra en un hito posterior; utilizan el panel contextual para grupos y copias.

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } not installed yet — recommended for your accessibility profile. Las dependencias requeridas (por ejemplo, Fabric API) se instalan automáticamente.

edit-assist-install = Instalar Modos de Accesibilidad Recomendados

edit-assist-installing = Instalando…

edit-assist-installed = Mods de accesibilidad instalados.

## New instance wizard

wizard-type-releases = Publicaciones

wizard-type-snapshots = Instantáneas

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Experimentos

wizard-loader-none = Ninguna

wizard-choose-icon = Elija un icono de instancia

wizard-change = Cambiar

wizard-icon = Icono

wizard-instance-name-version = Nombre de instancia ({ $version})

wizard-instance-name = Nombre de instancia

wizard-group = Grupo

wizard-no-group = Ningún grupo

wizard-loading-versions = Cargando lista de versiones…

wizard-retry = Reintentar

wizard-type-release = Liberar

wizard-type-snapshot = Snapshot

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Experimento

wizard-version = Versión

wizard-released = Publicado

wizard-type = Tipo

wizard-latest = última

wizard-no-versions = Ninguna versión coincide con este filtro.

wizard-search = Buscar versiones…

wizard-shown = { $count } mostrado

wizard-types = Tipos

wizard-mod-loader = Mod loader

wizard-unsupported = Este cargador de mod no está soportado todavía.

wizard-no-loader = No hay cargador de mod seleccionado.

wizard-horizon-note = Motor Native Rust: lanza vanilla mundos sin Java, usando el almacén de activos verificado. Establezca la ruta binaria Horizon en Ajustes > Horizon Engine antes del primer lanzamiento.

wizard-cleanroom-title = Advertencia (usuarios avanzados)

wizard-cleanroom-body = CleanroomMC funciona 1.12.2 en Java moderno (21+). NO lo use a menos que entienda cómo funciona — es propenso a los bloqueos y sólo un subconjunto limitado de mods de Forge lo soporta.

wizard-cleanroom-version = Cleanroom sólo ejecuta Minecraft 1.12.2 — selecciona esa versión para continuar.

wizard-legacy-warning = Legacy Fabric targets Minecraft { $version } y más antiguos; las versiones más recientes deben usar Fabric regular.

wizard-legacy-recommended = Minecraft { $version } precede a la moderna Tela — La tela antigua es el cargador recomendado para ella.

wizard-blind-notice = Aviso de modo ciego: El Narrador integrado de Vanilla Minecraft carece de navegación en el mundo 3D e inspección de bloques. Recomendamos encarecidamente seleccionar Tela o Collar con acceso a Minecraft.

wizard-a11y-mods = Mods de accesibilidad

wizard-a11y-installed = Instalado justo después de crear la instancia.

wizard-a11y-qfapi = Las dependencias se resuelven a través de QFAPI.

wizard-loader-version = Versión del cargador

wizard-loading-builds = Cargando compilaciones…

wizard-build-placeholder = versión (vacío = último estable)

wizard-build-unavailable = Lista de compilación no disponible — escribe una versión.

wizard-latest-stable = Último estable

wizard-unstable = (inestable)

wizard-help = Ayuda

wizard-help-title = Abre el proyecto README

wizard-selected = Seleccionado Minecraft { $version}

wizard-pick = Escoge una versión para continuar

wizard-create-title = Crear la instancia

wizard-creating = Creando…

wizard-warning-icon = Instancia creada, pero el icono no pudo ser aplicado: { $error}

wizard-warning-group = Instancia creada, pero el grupo no se pudo establecer: { $error}

wizard-warning-group-append = No se pudo establecer el grupo: { $error}

wizard-warning-mod = Instancia creada, pero no se pudo instalar { $mod }: { $error}

wizard-warning-mod-append = { $mod } no se pudo instalar: { $error}

wizard-platforms-aria = Fuentes de instancias

wizard-custom = Personalizado

wizard-import = Importar

wizard-import-title = Importar un archivo de instancia

wizard-import-filter = Archivos de instancia

wizard-import-note = Inspeccione un Prism/MultiMC o CurseForge .zip, o un .mrpack / .twpack, luego elija el nombre de la instancia y el grupo.

wizard-import-url = Ruta de archivo o URL

wizard-import-inspect = Inspeccionar

wizard-import-inspecting = Inspectando…

wizard-import-browse = Navegar…

wizard-import-source-required = Elija un archivo o pegue una URL primero.

wizard-import-preview-hint = Inspeccione un archivo para previsualizar su formato, versión de Minecraft y cargador de mods.

wizard-import-format-prism = Prisma / MultiMC

wizard-import-format-curseforge = Forja de maldición

wizard-import-format-modrinth = Modrinto

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Tela

wizard-import-loader-quilt = Silenciado

wizard-import-loader-forge = Forja

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Tela antigua

wizard-import-loader-cleanroom = Limpieza

wizard-import-loader-horizon = Horizón

wizard-import-entries = { $count } archivos

wizard-import-overrides = { $count } sobreescribe

wizard-import-missing-title = Mods que necesitan una descarga manual

wizard-import-missing-hint = No hay ninguna clave API CurseForge configurada, o el autor bloquea las descargas de terceros. Abre cada proyecto en tu navegador y coloca los jars en la carpeta de mods de la instancia.

wizard-import-open-mod = Abrir proyecto { $id}

wizard-import-required = requerido

wizard-import-success = Importado "{ $name}".

wizard-import-missing-status = { $count } mod(s) todavía necesitan una descarga manual.

wizard-import-finish = Finalizar

wizard-import-install = Importar instancia

wizard-import-installing = Importando…

wizard-coming-soon = Próximamente

wizard-soon = Pronto

wizard-refresh = Refrescar

wizard-refresh-versions-title = Recargar la lista de versiones de Minecraft

wizard-refresh-loaders-title = Recargar las compilaciones del cargador de mod

wizard-loader-none-label = Ninguna

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horizón (Rust)

wizard-unsupported-short = no soportado

assist-minecraft-access-hint = núcleo: lector de pantalla y navegación espacial 3D

assist-sound-physics-hint = Opcional: acústica espacial y ecos direccionales

assist-echosight-hint = Subtítulos direccionales de radar de sonido y prioridad

assist-subtitles-hint = Marcadores direccionales de subtítulos en el mundo

assist-visible-sound-hint = Resaltado de sonidos de bloque o entidad en el mundo

assist-soundsight-hint = Anillo de amenazas visuales y subtítulos mejorados

## Modrinth browser

modrinth-title = Navegar y descargar Mods

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Categorías

modrinth-sort = Ordenar

modrinth-sort-relevance = Relevancia

modrinth-sort-downloads = Más descargados

modrinth-sort-updated = Actualizado recientemente

modrinth-sort-newest = Más reciente

modrinth-search = Buscar mods Modrinth…

browser-search-modrinth-mod = Buscar mods Modrinth…

browser-search-modrinth-resourcepack = Buscar paquetes de recursos Modrinth…

browser-search-modrinth-shader = Buscar sombreados Modrinth…

browser-search-curseforge-mod = Buscar mods de CurseForge…

browser-search-curseforge-resourcepack = Buscar paquetes de recursos de CurseForge…

browser-search-curseforge-shader = Buscar sombras de CurseForge…

modrinth-searching = Buscando Modrinth…

modrinth-type-to-search = Escriba para buscar.

modrinth-no-results = No hay modificaciones para MC { $version }{ $loader } coinciden con “{ $query}”.

modrinth-installed = instalado

modrinth-queued = en cola

modrinth-by = por { $author } · { $downloads } descargas

modrinth-by-author = por { $author}

modrinth-download-count = { $downloads } descargas

modrinth-unknown-author = desconocido

modrinth-select = Selecciona un mod para inspeccionarlo.

modrinth-version = Versión

modrinth-loading-versions = Cargando versiones…

modrinth-latest = Último ({ $version})

modrinth-latest-compatible = Última compatibilidad

modrinth-no-mods = No hay mods seleccionados

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } seleccionados

modrinth-clear = Claro

modrinth-review = Revisar y confirmar…

modrinth-review-title = Etapas de cada mod en cola más sus dependencias requeridas para confirmación

modrinth-filters = Filtros

modrinth-selected-version = Versión seleccionada

modrinth-select-for-download = Seleccionar para descargar

modrinth-remove-from-queue = Eliminar de la cola

curseforge-key-required = La búsqueda de CurseForge necesita su clave API personal.

curseforge-key-hint = Añádela en Ajustes → Claves de la API, o instale mods manualmente: descargue el .jar en su navegador, luego use Agregar en la pestaña Mods.

curseforge-install = Instalar

curseforge-installed = Instalado { $name}.

curseforge-imported = { $name } importado en la carpeta de mods.

curseforge-blocked = Descarga bloqueada

curseforge-fallback-title = Descarga manual necesaria

curseforge-fallback-desc = { $name } está bloqueado para la distribución directa, por lo que el launcher no puede descargarlo. Abrelo en su navegador para descargar, luego importar el .jar descargado.

curseforge-open-browser = Abrir en el navegador

curseforge-import-jar = Importar .jar descargado…

modrinth-category-optimization = Optimización

modrinth-category-utility = Utilidad

modrinth-category-library = Biblioteca

modrinth-category-worldgen = Generación mundial

modrinth-category-accessibility = Accesibilidad

modrinth-category-technology = Tecnología

modrinth-category-adventure = Aventura

modrinth-category-decoration = Decoración

modrinth-category-mobs = Móviles

modrinth-category-equipment = Equipo

modrinth-category-food = Comida

modrinth-category-storage = Almacenamiento

modrinth-category-transportation = Transportación

modrinth-category-game-mechanics = Mecánica del juego

## Mod download review

review-title = Confirmar descarga

review-desc = Estás a punto de descargar los siguientes mods — sólo se descargarán filas con un chequeo.

review-resolving = Resolviendo mods y sus dependencias…

review-mod = Mod

review-version = Versión

review-file = Fichero

review-source = Fuente

review-size = Tamaño

review-required-by = requerido por { $mods}

review-already-installed = ya está instalado

review-selection = tu selección

review-advisory = Saltado: { $note}

review-empty = La cola está vacía.

review-downloading =
    Descargando { $count } { $count ->
        [one] archivo
       *[other] archivos
    }…

review-will-download = { $selected } de { $total } filas se descargarán

review-back = Atrás

review-confirm = Confirmar y descargar

review-confirm-button = Descargando…

review-confirm-title = Descargue todos los archivos comprobados (SHA-1 verificado) en la carpeta mods de esta instancia

review-downloaded =
    Descargado { $count } { $count ->
        [one] archivo de mod
       *[other] archivos mod
    }.

review-download-failed = Descarga fallida: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Leyendo el paquete…

install-instance-name = Nombre de instancia

install-busy = Instalando…

install-confirm = Install Modpack

install-title-attr = Etapa las descargas del paquete y sobreescribe en una nueva instancia

install-files = { $count } archivos

install-downloaded-title = { $downloads } descargado, { $overrides } sobreescribe extraído

install-vanilla = Vanilla

install-latest-stable = (último establo)

twpack-title = Import .twpack

twpack-reading = Leyendo el paquete…

twpack-desc = El paquete envía mods, configuraciones, paquetes de recursos y paquetes de shader — nunca registros, informes de fallos o nativos. Cada ruta de archivo es validada antes de la extracción.

twpack-import-busy = Importando…

twpack-import = Import .twpack

twpack-import-title = Valida cada ruta de archivo, luego extrae en una nueva instancia

twpack-entries = { $count } entradas

## Icon picker

icons-title = Icono de la instancia

icons-close = Cerrar

icons-close-aria = Cerrar selector de iconos

icons-sources-aria = Fuentes de iconos

icons-tab-prism = Prisma / Gratis

icons-tab-legacy = Clásico (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Imagen personalizada…

icons-choose-aria = Elija un icono de instancia

icons-custom-desc = Escoja un PNG, JPG, SVG, WEBP o ICO desde el disco.

icons-copying = Copiando…

icons-choose-file = Elegir archivo…

## Accent picker

accent-builtin = integrado

accent-preset-title = { $name } acento

accent-preset-aria = { $name } color de acento

accent-custom = Color de acento personalizado

accent-hex = Valor hexadecimal

accent-invalid = hexadecimal inválido

accent-live = vista previa en vivo

## 3D skin viewer

skin-3d-unavailable = Vista previa 3D no disponible

skin-outer-toggle = Alterna la capa exterior del sombrero/quete

skin-outer = Capa del tapa: { $state}

## Servers

servers-title = Servidores y P2P

servers-new = Nuevo servidor

servers-scanning = Escaneando servidores…

servers-empty-title = Aún no hay servidores locales

servers-empty-body = Cree uno con el asistente — Vanilla, Paper, Purpur, Fabric o la Rust-native PumpkinMC.

server-state-running = Ejecutando

server-state-starting = Iniciando

server-state-stopping = Deteniendo

server-state-stopped = Detenido

server-connect = Conectar Minekube

server-tunnel-active = Túnel activo

server-waiting-endpoint = Esperando al punto final…

server-offline = Desconectado

server-copy-share = Copiar enlace Compartir

server-start-tunnel = Comenzar a activar el túnel

server-reinstall-connect = (Re)instalar plugin Connect

server-offline-notice = Aviso de servidor sin conexión: Con online-mode=false, cualquiera puede conectarse usando cualquier usuario o administrador de UUIDs.

server-install-authme = Instalar AuthMeReloaded (Recomendado para Servidores sin conexión)

server-graceful-stop = Parada Graceful

server-start = Comenzar

server-restart = Reiniciar

server-open-folder = Abrir carpeta

server-edit-properties = Editar Propiedades

server-delete = Eliminar

server-no-output = Aún no hay salida — inicie el servidor.

server-console-running = comando de consola…

server-console-stopped = iniciar el servidor primero

server-props-aria = Editar propiedades del servidor

server-props-title = server.properties — { $id}

server-props-saved = Propiedades guardadas — reinicie el servidor para aplicar.

server-action-failed = Acción del servidor fallida

server-save-failed = Error al guardar

server-authme-installed = AuthMeReloaded instalado en plugins/.

server-connect-installed = Minekube Conectar plugin instalado en plugins/.

server-share-copied = Compartir dirección copiada — ¡envíala a tus amigos!

server-share-copy-failed = Copia fallida — seleccione la dirección manualmente.

server-delete-title = ¿Eliminar servidor?

server-delete-message = Esto elimina el directorio del servidor y todos los archivos dentro del mismo.

server-created = Servidor { $name } creado.

server-orphaned-badge = Huérfano (Despegando)

server-kill-orphaned = Matar Proceso Huérfano

server-connect-status-disabled = Deshabilitado

server-connect-instructions = Los amigos se unen a través de Internet a través de la dirección de compartir mientras el servidor se ejecuta, sin reenvío de puertos. La dirección parece ser yourname.connect.minekube.net.

server-connect-enable = Activar conexión

server-connect-disable = Desactivar Conexión

server-connect-install = Instalar Plugin

server-connect-remove = Eliminar conexión

server-connect-enabled-toast = Minekube Connect habilitado — el plugin se instala en el siguiente inicio del servidor.

server-connect-disabled-toast = Conectar Minekube desactivado.

server-connect-removed = Minekube Conectar plugin eliminado.
# server control panel

servers-manage = Gestionar

server-tab-console = Consola

server-tab-files = Archivos

server-tab-properties = Propiedades

server-tab-startup = Startup

server-tab-backups = Copias de seguridad

server-tab-network = Red

server-metric-cpu = CPU

server-metric-memory = Memoria

server-metric-disk = Disco

server-metric-uptime = Actualización

server-metric-state = Estado

server-metric-disk-hint = Tamaño total de la carpeta del servidor.

server-address-label = Dirección del servidor

server-address-copied = Dirección del servidor copiada.

server-copy-address = Copiar dirección del servidor

server-props-native-hint = Los servidores nativos mantienen su puerto en Pumpkin.toml — sólo el puerto del servidor se aplica aquí.

server-startup-preview = Comando de inicio

server-startup-memory-min = Memoria mínima (MiB)

server-startup-memory-max = Memoria máxima (MiB)

server-startup-port = Puerto

server-startup-jvm-flags = Banderas JVM personalizadas

server-startup-jvm-hint = Separados por espacio; insertados antes de las banderas de memoria.

server-startup-java = Tiempo de ejecución de Java

server-startup-java-hint = En blanco elige el mejor tiempo de ejecución auto-detectado para la versión del servidor.

server-startup-eula = Auto-aceptar el EULA

server-startup-eula-hint = Escribe eula=true al inicio; apagado sigue aceptándose hasta que edites eula.txt.

server-startup-running-block = Detener el servidor antes de editar su inicio.

server-startup-saved = Inicio guardado — aplicado en el siguiente inicio.

server-files-name = Nombre

server-files-size = Tamaño

server-files-modified = Modificado

server-files-new-folder = Nueva carpeta

server-files-folder-name = Nombre de carpeta

server-files-folder-created = Carpeta creada.

server-files-upload = Subir Archivos

server-files-uploaded = { $count } archivo(s) subidos.

server-files-archive = Archivo seleccionado

server-files-archived = Archivado en { $name}

server-files-delete-selected = Eliminar seleccionados

server-files-delete-confirm = ¿Eliminar { $count } entradas seleccionadas?

server-files-deleted = { $count } elemento(s) eliminados.

server-files-not-editable = Sólo las configuraciones de texto pueden ser editadas aquí — utilice Open Folder para otros archivos.

server-files-empty = Esta carpeta está vacía.

server-files-editor-title = Editor de texto

server-files-unsaved = Cambios sin guardar

server-files-discard = Descartar

server-files-saved = Archivo guardado.

server-backups-desc = Las copias de seguridad zip el mundo y la configuración de identidad en la carpeta de copias de seguridad del servidor.

server-backups-create = Crear copia de seguridad

server-backups-created = Creado

server-backups-created-toast = Copia de seguridad creada.

server-backups-empty = Aún no hay copias de seguridad.

server-backups-restore = ¿Restaurar copia de seguridad?

server-backups-restore-confirm = Restaurar { $name } sobre los archivos del servidor actuales?

server-backups-restored = Copia de seguridad restaurada — reinicie el servidor para aplicar.

server-backups-delete-confirm = ¿Eliminar { $name}?

server-network-connect-desc = Minekube Connect le da a este servidor una dirección pública para compartir. Habilítelo en el asistente de creación.

## New server wizard

newserver-title = Nuevo servidor

newserver-aria = Nuevo servidor

newserver-step1 = Elija el software del servidor.

newserver-checking = Comprobando las versiones disponibles…

newserver-cpu = Objetivo de la CPU del anfitrión: { $target } — las compilaciones nativas coinciden con ellas ({ $label}).

newserver-step2 = Elige la versión para { $software}.

newserver-fetching = Recuperando versiones…

newserver-step3 = Nombre, puerto y memoria.

newserver-name = Nombre del servidor

newserver-name-placeholder = Mi servidor

newserver-port = Puerto

newserver-memory = Memoria: { $min }-{ $max } MiB

newserver-max-below-min = La memoria máxima está por debajo de min — la bandera se omite.

newserver-step4 = ¿Quién puede acceder al servidor?

newserver-local = Solo local

newserver-local-desc = LAN y localhost — sin túnel.

newserver-connect = Activar túnel de conexión de Minekube

newserver-connect-desc = Los amigos se unen a través de Internet sin reenvío de puertos (connect.minekube.com).

newserver-offline = Modo sin conexión (modo en línea=falso)

newserver-offline-desc = Permite cracked / clientes terceros. TwilightMC recomienda AuthMeReloaded para estos servidores.

newserver-offline-warning = Aviso de servidor sin conexión: Con online-mode=false, cualquiera puede conectarse usando cualquier nombre de usuario o administrador de UUIDs.

newserver-create = Crear Servidor

newserver-creating = Creando…

newserver-next-networking = Siguiente: Redes

newserver-next = Siguiente

newserver-back = Atrás

software-paper-note = Servidor Bukkit de alto rendimiento

software-purpur-note = Fork de papel, configuración máxima

software-vanilla-note = Servidor oficial de Mojang

software-fabric-note = Cargador ligero de mods

software-pumpkin-note = Servidor nativo multihilos

software-velocity-note = Proxy moderno (sin mundo)

software-forge-note = Cargador de mods — autoinstalador

software-neoforge-note = Cargador de mods, autoinstalador

software-steel-note = Servidor nativo, autodescarga

## BareBones gate

barebones-title = Plantilla BareBones requerida

barebones-aria = Plantilla BareBones requerida

barebones-message = CleanroomMC requiere los mods de Plantilla BareBones (Limpieza) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) para arrancar con seguridad 1.12.2.

barebones-install = Instalar mods del núcleo desde Modrinth — no se necesita clave

barebones-install-note = Fugue, MixinBooter, ConfigAnytime para 1.12.2 (forja)

barebones-import = Importar .zip descargado…

barebones-import-note = Paquete zip de CurseForge (manifest.json + anular/)

barebones-open = Abrir plantilla BareBones en CurseForge

barebones-open-note = Descargar el zip allí, luego importarlo arriba

barebones-scalar = Scalar Legacy es sólo CurseForge: la instalación de 1 clic cubre los otros tres y la puerta pasa sin ella.

barebones-close = Cerrar

barebones-launch = Iniciar 1.12.2

barebones-installed =
    Instalado { $count } { $count ->
        [one] mod del núcleo
       *[other] mods del núcleo
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy is CurseForge-only and was skipped — the gate is satisfied without it. Import the full BareBones zip if you want it too.

barebones-imported =
    Importado { $name } { $version }: { $count } { $count ->
        [one] sobrescribe el archivo
       *[other] sobrescribe los archivos
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listó el archivo de mod era
       *[other] listados archivos de mod fueron
    } no descargados — añade una clave de API de CurseForge en Ajustes > Claves API para obtenerlos automáticamente.

barebones-import-filter = Paquete de mods CurseForge

barebones-import-title = Importar un paquete de mods CurseForge

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Arrastra un .mrpack o .twpack aquí

install-modpack-or-paste = o pegar su ruta / URL abajo

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = Instalando…

install-modpack-install = Instalar .mrpack

delete-title = Eliminar instancia

delete-body = ¿Eliminar { $name } y todos sus archivos de juego?

delete-move-trash = Mover a la papelera

delete-move-trash-title = Mueve la carpeta a .twilight-basura junto a la raíz de las instancias

delete-permanently = Eliminar Permanentemente

delete-permanently-title = Elimina permanentemente este directorio de instancia

prompt-rename-title = Renombrar instancia

prompt-rename-message = Elige un nuevo nombre para { $name}.

prompt-rename-placeholder = Nombre de instancia

prompt-rename-confirm = Renombrar

dialog-export-instance = Exportar instancia

dialog-export-twpack = Exportar instancia como .twpack

dialog-export-zip = Exportar instancia como .zip

filter-zip-archive = Archivo Zip

filter-twilight-pack = Paquete Crepúsculo

filter-images = Imágenes

filter-mods = Modos

edit-add-mods-title = Añadir mods

dev-warning-banner = Modo no soportado / Desarrollador: compilaciones de desarrolladores sin firmar, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, y --developer-single-player no son soportadas y pueden corromper mundos o romper guardados.

dev-copy-command-unredacted = Copiar comando de lanzamiento no redactado (contiene tokens)

dev-copied-command-unredacted = Comando de inicio no redactado copiado — manténgalo privado.

dev-unredacted-warning = Este comando contiene tokens de sesión en vivo. Copie sólo para depuración local y nunca lo comparta.

dev-provenance = Provenza

settings-dev-horizon = Banderas de desarrollador Horizon

settings-dev-horizon-desc = Estas banderas afectan sólo a Horizon (nativo Rust) y sólo se inyectan mientras el modo de desarrollo está activado.

settings-dev-horizon-offline = Establecer HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)

settings-dev-horizon-single-player = Pasar --developer-single-player

settings-dev-horizon-allow-unsigned = Permitir binarios Horizon no firmados o locales

settings-dev-rss = Proceso RSS del lanzador

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Últimas fases de lanzamiento

settings-dev-phase-preflight = Preliminar

settings-dev-phase-assets = Activos

settings-dev-phase-natives = Nativos

settings-dev-phase-spawn = Generar

settings-dev-phase-total = Total

settings-dev-ms = { $value } ms

settings-dev-no-launch = Aún no se ha medido ningún lanzamiento.

settings-dev-history = Historial de lanzamiento del desarrollador

settings-dev-history-desc = Registro de procedencia limitado para lanzamientos realizados en Modo Desarrollador.

settings-dev-history-clear = Borrar historial

settings-dev-history-clear-confirm = ¿Borrar todos los lanzamientos de desarrolladores grabados?

settings-dev-history-cleared = Historial de lanzamiento del desarrollador borrado.

settings-dev-history-empty = Ningún desarrollador lanza grabado.

settings-dev-history-flags = Banderas

settings-dev-config-redacted = Las claves sensibles y los tokens se modifican automáticamente.

dev-mode-tap-hint = Pulsa { $remaining } veces más para desbloquear el Modo Desarrollador.

dev-mode-disabled = Modo de desarrollador desactivado.

dev-mode-active = Modo desarrollador

dev-mode-badge = Desarrollador

settings-dev-master = Activar el modo de desarrollo de aplicaciones

settings-dev-master-desc = Interruptor Master para diagnósticos, parámetros de depuración y procedencia del desarrollador Horizon. Desactivarlo esconde todas las herramientas de desarrollo inmediatamente.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Espacio de trabajo v{ $version}

about-host = Host { $os } / { $arch}

about-updates-title = Actualizaciones

about-updates-desc = Las actualizaciones son siempre su elección: TwilightMC nunca sondea un servidor en segundo plano o instala nada sin su clic.

about-updates-deferred = Un botón manual, consciente de los canales, "Comprobar actualizaciones" está en el mapa de ruta pre-Beta. Hasta entonces, use la página de lanzamientos para revisar etiquetas y sumas de control.

about-update-channel = Actualizar canal

about-update-check = Buscar actualizaciones

about-update-checking = Checking GitHub Releases…

about-update-current = Versión actual: { $version}

about-update-latest = Último en { $channel }: { $tag}

about-update-newer = Una versión más reciente está disponible.

about-update-current-ok = Estás al día en este canal.

about-update-open = Abrir página de lanzamiento

about-update-notes = Notas de lanzamiento

about-update-error = Falló la comprobación de actualización: { $error}

about-update-checksums = Verifique checksums.sha256 antes de ejecutar cualquier compilación descargada.

about-channels-title = Resumen del canal

about-channel-stable = Estable

about-channel-stable-desc = Versiones totalmente soportadas; corrige errores sólo en la última versión de Stable menor.

about-channel-star = Estrella (Beta)

about-channel-star-desc = Feature-congelación completa en la rama beta; sólo arreglos de errores y pulir terreno allí.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Compilaciones de previsualización de rápido movimiento; formatos y banderas pueden cambiar entre versiones.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = La construcción de rollos desde la principal, reemplazada en cada empujón, nunca parchear.

about-ecosystem-title = Ecosistema y soporte

about-link-issues = Reportar un error

about-link-crowdin = Traducciones de Crowdin

about-link-cas = casas-crepúsculo en crates.io

about-link-discord = Comunidad de Discord

about-support-title = Soporte voluntario

about-support-desc = TwilightMC es libre de anuncios y sin telemetría: los cosméticos nunca se venden y las contribuciones Ko-fi son voluntarias y van hacia costos futuros de firma de código.

about-security-title = Seguridad y licencias

about-security-desc = Los binarios no están firmados. Verifique las descargas contra checksums.sha256 y las reproduzca desde los flujos de trabajo públicos de GitHub Actions antes de ejecutarse.

about-license-desc = Licencias de varios niveles: cajas de utilidad (incluyendo cajas de ocasión) son Apache-2.0; el lanzador y las cajas de aplicaciones son AGPL-3.0-o posterior.

about-credits-desc = Créditos: Prisma Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin y Twitter Twemoji (CC-BY 4.0); gracias a chery_on_top y mimoji por la inspiración de accesibilidad a ciegos/sordos.

about-credits-discord = Discord de Sabatank

## Java auto-download

settings-java-autodownload-title = Autodescargar Java

settings-java-autodownload-desc = Descargue un JDK/JRE verificado desde proveedores oficiales en la carpeta de Java Runtimes configurada. Las sumas de verificación publicadas se verifican antes de la extracción.

java-download-major = Versión de Java

java-download-action = Descargar e Instalar

java-download-working = Descargando Java { $major}.

java-download-done = Java instalada { $major }: { $path}

java-download-error = Descarga fallida: { $error}

## Launcher Home

settings-crash-title = Informes de fallos anónimos

settings-crash-desc = Desactivado por defecto. Nada se recolecta o se envía en segundo plano. Un fallo abre una vista previa del informe enmendado y usted decide si copiarlo, abrir un asunto o enviarlo.

settings-crash-enabled = Habilitar vistas previas del informe de fallos

settings-crash-prompt = Preguntar antes de enviar un informe de error

settings-crash-endpoint = Reportar punto final

settings-crash-endpoint-hint = endpoint HTTPS opcional usado por el botón Enviar.

settings-crash-saved = Ajustes de reporte de error guardados.

crash-title = Informe de error (anónimo)

crash-warning = Revise cada línea abajo. Nada se envía a menos que haga clic en Enviar.

crash-no-endpoint = Ningún endpoint configurado — copie el informe o abra un problema en su lugar.

crash-disable = No volver a preguntar

crash-copy = Copiar informe

crash-copied = Copiado al portapapeles.

crash-issues = Abrir rastreador de incidencias

crash-send = Enviar informe

## Developer debug protocol

crash-sending = Envío de…

crash-sent = Informe enviado.

crash-error = Error al enviar: { $error}

crash-close = Cerrar

header-back-home = Volver a Inicio

nav-back-home-title = Volver a casa

client-oneclient-attribution = Modpack comunitario por Polyfrost • Obtenido a través de Modrinth

client-oneclient-attribution-polyfrost = Módulo comunitario de Polyfrost • Obtenido desde Polyfrost CDN

client-oneclient-mc-version = Versión de Minecraft

client-oneclient-fetching = Obteniendo versiones de OneClient…

client-oneclient-fetching-detail = Leyendo el catálogo firmado de Modrinth

client-oneclient-refresh = Actualizar catálogo de OneClient

client-oneclient-empty = No hay versiones de OneClient disponibles en este momento.

client-oneclient-install = Instalar y lanzar

client-oneclient-installing = Instalando…

client-oneclient-update = Actualizar y lanzar

client-oneclient-installed = Instalado { $name}

client-twilightmc-client-title = Paquete de modo cliente TwilightMC

client-twilightmc-client-desc = Optimización oficial de vanilla+ y HUD suite

client-twilightmc-client-coming-soon = Próximamente

## Accounts

settings-wallpaper = Fondo de pantalla

settings-wallpaper-desc = Muestra un fondo detrás del lanzador: elige una escena empaquetada o usa tu propia imagen.

settings-wallpaper-none = Ningún fondo

settings-wallpaper-custom = Imagen personalizada

settings-wallpaper-choose-image = Elegir imagen

settings-wallpaper-remove = Eliminar fondo de pantalla

settings-wallpaper-dim = Intensidad de superposición

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Colmillo

settings-wallpaper-preset-ocean = océano

settings-wallpaper-preset-forest = Bosque

settings-emoji-pack = Paquete Emoji

settings-emoji-pack-desc = La obra de arte utilizada para los emoji a través del lanzador. Falta los glifos de regreso a Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Artwork de Twitter · el predeterminado

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google artwork · color plano

emoji-pack-fluent-3d = 3D fluido

emoji-pack-hint-fluent-3d = Artwork de Microsoft · 3D brillante

emoji-pack-fluent-color = Color fluido

emoji-pack-hint-fluent-color = Artwork de Microsoft · color plano

emoji-pack-fluent-flat = Flanco fluido

emoji-pack-hint-fluent-flat = Artwork de Microsoft · plano mínimo

emoji-pack-fluent-high-contrast = Contrast alto fluido

emoji-pack-hint-fluent-high-contrast = Artwork de Microsoft · Contraste en negrita

cas-stats-reflinks = Reflexiona: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Juncciones: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Copias: { $count}

server-tab-overview = Resumen

server-tab-analytics = Analíticas

server-tab-filesystem = Sistema de archivos

server-tab-snapshots = Instantáneas

server-tab-schedules = Horarios

server-tab-resources = Recursos

server-tab-settings = Ajustes

server-tab-activity = Actividad

server-overview-loader = Cargador

server-overview-software = Software

server-overview-version = Versión

server-overview-java = Tiempo de ejecución de Java

server-overview-java-auto = Auto-detectado

server-overview-port = Puerto

server-overview-disk-of = de { $total}

server-overview-recent = Última actividad

server-overview-no-activity = Ninguna actividad registrada aún.

server-analytics-desc = Muestras en vivo mientras se ejecuta el servidor; el historial se mantiene para esta sesión.

server-analytics-cpu = CPU

server-analytics-memory = Memoria (MiB)

server-analytics-disk = Disco

server-analytics-uptime = Actualización

server-analytics-samples = { $count } muestras

server-analytics-avg = media

server-analytics-peak = pico

server-analytics-session = sesión

server-analytics-empty-title = Aún no hay muestras

server-analytics-empty = Inicie el servidor para recoger muestras de CPU en vivo, memoria, disco y tiempo de actividad.

server-snapshots-desc = Ligero `snapshots/` snapshots de punto en tiempo (versión, tamaño, marca de tiempo, nota, difi); distinto de `backups/`.

server-snapshots-create = Crear Instantánea

server-snapshots-created-toast = Instantánea creada.

server-snapshots-empty = No hay instantáneas todavía.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Restaurar { $name } sobre los archivos del servidor actuales?

server-snapshots-restored = Instantánea restaurada — reinicie el servidor para aplicar.

server-snapshots-delete-confirm = ¿Eliminar { $name}?

server-schedules-desc = Tareas recurrientes que el lanzador ejecuta mientras el servidor se está ejecutando.

server-schedules-add = Añadir horario

server-schedules-empty = Aún no hay programas.

server-schedules-action = Accin

server-schedules-command = Enviar comando de consola

server-schedules-snapshot = Crear instantánea

server-schedules-restart = Reiniciar servidor

server-schedules-command-label = Comando de consola

server-schedules-interval = Cada (segundos)

server-schedules-interval-hint = Mínimo 10 segundos.

server-schedules-enabled = Activado

server-schedules-run-now = Ejecutar ahora

server-schedules-executed = Programación ejecutada.

server-schedules-created = Programación añadida.

server-schedules-deleted = Programación eliminada.

server-schedules-needs-command = Introduzca el comando de consola para enviar.

server-schedules-never = Nunca

server-schedules-on = En

server-schedules-off = Apagado

server-schedules-toggle = Cambiar este programa

server-schedules-delete-confirm = ¿Eliminar el programa { $action}?

server-schedules-col-action = Accin

server-schedules-col-interval = Intervalo

server-schedules-col-last = Última ejecución

server-schedules-col-state = Estado

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Programar sólo fuego mientras el servidor está en ejecución.

server-resources-desc = Configuración del servidor visual y los plugins/mods instalados.

server-resources-config = Configuración del servidor

server-resources-port = Puerto

server-resources-max-players = Jugadores máximos

server-resources-motd = MÁS

server-resources-difficulty = Dificultad

server-resources-gamemode = Gamodo

server-resources-online-mode = Modo en línea

server-resources-online-hint = El modo en línea rechaza clientes no autenticados. Desactivarlo necesita AuthMeRecargado.

server-resources-saved = Configuración guardada — reinicie el servidor para aplicar.

server-resources-content = Plugins y mods

server-resources-content-empty = No hay archivos .jar instalados aún.

server-resources-content-hint = Alterna un jar para activarlo o desactivarlo; importa jars reales para añadir contenido.

server-resources-import = Importar .jar

server-resources-imported = { $count } jar(s) importados.

server-resources-enabled = Activado

server-resources-disabled = Deshabilitado

server-resources-folder = Carpeta

server-settings-identity = Identidad del servidor

server-settings-name = Nombre del servidor

server-settings-name-hint = Renombrar mueve la carpeta del servidor — detenga el servidor primero.

server-settings-rename = Renombrar

server-settings-renamed = Servidor renombrado.

server-settings-maintenance = Mantenimiento

server-settings-auto-eula = Auto-aceptar el EULA

server-settings-auto-eula-hint = Escribe eula=true en cada comienzo.

server-settings-orphan-none = Ningún proceso huérfano.

server-settings-orphan-clean = Limpiar huérfano

server-settings-danger = Zona de peligro

server-settings-delete-hint = Elimina el directorio del servidor y todos los archivos dentro del mismo.

server-activity-desc = Registro de auditoría persistente de acciones del lanzador para este servidor (últimas 200 entradas).

server-activity-empty = Ninguna actividad registrada aún.

server-activity-col-time = Hora

server-activity-col-event = Evento

server-activity-col-detail = Detalle

server-activity-refresh = Refrescar

server-activity-started = Servidor iniciado

server-activity-stopped = Servidor detenido

server-activity-killed = Servidor cerrado

server-activity-orphan_cleaned = Huérfano limpiado

server-activity-command = Comando enviado

server-activity-snapshot_created = Instantánea creada

server-activity-snapshot_restored = Instantánea restaurada

server-activity-file_modified = Archivo modificado

server-activity-file_uploaded = Archivo subido

server-activity-schedule_executed = Programación ejecutada

server-activity-schedule_failed = Horario fallido

server-activity-renamed = Servidor renombrado

server-activity-eula = Configuración de EULA cambiada

about-link-tangled = Espejo angulado (sólo lectura)

about-credits-emoji = Artwork Emoj: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) y Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Autodescargar Java...

java-download-vendor = Vendedor

java-download-image-type = Tipo de paquete

nav-home = Inicio

page-home-title = Inicio

page-home-subtitle = Tu biblioteca de un vistazo

home-eyebrow = Lanzador TwilightMC

home-welcome = Bienvenido de nuevo, { $name}

home-welcome-guest = Bienvenido a TwilightMC

home-resume-hint = Tu última sesión: { $name}

home-resume-empty = Escoge una instancia para empezar a reproducir

home-resume-title = Iniciar la instancia reproducida más recientemente

home-resume = Reanudar último jugado

home-recent = Volver a

home-open-library = Abrir biblioteca

home-play = Jugar

home-open = Abrir

home-open-title = Abrir la carpeta de la instancia

home-never-played = Nunca jugado

home-playtime-minutes = { $count } min jugados

home-playtime-hours = { $count } h jugados

home-no-recent = Aún no hay instancias reproducidas recientemente. Agrega una de la biblioteca para empezar.

home-discover = Descubre en Modrinth

home-discover-desc = Proyectos comunitarios de tendencia obtenidos bajo demanda. Sin anuncios, sin patrocinadores.

home-filter-mods = Modos

home-filter-modpacks = Modos

home-discover-loading = Cargando proyectos…

home-discover-offline = Desconectado — Modrinth no pudo ser alcanzado.

home-discover-empty = Nada tendente en este momento.

home-retry = Reintentar

home-install = Instalar

home-installed = Instalado { $name}

home-need-instance = Crea primero una instancia y luego instala mods desde Inicio.

home-view-project = Ver

home-system = Instantánea del sistema

home-servers-card = Servidores y P2P

home-servers-card-desc = Administra tus servidores y conexiones con otros usuarios

home-cas-card = Espacio CAS guardado

home-cas-card-desc = { $size } en la tienda de enlaces compartidos

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Sólo el modo de desarrollador. Estos extremos exponen el estado del lanzador local — enlazarlos a localhost y requieren una clave API antes de exponerlos en cualquier lugar.

settings-dev-debug-http-plain-warning = HTTP simple: el tráfico no está cifrado.

settings-dev-debug-no-auth-warning = Ningún conjunto de claves API: cada llamada local es de confianza.

settings-dev-debug-http-enabled = Activar punto final de depuración HTTP

settings-dev-debug-protocol-port = Puerto

settings-dev-debug-http-tls = Usar TLS

settings-dev-debug-http-bind = Vinculado a 127.0.0.1 de forma predeterminada.

settings-dev-debug-mcp-enabled = Activar endpoint MCP

settings-dev-debug-mcp-port = Puerto MCP

settings-dev-debug-mcp-bind = Vinculado a 127.0.0.1 de forma predeterminada.

settings-dev-debug-require-key = Requiere clave API

settings-dev-debug-no-key = Ninguna clave generada

settings-dev-debug-generate-key = Generar clave

settings-dev-debug-clear-key = Claro

settings-dev-debug-copy-key = Copiar

settings-dev-debug-cert = Certificado

settings-dev-debug-cert-pending = aún no generado

settings-dev-debug-copy-cert = Copiar ruta

settings-dev-debug-scopes = Leer alcances

settings-dev-debug-copy-mcp = Copiar configuración MCP

settings-dev-debug-protocol-refresh = Refrescar

settings-dev-debug-protocol-export = Exportar traza

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = No se han capturado eventos de depuración todavía.

settings-dev-debug-key-generated = Clave API generada.

settings-dev-debug-copied = Copiado al portapapeles.

## Packs

packs-delete-title = Eliminar { $name}

wizard-modrinth-packs = Modrinth Modpacks

wizard-modrinth-search = Buscar modpacks Modrinth…

wizard-technic-packs = Modpacks de Tecnología

wizard-technic-search = Buscar en modpacks Técnicos…

wizard-atlauncher-packs = Modpacks ATLauncher

wizard-atlauncher-search = Buscar modpacks ATLauncher…

wizard-atlauncher-loading = Cargando modpacks ATLauncher…

wizard-atlauncher-empty = Ningún paquete de mods ATLauncher coincide con esta búsqueda.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Alimentar a la Bestia

wizard-ftb-import-only = Los paquetes FTB solo son importados. Descarga el paquete con la aplicación FTB o de la bestia. , luego importar el archivo aquí. TwilightMC no utiliza una clave API FTB.

wizard-ftb-import-action = Importar un paquete FTB

wizard-pack-version = Versión

wizard-pack-install = Instalar

wizard-pack-installing = Instalando…

settings-services-pastebin = Servicio Pastebin

settings-services-pastebin-desc = Registro / bloqueo de carga y compartición opcional. Tipo, URL base y token persisten; la URL base en blanco utiliza el valor predeterminado del servicio.

settings-pastebin-type = Pegar tipo de servicio

settings-pastebin-base-url = URL base

settings-pastebin-token = API token

settings-pastebin-token-placeholder = opcional

settings-services-servers = Servidores de servicio

settings-metadata-server = Servidor de metadatos

settings-metadata-server-desc = Custom Meta v1 base URL; en blanco = cadena predeterminada Mojang/Prism/Freesm failover cadena.

settings-assets-server = Servidor de recursos

settings-fml-libraries-server = Servidor de bibliotecas FML heredado

settings-fml-libraries-server-desc = Custom Legacy Forge/FML libraries base URL (Minecraft 1.5.2 and earlier); blank = default.

settings-user-agent = Agente de usuario

settings-use-default = Usar por defecto

settings-services-api-keys = Claves API

settings-msa-client-id = Autenticación de Microsoft (ID del cliente MSA)

settings-msa-client-id-desc = Anulación personalizada; en blanco = predeterminado incorporado.

settings-modrinth-token = Modrinth (Token Modrinth)

settings-modrinth-token-placeholder = token personal opcional

settings-modrinth-token-desc = Token personal opcional adjunto vía Autorización cuando está configurado; en blanco = sin llave. Nunca se vuelva a mostrar después de guardar.

settings-technic-key = Tecnología (API Técnica / Clave de Plataforma)

settings-technic-api-base = Tecnología API URL base

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Servicios guardados.

wizard-curseforge-packs = Modpacks de CurseForge

wizard-curseforge-search = Buscar modpacks de CurseForge…

wizard-curseforge-keyless = CurseForge necesita una clave API y una integración activada. Configurarla en Ajustes -> Servicios -> Claves API -> CurseForge.

wizard-curseforge-manual-fallback = Abrir en el navegador para descargar manualmente

worlds-browse-curseforge = Navegar por los mundos MalseForge

worlds-curseforge-title = Mundos de MalseForge

worlds-curseforge-notice = Los mundos de CurseForge necesitan activar CurseForge + una clave API. Si un mundo está bloqueado para su distribución, ábrelo en su navegador e importe manualmente.

worlds-curseforge-install = Instalar

worlds-curseforge-blocked = Bloqueado para distribución

worlds-curseforge-installed = Mundo CurseForge instalado.

settings-pastebin-type-custom = Personalizado

platform-custom = Personalizado

platform-import = Importar

platform-atlauncher = Lanzador

platform-curseforge = Forja de maldición

platform-ftb = FTB

platform-modrinth = Modrinto

platform-technic = Tecnología

loader-none = Ninguna

loader-neoforge = NeoForge

loader-forge = Forja

loader-fabric = Tela

loader-quilt = Silenciado

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Limpieza

loader-legacy-fabric = Tela antigua

loader-horizon = Horizón (Rust)

browse-search-worlds-curseforge = Buscar en mundos de CurseForge.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Sólo descargable

browse-worlds-no-downloadable = No hay mundos descargables que coincidan con este filtro.

browse-worlds-searching = Buscando MalseForge.

browse-worlds-files-loading = Cargando archivos del mundo.

browse-worlds-select = Selecciona un mundo para inspeccionarlo.

browse-worlds-files-empty = No hay archivos listados para este mundo.

browse-worlds-file-version = Archivo del mundo

browse-worlds-download-install = Descargar e instalar mundo

browse-worlds-installing = Instalando mundo.

browse-worlds-blocked-fallback = Este mundo está bloqueado para su distribución. Abre la página de CurseForge en tu navegador para descargarlo manualmente.

browse-worlds-open-page = Abrir página de CurseForge

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Bloqueado para distribución

download-stage-downloading = Bajando

download-stage-installing = Instalando

download-stage-resolving = Resolviendo

download-stage-extracting = Extrayendo

edit-components-loader-version = Versión del cargador: { $version}

edit-components-loader-latest = último estable

edit-loader-title = Cambiar cargador de mod

edit-loader-desc = Actualiza los metadatos de esta instancia. Los artefactos del cargador se descargan en el lanzamiento; no se copian archivos ahora.

edit-loader-horizon-note = Horizon es un motor nativo de Rust y no se puede cambiar desde aquí.

edit-select-loader = Mod loader

edit-loader-version = Versión del cargador (vacío = último estable)

edit-loader-save = Aplicar cargador

edit-loader-saving = Aplicando.

edit-loader-saved = Cargador de mods actualizado.

edit-vanilla-title = No hay cargador de mod instalado

edit-vanilla-desc = Las instancias de Vanilla y Horizon no pueden ejecutar mods. Instalar Fabric, Quilt, Forge, NeoForge u otro cargador soportado en Componentes de Versiones, luego volver para añadir mods.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Instalar un cargador de mods antes de descargar mods.

edit-show-incompatible = Mostrar incompatible

edit-sort-enabled = Activado

edit-sort-name = Nombre

edit-sort-version = Versión

edit-sort-size = Tamaño

edit-sort-modified = Modificado

edit-mods-no-match = Ningún mods instalados coincide con este filtro.

edit-mod-actions = Acciones

edit-mod-details = Mod details

edit-mod-enabled = Activado

edit-mod-disabled = Deshabilitado

edit-mod-description-empty = Los metadatos de este mod no llevan descripción.

edit-mod-mc-version = Minecraft

edit-mod-filename = Fichero

edit-mod-incompatible-badge = Incompatible

edit-mod-incompatible-version = Este mod no fue construido para Minecraft { $version}.

edit-select-mod-hint = Seleccione un mod para inspeccionar sus metadatos y activarlo, desactivarlo o eliminarlo.

edit-view-configs = Ver configuraciones

edit-view-configs-title = Abre la carpeta config de la instancia

mod-show-incompatible = Mostrar incompatible

mod-incompatible = Incompatible

mod-incompatible-title = Versión incompatible

mod-incompatible-confirm = Esta versión no coincide con la versión o el cargador de Minecraft de la instancia. ¿Instalar de todos modos?

mod-install-anyway = Instalar de todos modos
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Algunos mods no se pudieron descargar automáticamente

curse-blocked-explain = Estos mods de CurseForge están bloqueados para distribución de terceros o no pueden ser resueltos. Descárgalos en tu navegador, luego TwilightMC instala jars que coincidan en minecraft/mods automáticamente.

curse-blocked-mod-name = Mod

curse-blocked-open = Abrir

curse-blocked-open-all = Abrir todo

curse-blocked-downloads-watcher = Ver la carpeta de descargas para que coincida con los archivos .jar

curse-blocked-watching = Ver descargas

curse-blocked-installed = Instalado

curse-blocked-still-missing = Todavía falta

curse-blocked-exact-url = URL de descarga exacta
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Datos de seguridad por Modgrade

modgrade-view-page = Ver en Modgrade

modgrade-confirmed-malware = Malware confirmado

modgrade-warning = Aviso de seguridad

modgrade-blocked-download = Descarga bloqueada: malware confirmado en esta plataforma

modgrade-not-checked = No comprobado

modgrade-offline = Desconectado: usando datos de seguridad en caché

modgrade-feed-enabled = Canal malware modgrado (sin conexión, telemetría cero)

modgrade-live-lookup-enabled = Búsqueda de proyectos en vivo (opt-in)

modgrade-settings-section = Modificar seguridad

settings-instances-source = Origen del directorio de instancias

settings-instances-source-twilightmc = Directorio TwilightMC

settings-instances-source-prism = Prisma / directorio MultiMC

settings-instances-source-freesm = Directorio Freesm

settings-instances-source-auto = Auto (preferir Prisma/Gratis)

dialog-export-mrpack = Exportar Modrinth pack

filter-mrpack = Modrinth pack (.mrpack)

edit-export-mrpack = Exportar .mrpack

settings-unlocked-secrets = Secretos desbloqueados

settings-unlocked-secrets-desc = Temas secretos que has descubierto.

settings-secret-theme = Tema secreto

easter-egg-unlocked = Tema secreto desbloqueado: { $name}

badapple-title = ¡Manzana!!

badapple-play = Jugar

badapple-pause = Pausa

badapple-reset = Reset

badapple-close = Cerrar

badapple-canvas-label = Mala animación de silueta de Apple

badapple-note = Un tributo monocromático a la silueta. No hay audio incluido.

theme-preset-christmas-dark = Oscuro de Navidad

theme-preset-christmas-light = Luz de Navidad

settings-seasonal-theme = Tema estacional (Navidad automática en diciembre)

settings-seasonal-theme-desc = Cambia automáticamente a Navidad Oscuro o Luz durante diciembre.

settings-seasonal-enabled = Tema de temporada activado.

settings-seasonal-disabled = Tema de temporada desactivado.

settings-december-banner = Es Diciembre — pruebe Navidad Oscuro / Luz?

settings-december-apply = Aplicar tema de Navidad

settings-december-dismiss = Descartar
# Version Components (Prism-style component stack)

vc-loading = Cargando componentes.

vc-filter-placeholder = Filtrar componentes.

vc-col-name = Nombre

vc-col-version = Versión

vc-col-type = Tipo

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mapeo intermedio

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Personalizado

vc-badge-custom = Personalizado

vc-badge-disabled = Deshabilitado

vc-toggle-enabled = Activado

vc-saved = Componente guardado.

vc-removed = Componente eliminado.

vc-customized = Componente personalizado en un parche local.

vc-reverted = Parche local revertido.

vc-version-changed = Versión establecida a { $version}.

vc-patch-saved = Parche guardado.

vc-added = Componente añadido.

vc-jarmod-added = Mod Jar añadido.

vc-install-loader = Instalar cargador...

vc-change-version = Cambiar versión...

vc-move-up = Subir

vc-move-down = Mover abajo

vc-remove = Eliminar

vc-customize = Personalizar

vc-revert = Revertir

vc-edit-json = Editar JSON...

vc-add-empty = Añadir vacío...

vc-add-jarmod = Añadir a Minecraft.jar...

vc-download-all = Descargar todo

vc-reload = Reload

vc-apply = Aplicar

vc-add = Añadir

vc-loader-installed = Cargador instalado.

vc-loader-note = Los mapeos intermedios y LWJGL se añaden automáticamente cuando sea necesario.

vc-mapping-version = Versión intermedia (vacío = coincidir con Minecraft)

vc-mapping-version-hint = emparejar Minecraft

vc-change-version-title = Cambiar versión: { $name}

vc-version-search = Buscar versiones.

vc-version-manual = O introduzca una versión manualmente.

vc-no-versions = No se encontraron versiones.

vc-type-release = Liberar

vc-type-snapshot = Snapshot

vc-type-old-beta = Beta antigua

vc-type-old-alpha = Alfa antigua

vc-recommended = recomendado

vc-detail-kind = Amabilidad

vc-detail-local-patch = Parche local

vc-detail-requires = Requiere

vc-edit-json-hint = Editando los parches locales/<uid>.json sobreescribiendo. UID no se puede cambiar.

vc-empty-name = Nombre del componente

vc-download-all-done = Componentes obtenidos { $count}.

vc-detail-provenance = Provenza

vc-provenance-upstream = Meta superior

vc-detail-conflicts = Conflictos

common-copied = Copiado

server-copy-failed = No se pudo copiar

server-state-crashed = Bloqueado

server-section-minecraft = Minecraft

server-tab-software = Software

server-tab-plugins = Plugins

server-address = Dirección del servidor

server-backups-open = Abrir

server-snapshots-note = Nota

server-snapshots-meta = Versión / archivos

server-snapshots-created = Instantánea creada.

server-software-desc = Cambiar, actualizar, downgrade, o reinstalar el software del servidor y la versión de Minecraft en su lugar. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` y `eula.txt` se conservan.

server-software-current = Actual

server-software-label = Software del servidor

server-software-version = Versión de Minecraft

server-software-loader-version = Versión del cargador (opcional)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` son preservados; el artefacto stale es reresuelto.

server-software-blocked-running = Detener el servidor antes de cambiar el software.

server-software-applying = Aplicando.

server-software-apply = Aplicar software

server-software-updated = Software del servidor actualizado.

server-plugins-desc = Administra `.jar`s en `plugins/` (Paper/Purpur/Velocity) o `mods/` (Fabric/Forge/NeoForge); habilita/deshabilita (`.jar.disabled`), sube, elimina y haz un clic en instalar desde Modrinth. Modgrade safety checked.

server-plugins-add-local = Subir .jar

server-plugins-empty = No hay plugins/mods instalados.

server-plugins-added = Plugin añadido.

server-plugins-installed = Plugin instalado.

server-plugins-delete-confirm = ¿Eliminar { $name}?

server-plugins-enable = Activar

server-plugins-disable = Desactivar

server-plugins-search-placeholder = Buscar plugins / mods Modrinth...

server-plugins-no-results = Sin resultados.

server-plugins-install = Instalar

server-stop = Parar

security-passed = Seguro / Pasado

security-warning = Advertencia

security-confirmed-malware = Malware confirmado

security-unverified = No verificado / Purgado

security-not-checked = No comprobado

security-scan-safety = Escanear seguridad

security-scan-plugins-safety = Escanear seguridad de plugins

security-scanning = Escaneando.

security-scanned = Escaneo de seguridad completo.

security-scan-failed = Escaneo fallido.

security-attribution = Datos de seguridad por Modgrade.

security-section = Seguridad y exploración de malware

security-offline-note = El feed malware.json sin conexión utiliza cero telemetría por mod; búsqueda en vivo sólo consulta IDs públicos Modrinth/CurseForge o hash de archivo seleccionado cuando se activa.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Verificación de hash Modrinth (version_file SHA-1)

security-block-malware = El malware confirmado no puede ser descargado.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java y memoria

inst-settings-tab-window = Ventana y consola

inst-settings-tab-env = Entorno y Comandos

inst-settings-tab-notes = Notas

inst-settings-override = Anular ajustes globales

inst-settings-reset = Restablecer valores por defecto globales

inst-settings-save = Guardar ajustes

inst-settings-saved = Configuración de instancia guardada.

inst-settings-reset-done = Instancia anula el restablecimiento de los valores predeterminados globales.

inst-settings-loading = Cargando ajustes de la instancia...

inst-settings-save-failed = No se pudo guardar la configuración de la instancia.

inst-settings-using-global = Usando la configuración global del lanzador.

inst-settings-java-title = Instalación de Java

inst-settings-java-select = Java Runtime descubierto

inst-settings-java-auto = Autodetectar / Global por defecto

inst-settings-java-path = Ejecutable Java personalizado

inst-settings-java-path-placeholder = Ruta al ejecutable javaw / java

inst-settings-java-browse = Navegar...

inst-settings-java-skip-compat = Omitir comprobación de compatibilidad de Java

inst-settings-memory-title = Colector de memoria y basura

inst-settings-memory-min = Memoria mínima (MiB)

inst-settings-memory-max = Memoria máxima (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Por defecto

inst-settings-gc-auto = Auto

inst-settings-gc-zgc = ZGC generacional

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = G1GC de Aikar

inst-settings-gc-custom = Personalizado

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Aplicación de argumento

inst-settings-jvm-mode-replace = Reemplazar argumentos JVM globales

inst-settings-jvm-mode-append = Añadir a argumentos JVM globales

inst-settings-jvm-args-placeholder = ej. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Ventana del juego

inst-settings-window-maximized = Iniciar maximizado / pantalla completa

inst-settings-window-width = Ancho de Ventana (px)

inst-settings-window-height = Altura de Ventana (px)

inst-settings-console-title = Consola y cuenta

inst-settings-console-inherit = Heredar global

inst-settings-console-yes = Sí

inst-settings-console-no = Nu

inst-settings-show-console = Mostrar consola mientras se ejecuta

inst-settings-auto-close-console = Cierre automático de la consola al salir del juego de forma limpia

inst-settings-account-label = Cuenta preferida

inst-settings-account-global = Usar una cuenta global activa

inst-settings-env-title = Variables de entorno

inst-settings-env-desc = Variables de entorno personalizadas pasadas al proceso hijo de Minecraft.

inst-settings-env-key = Nombre variable

inst-settings-env-value = Valor

inst-settings-env-add = Añadir variable

inst-settings-env-empty = No hay variables de entorno definidas por instancia.

inst-settings-commands-title = Comandos de lanzamiento y Hooks

inst-settings-commands-warning = Nota de seguridad: Los comandos de envoltorio, pre-lanzamiento y post-salida se ejecutan directamente con sus privilegios de usuario locales. Sólo introduzca comandos en los que confíe.

inst-settings-wrapper-cmd = Comando de envoltorio

inst-settings-wrapper-placeholder = ej. gamemoderun o mangohud --dlsym

inst-settings-prelaunch-cmd = Comando de pre-lanzamiento

inst-settings-prelaunch-placeholder = Ejecuta antes de iniciar Minecraft (no cero aborta el lanzamiento)

inst-settings-postexit-cmd = Comando Post-exit

inst-settings-postexit-placeholder = Ejecutar después de salir de Minecraft

inst-settings-commands-vars-hint = Variables disponibles: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Notas de Instancia

inst-settings-notes-desc = Notas personales, recordatorios de modpack o direcciones del servidor para esta instancia.

inst-settings-notes-placeholder = Escribe notas para esta instancia...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Optimizar y deduplicar automáticamente después de la instalación

cas-auto-deduplicate-desc = Ejecuta la no bloqueo de fondo deduplicación de mods/, resourcepacks/, y shaderpacks/ en el almacén CAS global cada vez que se habilita el enlace de copia cero.

security-partly-checked = Parcialmente verificado

security-modgrade-lookup = Búsqueda de Modgrade

security-modgrade-lookup-title = Ejecutar comprobación API de Búsqueda de Modgrade Project

security-modgrade-looking-up = Buscando...

security-modgrade-lookup-done = Búsqueda de Modgrade completada ({ $count } elemento(s) marcado).

security-modgrade-lookup-failed = La búsqueda de Modgrade falló.

security-modgrade-view-page = Ver en Modgrade
