const e=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = Anulează\r
\r
common-save = Salvează\r
\r
common-close = Inchide\r
\r
common-open = Deschideți\r
\r
common-reset = Reset\r
\r
common-restore = Restaurează\r
\r
common-delete = Ștergere\r
\r
common-clear = Curăță\r
\r
common-copy = Copiază\r
\r
common-rename = Redenumire\r
\r
common-back = Înapoi\r
\r
common-next = Următoarea\r
\r
common-add = Adăugare\r
\r
common-retry = Reîncercați\r
\r
common-refresh = Împrospătează\r
\r
common-loading = Se încarcă…\r
\r
common-unknown = necunoscut\r
\r
common-none = niciunul\r
\r
common-on = pe\r
\r
common-off = dezactivat\r
\r
common-active = Activ\r
\r
common-default = implicit\r
\r
common-custom = personalizat\r
\r
common-ok = Ok\r
\r
backend-unavailable = Tauri backend indisponibil în această previzualizare.\r
\r
app-document-title = TwilightMC\r
\r
## Alerts and toasts\r
\r
alert-title = Alertă\r
\r
alert-cancel = Anulează\r
\r
alert-ok = Ok\r
\r
toast-dismiss = Click pentru a respinge\r
\r
toast-region-label = Notificări\r
\r
toast-logs-copied = Jurnale copiate în clipboard.\r
\r
toast-copy-failed = Copiere esuata: { $error}\r
\r
toast-launch-failed = Lansare eșuată: { $error}\r
\r
toast-renamed = Redenumit în { $name}.\r
\r
toast-rename-failed = Redenumire eșuată: { $error}\r
\r
toast-exported-twpack = Exportat { $name } ca .twpack.\r
\r
toast-export-failed = Exportul a eșuat: { $error}\r
\r
toast-shortcut-created = Scurtătură creată: { $path}\r
\r
toast-shortcut-failed = Scurtătură eșuată: { $error}\r
\r
## Application shell\r
\r
app-name = TwilightMC\r
\r
app-channel = Beta\r
\r
app-version = TwilightMC { $version}\r
\r
nav-instances = Instanțe\r
\r
nav-servers = Servere & P2P\r
\r
nav-downloads = Descărcări\r
\r
nav-settings = Setări\r
\r
nav-accounts = Conturi\r
\r
nav-add-instance = Adaugă Instanță\r
\r
nav-manage-accounts = Gestionare conturi\r
\r
nav-manage-signin = gestionează și conectează-te\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = Restrânge bara laterală\r
\r
nav-back-instances-title = Înapoi la biblioteca instanței\r
\r
mode-launcher = Lansator\r
\r
mode-client = Client\r
\r
status-ready = Gata\r
\r
status-launching = Rulând { $name }…\r
\r
status-launching-server = Rulând { $name } → { $server }…\r
\r
status-launching-world = Rulând { $name } → world "{ $world }"…\r
\r
status-launch-failed = Lansare eșuată\r
\r
status-modpack-installed = Modpack instalat.\r
\r
status-instance-trash = Instanța s-a mutat la gunoi.\r
\r
status-instance-deleted = Instanță ștearsă.\r
\r
status-moved-group = Moved { $name } to { $group}.\r
\r
status-ungrouped = { $name } nu este grupat.\r
\r
status-copied = Copiat { $name}.\r
\r
status-copy-failed = Copiere esuata: { $error}\r
\r
status-renamed = Renamed { $name } to { $newName}.\r
\r
status-exported = Exportat în { $path}.\r
\r
status-packing = Ambalare cu 7z…\r
\r
status-shortcut-created = Scurtătură creată: { $path}\r
\r
status-instance-created = Instanța { $name } a creat.\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = Selector de fișiere indisponibil în acest construcție.\r
\r
status-java-saved = Setări Java salvate.\r
\r
status-folders-updated = Dosare actualizate.\r
\r
status-staging-cleaned = Scenariu curățat.\r
\r
page-instances-title = Instanțe\r
\r
page-instances-subtitle = Biblioteca ta - deschide asistentul sau aruncă un pachet.\r
\r
page-servers-title = Servere & P2P\r
\r
page-servers-subtitle = Creează și rulează servere locale cu tunelul Minekube Connect tunel.\r
\r
page-downloads-title = Descărcări\r
\r
page-downloads-subtitle = Descărcaţi direct aterizează într-o etapă ulterioară.\r
\r
header-back-instances = Înapoi la instanțe\r
\r
action-add-instance = Adaugă Instanță\r
\r
action-instance-folder = Dosar Instanță\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = Setări\r
\r
filter-instances = Filtrează instanțele…\r
\r
console-title = Sertar consolă (jurnale în timp real)\r
\r
console-running = rulează\r
\r
console-clear = Curăță\r
\r
console-copy = Copiază\r
\r
console-kill = Oprește\r
\r
console-hide = Ascunde\r
\r
console-collapse = Restrânge consola\r
\r
console-expand = Extinde consola\r
\r
console-collapse-short = Restrânge\r
\r
console-kill-title = Omoară procesul de joc\r
\r
console-empty = Ieșirea jocului apare aici după ce ai lansat.\r
\r
console-kill-requested = Oprire solicitată\r
\r
console-exit-code = Lansatorul a descoperit că procesul s-a terminat, cu codul de ieşire { $code }, sau 0x{ $hex}.\r
\r
## Instance grid and card\r
\r
grid-aria = Instanțe\r
\r
grid-no-match = Nicio instanţă nu se potriveşte cu "{ $query}".\r
\r
grid-empty-title = Nu există încă instanțe\r
\r
grid-empty-body = Creați unul din lista de versiuni sau plasați un .mrpack / .twpack în asistent.\r
\r
grid-add = Adaugă Instanță\r
\r
instance-never-played = Nu s-a jucat niciodată\r
\r
instance-menu = Meniu\r
\r
instance-play = Redare\r
\r
instance-edit = Editează Instanța\r
\r
instance-open-folder = Deschide Dosar\r
\r
instance-view-logs = Vezi jurnalele\r
\r
instance-delete = Ștergere\r
\r
instance-meta-never = Minecraft { $version}\r
\r
instance-meta-played = Minecraft { $version }, jucat ultima dată pe { $date }, jucat în total pentru { $duration}\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] Modds\r
    } instalat\r
\r
instance-name = Nume instanță\r
\r
## Instance context panel\r
\r
ctx-aria = Detalii instanță selectate\r
\r
ctx-close-title = Închide panoul (Esc)\r
\r
ctx-close-aria = Șterge selecția și închide panoul de instanțe\r
\r
ctx-change-icon-title = Modifică pictograma instanței\r
\r
ctx-change-icon-aria = Modifică pictograma pentru această instanță\r
\r
ctx-rename-title = Redenumește instanța\r
\r
ctx-rename-aria = Redenumește instanța\r
\r
ctx-group = Grup\r
\r
ctx-launch-title = Lansare { $name}\r
\r
ctx-launch-running = Un joc rulează deja\r
\r
ctx-kill-title = Opriți jocul care rulează\r
\r
ctx-change-group-title = Mută această instanță într-un alt grup\r
\r
ctx-group-none = Niciun grup\r
\r
ctx-new-group = Grup nou…\r
\r
ctx-add-group = Adăugare\r
\r
ctx-folder-title = Deschide dosarul instanței\r
\r
ctx-folder-unknown = Stocare necunoscută\r
\r
ctx-export-zip-title = Exportă această instanță ca .zip\r
\r
ctx-export-twpack-title = Exportă această instanță ca un .twpack comprimat (7z)\r
\r
ctx-copy-title = Clonează această instanță\r
\r
ctx-shortcut-title = Creează o scurtătură pe desktop care lansează această instanță\r
\r
action-launch = Lansare\r
\r
action-kill = Oprește\r
\r
action-edit = Editare\r
\r
action-change-group = Schimbă grupul\r
\r
action-folder = Dosar\r
\r
action-export = Exportă\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = Copiază\r
\r
action-delete = Ștergere\r
\r
action-shortcut = Creează scurtătură\r
\r
action-rename = Redenumire\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [one] { $hours } oră\r
       *[other] { $hours } ore\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [one] { $minutes } minut\r
       *[other] { $minutes } minute\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } al doilea\r
       *[other] { $seconds } secunde\r
    }\r
