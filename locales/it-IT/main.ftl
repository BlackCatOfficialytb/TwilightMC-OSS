# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Annulla

common-save = Salva

common-close = Chiudi

common-open = Apri

common-reset = Reset

common-restore = Ripristina

common-delete = Elimina

common-clear = Pulisci

common-copy = Copia

common-rename = Rinomina

common-back = Indietro

common-next = Successivo

common-add = Aggiungi

common-retry = Riprova

common-refresh = Aggiorna

common-loading = Caricamento…

common-unknown = sconosciuto

common-none = nessuno

common-on = il

common-off = spento

common-active = Attivo

common-default = predefinito

common-custom = personalizzato

common-ok = OK

backend-unavailable = Backend Tauri non disponibile in questa anteprima.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Avviso

alert-cancel = Annulla

alert-ok = OK

toast-dismiss = Clicca per respingere

toast-region-label = Notifiche

toast-logs-copied = Registri copiati negli appunti.

toast-copy-failed = Copia fallita: { $error}

toast-launch-failed = Avvio fallito: { $error}

toast-renamed = Rinominato in { $name}.

toast-rename-failed = Rinomina fallita: { $error}

toast-exported-twpack = Esportato { $name } come .twpack.

toast-export-failed = Esportazione fallita: { $error}

toast-shortcut-created = Scorciatoia creata: { $path}

toast-shortcut-failed = Scorciatoia fallita: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Istanze

nav-servers = Server & P2P

nav-downloads = Download

nav-settings = Impostazioni

nav-accounts = Account

nav-add-instance = Aggiungi Istanza

nav-manage-accounts = Gestisci account

nav-manage-signin = gestisci & accedi

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Comprimi barra laterale

nav-back-instances-title = Torna alla libreria di istanza

mode-launcher = Launcher

mode-client = Client

status-ready = Pronto

status-launching = Esecuzione { $name }…

status-launching-server = Running { $name } → { $server }…

status-launching-world = Running { $name } → world "{ $world }"…

status-launch-failed = Avvio fallito

status-modpack-installed = Modpack installato.

status-instance-trash = Istanza spostata nel cestino.

status-instance-deleted = Istanza eliminata.

status-moved-group = Moved { $name } to { $group}.

status-ungrouped = { $name } è ungrouped.

status-copied = Copied { $name}.

status-copy-failed = Copia fallita: { $error}

status-renamed = Rinominato { $name } in { $newName}.

status-exported = Esportato a { $path}.

status-packing = Imballaggio con 7z…

status-shortcut-created = Scorciatoia creata: { $path}

status-instance-created = Instance { $name } creato.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Selettore file non disponibile in questa generazione.

status-java-saved = Impostazioni Java salvate.

status-folders-updated = Cartelle aggiornate.

status-staging-cleaned = Staging pulito.

page-instances-title = Istanze

page-instances-subtitle = La tua biblioteca — apri la procedura guidata o rilascia un pacchetto.

page-servers-title = Server & P2P

page-servers-subtitle = Creare ed eseguire server locali con il tunnel Minekube Connect.

page-downloads-title = Download

page-downloads-subtitle = I download diretti atterrano in una tappa successiva.

header-back-instances = Torna alle istanze

action-add-instance = Aggiungi Istanza

action-instance-folder = Cartella Istanza

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Impostazioni

filter-instances = Filtra le istanze…

console-title = Cassetto console (log in tempo reale)

console-running = in esecuzione

console-clear = Pulisci

console-copy = Copia

console-kill = Uccidi

console-hide = Nascondi

console-collapse = Comprimi console

console-expand = Espandi console

console-collapse-short = Comprimi

console-kill-title = Termina il processo di gioco

console-empty = L'output del gioco appare qui una volta lanciato.

console-kill-requested = uccisione richiesta

console-exit-code = Launcher ha scoperto che il processo era terminato, con il codice di uscita { $code }, o 0x{ $hex}.

## Instance grid and card

grid-aria = Istanze

grid-no-match = Nessuna istanza corrisponde a "{ $query}".

grid-empty-title = Ancora nessuna istanza

grid-empty-body = Creane uno da un elenco di versioni, o rilascia un .mrpack / .twpack nella procedura guidata.

grid-add = Aggiungi Istanza

instance-never-played = Mai giocato

instance-menu = Menu

instance-play = Gioca

instance-edit = Modifica Istanza

instance-open-folder = Apri Cartella

instance-view-logs = Visualizza Log

instance-delete = Elimina

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, giocato l'ultima volta su { $date }, totale giocato per { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } installato

instance-name = Nome istanza

## Instance context panel

ctx-aria = Dettagli istanza selezionati

ctx-close-title = Chiudi pannello (Esc)

ctx-close-aria = Pulisce la selezione e chiude il pannello di istanza

ctx-change-icon-title = Cambia icona istanza

ctx-change-icon-aria = Cambia l'icona per questa istanza

ctx-rename-title = Rinomina istanza

ctx-rename-aria = Rinomina istanza

ctx-group = Gruppo

ctx-launch-title = Avvia { $name}

ctx-launch-running = Un gioco è già in esecuzione

ctx-kill-title = Ferma la partita in esecuzione

ctx-change-group-title = Sposta questa istanza in un altro gruppo

ctx-group-none = Nessun gruppo

ctx-new-group = Nuovo gruppo…

ctx-add-group = Aggiungi

ctx-folder-title = Apre la cartella di istanza

ctx-folder-unknown = Memoria sconosciuta

ctx-export-zip-title = Esporta questa istanza come .zip

ctx-export-twpack-title = Esporta questa istanza come compresso .twpack (7z)

ctx-copy-title = Clona questa istanza

ctx-shortcut-title = Crea una scorciatoia desktop che avvia questa istanza

action-launch = Avvia

action-kill = Uccidi

action-edit = Modifica

action-change-group = Cambia Gruppo

action-folder = Cartella

action-export = Esporta

action-export-twpack = Export .twpack

action-copy = Copia

action-delete = Elimina

action-shortcut = Crea Scorciatoia

action-rename = Rinomina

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

client-no-account = Nessun account selezionato

client-no-account-body = Scegli o crea un account per vedere il tuo personaggio qui.

client-open-accounts = Apri account manager

client-skin-title = Scambia il PNG del skin

client-cape-title = Scambia il PNG del mantello

client-reset-title = Torna all'aspetto predefinito

client-skin = Pelle…

client-cape = Capo…

client-reset = Reset

client-quick-launch = Avvio rapido

client-no-instances = Ancora nessuna istanza

client-console-title = Apri il drawer console

client-console = Console

client-launch = GIOCO DI LAVORO

client-game-running = GAME RUNNING…

client-no-instance = nessuna istanza selezionata

client-my-servers = I miei server

client-servers-note = solo tu decidi cosa vive qui

client-join = Entra

client-join-title = Unisciti { $address } con { $instance}

client-remove-pin = Rimuovi dai miei server

client-no-pins = Ancora nessun server bloccato, aggiungine uno sotto.

client-pin-name = Nome

client-pin-address = host.or.ip[:port]

client-pin = Pin

client-pin-invalid = L'indirizzo deve essere un hostname (opzionalmente host:port).

accounts-overview = Panoramica

accounts-add = Aggiungi Account

accounts-saved = Account Salvati

accounts-sections-aria = Sezione account

accounts-overview-title = Panoramica account

accounts-overview-desc = Il carattere lancia l'uso, con lo strato esterno cappello/giacca incluso.

accounts-preview-title = Anteprima { $name}

accounts-active-badge = ATTIVO

accounts-uuid = Profilo UUID

accounts-skin-source = Sorgente della pelle

accounts-cape = Capo

accounts-renewable = Token rinnovabile

accounts-skin-default = predefinito (Steve/Alex)

accounts-skin-custom = skin personalizzata

accounts-cape-custom = mantello personalizzato

accounts-none = nessuno

accounts-token-yes = sì — aggiornamento silenzioso disponibile

accounts-token-no = no

accounts-empty-title = Ancora nessun account

accounts-empty-body = Aggiungi un profilo offline, accedi con Ely.by o Microsoft, o punto in qualsiasi server Yggdrasil personalizzato — tutto vive nella sezione Aggiungi account.

accounts-add-one = Aggiungi un account

accounts-add-title = Aggiungi account

accounts-add-desc = Profili offline, Ely.by (browser o codice del dispositivo), Microsoft e server Yggdrasil personalizzati.

accounts-saved-title = Account salvati

accounts-saved-desc = Imposta il profilo attivo, rinnova i token in silenzio, modifica le skin — o rimuovi gli account.

account-type-offline = Offline

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Pelle e mantello

account-refresh-title = Rinnova silenziosamente il token di questo account

account-refreshing = Aggiornamento…

account-refresh = Aggiorna token

account-set-active = Imposta attivo

account-remove = Rimuovi

accounts-remove-confirm-title = Rimuovere { $name}?

accounts-remove-confirm = Questo account e i suoi dati skin salvati verranno rimossi dal launcher. Puoi aggiungerli di nuovo più tardi.

accounts-removed = Account rimosso

account-no-accounts = Ancora nessun account — aggiungine uno sopra.

account-skin-label = Skin:

account-cape-label = Capo:

account-editor-save = Salva

account-editor-clear = Pulisci

choose-skin = Scegli uno skin PNG

choose-cape = Scegli un PNG cape

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Offline

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Personalizzato

signin-offline-placeholder = Nome utente offline (3-16 lettere, cifre, _)

signin-offline-uuid = Anteprima di JVM UUID v3:

signin-offline-note = Nessuna password, nessuna convalida — il gioco viene eseguito come questo nome utente con un UUID offline deterministico.

signin-add = Aggiungi

signin-ms = Accedi con Microsoft

signin-ms-note = Un codice dispositivo apre l'accesso a microsoft.com/link — nessuna password entra mai nel launcher.

signin-requesting = Richiesta codice dispositivo…

signin-enter-code = Inserisci questo codice a

signin-device-code = Codice del dispositivo

signin-copied = Copiato

signin-copy-code = Copia codice

signin-restart = Riavvia

signin-waiting = In attesa che tu finisca di accedere…

signin-signed-in = Accesso - account salvato.

signin-ely-done = Accesso - l'account Ely.by è salvato e attivo.

signin-another = Accedi ad un altro account

signin-ely-title = Accedi con Ely.by

signin-ely-browser = Accedi con il browser (consigliato)

signin-ely-waiting = In attesa del browser…

signin-ely-browser-note = Apre account.ely.by nel browser e ritorna automaticamente — nessuna password entra mai nel launcher.

signin-ely-device = Usa invece un codice del dispositivo

signin-ely-open = Apri pagina

signin-ely-classic = Login classico (fallback) — nome utente e password

signin-ely-classic-note = La tua pelle, cape e UUID provengono direttamente da Ely.by. Lancia l'agente authlib-injector SHA-256 verificato mirato a authserver.ely.by — nessun URL da configurare.

signin-username-email = Ely.by nome utente o email

signin-password = Password

signin-signing-in = Accesso a…

signin-sign-in = Accedi

signin-custom-url = Url Del Server (authlib-injector)

signin-custom-username = Nome utente (3-16 lettere, cifre, _)

signin-skin-png = Skin PNG:

signin-cape-png = Cape PNG:

signin-add-custom = Aggiungi account personalizzato

signin-custom-note = Il launcher recupera automaticamente l'agente authlib-injector verificato SHA-256 in <shared>/libraries/ al prossimo avvio di questo account.

## Settings

settings-sections-aria = Sezione impostazioni

settings-back-title = Torna alla libreria di istanza

settings-appearance = Aspetto

settings-java = Java & Memoria

settings-horizon = Motore Orizzonte

settings-storage = Cartelle

settings-api = Servizi

