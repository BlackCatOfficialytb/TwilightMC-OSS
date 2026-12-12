# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Anulează

common-save = Salvează

common-close = Inchide

common-open = Deschideți

common-reset = Reset

common-restore = Restaurează

common-delete = Ștergere

common-clear = Curăță

common-copy = Copiază

common-rename = Redenumire

common-back = Înapoi

common-next = Următoarea

common-add = Adăugare

common-retry = Reîncercați

common-refresh = Împrospătează

common-loading = Se încarcă…

common-unknown = necunoscut

common-none = niciunul

common-on = pe

common-off = dezactivat

common-active = Activ

common-default = implicit

common-custom = personalizat

common-ok = Ok

backend-unavailable = Tauri backend indisponibil în această previzualizare.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Alertă

alert-cancel = Anulează

alert-ok = Ok

toast-dismiss = Click pentru a respinge

toast-region-label = Notificări

toast-logs-copied = Jurnale copiate în clipboard.

toast-copy-failed = Copiere esuata: { $error}

toast-launch-failed = Lansare eșuată: { $error}

toast-renamed = Redenumit în { $name}.

toast-rename-failed = Redenumire eșuată: { $error}

toast-exported-twpack = Exportat { $name } ca .twpack.

toast-export-failed = Exportul a eșuat: { $error}

toast-shortcut-created = Scurtătură creată: { $path}

toast-shortcut-failed = Scurtătură eșuată: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Instanțe

nav-servers = Servere & P2P

nav-downloads = Descărcări

nav-settings = Setări

nav-accounts = Conturi

nav-add-instance = Adaugă Instanță

nav-manage-accounts = Gestionare conturi

nav-manage-signin = gestionează și conectează-te

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Restrânge bara laterală

nav-back-instances-title = Înapoi la biblioteca instanței

mode-launcher = Lansator

mode-client = Client

status-ready = Gata

status-launching = Rulând { $name }…

status-launching-server = Rulând { $name } → { $server }…

status-launching-world = Rulând { $name } → world "{ $world }"…

status-launch-failed = Lansare eșuată

status-modpack-installed = Modpack instalat.

status-instance-trash = Instanța s-a mutat la gunoi.

status-instance-deleted = Instanță ștearsă.

status-moved-group = Moved { $name } to { $group}.

status-ungrouped = { $name } nu este grupat.

status-copied = Copiat { $name}.

status-copy-failed = Copiere esuata: { $error}

status-renamed = Renamed { $name } to { $newName}.

status-exported = Exportat în { $path}.

status-packing = Ambalare cu 7z…

status-shortcut-created = Scurtătură creată: { $path}

status-instance-created = Instanța { $name } a creat.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Selector de fișiere indisponibil în acest construcție.

status-java-saved = Setări Java salvate.

status-folders-updated = Dosare actualizate.

status-staging-cleaned = Scenariu curățat.

page-instances-title = Instanțe

page-instances-subtitle = Biblioteca ta - deschide asistentul sau aruncă un pachet.

page-servers-title = Servere & P2P

page-servers-subtitle = Creează și rulează servere locale cu tunelul Minekube Connect tunel.

page-downloads-title = Descărcări

page-downloads-subtitle = Descărcaţi direct aterizează într-o etapă ulterioară.

header-back-instances = Înapoi la instanțe

action-add-instance = Adaugă Instanță

action-instance-folder = Dosar Instanță

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Setări

filter-instances = Filtrează instanțele…

console-title = Sertar consolă (jurnale în timp real)

console-running = rulează

console-clear = Curăță

console-copy = Copiază

console-kill = Oprește

console-hide = Ascunde

console-collapse = Restrânge consola

console-expand = Extinde consola

console-collapse-short = Restrânge

console-kill-title = Omoară procesul de joc

console-empty = Ieșirea jocului apare aici după ce ai lansat.

console-kill-requested = Oprire solicitată

console-exit-code = Lansatorul a descoperit că procesul s-a terminat, cu codul de ieşire { $code }, sau 0x{ $hex}.

## Instance grid and card

grid-aria = Instanțe

grid-no-match = Nicio instanţă nu se potriveşte cu "{ $query}".

grid-empty-title = Nu există încă instanțe

grid-empty-body = Creați unul din lista de versiuni sau plasați un .mrpack / .twpack în asistent.

grid-add = Adaugă Instanță

instance-never-played = Nu s-a jucat niciodată

instance-menu = Meniu

instance-play = Redare

instance-edit = Editează Instanța

instance-open-folder = Deschide Dosar

instance-view-logs = Vezi jurnalele

instance-delete = Ștergere

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, jucat ultima dată pe { $date }, jucat în total pentru { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] Modds
    } instalat

instance-name = Nume instanță

## Instance context panel

ctx-aria = Detalii instanță selectate

ctx-close-title = Închide panoul (Esc)

ctx-close-aria = Șterge selecția și închide panoul de instanțe

ctx-change-icon-title = Modifică pictograma instanței

ctx-change-icon-aria = Modifică pictograma pentru această instanță

ctx-rename-title = Redenumește instanța

ctx-rename-aria = Redenumește instanța

ctx-group = Grup

ctx-launch-title = Lansare { $name}

ctx-launch-running = Un joc rulează deja

ctx-kill-title = Opriți jocul care rulează

ctx-change-group-title = Mută această instanță într-un alt grup

ctx-group-none = Niciun grup

ctx-new-group = Grup nou…

ctx-add-group = Adăugare

ctx-folder-title = Deschide dosarul instanței

ctx-folder-unknown = Stocare necunoscută

ctx-export-zip-title = Exportă această instanță ca .zip

ctx-export-twpack-title = Exportă această instanță ca un .twpack comprimat (7z)

ctx-copy-title = Clonează această instanță

ctx-shortcut-title = Creează o scurtătură pe desktop care lansează această instanță

action-launch = Lansare

action-kill = Oprește

action-edit = Editare

action-change-group = Schimbă grupul

action-folder = Dosar

action-export = Exportă

action-export-twpack = Export .twpack

action-copy = Copiază

action-delete = Ștergere

action-shortcut = Creează scurtătură

action-rename = Redenumire

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } oră
       *[other] { $hours } ore
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } minut
       *[other] { $minutes } minute
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } al doilea
       *[other] { $seconds } secunde
    }

## Client mode

client-no-account = Niciun cont selectat

client-no-account-body = Alegeți sau creați un cont pentru a vedea personajul dvs. aici.

client-open-accounts = Deschide managerul de cont

client-skin-title = Schimbă pielea PNG

client-cape-title = Schimbă capul PNG

client-reset-title = Înapoi la aspectul implicit

client-skin = Tema…

client-cape = Capul…

client-reset = Reset

client-quick-launch = Lansare rapidă

client-no-instances = Nu există încă instanțe

client-console-title = Deschide sertarul de console

client-console = Consolă

client-launch = JAMA LAUNCHE

client-game-running = JOC RUNNING…

client-no-instance = nicio instanță selectată

client-my-servers = Serverele mele

client-servers-note = doar tu decizi ce trăiește aici

client-join = Alătură-te

client-join-title = Alăturaţi-vă { $address } cu { $instance}

client-remove-pin = Șterge de pe serverele mele

client-no-pins = Nici un server fixat încă - adaugă unul mai jos.

client-pin-name = Nume

client-pin-address = host.or.ip[:port]

client-pin = Fixează

client-pin-invalid = Adresa trebuie să fie un nume de gazdă (opţional host:port).

accounts-overview = Prezentare generală

accounts-add = Adaugă cont

accounts-saved = Conturi salvate

accounts-sections-aria = Secţiuni Conturi

accounts-overview-title = Prezentare generală cont

accounts-overview-desc = Caracterul pornește cu stratul exterior de pălărie/jachetă inclus.

accounts-preview-title = Previzualizare { $name}

accounts-active-badge = ACTIV

accounts-uuid = Profil UUID

accounts-skin-source = Sursa pielii

accounts-cape = Capelă

accounts-renewable = Token renobil

accounts-skin-default = implicit (Steve/Alex)

accounts-skin-custom = piele personalizată

accounts-cape-custom = capsă personalizată

accounts-none = niciunul

accounts-token-yes = da — reîmprospătare silențioasă disponibilă

accounts-token-no = nu

accounts-empty-title = Nici un cont încă

accounts-empty-body = Adăugați un profil offline, conectați-vă cu Ely.by sau Microsoft, sau orientați către orice server Ygdrasil personalizat - totul trăiește în secțiunea Adăugare cont.

accounts-add-one = Adaugă un cont

accounts-add-title = Adăugare cont

accounts-add-desc = Profiluri offline, Ely.by (cod de consolă), Microsoft și servere Ygdrasil personalizate.

accounts-saved-title = Conturi salvate

accounts-saved-desc = Setați profilul activ, reînnoiți tokenurile silențios, editați skin-urile - sau eliminați conturile.

account-type-offline = Offline

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Piele & capace

account-refresh-title = Reînnoire silențioasă a token-ului acestui cont

account-refreshing = Reîmprospătare…

account-refresh = Reîmprospătare jeton

account-set-active = Setare activă

account-remove = Elimină

accounts-remove-confirm-title = Eliminați { $name}?

accounts-remove-confirm = Acest cont și datele sale de piele salvate vor fi eliminate din lansator. Îl puteți adăuga din nou mai târziu.

accounts-removed = Cont eliminat

account-no-accounts = Nici un cont încă - adaugă unul mai sus.

account-skin-label = Piele:

account-cape-label = Capele:

account-editor-save = Salvează

account-editor-clear = Curăță

choose-skin = Alegeţi un skin PNG

choose-cape = Alege un capac PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Offline

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Personalizat

signin-offline-placeholder = Nume utilizator offline (3-16 litere, cifre, _)

signin-offline-uuid = Previzualizare JVM UUID v3:

signin-offline-note = Fără parolă, fără validare — jocul rulează ca acest nume de utilizator cu un UUID offline deterministic.

signin-add = Adăugare

signin-ms = Conectează-te cu Microsoft

signin-ms-note = Codul dispozitivului deschide autentificarea la microsoft.com/link — nicio parolă nu intră niciodată în lansator.

signin-requesting = Se solicită codul…

signin-enter-code = Introdu acest cod la

signin-device-code = Codul dispozitivului

signin-copied = Copiat

signin-copy-code = Copiază codul

signin-restart = Repornire

signin-waiting = Se așteaptă ca tu să te conectezi la…

signin-signed-in = Conectat - cont salvat.

signin-ely-done = Conectat - contul Ely.by este salvat și activ.

signin-another = Conectați-vă la un alt cont

signin-ely-title = Conectați-vă cu Ely.by

signin-ely-browser = Conectați-vă cu browser-ul (recomandat)

signin-ely-waiting = Se așteaptă browserul…

signin-ely-browser-note = Deschide cont.ely.by în browser și returnează automat — nicio parolă nu intră vreodată în lansator.

signin-ely-device = Folosește în schimb codul dispozitivului

signin-ely-open = Deschide pagina

signin-ely-classic = Autentificare clasică (revenire) — nume de utilizator și parolă

signin-ely-classic-note = Piesa dvs., capul și UUID vin direct din Ely.by. Lansați injectează agentul SHA-256 verificat authlib-injector destinat autorserver.ely.by — nu există URL pentru a configura.

signin-username-email = Ely.by nume utilizator sau e-mail

signin-password = Parolă

signin-signing-in = Se conectează…

signin-sign-in = Autentificare

signin-custom-url = URL-ul serverului (authlib-injector)

signin-custom-username = Nume utilizator (3-16 litere, cifre, _)

signin-skin-png = Skin PNG:

signin-cape-png = Capul PNG:

signin-add-custom = Adăugați un cont personalizat

signin-custom-note = Lansatorul preia automat agentul SHA-256 verificat authlib-injector în <shared>/libraries/ la următoarea lansare a acestui cont.

## Settings

settings-sections-aria = Secţiuni setări

settings-back-title = Înapoi la biblioteca instanței

settings-appearance = Aspectul

settings-java = Java & Memorie