\r
## Client mode\r
\r
client-no-account = Niciun cont selectat\r
\r
client-no-account-body = Alegeți sau creați un cont pentru a vedea personajul dvs. aici.\r
\r
client-open-accounts = Deschide managerul de cont\r
\r
client-skin-title = Schimbă pielea PNG\r
\r
client-cape-title = Schimbă capul PNG\r
\r
client-reset-title = Înapoi la aspectul implicit\r
\r
client-skin = Tema…\r
\r
client-cape = Capul…\r
\r
client-reset = Reset\r
\r
client-quick-launch = Lansare rapidă\r
\r
client-no-instances = Nu există încă instanțe\r
\r
client-console-title = Deschide sertarul de console\r
\r
client-console = Consolă\r
\r
client-launch = JAMA LAUNCHE\r
\r
client-game-running = JOC RUNNING…\r
\r
client-no-instance = nicio instanță selectată\r
\r
client-my-servers = Serverele mele\r
\r
client-servers-note = doar tu decizi ce trăiește aici\r
\r
client-join = Alătură-te\r
\r
client-join-title = Alăturaţi-vă { $address } cu { $instance}\r
\r
client-remove-pin = Șterge de pe serverele mele\r
\r
client-no-pins = Nici un server fixat încă - adaugă unul mai jos.\r
\r
client-pin-name = Nume\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = Fixează\r
\r
client-pin-invalid = Adresa trebuie să fie un nume de gazdă (opţional host:port).\r
\r
accounts-overview = Prezentare generală\r
\r
accounts-add = Adaugă cont\r
\r
accounts-saved = Conturi salvate\r
\r
accounts-sections-aria = Secţiuni Conturi\r
\r
accounts-overview-title = Prezentare generală cont\r
\r
accounts-overview-desc = Caracterul pornește cu stratul exterior de pălărie/jachetă inclus.\r
\r
accounts-preview-title = Previzualizare { $name}\r
\r
accounts-active-badge = ACTIV\r
\r
accounts-uuid = Profil UUID\r
\r
accounts-skin-source = Sursa pielii\r
\r
accounts-cape = Capelă\r
\r
accounts-renewable = Token renobil\r
\r
accounts-skin-default = implicit (Steve/Alex)\r
\r
accounts-skin-custom = piele personalizată\r
\r
accounts-cape-custom = capsă personalizată\r
\r
accounts-none = niciunul\r
\r
accounts-token-yes = da — reîmprospătare silențioasă disponibilă\r
\r
accounts-token-no = nu\r
\r
accounts-empty-title = Nici un cont încă\r
\r
accounts-empty-body = Adăugați un profil offline, conectați-vă cu Ely.by sau Microsoft, sau orientați către orice server Ygdrasil personalizat - totul trăiește în secțiunea Adăugare cont.\r
\r
accounts-add-one = Adaugă un cont\r
\r
accounts-add-title = Adăugare cont\r
\r
accounts-add-desc = Profiluri offline, Ely.by (cod de consolă), Microsoft și servere Ygdrasil personalizate.\r
\r
accounts-saved-title = Conturi salvate\r
\r
accounts-saved-desc = Setați profilul activ, reînnoiți tokenurile silențios, editați skin-urile - sau eliminați conturile.\r
\r
account-type-offline = Offline\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = Piele & capace\r
\r
account-refresh-title = Reînnoire silențioasă a token-ului acestui cont\r
\r
account-refreshing = Reîmprospătare…\r
\r
account-refresh = Reîmprospătare jeton\r
\r
account-set-active = Setare activă\r
\r
account-remove = Elimină\r
\r
accounts-remove-confirm-title = Eliminați { $name}?\r
\r
accounts-remove-confirm = Acest cont și datele sale de piele salvate vor fi eliminate din lansator. Îl puteți adăuga din nou mai târziu.\r
\r
accounts-removed = Cont eliminat\r
\r
account-no-accounts = Nici un cont încă - adaugă unul mai sus.\r
\r
account-skin-label = Piele:\r
\r
account-cape-label = Capele:\r
\r
account-editor-save = Salvează\r
\r
account-editor-clear = Curăță\r
\r
choose-skin = Alegeţi un skin PNG\r
\r
choose-cape = Alege un capac PNG\r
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
signin-tab-custom = Personalizat\r
\r
signin-offline-placeholder = Nume utilizator offline (3-16 litere, cifre, _)\r
\r
signin-offline-uuid = Previzualizare JVM UUID v3:\r
\r
signin-offline-note = Fără parolă, fără validare — jocul rulează ca acest nume de utilizator cu un UUID offline deterministic.\r
\r
signin-add = Adăugare\r
\r
signin-ms = Conectează-te cu Microsoft\r
\r
signin-ms-note = Codul dispozitivului deschide autentificarea la microsoft.com/link — nicio parolă nu intră niciodată în lansator.\r
\r
signin-requesting = Se solicită codul…\r
\r
signin-enter-code = Introdu acest cod la\r
\r
signin-device-code = Codul dispozitivului\r
\r
signin-copied = Copiat\r
\r
signin-copy-code = Copiază codul\r
\r
signin-restart = Repornire\r
\r
signin-waiting = Se așteaptă ca tu să te conectezi la…\r
\r
signin-signed-in = Conectat - cont salvat.\r
\r
signin-ely-done = Conectat - contul Ely.by este salvat și activ.\r
\r
signin-another = Conectați-vă la un alt cont\r
\r
signin-ely-title = Conectați-vă cu Ely.by\r
\r
signin-ely-browser = Conectați-vă cu browser-ul (recomandat)\r
\r
signin-ely-waiting = Se așteaptă browserul…\r
\r
signin-ely-browser-note = Deschide cont.ely.by în browser și returnează automat — nicio parolă nu intră vreodată în lansator.\r
\r
signin-ely-device = Folosește în schimb codul dispozitivului\r
\r
signin-ely-open = Deschide pagina\r
\r
signin-ely-classic = Autentificare clasică (revenire) — nume de utilizator și parolă\r
\r
signin-ely-classic-note = Piesa dvs., capul și UUID vin direct din Ely.by. Lansați injectează agentul SHA-256 verificat authlib-injector destinat autorserver.ely.by — nu există URL pentru a configura.\r
\r
signin-username-email = Ely.by nume utilizator sau e-mail\r
\r
signin-password = Parolă\r
\r
signin-signing-in = Se conectează…\r
\r
signin-sign-in = Autentificare\r
\r
signin-custom-url = URL-ul serverului (authlib-injector)\r
\r
signin-custom-username = Nume utilizator (3-16 litere, cifre, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = Capul PNG:\r
\r
signin-add-custom = Adăugați un cont personalizat\r
\r
signin-custom-note = Lansatorul preia automat agentul SHA-256 verificat authlib-injector în <shared>/libraries/ la următoarea lansare a acestui cont.\r
\r
## Settings\r
\r
settings-sections-aria = Secţiuni setări\r
\r
settings-back-title = Înapoi la biblioteca instanței\r
\r
settings-appearance = Aspectul\r
\r
settings-java = Java & Memorie\r
\r
settings-horizon = Motoare Horizon\r
\r
settings-storage = Dosare\r
\r
settings-api = Servicii\r
\r
settings-accessibility = Accesibilitate\r
\r
settings-about = Despre & Actualizări\r
\r
settings-accounts-title = Deschideți pagina de conturi dedicată\r
\r
settings-appearance-title = Aspectul\r
\r
settings-appearance-desc = Modul Temă și accentul care recoltează întregul lansator.\r
\r
settings-theme = Tema\r
\r
settings-theme-ground-title = { $name }: { $ground}\r
\r
settings-dark-ground = Teren întunecat\r
\r
settings-light-ground = Teren deschis\r
\r
settings-accent = Culoare accent\r
\r
settings-icon-pack = Pachet de pictograme\r
\r
settings-icon-pack-desc = Setul de glicemie folosit de-a lungul lansatorului. Fluent (Auto) urmează tema.\r
\r
pack-hint-fluent-auto = Freesm Fluent · urmează tema\r
\r
pack-hint-fluent = Freesm Fluent · cerneală ușoară\r
\r
pack-hint-fluent_dark = Freesm Fluent · cerneală albă\r
\r
pack-hint-breeze_dark = Prism · KDE Breeze întunecat\r
\r
pack-hint-breeze_light = Prism · KDE Breeze light\r
\r
pack-hint-pe_colored = Prism · EP de culoare completă\r
\r
pack-hint-twemoji = Emoji glyphs · aspectul clasic\r
\r
theme-preset-twilight-dark = Amestecare întunecată\r
\r
theme-preset-twilight-light = Lumină de răsucire\r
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
theme-preset-gruvbox-dark = Gruvbox Întunecat\r
\r
theme-preset-gruvbox-light = Lumină Gruvbox\r
\r
theme-preset-high-contrast = Contrast ridicat\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = Lumină fluentă\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = Rupeți întunecat\r
\r
icon-pack-breeze_light = Vânătoare luminoasă\r
\r
icon-pack-pe_colored = EP Prism colorat\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = Creează o temă personalizată\r
\r
settings-custom-theme-desc = Construiește-ți propria paletă; trăiește în acest browser și se alătură grilei de mai sus.\r
\r
settings-theme-name = Numele temei\r
\r
settings-ground-type = Tipul solului\r
\r
settings-dark = Întunecat\r
\r
settings-light = Lumină\r
\r
settings-token-bg1 = Pânză\r
\r
settings-token-bg2 = Suprafață\r
\r
settings-token-bg3 = Subtil\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = Text\r
\r
settings-token-fg2 = Text amuțit\r
\r
settings-token-accent1 = Accent\r
\r
settings-token-accent2 = Accentuarea stelei\r
\r
settings-token-color-label = { $label } culoare\r
\r
settings-token-hex-label = { $label } hex\r
\r
settings-clone-theme = Clonează tema activă\r
\r
settings-save-theme = Salvează tema\r
\r
settings-import-export = Import / export\r
\r
settings-theme-json = Lipiţi aici o temă exportată JSON\r
\r
settings-export-draft = Schiță export\r
\r
settings-import-json = Importă din JSON\r
\r
settings-clone-title = Copiază culorile temei active în constructor\r
\r
settings-export-title = Scrie ciorna constructorului in camp\r
\r
settings-import-title = Salvează JSON în câmp ca temă personalizată și aplicați-l\r
\r
settings-custom-loaded = S-a încărcat token-urile active ale lor - setează și salvează.\r
\r
settings-theme-saved = Salvat “{ $name}”.\r
\r
settings-theme-deleted = Temă ștearsă.\r
\r
settings-theme-exported = Tema JSON scrisă mai jos - copiați-o pentru a partaja.\r
\r
settings-theme-expected = Se aștepta un obiect tematic.\r
\r
settings-theme-imported = Importat “{ $name}”.\r
\r
settings-theme-import-failed = Importul a eșuat: { $error}\r
\r
settings-delete-theme = Ştergeţi { $name}\r
\r
settings-language = Limba\r
\r
settings-language-desc = Alegeți limba lansatorului. Se aplică modificările imediat.\r
\r
language-en-US = Engleză (SUA)\r
\r
language-vi-VN = Vizualizări Tiêng · t (În progres)\r
\r
settings-language-translations-title = Ajută la traducerea TwilightMC\r
\r
settings-language-fluent-desc = Toate șirurile sunt fișiere Project Fluent .ftl în locale/<lang>/main.ftl. Traducerile sunt orientate către comunitate pe Crowdin - limbile lipsă ajung înapoi în engleză.\r
\r
settings-crowdin = Tradu pe Crowdin\r
\r
settings-java-title = Java & Memorie\r
\r
settings-java-desc = Care JVM rulează jocul și cât de multă memorie primește.\r
\r
settings-java-runtime = Cursa Java\r
\r
settings-java-auto = Auto-descoperire (recomandat)\r
\r
settings-java-option = Java { $major } – { $home}\r
\r
settings-java-custom-option = Personalizat — { $path}\r
\r
settings-java-probing = Prosting rădăcinile sistemului…\r
\r
settings-java-none = Niciun timp de execuție detectat.\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = Caută / Adaugă Java Personalizată…\r
\r
settings-java-checking = Verificare…\r
\r
settings-java-apply = Aplică\r
\r
settings-java-active = Timp de execuție activ:\r
\r
settings-java-auto-lower = autodescoperire\r
\r
settings-java-not-applied = (selecția nu se aplică încă)\r
\r
settings-java-added = S-a adăugat Java { $major } ({ $version})\r
\r
settings-java-applied = Aplicat. Lansările vor folosi această rulare.\r
\r
settings-java-reverted = Revenire la autodescoperire.\r
\r
settings-java-active-badge = activ\r
\r
settings-memory-title = Repartizarea memoriei\r
\r
settings-memory-hint = 0 = lansator implicit. Recomandat: 2048–4096.\r
\r
settings-save-java = Salvează setările Java\r
\r
settings-gc-preset = Presetare colector de gunoi\r
\r
settings-gc-default = Implicit (JVM implicit)\r
\r
settings-gc-auto = Automat (inteligent)\r
\r
settings-gc-zgc = ZGC de generaţie\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = G1GC al lui Aikar\r
\r
settings-gc-custom = Personalizat\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = Previzualizare steaguri JVM live\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = Selectează un executabil Java\r
\r
filter-java = Java\r
\r
settings-horizon-title = Motoare Horizon\r
\r
settings-horizon-desc = Motorul nativ Rust Cazurile create cu Horizon loader conduc lumi de vanilie fără MV; lansatorul descarcă și verifică activele Mojang în magazinul partajat înainte de fiecare lansare. Fișierul binar nu este împachetat niciodată - lansatorul de la propria ta construcție.\r
\r
settings-horizon-store = horizare-resurse/ + active/obiecte/…\r
\r
settings-horizon-binary = Orizont binar\r
\r
settings-horizon-placeholder = C:\\Horizon\\horizon.exe (gol = nu este configurat)\r
\r
settings-horizon-browse = Răsfoiește…\r
\r
settings-horizon-save = Salvează\r
\r
settings-horizon-configured = Configurat\r
\r
settings-horizon-not-configured = Nu este configurat\r
\r
settings-horizon-missing = (fișierul nu a fost găsit)\r
\r
settings-horizon-saved = Salvat. Instanțele Horizon se vor lansa cu acest binar.\r
\r
settings-horizon-cleared = Cleared. Instanțele Horizon nu pot lansa până când nu se setează un binar.\r
\r
settings-horizon-contract = Contractul de lansare:\r
\r
settings-horizon-contract-note = Fluxurile de ieșire Horizon în sertarul de consolă; oprirea motorului folosește același proces-arbore ca și instanțele Java.\r
\r
settings-horizon-contract-line = orizont-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = Detectează instalat\r
\r
settings-horizon-detected = Versiuni detectate\r
\r
settings-horizon-none-detected = Nici o versiune locală găsită.\r
\r
settings-horizon-use = Utilizare\r
\r
settings-horizon-releases = Partajări disponibile\r
\r
settings-horizon-latest = Ultimul stabil\r
\r
settings-horizon-install = Instalare versiune\r
\r
settings-horizon-installed = Instalat { $tag }. Acum este activ Horizon binar.\r
\r
settings-horizon-no-platform = Nu există nicio versiune publicată pentru această platformă.\r
\r
dev-mode-unlocked = Mod dezvoltator deblocat.\r
\r
settings-dev-title = Dezvoltator\r
\r
settings-dev-desc = Instrumente avansate de diagnosticare și depanare pentru dezvoltatorii de lansatoare și moduri. Modificările aici afectează fiecare lansare JVM.\r
\r
settings-dev-hint = Versiune TwilightMC\r
\r
settings-dev-mode = Mod dezvoltator\r
\r
settings-dev-mode-desc = Dezvăluie uneltele de dezvoltator şi permite scurtătura inspectorului WebView (F12 / Ctrl+Shift+I).\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = Modificare & Depanare\r
\r
settings-dev-jdwp = Depanare JDWP (lansări JVM)\r
\r
settings-dev-jdwp-port = Portul JDWP\r
\r
settings-dev-mixin = Export depanare mixină + jurnalizare verbose\r
\r
settings-dev-filesystem = Diagnosticare fişiere & CAS\r
\r
settings-dev-symlinks = Linkuri de simbol neprivilegiate\r
\r
settings-dev-symlinks-na = Nu se aplică pe această platformă\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = Strategia de legătură\r
\r
settings-dev-refresh = Reîmprospătare diagnostice\r
\r
settings-dev-storage = Stocare și amplasare\r
\r
settings-dev-inspect-config = Inspectează twilight_config.json\r
\r
settings-dev-config-title = Configurare lansator crud\r
\r
settings-dev-close = Inchide\r
\r
dev-actions-title = Acțiuni dezvoltator\r
\r
dev-copy-command = Copiază comanda de lansare brută\r
\r
dev-copy-id = Copiază ID-ul instanței / Slug\r
\r
dev-copy-path = Copiază calea de stocare\r
\r
dev-copied-command = Comanda lansare brută a fost copiată.\r
\r
dev-copied-id = ID instanță copiat.\r
\r
dev-copied-path = Calea de stocare copiată.\r
\r
settings-choose-horizon = Selectați motorul Horizon binar\r
\r
filter-executable = Executabil\r
\r
settings-folders-title = Dosare\r
\r
settings-folders-desc = Acolo unde instanțele, bibliotecile, modurile și descărcările sunt live. Intrările goale mențin setările implicite în dosarul de date al aplicației.\r
\r
cas-title = Global CAS & Zero-Copy Links\r
\r
cas-desc = Un stoc partajat destinat conținutului (uv-style) deduplică borcanele de modă în instanțe în timp ce lansarea continuă să funcționeze - modă link de la CAS în loc să se duplice.\r
\r
cas-enable = Utilizaţi CAS hardlinkuri/silinkuri/joncţiuni\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = Dimensiune CAS: { $size}\r
\r
cas-refresh = Împrospătează\r
\r
cas-optimize = Optimizare & Deduplicare instanțe\r
\r
cas-done-deduplicate = Fișier(e) optimizate { $files } — revendicate { $size}.\r
\r
cas-gc = Cache neutilizat curat (GC)\r
\r
cas-done-gc = S-a eliminat { $count } neutilizat CAS blob(uri) ({ $size } recuperat).\r
\r
settings-app-data = Dosarul de date al aplicației\r
\r
settings-open-app-data = Deschide folderul de date al aplicației în exploratorul de fișiere\r
\r
settings-folder-default = (implicit)\r
\r
settings-folder-custom = (personalizat)\r
\r
settings-folder-reset-title = Înapoi la subdirectorul implicit al aplicației\r
\r
settings-folder-pick = Alege un director\r
\r
settings-folder-open = Deschide acest dosar în exploratorul de fișiere\r
\r
settings-staging = Staging: { $path}\r
\r
settings-purge = Curăță stadializarea\r
\r
settings-purge-title = Îndrăzneşte zona de escală\r
\r
settings-purge-running = Indisponibil în timp ce se execută un joc\r
\r
settings-folder-instances = Instanțe\r
\r
settings-folder-instances-hint = Librărie de instanță; adoptă un magazin existent de Prism sau FreesmLauncher când este prezent\r
\r
settings-folder-shared = Biblioteci și active partajate\r
\r
settings-folder-shared-hint = Biblioteca de artefact lansează desenul de la\r
\r
settings-folder-versions = Versiuni\r
\r
settings-folder-versions-hint = Metadate si borcane versiuni\r
\r
settings-folder-mods = Moduri\r
\r
settings-folder-mods-hint = Dosar mods / cache central\r
\r
settings-folder-icons = Iconițe\r
\r
settings-folder-icons-hint = Pictograme personalizate de instanță\r
\r
settings-folder-java = Curse Java\r
\r
settings-folder-java-hint = Descărcare automată Java\r
\r
settings-folder-skins = Skinuri\r
\r
settings-folder-skins-hint = Skin-uri locale și magazin de capse gratuite\r
\r
settings-folder-downloads = Descărcări\r
\r
settings-folder-downloads-hint = Descărcări & stagii temporare\r
\r
settings-folder-servers = Servere\r
\r
settings-folder-servers-hint = Rădăcină manager server (un folder per server)\r
\r
settings-api-title = Servicii\r
\r
settings-api-desc = Chei opționale pentru API-uri terțe. Lansatorul funcționează complet fără ele - fiecare flux implicit este keiless.\r
\r
settings-cf-key = Cheie API CurseForge\r
\r
settings-cf-configured = (configurat)\r
\r
settings-cf-not-set = (nu este setat)\r
\r
settings-cf-desc = Opţional: obţine propria cheie de la CurseForge pentru Studio-uri sau obţine una prin Freesm Launcher, dacă preferi. Folosit de browser-ul de mod CurseForge în aplicație și pentru a descărca automat moduri din pachetele importate de CurseForge; salvate local și niciodată grupate.\r
\r
settings-cf-enabled = Activează integrarea CurseForge\r
\r
settings-cf-enabled-hint = Oprește orice apel API CurseForge. Import nesemnificativ și descărcări Modrinth continuă să funcționeze.\r
\r
settings-cf-get-key = Obțineți cheia API CurseForge la console.curseforge.com\r
\r
settings-cf-placeholder-saved = • • • • • • • (salvați - lipiți o nouă cheie de înlocuit)\r
\r
settings-cf-placeholder = Lipiți cheia API CurseForge\r
\r
settings-cf-save-title = Salvează tasta API CurseForge (golește tasta gol)\r
\r
settings-cf-saved = Salvat. Pachetele CurseForge importate vor rezolva descărcările de mod-uri.\r
\r
settings-cf-cleared = Cleared. Fluxul zero cheie (Modrinth core mods + import manual) rămâne activ.\r
\r
settings-a11y-title = Accesibilitate\r
\r
settings-a11y-desc = Profiluri asistente care adaptează sugestiile, instalarea și pre-lansarea pentru utilizatorii de cititor de ecran și legende.\r
\r
settings-blind-title = Mod orb\r
\r
settings-blind-desc = Cititor de ecran și navigare audio. Sugestie acces la Minecraft și mod-uri spațial-audio pe țesătură; Fabric este recomandat cu insistență pe Vanilla sau Horizon.\r
\r
settings-blind-aria = Mod oarb (cititor de ecran și navigare audio): sugerează accesul Minecraft la țesătură și recomandă țesătura față de Vanilla sau Horizon\r
\r
settings-blind-toggle = Activează/dezactivează modul orb\r
\r
settings-deaf-title = Modul Sursă\r
\r
settings-deaf-desc = Legitimații închise și indicii de sunet vizual. Enforțează showSubtitles:true în options.txt înainte de fiecare lansare și sugerează mod-uri Tesatura cu sunet vizual.\r
\r
settings-deaf-aria = Mod eaf (subtitrări închise și indicii de sunet vizuale): forțează showSubtitrările să fie adevărate în opțiuni.txt înainte de lansare și sugerează mod-uri din țesături cu sunet vizual\r
\r
settings-deaf-toggle = Activează/dezactivează modul Deaf\r
\r
settings-a11y-status = Modul orb este { $blind }. Modul Deaf este { $deaf}.\r
\r
settings-about-title = Despre & Actualizări\r
\r
settings-about-desc = Informații despre proiect și link-uri pentru proiecte.\r
\r
settings-about-version = TwilightMC { $version}\r
\r
settings-about-channel = Beta\r
\r
settings-github = GitHub repository\r
\r
settings-releases = Lansări (construcții stabile)\r
\r
settings-report = Raportează o problemă\r
\r
settings-kofi = Suport pe Ko-fi\r
\r
settings-about-footer = Un lansator open-source de Minecraft. Vanilla, Fabric și Quilt astăzi. Mai mulți încărcători aterizează în etape ulterioare.\r
\r
## Edit instance\r
\r
edit-sections-aria = Secțiuni de instanță\r
\r
edit-back = Înapoi la Acasă\r
\r
edit-components = Componente Versiune\r
\r
edit-mods = Moduri\r
\r
edit-screenshots = Capturi ecran\r
\r
edit-logs = Jurnale\r
\r
edit-settings = Setări\r
\r
edit-components-title = Componente Versiune\r
\r
edit-components-desc = Versiunea cu care se lansează această instanță.\r
\r
edit-components-mc = Minecraft { $version}\r
\r
edit-components-loader = Loader: { $loader}\r
\r
edit-components-last = Ultima redare: { $date}\r
\r
edit-components-never = niciodată\r
\r
edit-components-future = Comutarea componentei versiunii (sus/downgrade cu progresie) aterizează într-o etapă ulterioară.\r
\r
edit-mods-desc = Fiecare .jar din folder-ul acestei instanţe, comutând rename-l la locul ei.\r
\r
edit-mods-installed = Instalat ({ $count})\r
\r
edit-filter-mods = Filtrează modurile instalate…\r
\r
edit-get-more-mods-title = Răsfoiți și instalați mod-uri direct din Modrinth\r
\r
edit-get-more-mods = Obține mai multe Moduri\r
\r
edit-enable = Activare\r
\r
edit-disable = Dezactivează\r
\r
edit-delete-mod = Ştergeţi { $name}\r
\r
edit-mods-loading = Se încarcă modurile…\r
\r
edit-mods-empty = Niciun mod instalat - utilizați Adăugați Mod pentru a alege fișiere .jar sau Obțineți mai multe Moduri.\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = Deschide directorul Moduri\r
\r
edit-open-mods-title = Deschide dosarul instanței modds\r
\r
edit-worlds = Lumi\r
\r
edit-worlds-title = Lumi\r
\r
edit-worlds-desc = Lumile singleplayer în minecraft/saves. Copiile de rezervă sunt arhive zip în directorul de salvări.\r
\r
worlds-installed = Lumi ({ $count})\r
\r
worlds-launch = Redare\r
\r
worlds-launch-title = Lansează jocul direct în { $name}\r
\r
worlds-backup = Backup\r
\r
worlds-backup-title = Zips { $name } în folderul backup-uri\r
\r
worlds-backup-done = S-a făcut o copie de rezervă { $name } → { $path}\r
\r
worlds-loading = Se încarcă lumile…\r
\r
worlds-empty = Nicio lume încă - creați una în joc și apare aici.\r
\r
worlds-backups = Copii de rezervă ({ $count})\r
\r
worlds-backups-empty = Încă nu există copii de rezervă — utilizează Backup pentru a arhiva o lume.\r
\r
worlds-open-backups = Deschide directorul de backup\r
\r
worlds-open-backups-title = Deschide directorul de backup al instanței\r
\r
worlds-restore-title = Restabilește lumea înăuntrul { $name } înapoi în folderul Salvări\r
\r
worlds-restore-confirm-title = Restaurați această copie de rezervă?\r
\r
worlds-restore-confirm = Restaurând lumea înăuntrul { $name } înlocuiește dosarul actual al lumii cu același nume. Jocul nu ar trebui să funcționeze.\r
\r
worlds-restore-done = Restaurat lumea din { $name}.\r
\r
edit-resourcepacks = Pachete de resurse\r
\r
edit-resourcepacks-title = Pachete de resurse\r
\r
edit-resourcepacks-desc = Pachează arhive în minecraft/resourcepacks, cele mai noi primii.\r
\r
edit-shaderpacks = Pachete Shader\r
\r
edit-shaderpacks-title = Pachete Shader\r
\r
edit-shaderpacks-desc = Arhive Shader în minecraft/shaderpacks, cele mai noi primii.\r
\r
packs-installed = Instalat ({ $count})\r
\r
packs-loading = Se încarcă pachetele…\r
\r
packs-empty = Nici un pachet încă - descarcă unul din Modrinth sau importă un .zip.\r
\r
packs-browse-packs = Cauta Pachete de Resurse pe Modrinth\r
\r
packs-browse-shaders = Navigare pachete Shader pe Modrinth\r
\r
packs-browse-title = Modrinth cautare pentru pachete compatibile cu aceasta versiune\r
\r
packs-add = Importă .zip…\r
\r
packs-add-title = Alege arhiva pachetelor pentru importare\r
\r
packs-open-packs = Deschide Pachete de Resurse\r
\r
packs-open-packs-title = Deschide dosarul „Rescepack”\r
\r
packs-open-shaders = Deschide Pachete Shader\r
\r
packs-open-shaders-title = Deschide dosarul shaderpacks\r
\r
packs-download = Descărcare\r
\r
packs-download-title = Descarcă pachetul selectat în dosarul cu pachete\r
\r
packs-downloaded = Descărcat { $name}.\r
\r
packs-delete-confirm-title = Ștergeți acest pachet?\r
\r
packs-delete-confirm = Elimină pentru bun din dosarul pachetelor { $name}.\r
\r
packs-fonts-confirm-title = Pachetul de resurse conține fonturi\r
\r
packs-fonts-confirm =\r
    { $name } conţine { $count } { $count ->\r
        [one] fişier font\r
       *[other] fişiere font\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 și mai nou pot executa cod dintr-un font .ttf periculos într-un pachet de resurse (Minecraft2Shell). Numai importați pachete de care aveți încredere.\r
\r
packs-fonts-confirm-action = Importați oricum\r
\r
packs-fonts-cancelled = Importul a fost anulat: { $name } conţine fonturi şi nu a fost copiat.\r
\r
screenshots-copy-image = Copiază imaginea\r
\r
screenshots-copy-path = Copiază calea\r
\r
screenshots-copied-image = Imagine copiată în clipboard.\r
\r
screenshots-copied-path = Calea copiată în clipboard.\r
\r
screenshots-open-folder = Deschide Dosar\r
\r
screenshots-copy-image-error = Captura de ecran nu este inca incarcata.\r
\r
screenshots-preview-unavailable = Previzualizare indisponibilă\r
\r
logs-copy-log = Copiază Log\r
\r
logs-copied-log = Jurnal copiat în clipboard.\r
\r
logs-empty-content = (fișier jurnal gol)\r
\r
logs-select-hint = Selectați un jurnal sau un raport de defecțiuni pentru a-i vedea conținutul.\r
\r
screenshots-delete-confirm-title = Ștergeți această captură de ecran?\r
\r
screenshots-delete-confirm = Elimină pentru totdeauna, { $name } din directorul de capturi de ecran.\r
\r
screenshots-deleted = Captură ecran ștearsă.\r
\r
edit-screenshots-title = Capturi ecran\r
\r
edit-screenshots-desc = Fiecare PNG in minecraft/screenshots, cel mai nou intai.\r
\r
edit-screenshots-loading = Se încarcă capturile de ecran…\r
\r
edit-screenshots-empty = Nicio captură de ecran încă — apasă F2 în joc pentru a captura unul.\r
\r
edit-open-screenshots = Deschide directorul de capturi de ecran\r
\r
edit-open-screenshots-title = Deschide directorul de capturi de ecran\r
\r
edit-logs-title = Jurnale\r
\r
edit-logs-desc = Jurnal fişiere în minecraft/loguri, cele mai noi primii. Live-ul de ieşire a jocului randează în consolă.\r
\r
edit-logs-loading = Se încarcă jurnalele…\r
\r
edit-logs-empty = Niciun fișier jurnal încă — după prima lansare apar jurnale.\r
\r
edit-open-log-title = Deschide acest fișier jurnal\r
\r
edit-open-console = Deschide consola\r
\r
edit-open-logs = Deschide folderul de loguri\r
\r
edit-open-logs-title = Deschide dosarul jurnalului\r
\r
edit-open-crash-reports = Rapoarte de defecțiuni\r
\r
edit-open-crash-reports-title = Deschide dosarul rapoartelor de eroare\r
\r
edit-settings-title = Setări de instanță\r
\r
edit-settings-desc = Aspect pe disc în această instanță.\r
\r
edit-name = Nume instanță\r
\r
edit-name-desc = Numele de afișare din rețea și din panoul de context; directorul rămâne pus.\r
\r
edit-game-folder = Dosar joc: { $path}\r
\r
edit-mods-folder = Dosar mod: { $path}\r
\r
edit-icon-title = Pictogramă instanță\r
\r
edit-icon-desc = Alege o iconiță de lansare grupată, o Twemoji sau o imagine personalizată.\r
\r
edit-change-icon = Schimbă pictograma…\r
\r
edit-export-title = Exportă\r
\r
edit-export-desc = Un .zip păstrează fiecare fişier verbatim. A . wpack este un pachet 7z de moduri, configurări, resurse și shader pachete - jurnale, rapoarte de erori și native sunt sărite.\r
\r
edit-export-zip = Exportă .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = Avertizare (Utilizatori avansați)\r
\r
edit-cleanroom-body = CleanroomMC rulează 1,12,2 pe Java modernă (21+). NU îl utilizați dacă nu înțelegeți cum funcționează - este predispus la prăbușiri și doar un subset limitat de mod-uri Forge îl suportă.\r
\r
edit-future = Redenumirea, schimbarea javei pe termen lung și schimbarea javei anulează terenul într-o etapă ulterioară; utilizează panoul de context pentru grupuri și copii.\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] este\r
       *[other] are\r
    } neinstalat încă - recomandat pentru profilul dvs. de accesibilitate. Se instalează automat dependențele necesare (de exemplu, Fabric API).\r