settings-accessibility = Accessibilità

settings-about = Informazioni Su & Aggiornamenti

settings-accounts-title = Apri la pagina Accounts dedicata

settings-appearance-title = Aspetto

settings-appearance-desc = Modalità tema e accento che ricolora l'intero launcher.

settings-theme = Tema

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Terreno scuro

settings-light-ground = Terreno leggero

settings-accent = Colore accento

settings-icon-pack = Pacchetto icone

settings-icon-pack-desc = Il set di glifi usato attraverso il launcher. Fluent (Auto) segue il tema.

pack-hint-fluent-auto = Freesm Fluent · segue il tema

pack-hint-fluent = Freesm Fluent · inchiostro leggero

pack-hint-fluent_dark = Freesm Fluent · inchiostro bianco

pack-hint-breeze_dark = Prisma · KDE Breeze dark

pack-hint-breeze_light = Prisma · KDE Breeze light

pack-hint-pe_colored = Prisma · PE a colori

pack-hint-twemoji = Emoji glifi · l'aspetto classico

theme-preset-twilight-dark = Crepuscolo Scuro

theme-preset-twilight-light = Luce Crepuscolare

theme-preset-catppuccin-latte = Catppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox Dark

theme-preset-gruvbox-light = Gruvbox Light

theme-preset-high-contrast = Alto Contrasto

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Luce Fluente

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Breeze Dark

icon-pack-breeze_light = Brezza Leggera

icon-pack-pe_colored = Prisma PE Colorato

icon-pack-twemoji = Twemoji

settings-custom-theme = Crea un tema personalizzato

settings-custom-theme-desc = Costruisci la tua tavolozza; vive in questo browser e si unisce alla griglia sopra.

settings-theme-name = Nome del tema

settings-ground-type = Tipo di terreno

settings-dark = Scuro

settings-light = Chiaro

settings-token-bg1 = Tela

settings-token-bg2 = Superficie

settings-token-bg3 = Sottile

settings-token-border1 = Border

settings-token-fg1 = Testo

settings-token-fg2 = Testo silenziato

settings-token-accent1 = Accento

settings-token-accent2 = Accento stellare

settings-token-color-label = { $label } colore

settings-token-hex-label = { $label } hex

settings-clone-theme = Clona tema attivo

settings-save-theme = Salva tema

settings-import-export = Importa / esporta

settings-theme-json = Incolla un tema JSON esportato qui

settings-export-draft = Esporta bozza

settings-import-json = Importa da JSON

settings-clone-title = Copia i colori del tema attivo nel costruttore

settings-export-title = Scrive la bozza del costruttore nel campo

settings-import-title = Salva il JSON nel campo come tema personalizzato e lo applica

settings-custom-loaded = Caricato i token del tema attivo — modifica e salva.

settings-theme-saved = Salvato “{ $name}”.

settings-theme-deleted = Tema eliminato.

settings-theme-exported = Tema JSON scritto qui sotto — copialo per condividere.

settings-theme-expected = Atteso un oggetto tema.

settings-theme-imported = Importato “{ $name}”.

settings-theme-import-failed = Importazione fallita: { $error}

settings-delete-theme = Elimina { $name}

settings-language = Lingua

settings-language-desc = Scegli la lingua del launcher. Le modifiche si applicano immediatamente.

language-en-US = Inglese (US)

language-vi-VN = Tie (In corso)

settings-language-translations-title = Aiuta a tradurre TwilightMC

settings-language-fluent-desc = Tutte le stringhe sono file .ftl Project Fluent in locales/<lang>/main.ftl. Le traduzioni sono guidate dalla comunità su Crowdin — le lingue mancanti ricadono in inglese.

settings-crowdin = Traduci su Crowdin

settings-java-title = Java & Memoria

settings-java-desc = Quale JVM esegue il gioco e quanta memoria riceve.

settings-java-runtime = Java runtime

settings-java-auto = Auto-discovery (raccomandato)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Custom — { $path}

settings-java-probing = Radici del sistema di sondaggio…

settings-java-none = Nessun runtime rilevato.

settings-java-rescan = Rescan JREs

settings-java-browse = Sfoglia / Aggiungi Java Personalizzato…

settings-java-checking = Controllo…

settings-java-apply = Applica

settings-java-active = Durata attiva:

settings-java-auto-lower = auto-discovery

settings-java-not-applied = (selezione non ancora applicata)

settings-java-added = Aggiunto Java { $major } ({ $version})

settings-java-applied = Applicato. I lanci utilizzeranno questa esecuzione.

settings-java-reverted = Ripristinato alla scoperta automatica.

settings-java-active-badge = attivo

settings-memory-title = Assegnazione memoria

settings-memory-hint = 0 = default. Consigliato: 2048–4096.

settings-save-java = Salva impostazioni Java

settings-gc-preset = Preset Collettore Spazzatura

settings-gc-default = Predefinito (predefinito JVM)

settings-gc-auto = Automatico (intelligente)

settings-gc-zgc = Zgc Generazionale

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = G1GC Dell'Aikar

settings-gc-custom = Personalizzato

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Anteprima dei flag JVM dal vivo

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Seleziona un eseguibile Java

filter-java = Java

settings-horizon-title = Motore Orizzonte

settings-horizon-desc = Il motore nativo Ruggine. Le istanze create con il loader Horizon eseguono mondi vaniglia senza JVM; il launcher scarica e verifica gli asset di Mojang nel negozio condiviso prima di ogni lancio. Il binario non è mai in bundle — punta il launcher alla tua costruzione.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Binario di Orizzonte

settings-horizon-placeholder = C:\Horizon\horizon.exe (vuoto = non configurato)

settings-horizon-browse = Sfoglia…

settings-horizon-save = Salva

settings-horizon-configured = Configurato

settings-horizon-not-configured = Non configurato

settings-horizon-missing = (file non trovato)

settings-horizon-saved = Salvato. Le istanze Horizon verranno lanciate con questo binario.

settings-horizon-cleared = Cancellato. Le istanze di Orizzonte non possono essere avviate fino a quando non è impostato un binario.

settings-horizon-contract = Contratto di lancio:

settings-horizon-contract-note = I flussi di uscita Horizon nel cassetto della consola; fermare il motore utilizza lo stesso kill dell'albero di processo delle istanze di Java.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Rileva installato

settings-horizon-detected = Costruzioni rilevate

settings-horizon-none-detected = Nessuna build locale trovata.

settings-horizon-use = Usa

settings-horizon-releases = Rilasci disponibili

settings-horizon-latest = Ultima stabile

settings-horizon-install = Installa rilascio

settings-horizon-installed = Installato { $tag }. Ora è il binario Horizon attivo.

settings-horizon-no-platform = Nessuna build pubblicata esiste per questa piattaforma.

dev-mode-unlocked = Modalità sviluppatore sbloccato.

settings-dev-title = Sviluppatore

settings-dev-desc = Diagnostica avanzata e strumenti di debug per gli sviluppatori di launcher e mod. Le modifiche qui riguardano ogni lancio di JVM.

settings-dev-hint = Versione TwilightMC

settings-dev-mode = Modalità Sviluppatore

settings-dev-mode-desc = Rivela gli strumenti di sviluppo e abilita la scorciatoia dell'ispettore WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modding & Debugging

settings-dev-jdwp = debugger JDWP (avvio JVM)

settings-dev-jdwp-port = Porta JDWP

settings-dev-mixin = Esportazione del debug Mixin + registrazione dettagliata

settings-dev-filesystem = Diagnostica del filesystem & CAS

settings-dev-symlinks = Collegamenti simbolici senza privilegi

settings-dev-symlinks-na = Non applicabile su questa piattaforma

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Strategia di collegamento

settings-dev-refresh = Aggiorna diagnostica

settings-dev-storage = Archiviazione e staging

settings-dev-inspect-config = Ispeziona twilight_config.json

settings-dev-config-title = Configurazione launcher raw

settings-dev-close = Chiudi

dev-actions-title = Azioni sviluppatore

dev-copy-command = Copia Comando Di Lancio Raw

dev-copy-id = Copia Id Istanza / Slug

dev-copy-path = Copia Percorso Archiviazione

dev-copied-command = Comando di lancio grezzo copiato.

dev-copied-id = Id istanza copiato.

dev-copied-path = Percorso di archiviazione copiato.

settings-choose-horizon = Seleziona il binario del motore Horizon

filter-executable = Eseguibile

settings-folders-title = Cartelle

settings-folders-desc = Dove vivono, librerie, mod e download. Gli input vuoti mantengono il valore predefinito nella cartella dati dell'app.

cas-title = Collegamenti Globali Cas E Zero-Copia

cas-desc = Un negozio di contenuti condiviso (uv-style) deduplica i jar di mod attraverso le istanze mentre il lancio continua a funzionare — il link di mod dal CAS invece di duplicare.

cas-enable = Usa collegamenti fissi/simboli/giunzioni CAS

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = CAS size: { $size}

cas-refresh = Aggiorna

cas-optimize = Ottimizza Le Istanze & Deduplicate

cas-done-deduplicate = File Optimized { $files } — reclaimed { $size}.

cas-gc = Pulisci Cache Non Usata (Gc)

cas-done-gc = Removed { $count } inused CAS blob(s) ({ $size } ha reclamato).

settings-app-data = Cartella dati app

settings-open-app-data = Apre la cartella dati dell'app nel file explorer

settings-folder-default = (predefinito)

settings-folder-custom = (doganale)

settings-folder-reset-title = Torna alla sottocartella predefinita di app-data

settings-folder-pick = Scegli una directory

settings-folder-open = Apre questa cartella nell'esploratore di file

settings-staging = Staging: { $path}

settings-purge = Elimina staging

settings-purge-title = Spinge l'area di staging

settings-purge-running = Non disponibile mentre una partita è in esecuzione

settings-folder-instances = Istanze

settings-folder-instances-hint = Libreria di istanza; adotta un Prisma o un negozio FreesmLauncher esistente quando presente

settings-folder-shared = Librerie & Risorse Condivise

settings-folder-shared-hint = La libreria Artefatto lancia attingere

settings-folder-versions = Versioni

settings-folder-versions-hint = Metadati di versione & jars

settings-folder-mods = Mods

settings-folder-mods-hint = Cartella delle mod centrali / cache

settings-folder-icons = Icone

settings-folder-icons-hint = Icone istanza personalizzata

settings-folder-java = Java Runtimes

settings-folder-java-hint = Scaricato Automaticamente Java

settings-folder-skins = Skin

settings-folder-skins-hint = Skin locali e negozio di mantelle gratuite

settings-folder-downloads = Download

settings-folder-downloads-hint = Download e staging temporaneo

settings-folder-servers = Server

settings-folder-servers-hint = Radice del gestore server (una cartella per server)

settings-api-title = Servizi

settings-api-desc = Chiavi opzionali per API di terze parti. Il launcher funziona completamente senza di loro — ogni flusso predefinito è keyless.

settings-cf-key = Chiave API di CurseForge

settings-cf-configured = (configurato)

settings-cf-not-set = (non impostato)

settings-cf-desc = Facoltativo: ottieni la tua chiave da CurseForge per Studios, o ottieni uno tramite Freesm Launcher se preferisci. Utilizzato dal browser mod in-app CurseForge e per scaricare automaticamente le mod dai pacchetti di CurseForge importati; salvato localmente e mai in bundle.

settings-cf-enabled = Abilita l'integrazione di CurseForge

settings-cf-enabled-hint = Disattiva ogni chiamata API di CurseForge. Importazioni senza chiave e download di Modrinth continuano a funzionare.

settings-cf-get-key = Ottieni la tua chiave API CurseForge su console.curseforge.com

settings-cf-placeholder-saved = •••••••••••• (salvato — incolla una nuova chiave da sostituire)

