const n=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Annulla\r
\r
common-save = Salva\r
\r
common-close = Chiudi\r
\r
common-open = Apri\r
\r
common-reset = Reset\r
\r
common-restore = Ripristina\r
\r
common-delete = Elimina\r
\r
common-clear = Pulisci\r
\r
common-copy = Copia\r
\r
common-rename = Rinomina\r
\r
common-back = Indietro\r
\r
common-next = Successivo\r
\r
common-add = Aggiungi\r
\r
common-retry = Riprova\r
\r
common-refresh = Aggiorna\r
\r
common-loading = Caricamento…\r
\r
common-unknown = sconosciuto\r
\r
common-none = nessuno\r
\r
common-on = il\r
\r
common-off = spento\r
\r
common-active = Attivo\r
\r
common-default = predefinito\r
\r
common-custom = personalizzato\r
\r
common-ok = OK\r
\r
backend-unavailable = Backend Tauri non disponibile in questa anteprima.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Avviso\r
\r
alert-cancel = Annulla\r
\r
alert-ok = OK\r
\r
toast-dismiss = Clicca per respingere\r
\r
toast-region-label = Notifiche\r
\r
toast-logs-copied = Registri copiati negli appunti.\r
\r
toast-copy-failed = Copia fallita: { $error}\r
\r
toast-launch-failed = Avvio fallito: { $error}\r
\r
toast-renamed = Rinominato in { $name}.\r
\r
toast-rename-failed = Rinomina fallita: { $error}\r
\r
toast-exported-twpack = Esportato { $name } come .twpack.\r
\r
toast-export-failed = Esportazione fallita: { $error}\r
\r
toast-shortcut-created = Scorciatoia creata: { $path}\r
\r
toast-shortcut-failed = Scorciatoia fallita: { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Istanze\r
\r
nav-servers = Server & P2P\r
\r
nav-downloads = Download\r
\r
nav-settings = Impostazioni\r
\r
nav-accounts = Account\r
\r
nav-add-instance = Aggiungi Istanza\r
\r
nav-manage-accounts = Gestisci account\r
\r
nav-manage-signin = gestisci & accedi\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Comprimi barra laterale\r
\r
nav-back-instances-title = Torna alla libreria di istanza\r
\r
mode-launcher = Launcher\r
\r
mode-client = Client\r
\r
status-ready = Pronto\r
\r
status-launching = Esecuzione { $name }…\r
\r
status-launching-server = Running { $name } → { $server }…\r
\r
status-launching-world = Running { $name } → world "{ $world }"…\r
\r
status-launch-failed = Avvio fallito\r
\r
status-modpack-installed = Modpack installato.\r
\r
status-instance-trash = Istanza spostata nel cestino.\r
\r
status-instance-deleted = Istanza eliminata.\r
\r
status-moved-group = Moved { $name } to { $group}.\r
\r
status-ungrouped = { $name } è ungrouped.\r
\r
status-copied = Copied { $name}.\r
\r
status-copy-failed = Copia fallita: { $error}\r
\r
status-renamed = Rinominato { $name } in { $newName}.\r
\r
status-exported = Esportato a { $path}.\r
\r
status-packing = Imballaggio con 7z…\r
\r
status-shortcut-created = Scorciatoia creata: { $path}\r
\r
status-instance-created = Instance { $name } creato.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Selettore file non disponibile in questa generazione.\r
\r
status-java-saved = Impostazioni Java salvate.\r
\r
status-folders-updated = Cartelle aggiornate.\r
\r
status-staging-cleaned = Staging pulito.\r
\r
page-instances-title = Istanze\r
\r
page-instances-subtitle = La tua biblioteca — apri la procedura guidata o rilascia un pacchetto.\r
\r
page-servers-title = Server & P2P\r
\r
page-servers-subtitle = Creare ed eseguire server locali con il tunnel Minekube Connect.\r
\r
page-downloads-title = Download\r
\r
page-downloads-subtitle = I download diretti atterrano in una tappa successiva.\r
\r
header-back-instances = Torna alle istanze\r
\r
action-add-instance = Aggiungi Istanza\r
\r
action-instance-folder = Cartella Istanza\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Impostazioni\r
\r
filter-instances = Filtra le istanze…\r
\r
console-title = Cassetto console (log in tempo reale)\r
\r
console-running = in esecuzione\r
\r
console-clear = Pulisci\r
\r
console-copy = Copia\r
\r
console-kill = Uccidi\r
\r
console-hide = Nascondi\r
\r
console-collapse = Comprimi console\r
\r
console-expand = Espandi console\r
\r
console-collapse-short = Comprimi\r
\r
console-kill-title = Termina il processo di gioco\r
\r
console-empty = L'output del gioco appare qui una volta lanciato.\r
\r
console-kill-requested = uccisione richiesta\r
\r
console-exit-code = Launcher ha scoperto che il processo era terminato, con il codice di uscita { $code }, o 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Istanze\r
\r
grid-no-match = Nessuna istanza corrisponde a "{ $query}".\r
\r
grid-empty-title = Ancora nessuna istanza\r
\r
grid-empty-body = Creane uno da un elenco di versioni, o rilascia un .mrpack / .twpack nella procedura guidata.\r
\r
grid-add = Aggiungi Istanza\r
\r
instance-never-played = Mai giocato\r
\r
instance-menu = Menu\r
\r
instance-play = Gioca\r
\r
instance-edit = Modifica Istanza\r
\r
instance-open-folder = Apri Cartella\r
\r
instance-view-logs = Visualizza Log\r
\r
instance-delete = Elimina\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, giocato l'ultima volta su { $date }, totale giocato per { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } installato\r
\r
instance-name = Nome istanza\r
\r
## Instance context panel\r
\r
ctx-aria = Dettagli istanza selezionati\r
\r
ctx-close-title = Chiudi pannello (Esc)\r
\r
ctx-close-aria = Pulisce la selezione e chiude il pannello di istanza\r
\r
ctx-change-icon-title = Cambia icona istanza\r
\r
ctx-change-icon-aria = Cambia l'icona per questa istanza\r
\r
ctx-rename-title = Rinomina istanza\r
\r
ctx-rename-aria = Rinomina istanza\r
\r
ctx-group = Gruppo\r
\r
ctx-launch-title = Avvia { $name}\r
\r
ctx-launch-running = Un gioco è già in esecuzione\r
\r
ctx-kill-title = Ferma la partita in esecuzione\r
\r
ctx-change-group-title = Sposta questa istanza in un altro gruppo\r
\r
ctx-group-none = Nessun gruppo\r
\r
ctx-new-group = Nuovo gruppo…\r
\r
ctx-add-group = Aggiungi\r
\r
ctx-folder-title = Apre la cartella di istanza\r
\r
ctx-folder-unknown = Memoria sconosciuta\r
\r
ctx-export-zip-title = Esporta questa istanza come .zip\r
\r
ctx-export-twpack-title = Esporta questa istanza come compresso .twpack (7z)\r
\r
ctx-copy-title = Clona questa istanza\r
\r
ctx-shortcut-title = Crea una scorciatoia desktop che avvia questa istanza\r
\r
action-launch = Avvia\r
\r
action-kill = Uccidi\r
\r
action-edit = Modifica\r
\r
action-change-group = Cambia Gruppo\r
\r
action-folder = Cartella\r
\r
action-export = Esporta\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Copia\r
\r
action-delete = Elimina\r
\r
action-shortcut = Crea Scorciatoia\r
\r
action-rename = Rinomina\r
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
client-no-account = Nessun account selezionato\r
\r
client-no-account-body = Scegli o crea un account per vedere il tuo personaggio qui.\r
\r
client-open-accounts = Apri account manager\r
\r
client-skin-title = Scambia il PNG del skin\r
\r
client-cape-title = Scambia il PNG del mantello\r
\r
client-reset-title = Torna all'aspetto predefinito\r
\r
client-skin = Pelle…\r
\r
client-cape = Capo…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Avvio rapido\r
\r
client-no-instances = Ancora nessuna istanza\r
\r
client-console-title = Apri il drawer console\r
\r
client-console = Console\r
\r
client-launch = GIOCO DI LAVORO\r
\r
client-game-running = GAME RUNNING…\r
\r
client-no-instance = nessuna istanza selezionata\r
\r
client-my-servers = I miei server\r
\r
client-servers-note = solo tu decidi cosa vive qui\r
\r
client-join = Entra\r
\r
client-join-title = Unisciti { $address } con { $instance}\r
\r
client-remove-pin = Rimuovi dai miei server\r
\r
client-no-pins = Ancora nessun server bloccato, aggiungine uno sotto.\r
\r
client-pin-name = Nome\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = Pin\r
\r
client-pin-invalid = L'indirizzo deve essere un hostname (opzionalmente host:port).\r
\r
accounts-overview = Panoramica\r
\r
accounts-add = Aggiungi Account\r
\r
accounts-saved = Account Salvati\r
\r
accounts-sections-aria = Sezione account\r
\r
accounts-overview-title = Panoramica account\r
\r
accounts-overview-desc = Il carattere lancia l'uso, con lo strato esterno cappello/giacca incluso.\r
\r
accounts-preview-title = Anteprima { $name}\r
\r
accounts-active-badge = ATTIVO\r
\r
accounts-uuid = Profilo UUID\r
\r
accounts-skin-source = Sorgente della pelle\r
\r
accounts-cape = Capo\r
\r
accounts-renewable = Token rinnovabile\r
\r
accounts-skin-default = predefinito (Steve/Alex)\r
\r
accounts-skin-custom = skin personalizzata\r
\r
accounts-cape-custom = mantello personalizzato\r
\r
accounts-none = nessuno\r
\r
accounts-token-yes = sì — aggiornamento silenzioso disponibile\r
\r
accounts-token-no = no\r
\r
accounts-empty-title = Ancora nessun account\r
\r
accounts-empty-body = Aggiungi un profilo offline, accedi con Ely.by o Microsoft, o punto in qualsiasi server Yggdrasil personalizzato — tutto vive nella sezione Aggiungi account.\r
\r
accounts-add-one = Aggiungi un account\r
\r
accounts-add-title = Aggiungi account\r
\r
accounts-add-desc = Profili offline, Ely.by (browser o codice del dispositivo), Microsoft e server Yggdrasil personalizzati.\r
\r
accounts-saved-title = Account salvati\r
\r
accounts-saved-desc = Imposta il profilo attivo, rinnova i token in silenzio, modifica le skin — o rimuovi gli account.\r
\r
account-type-offline = Offline\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Pelle e mantello\r
\r
account-refresh-title = Rinnova silenziosamente il token di questo account\r
\r
account-refreshing = Aggiornamento…\r
\r
account-refresh = Aggiorna token\r
\r
account-set-active = Imposta attivo\r
\r
account-remove = Rimuovi\r
\r
accounts-remove-confirm-title = Rimuovere { $name}?\r
\r
accounts-remove-confirm = Questo account e i suoi dati skin salvati verranno rimossi dal launcher. Puoi aggiungerli di nuovo più tardi.\r
\r
accounts-removed = Account rimosso\r
\r
account-no-accounts = Ancora nessun account — aggiungine uno sopra.\r
\r
account-skin-label = Skin:\r
\r
account-cape-label = Capo:\r
\r
account-editor-save = Salva\r
\r
account-editor-clear = Pulisci\r
\r
choose-skin = Scegli uno skin PNG\r
\r
choose-cape = Scegli un PNG cape\r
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
signin-tab-custom = Personalizzato\r
\r
signin-offline-placeholder = Nome utente offline (3-16 lettere, cifre, _)\r
\r
signin-offline-uuid = Anteprima di JVM UUID v3:\r
\r
signin-offline-note = Nessuna password, nessuna convalida — il gioco viene eseguito come questo nome utente con un UUID offline deterministico.\r
\r
signin-add = Aggiungi\r
\r
signin-ms = Accedi con Microsoft\r
\r
signin-ms-note = Un codice dispositivo apre l'accesso a microsoft.com/link — nessuna password entra mai nel launcher.\r
\r
signin-requesting = Richiesta codice dispositivo…\r
\r
signin-enter-code = Inserisci questo codice a\r
\r
signin-device-code = Codice del dispositivo\r
\r
signin-copied = Copiato\r
\r
signin-copy-code = Copia codice\r
\r
signin-restart = Riavvia\r
\r
signin-waiting = In attesa che tu finisca di accedere…\r
\r
signin-signed-in = Accesso - account salvato.\r
\r
signin-ely-done = Accesso - l'account Ely.by è salvato e attivo.\r
\r
signin-another = Accedi ad un altro account\r
\r
signin-ely-title = Accedi con Ely.by\r
\r
signin-ely-browser = Accedi con il browser (consigliato)\r
\r
signin-ely-waiting = In attesa del browser…\r
\r
signin-ely-browser-note = Apre account.ely.by nel browser e ritorna automaticamente — nessuna password entra mai nel launcher.\r
\r
signin-ely-device = Usa invece un codice del dispositivo\r
\r
signin-ely-open = Apri pagina\r
\r
signin-ely-classic = Login classico (fallback) — nome utente e password\r
\r
signin-ely-classic-note = La tua pelle, cape e UUID provengono direttamente da Ely.by. Lancia l'agente authlib-injector SHA-256 verificato mirato a authserver.ely.by — nessun URL da configurare.\r
\r
signin-username-email = Ely.by nome utente o email\r
\r
signin-password = Password\r
\r
signin-signing-in = Accesso a…\r
\r
signin-sign-in = Accedi\r
\r
signin-custom-url = Url Del Server (authlib-injector)\r
\r
signin-custom-username = Nome utente (3-16 lettere, cifre, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Cape PNG:\r
\r
signin-add-custom = Aggiungi account personalizzato\r
\r
signin-custom-note = Il launcher recupera automaticamente l'agente authlib-injector verificato SHA-256 in <shared>/libraries/ al prossimo avvio di questo account.\r
\r
## Settings\r
\r
settings-sections-aria = Sezione impostazioni\r
\r
settings-back-title = Torna alla libreria di istanza\r
\r
settings-appearance = Aspetto\r
\r
settings-java = Java & Memoria\r
\r
settings-horizon = Motore Orizzonte\r
\r
settings-storage = Cartelle\r
\r
settings-api = Servizi\r
\r
settings-accessibility = Accessibilità\r
\r
settings-about = Informazioni Su & Aggiornamenti\r
\r
settings-accounts-title = Apri la pagina Accounts dedicata\r
\r
settings-appearance-title = Aspetto\r
\r
settings-appearance-desc = Modalità tema e accento che ricolora l'intero launcher.\r
\r
settings-theme = Tema\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Terreno scuro\r
\r
settings-light-ground = Terreno leggero\r
\r
settings-accent = Colore accento\r
\r
settings-icon-pack = Pacchetto icone\r
\r
settings-icon-pack-desc = Il set di glifi usato attraverso il launcher. Fluent (Auto) segue il tema.\r
\r
pack-hint-fluent-auto = Freesm Fluent · segue il tema\r
\r
pack-hint-fluent = Freesm Fluent · inchiostro leggero\r
\r
pack-hint-fluent_dark = Freesm Fluent · inchiostro bianco\r
\r
pack-hint-breeze_dark = Prisma · KDE Breeze dark\r
\r
pack-hint-breeze_light = Prisma · KDE Breeze light\r
\r
pack-hint-pe_colored = Prisma · PE a colori\r
\r
pack-hint-twemoji = Emoji glifi · l'aspetto classico\r
\r
theme-preset-twilight-dark = Crepuscolo Scuro\r
\r
theme-preset-twilight-light = Luce Crepuscolare\r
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
theme-preset-gruvbox-dark = Gruvbox Dark\r
\r
theme-preset-gruvbox-light = Gruvbox Light\r
\r
theme-preset-high-contrast = Alto Contrasto\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Luce Fluente\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Breeze Dark\r
\r
icon-pack-breeze_light = Brezza Leggera\r
\r
icon-pack-pe_colored = Prisma PE Colorato\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Crea un tema personalizzato\r
\r
settings-custom-theme-desc = Costruisci la tua tavolozza; vive in questo browser e si unisce alla griglia sopra.\r
\r
settings-theme-name = Nome del tema\r
\r
settings-ground-type = Tipo di terreno\r
\r
settings-dark = Scuro\r
\r
settings-light = Chiaro\r
\r
settings-token-bg1 = Tela\r
\r
settings-token-bg2 = Superficie\r
\r
settings-token-bg3 = Sottile\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Testo\r
\r
settings-token-fg2 = Testo silenziato\r
\r
settings-token-accent1 = Accento\r
\r
settings-token-accent2 = Accento stellare\r
\r
settings-token-color-label = { $label } colore\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Clona tema attivo\r
\r
settings-save-theme = Salva tema\r
\r
settings-import-export = Importa / esporta\r
\r
settings-theme-json = Incolla un tema JSON esportato qui\r
\r
settings-export-draft = Esporta bozza\r
\r
settings-import-json = Importa da JSON\r
\r
settings-clone-title = Copia i colori del tema attivo nel costruttore\r
\r
settings-export-title = Scrive la bozza del costruttore nel campo\r
\r
settings-import-title = Salva il JSON nel campo come tema personalizzato e lo applica\r
\r
settings-custom-loaded = Caricato i token del tema attivo — modifica e salva.\r
\r
settings-theme-saved = Salvato “{ $name}”.\r
\r
settings-theme-deleted = Tema eliminato.\r
\r
settings-theme-exported = Tema JSON scritto qui sotto — copialo per condividere.\r
\r
settings-theme-expected = Atteso un oggetto tema.\r
\r
settings-theme-imported = Importato “{ $name}”.\r
\r
settings-theme-import-failed = Importazione fallita: { $error}\r
\r
settings-delete-theme = Elimina { $name}\r
\r
settings-language = Lingua\r
\r
settings-language-desc = Scegli la lingua del launcher. Le modifiche si applicano immediatamente.\r
\r
language-en-US = Inglese (US)\r
\r
language-vi-VN = Tie (In corso)\r
\r
settings-language-translations-title = Aiuta a tradurre TwilightMC\r
\r
settings-language-fluent-desc = Tutte le stringhe sono file .ftl Project Fluent in locales/<lang>/main.ftl. Le traduzioni sono guidate dalla comunità su Crowdin — le lingue mancanti ricadono in inglese.\r
\r
settings-crowdin = Traduci su Crowdin\r
\r
settings-java-title = Java & Memoria\r
\r
settings-java-desc = Quale JVM esegue il gioco e quanta memoria riceve.\r
\r
settings-java-runtime = Java runtime\r
\r
settings-java-auto = Auto-discovery (raccomandato)\r
\r
settings-java-option = Java { $major } — { $home}\r
\r
settings-java-custom-option = Custom — { $path}\r
\r
settings-java-probing = Radici del sistema di sondaggio…\r
\r
settings-java-none = Nessun runtime rilevato.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Sfoglia / Aggiungi Java Personalizzato…\r
\r
settings-java-checking = Controllo…\r
\r
settings-java-apply = Applica\r
\r
settings-java-active = Durata attiva:\r
\r
settings-java-auto-lower = auto-discovery\r
\r
settings-java-not-applied = (selezione non ancora applicata)\r
\r
settings-java-added = Aggiunto Java { $major } ({ $version})\r
\r
settings-java-applied = Applicato. I lanci utilizzeranno questa esecuzione.\r
\r
settings-java-reverted = Ripristinato alla scoperta automatica.\r
\r
settings-java-active-badge = attivo\r
\r
settings-memory-title = Assegnazione memoria\r
\r
settings-memory-hint = 0 = default. Consigliato: 2048–4096.\r
\r
settings-save-java = Salva impostazioni Java\r
\r
settings-gc-preset = Preset Collettore Spazzatura\r
\r
settings-gc-default = Predefinito (predefinito JVM)\r
\r
settings-gc-auto = Automatico (intelligente)\r
\r
settings-gc-zgc = Zgc Generazionale\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = G1GC Dell'Aikar\r
\r
settings-gc-custom = Personalizzato\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Anteprima dei flag JVM dal vivo\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Seleziona un eseguibile Java\r
\r
filter-java = Java\r
\r
settings-horizon-title = Motore Orizzonte\r
\r
settings-horizon-desc = Il motore nativo Ruggine. Le istanze create con il loader Horizon eseguono mondi vaniglia senza JVM; il launcher scarica e verifica gli asset di Mojang nel negozio condiviso prima di ogni lancio. Il binario non è mai in bundle — punta il launcher alla tua costruzione.\r
\r
settings-horizon-store = horizon-resources/ + assets/objects/…\r
\r
settings-horizon-binary = Binario di Orizzonte\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (vuoto = non configurato)\r
\r
settings-horizon-browse = Sfoglia…\r
\r
settings-horizon-save = Salva\r
\r
settings-horizon-configured = Configurato\r
\r
settings-horizon-not-configured = Non configurato\r
\r
settings-horizon-missing = (file non trovato)\r
\r
settings-horizon-saved = Salvato. Le istanze Horizon verranno lanciate con questo binario.\r
\r
settings-horizon-cleared = Cancellato. Le istanze di Orizzonte non possono essere avviate fino a quando non è impostato un binario.\r
\r
settings-horizon-contract = Contratto di lancio:\r
\r
settings-horizon-contract-note = I flussi di uscita Horizon nel cassetto della consola; fermare il motore utilizza lo stesso kill dell'albero di processo delle istanze di Java.\r
\r
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Rileva installato\r
\r
settings-horizon-detected = Costruzioni rilevate\r
\r
settings-horizon-none-detected = Nessuna build locale trovata.\r
\r
settings-horizon-use = Usa\r
\r
settings-horizon-releases = Rilasci disponibili\r
\r
settings-horizon-latest = Ultima stabile\r
\r
settings-horizon-install = Installa rilascio\r
\r
settings-horizon-installed = Installato { $tag }. Ora è il binario Horizon attivo.\r
\r
settings-horizon-no-platform = Nessuna build pubblicata esiste per questa piattaforma.\r
\r
dev-mode-unlocked = Modalità sviluppatore sbloccato.\r
\r
settings-dev-title = Sviluppatore\r
\r
settings-dev-desc = Diagnostica avanzata e strumenti di debug per gli sviluppatori di launcher e mod. Le modifiche qui riguardano ogni lancio di JVM.\r
\r
settings-dev-hint = Versione TwilightMC\r
\r
settings-dev-mode = Modalità Sviluppatore\r
\r
settings-dev-mode-desc = Rivela gli strumenti di sviluppo e abilita la scorciatoia dell'ispettore WebView (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modding & Debugging\r
\r
settings-dev-jdwp = debugger JDWP (avvio JVM)\r
\r
settings-dev-jdwp-port = Porta JDWP\r
\r
settings-dev-mixin = Esportazione del debug Mixin + registrazione dettagliata\r
\r
settings-dev-filesystem = Diagnostica del filesystem & CAS\r
\r
settings-dev-symlinks = Collegamenti simbolici senza privilegi\r
\r
settings-dev-symlinks-na = Non applicabile su questa piattaforma\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Strategia di collegamento\r
\r
settings-dev-refresh = Aggiorna diagnostica\r
\r
settings-dev-storage = Archiviazione e staging\r
\r
settings-dev-inspect-config = Ispeziona twilight_config.json\r
\r
settings-dev-config-title = Configurazione launcher raw\r
\r
settings-dev-close = Chiudi\r
\r
dev-actions-title = Azioni sviluppatore\r
\r
dev-copy-command = Copia Comando Di Lancio Raw\r
\r
dev-copy-id = Copia Id Istanza / Slug\r
\r
dev-copy-path = Copia Percorso Archiviazione\r
\r
dev-copied-command = Comando di lancio grezzo copiato.\r
\r
dev-copied-id = Id istanza copiato.\r
\r
dev-copied-path = Percorso di archiviazione copiato.\r
\r
settings-choose-horizon = Seleziona il binario del motore Horizon\r
\r
filter-executable = Eseguibile\r
\r
settings-folders-title = Cartelle\r
\r
settings-folders-desc = Dove vivono, librerie, mod e download. Gli input vuoti mantengono il valore predefinito nella cartella dati dell'app.\r
\r
cas-title = Collegamenti Globali Cas E Zero-Copia\r
\r
cas-desc = Un negozio di contenuti condiviso (uv-style) deduplica i jar di mod attraverso le istanze mentre il lancio continua a funzionare — il link di mod dal CAS invece di duplicare.\r
\r
cas-enable = Usa collegamenti fissi/simboli/giunzioni CAS\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = CAS size: { $size}\r
\r
cas-refresh = Aggiorna\r
\r
cas-optimize = Ottimizza Le Istanze & Deduplicate\r
\r
cas-done-deduplicate = File Optimized { $files } — reclaimed { $size}.\r
\r
cas-gc = Pulisci Cache Non Usata (Gc)\r
\r
cas-done-gc = Removed { $count } inused CAS blob(s) ({ $size } ha reclamato).\r
\r
settings-app-data = Cartella dati app\r
\r
settings-open-app-data = Apre la cartella dati dell'app nel file explorer\r
\r
settings-folder-default = (predefinito)\r
\r
settings-folder-custom = (doganale)\r
\r
settings-folder-reset-title = Torna alla sottocartella predefinita di app-data\r
\r
settings-folder-pick = Scegli una directory\r
\r
settings-folder-open = Apre questa cartella nell'esploratore di file\r
\r
settings-staging = Staging: { $path}\r
\r
settings-purge = Elimina staging\r
\r
settings-purge-title = Spinge l'area di staging\r
\r
settings-purge-running = Non disponibile mentre una partita è in esecuzione\r
\r
settings-folder-instances = Istanze\r
\r
settings-folder-instances-hint = Libreria di istanza; adotta un Prisma o un negozio FreesmLauncher esistente quando presente\r
\r
settings-folder-shared = Librerie & Risorse Condivise\r
\r
settings-folder-shared-hint = La libreria Artefatto lancia attingere\r
\r
settings-folder-versions = Versioni\r
\r
settings-folder-versions-hint = Metadati di versione & jars\r
\r
settings-folder-mods = Mods\r
\r
settings-folder-mods-hint = Cartella delle mod centrali / cache\r
\r
settings-folder-icons = Icone\r
\r
settings-folder-icons-hint = Icone istanza personalizzata\r
\r
settings-folder-java = Java Runtimes\r
\r
settings-folder-java-hint = Scaricato Automaticamente Java\r
\r
settings-folder-skins = Skin\r
\r
settings-folder-skins-hint = Skin locali e negozio di mantelle gratuite\r
\r
settings-folder-downloads = Download\r
\r
settings-folder-downloads-hint = Download e staging temporaneo\r
\r
settings-folder-servers = Server\r
\r
settings-folder-servers-hint = Radice del gestore server (una cartella per server)\r
\r
settings-api-title = Servizi\r
\r
settings-api-desc = Chiavi opzionali per API di terze parti. Il launcher funziona completamente senza di loro — ogni flusso predefinito è keyless.\r
\r
settings-cf-key = Chiave API di CurseForge\r
\r
settings-cf-configured = (configurato)\r
\r
settings-cf-not-set = (non impostato)\r
\r
settings-cf-desc = Facoltativo: ottieni la tua chiave da CurseForge per Studios, o ottieni uno tramite Freesm Launcher se preferisci. Utilizzato dal browser mod in-app CurseForge e per scaricare automaticamente le mod dai pacchetti di CurseForge importati; salvato localmente e mai in bundle.\r
\r
settings-cf-enabled = Abilita l'integrazione di CurseForge\r
\r
settings-cf-enabled-hint = Disattiva ogni chiamata API di CurseForge. Importazioni senza chiave e download di Modrinth continuano a funzionare.\r
\r
settings-cf-get-key = Ottieni la tua chiave API CurseForge su console.curseforge.com\r
\r
settings-cf-placeholder-saved = •••••••••••• (salvato — incolla una nuova chiave da sostituire)\r
\r
settings-cf-placeholder = Incolla la tua chiave API di CurseForge\r
\r
settings-cf-save-title = Salva la chiave API CurseForge (cancella vuota)\r
\r
settings-cf-saved = Salvato. I pacchetti di CurseForge importati risolveranno i loro download delle mod.\r
\r
settings-cf-cleared = Cancellato. Il flusso del tasto zero (Modrinth core mods + importazione manuale) rimane attivo.\r
\r
settings-a11y-title = Accessibilità\r
\r
settings-a11y-desc = Profili assistivi che adattano suggerimenti, installazioni e configurazione pre-lancio per gli utenti di screen-reader e didascalia.\r
\r
settings-blind-title = Modalità Cieca\r
\r
settings-blind-desc = Lettore dello schermo & navigazione audio. Suggerisce l'accesso a Minecraft e mod spazio-audio su tessuto; Il tessuto è fortemente raccomandato su Vaniglia o Orizzonta.\r
\r
settings-blind-aria = Modalità cieca (screen reader e navigazione audio): suggerisce l'accesso a Minecraft su tessuto e consiglia tessuto su Vaniglia o Horizon\r
\r
settings-blind-toggle = Attiva/Disattiva Modalità Ciechi\r
\r
settings-deaf-title = Modalità Sorda\r
\r
settings-deaf-desc = Sottotitoli chiusi e suggerimenti visivi. Forza showSottotitoli:true in options.txt prima di ogni lancio e suggerisce mod Fabric con suono visivo.\r
\r
settings-deaf-aria = Modalità sorda (didascalie chiuse e suggerimenti visivi): forza mostraSottotitoli true in options.txt prima del lancio e suggerisce mod Fabric visivo-sound\r
\r
settings-deaf-toggle = Attiva/Disattiva Modalità Sorda\r
\r
settings-a11y-status = Blind Mode is { $blind }. Deaf Mode is { $deaf}.\r
\r
settings-about-title = Informazioni Su & Aggiornamenti\r
\r
settings-about-desc = Genera informazioni e link di progetto.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Rilascio (build stabili)\r
\r
settings-report = Segnala un problema\r
\r
settings-kofi = Supporto su Ko-fi\r
\r
settings-about-footer = Un lanciatore di Minecraft open-source. Vanilla, Fabric e Quilt oggi; più caricatori atterra in tappe successive.\r
\r
## Edit instance\r
\r
edit-sections-aria = Sezione istanza\r
\r
edit-back = Torna alla Home\r
\r
edit-components = Componenti Versione\r
\r
edit-mods = Mods\r
\r
edit-screenshots = Screenshot\r
\r
edit-logs = Registri\r
\r
edit-settings = Impostazioni\r
\r
edit-components-title = Componenti Versione\r
\r
edit-components-desc = La versione stack di questa istanza si avvia.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Loader: { $loader}\r
\r
edit-components-last = Ultimo gioco: { $date}\r
\r
edit-components-never = mai\r
\r
edit-components-future = Il cambio componente di versione (su/downgrade con progressione) atterra in una pietra miliare successiva.\r
\r
edit-mods-desc = Ogni .jar nella cartella mod di questa istanza; attivando la rinominazione al suo posto.\r
\r
edit-mods-installed = Installato ({ $count})\r
\r
edit-filter-mods = Filtro mod installate…\r
\r
edit-get-more-mods-title = Sfoglia e installa le mod direttamente da Modrinth\r
\r
edit-get-more-mods = Ottieni Più Mods\r
\r
edit-enable = Abilita\r
\r
edit-disable = Disabilita\r
\r
edit-delete-mod = Elimina { $name}\r
\r
edit-mods-loading = Caricamento mod…\r
\r
edit-mods-empty = Nessuna mod installata — utilizzare Aggiungi mod per scegliere i file .jar o ottenere più mod.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Apri Cartella Mods\r
\r
edit-open-mods-title = Apre la cartella delle mod di istanza\r
\r
edit-worlds = Mondi\r
\r
edit-worlds-title = Mondi\r
\r
edit-worlds-desc = Mondi giocatore singolo in minecraft/saves. I backup sono archivi zip nella cartella di backup delle istanze.\r
\r
worlds-installed = Worlds ({ $count})\r
\r
worlds-launch = Gioca\r
\r
worlds-launch-title = Lancia il gioco direttamente in { $name}\r
\r
worlds-backup = Backup\r
\r
worlds-backup-title = Zips { $name } nella cartella di backup\r
\r
worlds-backup-done = Backed up { $name } → { $path}\r
\r
worlds-loading = Caricamento mondi…\r
\r
worlds-empty = Ancora nessun mondo — crea uno in gioco e si presenta qui.\r
\r
worlds-backups = Backups ({ $count})\r
\r
worlds-backups-empty = Ancora nessun backup — utilizzare Backup per comprimere un mondo.\r
\r
worlds-open-backups = Apri Cartella Dei Backup\r
\r
worlds-open-backups-title = Apre la cartella di backup di istanza\r
\r
worlds-restore-title = Ripristina il mondo dentro { $name } nella cartella di salvataggio\r
\r
worlds-restore-confirm-title = Ripristinare questo backup?\r
\r
worlds-restore-confirm = Ripristinare il mondo all'interno di { $name } sostituisce la cartella del mondo corrente con lo stesso nome. Il gioco non dovrebbe essere in esecuzione.\r
\r
worlds-restore-done = Ripristinato il mondo da { $name}.\r
\r
edit-resourcepacks = Pacchetti Di Risorse\r
\r
edit-resourcepacks-title = Pacchetti Di Risorse\r
\r
edit-resourcepacks-desc = Imballare gli archivi in minecraft/resourcepack, prima i più nuovi.\r
\r
edit-shaderpacks = Pacchetti Shader\r
\r
edit-shaderpacks-title = Pacchetti Shader\r
\r
edit-shaderpacks-desc = Gli archivi Shader in minecraft/shaderpacks, i più recenti prima.\r
\r
packs-installed = Installato ({ $count})\r
\r
packs-loading = Caricamento pacchetti…\r
\r
packs-empty = Ancora nessun pacchetto — scarica uno da Modrinth o importa un .zip.\r
\r
packs-browse-packs = Sfoglia pacchetti di risorse su Modrinth\r
\r
packs-browse-shaders = Sfoglia i pacchetti Shader su Modrinth\r
\r
packs-browse-title = Cerca Modrinth per pacchetti compatibili con questa build\r
\r
packs-add = Importa .zip…\r
\r
packs-add-title = Scegli gli archivi da importare\r
\r
packs-open-packs = Apri Cartella Pacchetti Risorse\r
\r
packs-open-packs-title = Apre la cartella resourcepacks\r
\r
packs-open-shaders = Apri Cartella Shader\r
\r
packs-open-shaders-title = Apre la cartella shaderpacks\r
\r
packs-download = Scarica\r
\r
packs-download-title = Scarica il pacchetto selezionato nella cartella pacchetti\r
\r
packs-downloaded = Scaricato { $name}.\r
\r
packs-delete-confirm-title = Eliminare questo pacchetto?\r
\r
packs-delete-confirm = Rimuove { $name } dalla cartella pacchetti per sempre.\r
\r
packs-fonts-confirm-title = Il pacchetto di risorse contiene caratteri\r
\r
packs-fonts-confirm =\r
    { $name } contains { $count } { $count ->\r
        [one] font file\r
       *[other] font files\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 e più recente possono eseguire il codice da un carattere .ttf dannoso in un pacchetto di risorse (Minecraft2Shell). Importa solo i pacchetti che ti fidi.\r
\r
packs-fonts-confirm-action = Importa comunque\r
\r
packs-fonts-cancelled = Import cancelled: { $name } contiene caratteri e non è stato copiato.\r
\r
screenshots-copy-image = Copia Immagine\r
\r
screenshots-copy-path = Copia Percorso\r
\r
screenshots-copied-image = Immagine copiata negli appunti.\r
\r
screenshots-copied-path = Percorso copiato negli appunti.\r
\r
screenshots-open-folder = Apri Cartella\r
\r
screenshots-copy-image-error = Screenshot non è ancora caricato.\r
\r
screenshots-preview-unavailable = Anteprima non disponibile\r
\r
logs-copy-log = Copia Registro\r
\r
logs-copied-log = Registro copiato negli appunti.\r
\r
logs-empty-content = (file di log vuoto)\r
\r
logs-select-hint = Selezionare un log o un crash report per visualizzarne il contenuto.\r
\r
screenshots-delete-confirm-title = Eliminare questa schermata?\r
\r
screenshots-delete-confirm = Rimuove { $name } dalla cartella screenshot per sempre.\r
\r
screenshots-deleted = Screenshot eliminato.\r
\r
edit-screenshots-title = Screenshot\r
\r
edit-screenshots-desc = Ogni PNG in minecraft/screenshots, prima più recente.\r
\r
edit-screenshots-loading = Caricamento screenshot…\r
\r
edit-screenshots-empty = Ancora nessuno screenshot — premi F2 nel gioco per catturarne uno.\r
\r
edit-open-screenshots = Apri Cartella Screenshot\r
\r
edit-open-screenshots-title = Apre la cartella screenshot\r
\r
edit-logs-title = Registri\r
\r
edit-logs-desc = Registra i file in minecraft/log, il più recente primo. L'output del gioco in tempo reale viene visualizzato nel cassetto console.\r
\r
edit-logs-loading = Caricamento log…\r
\r
edit-logs-empty = Ancora nessun file di registro — i registri appaiono dopo il primo lancio.\r
\r
edit-open-log-title = Apre questo file di registro\r
\r
edit-open-console = Apri console\r
\r
edit-open-logs = Apri Cartella Registri\r
\r
edit-open-logs-title = Apre la cartella di log\r
\r
edit-open-crash-reports = Rapporti Crash\r
\r
edit-open-crash-reports-title = Apre la cartella dei crash report\r
\r
edit-settings-title = Impostazioni Istanza\r
\r
edit-settings-desc = Layout su disco di questa istanza.\r
\r
edit-name = Nome istanza\r
\r
edit-name-desc = Il nome del display attraverso la griglia e il pannello contestuale; l'id della cartella rimane messo.\r
\r
edit-game-folder = Cartella del gioco: { $path}\r
\r
edit-mods-folder = Cartella mods: { $path}\r
\r
edit-icon-title = Icona istanza\r
\r
edit-icon-desc = Scegli un'icona di lancio, un Twemoji o un'immagine personalizzata.\r
\r
edit-change-icon = Cambia icona…\r
\r
edit-export-title = Esporta\r
\r
edit-export-desc = Un .zip mantiene ogni file verbatim. A . wpack è un pacchetto di 7z di mods, configurazioni, pacchetti di risorse e shader — i registri, i rapporti di crash e nativi sono saltati.\r
\r
edit-export-zip = Esporta .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Attenzione (Utenti Avanzati)\r
\r
edit-cleanroom-body = CleanroomMC gestisce 1.12.2 su Java moderno (21+). NON lo usi a meno che tu non capisca come funziona — è incline a crash e solo un sottoinsieme limitato di mod Forge lo supporta.\r
\r
edit-future = Rinomina, commutazione del caricatore e per istanza java sovrascrive terra in una pietra miliare successiva; utilizzare il pannello contestuale per gruppi e copie.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] is\r
       *[other] are\r
    } non ancora installato — consigliato per il tuo profilo di accessibilità. Dipendenze richieste (ad esempio Fabric API) installate automaticamente.\r
\r
edit-assist-install = Installa Moduli Di Accessibilità Consigliati\r
\r
edit-assist-installing = Installazione Di…\r
\r
edit-assist-installed = Modalità di accessibilità installate.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Versioni\r
\r
wizard-type-snapshots = Ispezioni\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Esperimenti\r
\r
wizard-loader-none = Nessuno\r
\r
wizard-choose-icon = Scegli un'icona di istanza\r
\r
wizard-change = Cambia\r
\r
wizard-icon = Icona\r
\r
wizard-instance-name-version = Nome dell'istanza ({ $version})\r
\r
wizard-instance-name = Nome istanza\r
\r
wizard-group = Gruppo\r
\r
wizard-no-group = Nessun gruppo\r
\r
wizard-loading-versions = Caricamento elenco versione…\r
\r
wizard-retry = Riprova\r
\r
wizard-type-release = Rilascio\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Alfa\r
\r
wizard-type-experiment = Esperimento\r
\r
wizard-version = Versione\r
\r
wizard-released = Rilasciato\r
\r
wizard-type = Tipo\r
\r
wizard-latest = più recente\r
\r
wizard-no-versions = Nessuna versione corrisponde a questo filtro.\r
\r
wizard-search = Cerca versioni…\r
\r
wizard-shown = { $count } mostrato\r
\r
wizard-types = Tipi\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Questa mod loader non è ancora supportata.\r
\r
wizard-no-loader = Nessun caricatore mod è selezionato.\r
\r
wizard-horizon-note = Motore nativo Rust: lancia mondi vaniglia senza Java, utilizzando il asset store verificato. Impostare il percorso binario Horizon in Impostazioni > Horizon Engine prima del primo lancio.\r
\r
wizard-cleanroom-title = Attenzione (Utenti Avanzati)\r
\r
wizard-cleanroom-body = CleanroomMC gestisce 1.12.2 su Java moderno (21+). NON lo usi a meno che tu non capisca come funziona — è incline a crash e solo un sottoinsieme limitato di mod Forge lo supporta.\r
\r
wizard-cleanroom-version = Cleanroom esegue solo Minecraft 1.12.2 - selezionare quella versione per continuare.\r
\r
wizard-legacy-warning = Legacy Fabric target Minecraft { $version } e versioni più recenti dovrebbero utilizzare il tessuto regolare.\r
\r
wizard-legacy-recommended = Minecraft { $version } predate moderno tessuto — Legacy Fabric è il caricatore consigliato per esso.\r
\r
wizard-blind-notice = Avviso in modalità cieca: Narrator integrato di vaniglia Minecraft manca di navigazione mondiale 3D e controllo di blocco. Si consiglia vivamente di selezionare Tessuto o trapunta con accesso Minecraft.\r
\r
wizard-a11y-mods = Moduli di accessibilità\r
\r
wizard-a11y-installed = Installato subito dopo la creazione dell'istanza.\r
\r
wizard-a11y-qfapi = Le dipendenze si risolvono attraverso QFAPI.\r
\r
wizard-loader-version = Versione caricatore\r
\r
wizard-loading-builds = Caricamento build…\r
\r
wizard-build-placeholder = versione (vuota = ultima stabile)\r
\r
wizard-build-unavailable = Lista di compilazione non disponibile — digita una versione.\r
\r
wizard-latest-stable = Ultima stabile\r
\r
wizard-unstable = (instabile)\r
\r
wizard-help = Aiuto\r
\r
wizard-help-title = Apre il progetto README\r
\r
wizard-selected = Selezionato Minecraft { $version}\r
\r
wizard-pick = Scegli una versione per continuare\r
\r
wizard-create-title = Crea l'istanza\r
\r
wizard-creating = Creazione Di…\r
\r
wizard-warning-icon = Istanza creata, ma l'icona non può essere applicata: { $error}\r
\r
wizard-warning-group = Istanza creata, ma il gruppo non può essere impostato: { $error}\r
\r
wizard-warning-group-append = Il gruppo non può essere impostato: { $error}\r
\r
wizard-warning-mod = Istanza creata, ma { $mod } non può essere installata: { $error}\r
\r
wizard-warning-mod-append = { $mod } non può essere installato: { $error}\r
\r
wizard-platforms-aria = Fonti dell'istanza\r
\r
wizard-custom = Personalizzato\r
\r
wizard-import = Importa\r
\r
wizard-import-title = Importa un archivio istanza\r
\r
wizard-import-filter = Archivi di istanza\r
\r
wizard-import-note = Ispeziona un Prism/MultiMC o CurseForge .zip, o un .mrpack / .twpack, quindi scegli il nome dell'istanza e il gruppo.\r
\r
wizard-import-url = Percorso di archivio o URL\r
\r
wizard-import-inspect = Esamina\r
\r
wizard-import-inspecting = Ispezione…\r
\r
wizard-import-browse = Sfoglia…\r
\r
wizard-import-source-required = Scegliere un archivio o incollare prima un URL.\r
\r
wizard-import-preview-hint = Ispezionare un archivio per visualizzare in anteprima il formato, la versione di Minecraft e il caricatore di mod.\r
\r
wizard-import-format-prism = Prisma / MultiMC\r
\r
wizard-import-format-curseforge = CurseForge\r
\r
wizard-import-format-modrinth = Modrinto\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Tessuto\r
\r
wizard-import-loader-quilt = Trapunta\r
\r
wizard-import-loader-forge = Forgia\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = Tessuto Legacy\r
\r
wizard-import-loader-cleanroom = Pulizia\r
\r
wizard-import-loader-horizon = Orizzonte\r
\r
wizard-import-entries = { $count } file\r
\r
wizard-import-overrides = { $count } sovrascrive\r
\r
wizard-import-missing-title = Mods che necessitano di un download manuale\r
\r
wizard-import-missing-hint = Nessuna chiave API di CurseForge è configurata, o l'autore blocca download di terze parti. Apri ogni progetto nel tuo browser e posiziona i jar nella cartella mod dell'istanza.\r
\r
wizard-import-open-mod = Open project { $id}\r
\r
wizard-import-required = obbligatorio\r
\r
wizard-import-success = Importato “{ $name}”.\r
\r
wizard-import-missing-status = { $count } mod(s) hanno ancora bisogno di un download manuale.\r
\r
wizard-import-finish = Termina\r
\r
wizard-import-install = Importa istanza\r
\r
wizard-import-installing = Importazione…\r
\r
wizard-coming-soon = In arrivo\r
\r
wizard-soon = Presto\r
\r
wizard-refresh = Aggiorna\r
\r
wizard-refresh-versions-title = Ricarica l'elenco delle versioni di Minecraft\r
\r
wizard-refresh-loaders-title = Ricarica le build mod loader\r
\r
wizard-loader-none-label = Nessuno\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = Orizzonte (Rust)\r
\r
wizard-unsupported-short = non supportato\r
\r
assist-minecraft-access-hint = Core: screen reader & 3D space navigation\r
\r
assist-sound-physics-hint = Facoltativo: acustica spaziale e echi direzionali\r
\r
assist-echosight-hint = Radar audio direzionale e sottotitoli prioritari\r
\r
assist-subtitles-hint = Indicatori direzionali dei sottotitoli nel mondo\r
\r
assist-visible-sound-hint = Evidenziazione del suono in-world block/entità\r
\r
assist-soundsight-hint = Anello delle minacce visive e sottotitoli potenziati\r
\r
## Modrinth browser\r
\r
modrinth-title = Sfoglia Le Mods Di & Download\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Categorie\r
\r
modrinth-sort = Ordina\r
\r
modrinth-sort-relevance = Rilevanza\r
\r
modrinth-sort-downloads = Più scaricati\r
\r
modrinth-sort-updated = Aggiornato di recente\r
\r
modrinth-sort-newest = Più Recenti\r
\r
modrinth-search = Cerca Modrinth mods…\r
\r
browser-search-modrinth-mod = Cerca Modrinth mods…\r
\r
browser-search-modrinth-resourcepack = Cerca pacchetti di risorse Modrinth…\r
\r
browser-search-modrinth-shader = Cerca ombreggiatori Modrinth…\r
\r
browser-search-curseforge-mod = Cerca le mod CurseForge…\r
\r
browser-search-curseforge-resourcepack = Cerca pacchetti di risorse CurseForge…\r
\r
browser-search-curseforge-shader = Cerca ombreggiatori CurseForge…\r
\r
modrinth-searching = Ricerca Modrinth…\r
\r
modrinth-type-to-search = Digita per cercare.\r
\r
modrinth-no-results = No mods for MC { $version }{ $loader } match “{ $query}”.\r
\r
modrinth-installed = installato\r
\r
modrinth-queued = accodato\r
\r
modrinth-by = di { $author } · { $downloads } download\r
\r
modrinth-by-author = di { $author}\r
\r
modrinth-download-count = { $downloads } download\r
\r
modrinth-unknown-author = sconosciuto\r
\r
modrinth-select = Seleziona una mod per ispezionarla.\r
\r
modrinth-version = Versione\r
\r
modrinth-loading-versions = Caricamento versioni…\r
\r
modrinth-latest = Ultimi ({ $version})\r
\r
modrinth-latest-compatible = Ultime compatibili\r
\r
modrinth-no-mods = Nessuna mod selezionata\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } selezionati\r
\r
modrinth-clear = Pulisci\r
\r
modrinth-review = Revisione e conferma…\r
\r
modrinth-review-title = Fasi ogni mod in coda più le sue dipendenze richieste per la conferma\r
\r
modrinth-filters = Filtri\r
\r
modrinth-selected-version = Versione selezionata\r
\r
modrinth-select-for-download = Seleziona per scaricare\r
\r
modrinth-remove-from-queue = Rimuovi dalla coda\r
\r
curseforge-key-required = La ricerca di CurseForge ha bisogno della tua chiave API personale.\r
\r
curseforge-key-hint = Aggiungerlo in Impostazioni → API Keys, o installare mod manualmente: scaricare il .jar nel browser, quindi utilizzare Aggiungi nella scheda Mods.\r
\r
curseforge-install = Installa\r
\r
curseforge-installed = Installato { $name}.\r
\r
curseforge-imported = Importato { $name } nella cartella mod.\r
\r
curseforge-blocked = Download bloccato\r
\r
curseforge-fallback-title = Download manuale richiesto\r
\r
curseforge-fallback-desc = { $name } è bloccato per la distribuzione diretta, quindi il launcher non può scaricarlo. Aprilo nel tuo browser per scaricarlo, quindi importa il .jar scaricato.\r
\r
curseforge-open-browser = Apri nel browser\r
\r
curseforge-import-jar = Importa Scaricato .jar…\r
\r
modrinth-category-optimization = Ottimizzazione\r
\r
modrinth-category-utility = Utilità\r
\r
modrinth-category-library = Libreria\r
\r
modrinth-category-worldgen = Generazione mondiale\r
\r
modrinth-category-accessibility = Accessibilità\r
\r
modrinth-category-technology = Tecnologia\r
\r
modrinth-category-adventure = Avventura\r
\r
modrinth-category-decoration = Decorazione\r
\r
modrinth-category-mobs = Mob\r
\r
modrinth-category-equipment = Equipaggiamento\r
\r
modrinth-category-food = Cibo\r
\r
modrinth-category-storage = Archiviazione\r
\r
modrinth-category-transportation = Trasporti\r
\r
modrinth-category-game-mechanics = Meccanica di gioco\r
\r
## Mod download review\r
\r
review-title = Conferma il download\r
\r
review-desc = Stai per scaricare le seguenti mod — solo le righe con un assegno verranno scaricate.\r
\r
review-resolving = Risolvere le mod e le loro dipendenze…\r
\r
review-mod = Mod\r
\r
review-version = Versione\r
\r
review-file = File\r
\r
review-source = Fonte\r
\r
review-size = Dimensione\r
\r
review-required-by = richiesto da { $mods}\r
\r
review-already-installed = già installato\r
\r
review-selection = la tua selezione\r
\r
review-advisory = Skipped: { $note}\r
\r
review-empty = La coda è vuota.\r
\r
review-downloading =\r
    Download { $count } { $count ->\r
        [one] file\r
       *[other] file\r
    }…\r