\r
edit-assist-install = Instalează Modurile de Accesibilitate Recomandate\r
\r
edit-assist-installing = Se instalează…\r
\r
edit-assist-installed = Moduri de accesibilitate instalate.\r
\r
## New instance wizard\r
\r
wizard-type-releases = Lansări\r
\r
wizard-type-snapshots = Instantanee\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = Experimente\r
\r
wizard-loader-none = Niciunul\r
\r
wizard-choose-icon = Alegeți o pictogramă de instanță\r
\r
wizard-change = Schimbă\r
\r
wizard-icon = Iconiță\r
\r
wizard-instance-name-version = Numele instanţei ({ $version})\r
\r
wizard-instance-name = Nume instanță\r
\r
wizard-group = Grup\r
\r
wizard-no-group = Niciun grup\r
\r
wizard-loading-versions = Se încarcă lista de versiuni…\r
\r
wizard-retry = Reîncercați\r
\r
wizard-type-release = Eliberează\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = Beta\r
\r
wizard-type-alpha = Alfa\r
\r
wizard-type-experiment = Experiment\r
\r
wizard-version = Versiune\r
\r
wizard-released = Lansat\r
\r
wizard-type = Tip\r
\r
wizard-latest = ultima\r
\r
wizard-no-versions = Nicio versiune nu corespunde acestui filtru.\r
\r
wizard-search = Căutare versiuni…\r
\r
wizard-shown = { $count } indicat\r
\r
wizard-types = Tipuri\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = Acest încărcător de mod nu este acceptat încă.\r
\r
wizard-no-loader = Niciun încărcător de mod nu este selectat.\r
\r
wizard-horizon-note = Model nativ Rust : lansează lumi vanilate fără Java, folosind magazinul de active verificat. Setați calea binară Horizon în setări > Horizon Engine înainte de prima lansare.\r
\r
wizard-cleanroom-title = Avertizare (Utilizatori avansați)\r
\r
wizard-cleanroom-body = CleanroomMC rulează 1,12,2 pe Java modernă (21+). NU îl utilizați dacă nu înțelegeți cum funcționează - este predispus la prăbușiri și doar un subset limitat de mod-uri Forge îl suportă.\r
\r
wizard-cleanroom-version = Cleanroom rulează doar Minecraft 1.12.2 - selectează acea versiune pentru a continua.\r
\r
wizard-legacy-warning = Tesatura moștenita ținteste Minecraft { $version } și mai veche; versiunile mai noi ar trebui să folosească Fabricația obișnuită.\r
\r
wizard-legacy-recommended = Minecraft { $version } predă ţesătura modernă - Tesatura moştenită este dispozitivul recomandat pentru ea.\r
\r
wizard-blind-notice = Notificare mod orb: lui Vanilla Minecraft încorporat îi lipsește navigarea 3D în lume și blocarea inspecției. Vă recomandăm să selectați țesătura sau Quilt cu acces Minecraft.\r
\r
wizard-a11y-mods = Moduri de accesibilitate\r
\r
wizard-a11y-installed = Instalat imediat după ce instanța este creată.\r
\r
wizard-a11y-qfapi = Dependențele se rezolvă prin QFAPI.\r
\r
wizard-loader-version = Versiunea încărcătorului\r
\r
wizard-loading-builds = Se încarcă compilările…\r
\r
wizard-build-placeholder = versiune (goală = cea mai recentă stabilă)\r
\r
wizard-build-unavailable = Lista de construcții indisponibilă - introduceți o versiune.\r
\r
wizard-latest-stable = Ultimul stabil\r
\r
wizard-unstable = (instabil)\r
\r
wizard-help = Ajutor\r
\r
wizard-help-title = Deschide proiectul README\r
\r
wizard-selected = Minecraft selectat { $version}\r
\r
wizard-pick = Alege o versiune pentru a continua\r
\r
wizard-create-title = Creaţi instanţa\r
\r
wizard-creating = Se creează…\r
\r
wizard-warning-icon = Instanţă creată, dar pictograma nu a putut fi aplicată: { $error}\r
\r
wizard-warning-group = Instanţă creată, dar grupul nu a putut fi stabilit: { $error}\r
\r
wizard-warning-group-append = Grupul nu a putut fi stabilit: { $error}\r
\r
wizard-warning-mod = Instanța creată, dar { $mod } nu a putut fi instalată: { $error}\r
\r
wizard-warning-mod-append = { $mod } nu a putut fi instalat: { $error}\r
\r
wizard-platforms-aria = Surse de instanță\r
\r
wizard-custom = Personalizat\r
\r
wizard-import = Importă\r
\r
wizard-import-title = Importă o arhivă de instanță\r
\r
wizard-import-filter = Arhiva instanței\r
\r
wizard-import-note = Inspectează un Prism/MultiMC sau CurseForge .zip, sau un .mrpack / .twpack, apoi alege numele instanţei şi grupul.\r
\r
wizard-import-url = Calea de arhivă sau URL-ul\r
\r
wizard-import-inspect = Inspectează\r
\r
wizard-import-inspecting = Inspectare…\r
\r
wizard-import-browse = Răsfoiește…\r
\r
wizard-import-source-required = Alegeți o arhivă sau lipiți mai întâi un URL.\r
\r
wizard-import-preview-hint = Inspectaţi o arhivă pentru a previzualiza formatul, versiunea Minecraft şi încărcare de mod.\r
\r
wizard-import-format-prism = Prism / MultiMC\r
\r
wizard-import-format-curseforge = CurseForge\r
\r
wizard-import-format-modrinth = Modrintă\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = Tesatura\r
\r
wizard-import-loader-quilt = Cilindru\r
\r
wizard-import-loader-forge = Forjare\r
\r
wizard-import-loader-neoforge = Tumori\r
\r
wizard-import-loader-legacyfabric = Țesătură moștenită\r
\r
wizard-import-loader-cleanroom = Curățare\r
\r
wizard-import-loader-horizon = Orizont\r
\r
wizard-import-entries = { $count } fişiere\r
\r
wizard-import-overrides = { $count } suprascrie\r
\r
wizard-import-missing-title = Moduri care necesită descărcare manuală\r
\r
wizard-import-missing-hint = Nici o cheie API CurseForge nu este configurată sau autorul blochează descărcările de la o parte la alta. Deschideți fiecare proiect în browser și plasați borcanele în folderul instanței.\r
\r
wizard-import-open-mod = Proiect deschis { $id}\r
\r
wizard-import-required = necesar\r
\r
wizard-import-success = Importat “{ $name}”.\r
\r
wizard-import-missing-status = { $count } mod(uri) necesită încă o descărcare manuală.\r
\r
wizard-import-finish = Terminare\r
\r
wizard-import-install = Importați instanța\r
\r
wizard-import-installing = Se importă…\r
\r
wizard-coming-soon = În curând\r
\r
wizard-soon = Curând\r
\r
wizard-refresh = Împrospătează\r
\r
wizard-refresh-versions-title = Reîncarcă lista de versiuni Minecraft\r
\r
wizard-refresh-loaders-title = Reîncarcă creațiile pentru mod-încărcător\r
\r
wizard-loader-none-label = Niciunul\r
\r
wizard-loader-neoforge = Tumori\r
\r
wizard-loader-horizon = Orizont (Rust)\r
\r
wizard-unsupported-short = neacceptat\r
\r
assist-minecraft-access-hint = Nucleu: cititor de ecran și navigare spațială 3D\r
\r
assist-sound-physics-hint = Opțional: acustică spațială și ecouri direcționale\r
\r
assist-echosight-hint = Radarul sonor direcțional și subtitrările prioritare\r
\r
assist-subtitles-hint = Marcaje de subtitrare direcțională în lume\r
\r
assist-visible-sound-hint = Evidențiere sunet în interiorul lumii\r
\r
assist-soundsight-hint = Amenințare vizuală și subtitrări îmbunătățite\r
\r
## Modrinth browser\r
\r
modrinth-title = Caută & Descarcă Moduri\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}\r
\r
modrinth-categories = Categorii\r
\r
modrinth-sort = Sortează\r
\r
modrinth-sort-relevance = Relevanță\r
\r
modrinth-sort-downloads = Cele mai descărcate\r
\r
modrinth-sort-updated = Actualizat recent\r
\r
modrinth-sort-newest = Cele mai noi\r
\r
modrinth-search = Căutare moduri Modrinth…\r
\r
browser-search-modrinth-mod = Căutare moduri Modrinth…\r
\r
browser-search-modrinth-resourcepack = Căutare Modrinth resurse pachete…\r
\r
browser-search-modrinth-shader = Caută umbrele modrinth…\r
\r
browser-search-curseforge-mod = Căutați modurile CurseForge…\r
\r
browser-search-curseforge-resourcepack = Căutare pachete de resurse CurseForge…\r
\r
browser-search-curseforge-shader = Caută umbrele curseForge…\r
\r
modrinth-searching = Se caută Modrinth…\r
\r
modrinth-type-to-search = Tastați pentru a căuta.\r
\r
modrinth-no-results = Niciun mod pentru MC { $version }{ $loader } nu se potriveşte cu “{ $query}”.\r
\r
modrinth-installed = instalat\r
\r
modrinth-queued = în așteptare\r
\r
modrinth-by = prin { $author } · { $downloads } descărcări\r
\r
modrinth-by-author = de { $author}\r
\r
modrinth-download-count = { $downloads } descărcări\r
\r
modrinth-unknown-author = necunoscut\r
\r
modrinth-select = Selectați un mod pentru a-l inspecta.\r
\r
modrinth-version = Versiune\r
\r
modrinth-loading-versions = Se încarcă versiunile…\r
\r
modrinth-latest = Ultimul ({ $version})\r
\r
modrinth-latest-compatible = Ultimele compatibile\r
\r
modrinth-no-mods = Niciun mod selectat\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] Mods\r
    } selectat\r