settings-cf-placeholder = Incolla la tua chiave API di CurseForge

settings-cf-save-title = Salva la chiave API CurseForge (cancella vuota)

settings-cf-saved = Salvato. I pacchetti di CurseForge importati risolveranno i loro download delle mod.

settings-cf-cleared = Cancellato. Il flusso del tasto zero (Modrinth core mods + importazione manuale) rimane attivo.

settings-a11y-title = Accessibilità

settings-a11y-desc = Profili assistivi che adattano suggerimenti, installazioni e configurazione pre-lancio per gli utenti di screen-reader e didascalia.

settings-blind-title = Modalità Cieca

settings-blind-desc = Lettore dello schermo & navigazione audio. Suggerisce l'accesso a Minecraft e mod spazio-audio su tessuto; Il tessuto è fortemente raccomandato su Vaniglia o Orizzonta.

settings-blind-aria = Modalità cieca (screen reader e navigazione audio): suggerisce l'accesso a Minecraft su tessuto e consiglia tessuto su Vaniglia o Horizon

settings-blind-toggle = Attiva/Disattiva Modalità Ciechi

settings-deaf-title = Modalità Sorda

settings-deaf-desc = Sottotitoli chiusi e suggerimenti visivi. Forza showSottotitoli:true in options.txt prima di ogni lancio e suggerisce mod Fabric con suono visivo.

settings-deaf-aria = Modalità sorda (didascalie chiuse e suggerimenti visivi): forza mostraSottotitoli true in options.txt prima del lancio e suggerisce mod Fabric visivo-sound

settings-deaf-toggle = Attiva/Disattiva Modalità Sorda

settings-a11y-status = Blind Mode is { $blind }. Deaf Mode is { $deaf}.

settings-about-title = Informazioni Su & Aggiornamenti

settings-about-desc = Genera informazioni e link di progetto.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = GitHub repository

settings-releases = Rilascio (build stabili)

settings-report = Segnala un problema

settings-kofi = Supporto su Ko-fi

settings-about-footer = Un lanciatore di Minecraft open-source. Vanilla, Fabric e Quilt oggi; più caricatori atterra in tappe successive.

## Edit instance

edit-sections-aria = Sezione istanza

edit-back = Torna alla Home

edit-components = Componenti Versione

edit-mods = Mods

edit-screenshots = Screenshot

edit-logs = Registri

edit-settings = Impostazioni

edit-components-title = Componenti Versione

edit-components-desc = La versione stack di questa istanza si avvia.

edit-components-mc = Minecraft { $version}

edit-components-loader = Loader: { $loader}

edit-components-last = Ultimo gioco: { $date}

edit-components-never = mai

edit-components-future = Il cambio componente di versione (su/downgrade con progressione) atterra in una pietra miliare successiva.

edit-mods-desc = Ogni .jar nella cartella mod di questa istanza; attivando la rinominazione al suo posto.

edit-mods-installed = Installato ({ $count})

edit-filter-mods = Filtro mod installate…

edit-get-more-mods-title = Sfoglia e installa le mod direttamente da Modrinth

edit-get-more-mods = Ottieni Più Mods

edit-enable = Abilita

edit-disable = Disabilita

edit-delete-mod = Elimina { $name}

edit-mods-loading = Caricamento mod…

edit-mods-empty = Nessuna mod installata — utilizzare Aggiungi mod per scegliere i file .jar o ottenere più mod.

edit-add-mod = Add Mod

edit-open-mods = Apri Cartella Mods

edit-open-mods-title = Apre la cartella delle mod di istanza

edit-worlds = Mondi

edit-worlds-title = Mondi

edit-worlds-desc = Mondi giocatore singolo in minecraft/saves. I backup sono archivi zip nella cartella di backup delle istanze.

worlds-installed = Worlds ({ $count})

worlds-launch = Gioca

worlds-launch-title = Lancia il gioco direttamente in { $name}

worlds-backup = Backup

worlds-backup-title = Zips { $name } nella cartella di backup

worlds-backup-done = Backed up { $name } → { $path}

worlds-loading = Caricamento mondi…

worlds-empty = Ancora nessun mondo — crea uno in gioco e si presenta qui.

worlds-backups = Backups ({ $count})

worlds-backups-empty = Ancora nessun backup — utilizzare Backup per comprimere un mondo.

worlds-open-backups = Apri Cartella Dei Backup

worlds-open-backups-title = Apre la cartella di backup di istanza

worlds-restore-title = Ripristina il mondo dentro { $name } nella cartella di salvataggio

worlds-restore-confirm-title = Ripristinare questo backup?

worlds-restore-confirm = Ripristinare il mondo all'interno di { $name } sostituisce la cartella del mondo corrente con lo stesso nome. Il gioco non dovrebbe essere in esecuzione.

worlds-restore-done = Ripristinato il mondo da { $name}.

edit-resourcepacks = Pacchetti Di Risorse

edit-resourcepacks-title = Pacchetti Di Risorse

edit-resourcepacks-desc = Imballare gli archivi in minecraft/resourcepack, prima i più nuovi.

edit-shaderpacks = Pacchetti Shader

edit-shaderpacks-title = Pacchetti Shader

edit-shaderpacks-desc = Gli archivi Shader in minecraft/shaderpacks, i più recenti prima.

packs-installed = Installato ({ $count})

packs-loading = Caricamento pacchetti…

packs-empty = Ancora nessun pacchetto — scarica uno da Modrinth o importa un .zip.

packs-browse-packs = Sfoglia pacchetti di risorse su Modrinth

packs-browse-shaders = Sfoglia i pacchetti Shader su Modrinth

packs-browse-title = Cerca Modrinth per pacchetti compatibili con questa build

packs-add = Importa .zip…

packs-add-title = Scegli gli archivi da importare

packs-open-packs = Apri Cartella Pacchetti Risorse

packs-open-packs-title = Apre la cartella resourcepacks

packs-open-shaders = Apri Cartella Shader

packs-open-shaders-title = Apre la cartella shaderpacks

packs-download = Scarica

packs-download-title = Scarica il pacchetto selezionato nella cartella pacchetti

packs-downloaded = Scaricato { $name}.

packs-delete-confirm-title = Eliminare questo pacchetto?

packs-delete-confirm = Rimuove { $name } dalla cartella pacchetti per sempre.

packs-fonts-confirm-title = Il pacchetto di risorse contiene caratteri

packs-fonts-confirm =
    { $name } contains { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 e più recente possono eseguire il codice da un carattere .ttf dannoso in un pacchetto di risorse (Minecraft2Shell). Importa solo i pacchetti che ti fidi.

packs-fonts-confirm-action = Importa comunque

packs-fonts-cancelled = Import cancelled: { $name } contiene caratteri e non è stato copiato.

screenshots-copy-image = Copia Immagine

screenshots-copy-path = Copia Percorso

screenshots-copied-image = Immagine copiata negli appunti.

screenshots-copied-path = Percorso copiato negli appunti.

screenshots-open-folder = Apri Cartella

screenshots-copy-image-error = Screenshot non è ancora caricato.

screenshots-preview-unavailable = Anteprima non disponibile

logs-copy-log = Copia Registro

logs-copied-log = Registro copiato negli appunti.

logs-empty-content = (file di log vuoto)

logs-select-hint = Selezionare un log o un crash report per visualizzarne il contenuto.

screenshots-delete-confirm-title = Eliminare questa schermata?

screenshots-delete-confirm = Rimuove { $name } dalla cartella screenshot per sempre.

screenshots-deleted = Screenshot eliminato.

edit-screenshots-title = Screenshot

edit-screenshots-desc = Ogni PNG in minecraft/screenshots, prima più recente.

edit-screenshots-loading = Caricamento screenshot…

edit-screenshots-empty = Ancora nessuno screenshot — premi F2 nel gioco per catturarne uno.

edit-open-screenshots = Apri Cartella Screenshot

edit-open-screenshots-title = Apre la cartella screenshot

edit-logs-title = Registri

edit-logs-desc = Registra i file in minecraft/log, il più recente primo. L'output del gioco in tempo reale viene visualizzato nel cassetto console.

edit-logs-loading = Caricamento log…

edit-logs-empty = Ancora nessun file di registro — i registri appaiono dopo il primo lancio.

edit-open-log-title = Apre questo file di registro

edit-open-console = Apri console

edit-open-logs = Apri Cartella Registri

edit-open-logs-title = Apre la cartella di log

edit-open-crash-reports = Rapporti Crash

edit-open-crash-reports-title = Apre la cartella dei crash report

edit-settings-title = Impostazioni Istanza

edit-settings-desc = Layout su disco di questa istanza.

edit-name = Nome istanza

edit-name-desc = Il nome del display attraverso la griglia e il pannello contestuale; l'id della cartella rimane messo.

edit-game-folder = Cartella del gioco: { $path}

edit-mods-folder = Cartella mods: { $path}

edit-icon-title = Icona istanza

edit-icon-desc = Scegli un'icona di lancio, un Twemoji o un'immagine personalizzata.

edit-change-icon = Cambia icona…

edit-export-title = Esporta

edit-export-desc = Un .zip mantiene ogni file verbatim. A . wpack è un pacchetto di 7z di mods, configurazioni, pacchetti di risorse e shader — i registri, i rapporti di crash e nativi sono saltati.

edit-export-zip = Esporta .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Attenzione (Utenti Avanzati)

edit-cleanroom-body = CleanroomMC gestisce 1.12.2 su Java moderno (21+). NON lo usi a meno che tu non capisca come funziona — è incline a crash e solo un sottoinsieme limitato di mod Forge lo supporta.

edit-future = Rinomina, commutazione del caricatore e per istanza java sovrascrive terra in una pietra miliare successiva; utilizzare il pannello contestuale per gruppi e copie.

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } non ancora installato — consigliato per il tuo profilo di accessibilità. Dipendenze richieste (ad esempio Fabric API) installate automaticamente.

edit-assist-install = Installa Moduli Di Accessibilità Consigliati

edit-assist-installing = Installazione Di…

edit-assist-installed = Modalità di accessibilità installate.

## New instance wizard

wizard-type-releases = Versioni

wizard-type-snapshots = Ispezioni

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Esperimenti

wizard-loader-none = Nessuno

wizard-choose-icon = Scegli un'icona di istanza

wizard-change = Cambia

wizard-icon = Icona

wizard-instance-name-version = Nome dell'istanza ({ $version})

wizard-instance-name = Nome istanza

wizard-group = Gruppo

wizard-no-group = Nessun gruppo

wizard-loading-versions = Caricamento elenco versione…

wizard-retry = Riprova

wizard-type-release = Rilascio

wizard-type-snapshot = Snapshot

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Esperimento

wizard-version = Versione

wizard-released = Rilasciato

wizard-type = Tipo

wizard-latest = più recente

wizard-no-versions = Nessuna versione corrisponde a questo filtro.

wizard-search = Cerca versioni…

wizard-shown = { $count } mostrato

wizard-types = Tipi

wizard-mod-loader = Mod loader

wizard-unsupported = Questa mod loader non è ancora supportata.

wizard-no-loader = Nessun caricatore mod è selezionato.

wizard-horizon-note = Motore nativo Rust: lancia mondi vaniglia senza Java, utilizzando il asset store verificato. Impostare il percorso binario Horizon in Impostazioni > Horizon Engine prima del primo lancio.

wizard-cleanroom-title = Attenzione (Utenti Avanzati)

wizard-cleanroom-body = CleanroomMC gestisce 1.12.2 su Java moderno (21+). NON lo usi a meno che tu non capisca come funziona — è incline a crash e solo un sottoinsieme limitato di mod Forge lo supporta.

wizard-cleanroom-version = Cleanroom esegue solo Minecraft 1.12.2 - selezionare quella versione per continuare.

