const r=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Cancelar\r
\r
common-save = Guardar\r
\r
common-close = Cerrar\r
\r
common-open = Abrir\r
\r
common-reset = Reset\r
\r
common-restore = Restaurar\r
\r
common-delete = Eliminar\r
\r
common-clear = Claro\r
\r
common-copy = Copiar\r
\r
common-rename = Renombrar\r
\r
common-back = Atrás\r
\r
common-next = Siguiente\r
\r
common-add = Añadir\r
\r
common-retry = Reintentar\r
\r
common-refresh = Refrescar\r
\r
common-loading = Cargando…\r
\r
common-unknown = desconocido\r
\r
common-none = ninguno\r
\r
common-on = en\r
\r
common-off = apagado\r
\r
common-active = Activo\r
\r
common-default = por defecto\r
\r
common-custom = costumbre\r
\r
common-ok = Ok\r
\r
backend-unavailable = El backend de Tauri no está disponible en esta vista previa.\r
\r
app-document-title = CrepúsculoMC\r
\r
## Alerts and toasts\r
\r
alert-title = Alerta\r
\r
alert-cancel = Cancelar\r
\r
alert-ok = Ok\r
\r
toast-dismiss = Clic para descartar\r
\r
toast-region-label = Notificaciones\r
\r
toast-logs-copied = Registros copiados al portapapeles.\r
\r
toast-copy-failed = Copia fallida: { $error}\r
\r
toast-launch-failed = Error al lanzar: { $error}\r
\r
toast-renamed = Renombrado a { $name}.\r
\r
toast-rename-failed = Renombrar fallido: { $error}\r
\r
toast-exported-twpack = { $name } exportado como .twpack.\r
\r
toast-export-failed = Exportación fallida: { $error}\r
\r
toast-shortcut-created = Acceso directo creado: { $path}\r
\r
toast-shortcut-failed = Falló el acceso directo: { $error}\r
\r
## Application shell\r
\r
app-name = CrepúsculoMC\r
\r
app-channel = Beta\r
\r
app-version = CrepúsculoMC { $version}\r
\r
nav-instances = Instancias\r
\r
nav-servers = Servidores y P2P\r
\r
nav-downloads = Descargas\r
\r
nav-settings = Ajustes\r
\r
nav-accounts = Cuentas\r
\r
nav-add-instance = Añadir instancia\r
\r
nav-manage-accounts = Administrar cuentas\r
\r
nav-manage-signin = administrar e iniciar sesión\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Colapsar barra lateral\r
\r
nav-back-instances-title = Volver a la biblioteca de instancia\r
\r
mode-launcher = Lanzador\r
\r
mode-client = Cliente\r
\r
status-ready = Listo\r
\r
status-launching = Ejecutando { $name }…\r
\r
status-launching-server = Ejecutando { $name } → { $server }…\r
\r
status-launching-world = Ejecutando { $name } → mundo "{ $world }"…\r
\r
status-launch-failed = Falló el lanzamiento\r
\r
status-modpack-installed = Modpack instalado.\r
\r
status-instance-trash = Instancia movida a la papelera.\r
\r
status-instance-deleted = Instancia eliminada.\r
\r
status-moved-group = Se movió { $name } a { $group}.\r
\r
status-ungrouped = { $name } está desagrupado.\r
\r
status-copied = Copiado { $name}.\r
\r
status-copy-failed = Copia fallida: { $error}\r
\r
status-renamed = Renombrado { $name } a { $newName}.\r
\r
status-exported = Exportado a { $path}.\r
\r
status-packing = Pagando con 7z…\r
\r
status-shortcut-created = Acceso directo creado: { $path}\r
\r
status-instance-created = Instancia { $name } creada.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Selector de archivos no disponible en esta compilación.\r
\r
status-java-saved = Configuración de Java guardada.\r
\r
status-folders-updated = Carpetas actualizadas.\r
\r
status-staging-cleaned = Staging limpiado.\r
\r
page-instances-title = Instancias\r
\r
page-instances-subtitle = Tu biblioteca: abre el asistente o suelta un paquete.\r
\r
page-servers-title = Servidores y P2P\r
\r
page-servers-subtitle = Crea y ejecuta servidores locales con el túnel Minekube Connect.\r
\r
page-downloads-title = Descargas\r
\r
page-downloads-subtitle = Descarga directa tierra en un hito posterior.\r
\r
header-back-instances = Volver a instancias\r
\r
action-add-instance = Añadir instancia\r
\r
action-instance-folder = Carpeta de instancia\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Ajustes\r
\r
filter-instances = Filtrar instancias…\r
\r
console-title = Canalizador de Consola (Registros en Tiempo Real)\r
\r
console-running = corriendo\r
\r
console-clear = Claro\r
\r
console-copy = Copiar\r
\r
console-kill = Matar\r
\r
console-hide = Ocultar\r
\r
console-collapse = Consola de colapso\r
\r
console-expand = Expandir consola\r
\r
console-collapse-short = Colapso\r
\r
console-kill-title = Mata el proceso del juego\r
\r
console-empty = La salida del juego aparece aquí una vez que inicias.\r
\r
console-kill-requested = matar solicitado\r
\r
console-exit-code = Launcher descubrió que el proceso había terminado, con código de salida { $code }, o 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Instancias\r
\r
grid-no-match = Ninguna instancia coincide con "{ $query}".\r
\r
grid-empty-title = Aún no hay instancias\r
\r
grid-empty-body = Crea una desde una lista de versiones, o suelta un .mrpack / .twpack en el asistente.\r
\r
grid-add = Añadir instancia\r
\r
instance-never-played = Nunca jugado\r
\r
instance-menu = Menú\r
\r
instance-play = Jugar\r
\r
instance-edit = Editar instancia\r
\r
instance-open-folder = Abrir carpeta\r
\r
instance-view-logs = Ver registros\r
\r
instance-delete = Eliminar\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, última vez jugada en { $date }, total jugado para { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } instalados\r
\r
instance-name = Nombre de instancia\r
\r
## Instance context panel\r
\r
ctx-aria = Detalles de la instancia seleccionada\r
\r
ctx-close-title = Cerrar panel (Esc)\r
\r
ctx-close-aria = Borrar selección y cerrar el panel de instancia\r
\r
ctx-change-icon-title = Cambiar icono de instancia\r
\r
ctx-change-icon-aria = Cambiar el icono de esta instancia\r
\r
ctx-rename-title = Renombrar instancia\r
\r
ctx-rename-aria = Renombrar instancia\r
\r
ctx-group = Grupo\r
\r
ctx-launch-title = Iniciar { $name}\r
\r
ctx-launch-running = Un juego ya se está ejecutando\r
\r
ctx-kill-title = Detener el juego en ejecución\r
\r
ctx-change-group-title = Mover esta instancia a otro grupo\r
\r
ctx-group-none = Ningún grupo\r
\r
ctx-new-group = Nuevo grupo…\r
\r
ctx-add-group = Añadir\r
\r
ctx-folder-title = Abre la carpeta de instancia\r
\r
ctx-folder-unknown = Almacenamiento desconocido\r
\r
ctx-export-zip-title = Exportar esta instancia como un .zip\r
\r
ctx-export-twpack-title = Exportar esta instancia como un .twpack comprimido (7z)\r
\r
ctx-copy-title = Clonar esta instancia\r
\r
ctx-shortcut-title = Crear un acceso directo de escritorio que lance esta instancia\r
\r
action-launch = Iniciar\r
\r
action-kill = Matar\r
\r
action-edit = Editar\r
\r
action-change-group = Cambiar grupo\r
\r
action-folder = Carpeta\r
\r
action-export = Exportar\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Copiar\r
\r
action-delete = Eliminar\r
\r
action-shortcut = Crear acceso directo\r
\r
action-rename = Renombrar\r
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
client-no-account = Ninguna cuenta seleccionada\r
\r
client-no-account-body = Elige o crea una cuenta para ver a tu personaje aquí.\r
\r
client-open-accounts = Abrir gestor de cuentas\r
\r
client-skin-title = Intercambiar la piel PNG\r
\r
client-cape-title = Intercambiar el PNG del cabo\r
\r
client-reset-title = Volver a la apariencia predeterminada\r
\r
client-skin = Piel…\r
\r
client-cape = Cabo…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Inicio rápido\r
\r
client-no-instances = Aún no hay instancias\r
\r
client-console-title = Abrir el cajón de consola\r
\r
client-console = Consola\r
\r
client-launch = JUEGO DE LAUNCH\r
\r
client-game-running = RECOMPENDANDO…\r
\r
client-no-instance = no hay instancia seleccionada\r
\r
client-my-servers = Mis servidores\r
\r
client-servers-note = sólo tú decides qué vidas aquí\r
\r
client-join = Unirse\r
\r
client-join-title = Únete a { $address } con { $instance}\r
\r
client-remove-pin = Eliminar de mis servidores\r
\r
client-no-pins = Aún no hay servidores fijos, añade uno a continuación.\r
\r
client-pin-name = Nombre\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = Fijar\r
\r
client-pin-invalid = La dirección debe ser un nombre de host (opcionalmente host:port).\r
\r
accounts-overview = Resumen\r
\r
accounts-add = Añadir cuenta\r
\r
accounts-saved = Cuentas guardadas\r
\r
accounts-sections-aria = Secciones de clientes\r
\r
accounts-overview-title = Vista general de la cuenta\r
\r
accounts-overview-desc = El personaje lanza el uso, con la capa exterior del sombrero/quete incluida.\r
\r
accounts-preview-title = Vista previa { $name}\r
\r
accounts-active-badge = ACTIVO\r
\r
accounts-uuid = Perfil UUID\r
\r
accounts-skin-source = Fuente de piel\r
\r
accounts-cape = Cabo\r
\r
accounts-renewable = Token renovable\r
\r
accounts-skin-default = por defecto (Steve/Alex)\r
\r
accounts-skin-custom = skin personalizado\r
\r
accounts-cape-custom = capa personalizada\r
\r
accounts-none = ninguno\r
\r
accounts-token-yes = sí — refresco silencioso disponible\r
\r
accounts-token-no = no\r
\r
accounts-empty-title = Aún no hay cuentas\r
\r
accounts-empty-body = Añada un perfil sin conexión, inicie sesión con Ely.by o Microsoft, o apunte a cualquier servidor Yggdrasil personalizado — todo vive en la sección Agregar cuenta.\r
\r
accounts-add-one = Añadir una cuenta\r
\r
accounts-add-title = Añadir cuenta\r
\r
accounts-add-desc = Perfiles sin conexión, Ely.by (código de navegador o dispositivo), Microsoft y servidores Yggdrasil personalizados.\r
\r
accounts-saved-title = Cuentas guardadas\r
\r
accounts-saved-desc = Establece el perfil activo, renueva las fichas de forma silenciosa, edite skins — o elimine las cuentas.\r
\r
account-type-offline = Desconectado\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Piel y capa\r
\r
account-refresh-title = Renovar silenciosamente el token de esta cuenta\r
\r
account-refreshing = Actualizando…\r
\r
account-refresh = Actualizar token\r
\r
account-set-active = Establecer activo\r
\r
account-remove = Eliminar\r
\r
accounts-remove-confirm-title = Eliminar { $name}?\r
\r
accounts-remove-confirm = Esta cuenta y sus datos guardados se eliminarán del lanzador. Puedes añadirlo de nuevo más tarde.\r
\r
accounts-removed = Cuenta eliminada\r
\r
account-no-accounts = Aún no hay cuentas — añade una anterior.\r
\r
account-skin-label = Piel:\r
\r
account-cape-label = Cabo:\r
\r
account-editor-save = Guardar\r
\r
account-editor-clear = Claro\r
\r
choose-skin = Elige un PNG de skin\r
\r
choose-cape = Elegir un PNG de capa\r
\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = Desconectado\r
\r
signin-tab-elyby = Ely.by\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = Personalizado\r
\r
signin-offline-placeholder = Nombre de usuario sin conexión (3-16 letras, dígitos, _)\r
\r
signin-offline-uuid = Vista previa de UUID de JVM:\r
\r
signin-offline-note = No hay contraseña, no hay validación — el juego se ejecuta como este nombre de usuario con un UID sin conexión determinista.\r
\r
signin-add = Añadir\r
\r
signin-ms = Iniciar sesión con Microsoft\r
\r
signin-ms-note = Un código de dispositivo abre el inicio de sesión en microsoft.com/link — ninguna contraseña entra en el lanzador.\r
\r
signin-requesting = Solicitando un código…\r
\r
signin-enter-code = Introduzca este código en\r
\r
signin-device-code = Código del dispositivo\r
\r
signin-copied = Copiado\r
\r
signin-copy-code = Copiar código\r
\r
signin-restart = Reiniciar\r
\r
signin-waiting = Esperando a que termines de iniciar sesión en…\r
\r
signin-signed-in = Conectado - cuenta guardada.\r
\r
signin-ely-done = Iniciado sesión - la cuenta Ely.by está guardada y activa.\r
\r
signin-another = Iniciar sesión en otra cuenta\r
\r
signin-ely-title = Iniciar sesión con Ely.by\r
\r
signin-ely-browser = Iniciar sesión con el navegador (recomendado)\r
\r
signin-ely-waiting = Esperando al navegador…\r
\r
signin-ely-browser-note = Abre account.ely.by en su navegador y regresa automáticamente — ninguna contraseña entra en el lanzador.\r
\r
signin-ely-device = Usar un código de dispositivo en su lugar\r
\r
signin-ely-open = Abrir página\r
\r
signin-ely-classic = Inicio de sesión clásico (retrocedido) — nombre de usuario y contraseña\r
\r
signin-ely-classic-note = Su piel, cabo y UUID vienen directamente de Ely.by. Launches inyecta el agente authlib-injector verificado SHA-256 dirigido a authserver.ely.by — no hay URL que configurar.\r
\r
signin-username-email = Ely.by nombre de usuario o email\r
\r
signin-password = Contraseña\r
\r
signin-signing-in = Iniciar sesión en…\r
\r
signin-sign-in = Iniciar sesión\r
\r
signin-custom-url = URL del servidor (authlib-injector)\r
\r
signin-custom-username = Nombre de usuario (3-16 letras, dígitos, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = PNG:\r
\r
signin-add-custom = Añadir cuenta personalizada\r
\r
signin-custom-note = El lanzador auto-obtiene el agente authlib-injector verificado SHA-256 en <shared>/libraries/ en el próximo lanzamiento de esta cuenta.\r
\r
## Settings\r
\r
settings-sections-aria = Secciones de configuración\r
\r
settings-back-title = Volver a la biblioteca de instancia\r
\r
settings-appearance = Apariencia\r
\r
settings-java = Java y memoria\r
\r
settings-horizon = Motor Horizon\r
\r
settings-storage = Carpetas\r
\r
settings-api = Servicios\r
\r
settings-accessibility = Accesibilidad\r
\r
settings-about = Acerca de y actualizaciones\r
\r
settings-accounts-title = Abrir la página de cuentas dedicada\r
\r
settings-appearance-title = Apariencia\r
\r
settings-appearance-desc = Modo de tema y el acento que vuelve a colorear todo el lanzador.\r
\r
settings-theme = Tema\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Tierra oscura\r
\r
settings-light-ground = Callejón claro\r
\r
settings-accent = Color de acento\r
\r
settings-icon-pack = Paquete de iconos\r
\r
settings-icon-pack-desc = El conjunto de glifos usado a través del lanzador. Fluente (Auto) sigue el tema.\r
\r
pack-hint-fluent-auto = Fluente Freesm · sigue el tema\r
\r
pack-hint-fluent = Fluente libre · tinta ligera\r
\r
pack-hint-fluent_dark = Fluente libre · tinta blanca\r
\r
pack-hint-breeze_dark = Prisma · Brisa de KDE oscura\r
\r
pack-hint-breeze_light = Prisma · Luz de brisa KDE\r
\r
pack-hint-pe_colored = Prisma · PE a todo color\r
\r
pack-hint-twemoji = Glifos emoji · la apariencia clásica\r
\r
theme-preset-twilight-dark = Crepúsculo Oscuro\r
\r
theme-preset-twilight-light = Luz Crepuscular\r
\r
theme-preset-catppuccin-latte = Catpuccin latte\r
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
theme-preset-gruvbox-dark = Gruvbox Oscuro\r
\r
theme-preset-gruvbox-light = Luz Gruvbox\r
\r
theme-preset-high-contrast = Alto contrato\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Luz fluida\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Brisa oscura\r
\r
icon-pack-breeze_light = Luz de brisa\r
\r
icon-pack-pe_colored = Prisma PE colorado\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Crear un tema personalizado\r
\r
settings-custom-theme-desc = Construye tu propia paleta; vive en este navegador y se une a la cuadrícula anterior.\r
\r
settings-theme-name = Nombre del tema\r
\r
settings-ground-type = Tipo de suelo\r
\r
settings-dark = Oscuro\r
\r
settings-light = Claro\r
\r
settings-token-bg1 = Lona\r
\r
settings-token-bg2 = Superficie\r
\r
settings-token-bg3 = Sutil\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Texto\r
\r
settings-token-fg2 = Texto silenciado\r
\r
settings-token-accent1 = Acento\r
\r
settings-token-accent2 = Acto de estrella\r
\r
settings-token-color-label = { $label } color\r
\r
settings-token-hex-label = { $label } hexadecimal\r
\r
settings-clone-theme = Clonar tema activo\r
\r
settings-save-theme = Guardar tema\r
\r
settings-import-export = Importar / exportar\r
\r
settings-theme-json = Pegar un tema JSON exportado aquí\r
\r
settings-export-draft = Exportar borrador\r
\r
settings-import-json = Importar desde JSON\r
\r
settings-clone-title = Copia los colores del tema activo en el constructor\r
\r
settings-export-title = Escribe el borrador del constructor en el campo\r
\r
settings-import-title = Guarda el JSON en el campo como un tema personalizado y lo aplica\r
\r
settings-custom-loaded = Cargado los tokens del tema activo — ajuste y guarde.\r
\r
settings-theme-saved = Guardado "{ $name}".\r
\r
settings-theme-deleted = Tema eliminado.\r
\r
settings-theme-exported = Tema JSON escrito a continuación — cópielo para compartir.\r
\r
settings-theme-expected = Se esperaba un objeto de tema.\r
\r
settings-theme-imported = Importado "{ $name}".\r
\r
settings-theme-import-failed = Importación fallida: { $error}\r
\r
settings-delete-theme = Eliminar { $name}\r
\r
settings-language = Idioma\r
\r
settings-language-desc = Elija el idioma del lanzador. Los cambios se aplican inmediatamente.\r
\r
language-en-US = Inglés (US)\r
\r
language-vi-VN = Visión de Tie�ng (En progreso)\r
\r
settings-language-translations-title = Ayuda a traducir TwilightMC\r
\r
settings-language-fluent-desc = Todas las cadenas son archivos .ftl fluidos del proyecto en locales/<lang>/main.ftl. Las traducciones están dirigidas por la comunidad en Crowdin, los idiomas que faltan vuelven al inglés.\r
\r
settings-crowdin = Traducir en Crowdin\r
\r
settings-java-title = Java y memoria\r
\r
settings-java-desc = Qué JVM ejecuta el juego y cuánta memoria consigue.\r
\r
settings-java-runtime = Tiempo de ejecución de Java\r
\r
settings-java-auto = Auto-descubrimiento (recomendado)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Personalizado — { $path}\r
\r
settings-java-probing = Probando raíces del sistema…\r
\r
settings-java-none = No se han detectado tiempos de ejecución.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Navegar / Añadir Java personalizado…\r
\r
settings-java-checking = Comprobando…\r
\r
settings-java-apply = Aplicar\r
\r
settings-java-active = Tiempo de ejecución activo:\r
\r
settings-java-auto-lower = autodescubrimiento\r
\r
settings-java-not-applied = (selección no aplicada aún)\r
\r
settings-java-added = Java { $major } añadido ({ $version})\r
\r
settings-java-applied = Aplicado. Los lanzamientos usarán este tiempo de ejecución.\r
\r
settings-java-reverted = Revertido en autodescubrimiento.\r
\r
settings-java-active-badge = activo\r
\r
settings-memory-title = Asignación de memoria\r
\r
settings-memory-hint = 0 = launcher por defecto. Recomendado: 2048–4096.\r
\r
settings-save-java = Guardar configuración de Java\r
\r
settings-gc-preset = Preajuste de Colector de Basura\r
\r
settings-gc-default = Por defecto (JVM por defecto)\r
\r
settings-gc-auto = Auto (inteligente)\r
\r
settings-gc-zgc = ZGC generacional\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = G1GC de Aikar\r
\r
settings-gc-custom = Personalizado\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Vista previa de banderas JVM en vivo\r
\r
settings-gc-badge-15plus = Java 15 +\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Seleccione un ejecutable de Java\r
\r
filter-java = Java\r
\r
settings-horizon-title = Motor Horizon\r
\r
settings-horizon-desc = El motor de Rust nativo. Instancias creadas con el cargador Horizon ejecutan vainilla mundos sin JVM; el lanzador descarga y verifica los activos de Mojang en la tienda compartida antes de cada lanzamiento. El binario nunca está empaquetado — apunte el lanzador a su propia compilación.\r
\r
settings-horizon-store = Recursos/ + activos/objetos/…\r
\r
settings-horizon-binary = binario horizonte\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (vacío = no configurado)\r
\r
settings-horizon-browse = Navegar…\r
\r
settings-horizon-save = Guardar\r
\r
settings-horizon-configured = Configurado\r
\r
settings-horizon-not-configured = No configurado\r
\r
settings-horizon-missing = (archivo no encontrado)\r
\r
settings-horizon-saved = Guardado. Las instancias horizontales se lanzarán con este binario.\r
\r
settings-horizon-cleared = Limpiado. Las instancias horizontales no pueden lanzarse hasta que se establezca un binario.\r
\r
settings-horizon-contract = Contrato de lanzamiento:\r
\r
settings-horizon-contract-note = La salida horizontal se transmite en el cajón de la consola; detener el motor utiliza la misma matanza del árbol de procesos que las instancias de Java.\r
\r
settings-horizon-contract-line = horizonte-cliente --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Detectar instalado\r
\r
settings-horizon-detected = Versiones detectadas\r
\r
settings-horizon-none-detected = No se encontró compilación local.\r
\r
settings-horizon-use = Usar\r
\r
settings-horizon-releases = Versiones disponibles\r
\r
settings-horizon-latest = Último estable\r
\r
settings-horizon-install = Instalar versión\r
\r
settings-horizon-installed = Instalado { $tag }. Ahora es el binario de Horizon activo.\r
\r
settings-horizon-no-platform = No existe una versión publicada para esta plataforma.\r
\r
dev-mode-unlocked = Modo desarrollador desbloqueado.\r
\r
settings-dev-title = Desarrollador\r
\r
settings-dev-desc = Herramientas avanzadas de diagnóstico y depuración para desarrolladores de lanzadores y mod. Los cambios aquí afectan a cada lanzamiento de JVM.\r
\r
settings-dev-hint = Versión de TwilightMC\r
\r
settings-dev-mode = Modo desarrollador\r
\r
settings-dev-mode-desc = Revela las herramientas del desarrollador y habilita el acceso directo del inspector de WebView (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modificando y depurando\r
\r
settings-dev-jdwp = Depurador JDWP (lanzamientos JVM)\r
\r
settings-dev-jdwp-port = Puerto JDWP\r
\r
settings-dev-mixin = Exportación de depuración de Mixin + registro detallado\r
\r
settings-dev-filesystem = Diagnóstico CAS y sistema de archivos\r
\r
settings-dev-symlinks = Enlaces simbólicos sin privilegios\r
\r
settings-dev-symlinks-na = No aplicable en esta plataforma\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Estrategia de enlace\r
\r
settings-dev-refresh = Actualizar diagnóstico\r
\r
settings-dev-storage = Almacenamiento y escenario\r
\r
settings-dev-inspect-config = Inspeccionar twilight_config.json\r
\r
settings-dev-config-title = Configuración del lanzador Raw\r
\r
settings-dev-close = Cerrar\r
\r
dev-actions-title = Acciones del desarrollador\r
\r
dev-copy-command = Copiar comando Raw Launch\r
\r
dev-copy-id = Copiar instancia ID / Slug\r
\r
dev-copy-path = Copiar ruta de almacenamiento\r
\r
dev-copied-command = Comando de inicio Raw copiado.\r
\r
dev-copied-id = ID de instancia copiado.\r
\r
dev-copied-path = Ruta de almacenamiento copiada.\r
\r
settings-choose-horizon = Seleccione el binario del motor Horizon\r
\r
filter-executable = Ejecutable\r
\r
settings-folders-title = Carpetas\r
\r
settings-folders-desc = Donde viven las instancias, bibliotecas, mods y descargas. Las entradas en blanco mantienen el valor predeterminado bajo la carpeta de datos de la aplicación.\r
\r
cas-title = CAS Global y enlaces de copia cero\r
\r
cas-desc = Una tienda dirigida al contenido compartido (estilo uv) deduplica los tarros de mod a través de las instancias mientras que el lanzamiento sigue funcionando — enlaces de mods desde el CAS en lugar de duplicar.\r
\r
cas-enable = Usar links/symlinks/junctions CAS\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = Tamaño CAS: { $size}\r
\r
cas-refresh = Refrescar\r
\r
cas-optimize = Optimizar y Deduplicar instancias\r
\r
cas-done-deduplicate = Optimizado { $files } archivo(s) — reclaimed { $size}.\r
\r
cas-gc = Limpiar caché no usada (GC)\r
\r
cas-done-gc = { $count } blob(s) sin usar CAS ({ $size } reclaimed).\r
\r
settings-app-data = Carpeta de datos de app\r
\r
settings-open-app-data = Abrir la carpeta de datos de la aplicación en el explorador de archivos\r
\r
settings-folder-default = (por defecto)\r
\r
settings-folder-custom = (personalizado)\r
\r
settings-folder-reset-title = Volver al subdirectorio de aplicación-datos por defecto\r
\r
settings-folder-pick = Escoge un directorio\r
\r
settings-folder-open = Abrir esta carpeta en el explorador de archivos\r
\r
settings-staging = Estableciendo: { $path}\r
\r
settings-purge = Purgar staging\r
\r
settings-purge-title = Purga el área de puesta en escena\r
\r
settings-purge-running = No disponible mientras se ejecuta un juego\r
\r
settings-folder-instances = Instancias\r
\r
settings-folder-instances-hint = Biblioteca de la instancia; adopta una tienda Prisma o FreesmLauncher cuando esté presente\r
\r
settings-folder-shared = Bibliotecas y recursos compartidos\r
\r
settings-folder-shared-hint = La biblioteca de artefactos lanza tablas desde\r
\r
settings-folder-versions = Versiones\r
\r
settings-folder-versions-hint = Versiones metadatos y jars\r
\r
settings-folder-mods = Modos\r
\r
settings-folder-mods-hint = Carpeta central de mods / caché\r
\r
settings-folder-icons = Iconos\r
\r
settings-folder-icons-hint = Iconos personalizados de instancia\r
\r
settings-folder-java = Ejecutar Java\r
\r
settings-folder-java-hint = Java descargado automáticamente\r
\r
settings-folder-skins = Pieles\r
\r
settings-folder-skins-hint = Tienda de skins locales y capes libres\r
\r
settings-folder-downloads = Descargas\r
\r
settings-folder-downloads-hint = Descargas y escenas temporales\r
\r
settings-folder-servers = Servidores\r
\r
settings-folder-servers-hint = Administrador de servidores raíz (una carpeta por servidor)\r
\r
settings-api-title = Servicios\r
\r
settings-api-desc = Claves opcionales para API de terceros. El lanzador funciona completamente sin ellos — cada flujo por defecto es sin llave.\r
\r
settings-cf-key = Clave API de CurseForge\r
\r
settings-cf-configured = (configurado)\r
\r
settings-cf-not-set = (no establecido)\r
\r
settings-cf-desc = Opcional: obtenga su propia clave de CurseForge for Studios, o obtenga una vía Freesm Launcher si lo prefiere. Utilizado por el navegador de mods CurseForge en la aplicación y para descargar mods de los paquetes de CurseForge importados; guardados localmente y nunca empaquetados.\r
\r
settings-cf-enabled = Habilitar la integración con CurseForge\r
\r
settings-cf-enabled-hint = Desactiva cada llamada de la API CurseForge. Las importaciones sin clave y las descargas de Modrinth siguen funcionando.\r
\r
settings-cf-get-key = Obtenga su clave API de CurseForge en console.curseforge.com\r
\r
settings-cf-placeholder-saved = ••••••••••••• (ahorrado — pega una nueva llave para reemplazar)\r
\r
settings-cf-placeholder = Pegue su clave API CurseForge\r
\r
settings-cf-save-title = Guardar la clave API de CurseForge (lo borra en blanco)\r
\r
settings-cf-saved = Guardado. Los paquetes importados de CurseForge resolverán sus descargas de mods.\r
\r
settings-cf-cleared = Limpiado. El flujo de teclas cero (mods del núcleo Modrinth + importación manual) se mantiene activo.\r
\r
settings-a11y-title = Accesibilidad\r
\r
settings-a11y-desc = Perfiles de asistencia que adaptan sugerencias, instalaciones y configuración de pre-lanzamiento para lectores de pantalla y usuarios de subtítulos.\r
\r
settings-blind-title = Modo ciego\r
\r
settings-blind-desc = Lector de pantalla y navegación de audio. Sugiere Minecraft Access y mods de audio espacial en Fabric; Fabric es muy recomendable sobre Vanilla o Horizon.\r
\r
settings-blind-aria = Modo ciego (lector de pantalla y navegación de audio): sugiere acceso de Minecraft en la tela y recomienda la tela sobre Vanilla o Horizon\r
\r
settings-blind-toggle = Cambiar modo ciego\r
\r
settings-deaf-title = Modo sordo\r
\r
settings-deaf-desc = Los subtítulos cerrados y las señales de sonido visual. Forza los subtítulos:verdadero en options.txt antes de cada lanzamiento y sugiere mods de tela de sonido visual.\r
\r
settings-deaf-aria = Modo sordo (subtítulos cerrados y señales de sonido visual): obliga a mostrar los subtítulos verdaderos en options.txt antes del lanzamiento y sugiere mods de tela de sonido visual\r
\r
settings-deaf-toggle = Cambiar modo sordo\r
\r
settings-a11y-status = El modo ciego es { $blind }. El modo sordo es { $deaf}.\r
\r
settings-about-title = Acerca de y actualizaciones\r
\r
settings-about-desc = Construir información y enlaces al proyecto.\r
\r
settings-about-version = CrepúsculoMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Lanzamientos (versiones estables)\r
\r
settings-report = Reportar un problema\r
\r
settings-kofi = Soporte en Ko-fi\r
\r
settings-about-footer = Un lanzador de Minecraft de código abierto. Vanilla, Fabrica y Quilt hoy; más cargadores aterrizan en hitos posteriores.\r
\r
## Edit instance\r
\r
edit-sections-aria = Secciones de instancia\r
\r
edit-back = Volver a Inicio\r
\r
edit-components = Componentes de versión\r
\r
edit-mods = Modos\r
\r
edit-screenshots = Capturas de pantalla\r
\r
edit-logs = Registros\r
\r
edit-settings = Ajustes\r
\r
edit-components-title = Componentes de versión\r
\r
edit-components-desc = La pila de versiones con la que se inicia esta instancia.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Cargador: { $loader}\r
\r
edit-components-last = Última vez jugada: { $date}\r
\r
edit-components-never = nunca\r
\r
edit-components-future = El cambio de componente de versión (arriba/abajo con progresión) se produce en un hito posterior.\r
\r
edit-mods-desc = Cada .jar en la carpeta mods de esta instancia; cambiar el nombre de la carpeta en su lugar.\r
\r
edit-mods-installed = Instalado ({ $count})\r
\r
edit-filter-mods = Filtrar mods instalados…\r
\r
edit-get-more-mods-title = Navegar e instalar mods directamente desde Modrinth\r
\r
edit-get-more-mods = Obtener más Mods\r
\r
edit-enable = Activar\r
\r
edit-disable = Desactivar\r
\r
edit-delete-mod = Eliminar { $name}\r
\r
edit-mods-loading = Cargando mods…\r
\r
edit-mods-empty = No hay mods instalados — use Add Mod para seleccionar archivos .jar o Obtener más Mods.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Abrir carpeta de Mods\r
\r
edit-open-mods-title = Abre la carpeta mods de instancia\r
\r
edit-worlds = Mundos\r
\r
edit-worlds-title = Mundos\r
\r
edit-worlds-desc = Grupos de un jugador en minecraft/saves. Las copias de seguridad son archivos zip en la carpeta de copias de seguridad de la instancia.\r
\r
worlds-installed = Mundos ({ $count})\r
\r
worlds-launch = Jugar\r
\r
worlds-launch-title = Lanza el juego directamente en { $name}\r
\r
worlds-backup = Respaldo\r
\r
worlds-backup-title = Zips { $name } en la carpeta de copias de seguridad\r
\r
worlds-backup-done = Respaldado { $name } → { $path}\r
\r
worlds-loading = Cargando mundos…\r
\r
worlds-empty = Aún no hay mundos — crea uno en el juego y se muestra aquí.\r
\r
worlds-backups = Copias de seguridad ({ $count})\r
\r
worlds-backups-empty = Aún no hay copias de seguridad — utilice Backup para comprimir un mundo.\r
\r
worlds-open-backups = Abrir carpeta de copias de seguridad\r
\r
worlds-open-backups-title = Abre la carpeta de copias de seguridad de instancia\r
\r
worlds-restore-title = Restaura el mundo dentro de { $name } de vuelta a la carpeta de guardado\r
\r
worlds-restore-confirm-title = ¿Restaurar esta copia de seguridad?\r
\r
worlds-restore-confirm = Restaurar el mundo dentro de { $name } reemplaza la carpeta actual del mundo con el mismo nombre. El juego no debe estar funcionando.\r
\r
worlds-restore-done = Restaurado el mundo desde { $name}.\r
\r
edit-resourcepacks = Paquetes de recursos\r
\r
edit-resourcepacks-title = Paquetes de recursos\r
\r
edit-resourcepacks-desc = Empacar archivos en minecraft/resourcepacks, los más recientes primero.\r
\r
edit-shaderpacks = Paquetes de sombreado\r
\r
edit-shaderpacks-title = Paquetes de sombreado\r
\r
edit-shaderpacks-desc = Archivos de Shader en minecraft/shaderpacks, los más recientes primero.\r
\r
packs-installed = Instalado ({ $count})\r
\r
packs-loading = Cargando paquetes…\r
\r
packs-empty = Aún no hay paquetes — descarga uno de Modrinth o importa un .zip.\r
\r
packs-browse-packs = Ver paquetes de recursos en Modrinth\r
\r
packs-browse-shaders = Navegar por Paquetes de Sombreado en Modrinth\r
\r
packs-browse-title = Busca Modrinth para paquetes compatibles con esta versión\r
\r
packs-add = Importar .zip…\r
\r
packs-add-title = Elegir los archivos del paquete a importar\r
\r
packs-open-packs = Abrir carpeta de paquetes de recursos\r
\r
packs-open-packs-title = Abre la carpeta de recursos\r
\r
packs-open-shaders = Abrir carpeta de paquetes de Shader\r
\r
packs-open-shaders-title = Abre la carpeta shaderpacks\r
\r
packs-download = Descargar\r
\r
packs-download-title = Descargue el paquete seleccionado en la carpeta de paquetes\r
\r
packs-downloaded = Descargado { $name}.\r
\r
packs-delete-confirm-title = ¿Eliminar este paquete?\r
\r
packs-delete-confirm = Elimina { $name } de la carpeta de paquetes para siempre.\r
\r
packs-fonts-confirm-title = Paquete de recursos contiene fuentes\r
\r
packs-fonts-confirm =\r
    { $name } contiene { $count } { $count ->\r
        [one] archivo de fuente\r
       *[other] archivos de fuente\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 y más recientes pueden ejecutar código desde una fuente .ttf maliciosa en un paquete de recursos (Minecraft2Shell). Sólo importa paquetes en los que confíes.\r
\r
packs-fonts-confirm-action = Importar de todos modos\r
\r
packs-fonts-cancelled = Importación cancelada: { $name } contiene fuentes y no ha sido copiada.\r
\r
screenshots-copy-image = Copiar imagen\r
\r
screenshots-copy-path = Copiar ruta\r
\r
screenshots-copied-image = Imagen copiada al portapapeles.\r
\r
screenshots-copied-path = Ruta copiada al portapapeles.\r
\r
screenshots-open-folder = Abrir carpeta\r
\r
screenshots-copy-image-error = La captura de pantalla no se ha cargado todavía.\r
\r
screenshots-preview-unavailable = Vista previa no disponible\r
\r
logs-copy-log = Copiar Log\r
\r
logs-copied-log = Registro copiado al portapapeles.\r
\r
logs-empty-content = (archivo de log vacío)\r
\r
logs-select-hint = Seleccione un registro o informe de fallo para ver su contenido.\r
\r
screenshots-delete-confirm-title = ¿Eliminar esta captura de pantalla?\r
\r
screenshots-delete-confirm = Elimina { $name } de la carpeta capturas de pantalla para siempre.\r
\r
screenshots-deleted = Captura de pantalla eliminada.\r
\r
edit-screenshots-title = Capturas de pantalla\r
\r
edit-screenshots-desc = Cada PNG en minecraft/capturas de pantalla, primero más reciente.\r
\r
edit-screenshots-loading = Cargando capturas de pantalla…\r
\r
edit-screenshots-empty = Aún no hay capturas de pantalla — presiona F2 en el juego para capturar una.\r
\r
edit-open-screenshots = Abrir carpeta de capturas de pantalla\r
\r
edit-open-screenshots-title = Abre la carpeta de capturas de pantalla\r
\r
edit-logs-title = Registros\r
\r
edit-logs-desc = Archivos de registro en minecraft/logs, el más reciente primero. La salida del juego en vivo se procesa en el cajón de la consola.\r
\r
edit-logs-loading = Cargando registros…\r
\r
edit-logs-empty = Aún no hay archivos de registro — los registros aparecen después del primer lanzamiento.\r
\r
edit-open-log-title = Abre este archivo de registro\r
\r
edit-open-console = Abrir consola\r
\r
edit-open-logs = Abrir carpeta de registros\r
\r
edit-open-logs-title = Abre la carpeta de registros\r
\r
edit-open-crash-reports = Informes de fallos\r
\r
edit-open-crash-reports-title = Abre la carpeta de informes de fallos\r
\r
edit-settings-title = Configuración de Instancia\r
\r
edit-settings-desc = Diseño en disco de esta instancia.\r
\r
edit-name = Nombre de instancia\r
\r
edit-name-desc = El nombre de la pantalla a través de la cuadrícula y el panel contextual; el id de la carpeta permanece puesto.\r
\r
edit-game-folder = Carpeta del juego: { $path}\r
\r
edit-mods-folder = Carpeta de modificaciones: { $path}\r
\r
edit-icon-title = Icono de la instancia\r
\r
edit-icon-desc = Elige un icono del lanzador, un Twemoji o una imagen personalizada.\r
\r
edit-change-icon = Cambiar icono…\r
\r
edit-export-title = Exportar\r
\r
edit-export-desc = Un .zip mantiene todos los archivos literalmente. wpack es un paquete de 7z de paquetes de mods, configuraciones, recursos y shader — se omiten registros, informes de fallos y nativos.\r
\r
edit-export-zip = Exportar .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Advertencia (usuarios avanzados)\r
\r
edit-cleanroom-body = CleanroomMC funciona 1.12.2 en Java moderno (21+). NO lo use a menos que entienda cómo funciona — es propenso a los bloqueos y sólo un subconjunto limitado de mods de Forge lo soporta.\r
\r
edit-future = El renombrado, el cambiador de cargador y por instancia de java anulan la tierra en un hito posterior; utilizan el panel contextual para grupos y copias.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] is\r
       *[other] are\r
    } not installed yet — recommended for your accessibility profile. Las dependencias requeridas (por ejemplo, Fabric API) se instalan automáticamente.\r
\r
edit-assist-install = Instalar Modos de Accesibilidad Recomendados\r
\r
edit-assist-installing = Instalando…\r
\r
edit-assist-installed = Mods de accesibilidad instalados.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Publicaciones\r
\r
wizard-type-snapshots = Instantáneas\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Experimentos\r
\r
wizard-loader-none = Ninguna\r
\r
wizard-choose-icon = Elija un icono de instancia\r
\r
wizard-change = Cambiar\r
\r
wizard-icon = Icono\r
\r
wizard-instance-name-version = Nombre de instancia ({ $version})\r
\r
wizard-instance-name = Nombre de instancia\r
\r
wizard-group = Grupo\r
\r
wizard-no-group = Ningún grupo\r
\r
wizard-loading-versions = Cargando lista de versiones…\r
\r
wizard-retry = Reintentar\r
\r
wizard-type-release = Liberar\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Alfa\r
\r
wizard-type-experiment = Experimento\r
\r
wizard-version = Versión\r
\r
wizard-released = Publicado\r
\r
wizard-type = Tipo\r
\r
wizard-latest = última\r
\r
wizard-no-versions = Ninguna versión coincide con este filtro.\r
\r
wizard-search = Buscar versiones…\r
\r
wizard-shown = { $count } mostrado\r
\r
wizard-types = Tipos\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Este cargador de mod no está soportado todavía.\r
\r
wizard-no-loader = No hay cargador de mod seleccionado.\r
\r
wizard-horizon-note = Motor Native Rust: lanza vanilla mundos sin Java, usando el almacén de activos verificado. Establezca la ruta binaria Horizon en Ajustes > Horizon Engine antes del primer lanzamiento.\r
\r
wizard-cleanroom-title = Advertencia (usuarios avanzados)\r
\r
wizard-cleanroom-body = CleanroomMC funciona 1.12.2 en Java moderno (21+). NO lo use a menos que entienda cómo funciona — es propenso a los bloqueos y sólo un subconjunto limitado de mods de Forge lo soporta.\r
\r
wizard-cleanroom-version = Cleanroom sólo ejecuta Minecraft 1.12.2 — selecciona esa versión para continuar.\r
\r
wizard-legacy-warning = Legacy Fabric targets Minecraft { $version } y más antiguos; las versiones más recientes deben usar Fabric regular.\r
\r
wizard-legacy-recommended = Minecraft { $version } precede a la moderna Tela — La tela antigua es el cargador recomendado para ella.\r
\r
wizard-blind-notice = Aviso de modo ciego: El Narrador integrado de Vanilla Minecraft carece de navegación en el mundo 3D e inspección de bloques. Recomendamos encarecidamente seleccionar Tela o Collar con acceso a Minecraft.\r
\r
wizard-a11y-mods = Mods de accesibilidad\r
\r
wizard-a11y-installed = Instalado justo después de crear la instancia.\r
\r
wizard-a11y-qfapi = Las dependencias se resuelven a través de QFAPI.\r
\r
wizard-loader-version = Versión del cargador\r
\r
wizard-loading-builds = Cargando compilaciones…\r
\r
wizard-build-placeholder = versión (vacío = último estable)\r
\r
wizard-build-unavailable = Lista de compilación no disponible — escribe una versión.\r
\r
wizard-latest-stable = Último estable\r
\r
wizard-unstable = (inestable)\r
\r
wizard-help = Ayuda\r
\r
wizard-help-title = Abre el proyecto README\r
\r
wizard-selected = Seleccionado Minecraft { $version}\r
\r
wizard-pick = Escoge una versión para continuar\r
\r
wizard-create-title = Crear la instancia\r
\r
wizard-creating = Creando…\r
\r
wizard-warning-icon = Instancia creada, pero el icono no pudo ser aplicado: { $error}\r
\r
wizard-warning-group = Instancia creada, pero el grupo no se pudo establecer: { $error}\r
\r
wizard-warning-group-append = No se pudo establecer el grupo: { $error}\r
\r
wizard-warning-mod = Instancia creada, pero no se pudo instalar { $mod }: { $error}\r
\r
wizard-warning-mod-append = { $mod } no se pudo instalar: { $error}\r
\r
wizard-platforms-aria = Fuentes de instancias\r
\r
wizard-custom = Personalizado\r
\r
wizard-import = Importar\r
\r
wizard-import-title = Importar un archivo de instancia\r
\r
wizard-import-filter = Archivos de instancia\r
\r
wizard-import-note = Inspeccione un Prism/MultiMC o CurseForge .zip, o un .mrpack / .twpack, luego elija el nombre de la instancia y el grupo.\r
\r
wizard-import-url = Ruta de archivo o URL\r
\r
wizard-import-inspect = Inspeccionar\r
\r
wizard-import-inspecting = Inspectando…\r
\r
wizard-import-browse = Navegar…\r
\r
wizard-import-source-required = Elija un archivo o pegue una URL primero.\r
\r
wizard-import-preview-hint = Inspeccione un archivo para previsualizar su formato, versión de Minecraft y cargador de mods.\r
\r
wizard-import-format-prism = Prisma / MultiMC\r
\r
wizard-import-format-curseforge = Forja de maldición\r
\r
wizard-import-format-modrinth = Modrinto\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Tela\r
\r
wizard-import-loader-quilt = Silenciado\r
\r
wizard-import-loader-forge = Forja\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Tela antigua\r
\r
wizard-import-loader-cleanroom = Limpieza\r
\r
wizard-import-loader-horizon = Horizón\r
\r
wizard-import-entries = { $count } archivos\r
\r
wizard-import-overrides = { $count } sobreescribe\r
\r
wizard-import-missing-title = Mods que necesitan una descarga manual\r
\r
wizard-import-missing-hint = No hay ninguna clave API CurseForge configurada, o el autor bloquea las descargas de terceros. Abre cada proyecto en tu navegador y coloca los jars en la carpeta de mods de la instancia.\r
\r
wizard-import-open-mod = Abrir proyecto { $id}\r
\r
wizard-import-required = requerido\r
\r
wizard-import-success = Importado "{ $name}".\r
\r
wizard-import-missing-status = { $count } mod(s) todavía necesitan una descarga manual.\r
\r
wizard-import-finish = Finalizar\r
\r
wizard-import-install = Importar instancia\r
\r
wizard-import-installing = Importando…\r
\r
wizard-coming-soon = Próximamente\r
\r
wizard-soon = Pronto\r
\r
wizard-refresh = Refrescar\r
\r
wizard-refresh-versions-title = Recargar la lista de versiones de Minecraft\r
\r
wizard-refresh-loaders-title = Recargar las compilaciones del cargador de mod\r
\r
wizard-loader-none-label = Ninguna\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Horizón (Rust)\r
\r
wizard-unsupported-short = no soportado\r
\r
assist-minecraft-access-hint = núcleo: lector de pantalla y navegación espacial 3D\r
\r
assist-sound-physics-hint = Opcional: acústica espacial y ecos direccionales\r
\r
assist-echosight-hint = Subtítulos direccionales de radar de sonido y prioridad\r
\r
assist-subtitles-hint = Marcadores direccionales de subtítulos en el mundo\r
\r
assist-visible-sound-hint = Resaltado de sonidos de bloque o entidad en el mundo\r
\r
assist-soundsight-hint = Anillo de amenazas visuales y subtítulos mejorados\r
\r
## Modrinth browser\r
\r
modrinth-title = Navegar y descargar Mods\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Categorías\r
\r
modrinth-sort = Ordenar\r
\r
modrinth-sort-relevance = Relevancia\r
\r
modrinth-sort-downloads = Más descargados\r
\r
modrinth-sort-updated = Actualizado recientemente\r
\r
modrinth-sort-newest = Más reciente\r
\r
modrinth-search = Buscar mods Modrinth…\r
\r
browser-search-modrinth-mod = Buscar mods Modrinth…\r
\r
browser-search-modrinth-resourcepack = Buscar paquetes de recursos Modrinth…\r
\r
browser-search-modrinth-shader = Buscar sombreados Modrinth…\r
\r
browser-search-curseforge-mod = Buscar mods de CurseForge…\r
\r
browser-search-curseforge-resourcepack = Buscar paquetes de recursos de CurseForge…\r
\r
browser-search-curseforge-shader = Buscar sombras de CurseForge…\r
\r
modrinth-searching = Buscando Modrinth…\r
\r
modrinth-type-to-search = Escriba para buscar.\r
\r
modrinth-no-results = No hay modificaciones para MC { $version }{ $loader } coinciden con “{ $query}”.\r
\r
modrinth-installed = instalado\r
\r
modrinth-queued = en cola\r
\r
modrinth-by = por { $author } · { $downloads } descargas\r
\r
modrinth-by-author = por { $author}\r
\r
modrinth-download-count = { $downloads } descargas\r
\r
modrinth-unknown-author = desconocido\r
\r
modrinth-select = Selecciona un mod para inspeccionarlo.\r
\r
modrinth-version = Versión\r
\r
modrinth-loading-versions = Cargando versiones…\r
\r
modrinth-latest = Último ({ $version})\r
\r
modrinth-latest-compatible = Última compatibilidad\r
\r
modrinth-no-mods = No hay mods seleccionados\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } seleccionados\r
\r
modrinth-clear = Claro\r
\r
modrinth-review = Revisar y confirmar…\r
\r
modrinth-review-title = Etapas de cada mod en cola más sus dependencias requeridas para confirmación\r
\r
modrinth-filters = Filtros\r
\r
modrinth-selected-version = Versión seleccionada\r
\r
modrinth-select-for-download = Seleccionar para descargar\r
\r
modrinth-remove-from-queue = Eliminar de la cola\r
\r
curseforge-key-required = La búsqueda de CurseForge necesita su clave API personal.\r
\r
curseforge-key-hint = Añádela en Ajustes → Claves de la API, o instale mods manualmente: descargue el .jar en su navegador, luego use Agregar en la pestaña Mods.\r
\r
curseforge-install = Instalar\r
\r
curseforge-installed = Instalado { $name}.\r
\r
curseforge-imported = { $name } importado en la carpeta de mods.\r
\r
curseforge-blocked = Descarga bloqueada\r
\r
curseforge-fallback-title = Descarga manual necesaria\r
\r
curseforge-fallback-desc = { $name } está bloqueado para la distribución directa, por lo que el launcher no puede descargarlo. Abrelo en su navegador para descargar, luego importar el .jar descargado.\r
\r
curseforge-open-browser = Abrir en el navegador\r
\r
curseforge-import-jar = Importar .jar descargado…\r
\r
modrinth-category-optimization = Optimización\r
\r
modrinth-category-utility = Utilidad\r
\r
modrinth-category-library = Biblioteca\r
\r
modrinth-category-worldgen = Generación mundial\r
\r
modrinth-category-accessibility = Accesibilidad\r
\r
modrinth-category-technology = Tecnología\r
\r
modrinth-category-adventure = Aventura\r
\r
modrinth-category-decoration = Decoración\r
\r
modrinth-category-mobs = Móviles\r
\r
modrinth-category-equipment = Equipo\r
\r
modrinth-category-food = Comida\r
\r
modrinth-category-storage = Almacenamiento\r
\r
modrinth-category-transportation = Transportación\r
\r
modrinth-category-game-mechanics = Mecánica del juego\r
\r
## Mod download review\r
\r
review-title = Confirmar descarga\r
\r
review-desc = Estás a punto de descargar los siguientes mods — sólo se descargarán filas con un chequeo.\r
\r
review-resolving = Resolviendo mods y sus dependencias…\r
\r
review-mod = Mod\r
\r
review-version = Versión\r
\r
review-file = Fichero\r
\r
review-source = Fuente\r
\r
review-size = Tamaño\r
\r
review-required-by = requerido por { $mods}\r
\r
review-already-installed = ya está instalado\r
\r
review-selection = tu selección\r
\r
review-advisory = Saltado: { $note}\r
\r
review-empty = La cola está vacía.\r
\r
review-downloading =\r
    Descargando { $count } { $count ->\r
        [one] archivo\r
       *[other] archivos\r
    }…\r