\r
modrinth-clear = Curăță\r
\r
modrinth-review = Revizuiește și confirmă…\r
\r
modrinth-review-title = Etape pentru fiecare mod de coadă plus dependențele necesare pentru confirmare\r
\r
modrinth-filters = Filtre\r
\r
modrinth-selected-version = Versiunea selectată\r
\r
modrinth-select-for-download = Selectați pentru descărcare\r
\r
modrinth-remove-from-queue = Elimină din coadă\r
\r
curseforge-key-required = Căutarea CurseForge are nevoie de cheia dvs API personală.\r
\r
curseforge-key-hint = Adaugă în Setări → Chei API sau instalează manual moduri: descarcă .jar în browser-ul tău, apoi folosește Adaugă în tab-ul Moduri.\r
\r
curseforge-install = Instalează\r
\r
curseforge-installed = Instalat { $name}.\r
\r
curseforge-imported = Importat { $name } în dosarul moduri.\r
\r
curseforge-blocked = Descărcare blocată\r
\r
curseforge-fallback-title = Este necesară descărcarea manuală\r
\r
curseforge-fallback-desc = { $name } este blocat pentru distribuție directă, astfel încât lansatorul nu îl poate descărca. Deschideți-l în browser pentru a descărca, apoi importați .jar descărcat.\r
\r
curseforge-open-browser = Deschide în browser\r
\r
curseforge-import-jar = Import descărcat .jar…\r
\r
modrinth-category-optimization = Optimizare\r
\r
modrinth-category-utility = Utilitar\r
\r
modrinth-category-library = Bibliotecă\r
\r
modrinth-category-worldgen = Generație mondială\r
\r
modrinth-category-accessibility = Accesibilitate\r
\r
modrinth-category-technology = Tehnologie\r
\r
modrinth-category-adventure = Aventură\r
\r
modrinth-category-decoration = Decorațiune\r
\r
modrinth-category-mobs = Mărfuri\r
\r
modrinth-category-equipment = Echipament\r
\r
modrinth-category-food = Mâncare\r
\r
modrinth-category-storage = Depozitare\r
\r
modrinth-category-transportation = Transporturi\r
\r
modrinth-category-game-mechanics = Mecanica jocului\r
\r
## Mod download review\r
\r
review-title = Confirmați descărcarea\r
\r
review-desc = Ești pe cale să descarci următoarele moduri - doar rândurile cu o verificare vor fi descărcate.\r
\r
review-resolving = Se rezolvă modurile și dependențele lor…\r
\r
review-mod = Mod\r
\r
review-version = Versiune\r
\r
review-file = Fişier\r
\r
review-source = Sursa\r
\r
review-size = Dimensiune\r
\r
review-required-by = necesare de { $mods}\r
\r
review-already-installed = deja instalat\r
\r
review-selection = selecția ta\r
\r
review-advisory = Sărit: { $note}\r
\r
review-empty = Coada este goală.\r
\r
review-downloading =\r
    Se descarcă { $count } { $count ->\r
        [one] fișier\r
       *[other] fișiere\r
    }…\r
\r
review-will-download = { $selected } din { $total } rânduri vor fi descărcate\r
\r
review-back = Înapoi\r
\r
review-confirm = Confirmați și descărcați\r
\r
review-confirm-button = Se descarcă…\r
\r
review-confirm-title = Descărcaţi fiecare fişier verificat (SHA-1 verificat) în folderul mods al acestei instanţe\r
\r
review-downloaded =\r
    Descărcat { $count } { $count ->\r
        [one] fişier moderator\r
       *[other] fişierele\r
    }.\r