wizard-legacy-warning = Legacy Fabric target Minecraft { $version } e versioni più recenti dovrebbero utilizzare il tessuto regolare.

wizard-legacy-recommended = Minecraft { $version } predate moderno tessuto — Legacy Fabric è il caricatore consigliato per esso.

wizard-blind-notice = Avviso in modalità cieca: Narrator integrato di vaniglia Minecraft manca di navigazione mondiale 3D e controllo di blocco. Si consiglia vivamente di selezionare Tessuto o trapunta con accesso Minecraft.

wizard-a11y-mods = Moduli di accessibilità

wizard-a11y-installed = Installato subito dopo la creazione dell'istanza.

wizard-a11y-qfapi = Le dipendenze si risolvono attraverso QFAPI.

wizard-loader-version = Versione caricatore

wizard-loading-builds = Caricamento build…

wizard-build-placeholder = versione (vuota = ultima stabile)

wizard-build-unavailable = Lista di compilazione non disponibile — digita una versione.

wizard-latest-stable = Ultima stabile

wizard-unstable = (instabile)

wizard-help = Aiuto

wizard-help-title = Apre il progetto README

wizard-selected = Selezionato Minecraft { $version}

wizard-pick = Scegli una versione per continuare

wizard-create-title = Crea l'istanza

wizard-creating = Creazione Di…

wizard-warning-icon = Istanza creata, ma l'icona non può essere applicata: { $error}

wizard-warning-group = Istanza creata, ma il gruppo non può essere impostato: { $error}

wizard-warning-group-append = Il gruppo non può essere impostato: { $error}

wizard-warning-mod = Istanza creata, ma { $mod } non può essere installata: { $error}

wizard-warning-mod-append = { $mod } non può essere installato: { $error}

wizard-platforms-aria = Fonti dell'istanza

wizard-custom = Personalizzato

wizard-import = Importa

wizard-import-title = Importa un archivio istanza

wizard-import-filter = Archivi di istanza

wizard-import-note = Ispeziona un Prism/MultiMC o CurseForge .zip, o un .mrpack / .twpack, quindi scegli il nome dell'istanza e il gruppo.

wizard-import-url = Percorso di archivio o URL

wizard-import-inspect = Esamina

wizard-import-inspecting = Ispezione…

wizard-import-browse = Sfoglia…

wizard-import-source-required = Scegliere un archivio o incollare prima un URL.

wizard-import-preview-hint = Ispezionare un archivio per visualizzare in anteprima il formato, la versione di Minecraft e il caricatore di mod.

wizard-import-format-prism = Prisma / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Modrinto

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Tessuto

wizard-import-loader-quilt = Trapunta

wizard-import-loader-forge = Forgia

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Tessuto Legacy

wizard-import-loader-cleanroom = Pulizia

wizard-import-loader-horizon = Orizzonte

wizard-import-entries = { $count } file

wizard-import-overrides = { $count } sovrascrive

wizard-import-missing-title = Mods che necessitano di un download manuale

wizard-import-missing-hint = Nessuna chiave API di CurseForge è configurata, o l'autore blocca download di terze parti. Apri ogni progetto nel tuo browser e posiziona i jar nella cartella mod dell'istanza.

wizard-import-open-mod = Open project { $id}

wizard-import-required = obbligatorio

wizard-import-success = Importato “{ $name}”.

wizard-import-missing-status = { $count } mod(s) hanno ancora bisogno di un download manuale.

wizard-import-finish = Termina

wizard-import-install = Importa istanza

wizard-import-installing = Importazione…

wizard-coming-soon = In arrivo

wizard-soon = Presto

wizard-refresh = Aggiorna

wizard-refresh-versions-title = Ricarica l'elenco delle versioni di Minecraft

wizard-refresh-loaders-title = Ricarica le build mod loader

wizard-loader-none-label = Nessuno

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Orizzonte (Rust)

wizard-unsupported-short = non supportato

assist-minecraft-access-hint = Core: screen reader & 3D space navigation

assist-sound-physics-hint = Facoltativo: acustica spaziale e echi direzionali

assist-echosight-hint = Radar audio direzionale e sottotitoli prioritari

assist-subtitles-hint = Indicatori direzionali dei sottotitoli nel mondo

assist-visible-sound-hint = Evidenziazione del suono in-world block/entità

assist-soundsight-hint = Anello delle minacce visive e sottotitoli potenziati

## Modrinth browser

modrinth-title = Sfoglia Le Mods Di & Download

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Categorie

modrinth-sort = Ordina

modrinth-sort-relevance = Rilevanza

modrinth-sort-downloads = Più scaricati

modrinth-sort-updated = Aggiornato di recente

modrinth-sort-newest = Più Recenti

modrinth-search = Cerca Modrinth mods…

browser-search-modrinth-mod = Cerca Modrinth mods…

browser-search-modrinth-resourcepack = Cerca pacchetti di risorse Modrinth…

browser-search-modrinth-shader = Cerca ombreggiatori Modrinth…

browser-search-curseforge-mod = Cerca le mod CurseForge…

browser-search-curseforge-resourcepack = Cerca pacchetti di risorse CurseForge…

browser-search-curseforge-shader = Cerca ombreggiatori CurseForge…

modrinth-searching = Ricerca Modrinth…

modrinth-type-to-search = Digita per cercare.

modrinth-no-results = No mods for MC { $version }{ $loader } match “{ $query}”.

modrinth-installed = installato

modrinth-queued = accodato

modrinth-by = di { $author } · { $downloads } download

modrinth-by-author = di { $author}

modrinth-download-count = { $downloads } download

modrinth-unknown-author = sconosciuto

modrinth-select = Seleziona una mod per ispezionarla.

modrinth-version = Versione

modrinth-loading-versions = Caricamento versioni…

modrinth-latest = Ultimi ({ $version})

modrinth-latest-compatible = Ultime compatibili

modrinth-no-mods = Nessuna mod selezionata

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } selezionati

modrinth-clear = Pulisci

modrinth-review = Revisione e conferma…

modrinth-review-title = Fasi ogni mod in coda più le sue dipendenze richieste per la conferma

modrinth-filters = Filtri

modrinth-selected-version = Versione selezionata

modrinth-select-for-download = Seleziona per scaricare

modrinth-remove-from-queue = Rimuovi dalla coda

curseforge-key-required = La ricerca di CurseForge ha bisogno della tua chiave API personale.

curseforge-key-hint = Aggiungerlo in Impostazioni → API Keys, o installare mod manualmente: scaricare il .jar nel browser, quindi utilizzare Aggiungi nella scheda Mods.

curseforge-install = Installa

curseforge-installed = Installato { $name}.

curseforge-imported = Importato { $name } nella cartella mod.

curseforge-blocked = Download bloccato

curseforge-fallback-title = Download manuale richiesto

curseforge-fallback-desc = { $name } è bloccato per la distribuzione diretta, quindi il launcher non può scaricarlo. Aprilo nel tuo browser per scaricarlo, quindi importa il .jar scaricato.

curseforge-open-browser = Apri nel browser

curseforge-import-jar = Importa Scaricato .jar…

modrinth-category-optimization = Ottimizzazione

modrinth-category-utility = Utilità

modrinth-category-library = Libreria

modrinth-category-worldgen = Generazione mondiale

modrinth-category-accessibility = Accessibilità

modrinth-category-technology = Tecnologia

modrinth-category-adventure = Avventura

modrinth-category-decoration = Decorazione

modrinth-category-mobs = Mob

modrinth-category-equipment = Equipaggiamento

modrinth-category-food = Cibo

modrinth-category-storage = Archiviazione

modrinth-category-transportation = Trasporti

modrinth-category-game-mechanics = Meccanica di gioco

## Mod download review

review-title = Conferma il download

review-desc = Stai per scaricare le seguenti mod — solo le righe con un assegno verranno scaricate.

review-resolving = Risolvere le mod e le loro dipendenze…

review-mod = Mod

review-version = Versione

review-file = File

review-source = Fonte

review-size = Dimensione

review-required-by = richiesto da { $mods}

review-already-installed = già installato

review-selection = la tua selezione

review-advisory = Skipped: { $note}

review-empty = La coda è vuota.

review-downloading =
    Download { $count } { $count ->
        [one] file
       *[other] file
    }…

review-will-download = { $selected } di { $total } righe scaricherà

review-back = Indietro

review-confirm = Conferma & Download

review-confirm-button = Scaricamento…

review-confirm-title = Scarica ogni file controllato (SHA-1 verificato) nella cartella mod di questa istanza