settings-horizon = Motoare Horizon

settings-storage = Dosare

settings-api = Servicii

settings-accessibility = Accesibilitate

settings-about = Despre & Actualizări

settings-accounts-title = Deschideți pagina de conturi dedicată

settings-appearance-title = Aspectul

settings-appearance-desc = Modul Temă și accentul care recoltează întregul lansator.

settings-theme = Tema

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Teren întunecat

settings-light-ground = Teren deschis

settings-accent = Culoare accent

settings-icon-pack = Pachet de pictograme

settings-icon-pack-desc = Setul de glicemie folosit de-a lungul lansatorului. Fluent (Auto) urmează tema.

pack-hint-fluent-auto = Freesm Fluent · urmează tema

pack-hint-fluent = Freesm Fluent · cerneală ușoară

pack-hint-fluent_dark = Freesm Fluent · cerneală albă

pack-hint-breeze_dark = Prism · KDE Breeze întunecat

pack-hint-breeze_light = Prism · KDE Breeze light

pack-hint-pe_colored = Prism · EP de culoare completă

pack-hint-twemoji = Emoji glyphs · aspectul clasic

theme-preset-twilight-dark = Amestecare întunecată

theme-preset-twilight-light = Lumină de răsucire

theme-preset-catppuccin-latte = Catppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox Întunecat

theme-preset-gruvbox-light = Lumină Gruvbox

theme-preset-high-contrast = Contrast ridicat

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Lumină fluentă

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Rupeți întunecat

icon-pack-breeze_light = Vânătoare luminoasă

icon-pack-pe_colored = EP Prism colorat

icon-pack-twemoji = Twemoji

settings-custom-theme = Creează o temă personalizată

settings-custom-theme-desc = Construiește-ți propria paletă; trăiește în acest browser și se alătură grilei de mai sus.

settings-theme-name = Numele temei

settings-ground-type = Tipul solului

settings-dark = Întunecat

settings-light = Lumină

settings-token-bg1 = Pânză

settings-token-bg2 = Suprafață

settings-token-bg3 = Subtil

settings-token-border1 = Border

settings-token-fg1 = Text

settings-token-fg2 = Text amuțit

settings-token-accent1 = Accent

settings-token-accent2 = Accentuarea stelei

settings-token-color-label = { $label } culoare

settings-token-hex-label = { $label } hex

settings-clone-theme = Clonează tema activă

settings-save-theme = Salvează tema

settings-import-export = Import / export

settings-theme-json = Lipiţi aici o temă exportată JSON

settings-export-draft = Schiță export

settings-import-json = Importă din JSON

settings-clone-title = Copiază culorile temei active în constructor

settings-export-title = Scrie ciorna constructorului in camp

settings-import-title = Salvează JSON în câmp ca temă personalizată și aplicați-l

settings-custom-loaded = S-a încărcat token-urile active ale lor - setează și salvează.

settings-theme-saved = Salvat “{ $name}”.

settings-theme-deleted = Temă ștearsă.

settings-theme-exported = Tema JSON scrisă mai jos - copiați-o pentru a partaja.

settings-theme-expected = Se aștepta un obiect tematic.

settings-theme-imported = Importat “{ $name}”.

settings-theme-import-failed = Importul a eșuat: { $error}

settings-delete-theme = Ştergeţi { $name}

settings-language = Limba

settings-language-desc = Alegeți limba lansatorului. Se aplică modificările imediat.

language-en-US = Engleză (SUA)

language-vi-VN = Vizualizări Tiêng · t (În progres)

settings-language-translations-title = Ajută la traducerea TwilightMC

settings-language-fluent-desc = Toate șirurile sunt fișiere Project Fluent .ftl în locale/<lang>/main.ftl. Traducerile sunt orientate către comunitate pe Crowdin - limbile lipsă ajung înapoi în engleză.

settings-crowdin = Tradu pe Crowdin

settings-java-title = Java & Memorie

settings-java-desc = Care JVM rulează jocul și cât de multă memorie primește.

settings-java-runtime = Cursa Java

settings-java-auto = Auto-descoperire (recomandat)

settings-java-option = Java { $major } – { $home}

settings-java-custom-option = Personalizat — { $path}

settings-java-probing = Prosting rădăcinile sistemului…

settings-java-none = Niciun timp de execuție detectat.

settings-java-rescan = Rescan JREs

settings-java-browse = Caută / Adaugă Java Personalizată…

settings-java-checking = Verificare…

settings-java-apply = Aplică

settings-java-active = Timp de execuție activ:

settings-java-auto-lower = autodescoperire

settings-java-not-applied = (selecția nu se aplică încă)

settings-java-added = S-a adăugat Java { $major } ({ $version})

settings-java-applied = Aplicat. Lansările vor folosi această rulare.

settings-java-reverted = Revenire la autodescoperire.

settings-java-active-badge = activ

settings-memory-title = Repartizarea memoriei

settings-memory-hint = 0 = lansator implicit. Recomandat: 2048–4096.

settings-save-java = Salvează setările Java

settings-gc-preset = Presetare colector de gunoi

settings-gc-default = Implicit (JVM implicit)

settings-gc-auto = Automat (inteligent)

settings-gc-zgc = ZGC de generaţie

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = G1GC al lui Aikar

settings-gc-custom = Personalizat

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Previzualizare steaguri JVM live

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Selectează un executabil Java

filter-java = Java

settings-horizon-title = Motoare Horizon

settings-horizon-desc = Motorul nativ Rust Cazurile create cu Horizon loader conduc lumi de vanilie fără MV; lansatorul descarcă și verifică activele Mojang în magazinul partajat înainte de fiecare lansare. Fișierul binar nu este împachetat niciodată - lansatorul de la propria ta construcție.

settings-horizon-store = horizare-resurse/ + active/obiecte/…

settings-horizon-binary = Orizont binar

settings-horizon-placeholder = C:\Horizon\horizon.exe (gol = nu este configurat)

settings-horizon-browse = Răsfoiește…

settings-horizon-save = Salvează

settings-horizon-configured = Configurat

settings-horizon-not-configured = Nu este configurat

settings-horizon-missing = (fișierul nu a fost găsit)

settings-horizon-saved = Salvat. Instanțele Horizon se vor lansa cu acest binar.

settings-horizon-cleared = Cleared. Instanțele Horizon nu pot lansa până când nu se setează un binar.

settings-horizon-contract = Contractul de lansare:

settings-horizon-contract-note = Fluxurile de ieșire Horizon în sertarul de consolă; oprirea motorului folosește același proces-arbore ca și instanțele Java.

settings-horizon-contract-line = orizont-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Detectează instalat

settings-horizon-detected = Versiuni detectate

settings-horizon-none-detected = Nici o versiune locală găsită.

settings-horizon-use = Utilizare

settings-horizon-releases = Partajări disponibile

settings-horizon-latest = Ultimul stabil

settings-horizon-install = Instalare versiune

settings-horizon-installed = Instalat { $tag }. Acum este activ Horizon binar.

settings-horizon-no-platform = Nu există nicio versiune publicată pentru această platformă.

dev-mode-unlocked = Mod dezvoltator deblocat.

settings-dev-title = Dezvoltator

settings-dev-desc = Instrumente avansate de diagnosticare și depanare pentru dezvoltatorii de lansatoare și moduri. Modificările aici afectează fiecare lansare JVM.

settings-dev-hint = Versiune TwilightMC

settings-dev-mode = Mod dezvoltator

settings-dev-mode-desc = Dezvăluie uneltele de dezvoltator şi permite scurtătura inspectorului WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modificare & Depanare

settings-dev-jdwp = Depanare JDWP (lansări JVM)

settings-dev-jdwp-port = Portul JDWP

settings-dev-mixin = Export depanare mixină + jurnalizare verbose

settings-dev-filesystem = Diagnosticare fişiere & CAS

settings-dev-symlinks = Linkuri de simbol neprivilegiate

settings-dev-symlinks-na = Nu se aplică pe această platformă

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Strategia de legătură

settings-dev-refresh = Reîmprospătare diagnostice

settings-dev-storage = Stocare și amplasare

settings-dev-inspect-config = Inspectează twilight_config.json

settings-dev-config-title = Configurare lansator crud

settings-dev-close = Inchide

dev-actions-title = Acțiuni dezvoltator

dev-copy-command = Copiază comanda de lansare brută

dev-copy-id = Copiază ID-ul instanței / Slug

dev-copy-path = Copiază calea de stocare

dev-copied-command = Comanda lansare brută a fost copiată.

dev-copied-id = ID instanță copiat.

dev-copied-path = Calea de stocare copiată.

settings-choose-horizon = Selectați motorul Horizon binar

filter-executable = Executabil

settings-folders-title = Dosare

settings-folders-desc = Acolo unde instanțele, bibliotecile, modurile și descărcările sunt live. Intrările goale mențin setările implicite în dosarul de date al aplicației.

cas-title = Global CAS & Zero-Copy Links

cas-desc = Un stoc partajat destinat conținutului (uv-style) deduplică borcanele de modă în instanțe în timp ce lansarea continuă să funcționeze - modă link de la CAS în loc să se duplice.

cas-enable = Utilizaţi CAS hardlinkuri/silinkuri/joncţiuni

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = Dimensiune CAS: { $size}

cas-refresh = Împrospătează

cas-optimize = Optimizare & Deduplicare instanțe

cas-done-deduplicate = Fișier(e) optimizate { $files } — revendicate { $size}.

cas-gc = Cache neutilizat curat (GC)

cas-done-gc = S-a eliminat { $count } neutilizat CAS blob(uri) ({ $size } recuperat).

settings-app-data = Dosarul de date al aplicației

settings-open-app-data = Deschide folderul de date al aplicației în exploratorul de fișiere

settings-folder-default = (implicit)

settings-folder-custom = (personalizat)

settings-folder-reset-title = Înapoi la subdirectorul implicit al aplicației

settings-folder-pick = Alege un director

settings-folder-open = Deschide acest dosar în exploratorul de fișiere

settings-staging = Staging: { $path}

settings-purge = Curăță stadializarea

settings-purge-title = Îndrăzneşte zona de escală

settings-purge-running = Indisponibil în timp ce se execută un joc

settings-folder-instances = Instanțe

settings-folder-instances-hint = Librărie de instanță; adoptă un magazin existent de Prism sau FreesmLauncher când este prezent

settings-folder-shared = Biblioteci și active partajate

settings-folder-shared-hint = Biblioteca de artefact lansează desenul de la

settings-folder-versions = Versiuni

settings-folder-versions-hint = Metadate si borcane versiuni

settings-folder-mods = Moduri

settings-folder-mods-hint = Dosar mods / cache central

settings-folder-icons = Iconițe

settings-folder-icons-hint = Pictograme personalizate de instanță

settings-folder-java = Curse Java

settings-folder-java-hint = Descărcare automată Java

settings-folder-skins = Skinuri

settings-folder-skins-hint = Skin-uri locale și magazin de capse gratuite

settings-folder-downloads = Descărcări

settings-folder-downloads-hint = Descărcări & stagii temporare

settings-folder-servers = Servere

settings-folder-servers-hint = Rădăcină manager server (un folder per server)

settings-api-title = Servicii

settings-api-desc = Chei opționale pentru API-uri terțe. Lansatorul funcționează complet fără ele - fiecare flux implicit este keiless.

settings-cf-key = Cheie API CurseForge

settings-cf-configured = (configurat)

settings-cf-not-set = (nu este setat)

settings-cf-desc = Opţional: obţine propria cheie de la CurseForge pentru Studio-uri sau obţine una prin Freesm Launcher, dacă preferi. Folosit de browser-ul de mod CurseForge în aplicație și pentru a descărca automat moduri din pachetele importate de CurseForge; salvate local și niciodată grupate.

settings-cf-enabled = Activează integrarea CurseForge

settings-cf-enabled-hint = Oprește orice apel API CurseForge. Import nesemnificativ și descărcări Modrinth continuă să funcționeze.

settings-cf-get-key = Obțineți cheia API CurseForge la console.curseforge.com