\r
review-download-failed = Descărcare nereuşită: { $error}\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = Pachet de citire…\r
\r
install-instance-name = Nume instanță\r
\r
install-busy = Se instalează…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = Eliberează descărcările și suprascrierile pachetului într-o nouă instanță\r
\r
install-files = { $count } fişiere\r
\r
install-downloaded-title = { $downloads } descărcat, { $overrides } suprascrieri extrase\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (ultima stabilă)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = Pachet de citire…\r
\r
twpack-desc = Modurile navelor, configurările, pachetele de resurse și pachetele de shader - niciodată jurnale, rapoarte de eroare sau native. Fiecare cale de arhivă este validată înainte de extracție.\r
\r
twpack-import-busy = Se importă…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = Validează fiecare cale de arhivă, apoi extrage într-o nouă instanță\r
\r
twpack-entries = { $count } intrări\r
\r
## Icon picker\r
\r
icons-title = Pictogramă instanță\r
\r
icons-close = Inchide\r
\r
icons-close-aria = Închide selectorul de pictograme\r
\r
icons-sources-aria = Surse pictograme\r
\r
icons-tab-prism = Prism / Freesm\r
\r
icons-tab-legacy = Clasic (Freesm 32×32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = Imagine personalizată…\r
\r
icons-choose-aria = Alegeți o pictogramă de instanță\r
\r
icons-custom-desc = Alege un PNG, JPG, SVG, WEBP sau ICO de pe disc. Fișierul este copiat în directorul de instanță, astfel încât instanța rămâne autonomă.\r
\r
icons-copying = Se copiază…\r
\r
icons-choose-file = Alege fișierul…\r
\r
## Accent picker\r
\r
accent-builtin = încorporat\r
\r
accent-preset-title = { $name } accent\r
\r
accent-preset-aria = { $name } culoare accentuată\r
\r
accent-custom = Culoare accent personalizată\r
\r
accent-hex = Accent valoare hexazecimală\r
\r
accent-invalid = hex invalid\r
\r
accent-live = previzualizare în direct\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = Previzualizare 3D indisponibilă\r
\r
skin-outer-toggle = Comută stratul exterior de pălare/jachetă\r
\r
skin-outer = Strat extern: { $state}\r
\r
## Servers\r
\r
servers-title = Servere & P2P\r
\r
servers-new = Server nou\r
\r
servers-scanning = Se scanează serverele…\r
\r
servers-empty-title = Nu există încă servere locale\r
\r
servers-empty-body = Creează unul cu vrăjitorul — Vanilla, Hârtie, Purpur, Țesătură sau PumpkinMC ustativ.\r
\r
server-state-running = Rulează\r
\r
server-state-starting = Pornire\r
\r
server-state-stopping = Oprire\r
\r
server-state-stopped = Oprit\r
\r
server-connect = Conectare Minekube\r
\r
server-tunnel-active = Tunel activ\r
\r
server-waiting-endpoint = Aşteptare punct final…\r
\r
server-offline = Offline\r
\r
server-copy-share = Copiază link-ul de partajare\r
\r
server-start-tunnel = Începe să activezi tunelul\r
\r
server-reinstall-connect = (Re)instalați plugin-ul Conectare\r
\r
server-offline-notice = Notificare de server offline: Cu modul online=false, oricine se poate conecta folosind orice nume de utilizator sau spoof administrator.\r
\r
server-install-authme = Instalați AuthMeReîncărcate (Recomandat pentru serverele offline)\r
\r
server-graceful-stop = Oprire goală\r
\r
server-start = Pornire\r
\r
server-restart = Repornire\r
\r
server-open-folder = Deschide Dosar\r
\r
server-edit-properties = Editează proprietăți\r
\r
server-delete = Ștergere\r
\r
server-no-output = Nicio realizare încă — pornește serverul.\r
\r
server-console-running = comandă consolă…\r
\r
server-console-stopped = pornește mai întâi serverul\r
\r
server-props-aria = Editare proprietăți server\r
\r
server-props-title = Proprietăți server — { $id}\r
\r
server-props-saved = Proprietăți salvate - reporniți serverul pentru a aplica.\r
\r
server-action-failed = Acțiunea serverului a eșuat\r
\r
server-save-failed = Salvare eșuată\r
\r
server-authme-installed = AuthMeReîncărcate instalate în plugin-uri/.\r
\r
server-connect-installed = Plugin Minekube Connect instalat în plugin-uri/.\r
\r
server-share-copied = Distribuie adresa copiată - trimite-o prietenilor tăi!\r
\r
server-share-copy-failed = Copiere eșuată - selectați adresa manual.\r
\r
server-delete-title = Ștergeți serverul?\r
\r
server-delete-message = Acest lucru elimină directorul serverului și fiecare fișier din interior.\r
\r
server-created = Server { $name } creat.\r
\r
server-orphaned-badge = Orphaned (Running)\r
\r
server-kill-orphaned = Oprește Procesul Orphaned\r
\r
server-connect-status-disabled = Dezactivat\r
\r
server-connect-instructions = Prietenii se alătură pe internet prin intermediul adresei de partajare în timp ce serverul rulează — fără port în avans. Adresa arată ca yourname.connect.minekube.net.\r
\r
server-connect-enable = Activare conectare\r
\r
server-connect-disable = Dezactivare conectare\r
\r
server-connect-install = Instalare Plugin\r
\r
server-connect-remove = Elimină Conectare\r
\r
server-connect-enabled-toast = Minekube Connect activat - plugin-ul se instalează la următoarea pornire a serverului.\r
\r
server-connect-disabled-toast = Minekube Connect dezactivat.\r
\r
server-connect-removed = Plugin-ul Minekube Connect eliminat.\r
# server control panel\r
\r
servers-manage = Gestionează\r
\r
server-tab-console = Consolă\r
\r
server-tab-files = Fișiere\r
\r
server-tab-properties = Proprietăți\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = Backup-uri\r
\r
server-tab-network = Rețea\r
\r
server-metric-cpu = procesor\r
\r
server-metric-memory = Memorie\r
\r
server-metric-disk = Disc\r
\r
server-metric-uptime = Uptime\r
\r
server-metric-state = Județ\r
\r
server-metric-disk-hint = Dimensiunea totală a dosarului de server.\r
\r
server-address-label = Adresa serverului\r
\r
server-address-copied = Adresă server copiată.\r
\r
server-copy-address = Copiază adresa serverului\r
\r
server-props-native-hint = Serverele native își păstrează portul în Pumpkin.toml — doar portul serverului este aplicat aici.\r
\r
server-startup-preview = Comanda de pornire\r
\r
server-startup-memory-min = Memorie minimă (MiB)\r
\r
server-startup-memory-max = Memorie maximă (MiB)\r
\r
server-startup-port = Portul\r
\r
server-startup-jvm-flags = Steaguri JVM personalizate\r
\r
server-startup-jvm-hint = Separat prin spațiu; inserat înaintea steagurilor de memorie.\r
\r
server-startup-java = Cursa Java\r
\r
server-startup-java-hint = Blank alege cel mai bun auto-detectat runtime pentru versiunea serverului.\r
\r
server-startup-eula = Acceptare automată EULA\r
\r
server-startup-eula-hint = Scrie eula=true la pornire; off păstrează acceptarea așteptată până când editezi eula.txt.\r
\r
server-startup-running-block = Oprește serverul înainte de a-și edita pornirea.\r
\r
server-startup-saved = Startup salvat - aplicat la următorul început.\r
\r
server-files-name = Nume\r
\r
server-files-size = Dimensiune\r
\r
server-files-modified = Modificat\r
\r
server-files-new-folder = Dosar nou\r
\r
server-files-folder-name = Nume dosar\r
\r
server-files-folder-created = Dosar creat.\r
\r
server-files-upload = Încarcă fişiere\r
\r
server-files-uploaded = { $count } fişier(e) încărcate.\r
\r
server-files-archive = Arhivare selectate\r
\r
server-files-archived = Arhivat în { $name}\r
\r
server-files-delete-selected = Şterge cele selectate\r
\r
server-files-delete-confirm = Ștergeți { $count } intrările selectate?\r
\r
server-files-deleted = { $count } element(e) șters(e).\r
\r
server-files-not-editable = Numai configurările de text pot fi editate aici - utilizați folderul Open pentru alte fișiere.\r
\r
server-files-empty = Acest dosar este gol.\r
\r
server-files-editor-title = Editor de text\r
\r
server-files-unsaved = Modificări nesalvate\r
\r
server-files-discard = Renunțați\r
\r
server-files-saved = Fișier salvat.\r
\r
server-backups-desc = Backup-uri arhivează lumea şi configurările de identitate în directorul de copii de rezervă al serverului.\r
\r
server-backups-create = Creare copie de rezervă\r
\r
server-backups-created = Creat\r
\r
server-backups-created-toast = Backup creat.\r
\r
server-backups-empty = Nici o copie de rezervă încă.\r
\r
server-backups-restore = Restaurare backup?\r
\r
server-backups-restore-confirm = Restaurați { $name } peste fișierele serverului curente?\r
\r
server-backups-restored = Copie de rezervă restaurată - repornește serverul pentru a aplica.\r
\r
server-backups-delete-confirm = Ștergeți { $name}?\r
\r
server-network-connect-desc = Minekube Connect dă serverului o adresă de partajare publică. Activați-o în asistentul de creare.\r
\r
## New server wizard\r
\r
newserver-title = Server nou\r
\r
newserver-aria = Server nou\r
\r
newserver-step1 = Alege software-ul serverului.\r
\r
newserver-checking = Se verifică versiunile disponibile…\r
\r
newserver-cpu = Ținta gazdei CPU: { $target } — versiunile native se potrivesc cu ea ({ $label}).\r
\r
newserver-step2 = Alegeți versiunea pentru { $software}.\r
\r
newserver-fetching = Preluare versiuni…\r
\r
newserver-step3 = Nume, port și memorie.\r
\r
newserver-name = Nume server\r
\r
newserver-name-placeholder = Serverul Meu\r
\r
newserver-port = Portul\r
\r
newserver-memory = Memorie: { $min }-{ $max } MiB\r
\r
newserver-max-below-min = Memoria maximă este sub min - steagul este omis.\r
\r
newserver-step4 = Cine poate ajunge la server?\r
\r
newserver-local = Doar local\r
\r
newserver-local-desc = LAN și localhost — fără tunel.\r
\r
newserver-connect = Activează tunelul de conectare Minekube\r
\r
newserver-connect-desc = Prietenii se alătură pe internet fără redirecționarea portului (conect.minekube.com).\r
\r
newserver-offline = Mod offline (online-mode=false)\r
\r
newserver-offline-desc = Permite clienţi crăpati / terţi. TwilightMC recomandă AuthMeReîncărcat pentru aceste servere.\r
\r
newserver-offline-warning = Notificare Offline Server: Cu online-mode=false, oricine se poate conecta folosind orice nume de utilizator sau spoof administrator. Puteţi face un clic pe instalarea AuthMeReloaded de pe cardul server-ului după.\r
\r
newserver-create = Creează server\r
\r
newserver-creating = Se creează…\r
\r
newserver-next-networking = Următorul: Rețelele\r
\r
newserver-next = Următoarea\r
\r
newserver-back = Înapoi\r
\r
software-paper-note = Server Bukkit de înaltă performanță\r
\r
software-purpur-note = furculiţă de hârtie, configurabilitate maximă\r
\r
software-vanilla-note = Server oficial Mojang\r
\r
software-fabric-note = Încărcător de moduri ușor\r
\r
software-pumpkin-note = Server nativ multithreaded\r
\r
software-velocity-note = Proxy modern (fără lume)\r
\r
software-forge-note = Mod loader - auto-instalator\r
\r
software-neoforge-note = Încărcător de moduri, instalare automată\r
\r
software-steel-note = Server nativ, descărcare automată\r
\r
## BareBones gate\r
\r
barebones-title = Template-ul BareBones este necesar\r
\r
barebones-aria = Template-ul BareBones este necesar\r
\r
barebones-message = CleanroomMC necesită mod-uri cu șablon BareBones (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Legatură Scalară) pentru a porni în siguranță 1.12.2.\r
\r
barebones-install = Instalează mod-uri de nucleu din Modrinth — nu este necesară o cheie\r
\r
barebones-install-note = Fugue, MixinBooter, ConfigAnytime pentru 1.12.2 (forge)\r
\r
barebones-import = Import descărcat .zip…\r
\r
barebones-import-note = CurseForge pack zip (manifest.json + suprascrieri/)\r
\r
barebones-open = Deschide șablonul BareBones pe CurseForge\r
\r
barebones-open-note = Descarcă arhiva de acolo, apoi importă mai sus\r
\r
barebones-scalar = Moştenirea Scalar este doar CurseForge: instalarea cu un clic acoperă ceilalţi trei şi poarta trece fără ea.\r
\r
barebones-close = Inchide\r
\r
barebones-launch = Lansați 1.12.2\r
\r
barebones-installed =\r
    Instalat { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Moștenirea calară este doar CurseForge-ul și a fost omis - poarta este mulțumită fără ea. Importă arhiva completă cu BareBones dacă dorești și ea.\r
\r
barebones-imported =\r
    Importat { $name } { $version }: { $count } { $count ->\r
        [one] suprascrie fişierele\r
       *[other] de înlocuire\r
    }.\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] fișierul de moderare listat a fost\r
       *[other] fișierele de moderare listate au fost\r
    } nedescărcate - adaugă o cheie CurseForge API în Setări > API Keys pentru a le prelua automat.\r