review-downloaded =
    Download { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = Download fallito: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Lettura del pacchetto…

install-instance-name = Nome istanza

install-busy = Installazione Di…

install-confirm = Install Modpack

install-title-attr = Fina i download del pacchetto e sovrascrive in una nuova istanza

install-files = { $count } file

install-downloaded-title = { $downloads } scaricato, { $overrides } sovrascritti estratti

install-vanilla = Vanilla

install-latest-stable = (ultima stalla)

twpack-title = Import .twpack

twpack-reading = Lettura del pacchetto…

twpack-desc = Il pacchetto contiene mod, configurazioni, pacchetti di risorse e pacchetti shader - mai registri, report di crash o nativi. Ogni percorso dell'archivio viene convalidato prima dell'estrazione.

twpack-import-busy = Importazione…

twpack-import = Import .twpack

twpack-import-title = Convalida ogni percorso di archivio, quindi estrae in una nuova istanza

twpack-entries = { $count } voci

## Icon picker

icons-title = Icona istanza

icons-close = Chiudi

icons-close-aria = Chiudi selettore icone

icons-sources-aria = Sorgenti icone

icons-tab-prism = Prisma / Freesm

icons-tab-legacy = Classico (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Immagine personalizzata…

icons-choose-aria = Scegli un'icona di istanza

icons-custom-desc = Scegliere un PNG, JPG, SVG, WEBP o ICO dal disco. Il file viene copiato nella directory delle istanze, quindi l'istanza rimane autonoma.

icons-copying = Copia…

icons-choose-file = Scegli il file…

## Accent picker

accent-builtin = built-in

accent-preset-title = { $name } accento

accent-preset-aria = { $name } colore accento

accent-custom = Colore accento personalizzato

accent-hex = Valore esadecimale accento

accent-invalid = esadecimale non valido

accent-live = anteprima live

## 3D skin viewer

skin-3d-unavailable = Anteprima 3D non disponibile

skin-outer-toggle = Attiva/disattiva lo strato esterno del cappello/della giacca

skin-outer = Strato esterno: { $state}

## Servers

servers-title = Server & P2P

servers-new = Nuovo Server

servers-scanning = Scansione server…

servers-empty-title = Ancora nessun server locale

servers-empty-body = Creane uno con la procedura guidata — Vaniglia, Carta, Purpur, Tessuto o il PumpkinMC nativo Rust.

server-state-running = Esecuzione

server-state-starting = Avvio

server-state-stopping = Arresto

server-state-stopped = Fermato

server-connect = Connetti Minekube

server-tunnel-active = Tunnel attivo

server-waiting-endpoint = In attesa dell'endpoint…

server-offline = Offline

server-copy-share = Copia Link Di Condivisione

server-start-tunnel = Inizia ad attivare il tunnel

server-reinstall-connect = (Re)install Connect plugin

server-offline-notice = Avviso server offline: Con online-mode=false, chiunque può connettersi utilizzando qualsiasi nome utente o spoof administrator UUIDs.

server-install-authme = Installa AuthMeReloaded (Consigliato per i server offline)

server-graceful-stop = Fermata Graceful

server-start = Inizia

server-restart = Riavvia

server-open-folder = Apri Cartella

server-edit-properties = Modifica Proprietà

server-delete = Elimina

server-no-output = Ancora nessun output — avvia il server.

server-console-running = comando di console…

server-console-stopped = avviare prima il server

server-props-aria = Modifica proprietà del server

server-props-title = server.properties — { $id}

server-props-saved = Proprietà salvate: riavvia il server per applicarlo.

server-action-failed = Azione del server fallita

server-save-failed = Salvataggio fallito

server-authme-installed = AuthMeReloaded installato in plugin/.

server-connect-installed = Plugin Minekube Connect installato nei plugin/.

server-share-copied = Condividi l'indirizzo copiato — invialo ai tuoi amici!

server-share-copy-failed = Copia non riuscita: seleziona l'indirizzo manualmente.

server-delete-title = Eliminare il server?

server-delete-message = Questo rimuove la directory del server e ogni file al suo interno.

server-created = Server { $name } creato.

server-orphaned-badge = Orfano (Running)

server-kill-orphaned = Termina Processo Orfano

server-connect-status-disabled = Disabilitato

server-connect-instructions = Gli amici si uniscono su internet tramite l'indirizzo di condivisione mentre il server viene eseguito: nessun inoltro di porta. L'indirizzo assomiglia a yourname.connect.minekube.net.

server-connect-enable = Abilita Connetti

server-connect-disable = Disabilita Connetti

server-connect-install = Installa Plugin

server-connect-remove = Rimuovi Connetti

server-connect-enabled-toast = Minekube Connect abilitato: il plugin installa all'avvio successivo del server.

server-connect-disabled-toast = Minekube Connect disabilitato.

server-connect-removed = Plugin Minekube Connect rimosso.
# server control panel

servers-manage = Gestisci

server-tab-console = Console

server-tab-files = File

server-tab-properties = Proprietà

server-tab-startup = Startup

server-tab-backups = Backup

server-tab-network = Rete

server-metric-cpu = CPU

server-metric-memory = Memoria

server-metric-disk = Disco

server-metric-uptime = Uptime

server-metric-state = Stato

server-metric-disk-hint = Dimensione totale della cartella server.

server-address-label = Indirizzo Del Server

server-address-copied = Indirizzo del server copiato.

server-copy-address = Copia indirizzo server

server-props-native-hint = I server nativi mantengono la loro porta in Pumpkin.toml — qui viene applicata solo la porta server.

server-startup-preview = Comando di avvio

server-startup-memory-min = Memoria minima (MiB)

server-startup-memory-max = Memoria massima (MiB)

server-startup-port = Porta

server-startup-jvm-flags = Opzioni JVM personalizzate

server-startup-jvm-hint = Separato dallo spazio; inserito prima delle bandiere di memoria.

server-startup-java = Java runtime

server-startup-java-hint = Vuoto sceglie il miglior tempo di esecuzione auto-rilevato per la versione del server.

server-startup-eula = Accettazione automatica dell'EULA

server-startup-eula-hint = Scrive eula=true all'inizio; off mantiene l'accettazione in attesa fino a quando non modifichi eula.txt.

server-startup-running-block = Ferma il server prima di modificarne l'avvio.

server-startup-saved = Avvio salvato — applicato al prossimo avvio.

server-files-name = Nome

server-files-size = Dimensione

server-files-modified = Modificato

server-files-new-folder = Nuova Cartella

server-files-folder-name = Nome cartella

server-files-folder-created = Cartella creata.

server-files-upload = Carica File

server-files-uploaded = { $count } file caricati.

server-files-archive = Archivia Selezionato

server-files-archived = Archiviato in { $name}

server-files-delete-selected = Elimina Selezionati

server-files-delete-confirm = Eliminare { $count } voci selezionate?

server-files-deleted = { $count } elementi cancellati.

server-files-not-editable = Qui possono essere modificate solo le configurazioni di testo — usa Apri cartella per altri file.

server-files-empty = Questa cartella è vuota.

server-files-editor-title = Editor di testo

server-files-unsaved = Modifiche non salvate

server-files-discard = Scarta

server-files-saved = File salvato.

server-backups-desc = Backup zip il mondo e configurazione identità nella cartella di backup del server.

server-backups-create = Crea Backup

server-backups-created = Creato

server-backups-created-toast = Backup creato.

server-backups-empty = Ancora nessun backup.

server-backups-restore = Ripristinare il backup?

server-backups-restore-confirm = Ripristinare { $name } sui file server correnti?

server-backups-restored = Backup ripristinato — riavvia il server per applicarlo.

server-backups-delete-confirm = Eliminare { $name}?

server-network-connect-desc = Minekube Connect dà a questo server un indirizzo di condivisione pubblica. Abilitarlo nella procedura guidata di creazione.

## New server wizard

newserver-title = Nuovo Server

newserver-aria = Nuovo server

newserver-step1 = Scegliere il software del server.

newserver-checking = Controllo delle versioni disponibili…

newserver-cpu = Host CPU target: { $target } — builds native are matched to it ({ $label}).

newserver-step2 = Scegli la versione per { $software}.

newserver-fetching = Recupero versioni…

newserver-step3 = Nome, porta e memoria.

newserver-name = Nome del server

newserver-name-placeholder = Il Mio Server

newserver-port = Porta

newserver-memory = Memoria: { $min }-{ $max } MiB

newserver-max-below-min = La memoria massima è sotto il min — la bandiera è saltata.

newserver-step4 = Chi può raggiungere il server?

newserver-local = Solo Locale

newserver-local-desc = LAN e localhost — nessun tunnel.

newserver-connect = Abilita Tunnel Di Minekube Connect

newserver-connect-desc = Gli amici si uniscono su internet senza il port forwarding (connect.minekube.com).

newserver-offline = Modalità Offline (online-mode=false)

newserver-offline-desc = Permette client crackizzati / di terze parti. TwilightMC consiglia AuthMeReloaded per questi server.

newserver-offline-warning = Avviso server offline: Con online-mode=false, chiunque può connettersi utilizzando qualsiasi nome utente o UUID amministratore spoof. È possibile fare clic su Installazione AuthMeReloaded dalla scheda server in seguito.

newserver-create = Crea Server

newserver-creating = Creazione Di…

newserver-next-networking = Successivo: Networking

newserver-next = Successivo

newserver-back = Indietro

software-paper-note = Server Bukkit ad alte prestazioni

software-purpur-note = Forcella di carta, massima configurabilità

software-vanilla-note = Server ufficiale Mojang

software-fabric-note = Caricatore mod leggero

software-pumpkin-note = Server nativo multiplo

software-velocity-note = Modern proxy (no world)

software-forge-note = Caricatore di mod — auto-installatore

software-neoforge-note = Caricatore di modalità, auto-installatore

software-steel-note = Server nativo, download automatico

## BareBones gate

barebones-title = Template BareBones richiesto

barebones-aria = Template BareBones richiesto

barebones-message = PuliziaMC richiede il modello BareBones (Cleanroom) mod (Fugue, MixinBooter, ConfigAnytime, Legacy Scalare) per avviare 1.12.2 in modo sicuro.

barebones-install = Installa le mod core da Modrinth — nessuna chiave necessaria

barebones-install-note = Fugue, MixinBooter, ConfigAnytime per 1.12.2 (dimenticare)

barebones-import = Importa Scaricato .zip…

barebones-import-note = Pacco zip CurseForge (manifest.json + overrides/)

barebones-open = Apri modello BareBones su CurseForge

barebones-open-note = Scarica il zip lì, quindi importalo sopra

barebones-scalar = Scalar Legacy è CurseForge-soltanto: l'installazione di 1-clic copre gli altri tre e il cancello passa senza di esso.

barebones-close = Chiudi

barebones-launch = Avvia 1.12.2

barebones-installed =
    Installato { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = L'eredità scalare è CurseForge-only ed è stata saltata — il cancello è soddisfatto senza di essa. Importa la zip completa di BareBones se lo vuoi anche.

barebones-imported =
    Importato { $name } { $version }: { $count } { $count ->
        [one] override file
       *[other] override file
    }.

barebones-skipped =
    { $count } { $count ->
        [uno] dei file mod elencati era
       *[altri] file mod elencati erano
    } non scaricati — aggiungi una chiave API CurseForge in Impostazioni > Chiavi API per scaricarli automaticamente.

barebones-import-filter = Modpack CurseForge

barebones-import-title = Importa un modpack CurseForge zip

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Rilascia qui un .mrpack o .twpack

install-modpack-or-paste = o incolla il suo percorso / URL qui sotto

install-modpack-placeholder = C:\downloads\pack.mrpack <unk> https://modrinth.com/…

install-modpack-installing = Installazione Di…

install-modpack-install = Installa .mrpack

delete-title = Elimina istanza

delete-body = Eliminare { $name } e tutti i suoi file di gioco?

delete-move-trash = Sposta nel cestino

delete-move-trash-title = Sposta la cartella nel .twilight-cestino accanto alle istanze radice

delete-permanently = Elimina Permanentemente

delete-permanently-title = Rimuove permanentemente questa directory di istanza

prompt-rename-title = Rinomina istanza

prompt-rename-message = Scegli un nuovo nome di visualizzazione per { $name}.

prompt-rename-placeholder = Nome istanza

prompt-rename-confirm = Rinomina

dialog-export-instance = Esporta istanza

dialog-export-twpack = Esporta istanza come .twpack

dialog-export-zip = Esporta istanza come .zip

filter-zip-archive = Archivio zip

filter-twilight-pack = Pacco crepuscolare

filter-images = Immagini

filter-mods = Mods

edit-add-mods-title = Aggiungi mod

dev-warning-banner = Modalità non supportata / sviluppatore: build di sviluppatori non firmate, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 e --developer-single-player non sono supportati e potrebbero danneggiare mondi o rompere i salvi.

dev-copy-command-unredacted = Copia Comando di Lancio non redatto (contiene tokens)

dev-copied-command-unredacted = Comando di lancio non redatto copiato — mantenerlo privato.

dev-unredacted-warning = Questo comando contiene token di sessione dal vivo. Copiarlo solo per il debug locale e non condividerlo mai.

dev-provenance = Provenienza

settings-dev-horizon = Opzioni sviluppatore Horizon

settings-dev-horizon-desc = Questi flags influenzano Horizon (native Rust) lancia solo e vengono iniettati solo mentre la Modalità Sviluppatore è abilitata.

settings-dev-horizon-offline = Imposta HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)

settings-dev-horizon-single-player = Passa --developer-single-player

settings-dev-horizon-allow-unsigned = Consenti binari Orizzonte di build-from-source non firmati o locali

settings-dev-rss = Processo di lancio RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Ultime fasi di lancio

settings-dev-phase-preflight = Prevolo

settings-dev-phase-assets = Asset

settings-dev-phase-natives = Nativi

settings-dev-phase-spawn = Uovo

settings-dev-phase-total = Totale

settings-dev-ms = { $value } ms

settings-dev-no-launch = Nessun lancio ancora misurato.

settings-dev-history = Cronologia lancio sviluppatore

settings-dev-history-desc = Log di provenienza rimbalzata per i lanci fatti in Modalità sviluppatore.

settings-dev-history-clear = Cancella cronologia

settings-dev-history-clear-confirm = Eliminare tutti gli sviluppatori registrati?

settings-dev-history-cleared = Cronologia lancio sviluppatore cancellata.

settings-dev-history-empty = Nessun sviluppatore lancia registrato.

settings-dev-history-flags = Bandiere

settings-dev-config-redacted = I tasti sensibili e i token vengono redatti automaticamente.

dev-mode-tap-hint = Tocca { $remaining } più volte per sbloccare la Modalità Sviluppatore.

dev-mode-disabled = Modalità sviluppatore disabilitata.

dev-mode-active = Modalità Sviluppatore

dev-mode-badge = Sviluppatore

settings-dev-master = Abilita Modalità Sviluppatore App

settings-dev-master-desc = Master switch per la diagnostica, le bandiere di debug e la provenienza degli sviluppatori di Horizon disattivandolo nasconde immediatamente ogni strumento di sviluppatore.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Workspace v{ $version}

about-host = Host { $os } / { $arch}

about-updates-title = Aggiornamenti

about-updates-desc = Gli aggiornamenti sono sempre la tua scelta: TwilightMC non esamina mai un server in background o installa nulla senza il tuo clic.

about-updates-deferred = Nella roadmap pre-beta è presente un pulsante manuale, consapevole del canale, "Controlla gli aggiornamenti". Fino ad allora, usa la pagina delle versioni per rivedere i tag e i checksum.

about-update-channel = Aggiorna canale

about-update-check = Controlla aggiornamenti

about-update-checking = Checking GitHub Releases…

about-update-current = Versione attuale: { $version}

about-update-latest = Ultimi su { $channel }: { $tag}

about-update-newer = È disponibile una nuova versione.

about-update-current-ok = Sei aggiornato su questo canale.

about-update-open = Apri Pagina Di Rilascio

about-update-notes = Note di rilascio

about-update-error = Controllo dell'aggiornamento non riuscito: { $error}

about-update-checksums = Verifica checksums.sha256 prima di eseguire qualsiasi build scaricata.

about-channels-title = Panoramica canale

about-channel-stable = Stabile

about-channel-stable-desc = Rilasci completamente supportati; correzioni di bug atterrano solo sull'ultima Stable minor.

about-channel-star = Stella (Beta)

about-channel-star-desc = Caratteristica-congelamento completo dal ramo beta; solo correzioni di bug e terra lucida lì.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Edifici di anteprima in rapido movimento; formati e bandiere possono cambiare tra le versioni.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Costruzione rotolamento da principale, sostituito su ogni push; mai patched.

about-ecosystem-title = Ecosistema e supporto

about-link-issues = Segnala un bug

about-link-crowdin = Traduzioni di Crowdin

about-link-cas = twilight-cas su crates.io

about-link-discord = Comunità di Discord

about-support-title = Sostegno volontario

about-support-desc = TwilightMC è gratuito, senza pubblicità e senza telemetria: i cosmetici non vengono mai venduti. I contributi Ko-fi sono volontari e vanno verso i futuri costi di code-siglazione.

about-security-title = Sicurezza & licenza

about-security-desc = I binari non sono firmati. Verificare i download con checksums.sha256 e riprodurli dai flussi di lavoro pubblici di GitHub Actions prima dell'esecuzione.

about-license-desc = Licenze multi-livello: casse di utilità (compreso crepuscolo-casi) sono Apache-2.0; le casse di avvio e app sono AGPL-3.0-o successivi.

about-credits-desc = Crediti: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin e Twitter Twemoji (CC-BY 4.0); grazie a cheryy_on_top e mimoji per l'ispirazione dell'accessibilità Blind/Deaf.

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Auto-Download Java

settings-java-autodownload-desc = Scarica un JDK/JRE verificato dai fornitori ufficiali nella cartella Java Runtimes configurata. Gli importi di controllo pubblicati sono verificati prima dell'estrazione.

java-download-major = Versione di Java

java-download-action = Scarica E Installa

java-download-working = Download Java { $major}.

java-download-done = Installato Java { $major }: { $path}

java-download-error = Download fallito: { $error}

## Launcher Home

settings-crash-title = Segnalazioni di crash anonime

settings-crash-desc = Off per impostazione predefinita. Nulla è raccolto o inviato in background. Un crash apre un'anteprima del rapporto modificato e si decide se copiarlo, aprire un problema o inviarlo.

settings-crash-enabled = Abilita anteprime report crash

settings-crash-prompt = Chiedi prima di inviare un rapporto di crash

settings-crash-endpoint = Segnala endpoint

settings-crash-endpoint-hint = Endpoint HTTPS opzionale utilizzato dal pulsante Invia.

settings-crash-saved = Impostazioni del rapporto di crash salvate.

crash-title = Segnalazione crash (anonimizzata)

crash-warning = Rivedi ogni riga sotto. Nulla viene inviato a meno che non si fa clic su Invia.

crash-no-endpoint = Nessun endpoint configurato — copia invece il report o apri un problema.

crash-disable = Non chiedere più

crash-copy = Copia rapporto

crash-copied = Copiato negli appunti.

crash-issues = Apri tracker errori

crash-send = Invia report

## Developer debug protocol

crash-sending = Invio…

crash-sent = Report inviato.

crash-error = Invio fallito: { $error}

crash-close = Chiudi

header-back-home = Torna alla Home

nav-back-home-title = Torna alla home

client-oneclient-attribution = Modpack Community di Polyfrost • Recuperato tramite Modrinth

client-oneclient-attribution-polyfrost = Modpack Community di Polyfrost • Recuperato da Polyfrost CDN

client-oneclient-mc-version = Versione di Minecraft

client-oneclient-fetching = Recupero versioni di OneClient…

client-oneclient-fetching-detail = Lettura del catalogo firmato da Modrinth

client-oneclient-refresh = Aggiorna catalogo OneClient

client-oneclient-empty = Nessuna versione OneClient disponibile in questo momento.

client-oneclient-install = Installa & Avvia

client-oneclient-installing = Installazione Di…

client-oneclient-update = Aggiorna & Avvia

client-oneclient-installed = Installato { $name}

client-twilightmc-client-title = Modpack Client TwilightMC

client-twilightmc-client-desc = Ottimizzazione ufficiale vaniglia + & suite HUD

client-twilightmc-client-coming-soon = In Arrivo

## Accounts

settings-wallpaper = Sfondo

settings-wallpaper-desc = Mostra uno sfondo dietro il launcher: scegli una scena in bundle o usa la tua immagine.

settings-wallpaper-none = Nessuno sfondo

settings-wallpaper-custom = Immagine personalizzata

settings-wallpaper-choose-image = Scegli immagine

settings-wallpaper-remove = Rimuovi sfondo

settings-wallpaper-dim = Resistenza alla sovrapposizione

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Crepuscolo

settings-wallpaper-preset-ocean = Oceano

settings-wallpaper-preset-forest = Foresta

settings-emoji-pack = Pacchetto di emoji

settings-emoji-pack-desc = La grafica utilizzata per le emoji attraverso il launcher. I glifi mancanti ricadono su Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Grafica Twitter · predefinito

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Arte di Google · colore piatto

emoji-pack-fluent-3d = Fluente 3D

emoji-pack-hint-fluent-3d = Arte di Microsoft · 3D lucido

emoji-pack-fluent-color = Colore Fluente

emoji-pack-hint-fluent-color = Arte di Microsoft · colore piatto

emoji-pack-fluent-flat = Flat Fluente

emoji-pack-hint-fluent-flat = Microsoft artwork · minimal flat

emoji-pack-fluent-high-contrast = Alto Contrasto Fluente

emoji-pack-hint-fluent-high-contrast = Arte di Microsoft · contrasto audace

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Junctions: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Copie: { $count}

server-tab-overview = Panoramica

server-tab-analytics = Analisi

server-tab-filesystem = File System

server-tab-snapshots = Ispezioni

server-tab-schedules = Pianificazioni

server-tab-resources = Risorse

server-tab-settings = Impostazioni

server-tab-activity = Attività

server-overview-loader = Caricatore

server-overview-software = Software

server-overview-version = Versione

server-overview-java = Java runtime

server-overview-java-auto = Rilevato Automatico

server-overview-port = Porta

server-overview-disk-of = of { $total}

server-overview-recent = Ultima attività

server-overview-no-activity = Nessuna attività ancora registrata.

server-analytics-desc = Campioni in tempo reale durante l'esecuzione del server; la cronologia è conservata per questa sessione.

server-analytics-cpu = CPU

server-analytics-memory = Memoria (MiB)

server-analytics-disk = Disco

server-analytics-uptime = Uptime

server-analytics-samples = { $count } campioni

server-analytics-avg = media

server-analytics-peak = picco

server-analytics-session = sessione

server-analytics-empty-title = Ancora nessun campione

server-analytics-empty = Avviare il server per raccogliere CPU dal vivo, memoria, disco e campioni di uptime.

server-snapshots-desc = Immagini leggere `snapshots/` point-in-time (versione, dimensione, timestamp, nota, diff); distinte da `backups/`.

server-snapshots-create = Crea Istantanea

server-snapshots-created-toast = Istantanea creata.

server-snapshots-empty = Ancora nessuna istantanea.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Ripristinare { $name } sui file server correnti?

server-snapshots-restored = Snapshot ripristinata — riavvia il server per applicarlo.

server-snapshots-delete-confirm = Eliminare { $name}?

server-schedules-desc = Attività ricorrenti che il launcher esegue mentre il server è in esecuzione.

server-schedules-add = Aggiungi Pianificazione

server-schedules-empty = Ancora nessuna pianificazione.

server-schedules-action = Azione

server-schedules-command = Invia comando console

server-schedules-snapshot = Crea istantanea

server-schedules-restart = Riavvia il server

server-schedules-command-label = Comando di console

server-schedules-interval = Ogni (secondi)

server-schedules-interval-hint = Minimo 10 secondi.

server-schedules-enabled = Abilitato

server-schedules-run-now = Esegui Ora

server-schedules-executed = Pianificazione eseguita.

server-schedules-created = Pianificazione aggiunta.

server-schedules-deleted = Pianificazione rimossa.

server-schedules-needs-command = Inserire il comando della console da inviare.

server-schedules-never = Mai

server-schedules-on = Acceso

server-schedules-off = Off

server-schedules-toggle = Attiva/Disattiva questa pianificazione

server-schedules-delete-confirm = Eliminare la schedulazione { $action}?

server-schedules-col-action = Azione

server-schedules-col-interval = Intervallo

server-schedules-col-last = Ultima esecuzione

server-schedules-col-state = Stato

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Pianifica solo il fuoco mentre il server è in esecuzione.

server-resources-desc = Configurazione del server visivo e plugin/mod installati.

server-resources-config = Configurazione del server

server-resources-port = Porta

server-resources-max-players = Massimo giocatori

server-resources-motd = MOTD

server-resources-difficulty = Difficoltà

server-resources-gamemode = Gamemode

server-resources-online-mode = Modalità online

server-resources-online-hint = La modalità online rifiuta i client non autenticati. Disattivarla richiede AuthMeReloaded.

server-resources-saved = Configurazione salvata: riavvia il server per applicarlo.

server-resources-content = Plugin e mod

server-resources-content-empty = Nessun file .jar ancora installato.

server-resources-content-hint = Attiva/disattiva un jar per abilitarlo o disabilitarlo; importa i jar reali per aggiungere contenuti.

server-resources-import = Importa .jar

server-resources-imported = { $count } jar(s) importati.

server-resources-enabled = Abilitato

server-resources-disabled = Disabilitato

server-resources-folder = Cartella

server-settings-identity = Identità del server

server-settings-name = Nome del server

server-settings-name-hint = Rinominare muove la cartella del server — fermare prima il server.

server-settings-rename = Rinomina

server-settings-renamed = Server rinominato.

server-settings-maintenance = Manutenzione

server-settings-auto-eula = Accettazione automatica dell'EULA

server-settings-auto-eula-hint = Scrive eula=true ad ogni inizio.

server-settings-orphan-none = Nessun processo orfano.

server-settings-orphan-clean = Pulisci orfano

server-settings-danger = Zona di pericolo

server-settings-delete-hint = Rimuove la directory del server e ogni file al suo interno.

server-activity-desc = Registro di controllo delle azioni di launcher per questo server (ultime 200 voci).

server-activity-empty = Nessuna attività ancora registrata.

server-activity-col-time = Tempo

server-activity-col-event = Evento

server-activity-col-detail = Dettaglio

server-activity-refresh = Aggiorna

server-activity-started = Server avviato

server-activity-stopped = Server interrotto

server-activity-killed = Server terminato

server-activity-orphan_cleaned = Orfano pulito

server-activity-command = Comando inviato

server-activity-snapshot_created = Istantanea creata

server-activity-snapshot_restored = Istantanea ripristinata

server-activity-file_modified = File modificato

server-activity-file_uploaded = File caricato

server-activity-schedule_executed = Pianificazione eseguita

server-activity-schedule_failed = Pianificazione fallita

server-activity-renamed = Server rinominato

server-activity-eula = Impostazione EULA modificata

about-link-tangled = Specchio impigliato (sola lettura)

about-credits-emoji = Emoji artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) e Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Auto-Download Java...

java-download-vendor = Fornitore

java-download-image-type = Tipo di pacchetto

nav-home = Home

page-home-title = Home

page-home-subtitle = La tua biblioteca a colpo d'occhio

home-eyebrow = TwilightMC Launcher

home-welcome = Bentornato, { $name}

home-welcome-guest = Benvenuto su TwilightMC

home-resume-hint = La tua ultima sessione: { $name}

home-resume-empty = Scegli un'istanza per iniziare la riproduzione

home-resume-title = Avvia l'istanza riprodotta più di recente

home-resume = Riprendi L'Ultima Riproduzione

home-recent = Vai Indietro In

home-open-library = Apri libreria

home-play = Gioca

home-open = Apri

home-open-title = Apre la cartella di istanza

home-never-played = Mai giocato

home-playtime-minutes = { $count } min riprodotto

home-playtime-hours = { $count } h giocato

home-no-recent = Ancora nessuna istanza riprodotta di recente. Aggiungine una dalla libreria per iniziare.

home-discover = Scopri su Modrinth

home-discover-desc = Progetti di comunità di tendenza, recuperati su richiesta. Nessun annuncio, nessun sponsor.

home-filter-mods = Mods

home-filter-modpacks = Modpacks

home-discover-loading = Caricamento progetti…

home-discover-offline = Offline — non è stato possibile raggiungere Modrinth.

home-discover-empty = Niente di tendenza in questo momento.

home-retry = Riprova

home-install = Installa

home-installed = Installato { $name}

home-need-instance = Creare prima un'istanza, quindi installare le mod da Home.

home-view-project = Visualizza

home-system = Istantanea di sistema

home-servers-card = Server & P2P

home-servers-card-desc = Gestisci server e connessioni peer

home-cas-card = Spazio CAS salvato

home-cas-card-desc = { $size } nel link store condiviso

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Solo la modalità sviluppatore. Questi endpoint espongono lo stato locale del launcher — li collega a localhost e richiedono una chiave API prima di esporli ovunque.

settings-dev-debug-http-plain-warning = Normale HTTP: il traffico non è cifrato.

settings-dev-debug-no-auth-warning = Nessun set di chiavi API: ogni chiamante locale è fidato.

settings-dev-debug-http-enabled = Abilita endpoint di debug HTTP

settings-dev-debug-protocol-port = Porta

settings-dev-debug-http-tls = Usa TLS

settings-dev-debug-http-bind = Legato a 127.0.0.1 per impostazione predefinita.

settings-dev-debug-mcp-enabled = Abilita endpoint MCP

settings-dev-debug-mcp-port = Porta MCP

settings-dev-debug-mcp-bind = Legato a 127.0.0.1 per impostazione predefinita.

settings-dev-debug-require-key = Richiede chiave API

settings-dev-debug-no-key = Nessuna chiave generata

settings-dev-debug-generate-key = Genera chiave

settings-dev-debug-clear-key = Pulisci

settings-dev-debug-copy-key = Copia

settings-dev-debug-cert = Certificato

settings-dev-debug-cert-pending = non ancora generati

settings-dev-debug-copy-cert = Copia percorso

settings-dev-debug-scopes = Leggi gli ambiti

settings-dev-debug-copy-mcp = Copia configurazione MCP

settings-dev-debug-protocol-refresh = Aggiorna

settings-dev-debug-protocol-export = Esporta traccia

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Nessun evento di debug ancora acquisito.

settings-dev-debug-key-generated = Chiave API generata.

settings-dev-debug-copied = Copiato negli appunti.

## Packs

packs-delete-title = Rimuovi { $name}

wizard-modrinth-packs = Modrinth Modpacks

wizard-modrinth-search = Cerca modpack Modrinth…

wizard-technic-packs = Modpacchi Tecnici

wizard-technic-search = Cercare Technic modpack…

wizard-atlauncher-packs = Modpack ATLauncher

wizard-atlauncher-search = Cerca i modpack ATLauncher…

wizard-atlauncher-loading = Caricamento dei modpack ATLauncher…

wizard-atlauncher-empty = Nessun modpack ATLauncher corrisponde a questa ricerca.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Alimentazione La Bestia

wizard-ftb-import-only = I pacchetti FTB sono solo di importazione. Scarica il pacchetto con l'app FTB o da feed-the-bestia. om, quindi importa qui l'archivio. TwilightMC non utilizza una chiave API FTB.

wizard-ftb-import-action = Importa un pacchetto FTB

wizard-pack-version = Versione

wizard-pack-install = Installa

wizard-pack-installing = Installazione Di…

settings-services-pastebin = Pastebin Service

settings-services-pastebin-desc = Opzionale log / crash upload & share. Tipi, URL base e token sono persistenti; URL base vuota utilizza il servizio predefinito.

settings-pastebin-type = Incolla tipo di servizio

settings-pastebin-base-url = Url Base

settings-pastebin-token = API token

settings-pastebin-token-placeholder = opzionale

settings-services-servers = Server di servizio

settings-metadata-server = Server Metadati

settings-metadata-server-desc = URL base Meta v1 personalizzato; vuoto = catena di failover Mojang/Prism/Freesm.

settings-assets-server = Server Risorse

settings-fml-libraries-server = Server Librerie Fml Legacy

settings-fml-libraries-server-desc = URL di base delle librerie Legacy Forge/FML (Minecraft 1.5.2 e precedente); vuoto = predefinito.

settings-user-agent = User Agent

settings-use-default = Usa Predefinito

settings-services-api-keys = Chiavi API

settings-msa-client-id = Autenticazione Microsoft (Id Client Msa)

settings-msa-client-id-desc = Sovrascrittura personalizzata; vuoto = predefinito incorporato.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = token personale opzionale

settings-modrinth-token-desc = Token personale opzionale allegato tramite autorizzazione quando configurato; vuoto = chiave. Mai mostrato di nuovo dopo il salvataggio.

settings-technic-key = Technic (Technic API / Platform Key)

settings-technic-api-base = Url base API tecnica

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Servizi salvati.

wizard-curseforge-packs = Modpack CurseForge

wizard-curseforge-search = Cerca i modpack CurseForge…

wizard-curseforge-keyless = CurseForge ha bisogno di una chiave API e di un'integrazione abilitata. Configura in Impostazioni -> Servizi -> API Keys -> CurseForge.

wizard-curseforge-manual-fallback = Apri nel browser per scaricare manualmente

worlds-browse-curseforge = Sfoglia CurseForge Worlds

worlds-curseforge-title = CurseForge Worlds

worlds-curseforge-notice = CurseForge worlds ha bisogno di CurseForge abilitato + una chiave API. Se un mondo è bloccato per la distribuzione, aprilo nel tuo browser e importalo manualmente.

worlds-curseforge-install = Installa

worlds-curseforge-blocked = Bloccato per la distribuzione

worlds-curseforge-installed = CurseForge mondo installato.

settings-pastebin-type-custom = Personalizzato

platform-custom = Personalizzato

platform-import = Importa

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = Modrinto

platform-technic = Tecnico

loader-none = Nessuno

loader-neoforge = NeoForge

loader-forge = Forgia

loader-fabric = Tessuto

loader-quilt = Trapunta

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Pulizia

loader-legacy-fabric = Tessuto Legacy

loader-horizon = Orizzonte (Rust)

browse-search-worlds-curseforge = Cerca i mondi di CurseForge

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Scaricabile solo

browse-worlds-no-downloadable = Nessun mondo scaricabile corrisponde a questo filtro.

browse-worlds-searching = Ricerca CurseForge.

browse-worlds-files-loading = Caricamento file del mondo.

browse-worlds-select = Seleziona un mondo per ispezionarlo.

browse-worlds-files-empty = Nessun file elencato per questo mondo.

browse-worlds-file-version = File del mondo

browse-worlds-download-install = Scarica E Installa Mondo

browse-worlds-installing = Installazione del mondo.

browse-worlds-blocked-fallback = Questo mondo è bloccato per la distribuzione. Apri la pagina CurseForge nel tuo browser per scaricarlo manualmente.

browse-worlds-open-page = Apri la pagina CurseForge

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Bloccato per la distribuzione

download-stage-downloading = Scaricamento

download-stage-installing = Installazione

download-stage-resolving = Risoluzione

download-stage-extracting = Estrazione

edit-components-loader-version = Loader version: { $version}

edit-components-loader-latest = ultima stabile

edit-loader-title = Cambia caricatore mod

edit-loader-desc = Aggiorna i metadati di questa istanza. Gli artefatti di caricatore vengono scaricati al lancio; nessun file viene copiato ora.

edit-loader-horizon-note = Horizon è un motore Rust nativo e non può essere commutato da qui.

edit-select-loader = Mod loader

edit-loader-version = Versione del caricatore (vuota = ultima stabile)

edit-loader-save = Applica caricatore

edit-loader-saving = Applicare.

edit-loader-saved = Caricatore della mod aggiornato.

edit-vanilla-title = Nessun caricatore mod installato

edit-vanilla-desc = Le istanze Vanilla e Horizon non possono eseguire mods. Installa Fabric, Quilt, Forge, NeoForge o un altro caricatore supportato nei Componenti versione, quindi torna per aggiungere mods.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Installa un mod loader prima di scaricare le mods.

edit-show-incompatible = Mostra incompatibile

edit-sort-enabled = Abilitato

edit-sort-name = Nome

edit-sort-version = Versione

edit-sort-size = Dimensione

edit-sort-modified = Modificato

edit-mods-no-match = Nessuna mod installata corrisponde a questo filtro.

edit-mod-actions = Azioni

edit-mod-details = Mod details

edit-mod-enabled = Abilitato

edit-mod-disabled = Disabilitato

edit-mod-description-empty = I metadati di questa mod non contengono descrizioni.

edit-mod-mc-version = Minecraft

edit-mod-filename = File

edit-mod-incompatible-badge = Incompatibile

edit-mod-incompatible-version = Questa mod non è stata costruita per Minecraft { $version}.

edit-select-mod-hint = Seleziona una mod per ispezionarne i metadati e abilitarla, disabilitarla o eliminarla.

edit-view-configs = Visualizza configurazioni

edit-view-configs-title = Apre la cartella di configurazione istanza

mod-show-incompatible = Mostra incompatibile

mod-incompatible = Incompatibile

mod-incompatible-title = Versione incompatibile

mod-incompatible-confirm = Questa versione non corrisponde alla versione di Minecraft o loader dell'istanza. Installarla comunque?

mod-install-anyway = Installare comunque
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Alcune mod non possono essere scaricate automaticamente

curse-blocked-explain = Queste mod CurseForge sono bloccate per la distribuzione di terze parti o non possono essere risolte. Scaricale nel tuo browser, quindi TwilightMC installa automaticamente i jar corrispondenti in minecraft/mod.

curse-blocked-mod-name = Mod

curse-blocked-open = Apri

curse-blocked-open-all = Apri Tutto

curse-blocked-downloads-watcher = Guardare la cartella Download per i file .jar corrispondenti

curse-blocked-watching = Guardando Scaricamenti

curse-blocked-installed = Installato

curse-blocked-still-missing = Ancora mancante

curse-blocked-exact-url = Url di download esatto
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Dati di sicurezza di Modgrade

modgrade-view-page = Visualizza su Modgrade

modgrade-confirmed-malware = Malware confermato

modgrade-warning = Avviso di sicurezza

modgrade-blocked-download = Download bloccato: malware confermato su questa piattaforma

modgrade-not-checked = Non controllato

modgrade-offline = Offline: utilizzando i dati di sicurezza memorizzati nella cache

modgrade-feed-enabled = Alimentazione malware modgrade (offline, zero-telemetry)

modgrade-live-lookup-enabled = Ricerca progetto in diretta modgrade (opt-in)

modgrade-settings-section = Sicurezza Modgrade

settings-instances-source = Sorgente directory istanza

settings-instances-source-twilightmc = Directory TwilightMC

settings-instances-source-prism = Directory Prism / MultiMC

settings-instances-source-freesm = Directory Freesm

settings-instances-source-auto = Auto (preferisce Prism/Freesm)

dialog-export-mrpack = Esporta pacchetto Modrinth

filter-mrpack = Pacchetto Modrinth (.mrpack)

edit-export-mrpack = Esporta .mrpack

settings-unlocked-secrets = Segreti Sbloccati

settings-unlocked-secrets-desc = Temi segreti che hai scoperto.

settings-secret-theme = Tema segreto

easter-egg-unlocked = Tema segreto sbloccato: { $name}

badapple-title = Mela Cattiva!!

badapple-play = Gioca

badapple-pause = Pausa

badapple-reset = Reset

badapple-close = Chiudi

badapple-canvas-label = Animazione della silhouette cattiva Apple

badapple-note = Un tributo monocromatico. Nessun audio è in bundle.

theme-preset-christmas-dark = Natale Scuro

theme-preset-christmas-light = Luce Di Natale

settings-seasonal-theme = Tema Stagionale (Auto Natale in dicembre)

settings-seasonal-theme-desc = Passa automaticamente a Natale Scuro o Luce durante dicembre.

settings-seasonal-enabled = Tema stagionale abilitato.

settings-seasonal-disabled = Tema stagionale disabilitato.

settings-december-banner = È dicembre — prova Natale Scuro / Luce?

settings-december-apply = Applica tema natalizio

settings-december-dismiss = Ignora
# Version Components (Prism-style component stack)

vc-loading = Caricamento componenti.

vc-filter-placeholder = Componenti filtranti.

vc-col-name = Nome

vc-col-version = Versione

vc-col-type = Tipo

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mappature Intermediarie

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Personalizzato

vc-badge-custom = Personalizzato

vc-badge-disabled = Disabilitato

vc-toggle-enabled = Attiva/disattiva attivata

vc-saved = Componente salvato.

vc-removed = Componente rimosso.

vc-customized = Componente personalizzato in una patch locale.

vc-reverted = patch locale ripristinato.

vc-version-changed = Versione impostata su { $version}.

vc-patch-saved = Patch salvata.

vc-added = Componente aggiunto.

vc-jarmod-added = Mod di barattolo aggiunta.

vc-install-loader = Installa Caricatore...

vc-change-version = Cambia Versione...

vc-move-up = Sposta In Alto

vc-move-down = Sposta In Basso

vc-remove = Rimuovi

vc-customize = Personalizza

vc-revert = Ripristina

vc-edit-json = Modifica JSON...

vc-add-empty = Aggiungi Vuoto...

vc-add-jarmod = Aggiungi a Minecraft.jar...

vc-download-all = Scarica Tutto

vc-reload = Reload

vc-apply = Applica

vc-add = Aggiungi

vc-loader-installed = Caricatore installato.

vc-loader-note = Le mappature intermedie corrispondenti e LWJGL vengono aggiunte automaticamente quando necessario.

vc-mapping-version = Versione intermedia (vuota = partita Minecraft)

vc-mapping-version-hint = match Minecraft

vc-change-version-title = Cambia versione: { $name}

vc-version-search = Cerca versioni.

vc-version-manual = Oppure inserisci una versione manualmente.

vc-no-versions = Nessuna versione trovata.

vc-type-release = Rilascio

vc-type-snapshot = Snapshot

vc-type-old-beta = Vecchia Beta

vc-type-old-alpha = Vecchio Alpha

vc-recommended = consigliato

vc-detail-kind = Tipo

vc-detail-local-patch = patch locale

vc-detail-requires = Richiede

vc-edit-json-hint = Modificare le patch locali/<uid>.json override. L'UID non può essere modificato.

vc-empty-name = Nome componente

vc-download-all-done = Recuperato { $count } componenti.

vc-detail-provenance = Provenienza

vc-provenance-upstream = Meta A monte

vc-detail-conflicts = Conflitti

common-copied = Copiato

server-copy-failed = Impossibile copiare

server-state-crashed = Crashato

server-section-minecraft = Minecraft

server-tab-software = Software

server-tab-plugins = Plugin

server-address = Indirizzo Del Server

server-backups-open = Apri

server-snapshots-note = Nota

server-snapshots-meta = Versione / file

server-snapshots-created = Istantanea creata.

server-software-desc = Commutare, aggiornare, declassare o reinstallare software server e versione di Minecraft sul posto. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, and `eula.txt` sono conservati.

server-software-current = Corrente

server-software-label = Software server

server-software-version = Versione di Minecraft

server-software-loader-version = Versione del caricatore (opzionale)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` sono mantenuti; l'artefatto stellato viene risolto.

server-software-blocked-running = Interrompere il server prima di cambiare software.

server-software-applying = Applicare.

server-software-apply = Applica software

server-software-updated = Software server aggiornato.

server-plugins-desc = Gestisci `.jar`s in `plugins/` (Paper/Purpur/Velocity) o `mods/` (Fabric/Forge/NeoForge); enable/disable (`.jar.disabled`), upload, delete, and 1-click install from Modrinth.

server-plugins-add-local = Carica .jar

server-plugins-empty = Nessun plugin/mod installato.

server-plugins-added = Plugin aggiunto.

server-plugins-installed = Plugin installato.

server-plugins-delete-confirm = Eliminare { $name}?

server-plugins-enable = Abilita

server-plugins-disable = Disabilita

server-plugins-search-placeholder = Cerca plugin Modrinth / mods...

server-plugins-no-results = Nessun risultato.

server-plugins-install = Installa

server-stop = Ferma

security-passed = Sicuro / Passato

security-warning = Attenzione

security-confirmed-malware = Malware Confermato

security-unverified = Non Verificato / Purgato

security-not-checked = Non controllato

security-scan-safety = Scansiona Sicurezza

security-scan-plugins-safety = Scansiona Sicurezza Dei Plugin

security-scanning = Scansione.

security-scanned = Scansione di sicurezza completata.

security-scan-failed = Scansione non riuscita.

security-attribution = Dati di sicurezza di Modgrado.

security-section = Sicurezza E Scansione Malware

security-offline-note = Il feed malware.json offline utilizza zero per la telemetria mod; ricerca dal vivo solo query pubbliche Modrinth/CurseForge ID o hash di file selezionati quando attivato.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Verifica hash modrinth (version_file SHA-1)

security-block-malware = Il malware confermato non può essere scaricato.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & Memoria

inst-settings-tab-window = Finestra E Console

inst-settings-tab-env = Ambiente E Comandi

inst-settings-tab-notes = Note

inst-settings-override = Sovrascrivi Impostazioni Globali

inst-settings-reset = Ripristina i Predefiniti Globali

inst-settings-save = Salva Impostazioni

inst-settings-saved = Impostazioni istanza salvate.

inst-settings-reset-done = L'istanza sovrascrive il reset ai valori predefiniti globali.

inst-settings-loading = Caricamento impostazioni istanza...

inst-settings-save-failed = Impossibile salvare le impostazioni dell'istanza.

inst-settings-using-global = Utilizzo delle impostazioni globali del launcher.

inst-settings-java-title = Installazione Java

inst-settings-java-select = Scoperto Java Runtime

inst-settings-java-auto = Rilevamento automatico / Predefinito globale

inst-settings-java-path = Eseguibile Java Personalizzato

inst-settings-java-path-placeholder = Percorso dell' eseguibile javaw / java

inst-settings-java-browse = Sfoglia...

inst-settings-java-skip-compat = Salta controllo compatibilità Java

inst-settings-memory-title = Collezionista Di Memoria E Spazzatura

inst-settings-memory-min = Memoria Minima (Mib)

inst-settings-memory-max = Memoria Massima (Mib)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Predefinito

inst-settings-gc-auto = Automatico

inst-settings-gc-zgc = Zgc Generazionale

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = G1GC Dell'Aikar

inst-settings-gc-custom = Personalizzato

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Applicazione Argomento

inst-settings-jvm-mode-replace = Sostituisci gli args globali della JVM

inst-settings-jvm-mode-append = Aggiungi agli args globali della JVM

inst-settings-jvm-args-placeholder = es. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Finestra Di Gioco

inst-settings-window-maximized = Avvia Massimizzato / Schermo Intero

inst-settings-window-width = Larghezza Finestra (px)

inst-settings-window-height = Altezza Finestra (px)

inst-settings-console-title = Console & Account

inst-settings-console-inherit = Eredita globale

inst-settings-console-yes = Sì

inst-settings-console-no = No

inst-settings-show-console = Mostra console in esecuzione

inst-settings-auto-close-console = Chiudere automaticamente la console all'uscita dalla partita

inst-settings-account-label = Account Preferito

inst-settings-account-global = Usa account globale attivo

inst-settings-env-title = Variabili Di Ambiente

inst-settings-env-desc = Variabili di ambiente personalizzate passate al processo figlio di Minecraft.

inst-settings-env-key = Nome Della Variabile

inst-settings-env-value = Valore

inst-settings-env-add = Aggiungi Variabile

inst-settings-env-empty = Nessuna variabile d' ambiente per istanza definita.

inst-settings-commands-title = Avvia Comandi E Ganci

inst-settings-commands-warning = Nota di sicurezza: i comandi Wrapper, pre-avvio e post-uscita eseguono direttamente con i privilegi utente locali. Inserisci solo i comandi che ti fidi.

inst-settings-wrapper-cmd = Comando Wrapper

inst-settings-wrapper-placeholder = es. gamemoderun o mangohud --dlsym

inst-settings-prelaunch-cmd = Comando Di Pre-Lancio

inst-settings-prelaunch-placeholder = Esegue prima dell'avvio di Minecraft (annullamento dell'uscita non zero)

inst-settings-postexit-cmd = Comando Post-exit

inst-settings-postexit-placeholder = Corre dopo le uscite di Minecraft

inst-settings-commands-vars-hint = Variabili disponibili: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Note Istanza

inst-settings-notes-desc = Note personali, promemoria modpack, o indirizzi server per questa istanza.

inst-settings-notes-placeholder = Scrivi note per questa istanza...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Ottimizza & deduplica automaticamente dopo l'installazione

cas-auto-deduplicate-desc = Esegue la deduplicazione in background non bloccante di mods/, resourcepacks/, e shaderpacks/ nel negozio globale CAS ogni volta che il collegamento a copia zero è abilitato.

security-partly-checked = Verificato Parzialmente

security-modgrade-lookup = Ricerca Modgrade

security-modgrade-lookup-title = Esegui controllo API di Ricerca Progetto Modgrade

security-modgrade-looking-up = Ricerca in corso...

security-modgrade-lookup-done = Ricerca Modgrade completa ({ $count } elemento(i) controllato).

security-modgrade-lookup-failed = Ricerca modgrade non riuscita.

security-modgrade-view-page = Visualizza su Modgrade