settings-cf-placeholder-saved = • • • • • • • (salvați - lipiți o nouă cheie de înlocuit)

settings-cf-placeholder = Lipiți cheia API CurseForge

settings-cf-save-title = Salvează tasta API CurseForge (golește tasta gol)

settings-cf-saved = Salvat. Pachetele CurseForge importate vor rezolva descărcările de mod-uri.

settings-cf-cleared = Cleared. Fluxul zero cheie (Modrinth core mods + import manual) rămâne activ.

settings-a11y-title = Accesibilitate

settings-a11y-desc = Profiluri asistente care adaptează sugestiile, instalarea și pre-lansarea pentru utilizatorii de cititor de ecran și legende.

settings-blind-title = Mod orb

settings-blind-desc = Cititor de ecran și navigare audio. Sugestie acces la Minecraft și mod-uri spațial-audio pe țesătură; Fabric este recomandat cu insistență pe Vanilla sau Horizon.

settings-blind-aria = Mod oarb (cititor de ecran și navigare audio): sugerează accesul Minecraft la țesătură și recomandă țesătura față de Vanilla sau Horizon

settings-blind-toggle = Activează/dezactivează modul orb

settings-deaf-title = Modul Sursă

settings-deaf-desc = Legitimații închise și indicii de sunet vizual. Enforțează showSubtitles:true în options.txt înainte de fiecare lansare și sugerează mod-uri Tesatura cu sunet vizual.

settings-deaf-aria = Mod eaf (subtitrări închise și indicii de sunet vizuale): forțează showSubtitrările să fie adevărate în opțiuni.txt înainte de lansare și sugerează mod-uri din țesături cu sunet vizual

settings-deaf-toggle = Activează/dezactivează modul Deaf

settings-a11y-status = Modul orb este { $blind }. Modul Deaf este { $deaf}.

settings-about-title = Despre & Actualizări

settings-about-desc = Informații despre proiect și link-uri pentru proiecte.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = GitHub repository

settings-releases = Lansări (construcții stabile)

settings-report = Raportează o problemă

settings-kofi = Suport pe Ko-fi

settings-about-footer = Un lansator open-source de Minecraft. Vanilla, Fabric și Quilt astăzi. Mai mulți încărcători aterizează în etape ulterioare.

## Edit instance

edit-sections-aria = Secțiuni de instanță

edit-back = Înapoi la Acasă

edit-components = Componente Versiune

edit-mods = Moduri

edit-screenshots = Capturi ecran

edit-logs = Jurnale

edit-settings = Setări

edit-components-title = Componente Versiune

edit-components-desc = Versiunea cu care se lansează această instanță.

edit-components-mc = Minecraft { $version}

edit-components-loader = Loader: { $loader}

edit-components-last = Ultima redare: { $date}

edit-components-never = niciodată

edit-components-future = Comutarea componentei versiunii (sus/downgrade cu progresie) aterizează într-o etapă ulterioară.

edit-mods-desc = Fiecare .jar din folder-ul acestei instanţe, comutând rename-l la locul ei.

edit-mods-installed = Instalat ({ $count})

edit-filter-mods = Filtrează modurile instalate…

edit-get-more-mods-title = Răsfoiți și instalați mod-uri direct din Modrinth

edit-get-more-mods = Obține mai multe Moduri

edit-enable = Activare

edit-disable = Dezactivează

edit-delete-mod = Ştergeţi { $name}

edit-mods-loading = Se încarcă modurile…

edit-mods-empty = Niciun mod instalat - utilizați Adăugați Mod pentru a alege fișiere .jar sau Obțineți mai multe Moduri.

edit-add-mod = Add Mod

edit-open-mods = Deschide directorul Moduri

edit-open-mods-title = Deschide dosarul instanței modds

edit-worlds = Lumi

edit-worlds-title = Lumi

edit-worlds-desc = Lumile singleplayer în minecraft/saves. Copiile de rezervă sunt arhive zip în directorul de salvări.

worlds-installed = Lumi ({ $count})

worlds-launch = Redare

worlds-launch-title = Lansează jocul direct în { $name}

worlds-backup = Backup

worlds-backup-title = Zips { $name } în folderul backup-uri

worlds-backup-done = S-a făcut o copie de rezervă { $name } → { $path}

worlds-loading = Se încarcă lumile…

worlds-empty = Nicio lume încă - creați una în joc și apare aici.

worlds-backups = Copii de rezervă ({ $count})

worlds-backups-empty = Încă nu există copii de rezervă — utilizează Backup pentru a arhiva o lume.

worlds-open-backups = Deschide directorul de backup

worlds-open-backups-title = Deschide directorul de backup al instanței

worlds-restore-title = Restabilește lumea înăuntrul { $name } înapoi în folderul Salvări

worlds-restore-confirm-title = Restaurați această copie de rezervă?

worlds-restore-confirm = Restaurând lumea înăuntrul { $name } înlocuiește dosarul actual al lumii cu același nume. Jocul nu ar trebui să funcționeze.

worlds-restore-done = Restaurat lumea din { $name}.

edit-resourcepacks = Pachete de resurse

edit-resourcepacks-title = Pachete de resurse

edit-resourcepacks-desc = Pachează arhive în minecraft/resourcepacks, cele mai noi primii.

edit-shaderpacks = Pachete Shader

edit-shaderpacks-title = Pachete Shader

edit-shaderpacks-desc = Arhive Shader în minecraft/shaderpacks, cele mai noi primii.

packs-installed = Instalat ({ $count})

packs-loading = Se încarcă pachetele…

packs-empty = Nici un pachet încă - descarcă unul din Modrinth sau importă un .zip.

packs-browse-packs = Cauta Pachete de Resurse pe Modrinth

packs-browse-shaders = Navigare pachete Shader pe Modrinth

packs-browse-title = Modrinth cautare pentru pachete compatibile cu aceasta versiune

packs-add = Importă .zip…

packs-add-title = Alege arhiva pachetelor pentru importare

packs-open-packs = Deschide Pachete de Resurse

packs-open-packs-title = Deschide dosarul „Rescepack”

packs-open-shaders = Deschide Pachete Shader

packs-open-shaders-title = Deschide dosarul shaderpacks

packs-download = Descărcare

packs-download-title = Descarcă pachetul selectat în dosarul cu pachete

packs-downloaded = Descărcat { $name}.

packs-delete-confirm-title = Ștergeți acest pachet?

packs-delete-confirm = Elimină pentru bun din dosarul pachetelor { $name}.

packs-fonts-confirm-title = Pachetul de resurse conține fonturi