\r
barebones-import-filter = Modul CurseForge\r
\r
barebones-import-title = Importați un modpack CurseForge\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = Plasați aici un .mrpack sau .twpack\r
\r
install-modpack-or-paste = sau lipiți traseul / URL-ul de mai jos\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack <unk> https://modrinth.com/…\r
\r
install-modpack-installing = Se instalează…\r
\r
install-modpack-install = Instalați .mrpack\r
\r
delete-title = Șterge instanța\r
\r
delete-body = Ștergeți { $name } și toate fișierele sale de joc?\r
\r
delete-move-trash = Mutare în «Gunoi»\r
\r
delete-move-trash-title = Mută folderul în .twilight-trash lângă root-ul instanțelor\r
\r
delete-permanently = Șterge definitiv\r
\r
delete-permanently-title = Elimină directorul de instanțe permanent\r
\r
prompt-rename-title = Redenumește instanța\r
\r
prompt-rename-message = Alegeți un nou nume de afișat pentru { $name}.\r
\r
prompt-rename-placeholder = Nume instanță\r
\r
prompt-rename-confirm = Redenumire\r
\r
dialog-export-instance = Exportă instanța\r
\r
dialog-export-twpack = Exportă instanța ca .twpack\r
\r
dialog-export-zip = Exportă instanța ca .zip\r
\r
filter-zip-archive = Arhiva poștală\r
\r
filter-twilight-pack = Ambalaj de răsucire\r
\r
filter-images = Imagini\r
\r
filter-mods = Moduri\r
\r
edit-add-mods-title = Adaugă mod-uri\r
\r
dev-warning-banner = Unsupported / Developer Mode: Unsigned developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, and --developer-single-player nu sunt suportate și pot corupe lumi sau pot salva la pauză.\r
\r
dev-copy-command-unredacted = Copiază comanda de lansare neredactată (conține tokeni)\r
\r
dev-copied-command-unredacted = Comanda de lansare neredactată copiată - păstrați-o privată.\r
\r
dev-unredacted-warning = Această comandă conține tokeni de sesiune live. Copiaz-o doar pentru depanare locală și nu o partajezi niciodată.\r
\r
dev-provenance = Provenţie\r
\r
settings-dev-horizon = Steaguri pentru dezvoltarea Orizont 2020\r
\r
settings-dev-horizon-desc = Aceste pavilioane afectează numai lansările Horizon (native Rust) și sunt injectate doar în timp ce Modul Dezvoltator este activat.\r
\r
settings-dev-horizon-offline = Set HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-rom-source / nesemnat)\r
\r
settings-dev-horizon-single-player = Treceți --dezvoltator-singur jucător\r
\r
settings-dev-horizon-allow-unsigned = Permite binare nestemate sau locale construite din surse Horizon\r
\r
settings-dev-rss = Procesul de lansare RSS\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = Ultimele faze de lansare\r
\r
settings-dev-phase-preflight = Prezborul\r
\r
settings-dev-phase-assets = Active\r
\r
settings-dev-phase-natives = Nativi\r
\r
settings-dev-phase-spawn = Intoarce\r
\r
settings-dev-phase-total = Total\r
\r
settings-dev-ms = { $value } ms\r
\r
settings-dev-no-launch = Nicio lansare măsurată încă.\r
\r
settings-dev-history = Istoricul lansării dezvoltatorului\r
\r
settings-dev-history-desc = Jurnal de proveniență rezervat pentru lansările făcute în Modul Dezvoltator.\r
\r
settings-dev-history-clear = Ștergeți istoricul\r
\r
settings-dev-history-clear-confirm = Ștergeți toate lansările de dezvoltatori înregistrate?\r
\r
settings-dev-history-cleared = Istoricul lansării dezvoltatorului a fost șters.\r
\r
settings-dev-history-empty = Nici o lansare de dezvoltatori înregistrată.\r
\r
settings-dev-history-flags = Semnalări\r
\r
settings-dev-config-redacted = Taste și jetoane sensibile sunt redactate automat.\r
\r
dev-mode-tap-hint = Apăsaţi { $remaining } de mai multe ori pentru a debloca modul dezvoltator.\r
\r
dev-mode-disabled = Modul Dezvoltator dezactivat.\r
\r
dev-mode-active = Mod dezvoltator\r
\r
dev-mode-badge = Dezvoltator\r
\r
settings-dev-master = Activează modul App Developer\r
\r
settings-dev-master-desc = Comutatorul principal pentru diagnostice, depanarea steagurilor și proveniența dezvoltatorilor de la Orizont Orizont 2020. Opriți-l ascunde imediat pe fiecare instrument de dezvoltare.\r
\r
about-brand-title = TwilightMC { $channel } v{ $version}\r
\r
about-workspace = Spațiu de lucru v{ $version}\r
\r
about-host = Gazda { $os } / { $arch}\r
\r
about-updates-title = Actualizări\r
\r
about-updates-desc = Actualizările sunt întotdeauna alegerea ta: TwilightMC nu polează niciodată un server în fundal și instalează nimic fără click-ul tău.\r
\r
about-updates-deferred = Un buton "Verifică actualizări" manual, conștient de canal, este pe foaia de parcurs pre-Beta. Până atunci, folosește pagina de lansări pentru a revizui etichetele și pentru a verifica sumele.\r
\r
about-update-channel = Canal de actualizare\r
\r
about-update-check = Verifică pentru actualizări\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = Versiunea curentă: { $version}\r
\r
about-update-latest = Ultimul pe { $channel }: { $tag}\r
\r
about-update-newer = O nouă versiune este disponibilă.\r
\r
about-update-current-ok = Sunteți la curent pe acest canal.\r
\r
about-update-open = Deschide pagina de lansare\r
\r
about-update-notes = Note de lansare\r
\r
about-update-error = Verificarea actualizării a eșuat: { $error}\r
\r
about-update-checksums = Verificați checksums.sha256 înainte de a rula orice versiune descărcată.\r
\r
about-channels-title = Prezentare canal\r
\r
about-channel-stable = Stabil\r
\r
about-channel-stable-desc = Partajări complet acceptate; erori repară terenul doar pe ultimul minor.\r
\r
about-channel-star = Stea (Beta)\r
\r
about-channel-star-desc = Înghețare completă funcțională de la ramura beta; doar repară erori și lustruiește pământul acolo.\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = Clădiri de previzualizare rapide; formatele și steagurile se pot schimba între versiuni.\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = Se rostogolește din principal și se înlocuiește pe fiecare tip de împingere; nu se paturează niciodată.\r
\r
about-ecosystem-title = Ecosistem și suport\r
\r
about-link-issues = Raportează o eroare\r
\r
about-link-crowdin = Traduceri Crowdin\r
\r
about-link-cas = twilight-cas la crates.io\r
\r
about-link-discord = Comunitatea Discord\r
\r
about-support-title = Sprijin voluntar\r
\r
about-support-desc = TwilightMC este gratuit, fără publicitate și fără telemezie: cosmeticele nu sunt vândute niciodată. Contribuțiile Ko-fi sunt voluntare și merg către viitoarele costuri de semnare a codului.\r
\r
about-security-title = Securitate și licențiere\r
\r
about-security-desc = Binare nu sunt semnate. Verificați descărcările pentru checksums.sha256 și reproduceți-le din fluxurile publice de lucru GitHub Acțiuni înainte de a rula.\r
\r
about-license-desc = Licențe pe mai multe niveluri: lăzile de utilități (inclusiv twilight-cas) sunt Apache-2.0; cratimele de lansare și cele de aplicații sunt AGPL-3.0-sau-later\r
\r
about-credits-desc = Credite: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin și Twitter Twemoji (CC-BY 4.0); mulțumită cheryy_on_top și mimoji pentru inspirația de accesibilitate Blind/Deaf.\r
\r
about-credits-discord = Discord, Sabatank\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = Descarcă automat Java\r
\r
settings-java-autodownload-desc = Descarcă un JDK/JRE verificat de la vânzătorii oficiali în directorul Java Runtimes configurat. Sumele publicate sunt verificate înainte de extracție.\r
\r
java-download-major = Versiunea Java\r
\r
java-download-action = Descarcă & Instalează\r
\r
java-download-working = Se descarcă Java { $major}.\r
\r
java-download-done = Instalat Java { $major }: { $path}\r
\r
java-download-error = Descărcare nereuşită: { $error}\r
\r
## Launcher Home\r
\r
settings-crash-title = Rapoarte anonime de defecțiuni\r
\r
settings-crash-desc = În mod implicit. Nimic nu este colectat sau trimis în fundal. Un accident deschide o previzualizare a raportului redactat și decideți dacă îl copiați, deschideți o problemă sau trimiteți-o.\r
\r
settings-crash-enabled = Activează previzualizarea rapoartelor de defecțiuni\r
\r
settings-crash-prompt = Întreabă înainte de a trimite un raport de eroare\r
\r
settings-crash-endpoint = Criteriul raportului\r
\r
settings-crash-endpoint-hint = Criteriu final opțional HTTPS folosit de butonul Trimitere.\r
\r
settings-crash-saved = Setări raport de eroare salvate.\r
\r
crash-title = Raport de defecțiuni (anonimizat)\r
\r
crash-warning = Examinați fiecare linie de mai jos. Nimic nu este trimis decât dacă faceți clic pe Trimitere.\r
\r
crash-no-endpoint = Nici un criteriu configurat - copiați raportul sau deschideți o problemă în schimb.\r
\r
crash-disable = Nu întreba din nou\r
\r
crash-copy = Copiază raportul\r
\r
crash-copied = Copiat în clipboard.\r
\r
crash-issues = Deschide trackerul de probleme\r
\r
crash-send = Trimite raport\r
\r
## Developer debug protocol\r
\r
crash-sending = Se trimite…\r
\r
crash-sent = Raport trimis.\r
\r
crash-error = Trimitere eșuată: { $error}\r
\r
crash-close = Inchide\r
\r
header-back-home = Înapoi la Acasă\r
\r
nav-back-home-title = Înapoi la domiciliu\r
\r
client-oneclient-attribution = Modpack comunitar de Polyfrost • Preluat prin Modrinth\r
\r
client-oneclient-attribution-polyfrost = Modpackuri comunitare de Polyfrost • Preluate din CDN polifrost\r
\r
client-oneclient-mc-version = Versiune Minecraft\r
\r
client-oneclient-fetching = Se preiau versiunile OneClient…\r
\r
client-oneclient-fetching-detail = Se citește catalogul semnat din Modrinth\r
\r
client-oneclient-refresh = Reîmprospătează catalogul OneClient\r
\r
client-oneclient-empty = Nicio versiune OneClient disponibilă momentan.\r
\r
client-oneclient-install = Instalare & Lansare\r
\r
client-oneclient-installing = Se instalează…\r
\r
client-oneclient-update = Actualizare & Lansare\r
\r
client-oneclient-installed = Instalat { $name}\r
\r
client-twilightmc-client-title = Modul Client TwilightMC\r
\r
client-twilightmc-client-desc = Optimizare oficială vanilla+ și suită HUD\r
\r
client-twilightmc-client-coming-soon = În curând\r
\r
## Accounts\r
\r
settings-wallpaper = Fundal\r
\r
settings-wallpaper-desc = Arată un fundal în spatele lansatorului: alege o scenă cu un pachet sau folosește propria imagine.\r
\r
settings-wallpaper-none = Fără tapet\r
\r
settings-wallpaper-custom = Imagine personalizată\r
\r
settings-wallpaper-choose-image = Alege imaginea\r
\r
settings-wallpaper-remove = Elimină tapet\r
\r
settings-wallpaper-dim = Puterea suprapunerii\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = Dusk\r
\r
settings-wallpaper-preset-ocean = Ocean\r
\r
settings-wallpaper-preset-forest = Pădure\r
\r
settings-emoji-pack = Pachet emotigrame\r
\r
settings-emoji-pack-desc = Lucrările de artă folosite pentru emoji în lansator. Glicurile lipsă se întorc la Twemoji.\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Twitter artwork · valoarea implicită\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = Google artwork · culoare plată\r
\r
emoji-pack-fluent-3d = Fluent 3D\r
\r
emoji-pack-hint-fluent-3d = Microsoft artoperă · lucire 3D\r
\r
emoji-pack-fluent-color = Culoare Fluent\r
\r
emoji-pack-hint-fluent-color = Microsoft artwork · culoare plată\r
\r
emoji-pack-fluent-flat = Fluent plat\r
\r
emoji-pack-hint-fluent-flat = Microsoft artwork · minim apartament\r
\r
emoji-pack-fluent-high-contrast = Contrast ridicat Fluent\r
\r
emoji-pack-hint-fluent-high-contrast = Opţiunea de artă Microsoft · contrast îndrăzneţ\r
\r
cas-stats-reflinks = Reflinks: { $count}\r
\r
cas-stats-hardlinks = Hardlinks: { $count}\r
\r
cas-stats-junctions = Juncsuri: { $count}\r
\r
cas-stats-symlinks = Symlinks: { $count}\r
\r
cas-stats-copies = Copii: { $count}\r
\r
server-tab-overview = Prezentare generală\r
\r
server-tab-analytics = Analize\r
\r
server-tab-filesystem = Sistem de fişiere\r
\r
server-tab-snapshots = Instantanee\r
\r
server-tab-schedules = Programări\r
\r
server-tab-resources = Resurse\r
\r
server-tab-settings = Setări\r
\r
server-tab-activity = Activitate\r
\r
server-overview-loader = Încărcător\r
\r
server-overview-software = Soft\r
\r
server-overview-version = Versiune\r
\r
server-overview-java = Cursa Java\r
\r
server-overview-java-auto = Auto-detectat\r
\r
server-overview-port = Portul\r
\r
server-overview-disk-of = din { $total}\r
\r
server-overview-recent = Ultima activitate\r
\r
server-overview-no-activity = Nicio activitate înregistrată încă.\r
\r
server-analytics-desc = Mostre live în timp ce serverul rulează; istoria este păstrată pentru această sesiune.\r
\r
server-analytics-cpu = procesor\r
\r
server-analytics-memory = Memorie (MiB)\r
\r
server-analytics-disk = Disc\r
\r
server-analytics-uptime = Uptime\r
\r
server-analytics-samples = { $count } mostre\r
\r
server-analytics-avg = medie\r
\r
server-analytics-peak = vârf\r
\r
server-analytics-session = sesiune\r
\r
server-analytics-empty-title = Încă nu există eșantioane\r
\r
server-analytics-empty = Porniți serverul pentru a colecta mostre live CPU, memorie, disc și upgrade.\r
\r
server-snapshots-desc = snapshot-uri ușoare \`snapshots/\` poze la timp (versiune, dimensiune, marime, timestamp, notă, difuză); distincte de \`backups/\`.\r
\r
server-snapshots-create = Creare imagine\r
\r
server-snapshots-created-toast = Instantaneu creat.\r
\r
server-snapshots-empty = Nici un instantaneu încă.\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = Restaurați { $name } peste fișierele serverului curente?\r
\r
server-snapshots-restored = Instantaneu restaurat - repornește serverul pentru a aplica.\r
\r
server-snapshots-delete-confirm = Ștergeți { $name}?\r
\r
server-schedules-desc = Sarcini recurente pe care lansatorul rulează în timp ce serverul rulează.\r
\r
server-schedules-add = Adaugă program\r
\r
server-schedules-empty = Nici o programare încă.\r
\r
server-schedules-action = Acțiune\r
\r
server-schedules-command = Trimite comanda consolă\r
\r
server-schedules-snapshot = Crează instantaneu\r
\r
server-schedules-restart = Reporniți serverul\r
\r
server-schedules-command-label = Comandă Console\r
\r
server-schedules-interval = La fiecare (secunde)\r
\r
server-schedules-interval-hint = Minim 10 secunde.\r
\r
server-schedules-enabled = Activat\r
\r
server-schedules-run-now = Rulează acum\r
\r
server-schedules-executed = Programare executată.\r
\r
server-schedules-created = Programare adăugată.\r
\r
server-schedules-deleted = Planificare eliminată.\r
\r
server-schedules-needs-command = Introdu comanda consolei pentru a trimite.\r
\r
server-schedules-never = Niciodată\r
\r
server-schedules-on = Activat\r
\r
server-schedules-off = Dezactivat\r
\r
server-schedules-toggle = Comută acest program\r
\r
server-schedules-delete-confirm = Ștergeți programul { $action}?\r
\r
server-schedules-col-action = Acțiune\r
\r
server-schedules-col-interval = Interval\r
\r
server-schedules-col-last = Ultima execuție\r
\r
server-schedules-col-state = Județ\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = Programează doar foc în timp ce serverul rulează.\r
\r
server-resources-desc = Configurare vizuală a serverului și plugin-uri/moduri instalate.\r
\r
server-resources-config = Configurare server\r
\r
server-resources-port = Portul\r
\r
server-resources-max-players = Max jucători\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = Probleme\r
\r
server-resources-gamemode = Gamemode\r
\r
server-resources-online-mode = Mod online\r
\r
server-resources-online-hint = Modul online respinge clienții neautentificați. Dezactivarea are nevoie de AuthMeReloade.\r
\r
server-resources-saved = Configurație salvată - repornește serverul pentru a aplica.\r
\r
server-resources-content = Plugin-uri și moduri\r
\r
server-resources-content-empty = Nici un fișier .jar încă instalat.\r
\r
server-resources-content-hint = Comută un borcan pentru a-l activa sau dezactiva; importă borcane reale pentru a adăuga conținut.\r
\r
server-resources-import = Importă .jar\r
\r
server-resources-imported = { $count } borcan(e) importat.\r
\r
server-resources-enabled = Activat\r
\r
server-resources-disabled = Dezactivat\r
\r
server-resources-folder = Dosar\r
\r
server-settings-identity = Identitatea serverului\r
\r
server-settings-name = Nume server\r
\r
server-settings-name-hint = Redenumirea muta folderul serverului - opriți mai întâi serverul.\r
\r
server-settings-rename = Redenumire\r
\r
server-settings-renamed = Server redenumit.\r
\r
server-settings-maintenance = Mentenanţă\r
\r
server-settings-auto-eula = Acceptare automată EULA\r
\r
server-settings-auto-eula-hint = Scrie eula=true la fiecare început.\r
\r
server-settings-orphan-none = Niciun proces orfan.\r
\r
server-settings-orphan-clean = Curăță orfanul\r
\r
server-settings-danger = Zona de pericol\r
\r
server-settings-delete-hint = Elimină directorul serverului şi fiecare fişier din el.\r
\r
server-activity-desc = Jurnal de audit persistent al acțiunilor de lansare pentru acest server (ultimele 200 de intrări).\r
\r
server-activity-empty = Nicio activitate înregistrată încă.\r
\r
server-activity-col-time = Timp\r
\r
server-activity-col-event = Eveniment\r
\r
server-activity-col-detail = Detaliu\r
\r
server-activity-refresh = Împrospătează\r
\r
server-activity-started = Server pornit\r
\r
server-activity-stopped = Server oprit\r
\r
server-activity-killed = Server oprit\r
\r
server-activity-orphan_cleaned = Curățat pe orfan\r
\r
server-activity-command = Comandă trimisă\r
\r
server-activity-snapshot_created = Instantaneu creat\r
\r
server-activity-snapshot_restored = Instantaneu restaurat\r
\r
server-activity-file_modified = Fișier modificat\r
\r
server-activity-file_uploaded = Fişier încărcat\r
\r
server-activity-schedule_executed = Programare executată\r
\r
server-activity-schedule_failed = Planificare eșuată\r
\r
server-activity-renamed = Server redenumit\r
\r
server-activity-eula = Setarea EULA s-a schimbat\r
\r
about-link-tangled = Oglindă blocată (numai citire)\r
\r
about-credits-emoji = Emoji-uri: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) şi Twitter Twemoji (CC-BY 4.0).\r
\r
settings-java-autodownload-open = Autodescarcă Java...\r
\r
java-download-vendor = Furnizor\r
\r
java-download-image-type = Tip pachet\r
\r
nav-home = Acasă\r
\r
page-home-title = Acasă\r
\r
page-home-subtitle = Biblioteca ta dintr-o privire\r
\r
home-eyebrow = Lansator TwilightMC\r
\r
home-welcome = Bine ați revenit, { $name}\r
\r
home-welcome-guest = Bine ai venit la TwilightMC\r
\r
home-resume-hint = Ultima dumneavoastră sesiune: { $name}\r
\r
home-resume-empty = Alege o instanță pentru a începe să joci\r
\r
home-resume-title = Lansați cea mai recentă instanță redată\r
\r
home-resume = Reluați ultima dată jucată\r
\r
home-recent = Sari înapoi în\r
\r
home-open-library = Deschide biblioteca\r
\r
home-play = Redare\r
\r
home-open = Deschideți\r
\r
home-open-title = Deschide dosarul instanței\r
\r
home-never-played = Nu s-a jucat niciodată\r
\r
home-playtime-minutes = { $count } min redat\r
\r
home-playtime-hours = { $count } h redat\r
\r
home-no-recent = Nici o instanţă redată recent. Adaugă una din bibliotecă pentru a începe.\r
\r
home-discover = Descoperă pe Modrinth\r
\r
home-discover-desc = Proiecte comunitare populare, preluate la cerere. Fără reclame, fără sponsori.\r
\r
home-filter-mods = Moduri\r
\r
home-filter-modpacks = Modpackuri\r
\r
home-discover-loading = Se încarcă proiectele…\r
\r
home-discover-offline = Offline – Modrinth nu a putut fi atins.\r
\r
home-discover-empty = Nimic nu trenează chiar acum.\r
\r
home-retry = Reîncercați\r
\r
home-install = Instalează\r
\r
home-installed = Instalat { $name}\r
\r
home-need-instance = Creați mai întâi o instanță, apoi instalați mod-uri de pe Acasă.\r
\r
home-view-project = Vizualizare\r
\r
home-system = Instantaneu sistem\r
\r
home-servers-card = Servere & P2P\r
\r
home-servers-card-desc = Gestionează-ți serverele și conexiunile cu partenerii\r
\r
home-cas-card = Spațiu CAS salvat\r
\r
home-cas-card-desc = { $size } în link-ul partajat\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = Doar modul dezvoltator. Aceste puncte finale expun starea locala a lansatorului - legati-le la localhost si necesita o cheie API inainte de a le expune oriunde.\r
\r
settings-dev-debug-http-plain-warning = HTTP simplu: traficul nu este criptat.\r
\r
settings-dev-debug-no-auth-warning = Nu sunt setate chei API: fiecare apelant local este de încredere.\r
\r
settings-dev-debug-http-enabled = Activează HTTP debug endpoint\r
\r
settings-dev-debug-protocol-port = Portul\r
\r
settings-dev-debug-http-tls = Folosește TLS\r
\r
settings-dev-debug-http-bind = Legat implicit la 127.0.0.1.\r
\r
settings-dev-debug-mcp-enabled = Activare obiectiv MCP\r
\r
settings-dev-debug-mcp-port = Portul MCP\r
\r
settings-dev-debug-mcp-bind = Legat implicit la 127.0.0.1.\r
\r
settings-dev-debug-require-key = Necesită API key\r
\r
settings-dev-debug-no-key = Nicio cheie generată\r
\r
settings-dev-debug-generate-key = Generare cheie\r
\r
settings-dev-debug-clear-key = Curăță\r
\r
settings-dev-debug-copy-key = Copiază\r
\r
settings-dev-debug-cert = Certificat\r
\r
settings-dev-debug-cert-pending = încă nu este generat\r
\r
settings-dev-debug-copy-cert = Copiază calea\r
\r
settings-dev-debug-scopes = Sferă de citire\r
\r
settings-dev-debug-copy-mcp = Copiază configurația MCP\r
\r
settings-dev-debug-protocol-refresh = Împrospătează\r
\r
settings-dev-debug-protocol-export = Urmărirea exportului\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = Nici un eveniment de depanare capturat încă.\r
\r
settings-dev-debug-key-generated = Cheie API generată.\r
\r
settings-dev-debug-copied = Copiat în clipboard.\r
\r
## Packs\r
\r
packs-delete-title = Eliminaţi { $name}\r
\r
wizard-modrinth-packs = Modpackuri Modpackuri\r
\r
wizard-modrinth-search = Căutare modpackuri Modrinth…\r
\r
wizard-technic-packs = Modpackuri Technic\r
\r
wizard-technic-search = Căutați modpackuri Technic…\r
\r
wizard-atlauncher-packs = Modpackuri ATLauncher\r
\r
wizard-atlauncher-search = Caută modpackuri ATLauncher…\r
\r
wizard-atlauncher-loading = Se încarcă modpackurile ATLauncher…\r
\r
wizard-atlauncher-empty = Niciun modpacks de ATLauncher nu se potrivește cu această căutare.\r
\r
wizard-atlauncher-mc = Minecraft { $version}\r
\r
wizard-ftb-title = Hrana Bestia\r
\r
wizard-ftb-import-only = Pachetele FTB sunt doar pentru import. Descărcați pachetul cu aplicația FTB sau din feed-the-beast. om, apoi importă arhiva aici. TwilightMC nu folosește o cheie FTB API.\r
\r
wizard-ftb-import-action = Importă un pachet FTB\r
\r
wizard-pack-version = Versiune\r
\r
wizard-pack-install = Instalează\r
\r
wizard-pack-installing = Se instalează…\r
\r
settings-services-pastebin = Serviciu astebin\r
\r
settings-services-pastebin-desc = Log-ul opțional / crash upload & share. Tipul, URL-ul de bază și token-ul sunt perpetuate; URL-ul bazei necompletate utilizează serviciul implicit.\r
\r
settings-pastebin-type = Lipiți tipul de serviciu\r
\r
settings-pastebin-base-url = URL de bază\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = opţional\r
\r
settings-services-servers = Servere de servicii\r
\r
settings-metadata-server = Server metadate\r
\r
settings-metadata-server-desc = URL-ul de bază meta v1 personalizat; gol = implicit Mojang/Prism/Freesm failover chain.\r
\r
settings-assets-server = Server de active\r
\r
settings-fml-libraries-server = Server Biblioteci FML moștenite\r
\r
settings-fml-libraries-server-desc = Custom Legacy Forge/FML libraries base URL (Minecraft 1.5.2 și mai devreme); necompletat = implicit.\r
\r
settings-user-agent = Agent utilizator\r
\r
settings-use-default = Foloseste Implicit\r
\r
settings-services-api-keys = Chei API\r
\r
settings-msa-client-id = Autentificare Microsoft (ID client MSA MSA\r
\r
settings-msa-client-id-desc = Suprascriere personalizată; necompletat = implicit inclus.\r
\r
settings-modrinth-token = Modrinth (Modrinth Token)\r
\r
settings-modrinth-token-placeholder = token personal opțional\r
\r
settings-modrinth-token-desc = Token personal opțional atașat prin Autorizare când este configurat; necompletat = keyless. Nu se mai afișează niciodată după salvare.\r
\r
settings-technic-key = Technic (Technic API / Cheie Platformă)\r
\r
settings-technic-api-base = URL bază API Technic\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = Servicii salvate.\r
\r
wizard-curseforge-packs = Modpackuri CurseForge\r
\r
wizard-curseforge-search = Căutare modpackuri CurseForge…\r
\r
wizard-curseforge-keyless = CurseForge are nevoie de o cheie API și a activat integrarea. Configurați-o în Setări -> Servicii -> Chei API -> CurseForge.\r
\r
wizard-curseforge-manual-fallback = Deschide în browser pentru a descărca manual\r
\r
worlds-browse-curseforge = Caută Lumi CurseForge\r
\r
worlds-curseforge-title = Lumi CurseForge\r
\r
worlds-curseforge-notice = CurseForge worlds are nevoie de CurseForge activat + o cheie API. Dacă o lume este blocată pentru distribuție, deschideți-o în browser și importați manual.\r
\r
worlds-curseforge-install = Instalează\r
\r
worlds-curseforge-blocked = Blocat pentru distribuție\r
\r
worlds-curseforge-installed = CurseForge world instalat.\r
\r
settings-pastebin-type-custom = Personalizat\r
\r
platform-custom = Personalizat\r
\r
platform-import = Importă\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = CurseForge\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = Modrintă\r
\r
platform-technic = Tehnică\r
\r
loader-none = Niciunul\r
\r
loader-neoforge = Tumori\r
\r
loader-forge = Forjare\r
\r
loader-fabric = Tesatura\r
\r
loader-quilt = Cilindru\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = Curățare\r
\r
loader-legacy-fabric = Țesătură moștenită\r
\r
loader-horizon = Orizont (Rust)\r
\r
browse-search-worlds-curseforge = Caută lumi CurseForge.\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}\r
\r
browse-worlds-filter = Doar descărcabile\r
\r
browse-worlds-no-downloadable = Lumile descărcabile nu corespund acestui filtru.\r
\r
browse-worlds-searching = Se caută curseForge.\r
\r
browse-worlds-files-loading = Se încarcă fișierele lumii.\r
\r
browse-worlds-select = Selectează o lume pentru a o inspecta.\r
\r
browse-worlds-files-empty = Nici un fișier listat pentru această lume.\r
\r
browse-worlds-file-version = Fişier mondial\r
\r
browse-worlds-download-install = Descarcă & Instalează Lumea\r
\r
browse-worlds-installing = Instalarea lumii.\r
\r
browse-worlds-blocked-fallback = Această lume este blocată pentru distribuție. Deschideți pagina sa de CurseForge în browser pentru a o descărca manual.\r
\r
browse-worlds-open-page = Deschide pagina CurseForge\r
\r
browse-worlds-file-meta = MC { $versions } - { $date}\r
\r
browse-worlds-blocked-file = Blocat pentru distribuție\r
\r
download-stage-downloading = Descărcare\r
\r
download-stage-installing = Instalare\r
\r
download-stage-resolving = Rezolvare\r
\r
download-stage-extracting = Extragere\r
\r
edit-components-loader-version = Versiunea Loader: { $version}\r
\r
edit-components-loader-latest = ultima stabilă\r
\r
edit-loader-title = Schimbă mod încărcător\r
\r
edit-loader-desc = Actualizează metadatele acestei instanţe. Artefactele de căutare sunt descărcate la lansare; nu sunt copiate fişiere acum.\r
\r
edit-loader-horizon-note = Orizont este un motor Rust nativ și nu poate fi schimbat de aici.\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = Versiunea încărcătorului (necompletată = ultima stabilă)\r
\r
edit-loader-save = Aplică încărcătorul\r
\r
edit-loader-saving = Aplicare.\r
\r
edit-loader-saved = Mod loader actualizat.\r
\r
edit-vanilla-title = Nu este instalat niciun încărcător de mod\r
\r
edit-vanilla-desc = Instanțele Vanilla și Horizon nu pot rula mod-uri. Instalați Fabric, Quilt, Forge, NeoForge sau un alt înzestrat cu componente de versiune, apoi reveniți pentru a adăuga mod-uri.\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = Instalează un mod de încărcare înainte de a descărca mod-uri.\r
\r
edit-show-incompatible = Arată incompatibil\r
\r
edit-sort-enabled = Activat\r
\r
edit-sort-name = Nume\r
\r
edit-sort-version = Versiune\r
\r
edit-sort-size = Dimensiune\r
\r
edit-sort-modified = Modificat\r
\r
edit-mods-no-match = Niciun mod instalat nu se potrivește cu acest filtru.\r
\r
edit-mod-actions = Acțiuni\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = Activat\r
\r
edit-mod-disabled = Dezactivat\r
\r
edit-mod-description-empty = Metadatele acestui mod nu conțin descriere.\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = Fişier\r
\r
edit-mod-incompatible-badge = Incompatibil\r
\r
edit-mod-incompatible-version = Acest mod nu a fost construit pentru Minecraft { $version}.\r
\r
edit-select-mod-hint = Selectați un mod pentru a inspecta metadatele sale și activați, dezactivați sau ștergeți-l.\r
\r
edit-view-configs = Vizualizare configurări\r
\r
edit-view-configs-title = Deschide folderul de configurare al instanței\r
\r
mod-show-incompatible = Arată incompatibil\r
\r
mod-incompatible = Incompatibil\r
\r
mod-incompatible-title = Versiune incompatibilă\r
\r
mod-incompatible-confirm = Această versiune nu se potrivește cu versiunea de Minecraft a instanței. Instalați-o oricum?\r
\r
mod-install-anyway = Instalează oricum\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = Unele moduri nu au putut fi descărcate automat\r
\r
curse-blocked-explain = Aceste moduri CurseForge sunt blocate pentru distribuția de terțe părți sau nu au putut fi rezolvate. Descărcați-le în browser-ul dvs., apoi TwilightMC instalează automat borcane care se potrivesc cu jaruri în minecraft/moduri.\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = Deschideți\r
\r
curse-blocked-open-all = Deschide tot\r
\r
curse-blocked-downloads-watcher = Urmăriți directorul de descărcări pentru potrivirea fișierelor .jar\r
\r
curse-blocked-watching = Se urmăresc descărcările\r
\r
curse-blocked-installed = Instalat\r
\r
curse-blocked-still-missing = Încă lipsește\r
\r
curse-blocked-exact-url = URL de descărcare exact\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = Date de securitate pe Modgrade\r
\r
modgrade-view-page = Vezi în modul\r
\r
modgrade-confirmed-malware = Confirmare malware\r
\r
modgrade-warning = Avertizare de securitate\r
\r
modgrade-blocked-download = Descărcare blocată: malware confirmat pe această platformă\r
\r
modgrade-not-checked = Nu este verificat\r
\r
modgrade-offline = Offline: folosind datele de securitate din cache\r
\r
modgrade-feed-enabled = Flux malware pentru modgrade (offline, zero telemetry)\r
\r
modgrade-live-lookup-enabled = Modgrade live project lookup (opt-in)\r
\r
modgrade-settings-section = Securitate Modgrade\r
\r
settings-instances-source = Sursă director instanță\r
\r
settings-instances-source-twilightmc = Directorul TwilightMC\r
\r
settings-instances-source-prism = Dosar Prism / MultiMC\r
\r
settings-instances-source-freesm = Director Freesm\r
\r
settings-instances-source-auto = Auto (preferă Prism/Freesm)\r
\r
dialog-export-mrpack = Exportă modrinth pachet\r
\r
filter-mrpack = Modrinth pack (.mrpack)\r
\r
edit-export-mrpack = Exportă .mrpack\r
\r
settings-unlocked-secrets = Secrete deblocate\r
\r
settings-unlocked-secrets-desc = Teme secrete pe care le-ați descoperit.\r
\r
settings-secret-theme = Temă secretă\r
\r
easter-egg-unlocked = Temă secretă deblocată: { $name}\r
\r
badapple-title = Aplicație greșită!!\r
\r
badapple-play = Redare\r
\r
badapple-pause = Întrerupeți\r
\r
badapple-reset = Reset\r
\r
badapple-close = Inchide\r
\r
badapple-canvas-label = Animație greșită din siluete Apple\r
\r
badapple-note = Un tribut monocrom de silhouette. Nici un audio nu este grupat.\r
\r
theme-preset-christmas-dark = Craciun închis\r
\r
theme-preset-christmas-light = Lumină de Crăciun\r
\r
settings-seasonal-theme = Temă sezonieră (Crăciun automat în decembrie)\r
\r
settings-seasonal-theme-desc = Comutați automat la întuneric sau lumină de Crăciun în decembrie.\r
\r
settings-seasonal-enabled = Temă sezonieră activată.\r
\r
settings-seasonal-disabled = Temă sezonieră dezactivată.\r
\r
settings-december-banner = E decembrie — încearcă Crăciun întunecat / Lumină?\r
\r
settings-december-apply = Aplică tema Crăciunului\r
\r
settings-december-dismiss = Renunţaţi\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = Se încarcă componentele.\r
\r
vc-filter-placeholder = Filtrează componentele.\r
\r
vc-col-name = Nume\r
\r
vc-col-version = Versiune\r
\r
vc-col-type = Tip\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = Materii intermediare\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = Personalizat\r
\r
vc-badge-custom = Personalizat\r
\r
vc-badge-disabled = Dezactivat\r
\r
vc-toggle-enabled = Comutare activată\r
\r
vc-saved = Componentă salvată.\r
\r
vc-removed = Componentă eliminată.\r
\r
vc-customized = Componenta personalizată într-un plasture local.\r
\r
vc-reverted = Plasture local inversat.\r
\r
vc-version-changed = Versiune setată ca { $version}.\r
\r
vc-patch-saved = Patch salvat.\r
\r
vc-added = Componentă adăugată.\r
\r
vc-jarmod-added = Mod borcan adăugat.\r
\r
vc-install-loader = Instalează încărcătorul...\r
\r
vc-change-version = Schimbă versiunea...\r
\r
vc-move-up = Mută în sus\r
\r
vc-move-down = Mută jos\r
\r
vc-remove = Elimină\r
\r
vc-customize = Personalizare\r
\r
vc-revert = Revenire\r
\r
vc-edit-json = Editare JSON...\r
\r
vc-add-empty = Adăugare gol...\r
\r
vc-add-jarmod = Adaugă la Minecraft.jar...\r
\r
vc-download-all = Descarcă tot\r
\r
vc-reload = Reload\r
\r
vc-apply = Aplică\r
\r
vc-add = Adăugare\r
\r
vc-loader-installed = Încărcător instalat.\r
\r
vc-loader-note = Potrivirea cartografierii intermediare și LWJGL sunt adăugate automat atunci când este necesar.\r
\r
vc-mapping-version = Versiune intermediară (necompletată = match Minecraft)\r
\r
vc-mapping-version-hint = potrivire Minecraft\r
\r
vc-change-version-title = Modificare versiune: { $name}\r
\r
vc-version-search = Căutare versiuni.\r
\r
vc-version-manual = Sau introduceți o versiune manual.\r
\r
vc-no-versions = Nici o versiune găsită.\r
\r
vc-type-release = Eliberează\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = Beta veche\r
\r
vc-type-old-alpha = Alfa veche\r
\r
vc-recommended = recomandat\r
\r
vc-detail-kind = Legătură\r
\r
vc-detail-local-patch = Plasture local\r
\r
vc-detail-requires = Necesită\r
\r
vc-edit-json-hint = Editare patches/<uid>.json suprascriere. UID nu poate fi schimbat.\r
\r
vc-empty-name = Numele componentei\r
\r
vc-download-all-done = Preluat { $count } componente.\r
\r
vc-detail-provenance = Provenţie\r
\r
vc-provenance-upstream = Meta în amonte\r
\r
vc-detail-conflicts = Conflicte\r
\r
common-copied = Copiat\r
\r
server-copy-failed = Nu s-a putut copia\r
\r
server-state-crashed = Prăbușit\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = Soft\r
\r
server-tab-plugins = Extensii\r
\r
server-address = Adresa serverului\r
\r
server-backups-open = Deschideți\r
\r
server-snapshots-note = Notă\r
\r
server-snapshots-meta = Versiune / fişiere\r
\r
server-snapshots-created = Instantaneu creat.\r
\r
server-software-desc = Comutaţi, upgrade, downgrade, sau reinstalaţi software-ul serverului şi Minecraft în funcţie. \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, şi \`eula.txt\` sunt conservate.\r
\r
server-software-current = Actuală\r
\r
server-software-label = Software server\r
\r
server-software-version = Versiune Minecraft\r
\r
server-software-loader-version = Versiunea încărcătorului (opţional)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` sunt păstrate; artefactul vechi este rerezolvat.\r
\r
server-software-blocked-running = Oprește serverul înainte de a schimba software-ul.\r
\r
server-software-applying = Aplicare.\r
\r
server-software-apply = Aplică software\r
\r
server-software-updated = Software server actualizat.\r
\r
server-plugins-desc = Gestionați \`.jar\`s în \`plugins/\` (Paper/Purpur/Velocity) sau \`mods/\` (Fabric/Forge/NeoForge); activați/dezactivați (\`.jar.disabled\`), încărcați, ștergeți și 1-click instalați din Modrinth. Siguranța modulelor verificate.\r
\r
server-plugins-add-local = Încărcați .jar\r
\r
server-plugins-empty = Nu sunt plugin-uri/moduri instalate.\r
\r
server-plugins-added = Plugin adăugat.\r
\r
server-plugins-installed = Plugin instalat.\r
\r
server-plugins-delete-confirm = Ștergeți { $name}?\r
\r
server-plugins-enable = Activare\r
\r
server-plugins-disable = Dezactivează\r
\r
server-plugins-search-placeholder = Căutare Modrinth plugin-uri / moduri...\r
\r
server-plugins-no-results = Niciun rezultat.\r
\r
server-plugins-install = Instalează\r
\r
server-stop = Oprește\r
\r
security-passed = Sigur / trecut\r
\r
security-warning = Avertizare\r
\r
security-confirmed-malware = Confirmare malware\r
\r
security-unverified = Neverificat / forțat\r
\r
security-not-checked = Nu este verificat\r
\r
security-scan-safety = Siguranța scanării\r
\r
security-scan-plugins-safety = Siguranţa scanării plugin-urilor\r
\r
security-scanning = Scanare.\r
\r
security-scanned = Scanarea siguranței este completă.\r
\r
security-scan-failed = Scanare eșuată.\r
\r
security-attribution = Date de securitate pe Modgrade.\r
\r
security-section = Securitate & Scanare Malware\r
\r
security-offline-note = Malware.json offline foloseste telemetrie zero pentru fiecare mod; cautarea in timp real interoga doar ID-uri publice Modrinth/CurseForge sau hash-uri de fisiere selectate cand sunt declanșate.\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Verificare modrinth hash (versiune SHA-1)\r
\r
security-block-malware = Nu se poate descărca malware-ul confirmat.\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & Memorie\r
\r
inst-settings-tab-window = Fereastră și consolă\r
\r
inst-settings-tab-env = Mediu și comenzi\r
\r
inst-settings-tab-notes = Note\r
\r
inst-settings-override = Suprascrie setările globale\r
\r
inst-settings-reset = Resetare la valorile implicite globale\r
\r
inst-settings-save = Salvează setările\r
\r
inst-settings-saved = Setări de instanță salvate.\r
\r
inst-settings-reset-done = Suprascrie instanța la valorile implicite globale.\r
\r
inst-settings-loading = Se încarcă setările instanței...\r
\r
inst-settings-save-failed = Nu s-au putut salva setările instanței.\r
\r
inst-settings-using-global = Folosind setările globale de lansator.\r
\r
inst-settings-java-title = Instalare Java\r
\r
inst-settings-java-select = Java descoperită\r
\r
inst-settings-java-auto = Auto detectare / Implicit global\r
\r
inst-settings-java-path = Java personalizat executabil\r
\r
inst-settings-java-path-placeholder = Calea către javaw / java executabil\r
\r
inst-settings-java-browse = Răsfoire...\r
\r
inst-settings-java-skip-compat = Omite verificarea compatibilității cu Java\r
\r
inst-settings-memory-title = Memorie & Colector de Gunoi\r
\r
inst-settings-memory-min = Memorie minimă (MiB)\r
\r
inst-settings-memory-max = Memorie maximă (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = Implicit\r
\r
inst-settings-gc-auto = Automat\r
\r
inst-settings-gc-zgc = ZGC de generaţie\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = G1GC al lui Aikar\r
\r
inst-settings-gc-custom = Personalizat\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = Cerere de Argument\r
\r
inst-settings-jvm-mode-replace = Înlocuiește argintiile globale JVM\r
\r
inst-settings-jvm-mode-append = Adaugă la argile globale JVM\r
\r
inst-settings-jvm-args-placeholder = ex. -XX:+DelockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = Fereastra jocului\r
\r
inst-settings-window-maximized = Pornește maximizat / Fullscreen\r
\r
inst-settings-window-width = Lățime fereastră (px)\r
\r
inst-settings-window-height = Înălțimea ferestrei (px)\r
\r
inst-settings-console-title = Consola & contul\r
\r
inst-settings-console-inherit = Moștenește global\r
\r
inst-settings-console-yes = Da\r
\r
inst-settings-console-no = Nr\r
\r
inst-settings-show-console = Arată consola în timpul rulării\r
\r
inst-settings-auto-close-console = Închide automat consola când jocul iese curat\r
\r
inst-settings-account-label = Cont preferat\r
\r
inst-settings-account-global = Utilizează un cont global activ\r
\r
inst-settings-env-title = Variabile de mediu\r
\r
inst-settings-env-desc = Variabilele de mediu personalizate au trecut la procesul de copil Minecraft.\r
\r
inst-settings-env-key = Nume Variabilă\r
\r
inst-settings-env-value = Valoare\r
\r
inst-settings-env-add = Adaugă variabilă\r
\r
inst-settings-env-empty = Nicio variabilă de mediu per-instanță, definită.\r
\r
inst-settings-commands-title = Lansare comenzi & Hooks\r
\r
inst-settings-commands-warning = Notă de securitate: Wrapper, pre-lansare și post-ieșire execută direct cu privilegiile utilizatorilor locali. Introduceți doar comenzile în care aveți încredere.\r
\r
inst-settings-wrapper-cmd = Comandă Wrapper\r
\r
inst-settings-wrapper-placeholder = ex. gamemoderun sau mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = Comanda pre-lansare\r
\r
inst-settings-prelaunch-placeholder = Rulează înainte ca Minecraft să înceapă (lansare aborte de ieșire non-zero)\r
\r
inst-settings-postexit-cmd = Comandă post-ieșire\r
\r
inst-settings-postexit-placeholder = Rulează după ieșirea Minecraft\r
\r
inst-settings-commands-vars-hint = Variabile disponibile: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA\r
\r
inst-settings-notes-title = Note Instanță\r
\r
inst-settings-notes-desc = Note personale, mementouri modpack sau adrese server pentru acest exemplu.\r
\r
inst-settings-notes-placeholder = Scrieți note pentru această instanță...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = Optimizează și deduplică automat după instalare\r
\r
cas-auto-deduplicate-desc = Rulează deduplicarea fundalului modurilor/, resourcepacks/, și shaderpacks/ în magazinul global CAS ori de câte ori este activată conectarea cu zero copiere.\r
\r
security-partly-checked = Verificat parțial\r
\r
security-modgrade-lookup = Căutare modgrade\r
\r
security-modgrade-lookup-title = Rulează verificarea API-ului pentru Modgrade Project Lookup\r
\r
security-modgrade-looking-up = Se caută ...\r
\r
security-modgrade-lookup-done = Căutare modgrade completă ({ $count } element(e) verificat(e).\r
\r
security-modgrade-lookup-failed = Căutarea modulelor a eșuat.\r
\r
security-modgrade-view-page = Vezi în modul\r
`;export{e as default};