\r
review-will-download = { $selected } de { $total } filas se descargarán\r
\r
review-back = Atrás\r
\r
review-confirm = Confirmar y descargar\r
\r
review-confirm-button = Descargando…\r
\r
review-confirm-title = Descargue todos los archivos comprobados (SHA-1 verificado) en la carpeta mods de esta instancia\r
\r
review-downloaded =\r
    Descargado { $count } { $count ->\r
        [one] archivo de mod\r
       *[other] archivos mod\r
    }.\r
\r
review-download-failed = Descarga fallida: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Leyendo el paquete…\r
\r
install-instance-name = Nombre de instancia\r
\r
install-busy = Instalando…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Etapa las descargas del paquete y sobreescribe en una nueva instancia\r
\r
install-files = { $count } archivos\r
\r
install-downloaded-title = { $downloads } descargado, { $overrides } sobreescribe extraído\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (último establo)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Leyendo el paquete…\r
\r
twpack-desc = El paquete envía mods, configuraciones, paquetes de recursos y paquetes de shader — nunca registros, informes de fallos o nativos. Cada ruta de archivo es validada antes de la extracción.\r
\r
twpack-import-busy = Importando…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Valida cada ruta de archivo, luego extrae en una nueva instancia\r
\r
twpack-entries = { $count } entradas\r
\r
## Icon picker\r
\r
icons-title = Icono de la instancia\r
\r
icons-close = Cerrar\r
\r
icons-close-aria = Cerrar selector de iconos\r
\r
icons-sources-aria = Fuentes de iconos\r
\r
icons-tab-prism = Prisma / Gratis\r
\r
icons-tab-legacy = Clásico (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Imagen personalizada…\r
\r
icons-choose-aria = Elija un icono de instancia\r
\r
icons-custom-desc = Escoja un PNG, JPG, SVG, WEBP o ICO desde el disco.\r
\r
icons-copying = Copiando…\r
\r
icons-choose-file = Elegir archivo…\r
\r
## Accent picker\r
\r
accent-builtin = integrado\r
\r
accent-preset-title = { $name } acento\r
\r
accent-preset-aria = { $name } color de acento\r
\r
accent-custom = Color de acento personalizado\r
\r
accent-hex = Valor hexadecimal\r
\r
accent-invalid = hexadecimal inválido\r
\r
accent-live = vista previa en vivo\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = Vista previa 3D no disponible\r
\r
skin-outer-toggle = Alterna la capa exterior del sombrero/quete\r
\r
skin-outer = Capa del tapa: { $state}\r
\r
## Servers\r
\r
servers-title = Servidores y P2P\r
\r
servers-new = Nuevo servidor\r
\r
servers-scanning = Escaneando servidores…\r
\r
servers-empty-title = Aún no hay servidores locales\r
\r
servers-empty-body = Cree uno con el asistente — Vanilla, Paper, Purpur, Fabric o la Rust-native PumpkinMC.\r
\r
server-state-running = Ejecutando\r
\r
server-state-starting = Iniciando\r
\r
server-state-stopping = Deteniendo\r
\r
server-state-stopped = Detenido\r
\r
server-connect = Conectar Minekube\r
\r
server-tunnel-active = Túnel activo\r
\r
server-waiting-endpoint = Esperando al punto final…\r
\r
server-offline = Desconectado\r
\r
server-copy-share = Copiar enlace Compartir\r
\r
server-start-tunnel = Comenzar a activar el túnel\r
\r
server-reinstall-connect = (Re)instalar plugin Connect\r
\r
server-offline-notice = Aviso de servidor sin conexión: Con online-mode=false, cualquiera puede conectarse usando cualquier usuario o administrador de UUIDs.\r
\r
server-install-authme = Instalar AuthMeReloaded (Recomendado para Servidores sin conexión)\r
\r
server-graceful-stop = Parada Graceful\r
\r
server-start = Comenzar\r
\r
server-restart = Reiniciar\r
\r
server-open-folder = Abrir carpeta\r
\r
server-edit-properties = Editar Propiedades\r
\r
server-delete = Eliminar\r
\r
server-no-output = Aún no hay salida — inicie el servidor.\r
\r
server-console-running = comando de consola…\r
\r
server-console-stopped = iniciar el servidor primero\r
\r
server-props-aria = Editar propiedades del servidor\r
\r
server-props-title = server.properties — { $id}\r
\r
server-props-saved = Propiedades guardadas — reinicie el servidor para aplicar.\r
\r
server-action-failed = Acción del servidor fallida\r
\r
server-save-failed = Error al guardar\r
\r
server-authme-installed = AuthMeReloaded instalado en plugins/.\r
\r
server-connect-installed = Minekube Conectar plugin instalado en plugins/.\r
\r
server-share-copied = Compartir dirección copiada — ¡envíala a tus amigos!\r
\r
server-share-copy-failed = Copia fallida — seleccione la dirección manualmente.\r
\r
server-delete-title = ¿Eliminar servidor?\r
\r
server-delete-message = Esto elimina el directorio del servidor y todos los archivos dentro del mismo.\r
\r
server-created = Servidor { $name } creado.\r
\r
server-orphaned-badge = Huérfano (Despegando)\r
\r
server-kill-orphaned = Matar Proceso Huérfano\r
\r
server-connect-status-disabled = Deshabilitado\r
\r
server-connect-instructions = Los amigos se unen a través de Internet a través de la dirección de compartir mientras el servidor se ejecuta, sin reenvío de puertos. La dirección parece ser yourname.connect.minekube.net.\r
\r
server-connect-enable = Activar conexión\r
\r
server-connect-disable = Desactivar Conexión\r
\r
server-connect-install = Instalar Plugin\r
\r
server-connect-remove = Eliminar conexión\r
\r
server-connect-enabled-toast = Minekube Connect habilitado — el plugin se instala en el siguiente inicio del servidor.\r
\r
server-connect-disabled-toast = Conectar Minekube desactivado.\r
\r
server-connect-removed = Minekube Conectar plugin eliminado.\r
# server control panel\r
\r
servers-manage = Gestionar\r
\r
server-tab-console = Consola\r
\r
server-tab-files = Archivos\r
\r
server-tab-properties = Propiedades\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Copias de seguridad\r
\r
server-tab-network = Red\r
\r
server-metric-cpu = CPU\r
\r
server-metric-memory = Memoria\r
\r
server-metric-disk = Disco\r
\r
server-metric-uptime = Actualización\r
\r
server-metric-state = Estado\r
\r
server-metric-disk-hint = Tamaño total de la carpeta del servidor.\r
\r
server-address-label = Dirección del servidor\r
\r
server-address-copied = Dirección del servidor copiada.\r
\r
server-copy-address = Copiar dirección del servidor\r
\r
server-props-native-hint = Los servidores nativos mantienen su puerto en Pumpkin.toml — sólo el puerto del servidor se aplica aquí.\r
\r
server-startup-preview = Comando de inicio\r
\r
server-startup-memory-min = Memoria mínima (MiB)\r
\r
server-startup-memory-max = Memoria máxima (MiB)\r
\r
server-startup-port = Puerto\r
\r
server-startup-jvm-flags = Banderas JVM personalizadas\r
\r
server-startup-jvm-hint = Separados por espacio; insertados antes de las banderas de memoria.\r
\r
server-startup-java = Tiempo de ejecución de Java\r
\r
server-startup-java-hint = En blanco elige el mejor tiempo de ejecución auto-detectado para la versión del servidor.\r
\r
server-startup-eula = Auto-aceptar el EULA\r
\r
server-startup-eula-hint = Escribe eula=true al inicio; apagado sigue aceptándose hasta que edites eula.txt.\r
\r
server-startup-running-block = Detener el servidor antes de editar su inicio.\r
\r
server-startup-saved = Inicio guardado — aplicado en el siguiente inicio.\r
\r
server-files-name = Nombre\r
\r
server-files-size = Tamaño\r
\r
server-files-modified = Modificado\r
\r
server-files-new-folder = Nueva carpeta\r
\r
server-files-folder-name = Nombre de carpeta\r
\r
server-files-folder-created = Carpeta creada.\r
\r
server-files-upload = Subir Archivos\r
\r
server-files-uploaded = { $count } archivo(s) subidos.\r
\r
server-files-archive = Archivo seleccionado\r
\r
server-files-archived = Archivado en { $name}\r
\r
server-files-delete-selected = Eliminar seleccionados\r
\r
server-files-delete-confirm = ¿Eliminar { $count } entradas seleccionadas?\r
\r
server-files-deleted = { $count } elemento(s) eliminados.\r
\r
server-files-not-editable = Sólo las configuraciones de texto pueden ser editadas aquí — utilice Open Folder para otros archivos.\r
\r
server-files-empty = Esta carpeta está vacía.\r
\r
server-files-editor-title = Editor de texto\r
\r
server-files-unsaved = Cambios sin guardar\r
\r
server-files-discard = Descartar\r
\r
server-files-saved = Archivo guardado.\r
\r
server-backups-desc = Las copias de seguridad zip el mundo y la configuración de identidad en la carpeta de copias de seguridad del servidor.\r
\r
server-backups-create = Crear copia de seguridad\r
\r
server-backups-created = Creado\r
\r
server-backups-created-toast = Copia de seguridad creada.\r
\r
server-backups-empty = Aún no hay copias de seguridad.\r
\r
server-backups-restore = ¿Restaurar copia de seguridad?\r
\r
server-backups-restore-confirm = Restaurar { $name } sobre los archivos del servidor actuales?\r
\r
server-backups-restored = Copia de seguridad restaurada — reinicie el servidor para aplicar.\r
\r
server-backups-delete-confirm = ¿Eliminar { $name}?\r
\r
server-network-connect-desc = Minekube Connect le da a este servidor una dirección pública para compartir. Habilítelo en el asistente de creación.\r
\r
## New server wizard\r
\r
newserver-title = Nuevo servidor\r
\r
newserver-aria = Nuevo servidor\r
\r
newserver-step1 = Elija el software del servidor.\r
\r
newserver-checking = Comprobando las versiones disponibles…\r
\r
newserver-cpu = Objetivo de la CPU del anfitrión: { $target } — las compilaciones nativas coinciden con ellas ({ $label}).\r
\r
newserver-step2 = Elige la versión para { $software}.\r
\r
newserver-fetching = Recuperando versiones…\r
\r
newserver-step3 = Nombre, puerto y memoria.\r
\r
newserver-name = Nombre del servidor\r
\r
newserver-name-placeholder = Mi servidor\r
\r
newserver-port = Puerto\r
\r
newserver-memory = Memoria: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = La memoria máxima está por debajo de min — la bandera se omite.\r
\r
newserver-step4 = ¿Quién puede acceder al servidor?\r
\r
newserver-local = Solo local\r
\r
newserver-local-desc = LAN y localhost — sin túnel.\r
\r
newserver-connect = Activar túnel de conexión de Minekube\r
\r
newserver-connect-desc = Los amigos se unen a través de Internet sin reenvío de puertos (connect.minekube.com).\r
\r
newserver-offline = Modo sin conexión (modo en línea=falso)\r
\r
newserver-offline-desc = Permite cracked / clientes terceros. TwilightMC recomienda AuthMeReloaded para estos servidores.\r
\r
newserver-offline-warning = Aviso de servidor sin conexión: Con online-mode=false, cualquiera puede conectarse usando cualquier nombre de usuario o administrador de UUIDs.\r
\r
newserver-create = Crear Servidor\r
\r
newserver-creating = Creando…\r
\r
newserver-next-networking = Siguiente: Redes\r
\r
newserver-next = Siguiente\r
\r
newserver-back = Atrás\r
\r
software-paper-note = Servidor Bukkit de alto rendimiento\r
\r
software-purpur-note = Fork de papel, configuración máxima\r
\r
software-vanilla-note = Servidor oficial de Mojang\r
\r
software-fabric-note = Cargador ligero de mods\r
\r
software-pumpkin-note = Servidor nativo multihilos\r
\r
software-velocity-note = Proxy moderno (sin mundo)\r
\r
software-forge-note = Cargador de mods — autoinstalador\r
\r
software-neoforge-note = Cargador de mods, autoinstalador\r
\r
software-steel-note = Servidor nativo, autodescarga\r
\r
## BareBones gate\r
\r
barebones-title = Plantilla BareBones requerida\r
\r
barebones-aria = Plantilla BareBones requerida\r
\r
barebones-message = CleanroomMC requiere los mods de Plantilla BareBones (Limpieza) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) para arrancar con seguridad 1.12.2.\r
\r
barebones-install = Instalar mods del núcleo desde Modrinth — no se necesita clave\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime para 1.12.2 (forja)\r
\r
barebones-import = Importar .zip descargado…\r
\r
barebones-import-note = Paquete zip de CurseForge (manifest.json + anular/)\r
\r
barebones-open = Abrir plantilla BareBones en CurseForge\r
\r
barebones-open-note = Descargar el zip allí, luego importarlo arriba\r
\r
barebones-scalar = Scalar Legacy es sólo CurseForge: la instalación de 1 clic cubre los otros tres y la puerta pasa sin ella.\r
\r
barebones-close = Cerrar\r
\r
barebones-launch = Iniciar 1.12.2\r
\r
barebones-installed =\r
    Instalado { $count } { $count ->\r
        [one] mod del núcleo\r
       *[other] mods del núcleo\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy is CurseForge-only and was skipped — the gate is satisfied without it. Import the full BareBones zip if you want it too.\r
\r
barebones-imported =\r
    Importado { $name } { $version }: { $count } { $count ->\r
        [one] sobrescribe el archivo\r
       *[other] sobrescribe los archivos\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] listó el archivo de mod era\r
       *[other] listados archivos de mod fueron\r
    } no descargados — añade una clave de API de CurseForge en Ajustes > Claves API para obtenerlos automáticamente.\r