packs-fonts-confirm =
    { $name } conţine { $count } { $count ->
        [one] fişier font
       *[other] fişiere font
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 și mai nou pot executa cod dintr-un font .ttf periculos într-un pachet de resurse (Minecraft2Shell). Numai importați pachete de care aveți încredere.

packs-fonts-confirm-action = Importați oricum

packs-fonts-cancelled = Importul a fost anulat: { $name } conţine fonturi şi nu a fost copiat.

screenshots-copy-image = Copiază imaginea

screenshots-copy-path = Copiază calea

screenshots-copied-image = Imagine copiată în clipboard.

screenshots-copied-path = Calea copiată în clipboard.

screenshots-open-folder = Deschide Dosar

screenshots-copy-image-error = Captura de ecran nu este inca incarcata.

screenshots-preview-unavailable = Previzualizare indisponibilă

logs-copy-log = Copiază Log

logs-copied-log = Jurnal copiat în clipboard.

logs-empty-content = (fișier jurnal gol)

logs-select-hint = Selectați un jurnal sau un raport de defecțiuni pentru a-i vedea conținutul.

screenshots-delete-confirm-title = Ștergeți această captură de ecran?

screenshots-delete-confirm = Elimină pentru totdeauna, { $name } din directorul de capturi de ecran.

screenshots-deleted = Captură ecran ștearsă.

edit-screenshots-title = Capturi ecran

edit-screenshots-desc = Fiecare PNG in minecraft/screenshots, cel mai nou intai.

edit-screenshots-loading = Se încarcă capturile de ecran…

edit-screenshots-empty = Nicio captură de ecran încă — apasă F2 în joc pentru a captura unul.

edit-open-screenshots = Deschide directorul de capturi de ecran

edit-open-screenshots-title = Deschide directorul de capturi de ecran

edit-logs-title = Jurnale

edit-logs-desc = Jurnal fişiere în minecraft/loguri, cele mai noi primii. Live-ul de ieşire a jocului randează în consolă.

edit-logs-loading = Se încarcă jurnalele…

edit-logs-empty = Niciun fișier jurnal încă — după prima lansare apar jurnale.

edit-open-log-title = Deschide acest fișier jurnal

edit-open-console = Deschide consola

edit-open-logs = Deschide folderul de loguri

edit-open-logs-title = Deschide dosarul jurnalului

edit-open-crash-reports = Rapoarte de defecțiuni

edit-open-crash-reports-title = Deschide dosarul rapoartelor de eroare

edit-settings-title = Setări de instanță

edit-settings-desc = Aspect pe disc în această instanță.

edit-name = Nume instanță

edit-name-desc = Numele de afișare din rețea și din panoul de context; directorul rămâne pus.

edit-game-folder = Dosar joc: { $path}

edit-mods-folder = Dosar mod: { $path}

edit-icon-title = Pictogramă instanță

edit-icon-desc = Alege o iconiță de lansare grupată, o Twemoji sau o imagine personalizată.

edit-change-icon = Schimbă pictograma…

edit-export-title = Exportă

edit-export-desc = Un .zip păstrează fiecare fişier verbatim. A . wpack este un pachet 7z de moduri, configurări, resurse și shader pachete - jurnale, rapoarte de erori și native sunt sărite.

edit-export-zip = Exportă .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Avertizare (Utilizatori avansați)

edit-cleanroom-body = CleanroomMC rulează 1,12,2 pe Java modernă (21+). NU îl utilizați dacă nu înțelegeți cum funcționează - este predispus la prăbușiri și doar un subset limitat de mod-uri Forge îl suportă.

edit-future = Redenumirea, schimbarea javei pe termen lung și schimbarea javei anulează terenul într-o etapă ulterioară; utilizează panoul de context pentru grupuri și copii.

edit-assist-missing =
    { $mods } { $count ->
        [one] este
       *[other] are
    } neinstalat încă - recomandat pentru profilul dvs. de accesibilitate. Se instalează automat dependențele necesare (de exemplu, Fabric API).

edit-assist-install = Instalează Modurile de Accesibilitate Recomandate

edit-assist-installing = Se instalează…

edit-assist-installed = Moduri de accesibilitate instalate.

## New instance wizard

wizard-type-releases = Lansări

wizard-type-snapshots = Instantanee

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Experimente

wizard-loader-none = Niciunul

wizard-choose-icon = Alegeți o pictogramă de instanță

wizard-change = Schimbă

wizard-icon = Iconiță

wizard-instance-name-version = Numele instanţei ({ $version})

wizard-instance-name = Nume instanță

wizard-group = Grup

wizard-no-group = Niciun grup

wizard-loading-versions = Se încarcă lista de versiuni…

wizard-retry = Reîncercați

wizard-type-release = Eliberează

wizard-type-snapshot = Snapshot

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Experiment

wizard-version = Versiune

wizard-released = Lansat

wizard-type = Tip

wizard-latest = ultima

wizard-no-versions = Nicio versiune nu corespunde acestui filtru.

wizard-search = Căutare versiuni…

wizard-shown = { $count } indicat

wizard-types = Tipuri

wizard-mod-loader = Mod loader

wizard-unsupported = Acest încărcător de mod nu este acceptat încă.

wizard-no-loader = Niciun încărcător de mod nu este selectat.

wizard-horizon-note = Model nativ Rust : lansează lumi vanilate fără Java, folosind magazinul de active verificat. Setați calea binară Horizon în setări > Horizon Engine înainte de prima lansare.

wizard-cleanroom-title = Avertizare (Utilizatori avansați)

wizard-cleanroom-body = CleanroomMC rulează 1,12,2 pe Java modernă (21+). NU îl utilizați dacă nu înțelegeți cum funcționează - este predispus la prăbușiri și doar un subset limitat de mod-uri Forge îl suportă.

wizard-cleanroom-version = Cleanroom rulează doar Minecraft 1.12.2 - selectează acea versiune pentru a continua.

wizard-legacy-warning = Tesatura moștenita ținteste Minecraft { $version } și mai veche; versiunile mai noi ar trebui să folosească Fabricația obișnuită.

wizard-legacy-recommended = Minecraft { $version } predă ţesătura modernă - Tesatura moştenită este dispozitivul recomandat pentru ea.

wizard-blind-notice = Notificare mod orb: lui Vanilla Minecraft încorporat îi lipsește navigarea 3D în lume și blocarea inspecției. Vă recomandăm să selectați țesătura sau Quilt cu acces Minecraft.

wizard-a11y-mods = Moduri de accesibilitate

wizard-a11y-installed = Instalat imediat după ce instanța este creată.

wizard-a11y-qfapi = Dependențele se rezolvă prin QFAPI.

wizard-loader-version = Versiunea încărcătorului

wizard-loading-builds = Se încarcă compilările…

wizard-build-placeholder = versiune (goală = cea mai recentă stabilă)

wizard-build-unavailable = Lista de construcții indisponibilă - introduceți o versiune.

wizard-latest-stable = Ultimul stabil

wizard-unstable = (instabil)

wizard-help = Ajutor

wizard-help-title = Deschide proiectul README

wizard-selected = Minecraft selectat { $version}

wizard-pick = Alege o versiune pentru a continua

wizard-create-title = Creaţi instanţa

wizard-creating = Se creează…

wizard-warning-icon = Instanţă creată, dar pictograma nu a putut fi aplicată: { $error}

wizard-warning-group = Instanţă creată, dar grupul nu a putut fi stabilit: { $error}

wizard-warning-group-append = Grupul nu a putut fi stabilit: { $error}

wizard-warning-mod = Instanța creată, dar { $mod } nu a putut fi instalată: { $error}

wizard-warning-mod-append = { $mod } nu a putut fi instalat: { $error}

wizard-platforms-aria = Surse de instanță

wizard-custom = Personalizat

wizard-import = Importă

wizard-import-title = Importă o arhivă de instanță

wizard-import-filter = Arhiva instanței

wizard-import-note = Inspectează un Prism/MultiMC sau CurseForge .zip, sau un .mrpack / .twpack, apoi alege numele instanţei şi grupul.

wizard-import-url = Calea de arhivă sau URL-ul

wizard-import-inspect = Inspectează

wizard-import-inspecting = Inspectare…

wizard-import-browse = Răsfoiește…

wizard-import-source-required = Alegeți o arhivă sau lipiți mai întâi un URL.

wizard-import-preview-hint = Inspectaţi o arhivă pentru a previzualiza formatul, versiunea Minecraft şi încărcare de mod.

wizard-import-format-prism = Prism / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Modrintă

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Tesatura

wizard-import-loader-quilt = Cilindru

wizard-import-loader-forge = Forjare

wizard-import-loader-neoforge = Tumori

wizard-import-loader-legacyfabric = Țesătură moștenită

wizard-import-loader-cleanroom = Curățare

wizard-import-loader-horizon = Orizont

wizard-import-entries = { $count } fişiere

wizard-import-overrides = { $count } suprascrie

wizard-import-missing-title = Moduri care necesită descărcare manuală

wizard-import-missing-hint = Nici o cheie API CurseForge nu este configurată sau autorul blochează descărcările de la o parte la alta. Deschideți fiecare proiect în browser și plasați borcanele în folderul instanței.

wizard-import-open-mod = Proiect deschis { $id}

wizard-import-required = necesar

wizard-import-success = Importat “{ $name}”.

wizard-import-missing-status = { $count } mod(uri) necesită încă o descărcare manuală.

wizard-import-finish = Terminare

wizard-import-install = Importați instanța

wizard-import-installing = Se importă…

wizard-coming-soon = În curând

wizard-soon = Curând

wizard-refresh = Împrospătează

wizard-refresh-versions-title = Reîncarcă lista de versiuni Minecraft

wizard-refresh-loaders-title = Reîncarcă creațiile pentru mod-încărcător

wizard-loader-none-label = Niciunul

wizard-loader-neoforge = Tumori

wizard-loader-horizon = Orizont (Rust)

wizard-unsupported-short = neacceptat

assist-minecraft-access-hint = Nucleu: cititor de ecran și navigare spațială 3D

assist-sound-physics-hint = Opțional: acustică spațială și ecouri direcționale

assist-echosight-hint = Radarul sonor direcțional și subtitrările prioritare

assist-subtitles-hint = Marcaje de subtitrare direcțională în lume

assist-visible-sound-hint = Evidențiere sunet în interiorul lumii

assist-soundsight-hint = Amenințare vizuală și subtitrări îmbunătățite

## Modrinth browser

modrinth-title = Caută & Descarcă Moduri

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Categorii

modrinth-sort = Sortează

modrinth-sort-relevance = Relevanță

modrinth-sort-downloads = Cele mai descărcate

modrinth-sort-updated = Actualizat recent

modrinth-sort-newest = Cele mai noi

modrinth-search = Căutare moduri Modrinth…

browser-search-modrinth-mod = Căutare moduri Modrinth…

browser-search-modrinth-resourcepack = Căutare Modrinth resurse pachete…

browser-search-modrinth-shader = Caută umbrele modrinth…

browser-search-curseforge-mod = Căutați modurile CurseForge…

browser-search-curseforge-resourcepack = Căutare pachete de resurse CurseForge…

browser-search-curseforge-shader = Caută umbrele curseForge…

modrinth-searching = Se caută Modrinth…

modrinth-type-to-search = Tastați pentru a căuta.

modrinth-no-results = Niciun mod pentru MC { $version }{ $loader } nu se potriveşte cu “{ $query}”.

modrinth-installed = instalat

modrinth-queued = în așteptare

modrinth-by = prin { $author } · { $downloads } descărcări

modrinth-by-author = de { $author}

modrinth-download-count = { $downloads } descărcări

modrinth-unknown-author = necunoscut

modrinth-select = Selectați un mod pentru a-l inspecta.

modrinth-version = Versiune

modrinth-loading-versions = Se încarcă versiunile…

modrinth-latest = Ultimul ({ $version})

modrinth-latest-compatible = Ultimele compatibile

modrinth-no-mods = Niciun mod selectat

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] Mods
    } selectat

modrinth-clear = Curăță

modrinth-review = Revizuiește și confirmă…

modrinth-review-title = Etape pentru fiecare mod de coadă plus dependențele necesare pentru confirmare

modrinth-filters = Filtre

modrinth-selected-version = Versiunea selectată

modrinth-select-for-download = Selectați pentru descărcare

modrinth-remove-from-queue = Elimină din coadă

curseforge-key-required = Căutarea CurseForge are nevoie de cheia dvs API personală.

curseforge-key-hint = Adaugă în Setări → Chei API sau instalează manual moduri: descarcă .jar în browser-ul tău, apoi folosește Adaugă în tab-ul Moduri.

curseforge-install = Instalează

curseforge-installed = Instalat { $name}.

curseforge-imported = Importat { $name } în dosarul moduri.

curseforge-blocked = Descărcare blocată

curseforge-fallback-title = Este necesară descărcarea manuală

curseforge-fallback-desc = { $name } este blocat pentru distribuție directă, astfel încât lansatorul nu îl poate descărca. Deschideți-l în browser pentru a descărca, apoi importați .jar descărcat.

curseforge-open-browser = Deschide în browser

curseforge-import-jar = Import descărcat .jar…

modrinth-category-optimization = Optimizare

modrinth-category-utility = Utilitar

modrinth-category-library = Bibliotecă

modrinth-category-worldgen = Generație mondială

modrinth-category-accessibility = Accesibilitate

modrinth-category-technology = Tehnologie

modrinth-category-adventure = Aventură

modrinth-category-decoration = Decorațiune

modrinth-category-mobs = Mărfuri

modrinth-category-equipment = Echipament

modrinth-category-food = Mâncare

modrinth-category-storage = Depozitare

modrinth-category-transportation = Transporturi

modrinth-category-game-mechanics = Mecanica jocului

## Mod download review

review-title = Confirmați descărcarea

review-desc = Ești pe cale să descarci următoarele moduri - doar rândurile cu o verificare vor fi descărcate.

review-resolving = Se rezolvă modurile și dependențele lor…

review-mod = Mod

review-version = Versiune

review-file = Fişier

review-source = Sursa

review-size = Dimensiune

review-required-by = necesare de { $mods}

review-already-installed = deja instalat

review-selection = selecția ta

review-advisory = Sărit: { $note}

review-empty = Coada este goală.

review-downloading =
    Se descarcă { $count } { $count ->
        [one] fișier
       *[other] fișiere
    }…

review-will-download = { $selected } din { $total } rânduri vor fi descărcate

review-back = Înapoi

review-confirm = Confirmați și descărcați

review-confirm-button = Se descarcă…

review-confirm-title = Descărcaţi fiecare fişier verificat (SHA-1 verificat) în folderul mods al acestei instanţe

review-downloaded =
    Descărcat { $count } { $count ->
        [one] fişier moderator
       *[other] fişierele
    }.

review-download-failed = Descărcare nereuşită: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Pachet de citire…

install-instance-name = Nume instanță

install-busy = Se instalează…

install-confirm = Install Modpack

install-title-attr = Eliberează descărcările și suprascrierile pachetului într-o nouă instanță

install-files = { $count } fişiere

install-downloaded-title = { $downloads } descărcat, { $overrides } suprascrieri extrase

install-vanilla = Vanilla

install-latest-stable = (ultima stabilă)

twpack-title = Import .twpack

twpack-reading = Pachet de citire…

twpack-desc = Modurile navelor, configurările, pachetele de resurse și pachetele de shader - niciodată jurnale, rapoarte de eroare sau native. Fiecare cale de arhivă este validată înainte de extracție.

twpack-import-busy = Se importă…

twpack-import = Import .twpack

twpack-import-title = Validează fiecare cale de arhivă, apoi extrage într-o nouă instanță

twpack-entries = { $count } intrări

## Icon picker

icons-title = Pictogramă instanță

icons-close = Inchide

icons-close-aria = Închide selectorul de pictograme

icons-sources-aria = Surse pictograme

icons-tab-prism = Prism / Freesm