\r
review-will-download = { $selected } di { $total } righe scaricherà\r
\r
review-back = Indietro\r
\r
review-confirm = Conferma & Download\r
\r
review-confirm-button = Scaricamento…\r
\r
review-confirm-title = Scarica ogni file controllato (SHA-1 verificato) nella cartella mod di questa istanza\r
\r
review-downloaded =\r
    Download { $count } { $count ->\r
        [one] mod file\r
       *[other] mod files\r
    }.\r
\r
review-download-failed = Download fallito: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Lettura del pacchetto…\r
\r
install-instance-name = Nome istanza\r
\r
install-busy = Installazione Di…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Fina i download del pacchetto e sovrascrive in una nuova istanza\r
\r
install-files = { $count } file\r
\r
install-downloaded-title = { $downloads } scaricato, { $overrides } sovrascritti estratti\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (ultima stalla)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Lettura del pacchetto…\r
\r
twpack-desc = Il pacchetto contiene mod, configurazioni, pacchetti di risorse e pacchetti shader - mai registri, report di crash o nativi. Ogni percorso dell'archivio viene convalidato prima dell'estrazione.\r
\r
twpack-import-busy = Importazione…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Convalida ogni percorso di archivio, quindi estrae in una nuova istanza\r
\r
twpack-entries = { $count } voci\r
\r
## Icon picker\r
\r
icons-title = Icona istanza\r
\r
icons-close = Chiudi\r
\r
icons-close-aria = Chiudi selettore icone\r
\r
icons-sources-aria = Sorgenti icone\r
\r
icons-tab-prism = Prisma / Freesm\r
\r
icons-tab-legacy = Classico (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Immagine personalizzata…\r
\r
icons-choose-aria = Scegli un'icona di istanza\r
\r
icons-custom-desc = Scegliere un PNG, JPG, SVG, WEBP o ICO dal disco. Il file viene copiato nella directory delle istanze, quindi l'istanza rimane autonoma.\r
\r
icons-copying = Copia…\r
\r
icons-choose-file = Scegli il file…\r
\r
## Accent picker\r
\r
accent-builtin = built-in\r
\r
accent-preset-title = { $name } accento\r
\r
accent-preset-aria = { $name } colore accento\r
\r
accent-custom = Colore accento personalizzato\r
\r
accent-hex = Valore esadecimale accento\r
\r
accent-invalid = esadecimale non valido\r
\r
accent-live = anteprima live\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = Anteprima 3D non disponibile\r
\r
skin-outer-toggle = Attiva/disattiva lo strato esterno del cappello/della giacca\r
\r
skin-outer = Strato esterno: { $state}\r
\r
## Servers\r
\r
servers-title = Server & P2P\r
\r
servers-new = Nuovo Server\r
\r
servers-scanning = Scansione server…\r
\r
servers-empty-title = Ancora nessun server locale\r
\r
servers-empty-body = Creane uno con la procedura guidata — Vaniglia, Carta, Purpur, Tessuto o il PumpkinMC nativo Rust.\r
\r
server-state-running = Esecuzione\r
\r
server-state-starting = Avvio\r
\r
server-state-stopping = Arresto\r
\r
server-state-stopped = Fermato\r
\r
server-connect = Connetti Minekube\r
\r
server-tunnel-active = Tunnel attivo\r
\r
server-waiting-endpoint = In attesa dell'endpoint…\r
\r
server-offline = Offline\r
\r
server-copy-share = Copia Link Di Condivisione\r
\r
server-start-tunnel = Inizia ad attivare il tunnel\r
\r
server-reinstall-connect = (Re)install Connect plugin\r
\r
server-offline-notice = Avviso server offline: Con online-mode=false, chiunque può connettersi utilizzando qualsiasi nome utente o spoof administrator UUIDs.\r
\r
server-install-authme = Installa AuthMeReloaded (Consigliato per i server offline)\r
\r
server-graceful-stop = Fermata Graceful\r
\r
server-start = Inizia\r
\r
server-restart = Riavvia\r
\r
server-open-folder = Apri Cartella\r
\r
server-edit-properties = Modifica Proprietà\r
\r
server-delete = Elimina\r
\r
server-no-output = Ancora nessun output — avvia il server.\r
\r
server-console-running = comando di console…\r
\r
server-console-stopped = avviare prima il server\r
\r
server-props-aria = Modifica proprietà del server\r
\r
server-props-title = server.properties — { $id}\r
\r
server-props-saved = Proprietà salvate: riavvia il server per applicarlo.\r
\r
server-action-failed = Azione del server fallita\r
\r
server-save-failed = Salvataggio fallito\r
\r
server-authme-installed = AuthMeReloaded installato in plugin/.\r
\r
server-connect-installed = Plugin Minekube Connect installato nei plugin/.\r
\r
server-share-copied = Condividi l'indirizzo copiato — invialo ai tuoi amici!\r
\r
server-share-copy-failed = Copia non riuscita: seleziona l'indirizzo manualmente.\r
\r
server-delete-title = Eliminare il server?\r
\r
server-delete-message = Questo rimuove la directory del server e ogni file al suo interno.\r
\r
server-created = Server { $name } creato.\r
\r
server-orphaned-badge = Orfano (Running)\r
\r
server-kill-orphaned = Termina Processo Orfano\r
\r
server-connect-status-disabled = Disabilitato\r
\r
server-connect-instructions = Gli amici si uniscono su internet tramite l'indirizzo di condivisione mentre il server viene eseguito: nessun inoltro di porta. L'indirizzo assomiglia a yourname.connect.minekube.net.\r
\r
server-connect-enable = Abilita Connetti\r
\r
server-connect-disable = Disabilita Connetti\r
\r
server-connect-install = Installa Plugin\r
\r
server-connect-remove = Rimuovi Connetti\r
\r
server-connect-enabled-toast = Minekube Connect abilitato: il plugin installa all'avvio successivo del server.\r
\r
server-connect-disabled-toast = Minekube Connect disabilitato.\r
\r
server-connect-removed = Plugin Minekube Connect rimosso.\r
# server control panel\r
\r
servers-manage = Gestisci\r
\r
server-tab-console = Console\r
\r
server-tab-files = File\r
\r
server-tab-properties = Proprietà\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Backup\r
\r
server-tab-network = Rete\r
\r
server-metric-cpu = CPU\r
\r
server-metric-memory = Memoria\r
\r
server-metric-disk = Disco\r
\r
server-metric-uptime = Uptime\r
\r
server-metric-state = Stato\r
\r
server-metric-disk-hint = Dimensione totale della cartella server.\r
\r
server-address-label = Indirizzo Del Server\r
\r
server-address-copied = Indirizzo del server copiato.\r
\r
server-copy-address = Copia indirizzo server\r
\r
server-props-native-hint = I server nativi mantengono la loro porta in Pumpkin.toml — qui viene applicata solo la porta server.\r
\r
server-startup-preview = Comando di avvio\r
\r
server-startup-memory-min = Memoria minima (MiB)\r
\r
server-startup-memory-max = Memoria massima (MiB)\r
\r
server-startup-port = Porta\r
\r
server-startup-jvm-flags = Opzioni JVM personalizzate\r
\r
server-startup-jvm-hint = Separato dallo spazio; inserito prima delle bandiere di memoria.\r
\r
server-startup-java = Java runtime\r
\r
server-startup-java-hint = Vuoto sceglie il miglior tempo di esecuzione auto-rilevato per la versione del server.\r
\r
server-startup-eula = Accettazione automatica dell'EULA\r
\r
server-startup-eula-hint = Scrive eula=true all'inizio; off mantiene l'accettazione in attesa fino a quando non modifichi eula.txt.\r
\r
server-startup-running-block = Ferma il server prima di modificarne l'avvio.\r
\r
server-startup-saved = Avvio salvato — applicato al prossimo avvio.\r
\r
server-files-name = Nome\r
\r
server-files-size = Dimensione\r
\r
server-files-modified = Modificato\r
\r
server-files-new-folder = Nuova Cartella\r
\r
server-files-folder-name = Nome cartella\r
\r
server-files-folder-created = Cartella creata.\r
\r
server-files-upload = Carica File\r
\r
server-files-uploaded = { $count } file caricati.\r
\r
server-files-archive = Archivia Selezionato\r
\r
server-files-archived = Archiviato in { $name}\r
\r
server-files-delete-selected = Elimina Selezionati\r
\r
server-files-delete-confirm = Eliminare { $count } voci selezionate?\r
\r
server-files-deleted = { $count } elementi cancellati.\r
\r
server-files-not-editable = Qui possono essere modificate solo le configurazioni di testo — usa Apri cartella per altri file.\r
\r
server-files-empty = Questa cartella è vuota.\r
\r
server-files-editor-title = Editor di testo\r
\r
server-files-unsaved = Modifiche non salvate\r
\r
server-files-discard = Scarta\r
\r
server-files-saved = File salvato.\r
\r
server-backups-desc = Backup zip il mondo e configurazione identità nella cartella di backup del server.\r
\r
server-backups-create = Crea Backup\r
\r
server-backups-created = Creato\r
\r
server-backups-created-toast = Backup creato.\r
\r
server-backups-empty = Ancora nessun backup.\r
\r
server-backups-restore = Ripristinare il backup?\r
\r
server-backups-restore-confirm = Ripristinare { $name } sui file server correnti?\r
\r
server-backups-restored = Backup ripristinato — riavvia il server per applicarlo.\r
\r
server-backups-delete-confirm = Eliminare { $name}?\r
\r
server-network-connect-desc = Minekube Connect dà a questo server un indirizzo di condivisione pubblica. Abilitarlo nella procedura guidata di creazione.\r
\r
## New server wizard\r
\r
newserver-title = Nuovo Server\r
\r
newserver-aria = Nuovo server\r
\r
newserver-step1 = Scegliere il software del server.\r
\r
newserver-checking = Controllo delle versioni disponibili…\r
\r
newserver-cpu = Host CPU target: { $target } — builds native are matched to it ({ $label}).\r
\r
newserver-step2 = Scegli la versione per { $software}.\r
\r
newserver-fetching = Recupero versioni…\r
\r
newserver-step3 = Nome, porta e memoria.\r
\r
newserver-name = Nome del server\r
\r
newserver-name-placeholder = Il Mio Server\r
\r
newserver-port = Porta\r
\r
newserver-memory = Memoria: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = La memoria massima è sotto il min — la bandiera è saltata.\r
\r
newserver-step4 = Chi può raggiungere il server?\r
\r
newserver-local = Solo Locale\r
\r
newserver-local-desc = LAN e localhost — nessun tunnel.\r
\r
newserver-connect = Abilita Tunnel Di Minekube Connect\r
\r
newserver-connect-desc = Gli amici si uniscono su internet senza il port forwarding (connect.minekube.com).\r
\r
newserver-offline = Modalità Offline (online-mode=false)\r
\r
newserver-offline-desc = Permette client crackizzati / di terze parti. TwilightMC consiglia AuthMeReloaded per questi server.\r
\r
newserver-offline-warning = Avviso server offline: Con online-mode=false, chiunque può connettersi utilizzando qualsiasi nome utente o UUID amministratore spoof. È possibile fare clic su Installazione AuthMeReloaded dalla scheda server in seguito.\r
\r
newserver-create = Crea Server\r
\r
newserver-creating = Creazione Di…\r
\r
newserver-next-networking = Successivo: Networking\r
\r
newserver-next = Successivo\r
\r
newserver-back = Indietro\r
\r
software-paper-note = Server Bukkit ad alte prestazioni\r
\r
software-purpur-note = Forcella di carta, massima configurabilità\r
\r
software-vanilla-note = Server ufficiale Mojang\r
\r
software-fabric-note = Caricatore mod leggero\r
\r
software-pumpkin-note = Server nativo multiplo\r
\r
software-velocity-note = Modern proxy (no world)\r
\r
software-forge-note = Caricatore di mod — auto-installatore\r
\r
software-neoforge-note = Caricatore di modalità, auto-installatore\r
\r
software-steel-note = Server nativo, download automatico\r
\r
## BareBones gate\r
\r
barebones-title = Template BareBones richiesto\r
\r
barebones-aria = Template BareBones richiesto\r
\r
barebones-message = PuliziaMC richiede il modello BareBones (Cleanroom) mod (Fugue, MixinBooter, ConfigAnytime, Legacy Scalare) per avviare 1.12.2 in modo sicuro.\r
\r
barebones-install = Installa le mod core da Modrinth — nessuna chiave necessaria\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime per 1.12.2 (dimenticare)\r
\r
barebones-import = Importa Scaricato .zip…\r
\r
barebones-import-note = Pacco zip CurseForge (manifest.json + overrides/)\r
\r
barebones-open = Apri modello BareBones su CurseForge\r
\r
barebones-open-note = Scarica il zip lì, quindi importalo sopra\r
\r
barebones-scalar = Scalar Legacy è CurseForge-soltanto: l'installazione di 1-clic copre gli altri tre e il cancello passa senza di esso.\r
\r
barebones-close = Chiudi\r
\r
barebones-launch = Avvia 1.12.2\r
\r
barebones-installed =\r
    Installato { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = L'eredità scalare è CurseForge-only ed è stata saltata — il cancello è soddisfatto senza di essa. Importa la zip completa di BareBones se lo vuoi anche.\r
\r
barebones-imported =\r
    Importato { $name } { $version }: { $count } { $count ->\r
        [one] override file\r
       *[other] override file\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [uno] dei file mod elencati era\r
       *[altri] file mod elencati erano\r
    } non scaricati — aggiungi una chiave API CurseForge in Impostazioni > Chiavi API per scaricarli automaticamente.\r
\r
barebones-import-filter = Modpack CurseForge\r
\r
barebones-import-title = Importa un modpack CurseForge zip\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Rilascia qui un .mrpack o .twpack\r
\r
install-modpack-or-paste = o incolla il suo percorso / URL qui sotto\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack <unk> https://modrinth.com/…\r
\r
install-modpack-installing = Installazione Di…\r
\r
install-modpack-install = Installa .mrpack\r
\r
delete-title = Elimina istanza\r
\r
delete-body = Eliminare { $name } e tutti i suoi file di gioco?\r
\r
delete-move-trash = Sposta nel cestino\r
\r
delete-move-trash-title = Sposta la cartella nel .twilight-cestino accanto alle istanze radice\r
\r
delete-permanently = Elimina Permanentemente\r
\r
delete-permanently-title = Rimuove permanentemente questa directory di istanza\r
\r
prompt-rename-title = Rinomina istanza\r
\r
prompt-rename-message = Scegli un nuovo nome di visualizzazione per { $name}.\r
\r
prompt-rename-placeholder = Nome istanza\r
\r
prompt-rename-confirm = Rinomina\r
\r
dialog-export-instance = Esporta istanza\r
\r
dialog-export-twpack = Esporta istanza come .twpack\r
\r
dialog-export-zip = Esporta istanza come .zip\r
\r
filter-zip-archive = Archivio zip\r
\r
filter-twilight-pack = Pacco crepuscolare\r
\r
filter-images = Immagini\r
\r
filter-mods = Mods\r
\r
edit-add-mods-title = Aggiungi mod\r
\r
dev-warning-banner = Modalità non supportata / sviluppatore: build di sviluppatori non firmate, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 e --developer-single-player non sono supportati e potrebbero danneggiare mondi o rompere i salvi.\r
\r
dev-copy-command-unredacted = Copia Comando di Lancio non redatto (contiene tokens)\r
\r
dev-copied-command-unredacted = Comando di lancio non redatto copiato — mantenerlo privato.\r
\r
dev-unredacted-warning = Questo comando contiene token di sessione dal vivo. Copiarlo solo per il debug locale e non condividerlo mai.\r
\r
dev-provenance = Provenienza\r
\r
settings-dev-horizon = Opzioni sviluppatore Horizon\r
\r
settings-dev-horizon-desc = Questi flags influenzano Horizon (native Rust) lancia solo e vengono iniettati solo mentre la Modalità Sviluppatore è abilitata.\r
\r
settings-dev-horizon-offline = Imposta HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)\r
\r
settings-dev-horizon-single-player = Passa --developer-single-player\r
\r
settings-dev-horizon-allow-unsigned = Consenti binari Orizzonte di build-from-source non firmati o locali\r
\r
settings-dev-rss = Processo di lancio RSS\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Ultime fasi di lancio\r
\r
settings-dev-phase-preflight = Prevolo\r
\r
settings-dev-phase-assets = Asset\r
\r
settings-dev-phase-natives = Nativi\r
\r
settings-dev-phase-spawn = Uovo\r
\r
settings-dev-phase-total = Totale\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Nessun lancio ancora misurato.\r
\r
settings-dev-history = Cronologia lancio sviluppatore\r
\r
settings-dev-history-desc = Log di provenienza rimbalzata per i lanci fatti in Modalità sviluppatore.\r
\r
settings-dev-history-clear = Cancella cronologia\r
\r
settings-dev-history-clear-confirm = Eliminare tutti gli sviluppatori registrati?\r
\r
settings-dev-history-cleared = Cronologia lancio sviluppatore cancellata.\r
\r
settings-dev-history-empty = Nessun sviluppatore lancia registrato.\r
\r
settings-dev-history-flags = Bandiere\r
\r
settings-dev-config-redacted = I tasti sensibili e i token vengono redatti automaticamente.\r
\r
dev-mode-tap-hint = Tocca { $remaining } più volte per sbloccare la Modalità Sviluppatore.\r
\r
dev-mode-disabled = Modalità sviluppatore disabilitata.\r
\r
dev-mode-active = Modalità Sviluppatore\r
\r
dev-mode-badge = Sviluppatore\r
\r
settings-dev-master = Abilita Modalità Sviluppatore App\r
\r
settings-dev-master-desc = Master switch per la diagnostica, le bandiere di debug e la provenienza degli sviluppatori di Horizon disattivandolo nasconde immediatamente ogni strumento di sviluppatore.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Workspace v{ $version}\r
\r
about-host = Host { $os } / { $arch}\r
\r
about-updates-title = Aggiornamenti\r
\r
about-updates-desc = Gli aggiornamenti sono sempre la tua scelta: TwilightMC non esamina mai un server in background o installa nulla senza il tuo clic.\r
\r
about-updates-deferred = Nella roadmap pre-beta è presente un pulsante manuale, consapevole del canale, "Controlla gli aggiornamenti". Fino ad allora, usa la pagina delle versioni per rivedere i tag e i checksum.\r
\r
about-update-channel = Aggiorna canale\r
\r
about-update-check = Controlla aggiornamenti\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Versione attuale: { $version}\r
\r
about-update-latest = Ultimi su { $channel }: { $tag}\r
\r
about-update-newer = È disponibile una nuova versione.\r
\r
about-update-current-ok = Sei aggiornato su questo canale.\r
\r
about-update-open = Apri Pagina Di Rilascio\r
\r
about-update-notes = Note di rilascio\r
\r
about-update-error = Controllo dell'aggiornamento non riuscito: { $error}\r
\r
about-update-checksums = Verifica checksums.sha256 prima di eseguire qualsiasi build scaricata.\r
\r
about-channels-title = Panoramica canale\r
\r
about-channel-stable = Stabile\r
\r
about-channel-stable-desc = Rilasci completamente supportati; correzioni di bug atterrano solo sull'ultima Stable minor.\r
\r
about-channel-star = Stella (Beta)\r
\r
about-channel-star-desc = Caratteristica-congelamento completo dal ramo beta; solo correzioni di bug e terra lucida lì.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Edifici di anteprima in rapido movimento; formati e bandiere possono cambiare tra le versioni.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Costruzione rotolamento da principale, sostituito su ogni push; mai patched.\r
\r
about-ecosystem-title = Ecosistema e supporto\r
\r
about-link-issues = Segnala un bug\r
\r
about-link-crowdin = Traduzioni di Crowdin\r
\r
about-link-cas = twilight-cas su crates.io\r
\r
about-link-discord = Comunità di Discord\r
\r
about-support-title = Sostegno volontario\r
\r
about-support-desc = TwilightMC è gratuito, senza pubblicità e senza telemetria: i cosmetici non vengono mai venduti. I contributi Ko-fi sono volontari e vanno verso i futuri costi di code-siglazione.\r
\r
about-security-title = Sicurezza & licenza\r
\r
about-security-desc = I binari non sono firmati. Verificare i download con checksums.sha256 e riprodurli dai flussi di lavoro pubblici di GitHub Actions prima dell'esecuzione.\r
\r
about-license-desc = Licenze multi-livello: casse di utilità (compreso crepuscolo-casi) sono Apache-2.0; le casse di avvio e app sono AGPL-3.0-o successivi.\r
\r
about-credits-desc = Crediti: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin e Twitter Twemoji (CC-BY 4.0); grazie a cheryy_on_top e mimoji per l'ispirazione dell'accessibilità Blind/Deaf.\r
\r
about-credits-discord = Sabatank Discord\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Auto-Download Java\r
\r
settings-java-autodownload-desc = Scarica un JDK/JRE verificato dai fornitori ufficiali nella cartella Java Runtimes configurata. Gli importi di controllo pubblicati sono verificati prima dell'estrazione.\r
\r
java-download-major = Versione di Java\r
\r
java-download-action = Scarica E Installa\r
\r
java-download-working = Download Java { $major}.\r
\r
java-download-done = Installato Java { $major }: { $path}\r
\r
java-download-error = Download fallito: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Segnalazioni di crash anonime\r
\r
settings-crash-desc = Off per impostazione predefinita. Nulla è raccolto o inviato in background. Un crash apre un'anteprima del rapporto modificato e si decide se copiarlo, aprire un problema o inviarlo.\r
\r
settings-crash-enabled = Abilita anteprime report crash\r
\r
settings-crash-prompt = Chiedi prima di inviare un rapporto di crash\r
\r
settings-crash-endpoint = Segnala endpoint\r
\r
settings-crash-endpoint-hint = Endpoint HTTPS opzionale utilizzato dal pulsante Invia.\r
\r
settings-crash-saved = Impostazioni del rapporto di crash salvate.\r
\r
crash-title = Segnalazione crash (anonimizzata)\r
\r
crash-warning = Rivedi ogni riga sotto. Nulla viene inviato a meno che non si fa clic su Invia.\r
\r
crash-no-endpoint = Nessun endpoint configurato — copia invece il report o apri un problema.\r
\r
crash-disable = Non chiedere più\r
\r
crash-copy = Copia rapporto\r
\r
crash-copied = Copiato negli appunti.\r
\r
crash-issues = Apri tracker errori\r
\r
crash-send = Invia report\r
\r
## Developer debug protocol\r
\r
crash-sending = Invio…\r
\r
crash-sent = Report inviato.\r
\r
crash-error = Invio fallito: { $error}\r
\r
crash-close = Chiudi\r
\r
header-back-home = Torna alla Home\r
\r
nav-back-home-title = Torna alla home\r
\r
client-oneclient-attribution = Modpack Community di Polyfrost • Recuperato tramite Modrinth\r
\r
client-oneclient-attribution-polyfrost = Modpack Community di Polyfrost • Recuperato da Polyfrost CDN\r
\r
client-oneclient-mc-version = Versione di Minecraft\r
\r
client-oneclient-fetching = Recupero versioni di OneClient…\r
\r
client-oneclient-fetching-detail = Lettura del catalogo firmato da Modrinth\r
\r
client-oneclient-refresh = Aggiorna catalogo OneClient\r
\r
client-oneclient-empty = Nessuna versione OneClient disponibile in questo momento.\r
\r
client-oneclient-install = Installa & Avvia\r
\r
client-oneclient-installing = Installazione Di…\r
\r
client-oneclient-update = Aggiorna & Avvia\r
\r
client-oneclient-installed = Installato { $name}\r
\r
client-twilightmc-client-title = Modpack Client TwilightMC\r
\r
client-twilightmc-client-desc = Ottimizzazione ufficiale vaniglia + & suite HUD\r
\r
client-twilightmc-client-coming-soon = In Arrivo\r
\r
## Accounts\r
\r
settings-wallpaper = Sfondo\r
\r
settings-wallpaper-desc = Mostra uno sfondo dietro il launcher: scegli una scena in bundle o usa la tua immagine.\r
\r
settings-wallpaper-none = Nessuno sfondo\r
\r
settings-wallpaper-custom = Immagine personalizzata\r
\r
settings-wallpaper-choose-image = Scegli immagine\r
\r
settings-wallpaper-remove = Rimuovi sfondo\r
\r
settings-wallpaper-dim = Resistenza alla sovrapposizione\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Crepuscolo\r
\r
settings-wallpaper-preset-ocean = Oceano\r
\r
settings-wallpaper-preset-forest = Foresta\r
\r
settings-emoji-pack = Pacchetto di emoji\r
\r
settings-emoji-pack-desc = La grafica utilizzata per le emoji attraverso il launcher. I glifi mancanti ricadono su Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Grafica Twitter · predefinito\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Arte di Google · colore piatto\r
\r
emoji-pack-fluent-3d = Fluente 3D\r
\r
emoji-pack-hint-fluent-3d = Arte di Microsoft · 3D lucido\r
\r
emoji-pack-fluent-color = Colore Fluente\r
\r
emoji-pack-hint-fluent-color = Arte di Microsoft · colore piatto\r
\r
emoji-pack-fluent-flat = Flat Fluente\r
\r
emoji-pack-hint-fluent-flat = Microsoft artwork · minimal flat\r
\r
emoji-pack-fluent-high-contrast = Alto Contrasto Fluente\r
\r
emoji-pack-hint-fluent-high-contrast = Arte di Microsoft · contrasto audace\r
\r
cas-stats-reflinks = Reflinks: { $count}\r
\r
cas-stats-hardlinks = Hardlinks: { $count}\r
\r
cas-stats-junctions = Junctions: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Copie: { $count}\r
\r
server-tab-overview = Panoramica\r
\r
server-tab-analytics = Analisi\r
\r
server-tab-filesystem = File System\r
\r
server-tab-snapshots = Ispezioni\r
\r
server-tab-schedules = Pianificazioni\r
\r
server-tab-resources = Risorse\r
\r
server-tab-settings = Impostazioni\r
\r
server-tab-activity = Attività\r
\r
server-overview-loader = Caricatore\r
\r
server-overview-software = Software\r
\r
server-overview-version = Versione\r
\r
server-overview-java = Java runtime\r
\r
server-overview-java-auto = Rilevato Automatico\r
\r
server-overview-port = Porta\r
\r
server-overview-disk-of = of { $total}\r
\r
server-overview-recent = Ultima attività\r
\r
server-overview-no-activity = Nessuna attività ancora registrata.\r
\r
server-analytics-desc = Campioni in tempo reale durante l'esecuzione del server; la cronologia è conservata per questa sessione.\r
\r
server-analytics-cpu = CPU\r
\r
server-analytics-memory = Memoria (MiB)\r
\r
server-analytics-disk = Disco\r
\r
server-analytics-uptime = Uptime\r
\r
server-analytics-samples = { $count } campioni\r
\r
server-analytics-avg = media\r
\r
server-analytics-peak = picco\r
\r
server-analytics-session = sessione\r
\r
server-analytics-empty-title = Ancora nessun campione\r
\r
server-analytics-empty = Avviare il server per raccogliere CPU dal vivo, memoria, disco e campioni di uptime.\r
\r
server-snapshots-desc = Immagini leggere \`snapshots/\` point-in-time (versione, dimensione, timestamp, nota, diff); distinte da \`backups/\`.\r
\r
server-snapshots-create = Crea Istantanea\r
\r
server-snapshots-created-toast = Istantanea creata.\r
\r
server-snapshots-empty = Ancora nessuna istantanea.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Ripristinare { $name } sui file server correnti?\r
\r
server-snapshots-restored = Snapshot ripristinata — riavvia il server per applicarlo.\r
\r
server-snapshots-delete-confirm = Eliminare { $name}?\r
\r
server-schedules-desc = Attività ricorrenti che il launcher esegue mentre il server è in esecuzione.\r
\r
server-schedules-add = Aggiungi Pianificazione\r
\r
server-schedules-empty = Ancora nessuna pianificazione.\r
\r
server-schedules-action = Azione\r
\r
server-schedules-command = Invia comando console\r
\r
server-schedules-snapshot = Crea istantanea\r
\r
server-schedules-restart = Riavvia il server\r
\r
server-schedules-command-label = Comando di console\r
\r
server-schedules-interval = Ogni (secondi)\r
\r
server-schedules-interval-hint = Minimo 10 secondi.\r
\r
server-schedules-enabled = Abilitato\r
\r
server-schedules-run-now = Esegui Ora\r
\r
server-schedules-executed = Pianificazione eseguita.\r
\r
server-schedules-created = Pianificazione aggiunta.\r
\r
server-schedules-deleted = Pianificazione rimossa.\r
\r
server-schedules-needs-command = Inserire il comando della console da inviare.\r
\r
server-schedules-never = Mai\r
\r
server-schedules-on = Acceso\r
\r
server-schedules-off = Off\r
\r
server-schedules-toggle = Attiva/Disattiva questa pianificazione\r
\r
server-schedules-delete-confirm = Eliminare la schedulazione { $action}?\r
\r
server-schedules-col-action = Azione\r
\r
server-schedules-col-interval = Intervallo\r
\r
server-schedules-col-last = Ultima esecuzione\r
\r
server-schedules-col-state = Stato\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Pianifica solo il fuoco mentre il server è in esecuzione.\r
\r
server-resources-desc = Configurazione del server visivo e plugin/mod installati.\r
\r
server-resources-config = Configurazione del server\r
\r
server-resources-port = Porta\r
\r
server-resources-max-players = Massimo giocatori\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Difficoltà\r
\r
server-resources-gamemode = Gamemode\r
\r
server-resources-online-mode = Modalità online\r
\r
server-resources-online-hint = La modalità online rifiuta i client non autenticati. Disattivarla richiede AuthMeReloaded.\r
\r
server-resources-saved = Configurazione salvata: riavvia il server per applicarlo.\r
\r
server-resources-content = Plugin e mod\r
\r
server-resources-content-empty = Nessun file .jar ancora installato.\r
\r
server-resources-content-hint = Attiva/disattiva un jar per abilitarlo o disabilitarlo; importa i jar reali per aggiungere contenuti.\r
\r
server-resources-import = Importa .jar\r
\r
server-resources-imported = { $count } jar(s) importati.\r
\r
server-resources-enabled = Abilitato\r
\r
server-resources-disabled = Disabilitato\r
\r
server-resources-folder = Cartella\r
\r
server-settings-identity = Identità del server\r
\r
server-settings-name = Nome del server\r
\r
server-settings-name-hint = Rinominare muove la cartella del server — fermare prima il server.\r
\r
server-settings-rename = Rinomina\r
\r
server-settings-renamed = Server rinominato.\r
\r
server-settings-maintenance = Manutenzione\r
\r
server-settings-auto-eula = Accettazione automatica dell'EULA\r
\r
server-settings-auto-eula-hint = Scrive eula=true ad ogni inizio.\r
\r
server-settings-orphan-none = Nessun processo orfano.\r
\r
server-settings-orphan-clean = Pulisci orfano\r
\r
server-settings-danger = Zona di pericolo\r
\r
server-settings-delete-hint = Rimuove la directory del server e ogni file al suo interno.\r
\r
server-activity-desc = Registro di controllo delle azioni di launcher per questo server (ultime 200 voci).\r
\r
server-activity-empty = Nessuna attività ancora registrata.\r
\r
server-activity-col-time = Tempo\r
\r
server-activity-col-event = Evento\r
\r
server-activity-col-detail = Dettaglio\r
\r
server-activity-refresh = Aggiorna\r
\r
server-activity-started = Server avviato\r
\r
server-activity-stopped = Server interrotto\r
\r
server-activity-killed = Server terminato\r
\r
server-activity-orphan_cleaned = Orfano pulito\r
\r
server-activity-command = Comando inviato\r
\r
server-activity-snapshot_created = Istantanea creata\r
\r
server-activity-snapshot_restored = Istantanea ripristinata\r
\r
server-activity-file_modified = File modificato\r
\r
server-activity-file_uploaded = File caricato\r
\r
server-activity-schedule_executed = Pianificazione eseguita\r
\r
server-activity-schedule_failed = Pianificazione fallita\r
\r
server-activity-renamed = Server rinominato\r
\r
server-activity-eula = Impostazione EULA modificata\r
\r
about-link-tangled = Specchio impigliato (sola lettura)\r
\r
about-credits-emoji = Emoji artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) e Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Auto-Download Java...\r
\r
java-download-vendor = Fornitore\r
\r
java-download-image-type = Tipo di pacchetto\r
\r
nav-home = Home\r
\r
page-home-title = Home\r
\r
page-home-subtitle = La tua biblioteca a colpo d'occhio\r
\r
home-eyebrow = TwilightMC Launcher\r
\r
home-welcome = Bentornato, { $name}\r
\r
home-welcome-guest = Benvenuto su TwilightMC\r
\r
home-resume-hint = La tua ultima sessione: { $name}\r
\r
home-resume-empty = Scegli un'istanza per iniziare la riproduzione\r
\r
home-resume-title = Avvia l'istanza riprodotta più di recente\r
\r
home-resume = Riprendi L'Ultima Riproduzione\r
\r
home-recent = Vai Indietro In\r
\r
home-open-library = Apri libreria\r
\r
home-play = Gioca\r
\r
home-open = Apri\r
\r
home-open-title = Apre la cartella di istanza\r
\r
home-never-played = Mai giocato\r
\r
home-playtime-minutes = { $count } min riprodotto\r
\r
home-playtime-hours = { $count } h giocato\r
\r
home-no-recent = Ancora nessuna istanza riprodotta di recente. Aggiungine una dalla libreria per iniziare.\r
\r
home-discover = Scopri su Modrinth\r
\r
home-discover-desc = Progetti di comunità di tendenza, recuperati su richiesta. Nessun annuncio, nessun sponsor.\r
\r
home-filter-mods = Mods\r
\r
home-filter-modpacks = Modpacks\r
\r
home-discover-loading = Caricamento progetti…\r
\r
home-discover-offline = Offline — non è stato possibile raggiungere Modrinth.\r
\r
home-discover-empty = Niente di tendenza in questo momento.\r
\r
home-retry = Riprova\r
\r
home-install = Installa\r
\r
home-installed = Installato { $name}\r
\r
home-need-instance = Creare prima un'istanza, quindi installare le mod da Home.\r
\r
home-view-project = Visualizza\r
\r
home-system = Istantanea di sistema\r
\r
home-servers-card = Server & P2P\r
\r
home-servers-card-desc = Gestisci server e connessioni peer\r
\r
home-cas-card = Spazio CAS salvato\r
\r
home-cas-card-desc = { $size } nel link store condiviso\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Solo la modalità sviluppatore. Questi endpoint espongono lo stato locale del launcher — li collega a localhost e richiedono una chiave API prima di esporli ovunque.\r
\r
settings-dev-debug-http-plain-warning = Normale HTTP: il traffico non è cifrato.\r
\r
settings-dev-debug-no-auth-warning = Nessun set di chiavi API: ogni chiamante locale è fidato.\r
\r
settings-dev-debug-http-enabled = Abilita endpoint di debug HTTP\r
\r
settings-dev-debug-protocol-port = Porta\r
\r
settings-dev-debug-http-tls = Usa TLS\r
\r
settings-dev-debug-http-bind = Legato a 127.0.0.1 per impostazione predefinita.\r
\r
settings-dev-debug-mcp-enabled = Abilita endpoint MCP\r
\r
settings-dev-debug-mcp-port = Porta MCP\r
\r
settings-dev-debug-mcp-bind = Legato a 127.0.0.1 per impostazione predefinita.\r
\r
settings-dev-debug-require-key = Richiede chiave API\r
\r
settings-dev-debug-no-key = Nessuna chiave generata\r
\r
settings-dev-debug-generate-key = Genera chiave\r
\r
settings-dev-debug-clear-key = Pulisci\r
\r
settings-dev-debug-copy-key = Copia\r
\r
settings-dev-debug-cert = Certificato\r
\r
settings-dev-debug-cert-pending = non ancora generati\r
\r
settings-dev-debug-copy-cert = Copia percorso\r
\r
settings-dev-debug-scopes = Leggi gli ambiti\r
\r
settings-dev-debug-copy-mcp = Copia configurazione MCP\r
\r
settings-dev-debug-protocol-refresh = Aggiorna\r
\r
settings-dev-debug-protocol-export = Esporta traccia\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Nessun evento di debug ancora acquisito.\r
\r
settings-dev-debug-key-generated = Chiave API generata.\r
\r
settings-dev-debug-copied = Copiato negli appunti.\r
\r
## Packs\r
\r
packs-delete-title = Rimuovi { $name}\r
\r
wizard-modrinth-packs = Modrinth Modpacks\r
\r
wizard-modrinth-search = Cerca modpack Modrinth…\r
\r
wizard-technic-packs = Modpacchi Tecnici\r
\r
wizard-technic-search = Cercare Technic modpack…\r
\r
wizard-atlauncher-packs = Modpack ATLauncher\r
\r
wizard-atlauncher-search = Cerca i modpack ATLauncher…\r
\r
wizard-atlauncher-loading = Caricamento dei modpack ATLauncher…\r
\r
wizard-atlauncher-empty = Nessun modpack ATLauncher corrisponde a questa ricerca.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Alimentazione La Bestia\r
\r
wizard-ftb-import-only = I pacchetti FTB sono solo di importazione. Scarica il pacchetto con l'app FTB o da feed-the-bestia. om, quindi importa qui l'archivio. TwilightMC non utilizza una chiave API FTB.\r
\r
wizard-ftb-import-action = Importa un pacchetto FTB\r
\r
wizard-pack-version = Versione\r
\r
wizard-pack-install = Installa\r
\r
wizard-pack-installing = Installazione Di…\r
\r
settings-services-pastebin = Pastebin Service\r
\r
settings-services-pastebin-desc = Opzionale log / crash upload & share. Tipi, URL base e token sono persistenti; URL base vuota utilizza il servizio predefinito.\r
\r
settings-pastebin-type = Incolla tipo di servizio\r
\r
settings-pastebin-base-url = Url Base\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = opzionale\r
\r
settings-services-servers = Server di servizio\r
\r
settings-metadata-server = Server Metadati\r
\r
settings-metadata-server-desc = URL base Meta v1 personalizzato; vuoto = catena di failover Mojang/Prism/Freesm.\r
\r
settings-assets-server = Server Risorse\r
\r
settings-fml-libraries-server = Server Librerie Fml Legacy\r
\r
settings-fml-libraries-server-desc = URL di base delle librerie Legacy Forge/FML (Minecraft 1.5.2 e precedente); vuoto = predefinito.\r
\r
settings-user-agent = User Agent\r
\r
settings-use-default = Usa Predefinito\r
\r
settings-services-api-keys = Chiavi API\r
\r
settings-msa-client-id = Autenticazione Microsoft (Id Client Msa)\r
\r
settings-msa-client-id-desc = Sovrascrittura personalizzata; vuoto = predefinito incorporato.\r
\r
settings-modrinth-token = Modrinth (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = token personale opzionale\r
\r
settings-modrinth-token-desc = Token personale opzionale allegato tramite autorizzazione quando configurato; vuoto = chiave. Mai mostrato di nuovo dopo il salvataggio.\r
\r
settings-technic-key = Technic (Technic API / Platform Key)\r
\r
settings-technic-api-base = Url base API tecnica\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Servizi salvati.\r
\r
wizard-curseforge-packs = Modpack CurseForge\r
\r
wizard-curseforge-search = Cerca i modpack CurseForge…\r
\r
wizard-curseforge-keyless = CurseForge ha bisogno di una chiave API e di un'integrazione abilitata. Configura in Impostazioni -> Servizi -> API Keys -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Apri nel browser per scaricare manualmente\r
\r
worlds-browse-curseforge = Sfoglia CurseForge Worlds\r
\r
worlds-curseforge-title = CurseForge Worlds\r
\r
worlds-curseforge-notice = CurseForge worlds ha bisogno di CurseForge abilitato + una chiave API. Se un mondo è bloccato per la distribuzione, aprilo nel tuo browser e importalo manualmente.\r
\r
worlds-curseforge-install = Installa\r
\r
worlds-curseforge-blocked = Bloccato per la distribuzione\r
\r
worlds-curseforge-installed = CurseForge mondo installato.\r
\r
settings-pastebin-type-custom = Personalizzato\r
\r
platform-custom = Personalizzato\r
\r
platform-import = Importa\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = CurseForge\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrinto\r
\r
platform-technic = Tecnico\r
\r
loader-none = Nessuno\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Forgia\r
\r
loader-fabric = Tessuto\r
\r
loader-quilt = Trapunta\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Pulizia\r
\r
loader-legacy-fabric = Tessuto Legacy\r
\r
loader-horizon = Orizzonte (Rust)\r
\r
browse-search-worlds-curseforge = Cerca i mondi di CurseForge\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Scaricabile solo\r
\r
browse-worlds-no-downloadable = Nessun mondo scaricabile corrisponde a questo filtro.\r
\r
browse-worlds-searching = Ricerca CurseForge.\r
\r
browse-worlds-files-loading = Caricamento file del mondo.\r
\r
browse-worlds-select = Seleziona un mondo per ispezionarlo.\r
\r
browse-worlds-files-empty = Nessun file elencato per questo mondo.\r
\r
browse-worlds-file-version = File del mondo\r
\r
browse-worlds-download-install = Scarica E Installa Mondo\r
\r
browse-worlds-installing = Installazione del mondo.\r
\r
browse-worlds-blocked-fallback = Questo mondo è bloccato per la distribuzione. Apri la pagina CurseForge nel tuo browser per scaricarlo manualmente.\r
\r
browse-worlds-open-page = Apri la pagina CurseForge\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Bloccato per la distribuzione\r
\r
download-stage-downloading = Scaricamento\r
\r
download-stage-installing = Installazione\r
\r
download-stage-resolving = Risoluzione\r
\r
download-stage-extracting = Estrazione\r
\r
edit-components-loader-version = Loader version: { $version}\r
\r
edit-components-loader-latest = ultima stabile\r
\r
edit-loader-title = Cambia caricatore mod\r
\r
edit-loader-desc = Aggiorna i metadati di questa istanza. Gli artefatti di caricatore vengono scaricati al lancio; nessun file viene copiato ora.\r
\r
edit-loader-horizon-note = Horizon è un motore Rust nativo e non può essere commutato da qui.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Versione del caricatore (vuota = ultima stabile)\r
\r
edit-loader-save = Applica caricatore\r
\r
edit-loader-saving = Applicare.\r
\r
edit-loader-saved = Caricatore della mod aggiornato.\r
\r
edit-vanilla-title = Nessun caricatore mod installato\r
\r
edit-vanilla-desc = Le istanze Vanilla e Horizon non possono eseguire mods. Installa Fabric, Quilt, Forge, NeoForge o un altro caricatore supportato nei Componenti versione, quindi torna per aggiungere mods.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Installa un mod loader prima di scaricare le mods.\r
\r
edit-show-incompatible = Mostra incompatibile\r
\r
edit-sort-enabled = Abilitato\r
\r
edit-sort-name = Nome\r
\r
edit-sort-version = Versione\r
\r
edit-sort-size = Dimensione\r
\r
edit-sort-modified = Modificato\r
\r
edit-mods-no-match = Nessuna mod installata corrisponde a questo filtro.\r
\r
edit-mod-actions = Azioni\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Abilitato\r
\r
edit-mod-disabled = Disabilitato\r
\r
edit-mod-description-empty = I metadati di questa mod non contengono descrizioni.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = File\r
\r
edit-mod-incompatible-badge = Incompatibile\r
\r
edit-mod-incompatible-version = Questa mod non è stata costruita per Minecraft { $version}.\r
\r
edit-select-mod-hint = Seleziona una mod per ispezionarne i metadati e abilitarla, disabilitarla o eliminarla.\r
\r
edit-view-configs = Visualizza configurazioni\r
\r
edit-view-configs-title = Apre la cartella di configurazione istanza\r
\r
mod-show-incompatible = Mostra incompatibile\r
\r
mod-incompatible = Incompatibile\r
\r
mod-incompatible-title = Versione incompatibile\r
\r
mod-incompatible-confirm = Questa versione non corrisponde alla versione di Minecraft o loader dell'istanza. Installarla comunque?\r
\r
mod-install-anyway = Installare comunque\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Alcune mod non possono essere scaricate automaticamente\r
\r
curse-blocked-explain = Queste mod CurseForge sono bloccate per la distribuzione di terze parti o non possono essere risolte. Scaricale nel tuo browser, quindi TwilightMC installa automaticamente i jar corrispondenti in minecraft/mod.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Apri\r
\r
curse-blocked-open-all = Apri Tutto\r
\r
curse-blocked-downloads-watcher = Guardare la cartella Download per i file .jar corrispondenti\r
\r
curse-blocked-watching = Guardando Scaricamenti\r
\r
curse-blocked-installed = Installato\r
\r
curse-blocked-still-missing = Ancora mancante\r
\r
curse-blocked-exact-url = Url di download esatto\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Dati di sicurezza di Modgrade\r
\r
modgrade-view-page = Visualizza su Modgrade\r
\r
modgrade-confirmed-malware = Malware confermato\r
\r
modgrade-warning = Avviso di sicurezza\r
\r
modgrade-blocked-download = Download bloccato: malware confermato su questa piattaforma\r
\r
modgrade-not-checked = Non controllato\r
\r
modgrade-offline = Offline: utilizzando i dati di sicurezza memorizzati nella cache\r
\r
modgrade-feed-enabled = Alimentazione malware modgrade (offline, zero-telemetry)\r
\r
modgrade-live-lookup-enabled = Ricerca progetto in diretta modgrade (opt-in)\r
\r
modgrade-settings-section = Sicurezza Modgrade\r
\r
settings-instances-source = Sorgente directory istanza\r
\r
settings-instances-source-twilightmc = Directory TwilightMC\r
\r
settings-instances-source-prism = Directory Prism / MultiMC\r
\r
settings-instances-source-freesm = Directory Freesm\r
\r
settings-instances-source-auto = Auto (preferisce Prism/Freesm)\r
\r
dialog-export-mrpack = Esporta pacchetto Modrinth\r
\r
filter-mrpack = Pacchetto Modrinth (.mrpack)\r
\r
edit-export-mrpack = Esporta .mrpack\r
\r
settings-unlocked-secrets = Segreti Sbloccati\r
\r
settings-unlocked-secrets-desc = Temi segreti che hai scoperto.\r
\r
settings-secret-theme = Tema segreto\r
\r
easter-egg-unlocked = Tema segreto sbloccato: { $name}\r
\r
badapple-title = Mela Cattiva!!\r
\r
badapple-play = Gioca\r
\r
badapple-pause = Pausa\r
\r
badapple-reset = Reset\r
\r
badapple-close = Chiudi\r
\r
badapple-canvas-label = Animazione della silhouette cattiva Apple\r
\r
badapple-note = Un tributo monocromatico. Nessun audio è in bundle.\r
\r
theme-preset-christmas-dark = Natale Scuro\r
\r
theme-preset-christmas-light = Luce Di Natale\r
\r
settings-seasonal-theme = Tema Stagionale (Auto Natale in dicembre)\r
\r
settings-seasonal-theme-desc = Passa automaticamente a Natale Scuro o Luce durante dicembre.\r
\r
settings-seasonal-enabled = Tema stagionale abilitato.\r
\r
settings-seasonal-disabled = Tema stagionale disabilitato.\r
\r
settings-december-banner = È dicembre — prova Natale Scuro / Luce?\r
\r
settings-december-apply = Applica tema natalizio\r
\r
settings-december-dismiss = Ignora\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Caricamento componenti.\r
\r
vc-filter-placeholder = Componenti filtranti.\r
\r
vc-col-name = Nome\r
\r
vc-col-version = Versione\r
\r
vc-col-type = Tipo\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Mappature Intermediarie\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Personalizzato\r
\r
vc-badge-custom = Personalizzato\r
\r
vc-badge-disabled = Disabilitato\r
\r
vc-toggle-enabled = Attiva/disattiva attivata\r
\r
vc-saved = Componente salvato.\r
\r
vc-removed = Componente rimosso.\r
\r
vc-customized = Componente personalizzato in una patch locale.\r
\r
vc-reverted = patch locale ripristinato.\r
\r
vc-version-changed = Versione impostata su { $version}.\r
\r
vc-patch-saved = Patch salvata.\r
\r
vc-added = Componente aggiunto.\r
\r
vc-jarmod-added = Mod di barattolo aggiunta.\r
\r
vc-install-loader = Installa Caricatore...\r
\r
vc-change-version = Cambia Versione...\r
\r
vc-move-up = Sposta In Alto\r
\r
vc-move-down = Sposta In Basso\r
\r
vc-remove = Rimuovi\r
\r
vc-customize = Personalizza\r
\r
vc-revert = Ripristina\r
\r
vc-edit-json = Modifica JSON...\r
\r
vc-add-empty = Aggiungi Vuoto...\r
\r
vc-add-jarmod = Aggiungi a Minecraft.jar...\r
\r
vc-download-all = Scarica Tutto\r
\r
vc-reload = Reload\r
\r
vc-apply = Applica\r
\r
vc-add = Aggiungi\r
\r
vc-loader-installed = Caricatore installato.\r
\r
vc-loader-note = Le mappature intermedie corrispondenti e LWJGL vengono aggiunte automaticamente quando necessario.\r
\r
vc-mapping-version = Versione intermedia (vuota = partita Minecraft)\r
\r
vc-mapping-version-hint = match Minecraft\r
\r
vc-change-version-title = Cambia versione: { $name}\r
\r
vc-version-search = Cerca versioni.\r
\r
vc-version-manual = Oppure inserisci una versione manualmente.\r
\r
vc-no-versions = Nessuna versione trovata.\r
\r
vc-type-release = Rilascio\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Vecchia Beta\r
\r
vc-type-old-alpha = Vecchio Alpha\r
\r
vc-recommended = consigliato\r
\r
vc-detail-kind = Tipo\r
\r
vc-detail-local-patch = patch locale\r
\r
vc-detail-requires = Richiede\r
\r
vc-edit-json-hint = Modificare le patch locali/<uid>.json override. L'UID non può essere modificato.\r
\r
vc-empty-name = Nome componente\r
\r
vc-download-all-done = Recuperato { $count } componenti.\r
\r
vc-detail-provenance = Provenienza\r
\r
vc-provenance-upstream = Meta A monte\r
\r
vc-detail-conflicts = Conflitti\r
\r
common-copied = Copiato\r
\r
server-copy-failed = Impossibile copiare\r
\r
server-state-crashed = Crashato\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Software\r
\r
server-tab-plugins = Plugin\r
\r
server-address = Indirizzo Del Server\r
\r
server-backups-open = Apri\r
\r
server-snapshots-note = Nota\r
\r
server-snapshots-meta = Versione / file\r
\r
server-snapshots-created = Istantanea creata.\r
\r
server-software-desc = Commutare, aggiornare, declassare o reinstallare software server e versione di Minecraft sul posto. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, and \`eula.txt\` sono conservati.\r
\r
server-software-current = Corrente\r
\r
server-software-label = Software server\r
\r
server-software-version = Versione di Minecraft\r
\r
server-software-loader-version = Versione del caricatore (opzionale)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` sono mantenuti; l'artefatto stellato viene risolto.\r
\r
server-software-blocked-running = Interrompere il server prima di cambiare software.\r
\r
server-software-applying = Applicare.\r
\r
server-software-apply = Applica software\r
\r
server-software-updated = Software server aggiornato.\r
\r
server-plugins-desc = Gestisci \`.jar\`s in \`plugins/\` (Paper/Purpur/Velocity) o \`mods/\` (Fabric/Forge/NeoForge); enable/disable (\`.jar.disabled\`), upload, delete, and 1-click install from Modrinth.\r
\r
server-plugins-add-local = Carica .jar\r
\r
server-plugins-empty = Nessun plugin/mod installato.\r
\r
server-plugins-added = Plugin aggiunto.\r
\r
server-plugins-installed = Plugin installato.\r
\r
server-plugins-delete-confirm = Eliminare { $name}?\r
\r
server-plugins-enable = Abilita\r
\r
server-plugins-disable = Disabilita\r
\r
server-plugins-search-placeholder = Cerca plugin Modrinth / mods...\r
\r
server-plugins-no-results = Nessun risultato.\r
\r
server-plugins-install = Installa\r
\r
server-stop = Ferma\r
\r
security-passed = Sicuro / Passato\r
\r
security-warning = Attenzione\r
\r
security-confirmed-malware = Malware Confermato\r
\r
security-unverified = Non Verificato / Purgato\r
\r
security-not-checked = Non controllato\r
\r
security-scan-safety = Scansiona Sicurezza\r
\r
security-scan-plugins-safety = Scansiona Sicurezza Dei Plugin\r
\r
security-scanning = Scansione.\r
\r
security-scanned = Scansione di sicurezza completata.\r
\r
security-scan-failed = Scansione non riuscita.\r
\r
security-attribution = Dati di sicurezza di Modgrado.\r
\r
security-section = Sicurezza E Scansione Malware\r
\r
security-offline-note = Il feed malware.json offline utilizza zero per la telemetria mod; ricerca dal vivo solo query pubbliche Modrinth/CurseForge ID o hash di file selezionati quando attivato.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Verifica hash modrinth (version_file SHA-1)\r
\r
security-block-malware = Il malware confermato non può essere scaricato.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & Memoria\r
\r
inst-settings-tab-window = Finestra E Console\r
\r
inst-settings-tab-env = Ambiente E Comandi\r
\r
inst-settings-tab-notes = Note\r
\r
inst-settings-override = Sovrascrivi Impostazioni Globali\r
\r
inst-settings-reset = Ripristina i Predefiniti Globali\r
\r
inst-settings-save = Salva Impostazioni\r
\r
inst-settings-saved = Impostazioni istanza salvate.\r
\r
inst-settings-reset-done = L'istanza sovrascrive il reset ai valori predefiniti globali.\r
\r
inst-settings-loading = Caricamento impostazioni istanza...\r
\r
inst-settings-save-failed = Impossibile salvare le impostazioni dell'istanza.\r
\r
inst-settings-using-global = Utilizzo delle impostazioni globali del launcher.\r
\r
inst-settings-java-title = Installazione Java\r
\r
inst-settings-java-select = Scoperto Java Runtime\r
\r
inst-settings-java-auto = Rilevamento automatico / Predefinito globale\r
\r
inst-settings-java-path = Eseguibile Java Personalizzato\r
\r
inst-settings-java-path-placeholder = Percorso dell' eseguibile javaw / java\r
\r
inst-settings-java-browse = Sfoglia...\r
\r
inst-settings-java-skip-compat = Salta controllo compatibilità Java\r
\r
inst-settings-memory-title = Collezionista Di Memoria E Spazzatura\r
\r
inst-settings-memory-min = Memoria Minima (Mib)\r
\r
inst-settings-memory-max = Memoria Massima (Mib)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Predefinito\r
\r
inst-settings-gc-auto = Automatico\r
\r
inst-settings-gc-zgc = Zgc Generazionale\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = G1GC Dell'Aikar\r
\r
inst-settings-gc-custom = Personalizzato\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Applicazione Argomento\r
\r
inst-settings-jvm-mode-replace = Sostituisci gli args globali della JVM\r
\r
inst-settings-jvm-mode-append = Aggiungi agli args globali della JVM\r
\r
inst-settings-jvm-args-placeholder = es. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Finestra Di Gioco\r
\r
inst-settings-window-maximized = Avvia Massimizzato / Schermo Intero\r
\r
inst-settings-window-width = Larghezza Finestra (px)\r
\r
inst-settings-window-height = Altezza Finestra (px)\r
\r
inst-settings-console-title = Console & Account\r
\r
inst-settings-console-inherit = Eredita globale\r
\r
inst-settings-console-yes = Sì\r
\r
inst-settings-console-no = No\r
\r
inst-settings-show-console = Mostra console in esecuzione\r
\r
inst-settings-auto-close-console = Chiudere automaticamente la console all'uscita dalla partita\r
\r
inst-settings-account-label = Account Preferito\r
\r
inst-settings-account-global = Usa account globale attivo\r
\r
inst-settings-env-title = Variabili Di Ambiente\r
\r
inst-settings-env-desc = Variabili di ambiente personalizzate passate al processo figlio di Minecraft.\r
\r
inst-settings-env-key = Nome Della Variabile\r
\r
inst-settings-env-value = Valore\r
\r
inst-settings-env-add = Aggiungi Variabile\r
\r
inst-settings-env-empty = Nessuna variabile d' ambiente per istanza definita.\r
\r
inst-settings-commands-title = Avvia Comandi E Ganci\r
\r
inst-settings-commands-warning = Nota di sicurezza: i comandi Wrapper, pre-avvio e post-uscita eseguono direttamente con i privilegi utente locali. Inserisci solo i comandi che ti fidi.\r
\r
inst-settings-wrapper-cmd = Comando Wrapper\r
\r
inst-settings-wrapper-placeholder = es. gamemoderun o mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Comando Di Pre-Lancio\r
\r
inst-settings-prelaunch-placeholder = Esegue prima dell'avvio di Minecraft (annullamento dell'uscita non zero)\r
\r
inst-settings-postexit-cmd = Comando Post-exit\r
\r
inst-settings-postexit-placeholder = Corre dopo le uscite di Minecraft\r
\r
inst-settings-commands-vars-hint = Variabili disponibili: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Note Istanza\r
\r
inst-settings-notes-desc = Note personali, promemoria modpack, o indirizzi server per questa istanza.\r
\r
inst-settings-notes-placeholder = Scrivi note per questa istanza...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Ottimizza & deduplica automaticamente dopo l'installazione\r
\r
cas-auto-deduplicate-desc = Esegue la deduplicazione in background non bloccante di mods/, resourcepacks/, e shaderpacks/ nel negozio globale CAS ogni volta che il collegamento a copia zero è abilitato.\r
\r
security-partly-checked = Verificato Parzialmente\r
\r
security-modgrade-lookup = Ricerca Modgrade\r
\r
security-modgrade-lookup-title = Esegui controllo API di Ricerca Progetto Modgrade\r
\r
security-modgrade-looking-up = Ricerca in corso...\r
\r
security-modgrade-lookup-done = Ricerca Modgrade completa ({ $count } elemento(i) controllato).\r
\r
security-modgrade-lookup-failed = Ricerca modgrade non riuscita.\r
\r
security-modgrade-view-page = Visualizza su Modgrade\r
`;export{n as default};