\r
barebones-import-filter = Paquete de mods CurseForge\r
\r
barebones-import-title = Importar un paquete de mods CurseForge\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Arrastra un .mrpack o .twpack aquí\r
\r
install-modpack-or-paste = o pegar su ruta / URL abajo\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack | https://modrinth.com/…\r
\r
install-modpack-installing = Instalando…\r
\r
install-modpack-install = Instalar .mrpack\r
\r
delete-title = Eliminar instancia\r
\r
delete-body = ¿Eliminar { $name } y todos sus archivos de juego?\r
\r
delete-move-trash = Mover a la papelera\r
\r
delete-move-trash-title = Mueve la carpeta a .twilight-basura junto a la raíz de las instancias\r
\r
delete-permanently = Eliminar Permanentemente\r
\r
delete-permanently-title = Elimina permanentemente este directorio de instancia\r
\r
prompt-rename-title = Renombrar instancia\r
\r
prompt-rename-message = Elige un nuevo nombre para { $name}.\r
\r
prompt-rename-placeholder = Nombre de instancia\r
\r
prompt-rename-confirm = Renombrar\r
\r
dialog-export-instance = Exportar instancia\r
\r
dialog-export-twpack = Exportar instancia como .twpack\r
\r
dialog-export-zip = Exportar instancia como .zip\r
\r
filter-zip-archive = Archivo Zip\r
\r
filter-twilight-pack = Paquete Crepúsculo\r
\r
filter-images = Imágenes\r
\r
filter-mods = Modos\r
\r
edit-add-mods-title = Añadir mods\r
\r
dev-warning-banner = Modo no soportado / Desarrollador: compilaciones de desarrolladores sin firmar, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, y --developer-single-player no son soportadas y pueden corromper mundos o romper guardados.\r
\r
dev-copy-command-unredacted = Copiar comando de lanzamiento no redactado (contiene tokens)\r
\r
dev-copied-command-unredacted = Comando de inicio no redactado copiado — manténgalo privado.\r
\r
dev-unredacted-warning = Este comando contiene tokens de sesión en vivo. Copie sólo para depuración local y nunca lo comparta.\r
\r
dev-provenance = Provenza\r
\r
settings-dev-horizon = Banderas de desarrollador Horizon\r
\r
settings-dev-horizon-desc = Estas banderas afectan sólo a Horizon (nativo Rust) y sólo se inyectan mientras el modo de desarrollo está activado.\r
\r
settings-dev-horizon-offline = Establecer HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)\r
\r
settings-dev-horizon-single-player = Pasar --developer-single-player\r
\r
settings-dev-horizon-allow-unsigned = Permitir binarios Horizon no firmados o locales\r
\r
settings-dev-rss = Proceso RSS del lanzador\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Últimas fases de lanzamiento\r
\r
settings-dev-phase-preflight = Preliminar\r
\r
settings-dev-phase-assets = Activos\r
\r
settings-dev-phase-natives = Nativos\r
\r
settings-dev-phase-spawn = Generar\r
\r
settings-dev-phase-total = Total\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Aún no se ha medido ningún lanzamiento.\r
\r
settings-dev-history = Historial de lanzamiento del desarrollador\r
\r
settings-dev-history-desc = Registro de procedencia limitado para lanzamientos realizados en Modo Desarrollador.\r
\r
settings-dev-history-clear = Borrar historial\r
\r
settings-dev-history-clear-confirm = ¿Borrar todos los lanzamientos de desarrolladores grabados?\r
\r
settings-dev-history-cleared = Historial de lanzamiento del desarrollador borrado.\r
\r
settings-dev-history-empty = Ningún desarrollador lanza grabado.\r
\r
settings-dev-history-flags = Banderas\r
\r
settings-dev-config-redacted = Las claves sensibles y los tokens se modifican automáticamente.\r
\r
dev-mode-tap-hint = Pulsa { $remaining } veces más para desbloquear el Modo Desarrollador.\r
\r
dev-mode-disabled = Modo de desarrollador desactivado.\r
\r
dev-mode-active = Modo desarrollador\r
\r
dev-mode-badge = Desarrollador\r
\r
settings-dev-master = Activar el modo de desarrollo de aplicaciones\r
\r
settings-dev-master-desc = Interruptor Master para diagnósticos, parámetros de depuración y procedencia del desarrollador Horizon. Desactivarlo esconde todas las herramientas de desarrollo inmediatamente.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Espacio de trabajo v{ $version}\r
\r
about-host = Host { $os } / { $arch}\r
\r
about-updates-title = Actualizaciones\r
\r
about-updates-desc = Las actualizaciones son siempre su elección: TwilightMC nunca sondea un servidor en segundo plano o instala nada sin su clic.\r
\r
about-updates-deferred = Un botón manual, consciente de los canales, "Comprobar actualizaciones" está en el mapa de ruta pre-Beta. Hasta entonces, use la página de lanzamientos para revisar etiquetas y sumas de control.\r
\r
about-update-channel = Actualizar canal\r
\r
about-update-check = Buscar actualizaciones\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Versión actual: { $version}\r
\r
about-update-latest = Último en { $channel }: { $tag}\r
\r
about-update-newer = Una versión más reciente está disponible.\r
\r
about-update-current-ok = Estás al día en este canal.\r
\r
about-update-open = Abrir página de lanzamiento\r
\r
about-update-notes = Notas de lanzamiento\r
\r
about-update-error = Falló la comprobación de actualización: { $error}\r
\r
about-update-checksums = Verifique checksums.sha256 antes de ejecutar cualquier compilación descargada.\r
\r
about-channels-title = Resumen del canal\r
\r
about-channel-stable = Estable\r
\r
about-channel-stable-desc = Versiones totalmente soportadas; corrige errores sólo en la última versión de Stable menor.\r
\r
about-channel-star = Estrella (Beta)\r
\r
about-channel-star-desc = Feature-congelación completa en la rama beta; sólo arreglos de errores y pulir terreno allí.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Compilaciones de previsualización de rápido movimiento; formatos y banderas pueden cambiar entre versiones.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = La construcción de rollos desde la principal, reemplazada en cada empujón, nunca parchear.\r
\r
about-ecosystem-title = Ecosistema y soporte\r
\r
about-link-issues = Reportar un error\r
\r
about-link-crowdin = Traducciones de Crowdin\r
\r
about-link-cas = casas-crepúsculo en crates.io\r
\r
about-link-discord = Comunidad de Discord\r
\r
about-support-title = Soporte voluntario\r
\r
about-support-desc = TwilightMC es libre de anuncios y sin telemetría: los cosméticos nunca se venden y las contribuciones Ko-fi son voluntarias y van hacia costos futuros de firma de código.\r
\r
about-security-title = Seguridad y licencias\r
\r
about-security-desc = Los binarios no están firmados. Verifique las descargas contra checksums.sha256 y las reproduzca desde los flujos de trabajo públicos de GitHub Actions antes de ejecutarse.\r
\r
about-license-desc = Licencias de varios niveles: cajas de utilidad (incluyendo cajas de ocasión) son Apache-2.0; el lanzador y las cajas de aplicaciones son AGPL-3.0-o posterior.\r
\r
about-credits-desc = Créditos: Prisma Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin y Twitter Twemoji (CC-BY 4.0); gracias a chery_on_top y mimoji por la inspiración de accesibilidad a ciegos/sordos.\r
\r
about-credits-discord = Discord de Sabatank\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Autodescargar Java\r
\r
settings-java-autodownload-desc = Descargue un JDK/JRE verificado desde proveedores oficiales en la carpeta de Java Runtimes configurada. Las sumas de verificación publicadas se verifican antes de la extracción.\r
\r
java-download-major = Versión de Java\r
\r
java-download-action = Descargar e Instalar\r
\r
java-download-working = Descargando Java { $major}.\r
\r
java-download-done = Java instalada { $major }: { $path}\r
\r
java-download-error = Descarga fallida: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Informes de fallos anónimos\r
\r
settings-crash-desc = Desactivado por defecto. Nada se recolecta o se envía en segundo plano. Un fallo abre una vista previa del informe enmendado y usted decide si copiarlo, abrir un asunto o enviarlo.\r
\r
settings-crash-enabled = Habilitar vistas previas del informe de fallos\r
\r
settings-crash-prompt = Preguntar antes de enviar un informe de error\r
\r
settings-crash-endpoint = Reportar punto final\r
\r
settings-crash-endpoint-hint = endpoint HTTPS opcional usado por el botón Enviar.\r
\r
settings-crash-saved = Ajustes de reporte de error guardados.\r
\r
crash-title = Informe de error (anónimo)\r
\r
crash-warning = Revise cada línea abajo. Nada se envía a menos que haga clic en Enviar.\r
\r
crash-no-endpoint = Ningún endpoint configurado — copie el informe o abra un problema en su lugar.\r
\r
crash-disable = No volver a preguntar\r
\r
crash-copy = Copiar informe\r
\r
crash-copied = Copiado al portapapeles.\r
\r
crash-issues = Abrir rastreador de incidencias\r
\r
crash-send = Enviar informe\r
\r
## Developer debug protocol\r
\r
crash-sending = Envío de…\r
\r
crash-sent = Informe enviado.\r
\r
crash-error = Error al enviar: { $error}\r
\r
crash-close = Cerrar\r
\r
header-back-home = Volver a Inicio\r
\r
nav-back-home-title = Volver a casa\r
\r
client-oneclient-attribution = Modpack comunitario por Polyfrost • Obtenido a través de Modrinth\r
\r
client-oneclient-attribution-polyfrost = Módulo comunitario de Polyfrost • Obtenido desde Polyfrost CDN\r
\r
client-oneclient-mc-version = Versión de Minecraft\r
\r
client-oneclient-fetching = Obteniendo versiones de OneClient…\r
\r
client-oneclient-fetching-detail = Leyendo el catálogo firmado de Modrinth\r
\r
client-oneclient-refresh = Actualizar catálogo de OneClient\r
\r
client-oneclient-empty = No hay versiones de OneClient disponibles en este momento.\r
\r
client-oneclient-install = Instalar y lanzar\r
\r
client-oneclient-installing = Instalando…\r
\r
client-oneclient-update = Actualizar y lanzar\r
\r
client-oneclient-installed = Instalado { $name}\r
\r
client-twilightmc-client-title = Paquete de modo cliente TwilightMC\r
\r
client-twilightmc-client-desc = Optimización oficial de vanilla+ y HUD suite\r
\r
client-twilightmc-client-coming-soon = Próximamente\r
\r
## Accounts\r
\r
settings-wallpaper = Fondo de pantalla\r
\r
settings-wallpaper-desc = Muestra un fondo detrás del lanzador: elige una escena empaquetada o usa tu propia imagen.\r
\r
settings-wallpaper-none = Ningún fondo\r
\r
settings-wallpaper-custom = Imagen personalizada\r
\r
settings-wallpaper-choose-image = Elegir imagen\r
\r
settings-wallpaper-remove = Eliminar fondo de pantalla\r
\r
settings-wallpaper-dim = Intensidad de superposición\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Colmillo\r
\r
settings-wallpaper-preset-ocean = océano\r
\r
settings-wallpaper-preset-forest = Bosque\r
\r
settings-emoji-pack = Paquete Emoji\r
\r
settings-emoji-pack-desc = La obra de arte utilizada para los emoji a través del lanzador. Falta los glifos de regreso a Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Artwork de Twitter · el predeterminado\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google artwork · color plano\r
\r
emoji-pack-fluent-3d = 3D fluido\r
\r
emoji-pack-hint-fluent-3d = Artwork de Microsoft · 3D brillante\r
\r
emoji-pack-fluent-color = Color fluido\r
\r
emoji-pack-hint-fluent-color = Artwork de Microsoft · color plano\r
\r
emoji-pack-fluent-flat = Flanco fluido\r
\r
emoji-pack-hint-fluent-flat = Artwork de Microsoft · plano mínimo\r
\r
emoji-pack-fluent-high-contrast = Contrast alto fluido\r
\r
emoji-pack-hint-fluent-high-contrast = Artwork de Microsoft · Contraste en negrita\r
\r
cas-stats-reflinks = Reflexiona: { $count}\r
\r
cas-stats-hardlinks = Hardlinks: { $count}\r
\r
cas-stats-junctions = Juncciones: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Copias: { $count}\r
\r
server-tab-overview = Resumen\r
\r
server-tab-analytics = Analíticas\r
\r
server-tab-filesystem = Sistema de archivos\r
\r
server-tab-snapshots = Instantáneas\r
\r
server-tab-schedules = Horarios\r
\r
server-tab-resources = Recursos\r
\r
server-tab-settings = Ajustes\r
\r
server-tab-activity = Actividad\r
\r
server-overview-loader = Cargador\r
\r
server-overview-software = Software\r
\r
server-overview-version = Versión\r
\r
server-overview-java = Tiempo de ejecución de Java\r
\r
server-overview-java-auto = Auto-detectado\r
\r
server-overview-port = Puerto\r
\r
server-overview-disk-of = de { $total}\r
\r
server-overview-recent = Última actividad\r
\r
server-overview-no-activity = Ninguna actividad registrada aún.\r
\r
server-analytics-desc = Muestras en vivo mientras se ejecuta el servidor; el historial se mantiene para esta sesión.\r
\r
server-analytics-cpu = CPU\r
\r
server-analytics-memory = Memoria (MiB)\r
\r
server-analytics-disk = Disco\r
\r
server-analytics-uptime = Actualización\r
\r
server-analytics-samples = { $count } muestras\r
\r
server-analytics-avg = media\r
\r
server-analytics-peak = pico\r
\r
server-analytics-session = sesión\r
\r
server-analytics-empty-title = Aún no hay muestras\r
\r
server-analytics-empty = Inicie el servidor para recoger muestras de CPU en vivo, memoria, disco y tiempo de actividad.\r
\r
server-snapshots-desc = Ligero \`snapshots/\` snapshots de punto en tiempo (versión, tamaño, marca de tiempo, nota, difi); distinto de \`backups/\`.\r
\r
server-snapshots-create = Crear Instantánea\r
\r
server-snapshots-created-toast = Instantánea creada.\r
\r
server-snapshots-empty = No hay instantáneas todavía.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Restaurar { $name } sobre los archivos del servidor actuales?\r
\r
server-snapshots-restored = Instantánea restaurada — reinicie el servidor para aplicar.\r
\r
server-snapshots-delete-confirm = ¿Eliminar { $name}?\r
\r
server-schedules-desc = Tareas recurrientes que el lanzador ejecuta mientras el servidor se está ejecutando.\r
\r
server-schedules-add = Añadir horario\r
\r
server-schedules-empty = Aún no hay programas.\r
\r
server-schedules-action = Accin\r
\r
server-schedules-command = Enviar comando de consola\r
\r
server-schedules-snapshot = Crear instantánea\r
\r
server-schedules-restart = Reiniciar servidor\r
\r
server-schedules-command-label = Comando de consola\r
\r
server-schedules-interval = Cada (segundos)\r
\r
server-schedules-interval-hint = Mínimo 10 segundos.\r
\r
server-schedules-enabled = Activado\r
\r
server-schedules-run-now = Ejecutar ahora\r
\r
server-schedules-executed = Programación ejecutada.\r
\r
server-schedules-created = Programación añadida.\r
\r
server-schedules-deleted = Programación eliminada.\r
\r
server-schedules-needs-command = Introduzca el comando de consola para enviar.\r
\r
server-schedules-never = Nunca\r
\r
server-schedules-on = En\r
\r
server-schedules-off = Apagado\r
\r
server-schedules-toggle = Cambiar este programa\r
\r
server-schedules-delete-confirm = ¿Eliminar el programa { $action}?\r
\r
server-schedules-col-action = Accin\r
\r
server-schedules-col-interval = Intervalo\r
\r
server-schedules-col-last = Última ejecución\r
\r
server-schedules-col-state = Estado\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Programar sólo fuego mientras el servidor está en ejecución.\r
\r
server-resources-desc = Configuración del servidor visual y los plugins/mods instalados.\r
\r
server-resources-config = Configuración del servidor\r
\r
server-resources-port = Puerto\r
\r
server-resources-max-players = Jugadores máximos\r
\r
server-resources-motd = MÁS\r
\r
server-resources-difficulty = Dificultad\r
\r
server-resources-gamemode = Gamodo\r
\r
server-resources-online-mode = Modo en línea\r
\r
server-resources-online-hint = El modo en línea rechaza clientes no autenticados. Desactivarlo necesita AuthMeRecargado.\r
\r
server-resources-saved = Configuración guardada — reinicie el servidor para aplicar.\r
\r
server-resources-content = Plugins y mods\r
\r
server-resources-content-empty = No hay archivos .jar instalados aún.\r
\r
server-resources-content-hint = Alterna un jar para activarlo o desactivarlo; importa jars reales para añadir contenido.\r
\r
server-resources-import = Importar .jar\r
\r
server-resources-imported = { $count } jar(s) importados.\r
\r
server-resources-enabled = Activado\r
\r
server-resources-disabled = Deshabilitado\r
\r
server-resources-folder = Carpeta\r
\r
server-settings-identity = Identidad del servidor\r
\r
server-settings-name = Nombre del servidor\r
\r
server-settings-name-hint = Renombrar mueve la carpeta del servidor — detenga el servidor primero.\r
\r
server-settings-rename = Renombrar\r
\r
server-settings-renamed = Servidor renombrado.\r
\r
server-settings-maintenance = Mantenimiento\r
\r
server-settings-auto-eula = Auto-aceptar el EULA\r
\r
server-settings-auto-eula-hint = Escribe eula=true en cada comienzo.\r
\r
server-settings-orphan-none = Ningún proceso huérfano.\r
\r
server-settings-orphan-clean = Limpiar huérfano\r
\r
server-settings-danger = Zona de peligro\r
\r
server-settings-delete-hint = Elimina el directorio del servidor y todos los archivos dentro del mismo.\r
\r
server-activity-desc = Registro de auditoría persistente de acciones del lanzador para este servidor (últimas 200 entradas).\r
\r
server-activity-empty = Ninguna actividad registrada aún.\r
\r
server-activity-col-time = Hora\r
\r
server-activity-col-event = Evento\r
\r
server-activity-col-detail = Detalle\r
\r
server-activity-refresh = Refrescar\r
\r
server-activity-started = Servidor iniciado\r
\r
server-activity-stopped = Servidor detenido\r
\r
server-activity-killed = Servidor cerrado\r
\r
server-activity-orphan_cleaned = Huérfano limpiado\r
\r
server-activity-command = Comando enviado\r
\r
server-activity-snapshot_created = Instantánea creada\r
\r
server-activity-snapshot_restored = Instantánea restaurada\r
\r
server-activity-file_modified = Archivo modificado\r
\r
server-activity-file_uploaded = Archivo subido\r
\r
server-activity-schedule_executed = Programación ejecutada\r
\r
server-activity-schedule_failed = Horario fallido\r
\r
server-activity-renamed = Servidor renombrado\r
\r
server-activity-eula = Configuración de EULA cambiada\r
\r
about-link-tangled = Espejo angulado (sólo lectura)\r
\r
about-credits-emoji = Artwork Emoj: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) y Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Autodescargar Java...\r
\r
java-download-vendor = Vendedor\r
\r
java-download-image-type = Tipo de paquete\r
\r
nav-home = Inicio\r
\r
page-home-title = Inicio\r
\r
page-home-subtitle = Tu biblioteca de un vistazo\r
\r
home-eyebrow = Lanzador TwilightMC\r
\r
home-welcome = Bienvenido de nuevo, { $name}\r
\r
home-welcome-guest = Bienvenido a TwilightMC\r
\r
home-resume-hint = Tu última sesión: { $name}\r
\r
home-resume-empty = Escoge una instancia para empezar a reproducir\r
\r
home-resume-title = Iniciar la instancia reproducida más recientemente\r
\r
home-resume = Reanudar último jugado\r
\r
home-recent = Volver a\r
\r
home-open-library = Abrir biblioteca\r
\r
home-play = Jugar\r
\r
home-open = Abrir\r
\r
home-open-title = Abrir la carpeta de la instancia\r
\r
home-never-played = Nunca jugado\r
\r
home-playtime-minutes = { $count } min jugados\r
\r
home-playtime-hours = { $count } h jugados\r
\r
home-no-recent = Aún no hay instancias reproducidas recientemente. Agrega una de la biblioteca para empezar.\r
\r
home-discover = Descubre en Modrinth\r
\r
home-discover-desc = Proyectos comunitarios de tendencia obtenidos bajo demanda. Sin anuncios, sin patrocinadores.\r
\r
home-filter-mods = Modos\r
\r
home-filter-modpacks = Modos\r
\r
home-discover-loading = Cargando proyectos…\r
\r
home-discover-offline = Desconectado — Modrinth no pudo ser alcanzado.\r
\r
home-discover-empty = Nada tendente en este momento.\r
\r
home-retry = Reintentar\r
\r
home-install = Instalar\r
\r
home-installed = Instalado { $name}\r
\r
home-need-instance = Crea primero una instancia y luego instala mods desde Inicio.\r
\r
home-view-project = Ver\r
\r
home-system = Instantánea del sistema\r
\r
home-servers-card = Servidores y P2P\r
\r
home-servers-card-desc = Administra tus servidores y conexiones con otros usuarios\r
\r
home-cas-card = Espacio CAS guardado\r
\r
home-cas-card-desc = { $size } en la tienda de enlaces compartidos\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Sólo el modo de desarrollador. Estos extremos exponen el estado del lanzador local — enlazarlos a localhost y requieren una clave API antes de exponerlos en cualquier lugar.\r
\r
settings-dev-debug-http-plain-warning = HTTP simple: el tráfico no está cifrado.\r
\r
settings-dev-debug-no-auth-warning = Ningún conjunto de claves API: cada llamada local es de confianza.\r
\r
settings-dev-debug-http-enabled = Activar punto final de depuración HTTP\r
\r
settings-dev-debug-protocol-port = Puerto\r
\r
settings-dev-debug-http-tls = Usar TLS\r
\r
settings-dev-debug-http-bind = Vinculado a 127.0.0.1 de forma predeterminada.\r
\r
settings-dev-debug-mcp-enabled = Activar endpoint MCP\r
\r
settings-dev-debug-mcp-port = Puerto MCP\r
\r
settings-dev-debug-mcp-bind = Vinculado a 127.0.0.1 de forma predeterminada.\r
\r
settings-dev-debug-require-key = Requiere clave API\r
\r
settings-dev-debug-no-key = Ninguna clave generada\r
\r
settings-dev-debug-generate-key = Generar clave\r
\r
settings-dev-debug-clear-key = Claro\r
\r
settings-dev-debug-copy-key = Copiar\r
\r
settings-dev-debug-cert = Certificado\r
\r
settings-dev-debug-cert-pending = aún no generado\r
\r
settings-dev-debug-copy-cert = Copiar ruta\r
\r
settings-dev-debug-scopes = Leer alcances\r
\r
settings-dev-debug-copy-mcp = Copiar configuración MCP\r
\r
settings-dev-debug-protocol-refresh = Refrescar\r
\r
settings-dev-debug-protocol-export = Exportar traza\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = No se han capturado eventos de depuración todavía.\r
\r
settings-dev-debug-key-generated = Clave API generada.\r
\r
settings-dev-debug-copied = Copiado al portapapeles.\r
\r
## Packs\r
\r
packs-delete-title = Eliminar { $name}\r
\r
wizard-modrinth-packs = Modrinth Modpacks\r
\r
wizard-modrinth-search = Buscar modpacks Modrinth…\r
\r
wizard-technic-packs = Modpacks de Tecnología\r
\r
wizard-technic-search = Buscar en modpacks Técnicos…\r
\r
wizard-atlauncher-packs = Modpacks ATLauncher\r
\r
wizard-atlauncher-search = Buscar modpacks ATLauncher…\r
\r
wizard-atlauncher-loading = Cargando modpacks ATLauncher…\r
\r
wizard-atlauncher-empty = Ningún paquete de mods ATLauncher coincide con esta búsqueda.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Alimentar a la Bestia\r
\r
wizard-ftb-import-only = Los paquetes FTB solo son importados. Descarga el paquete con la aplicación FTB o de la bestia. , luego importar el archivo aquí. TwilightMC no utiliza una clave API FTB.\r
\r
wizard-ftb-import-action = Importar un paquete FTB\r
\r
wizard-pack-version = Versión\r
\r
wizard-pack-install = Instalar\r
\r
wizard-pack-installing = Instalando…\r
\r
settings-services-pastebin = Servicio Pastebin\r
\r
settings-services-pastebin-desc = Registro / bloqueo de carga y compartición opcional. Tipo, URL base y token persisten; la URL base en blanco utiliza el valor predeterminado del servicio.\r
\r
settings-pastebin-type = Pegar tipo de servicio\r
\r
settings-pastebin-base-url = URL base\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = opcional\r
\r
settings-services-servers = Servidores de servicio\r
\r
settings-metadata-server = Servidor de metadatos\r
\r
settings-metadata-server-desc = Custom Meta v1 base URL; en blanco = cadena predeterminada Mojang/Prism/Freesm failover cadena.\r
\r
settings-assets-server = Servidor de recursos\r
\r
settings-fml-libraries-server = Servidor de bibliotecas FML heredado\r
\r
settings-fml-libraries-server-desc = Custom Legacy Forge/FML libraries base URL (Minecraft 1.5.2 and earlier); blank = default.\r
\r
settings-user-agent = Agente de usuario\r
\r
settings-use-default = Usar por defecto\r
\r
settings-services-api-keys = Claves API\r
\r
settings-msa-client-id = Autenticación de Microsoft (ID del cliente MSA)\r
\r
settings-msa-client-id-desc = Anulación personalizada; en blanco = predeterminado incorporado.\r
\r
settings-modrinth-token = Modrinth (Token Modrinth)\r
\r
settings-modrinth-token-placeholder = token personal opcional\r
\r
settings-modrinth-token-desc = Token personal opcional adjunto vía Autorización cuando está configurado; en blanco = sin llave. Nunca se vuelva a mostrar después de guardar.\r
\r
settings-technic-key = Tecnología (API Técnica / Clave de Plataforma)\r
\r
settings-technic-api-base = Tecnología API URL base\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Servicios guardados.\r
\r
wizard-curseforge-packs = Modpacks de CurseForge\r
\r
wizard-curseforge-search = Buscar modpacks de CurseForge…\r
\r
wizard-curseforge-keyless = CurseForge necesita una clave API y una integración activada. Configurarla en Ajustes -> Servicios -> Claves API -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Abrir en el navegador para descargar manualmente\r
\r
worlds-browse-curseforge = Navegar por los mundos MalseForge\r
\r
worlds-curseforge-title = Mundos de MalseForge\r
\r
worlds-curseforge-notice = Los mundos de CurseForge necesitan activar CurseForge + una clave API. Si un mundo está bloqueado para su distribución, ábrelo en su navegador e importe manualmente.\r
\r
worlds-curseforge-install = Instalar\r
\r
worlds-curseforge-blocked = Bloqueado para distribución\r
\r
worlds-curseforge-installed = Mundo CurseForge instalado.\r
\r
settings-pastebin-type-custom = Personalizado\r
\r
platform-custom = Personalizado\r
\r
platform-import = Importar\r
\r
platform-atlauncher = Lanzador\r
\r
platform-curseforge = Forja de maldición\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrinto\r
\r
platform-technic = Tecnología\r
\r
loader-none = Ninguna\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Forja\r
\r
loader-fabric = Tela\r
\r
loader-quilt = Silenciado\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Limpieza\r
\r
loader-legacy-fabric = Tela antigua\r
\r
loader-horizon = Horizón (Rust)\r
\r
browse-search-worlds-curseforge = Buscar en mundos de CurseForge.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Sólo descargable\r
\r
browse-worlds-no-downloadable = No hay mundos descargables que coincidan con este filtro.\r
\r
browse-worlds-searching = Buscando MalseForge.\r
\r
browse-worlds-files-loading = Cargando archivos del mundo.\r
\r
browse-worlds-select = Selecciona un mundo para inspeccionarlo.\r
\r
browse-worlds-files-empty = No hay archivos listados para este mundo.\r
\r
browse-worlds-file-version = Archivo del mundo\r
\r
browse-worlds-download-install = Descargar e instalar mundo\r
\r
browse-worlds-installing = Instalando mundo.\r
\r
browse-worlds-blocked-fallback = Este mundo está bloqueado para su distribución. Abre la página de CurseForge en tu navegador para descargarlo manualmente.\r
\r
browse-worlds-open-page = Abrir página de CurseForge\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Bloqueado para distribución\r
\r
download-stage-downloading = Bajando\r
\r
download-stage-installing = Instalando\r
\r
download-stage-resolving = Resolviendo\r
\r
download-stage-extracting = Extrayendo\r
\r
edit-components-loader-version = Versión del cargador: { $version}\r
\r
edit-components-loader-latest = último estable\r
\r
edit-loader-title = Cambiar cargador de mod\r
\r
edit-loader-desc = Actualiza los metadatos de esta instancia. Los artefactos del cargador se descargan en el lanzamiento; no se copian archivos ahora.\r
\r
edit-loader-horizon-note = Horizon es un motor nativo de Rust y no se puede cambiar desde aquí.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Versión del cargador (vacío = último estable)\r
\r
edit-loader-save = Aplicar cargador\r
\r
edit-loader-saving = Aplicando.\r
\r
edit-loader-saved = Cargador de mods actualizado.\r
\r
edit-vanilla-title = No hay cargador de mod instalado\r
\r
edit-vanilla-desc = Las instancias de Vanilla y Horizon no pueden ejecutar mods. Instalar Fabric, Quilt, Forge, NeoForge u otro cargador soportado en Componentes de Versiones, luego volver para añadir mods.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Instalar un cargador de mods antes de descargar mods.\r
\r
edit-show-incompatible = Mostrar incompatible\r
\r
edit-sort-enabled = Activado\r
\r
edit-sort-name = Nombre\r
\r
edit-sort-version = Versión\r
\r
edit-sort-size = Tamaño\r
\r
edit-sort-modified = Modificado\r
\r
edit-mods-no-match = Ningún mods instalados coincide con este filtro.\r
\r
edit-mod-actions = Acciones\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Activado\r
\r
edit-mod-disabled = Deshabilitado\r
\r
edit-mod-description-empty = Los metadatos de este mod no llevan descripción.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Fichero\r
\r
edit-mod-incompatible-badge = Incompatible\r
\r
edit-mod-incompatible-version = Este mod no fue construido para Minecraft { $version}.\r
\r
edit-select-mod-hint = Seleccione un mod para inspeccionar sus metadatos y activarlo, desactivarlo o eliminarlo.\r
\r
edit-view-configs = Ver configuraciones\r
\r
edit-view-configs-title = Abre la carpeta config de la instancia\r
\r
mod-show-incompatible = Mostrar incompatible\r
\r
mod-incompatible = Incompatible\r
\r
mod-incompatible-title = Versión incompatible\r
\r
mod-incompatible-confirm = Esta versión no coincide con la versión o el cargador de Minecraft de la instancia. ¿Instalar de todos modos?\r
\r
mod-install-anyway = Instalar de todos modos\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Algunos mods no se pudieron descargar automáticamente\r
\r
curse-blocked-explain = Estos mods de CurseForge están bloqueados para distribución de terceros o no pueden ser resueltos. Descárgalos en tu navegador, luego TwilightMC instala jars que coincidan en minecraft/mods automáticamente.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Abrir\r
\r
curse-blocked-open-all = Abrir todo\r
\r
curse-blocked-downloads-watcher = Ver la carpeta de descargas para que coincida con los archivos .jar\r
\r
curse-blocked-watching = Ver descargas\r
\r
curse-blocked-installed = Instalado\r
\r
curse-blocked-still-missing = Todavía falta\r
\r
curse-blocked-exact-url = URL de descarga exacta\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Datos de seguridad por Modgrade\r
\r
modgrade-view-page = Ver en Modgrade\r
\r
modgrade-confirmed-malware = Malware confirmado\r
\r
modgrade-warning = Aviso de seguridad\r
\r
modgrade-blocked-download = Descarga bloqueada: malware confirmado en esta plataforma\r
\r
modgrade-not-checked = No comprobado\r
\r
modgrade-offline = Desconectado: usando datos de seguridad en caché\r
\r
modgrade-feed-enabled = Canal malware modgrado (sin conexión, telemetría cero)\r
\r
modgrade-live-lookup-enabled = Búsqueda de proyectos en vivo (opt-in)\r
\r
modgrade-settings-section = Modificar seguridad\r
\r
settings-instances-source = Origen del directorio de instancias\r
\r
settings-instances-source-twilightmc = Directorio TwilightMC\r
\r
settings-instances-source-prism = Prisma / directorio MultiMC\r
\r
settings-instances-source-freesm = Directorio Freesm\r
\r
settings-instances-source-auto = Auto (preferir Prisma/Gratis)\r
\r
dialog-export-mrpack = Exportar Modrinth pack\r
\r
filter-mrpack = Modrinth pack (.mrpack)\r
\r
edit-export-mrpack = Exportar .mrpack\r
\r
settings-unlocked-secrets = Secretos desbloqueados\r
\r
settings-unlocked-secrets-desc = Temas secretos que has descubierto.\r
\r
settings-secret-theme = Tema secreto\r
\r
easter-egg-unlocked = Tema secreto desbloqueado: { $name}\r
\r
badapple-title = ¡Manzana!!\r
\r
badapple-play = Jugar\r
\r
badapple-pause = Pausa\r
\r
badapple-reset = Reset\r
\r
badapple-close = Cerrar\r
\r
badapple-canvas-label = Mala animación de silueta de Apple\r
\r
badapple-note = Un tributo monocromático a la silueta. No hay audio incluido.\r
\r
theme-preset-christmas-dark = Oscuro de Navidad\r
\r
theme-preset-christmas-light = Luz de Navidad\r
\r
settings-seasonal-theme = Tema estacional (Navidad automática en diciembre)\r
\r
settings-seasonal-theme-desc = Cambia automáticamente a Navidad Oscuro o Luz durante diciembre.\r
\r
settings-seasonal-enabled = Tema de temporada activado.\r
\r
settings-seasonal-disabled = Tema de temporada desactivado.\r
\r
settings-december-banner = Es Diciembre — pruebe Navidad Oscuro / Luz?\r
\r
settings-december-apply = Aplicar tema de Navidad\r
\r
settings-december-dismiss = Descartar\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Cargando componentes.\r
\r
vc-filter-placeholder = Filtrar componentes.\r
\r
vc-col-name = Nombre\r
\r
vc-col-version = Versión\r
\r
vc-col-type = Tipo\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Mapeo intermedio\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Personalizado\r
\r
vc-badge-custom = Personalizado\r
\r
vc-badge-disabled = Deshabilitado\r
\r
vc-toggle-enabled = Activado\r
\r
vc-saved = Componente guardado.\r
\r
vc-removed = Componente eliminado.\r
\r
vc-customized = Componente personalizado en un parche local.\r
\r
vc-reverted = Parche local revertido.\r
\r
vc-version-changed = Versión establecida a { $version}.\r
\r
vc-patch-saved = Parche guardado.\r
\r
vc-added = Componente añadido.\r
\r
vc-jarmod-added = Mod Jar añadido.\r
\r
vc-install-loader = Instalar cargador...\r
\r
vc-change-version = Cambiar versión...\r
\r
vc-move-up = Subir\r
\r
vc-move-down = Mover abajo\r
\r
vc-remove = Eliminar\r
\r
vc-customize = Personalizar\r
\r
vc-revert = Revertir\r
\r
vc-edit-json = Editar JSON...\r
\r
vc-add-empty = Añadir vacío...\r
\r
vc-add-jarmod = Añadir a Minecraft.jar...\r
\r
vc-download-all = Descargar todo\r
\r
vc-reload = Reload\r
\r
vc-apply = Aplicar\r
\r
vc-add = Añadir\r
\r
vc-loader-installed = Cargador instalado.\r
\r
vc-loader-note = Los mapeos intermedios y LWJGL se añaden automáticamente cuando sea necesario.\r
\r
vc-mapping-version = Versión intermedia (vacío = coincidir con Minecraft)\r
\r
vc-mapping-version-hint = emparejar Minecraft\r
\r
vc-change-version-title = Cambiar versión: { $name}\r
\r
vc-version-search = Buscar versiones.\r
\r
vc-version-manual = O introduzca una versión manualmente.\r
\r
vc-no-versions = No se encontraron versiones.\r
\r
vc-type-release = Liberar\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Beta antigua\r
\r
vc-type-old-alpha = Alfa antigua\r
\r
vc-recommended = recomendado\r
\r
vc-detail-kind = Amabilidad\r
\r
vc-detail-local-patch = Parche local\r
\r
vc-detail-requires = Requiere\r
\r
vc-edit-json-hint = Editando los parches locales/<uid>.json sobreescribiendo. UID no se puede cambiar.\r
\r
vc-empty-name = Nombre del componente\r
\r
vc-download-all-done = Componentes obtenidos { $count}.\r
\r
vc-detail-provenance = Provenza\r
\r
vc-provenance-upstream = Meta superior\r
\r
vc-detail-conflicts = Conflictos\r
\r
common-copied = Copiado\r
\r
server-copy-failed = No se pudo copiar\r
\r
server-state-crashed = Bloqueado\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Software\r
\r
server-tab-plugins = Plugins\r
\r
server-address = Dirección del servidor\r
\r
server-backups-open = Abrir\r
\r
server-snapshots-note = Nota\r
\r
server-snapshots-meta = Versión / archivos\r
\r
server-snapshots-created = Instantánea creada.\r
\r
server-software-desc = Cambiar, actualizar, downgrade, o reinstalar el software del servidor y la versión de Minecraft en su lugar. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\` y \`eula.txt\` se conservan.\r
\r
server-software-current = Actual\r
\r
server-software-label = Software del servidor\r
\r
server-software-version = Versión de Minecraft\r
\r
server-software-loader-version = Versión del cargador (opcional)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` son preservados; el artefacto stale es reresuelto.\r
\r
server-software-blocked-running = Detener el servidor antes de cambiar el software.\r
\r
server-software-applying = Aplicando.\r
\r
server-software-apply = Aplicar software\r
\r
server-software-updated = Software del servidor actualizado.\r
\r
server-plugins-desc = Administra \`.jar\`s en \`plugins/\` (Paper/Purpur/Velocity) o \`mods/\` (Fabric/Forge/NeoForge); habilita/deshabilita (\`.jar.disabled\`), sube, elimina y haz un clic en instalar desde Modrinth. Modgrade safety checked.\r
\r
server-plugins-add-local = Subir .jar\r
\r
server-plugins-empty = No hay plugins/mods instalados.\r
\r
server-plugins-added = Plugin añadido.\r
\r
server-plugins-installed = Plugin instalado.\r
\r
server-plugins-delete-confirm = ¿Eliminar { $name}?\r
\r
server-plugins-enable = Activar\r
\r
server-plugins-disable = Desactivar\r
\r
server-plugins-search-placeholder = Buscar plugins / mods Modrinth...\r
\r
server-plugins-no-results = Sin resultados.\r
\r
server-plugins-install = Instalar\r
\r
server-stop = Parar\r
\r
security-passed = Seguro / Pasado\r
\r
security-warning = Advertencia\r
\r
security-confirmed-malware = Malware confirmado\r
\r
security-unverified = No verificado / Purgado\r
\r
security-not-checked = No comprobado\r
\r
security-scan-safety = Escanear seguridad\r
\r
security-scan-plugins-safety = Escanear seguridad de plugins\r
\r
security-scanning = Escaneando.\r
\r
security-scanned = Escaneo de seguridad completo.\r
\r
security-scan-failed = Escaneo fallido.\r
\r
security-attribution = Datos de seguridad por Modgrade.\r
\r
security-section = Seguridad y exploración de malware\r
\r
security-offline-note = El feed malware.json sin conexión utiliza cero telemetría por mod; búsqueda en vivo sólo consulta IDs públicos Modrinth/CurseForge o hash de archivo seleccionado cuando se activa.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Verificación de hash Modrinth (version_file SHA-1)\r
\r
security-block-malware = El malware confirmado no puede ser descargado.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java y memoria\r
\r
inst-settings-tab-window = Ventana y consola\r
\r
inst-settings-tab-env = Entorno y Comandos\r
\r
inst-settings-tab-notes = Notas\r
\r
inst-settings-override = Anular ajustes globales\r
\r
inst-settings-reset = Restablecer valores por defecto globales\r
\r
inst-settings-save = Guardar ajustes\r
\r
inst-settings-saved = Configuración de instancia guardada.\r
\r
inst-settings-reset-done = Instancia anula el restablecimiento de los valores predeterminados globales.\r
\r
inst-settings-loading = Cargando ajustes de la instancia...\r
\r
inst-settings-save-failed = No se pudo guardar la configuración de la instancia.\r
\r
inst-settings-using-global = Usando la configuración global del lanzador.\r
\r
inst-settings-java-title = Instalación de Java\r
\r
inst-settings-java-select = Java Runtime descubierto\r
\r
inst-settings-java-auto = Autodetectar / Global por defecto\r
\r
inst-settings-java-path = Ejecutable Java personalizado\r
\r
inst-settings-java-path-placeholder = Ruta al ejecutable javaw / java\r
\r
inst-settings-java-browse = Navegar...\r
\r
inst-settings-java-skip-compat = Omitir comprobación de compatibilidad de Java\r
\r
inst-settings-memory-title = Colector de memoria y basura\r
\r
inst-settings-memory-min = Memoria mínima (MiB)\r
\r
inst-settings-memory-max = Memoria máxima (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Por defecto\r
\r
inst-settings-gc-auto = Auto\r
\r
inst-settings-gc-zgc = ZGC generacional\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = G1GC de Aikar\r
\r
inst-settings-gc-custom = Personalizado\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Aplicación de argumento\r
\r
inst-settings-jvm-mode-replace = Reemplazar argumentos JVM globales\r
\r
inst-settings-jvm-mode-append = Añadir a argumentos JVM globales\r
\r
inst-settings-jvm-args-placeholder = ej. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Ventana del juego\r
\r
inst-settings-window-maximized = Iniciar maximizado / pantalla completa\r
\r
inst-settings-window-width = Ancho de Ventana (px)\r
\r
inst-settings-window-height = Altura de Ventana (px)\r
\r
inst-settings-console-title = Consola y cuenta\r
\r
inst-settings-console-inherit = Heredar global\r
\r
inst-settings-console-yes = Sí\r
\r
inst-settings-console-no = Nu\r
\r
inst-settings-show-console = Mostrar consola mientras se ejecuta\r
\r
inst-settings-auto-close-console = Cierre automático de la consola al salir del juego de forma limpia\r
\r
inst-settings-account-label = Cuenta preferida\r
\r
inst-settings-account-global = Usar una cuenta global activa\r
\r
inst-settings-env-title = Variables de entorno\r
\r
inst-settings-env-desc = Variables de entorno personalizadas pasadas al proceso hijo de Minecraft.\r
\r
inst-settings-env-key = Nombre variable\r
\r
inst-settings-env-value = Valor\r
\r
inst-settings-env-add = Añadir variable\r
\r
inst-settings-env-empty = No hay variables de entorno definidas por instancia.\r
\r
inst-settings-commands-title = Comandos de lanzamiento y Hooks\r
\r
inst-settings-commands-warning = Nota de seguridad: Los comandos de envoltorio, pre-lanzamiento y post-salida se ejecutan directamente con sus privilegios de usuario locales. Sólo introduzca comandos en los que confíe.\r
\r
inst-settings-wrapper-cmd = Comando de envoltorio\r
\r
inst-settings-wrapper-placeholder = ej. gamemoderun o mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Comando de pre-lanzamiento\r
\r
inst-settings-prelaunch-placeholder = Ejecuta antes de iniciar Minecraft (no cero aborta el lanzamiento)\r
\r
inst-settings-postexit-cmd = Comando Post-exit\r
\r
inst-settings-postexit-placeholder = Ejecutar después de salir de Minecraft\r
\r
inst-settings-commands-vars-hint = Variables disponibles: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Notas de Instancia\r
\r
inst-settings-notes-desc = Notas personales, recordatorios de modpack o direcciones del servidor para esta instancia.\r
\r
inst-settings-notes-placeholder = Escribe notas para esta instancia...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Optimizar y deduplicar automáticamente después de la instalación\r
\r
cas-auto-deduplicate-desc = Ejecuta la no bloqueo de fondo deduplicación de mods/, resourcepacks/, y shaderpacks/ en el almacén CAS global cada vez que se habilita el enlace de copia cero.\r
\r
security-partly-checked = Parcialmente verificado\r
\r
security-modgrade-lookup = Búsqueda de Modgrade\r
\r
security-modgrade-lookup-title = Ejecutar comprobación API de Búsqueda de Modgrade Project\r
\r
security-modgrade-looking-up = Buscando...\r
\r
security-modgrade-lookup-done = Búsqueda de Modgrade completada ({ $count } elemento(s) marcado).\r
\r
security-modgrade-lookup-failed = La búsqueda de Modgrade falló.\r
\r
security-modgrade-view-page = Ver en Modgrade\r
`;export{r as default};