icons-tab-legacy = Clasic (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Imagine personalizată…

icons-choose-aria = Alegeți o pictogramă de instanță

icons-custom-desc = Alege un PNG, JPG, SVG, WEBP sau ICO de pe disc. Fișierul este copiat în directorul de instanță, astfel încât instanța rămâne autonomă.

icons-copying = Se copiază…

icons-choose-file = Alege fișierul…

## Accent picker

accent-builtin = încorporat

accent-preset-title = { $name } accent

accent-preset-aria = { $name } culoare accentuată

accent-custom = Culoare accent personalizată

accent-hex = Accent valoare hexazecimală

accent-invalid = hex invalid

accent-live = previzualizare în direct

## 3D skin viewer

skin-3d-unavailable = Previzualizare 3D indisponibilă

skin-outer-toggle = Comută stratul exterior de pălare/jachetă

skin-outer = Strat extern: { $state}

## Servers

servers-title = Servere & P2P

servers-new = Server nou

servers-scanning = Se scanează serverele…

servers-empty-title = Nu există încă servere locale

servers-empty-body = Creează unul cu vrăjitorul — Vanilla, Hârtie, Purpur, Țesătură sau PumpkinMC ustativ.

server-state-running = Rulează

server-state-starting = Pornire

server-state-stopping = Oprire

server-state-stopped = Oprit

server-connect = Conectare Minekube

server-tunnel-active = Tunel activ

server-waiting-endpoint = Aşteptare punct final…

server-offline = Offline

server-copy-share = Copiază link-ul de partajare

server-start-tunnel = Începe să activezi tunelul

server-reinstall-connect = (Re)instalați plugin-ul Conectare

server-offline-notice = Notificare de server offline: Cu modul online=false, oricine se poate conecta folosind orice nume de utilizator sau spoof administrator.

server-install-authme = Instalați AuthMeReîncărcate (Recomandat pentru serverele offline)

server-graceful-stop = Oprire goală

server-start = Pornire

server-restart = Repornire

server-open-folder = Deschide Dosar

server-edit-properties = Editează proprietăți

server-delete = Ștergere

server-no-output = Nicio realizare încă — pornește serverul.

server-console-running = comandă consolă…

server-console-stopped = pornește mai întâi serverul

server-props-aria = Editare proprietăți server

server-props-title = Proprietăți server — { $id}

server-props-saved = Proprietăți salvate - reporniți serverul pentru a aplica.

server-action-failed = Acțiunea serverului a eșuat

server-save-failed = Salvare eșuată

server-authme-installed = AuthMeReîncărcate instalate în plugin-uri/.

server-connect-installed = Plugin Minekube Connect instalat în plugin-uri/.

server-share-copied = Distribuie adresa copiată - trimite-o prietenilor tăi!

server-share-copy-failed = Copiere eșuată - selectați adresa manual.

server-delete-title = Ștergeți serverul?

server-delete-message = Acest lucru elimină directorul serverului și fiecare fișier din interior.

server-created = Server { $name } creat.

server-orphaned-badge = Orphaned (Running)

server-kill-orphaned = Oprește Procesul Orphaned

server-connect-status-disabled = Dezactivat

server-connect-instructions = Prietenii se alătură pe internet prin intermediul adresei de partajare în timp ce serverul rulează — fără port în avans. Adresa arată ca yourname.connect.minekube.net.

server-connect-enable = Activare conectare

server-connect-disable = Dezactivare conectare

server-connect-install = Instalare Plugin

server-connect-remove = Elimină Conectare

server-connect-enabled-toast = Minekube Connect activat - plugin-ul se instalează la următoarea pornire a serverului.

server-connect-disabled-toast = Minekube Connect dezactivat.

server-connect-removed = Plugin-ul Minekube Connect eliminat.
# server control panel

servers-manage = Gestionează

server-tab-console = Consolă

server-tab-files = Fișiere

server-tab-properties = Proprietăți

server-tab-startup = Startup

server-tab-backups = Backup-uri

server-tab-network = Rețea

server-metric-cpu = procesor

server-metric-memory = Memorie

server-metric-disk = Disc

server-metric-uptime = Uptime

server-metric-state = Județ

server-metric-disk-hint = Dimensiunea totală a dosarului de server.

server-address-label = Adresa serverului

server-address-copied = Adresă server copiată.

server-copy-address = Copiază adresa serverului

server-props-native-hint = Serverele native își păstrează portul în Pumpkin.toml — doar portul serverului este aplicat aici.

server-startup-preview = Comanda de pornire

server-startup-memory-min = Memorie minimă (MiB)

server-startup-memory-max = Memorie maximă (MiB)

server-startup-port = Portul

server-startup-jvm-flags = Steaguri JVM personalizate

server-startup-jvm-hint = Separat prin spațiu; inserat înaintea steagurilor de memorie.

server-startup-java = Cursa Java

server-startup-java-hint = Blank alege cel mai bun auto-detectat runtime pentru versiunea serverului.

server-startup-eula = Acceptare automată EULA

server-startup-eula-hint = Scrie eula=true la pornire; off păstrează acceptarea așteptată până când editezi eula.txt.

server-startup-running-block = Oprește serverul înainte de a-și edita pornirea.

server-startup-saved = Startup salvat - aplicat la următorul început.

server-files-name = Nume

server-files-size = Dimensiune

server-files-modified = Modificat

server-files-new-folder = Dosar nou

server-files-folder-name = Nume dosar

server-files-folder-created = Dosar creat.

server-files-upload = Încarcă fişiere

server-files-uploaded = { $count } fişier(e) încărcate.

server-files-archive = Arhivare selectate

server-files-archived = Arhivat în { $name}

server-files-delete-selected = Şterge cele selectate

server-files-delete-confirm = Ștergeți { $count } intrările selectate?

server-files-deleted = { $count } element(e) șters(e).

server-files-not-editable = Numai configurările de text pot fi editate aici - utilizați folderul Open pentru alte fișiere.

server-files-empty = Acest dosar este gol.

server-files-editor-title = Editor de text

server-files-unsaved = Modificări nesalvate

server-files-discard = Renunțați

server-files-saved = Fișier salvat.

server-backups-desc = Backup-uri arhivează lumea şi configurările de identitate în directorul de copii de rezervă al serverului.

server-backups-create = Creare copie de rezervă

server-backups-created = Creat

server-backups-created-toast = Backup creat.

server-backups-empty = Nici o copie de rezervă încă.

server-backups-restore = Restaurare backup?

server-backups-restore-confirm = Restaurați { $name } peste fișierele serverului curente?

server-backups-restored = Copie de rezervă restaurată - repornește serverul pentru a aplica.

server-backups-delete-confirm = Ștergeți { $name}?

server-network-connect-desc = Minekube Connect dă serverului o adresă de partajare publică. Activați-o în asistentul de creare.

## New server wizard

newserver-title = Server nou

newserver-aria = Server nou

newserver-step1 = Alege software-ul serverului.

newserver-checking = Se verifică versiunile disponibile…

newserver-cpu = Ținta gazdei CPU: { $target } — versiunile native se potrivesc cu ea ({ $label}).

newserver-step2 = Alegeți versiunea pentru { $software}.

newserver-fetching = Preluare versiuni…

newserver-step3 = Nume, port și memorie.

newserver-name = Nume server

newserver-name-placeholder = Serverul Meu

newserver-port = Portul

newserver-memory = Memorie: { $min }-{ $max } MiB

newserver-max-below-min = Memoria maximă este sub min - steagul este omis.

newserver-step4 = Cine poate ajunge la server?

newserver-local = Doar local

newserver-local-desc = LAN și localhost — fără tunel.

newserver-connect = Activează tunelul de conectare Minekube

newserver-connect-desc = Prietenii se alătură pe internet fără redirecționarea portului (conect.minekube.com).

newserver-offline = Mod offline (online-mode=false)

newserver-offline-desc = Permite clienţi crăpati / terţi. TwilightMC recomandă AuthMeReîncărcat pentru aceste servere.

newserver-offline-warning = Notificare Offline Server: Cu online-mode=false, oricine se poate conecta folosind orice nume de utilizator sau spoof administrator. Puteţi face un clic pe instalarea AuthMeReloaded de pe cardul server-ului după.

newserver-create = Creează server

newserver-creating = Se creează…

newserver-next-networking = Următorul: Rețelele

newserver-next = Următoarea

newserver-back = Înapoi

software-paper-note = Server Bukkit de înaltă performanță

software-purpur-note = furculiţă de hârtie, configurabilitate maximă

software-vanilla-note = Server oficial Mojang

software-fabric-note = Încărcător de moduri ușor

software-pumpkin-note = Server nativ multithreaded

software-velocity-note = Proxy modern (fără lume)

software-forge-note = Mod loader - auto-instalator

software-neoforge-note = Încărcător de moduri, instalare automată

software-steel-note = Server nativ, descărcare automată

## BareBones gate

barebones-title = Template-ul BareBones este necesar

barebones-aria = Template-ul BareBones este necesar

barebones-message = CleanroomMC necesită mod-uri cu șablon BareBones (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Legatură Scalară) pentru a porni în siguranță 1.12.2.

barebones-install = Instalează mod-uri de nucleu din Modrinth — nu este necesară o cheie

barebones-install-note = Fugue, MixinBooter, ConfigAnytime pentru 1.12.2 (forge)

barebones-import = Import descărcat .zip…

barebones-import-note = CurseForge pack zip (manifest.json + suprascrieri/)

barebones-open = Deschide șablonul BareBones pe CurseForge

barebones-open-note = Descarcă arhiva de acolo, apoi importă mai sus

barebones-scalar = Moştenirea Scalar este doar CurseForge: instalarea cu un clic acoperă ceilalţi trei şi poarta trece fără ea.

barebones-close = Inchide

barebones-launch = Lansați 1.12.2

barebones-installed =
    Instalat { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Moștenirea calară este doar CurseForge-ul și a fost omis - poarta este mulțumită fără ea. Importă arhiva completă cu BareBones dacă dorești și ea.

barebones-imported =
    Importat { $name } { $version }: { $count } { $count ->
        [one] suprascrie fişierele
       *[other] de înlocuire
    }.

barebones-skipped =
    { $count } { $count ->
        [one] fișierul de moderare listat a fost
       *[other] fișierele de moderare listate au fost
    } nedescărcate - adaugă o cheie CurseForge API în Setări > API Keys pentru a le prelua automat.

barebones-import-filter = Modul CurseForge

barebones-import-title = Importați un modpack CurseForge

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Plasați aici un .mrpack sau .twpack

install-modpack-or-paste = sau lipiți traseul / URL-ul de mai jos

install-modpack-placeholder = C:\downloads\pack.mrpack <unk> https://modrinth.com/…

install-modpack-installing = Se instalează…

install-modpack-install = Instalați .mrpack

delete-title = Șterge instanța

delete-body = Ștergeți { $name } și toate fișierele sale de joc?

delete-move-trash = Mutare în «Gunoi»

delete-move-trash-title = Mută folderul în .twilight-trash lângă root-ul instanțelor

delete-permanently = Șterge definitiv

delete-permanently-title = Elimină directorul de instanțe permanent

prompt-rename-title = Redenumește instanța

prompt-rename-message = Alegeți un nou nume de afișat pentru { $name}.

prompt-rename-placeholder = Nume instanță

prompt-rename-confirm = Redenumire

dialog-export-instance = Exportă instanța

dialog-export-twpack = Exportă instanța ca .twpack

dialog-export-zip = Exportă instanța ca .zip

filter-zip-archive = Arhiva poștală

filter-twilight-pack = Ambalaj de răsucire

filter-images = Imagini

filter-mods = Moduri

edit-add-mods-title = Adaugă mod-uri

dev-warning-banner = Unsupported / Developer Mode: Unsigned developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, and --developer-single-player nu sunt suportate și pot corupe lumi sau pot salva la pauză.

dev-copy-command-unredacted = Copiază comanda de lansare neredactată (conține tokeni)

dev-copied-command-unredacted = Comanda de lansare neredactată copiată - păstrați-o privată.

dev-unredacted-warning = Această comandă conține tokeni de sesiune live. Copiaz-o doar pentru depanare locală și nu o partajezi niciodată.

dev-provenance = Provenţie

settings-dev-horizon = Steaguri pentru dezvoltarea Orizont 2020

settings-dev-horizon-desc = Aceste pavilioane afectează numai lansările Horizon (native Rust) și sunt injectate doar în timp ce Modul Dezvoltator este activat.

settings-dev-horizon-offline = Set HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-rom-source / nesemnat)

settings-dev-horizon-single-player = Treceți --dezvoltator-singur jucător

settings-dev-horizon-allow-unsigned = Permite binare nestemate sau locale construite din surse Horizon

settings-dev-rss = Procesul de lansare RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Ultimele faze de lansare

settings-dev-phase-preflight = Prezborul

settings-dev-phase-assets = Active

settings-dev-phase-natives = Nativi

settings-dev-phase-spawn = Intoarce

settings-dev-phase-total = Total

settings-dev-ms = { $value } ms

settings-dev-no-launch = Nicio lansare măsurată încă.

settings-dev-history = Istoricul lansării dezvoltatorului

settings-dev-history-desc = Jurnal de proveniență rezervat pentru lansările făcute în Modul Dezvoltator.

settings-dev-history-clear = Ștergeți istoricul

settings-dev-history-clear-confirm = Ștergeți toate lansările de dezvoltatori înregistrate?

settings-dev-history-cleared = Istoricul lansării dezvoltatorului a fost șters.

settings-dev-history-empty = Nici o lansare de dezvoltatori înregistrată.

settings-dev-history-flags = Semnalări

settings-dev-config-redacted = Taste și jetoane sensibile sunt redactate automat.

dev-mode-tap-hint = Apăsaţi { $remaining } de mai multe ori pentru a debloca modul dezvoltator.

dev-mode-disabled = Modul Dezvoltator dezactivat.

dev-mode-active = Mod dezvoltator

dev-mode-badge = Dezvoltator

settings-dev-master = Activează modul App Developer

settings-dev-master-desc = Comutatorul principal pentru diagnostice, depanarea steagurilor și proveniența dezvoltatorilor de la Orizont Orizont 2020. Opriți-l ascunde imediat pe fiecare instrument de dezvoltare.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Spațiu de lucru v{ $version}

about-host = Gazda { $os } / { $arch}

about-updates-title = Actualizări

about-updates-desc = Actualizările sunt întotdeauna alegerea ta: TwilightMC nu polează niciodată un server în fundal și instalează nimic fără click-ul tău.

about-updates-deferred = Un buton "Verifică actualizări" manual, conștient de canal, este pe foaia de parcurs pre-Beta. Până atunci, folosește pagina de lansări pentru a revizui etichetele și pentru a verifica sumele.

about-update-channel = Canal de actualizare

about-update-check = Verifică pentru actualizări

about-update-checking = Checking GitHub Releases…

about-update-current = Versiunea curentă: { $version}

about-update-latest = Ultimul pe { $channel }: { $tag}

about-update-newer = O nouă versiune este disponibilă.

about-update-current-ok = Sunteți la curent pe acest canal.

about-update-open = Deschide pagina de lansare

about-update-notes = Note de lansare

about-update-error = Verificarea actualizării a eșuat: { $error}

about-update-checksums = Verificați checksums.sha256 înainte de a rula orice versiune descărcată.

about-channels-title = Prezentare canal

about-channel-stable = Stabil

about-channel-stable-desc = Partajări complet acceptate; erori repară terenul doar pe ultimul minor.

about-channel-star = Stea (Beta)

about-channel-star-desc = Înghețare completă funcțională de la ramura beta; doar repară erori și lustruiește pământul acolo.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Clădiri de previzualizare rapide; formatele și steagurile se pot schimba între versiuni.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Se rostogolește din principal și se înlocuiește pe fiecare tip de împingere; nu se paturează niciodată.

about-ecosystem-title = Ecosistem și suport

about-link-issues = Raportează o eroare

about-link-crowdin = Traduceri Crowdin

about-link-cas = twilight-cas la crates.io

about-link-discord = Comunitatea Discord

about-support-title = Sprijin voluntar

about-support-desc = TwilightMC este gratuit, fără publicitate și fără telemezie: cosmeticele nu sunt vândute niciodată. Contribuțiile Ko-fi sunt voluntare și merg către viitoarele costuri de semnare a codului.

about-security-title = Securitate și licențiere

about-security-desc = Binare nu sunt semnate. Verificați descărcările pentru checksums.sha256 și reproduceți-le din fluxurile publice de lucru GitHub Acțiuni înainte de a rula.

about-license-desc = Licențe pe mai multe niveluri: lăzile de utilități (inclusiv twilight-cas) sunt Apache-2.0; cratimele de lansare și cele de aplicații sunt AGPL-3.0-sau-later

about-credits-desc = Credite: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin și Twitter Twemoji (CC-BY 4.0); mulțumită cheryy_on_top și mimoji pentru inspirația de accesibilitate Blind/Deaf.

about-credits-discord = Discord, Sabatank

## Java auto-download

settings-java-autodownload-title = Descarcă automat Java

settings-java-autodownload-desc = Descarcă un JDK/JRE verificat de la vânzătorii oficiali în directorul Java Runtimes configurat. Sumele publicate sunt verificate înainte de extracție.

java-download-major = Versiunea Java

java-download-action = Descarcă & Instalează

java-download-working = Se descarcă Java { $major}.

java-download-done = Instalat Java { $major }: { $path}

java-download-error = Descărcare nereuşită: { $error}

## Launcher Home

settings-crash-title = Rapoarte anonime de defecțiuni

settings-crash-desc = În mod implicit. Nimic nu este colectat sau trimis în fundal. Un accident deschide o previzualizare a raportului redactat și decideți dacă îl copiați, deschideți o problemă sau trimiteți-o.

settings-crash-enabled = Activează previzualizarea rapoartelor de defecțiuni

settings-crash-prompt = Întreabă înainte de a trimite un raport de eroare

settings-crash-endpoint = Criteriul raportului

settings-crash-endpoint-hint = Criteriu final opțional HTTPS folosit de butonul Trimitere.

settings-crash-saved = Setări raport de eroare salvate.

crash-title = Raport de defecțiuni (anonimizat)

crash-warning = Examinați fiecare linie de mai jos. Nimic nu este trimis decât dacă faceți clic pe Trimitere.

crash-no-endpoint = Nici un criteriu configurat - copiați raportul sau deschideți o problemă în schimb.

crash-disable = Nu întreba din nou

crash-copy = Copiază raportul

crash-copied = Copiat în clipboard.

crash-issues = Deschide trackerul de probleme

crash-send = Trimite raport

## Developer debug protocol

crash-sending = Se trimite…

crash-sent = Raport trimis.

crash-error = Trimitere eșuată: { $error}

crash-close = Inchide

header-back-home = Înapoi la Acasă

nav-back-home-title = Înapoi la domiciliu

client-oneclient-attribution = Modpack comunitar de Polyfrost • Preluat prin Modrinth

client-oneclient-attribution-polyfrost = Modpackuri comunitare de Polyfrost • Preluate din CDN polifrost

client-oneclient-mc-version = Versiune Minecraft

client-oneclient-fetching = Se preiau versiunile OneClient…

client-oneclient-fetching-detail = Se citește catalogul semnat din Modrinth

client-oneclient-refresh = Reîmprospătează catalogul OneClient

client-oneclient-empty = Nicio versiune OneClient disponibilă momentan.

client-oneclient-install = Instalare & Lansare

client-oneclient-installing = Se instalează…

client-oneclient-update = Actualizare & Lansare

client-oneclient-installed = Instalat { $name}

client-twilightmc-client-title = Modul Client TwilightMC

client-twilightmc-client-desc = Optimizare oficială vanilla+ și suită HUD

client-twilightmc-client-coming-soon = În curând

## Accounts

settings-wallpaper = Fundal

settings-wallpaper-desc = Arată un fundal în spatele lansatorului: alege o scenă cu un pachet sau folosește propria imagine.

settings-wallpaper-none = Fără tapet

settings-wallpaper-custom = Imagine personalizată

settings-wallpaper-choose-image = Alege imaginea

settings-wallpaper-remove = Elimină tapet

settings-wallpaper-dim = Puterea suprapunerii

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Dusk

settings-wallpaper-preset-ocean = Ocean

settings-wallpaper-preset-forest = Pădure

settings-emoji-pack = Pachet emotigrame

settings-emoji-pack-desc = Lucrările de artă folosite pentru emoji în lansator. Glicurile lipsă se întorc la Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter artwork · valoarea implicită

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google artwork · culoare plată

emoji-pack-fluent-3d = Fluent 3D

emoji-pack-hint-fluent-3d = Microsoft artoperă · lucire 3D

emoji-pack-fluent-color = Culoare Fluent

emoji-pack-hint-fluent-color = Microsoft artwork · culoare plată

emoji-pack-fluent-flat = Fluent plat

emoji-pack-hint-fluent-flat = Microsoft artwork · minim apartament

emoji-pack-fluent-high-contrast = Contrast ridicat Fluent

emoji-pack-hint-fluent-high-contrast = Opţiunea de artă Microsoft · contrast îndrăzneţ

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Juncsuri: { $count}

cas-stats-symlinks = Symlinks: { $count}

cas-stats-copies = Copii: { $count}

server-tab-overview = Prezentare generală

server-tab-analytics = Analize

server-tab-filesystem = Sistem de fişiere

server-tab-snapshots = Instantanee

server-tab-schedules = Programări

server-tab-resources = Resurse

server-tab-settings = Setări

server-tab-activity = Activitate

server-overview-loader = Încărcător

server-overview-software = Soft

server-overview-version = Versiune

server-overview-java = Cursa Java

server-overview-java-auto = Auto-detectat

server-overview-port = Portul

server-overview-disk-of = din { $total}

server-overview-recent = Ultima activitate

server-overview-no-activity = Nicio activitate înregistrată încă.

server-analytics-desc = Mostre live în timp ce serverul rulează; istoria este păstrată pentru această sesiune.

server-analytics-cpu = procesor

server-analytics-memory = Memorie (MiB)

server-analytics-disk = Disc

server-analytics-uptime = Uptime

server-analytics-samples = { $count } mostre

server-analytics-avg = medie

server-analytics-peak = vârf

server-analytics-session = sesiune

server-analytics-empty-title = Încă nu există eșantioane

server-analytics-empty = Porniți serverul pentru a colecta mostre live CPU, memorie, disc și upgrade.

server-snapshots-desc = snapshot-uri ușoare `snapshots/` poze la timp (versiune, dimensiune, marime, timestamp, notă, difuză); distincte de `backups/`.

server-snapshots-create = Creare imagine

server-snapshots-created-toast = Instantaneu creat.

server-snapshots-empty = Nici un instantaneu încă.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Restaurați { $name } peste fișierele serverului curente?

server-snapshots-restored = Instantaneu restaurat - repornește serverul pentru a aplica.

server-snapshots-delete-confirm = Ștergeți { $name}?

server-schedules-desc = Sarcini recurente pe care lansatorul rulează în timp ce serverul rulează.

server-schedules-add = Adaugă program

server-schedules-empty = Nici o programare încă.

server-schedules-action = Acțiune

server-schedules-command = Trimite comanda consolă

server-schedules-snapshot = Crează instantaneu

server-schedules-restart = Reporniți serverul

server-schedules-command-label = Comandă Console

server-schedules-interval = La fiecare (secunde)

server-schedules-interval-hint = Minim 10 secunde.

server-schedules-enabled = Activat

server-schedules-run-now = Rulează acum

server-schedules-executed = Programare executată.

server-schedules-created = Programare adăugată.

server-schedules-deleted = Planificare eliminată.

server-schedules-needs-command = Introdu comanda consolei pentru a trimite.

server-schedules-never = Niciodată

server-schedules-on = Activat

server-schedules-off = Dezactivat

server-schedules-toggle = Comută acest program

server-schedules-delete-confirm = Ștergeți programul { $action}?

server-schedules-col-action = Acțiune

server-schedules-col-interval = Interval

server-schedules-col-last = Ultima execuție

server-schedules-col-state = Județ

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Programează doar foc în timp ce serverul rulează.

server-resources-desc = Configurare vizuală a serverului și plugin-uri/moduri instalate.

server-resources-config = Configurare server

server-resources-port = Portul

server-resources-max-players = Max jucători

server-resources-motd = MOTD

server-resources-difficulty = Probleme

server-resources-gamemode = Gamemode

server-resources-online-mode = Mod online

server-resources-online-hint = Modul online respinge clienții neautentificați. Dezactivarea are nevoie de AuthMeReloade.

server-resources-saved = Configurație salvată - repornește serverul pentru a aplica.

server-resources-content = Plugin-uri și moduri

server-resources-content-empty = Nici un fișier .jar încă instalat.

server-resources-content-hint = Comută un borcan pentru a-l activa sau dezactiva; importă borcane reale pentru a adăuga conținut.

server-resources-import = Importă .jar

server-resources-imported = { $count } borcan(e) importat.

server-resources-enabled = Activat

server-resources-disabled = Dezactivat

server-resources-folder = Dosar

server-settings-identity = Identitatea serverului

server-settings-name = Nume server

server-settings-name-hint = Redenumirea muta folderul serverului - opriți mai întâi serverul.

server-settings-rename = Redenumire

server-settings-renamed = Server redenumit.

server-settings-maintenance = Mentenanţă

server-settings-auto-eula = Acceptare automată EULA

server-settings-auto-eula-hint = Scrie eula=true la fiecare început.

server-settings-orphan-none = Niciun proces orfan.

server-settings-orphan-clean = Curăță orfanul

server-settings-danger = Zona de pericol

server-settings-delete-hint = Elimină directorul serverului şi fiecare fişier din el.

server-activity-desc = Jurnal de audit persistent al acțiunilor de lansare pentru acest server (ultimele 200 de intrări).

server-activity-empty = Nicio activitate înregistrată încă.

server-activity-col-time = Timp

server-activity-col-event = Eveniment

server-activity-col-detail = Detaliu

server-activity-refresh = Împrospătează

server-activity-started = Server pornit

server-activity-stopped = Server oprit

server-activity-killed = Server oprit

server-activity-orphan_cleaned = Curățat pe orfan

server-activity-command = Comandă trimisă

server-activity-snapshot_created = Instantaneu creat

server-activity-snapshot_restored = Instantaneu restaurat

server-activity-file_modified = Fișier modificat

server-activity-file_uploaded = Fişier încărcat

server-activity-schedule_executed = Programare executată

server-activity-schedule_failed = Planificare eșuată

server-activity-renamed = Server redenumit

server-activity-eula = Setarea EULA s-a schimbat

about-link-tangled = Oglindă blocată (numai citire)

about-credits-emoji = Emoji-uri: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) şi Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Autodescarcă Java...

java-download-vendor = Furnizor

java-download-image-type = Tip pachet

nav-home = Acasă

page-home-title = Acasă

page-home-subtitle = Biblioteca ta dintr-o privire

home-eyebrow = Lansator TwilightMC

home-welcome = Bine ați revenit, { $name}

home-welcome-guest = Bine ai venit la TwilightMC

home-resume-hint = Ultima dumneavoastră sesiune: { $name}

home-resume-empty = Alege o instanță pentru a începe să joci

home-resume-title = Lansați cea mai recentă instanță redată

home-resume = Reluați ultima dată jucată

home-recent = Sari înapoi în

home-open-library = Deschide biblioteca

home-play = Redare

home-open = Deschideți

home-open-title = Deschide dosarul instanței

home-never-played = Nu s-a jucat niciodată

home-playtime-minutes = { $count } min redat

home-playtime-hours = { $count } h redat

home-no-recent = Nici o instanţă redată recent. Adaugă una din bibliotecă pentru a începe.

home-discover = Descoperă pe Modrinth

home-discover-desc = Proiecte comunitare populare, preluate la cerere. Fără reclame, fără sponsori.

home-filter-mods = Moduri

home-filter-modpacks = Modpackuri

home-discover-loading = Se încarcă proiectele…

home-discover-offline = Offline – Modrinth nu a putut fi atins.

home-discover-empty = Nimic nu trenează chiar acum.

home-retry = Reîncercați

home-install = Instalează

home-installed = Instalat { $name}

home-need-instance = Creați mai întâi o instanță, apoi instalați mod-uri de pe Acasă.

home-view-project = Vizualizare

home-system = Instantaneu sistem

home-servers-card = Servere & P2P

home-servers-card-desc = Gestionează-ți serverele și conexiunile cu partenerii

home-cas-card = Spațiu CAS salvat

home-cas-card-desc = { $size } în link-ul partajat

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Doar modul dezvoltator. Aceste puncte finale expun starea locala a lansatorului - legati-le la localhost si necesita o cheie API inainte de a le expune oriunde.

settings-dev-debug-http-plain-warning = HTTP simplu: traficul nu este criptat.

settings-dev-debug-no-auth-warning = Nu sunt setate chei API: fiecare apelant local este de încredere.

settings-dev-debug-http-enabled = Activează HTTP debug endpoint

settings-dev-debug-protocol-port = Portul

settings-dev-debug-http-tls = Folosește TLS

settings-dev-debug-http-bind = Legat implicit la 127.0.0.1.

settings-dev-debug-mcp-enabled = Activare obiectiv MCP

settings-dev-debug-mcp-port = Portul MCP

settings-dev-debug-mcp-bind = Legat implicit la 127.0.0.1.

settings-dev-debug-require-key = Necesită API key

settings-dev-debug-no-key = Nicio cheie generată

settings-dev-debug-generate-key = Generare cheie

settings-dev-debug-clear-key = Curăță

settings-dev-debug-copy-key = Copiază

settings-dev-debug-cert = Certificat

settings-dev-debug-cert-pending = încă nu este generat

settings-dev-debug-copy-cert = Copiază calea

settings-dev-debug-scopes = Sferă de citire

settings-dev-debug-copy-mcp = Copiază configurația MCP

settings-dev-debug-protocol-refresh = Împrospătează

settings-dev-debug-protocol-export = Urmărirea exportului

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Nici un eveniment de depanare capturat încă.

settings-dev-debug-key-generated = Cheie API generată.

settings-dev-debug-copied = Copiat în clipboard.

## Packs

packs-delete-title = Eliminaţi { $name}

wizard-modrinth-packs = Modpackuri Modpackuri

wizard-modrinth-search = Căutare modpackuri Modrinth…

wizard-technic-packs = Modpackuri Technic

wizard-technic-search = Căutați modpackuri Technic…

wizard-atlauncher-packs = Modpackuri ATLauncher

wizard-atlauncher-search = Caută modpackuri ATLauncher…

wizard-atlauncher-loading = Se încarcă modpackurile ATLauncher…

wizard-atlauncher-empty = Niciun modpacks de ATLauncher nu se potrivește cu această căutare.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Hrana Bestia

wizard-ftb-import-only = Pachetele FTB sunt doar pentru import. Descărcați pachetul cu aplicația FTB sau din feed-the-beast. om, apoi importă arhiva aici. TwilightMC nu folosește o cheie FTB API.

wizard-ftb-import-action = Importă un pachet FTB

wizard-pack-version = Versiune

wizard-pack-install = Instalează

wizard-pack-installing = Se instalează…

settings-services-pastebin = Serviciu astebin

settings-services-pastebin-desc = Log-ul opțional / crash upload & share. Tipul, URL-ul de bază și token-ul sunt perpetuate; URL-ul bazei necompletate utilizează serviciul implicit.

settings-pastebin-type = Lipiți tipul de serviciu

settings-pastebin-base-url = URL de bază

settings-pastebin-token = API token

settings-pastebin-token-placeholder = opţional

settings-services-servers = Servere de servicii

settings-metadata-server = Server metadate

settings-metadata-server-desc = URL-ul de bază meta v1 personalizat; gol = implicit Mojang/Prism/Freesm failover chain.

settings-assets-server = Server de active

settings-fml-libraries-server = Server Biblioteci FML moștenite

settings-fml-libraries-server-desc = Custom Legacy Forge/FML libraries base URL (Minecraft 1.5.2 și mai devreme); necompletat = implicit.

settings-user-agent = Agent utilizator

settings-use-default = Foloseste Implicit

settings-services-api-keys = Chei API

settings-msa-client-id = Autentificare Microsoft (ID client MSA MSA

settings-msa-client-id-desc = Suprascriere personalizată; necompletat = implicit inclus.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = token personal opțional

settings-modrinth-token-desc = Token personal opțional atașat prin Autorizare când este configurat; necompletat = keyless. Nu se mai afișează niciodată după salvare.

settings-technic-key = Technic (Technic API / Cheie Platformă)

settings-technic-api-base = URL bază API Technic

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Servicii salvate.

wizard-curseforge-packs = Modpackuri CurseForge

wizard-curseforge-search = Căutare modpackuri CurseForge…

wizard-curseforge-keyless = CurseForge are nevoie de o cheie API și a activat integrarea. Configurați-o în Setări -> Servicii -> Chei API -> CurseForge.

wizard-curseforge-manual-fallback = Deschide în browser pentru a descărca manual

worlds-browse-curseforge = Caută Lumi CurseForge

worlds-curseforge-title = Lumi CurseForge

worlds-curseforge-notice = CurseForge worlds are nevoie de CurseForge activat + o cheie API. Dacă o lume este blocată pentru distribuție, deschideți-o în browser și importați manual.

worlds-curseforge-install = Instalează

worlds-curseforge-blocked = Blocat pentru distribuție

worlds-curseforge-installed = CurseForge world instalat.

settings-pastebin-type-custom = Personalizat

platform-custom = Personalizat

platform-import = Importă

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = Modrintă

platform-technic = Tehnică

loader-none = Niciunul

loader-neoforge = Tumori

loader-forge = Forjare

loader-fabric = Tesatura

loader-quilt = Cilindru

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Curățare

loader-legacy-fabric = Țesătură moștenită

loader-horizon = Orizont (Rust)

browse-search-worlds-curseforge = Caută lumi CurseForge.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Doar descărcabile

browse-worlds-no-downloadable = Lumile descărcabile nu corespund acestui filtru.

browse-worlds-searching = Se caută curseForge.

browse-worlds-files-loading = Se încarcă fișierele lumii.

browse-worlds-select = Selectează o lume pentru a o inspecta.

browse-worlds-files-empty = Nici un fișier listat pentru această lume.

browse-worlds-file-version = Fişier mondial

browse-worlds-download-install = Descarcă & Instalează Lumea

browse-worlds-installing = Instalarea lumii.

browse-worlds-blocked-fallback = Această lume este blocată pentru distribuție. Deschideți pagina sa de CurseForge în browser pentru a o descărca manual.

browse-worlds-open-page = Deschide pagina CurseForge

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Blocat pentru distribuție

download-stage-downloading = Descărcare

download-stage-installing = Instalare

download-stage-resolving = Rezolvare

download-stage-extracting = Extragere

edit-components-loader-version = Versiunea Loader: { $version}

edit-components-loader-latest = ultima stabilă

edit-loader-title = Schimbă mod încărcător

edit-loader-desc = Actualizează metadatele acestei instanţe. Artefactele de căutare sunt descărcate la lansare; nu sunt copiate fişiere acum.

edit-loader-horizon-note = Orizont este un motor Rust nativ și nu poate fi schimbat de aici.

edit-select-loader = Mod loader

edit-loader-version = Versiunea încărcătorului (necompletată = ultima stabilă)

edit-loader-save = Aplică încărcătorul

edit-loader-saving = Aplicare.

edit-loader-saved = Mod loader actualizat.

edit-vanilla-title = Nu este instalat niciun încărcător de mod

edit-vanilla-desc = Instanțele Vanilla și Horizon nu pot rula mod-uri. Instalați Fabric, Quilt, Forge, NeoForge sau un alt înzestrat cu componente de versiune, apoi reveniți pentru a adăuga mod-uri.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Instalează un mod de încărcare înainte de a descărca mod-uri.

edit-show-incompatible = Arată incompatibil

edit-sort-enabled = Activat

edit-sort-name = Nume

edit-sort-version = Versiune

edit-sort-size = Dimensiune

edit-sort-modified = Modificat

edit-mods-no-match = Niciun mod instalat nu se potrivește cu acest filtru.

edit-mod-actions = Acțiuni

edit-mod-details = Mod details

edit-mod-enabled = Activat

edit-mod-disabled = Dezactivat

edit-mod-description-empty = Metadatele acestui mod nu conțin descriere.

edit-mod-mc-version = Minecraft

edit-mod-filename = Fişier

edit-mod-incompatible-badge = Incompatibil

edit-mod-incompatible-version = Acest mod nu a fost construit pentru Minecraft { $version}.

edit-select-mod-hint = Selectați un mod pentru a inspecta metadatele sale și activați, dezactivați sau ștergeți-l.

edit-view-configs = Vizualizare configurări

edit-view-configs-title = Deschide folderul de configurare al instanței

mod-show-incompatible = Arată incompatibil

mod-incompatible = Incompatibil

mod-incompatible-title = Versiune incompatibilă

mod-incompatible-confirm = Această versiune nu se potrivește cu versiunea de Minecraft a instanței. Instalați-o oricum?

mod-install-anyway = Instalează oricum
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Unele moduri nu au putut fi descărcate automat

curse-blocked-explain = Aceste moduri CurseForge sunt blocate pentru distribuția de terțe părți sau nu au putut fi rezolvate. Descărcați-le în browser-ul dvs., apoi TwilightMC instalează automat borcane care se potrivesc cu jaruri în minecraft/moduri.

curse-blocked-mod-name = Mod

curse-blocked-open = Deschideți

curse-blocked-open-all = Deschide tot

curse-blocked-downloads-watcher = Urmăriți directorul de descărcări pentru potrivirea fișierelor .jar

curse-blocked-watching = Se urmăresc descărcările

curse-blocked-installed = Instalat

curse-blocked-still-missing = Încă lipsește

curse-blocked-exact-url = URL de descărcare exact
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Date de securitate pe Modgrade

modgrade-view-page = Vezi în modul

modgrade-confirmed-malware = Confirmare malware

modgrade-warning = Avertizare de securitate

modgrade-blocked-download = Descărcare blocată: malware confirmat pe această platformă

modgrade-not-checked = Nu este verificat

modgrade-offline = Offline: folosind datele de securitate din cache

modgrade-feed-enabled = Flux malware pentru modgrade (offline, zero telemetry)

modgrade-live-lookup-enabled = Modgrade live project lookup (opt-in)

modgrade-settings-section = Securitate Modgrade

settings-instances-source = Sursă director instanță

settings-instances-source-twilightmc = Directorul TwilightMC

settings-instances-source-prism = Dosar Prism / MultiMC

settings-instances-source-freesm = Director Freesm

settings-instances-source-auto = Auto (preferă Prism/Freesm)

dialog-export-mrpack = Exportă modrinth pachet

filter-mrpack = Modrinth pack (.mrpack)

edit-export-mrpack = Exportă .mrpack

settings-unlocked-secrets = Secrete deblocate

settings-unlocked-secrets-desc = Teme secrete pe care le-ați descoperit.

settings-secret-theme = Temă secretă

easter-egg-unlocked = Temă secretă deblocată: { $name}

badapple-title = Aplicație greșită!!

badapple-play = Redare

badapple-pause = Întrerupeți

badapple-reset = Reset

badapple-close = Inchide

badapple-canvas-label = Animație greșită din siluete Apple

badapple-note = Un tribut monocrom de silhouette. Nici un audio nu este grupat.

theme-preset-christmas-dark = Craciun închis

theme-preset-christmas-light = Lumină de Crăciun

settings-seasonal-theme = Temă sezonieră (Crăciun automat în decembrie)

settings-seasonal-theme-desc = Comutați automat la întuneric sau lumină de Crăciun în decembrie.

settings-seasonal-enabled = Temă sezonieră activată.

settings-seasonal-disabled = Temă sezonieră dezactivată.

settings-december-banner = E decembrie — încearcă Crăciun întunecat / Lumină?

settings-december-apply = Aplică tema Crăciunului

settings-december-dismiss = Renunţaţi
# Version Components (Prism-style component stack)

vc-loading = Se încarcă componentele.

vc-filter-placeholder = Filtrează componentele.

vc-col-name = Nume

vc-col-version = Versiune

vc-col-type = Tip

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Materii intermediare

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Personalizat

vc-badge-custom = Personalizat

vc-badge-disabled = Dezactivat

vc-toggle-enabled = Comutare activată

vc-saved = Componentă salvată.

vc-removed = Componentă eliminată.

vc-customized = Componenta personalizată într-un plasture local.

vc-reverted = Plasture local inversat.

vc-version-changed = Versiune setată ca { $version}.

vc-patch-saved = Patch salvat.

vc-added = Componentă adăugată.

vc-jarmod-added = Mod borcan adăugat.

vc-install-loader = Instalează încărcătorul...

vc-change-version = Schimbă versiunea...

vc-move-up = Mută în sus

vc-move-down = Mută jos

vc-remove = Elimină

vc-customize = Personalizare

vc-revert = Revenire

vc-edit-json = Editare JSON...

vc-add-empty = Adăugare gol...

vc-add-jarmod = Adaugă la Minecraft.jar...

vc-download-all = Descarcă tot

vc-reload = Reload

vc-apply = Aplică

vc-add = Adăugare

vc-loader-installed = Încărcător instalat.

vc-loader-note = Potrivirea cartografierii intermediare și LWJGL sunt adăugate automat atunci când este necesar.

vc-mapping-version = Versiune intermediară (necompletată = match Minecraft)

vc-mapping-version-hint = potrivire Minecraft

vc-change-version-title = Modificare versiune: { $name}

vc-version-search = Căutare versiuni.

vc-version-manual = Sau introduceți o versiune manual.

vc-no-versions = Nici o versiune găsită.

vc-type-release = Eliberează

vc-type-snapshot = Snapshot

vc-type-old-beta = Beta veche

vc-type-old-alpha = Alfa veche

vc-recommended = recomandat

vc-detail-kind = Legătură

vc-detail-local-patch = Plasture local

vc-detail-requires = Necesită

vc-edit-json-hint = Editare patches/<uid>.json suprascriere. UID nu poate fi schimbat.

vc-empty-name = Numele componentei

vc-download-all-done = Preluat { $count } componente.

vc-detail-provenance = Provenţie

vc-provenance-upstream = Meta în amonte

vc-detail-conflicts = Conflicte

common-copied = Copiat

server-copy-failed = Nu s-a putut copia

server-state-crashed = Prăbușit

server-section-minecraft = Minecraft

server-tab-software = Soft

server-tab-plugins = Extensii

server-address = Adresa serverului

server-backups-open = Deschideți

server-snapshots-note = Notă

server-snapshots-meta = Versiune / fişiere

server-snapshots-created = Instantaneu creat.

server-software-desc = Comutaţi, upgrade, downgrade, sau reinstalaţi software-ul serverului şi Minecraft în funcţie. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, şi `eula.txt` sunt conservate.

server-software-current = Actuală

server-software-label = Software server

server-software-version = Versiune Minecraft

server-software-loader-version = Versiunea încărcătorului (opţional)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` sunt păstrate; artefactul vechi este rerezolvat.

server-software-blocked-running = Oprește serverul înainte de a schimba software-ul.

server-software-applying = Aplicare.

server-software-apply = Aplică software

server-software-updated = Software server actualizat.

server-plugins-desc = Gestionați `.jar`s în `plugins/` (Paper/Purpur/Velocity) sau `mods/` (Fabric/Forge/NeoForge); activați/dezactivați (`.jar.disabled`), încărcați, ștergeți și 1-click instalați din Modrinth. Siguranța modulelor verificate.

server-plugins-add-local = Încărcați .jar

server-plugins-empty = Nu sunt plugin-uri/moduri instalate.

server-plugins-added = Plugin adăugat.

server-plugins-installed = Plugin instalat.

server-plugins-delete-confirm = Ștergeți { $name}?

server-plugins-enable = Activare

server-plugins-disable = Dezactivează

server-plugins-search-placeholder = Căutare Modrinth plugin-uri / moduri...

server-plugins-no-results = Niciun rezultat.

server-plugins-install = Instalează

server-stop = Oprește

security-passed = Sigur / trecut

security-warning = Avertizare

security-confirmed-malware = Confirmare malware

security-unverified = Neverificat / forțat

security-not-checked = Nu este verificat

security-scan-safety = Siguranța scanării

security-scan-plugins-safety = Siguranţa scanării plugin-urilor

security-scanning = Scanare.

security-scanned = Scanarea siguranței este completă.

security-scan-failed = Scanare eșuată.

security-attribution = Date de securitate pe Modgrade.

security-section = Securitate & Scanare Malware

security-offline-note = Malware.json offline foloseste telemetrie zero pentru fiecare mod; cautarea in timp real interoga doar ID-uri publice Modrinth/CurseForge sau hash-uri de fisiere selectate cand sunt declanșate.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Verificare modrinth hash (versiune SHA-1)

security-block-malware = Nu se poate descărca malware-ul confirmat.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & Memorie

inst-settings-tab-window = Fereastră și consolă

inst-settings-tab-env = Mediu și comenzi

inst-settings-tab-notes = Note

inst-settings-override = Suprascrie setările globale

inst-settings-reset = Resetare la valorile implicite globale

inst-settings-save = Salvează setările

inst-settings-saved = Setări de instanță salvate.

inst-settings-reset-done = Suprascrie instanța la valorile implicite globale.

inst-settings-loading = Se încarcă setările instanței...

inst-settings-save-failed = Nu s-au putut salva setările instanței.

inst-settings-using-global = Folosind setările globale de lansator.

inst-settings-java-title = Instalare Java

inst-settings-java-select = Java descoperită

inst-settings-java-auto = Auto detectare / Implicit global

inst-settings-java-path = Java personalizat executabil

inst-settings-java-path-placeholder = Calea către javaw / java executabil

inst-settings-java-browse = Răsfoire...

inst-settings-java-skip-compat = Omite verificarea compatibilității cu Java

inst-settings-memory-title = Memorie & Colector de Gunoi

inst-settings-memory-min = Memorie minimă (MiB)

inst-settings-memory-max = Memorie maximă (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Implicit

inst-settings-gc-auto = Automat

inst-settings-gc-zgc = ZGC de generaţie

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = G1GC al lui Aikar

inst-settings-gc-custom = Personalizat

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Cerere de Argument

inst-settings-jvm-mode-replace = Înlocuiește argintiile globale JVM

inst-settings-jvm-mode-append = Adaugă la argile globale JVM

inst-settings-jvm-args-placeholder = ex. -XX:+DelockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Fereastra jocului

inst-settings-window-maximized = Pornește maximizat / Fullscreen

inst-settings-window-width = Lățime fereastră (px)

inst-settings-window-height = Înălțimea ferestrei (px)

inst-settings-console-title = Consola & contul

inst-settings-console-inherit = Moștenește global

inst-settings-console-yes = Da

inst-settings-console-no = Nr

inst-settings-show-console = Arată consola în timpul rulării

inst-settings-auto-close-console = Închide automat consola când jocul iese curat

inst-settings-account-label = Cont preferat

inst-settings-account-global = Utilizează un cont global activ

inst-settings-env-title = Variabile de mediu

inst-settings-env-desc = Variabilele de mediu personalizate au trecut la procesul de copil Minecraft.

inst-settings-env-key = Nume Variabilă

inst-settings-env-value = Valoare

inst-settings-env-add = Adaugă variabilă

inst-settings-env-empty = Nicio variabilă de mediu per-instanță, definită.

inst-settings-commands-title = Lansare comenzi & Hooks

inst-settings-commands-warning = Notă de securitate: Wrapper, pre-lansare și post-ieșire execută direct cu privilegiile utilizatorilor locali. Introduceți doar comenzile în care aveți încredere.

inst-settings-wrapper-cmd = Comandă Wrapper

inst-settings-wrapper-placeholder = ex. gamemoderun sau mangohud --dlsym

inst-settings-prelaunch-cmd = Comanda pre-lansare

inst-settings-prelaunch-placeholder = Rulează înainte ca Minecraft să înceapă (lansare aborte de ieșire non-zero)

inst-settings-postexit-cmd = Comandă post-ieșire

inst-settings-postexit-placeholder = Rulează după ieșirea Minecraft

inst-settings-commands-vars-hint = Variabile disponibile: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Note Instanță

inst-settings-notes-desc = Note personale, mementouri modpack sau adrese server pentru acest exemplu.

inst-settings-notes-placeholder = Scrieți note pentru această instanță...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Optimizează și deduplică automat după instalare

cas-auto-deduplicate-desc = Rulează deduplicarea fundalului modurilor/, resourcepacks/, și shaderpacks/ în magazinul global CAS ori de câte ori este activată conectarea cu zero copiere.

security-partly-checked = Verificat parțial

security-modgrade-lookup = Căutare modgrade

security-modgrade-lookup-title = Rulează verificarea API-ului pentru Modgrade Project Lookup

security-modgrade-looking-up = Se caută ...

security-modgrade-lookup-done = Căutare modgrade completă ({ $count } element(e) verificat(e).

security-modgrade-lookup-failed = Căutarea modulelor a eșuat.

security-modgrade-view-page = Vezi în modul
