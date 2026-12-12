# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Mégse

common-save = Mentés

common-close = Bezárás

common-open = Nyitás

common-reset = Visszaállítás

common-restore = Visszaállítás

common-delete = Törlés

common-clear = Törlés

common-copy = Másolás

common-rename = Átnevezés

common-back = Vissza

common-next = Következő

common-add = Hozzáadás

common-retry = Újrapróbálás

common-refresh = Frissítés

common-loading = … betöltése

common-unknown = ismeretlen

common-none = nincs

common-on = a…-on

common-off = ki

common-active = Aktív

common-default = alapértelmezett

common-custom = egyedi

common-ok = Rendben

backend-unavailable = A Tauri háttérrendszer ebben az előzetes verzióban nem érhető el.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Figyelmeztetés

alert-cancel = Mégse

alert-ok = OK

toast-dismiss = Kattintson a bezáráshoz

toast-region-label = Értesítések

toast-logs-copied = A naplófájlok átmásolódtak a vágólapra.

toast-copy-failed = A másolás nem sikerült: { $error }

toast-launch-failed = A futtatás sikertelen volt: { $error }

toast-renamed = Átnevezték { $name } névre.

toast-rename-failed = Az átnevezés nem sikerült: { $error }

toast-exported-twpack = A { $name } fájlt .twpack kiterjesztéssel exportáltam.

toast-export-failed = Az exportálás sikertelen volt: { $error }

toast-shortcut-created = Parancsikon létrehozva: { $path }

toast-shortcut-failed = A hivatkozás nem sikerült: { $error }

## Application shell

app-name = TwilightMC

app-channel = Béta

app-version = TwilightMC { $version }

nav-instances = Példák

nav-servers = Kiszolgálók és P2P

nav-downloads = Letöltések

nav-settings = Beállítások

nav-accounts = Számlák

nav-add-instance = Példány hozzáadása

nav-manage-accounts = Fiókok kezelése

nav-manage-signin = kezelés és bejelentkezés

nav-expand-sidebar = Oldalsáv kibontása

nav-collapse-sidebar = Az oldalsáv összecsukása

nav-back-instances-title = Vissza az instáns-könyvtárhoz

mode-launcher = Indítóprogram

mode-client = Ügyfél

status-ready = Készen áll

status-launching = A { $name } futtatása…

status-launching-server = A { $name } → { $server } parancs futtatása…

status-launching-world = A { $name } parancs futtatása → „{ $world }” világ…

status-launch-failed = Az indítás sikertelen volt

status-modpack-installed = A modcsomag telepítve.

status-instance-trash = Az példány a kukába került.

status-instance-deleted = Az példány törölve.

status-moved-group = A { $name } oldalt áthelyeztük a { $group } címre.

status-ungrouped = { $name } nincs csoportba rendezve.

status-copied = Forrás: { $name }.

status-copy-failed = A másolás nem sikerült: { $error }

status-renamed = A { $name } nevet { $newName } névre változtattuk.

status-exported = Exportálva a { $path } címre.

status-packing = Csomagolás 7z formátumban…

status-shortcut-created = Parancsikon létrehozva: { $path }

status-instance-created = Létrehozva az { $name } példány.

status-twpack-imported = A .twpack fájl importálva.

status-file-picker-unavailable = A fájlválasztó ebben a verzióban nem érhető el.

status-java-saved = A Java-beállítások elmentve.

status-folders-updated = A mappák frissültek.

status-staging-cleaned = A színpadot megtisztították.

page-instances-title = Példák

page-instances-subtitle = A könyvtárad — nyisd meg a varázslót, vagy helyezz be egy csomagot.

page-servers-title = Kiszolgálók és P2P

page-servers-subtitle = Hozzon létre és futtasson helyi szervereket a Minekube Connect alagút segítségével.

page-downloads-title = Letöltések

page-downloads-subtitle = A közvetlen letöltések egy későbbi fejlesztési szakaszban kerülnek bevezetésre.

header-back-instances = Vissza az instanciákhoz

action-add-instance = Példány hozzáadása

action-instance-folder = Példánymappa

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Beállítások

filter-instances = … példányok szűrése

console-title = Konzol fiók (valós idejű naplófájlok)

console-running = futás

console-clear = Törlés

console-copy = Másolás

console-kill = Megölni

console-hide = Elrejtés

console-collapse = Konzol összecsukása

console-expand = Konzol kibontása

console-collapse-short = Összecsukás

console-kill-title = A játék folyamatának leállítása

console-empty = A játék képernyője itt jelenik meg az indítás után.

console-kill-requested = megölés kérése

console-exit-code = A Launcher észlelte, hogy a folyamat leállt, a kilépési kód { $code }, vagyis 0x{ $hex } volt.

## Instance grid and card

grid-aria = Példák

grid-no-match = Nincs olyan példány, amely megfelelne a „{ $query }” kifejezésnek.

grid-empty-title = Még nincs példa

grid-empty-body = Hozzon létre egyet a verziólistából, vagy húzzon egy .mrpack / .twpack fájlt a varázslóba.

grid-add = Példány hozzáadása

instance-never-played = Még soha nem játszottam vele

instance-menu = Menü

instance-play = Lejátszás

instance-edit = Példány szerkesztése

instance-open-folder = Mappa megnyitása

instance-view-logs = Naplók megtekintése

instance-delete = Törlés

instance-meta-never = Minecraft { $version }

instance-meta-played = Minecraft { $version }, utoljára játszva: { $date }, összesen játszott idő: { $duration }

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] modok
    } telepítve

instance-name = Példány neve

## Instance context panel

ctx-aria = Kiválasztott példány adatai

ctx-close-title = Panel bezárása (Esc)

ctx-close-aria = A kijelölés törlése és a példánypanel bezárása

ctx-change-icon-title = Az példány ikonjának módosítása

ctx-change-icon-aria = Az adott példány ikonjának módosítása

ctx-rename-title = Az példány átnevezése

ctx-rename-aria = Az példány átnevezése

ctx-group = Csoport

ctx-launch-title = Indítás { $name }

ctx-launch-running = Egy játék már fut

ctx-kill-title = Állítsuk meg a futójátékot!

ctx-change-group-title = Ezt az példányt helyezd át egy másik csoportba

ctx-group-none = Nincs csoport

ctx-new-group = Új csoport: „… ”

ctx-add-group = Hozzáadás

ctx-folder-title = Megnyitja az példánymappát

ctx-folder-unknown = Tárolási hely ismeretlen

ctx-export-zip-title = Ezt az példányt .zip formátumban exportálja

ctx-export-twpack-title = Ezt az példányt tömörített .twpack (7z) fájlként exportálja

ctx-copy-title = Ezt az példányt másold

ctx-shortcut-title = Hozzon létre egy asztali parancsikont, amely elindítja ezt a példányt

action-launch = Indítás

action-kill = Megölni

action-edit = Szerkesztés

action-change-group = Csoport váltása

action-folder = Mappa

action-export = Exportálás

action-export-twpack = .twpack fájl exportálása

action-copy = Másolás

action-delete = Törlés

action-shortcut = Parancsikon létrehozása

action-rename = Átnevezés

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

client-no-account = Nincs kiválasztott fiók

client-no-account-body = Válassz ki vagy hozz létre egy fiókot, hogy itt megtekintsd a karakteredet.

client-open-accounts = Számlavezető megnyitása

client-skin-title = Cseréld ki a PNG-formátumú háttérképet

client-cape-title = Cseréld ki a köpeny PNG-fájlját

client-reset-title = Vissza az alapértelmezett megjelenéshez

client-skin = Skin…

client-cape = … -fok

client-reset = Visszaállítás

client-quick-launch = Gyorsindítás

client-no-instances = Még nincs példa

client-console-title = Nyissa ki a konzol fiókját

client-console = Konzol

client-launch = JÁTÉK INDÍTÁSA

client-game-running = A JÁTÉK FUTTATÁSA…

client-no-instance = nincs kiválasztott példány

client-my-servers = A szervereim

client-servers-note = csak te döntheted el, mi él itt

client-join = Csatlakozz

client-join-title = Csatlakoztasd a { $address } oldalt a { $instance } oldalhoz

client-remove-pin = Törlés a szervereimről

client-no-pins = Még nincs rögzített szerver — adj hozzá egyet alább.

client-pin-name = Név

client-pin-address = host.or.ip[:port]

client-pin = Köteg

client-pin-invalid = A címnek egy gazdagépnévnek kell lennie (opcionálisan gazdagép:port).

accounts-overview = Áttekintés

accounts-add = Fiók hozzáadása

accounts-saved = Mentett fiókok

accounts-sections-aria = Számlák szakaszok

accounts-overview-title = Fiókáttekintés

accounts-overview-desc = A karakterek a kalappal és a kabáttal együtt kerülnek forgalomba.

accounts-preview-title = Előnézet { $name }

accounts-active-badge = AKTÍV

accounts-uuid = Profil UUID

accounts-skin-source = A bőr eredete

accounts-cape = Fok

accounts-renewable = Megújítható token

accounts-skin-default = alapértelmezett (Steve/Alex)

accounts-skin-custom = egyedi kinézet

accounts-cape-custom = egyedi köpeny

accounts-none = nincs

accounts-token-yes = igen — csendes frissítés elérhető

accounts-token-no = nem

accounts-empty-title = Még nincs fiók

accounts-empty-body = Adj hozzá egy offline profilt, jelentkezz be az Ely.by-n vagy a Microsofton keresztül, vagy válassz ki bármelyik egyéni Yggdrasil-kiszolgálót — mindez a „Fiók hozzáadása” részben található.

accounts-add-one = Fiók hozzáadása

accounts-add-title = Fiók hozzáadása

accounts-add-desc = Offline profilok, Ely.by (böngésző- vagy eszközkód), a Microsoft és az egyedi Yggdrasil-szerverek.

accounts-saved-title = Mentett fiókok

accounts-saved-desc = Állítsd be az aktív profilt, frissítsd a tokeneket háttérben, szerkeszd a kinézeteket — vagy töröld a fiókokat.

account-type-offline = Offline

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Bőr és köpeny

account-refresh-title = A fiók tokenjének csendes megújítása

account-refreshing = … frissítése

account-refresh = Frissítési token

account-set-active = Aktívvá tétel

account-remove = Eltávolítás

accounts-remove-confirm-title = Törölje a { $name } elemet?

accounts-remove-confirm = Ez a fiók és a hozzá mentett kinézetadatok eltávolításra kerülnek az indítóból. Később újra hozzáadhatod.

accounts-removed = A fiók törölve lett

account-no-accounts = Még nincs fiók — hozzon létre egyet a fenti mezőben.

account-skin-label = Bőr:

account-cape-label = Fok:

account-editor-save = Mentés

account-editor-clear = Törlés

choose-skin = Válassz egy PNG-formátumú háttérképet!

choose-cape = Válassz egy köpenyt PNG formátumban

filter-png-textures = PNG-textúrák

## Sign in

signin-tab-offline = Offline

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Egyedi

signin-offline-placeholder = Offline felhasználónév (3–16 betű, szám, _)

signin-offline-uuid = JVM UUID v3 előzetes verzió:

signin-offline-note = Jelszó nélkül nincs hitelesítés — a játék ezzel a felhasználónévvel és egy determinisztikus, offline UUID-vel fut.

signin-add = Hozzáadás

signin-ms = Bejelentkezés a Microsoft-fiókkal

signin-ms-note = Az eszközkód megnyitja a bejelentkezési oldalt a microsoft.com/link címen — a jelszó soha nem kerül be a bejelentkezőprogramba.

signin-requesting = Eszközkód igénylése…

signin-enter-code = Írja be ezt a kódot a következő helyen:

signin-device-code = Eszközkód

signin-copied = Másolva

signin-copy-code = Kód másolása

signin-restart = Újraindítás

signin-waiting = Várjuk, amíg befejezi a bejelentkezést:…

signin-signed-in = Bejelentkezett – a fiók elmentve.

signin-ely-done = Bejelentkezett – az Ely.by-fiók elmentve és aktív.

signin-another = Bejelentkezés egy másik fiókkal

signin-ely-title = Jelentkezz be az Ely.by-n keresztül

signin-ely-browser = Bejelentkezés böngészővel (ajánlott)

signin-ely-waiting = Várakozás a böngészőre:…

signin-ely-browser-note = Megnyitja az account.ely.by oldalt a böngészőben, majd automatikusan visszatér – a jelszó soha nem kerül be a programindítóba.

signin-ely-device = Ehelyett használjon eszközkódot

signin-ely-open = Oldal megnyitása

signin-ely-classic = Klasszikus bejelentkezés (tartalék) — felhasználónév és jelszó

signin-ely-classic-note = A bőröd, a köpenyed és az UUID-d közvetlenül az Ely.by-ről származik. Az indítások során az authserver.ely.by-re irányuló, SHA-256-tal hitelesített authlib-injector ügynök kerül beillesztésre — nincs szükség URL-beállításra.

signin-username-email = Ely.by felhasználónév vagy e-mail-cím

signin-password = Jelszó

signin-signing-in = Bejelentkezés az… oldalon

signin-sign-in = Bejelentkezés

signin-custom-url = Szerver URL-je (authlib-injector)

signin-custom-username = Felhasználónév (3–16 betű, szám, _)

signin-skin-png = Bőr PNG:

signin-cape-png = Cape PNG:

signin-add-custom = Egyéni fiók hozzáadása

signin-custom-note = A futtatóprogram a fiók következő elindításakor automatikusan letölti az SHA-256-tal hitelesített authlib-injector ügynököt a <shared>/libraries/ könyvtárba.

## Settings

settings-sections-aria = Beállítások szakaszok

settings-back-title = Vissza az instáns-könyvtárhoz

settings-appearance = Megjelenés

settings-java = Java és a memória

settings-horizon = Horizon Engine

settings-storage = Mappák

settings-api = Szolgáltatások

settings-accessibility = Akadálymentesség

settings-about = Rólunk és frissítések

settings-accounts-title = Nyissa meg a „Számlák” című oldalt

settings-appearance-title = Megjelenés

settings-appearance-desc = Témamód és az a kiemelő szín, amely a teljes indítófelületet átfest.

settings-theme = Téma

settings-theme-ground-title = { $name }: { $ground }

settings-dark-ground = Sötét talaj

settings-light-ground = Könnyű talaj

settings-accent = Kiemelő szín

settings-icon-pack = Ikoncsomag

settings-icon-pack-desc = A programindítóban használt karakterkészlet. A „Fluent (Auto)” beállítás a témához igazodik.

pack-hint-fluent-auto = Freesm Fluent · a témához igazodik

pack-hint-fluent = Freesm Fluent · világos tinta

pack-hint-fluent_dark = Freesm Fluent · fehér tinta

pack-hint-breeze_dark = Prism · KDE Breeze sötét

pack-hint-breeze_light = Prism · KDE Breeze light

pack-hint-pe_colored = Prism · színes PE

pack-hint-twemoji = Emoji-szimbólumok · a klasszikus megjelenés

theme-preset-twilight-dark = Alkonyat – Sötét

theme-preset-twilight-light = Alkonyati fény

theme-preset-catppuccin-latte = Cappuccino Latte

theme-preset-catppuccin-frappe = Cappuccino frappé

theme-preset-catppuccin-macchiato = Cappuccino Macchiato

theme-preset-catppuccin-mocha = Cappuccino-mokka

theme-preset-nord = Észak

theme-preset-tokyo-night = Tokiói éjszaka

theme-preset-gruvbox-dark = Gruvbox Dark

theme-preset-gruvbox-light = Gruvbox Light

theme-preset-high-contrast = Erős kontraszt

icon-pack-fluent-auto = Fluent (automatikus)

icon-pack-fluent = Fluent Light

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Breeze Dark

icon-pack-breeze_light = Breeze Light

icon-pack-pe_colored = Prism PE színes

icon-pack-twemoji = Twemoji

settings-custom-theme = Egyéni téma létrehozása

settings-custom-theme-desc = Állítsd össze a saját palettádat; ez a böngészőben marad, és beilleszkedik a fenti rácsba.

settings-theme-name = A téma neve

settings-ground-type = Talajtípus

settings-dark = Sötét

settings-light = Fény

settings-token-bg1 = Vászon

settings-token-bg2 = Felület

settings-token-bg3 = Finom

settings-token-border1 = Határ

settings-token-fg1 = Szöveg

settings-token-fg2 = Kihúzott szöveg

settings-token-accent1 = Kiemelés

settings-token-accent2 = Csillagjel

settings-token-color-label = { $label } szín

settings-token-hex-label = { $label } hex

settings-clone-theme = Az aktív téma klónozása

settings-save-theme = Téma mentése

settings-import-export = Import / export

settings-theme-json = Illessze be ide az exportált téma JSON-fájlt

settings-export-draft = Vázlat exportálása

settings-import-json = Importálás JSON-ból

settings-clone-title = Másold át az aktív téma színeit a szerkesztőbe

settings-export-title = A szerkesztő a vázlatot beírja a mezőbe

settings-import-title = A mezőben található JSON-t egyéni témaként menti el, majd alkalmazza azt

settings-custom-loaded = Betöltöttem az aktív téma tokenjeit — módosítottam és elmentettem.

settings-theme-saved = A „{ $name }” elnevezésű fájl mentve.

settings-theme-deleted = A téma törölve.

settings-theme-exported = Az alábbiakban található a téma JSON-fájlja — másold ki, ha meg szeretnéd osztani.

settings-theme-expected = Témaobjektumot várt.

settings-theme-imported = Beolvasta a „{ $name }” fájlt.

settings-theme-import-failed = Az importálás sikertelen volt: { $error }

settings-delete-theme = Törlés { $name }

settings-language = Nyelv

settings-language-desc = Válassza ki az indítóprogram nyelvét. A módosítások azonnal hatályba lépnek.

language-en-US = angol (amerikai)

language-vi-VN = Vietnámi (Folyamatban)

settings-language-translations-title = Segíts lefordítani a TwilightMC-t!

settings-language-fluent-desc = Minden szöveg a Project Fluent .ftl fájlja a locales/<lang>/main.ftl könyvtárban. A fordításokat a közösség végzi a Crowdinon — a hiányzó nyelvek esetében az angol nyelvű változat kerül megjelenítésre.

settings-crowdin = Fordítás a Crowdinon

settings-java-title = Java és a memória

settings-java-desc = Melyik JVM futtatja a játékot, és mennyi memóriát kap?

settings-java-runtime = Java futtatási környezet

settings-java-auto = Automatikus felismerés (ajánlott)

settings-java-option = Java { $major } — { $home }

settings-java-custom-option = Egyéni — { $path }

settings-java-probing = A rendszer gyökereinek feltárása…

settings-java-none = Nem találtak futásidejű környezetet.

settings-java-rescan = A JRE-k újbóli beolvasása

settings-java-browse = Böngészés / Egyéni Java-… hozzáadása

settings-java-checking = … ellenőrzése

settings-java-apply = Jelentkezés

settings-java-active = Aktív futási idő:

settings-java-auto-lower = automatikus felismerés

settings-java-not-applied = (a kiválasztás még nem került alkalmazásra)

settings-java-added = Hozzáadva a Java { $major } ({ $version })

settings-java-applied = Alkalmazva. Az új indítások ezt a futási környezetet fogják használni.

settings-java-reverted = Visszaállítottuk az automatikus felismerésre.

settings-java-active-badge = aktív

settings-memory-title = Memóriaallokáció

settings-memory-hint = 0 = az indítóprogram alapértelmezett értéke. Ajánlott: 2048–4096.

settings-save-java = Java-beállítások mentése

settings-gc-preset = A Garbage Collector előre beállított értéke

settings-gc-default = Alapértelmezett (JVM alapértelmezett)

settings-gc-auto = Automatikus (intelligens)

settings-gc-zgc = ZGC generáció

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikar G1GC-je

settings-gc-custom = Egyedi

settings-gc-extra = További JVM-parancssori argumentumok

settings-gc-preview = A JVM-parancsjelzők élő előnézete

settings-gc-badge-15plus = Java 15 vagy újabb

settings-gc-badge-21to23 = Java 21–23

settings-gc-badge-8to25 = Java 8–25

settings-gc-badge-8u20 = Java 8u20 vagy újabb verzió

settings-choose-java = Válasszon ki egy Java-futtatófájlt

filter-java = Java

settings-horizon-title = Horizon Engine

settings-horizon-desc = A natív Rust-motor. A Horizon betöltővel létrehozott példányok JVM nélkül futtatják a „vanilla” világokat; az indítóprogram minden indítás előtt letölti és ellenőrzi a Mojang-eszközöket, majd elhelyezi azokat a megosztott tárhelyben. A bináris fájl soha nem része a csomagnak — az indítóprogramot a saját összeállításodra kell irányítanod.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Horizon bináris fájl

settings-horizon-placeholder = C:\Horizon\horizon.exe (üres = nincs beállítva)

settings-horizon-browse = … weboldal böngészése

settings-horizon-save = Mentés

settings-horizon-configured = Beállítva

settings-horizon-not-configured = Nincs beállítva

settings-horizon-missing = (a fájl nem található)

settings-horizon-saved = Mentve. A Horizon-példányok ezzel a bináris fájllal indulnak el.

settings-horizon-cleared = Rendben. A Horizon-példányok addig nem indíthatók el, amíg nincs beállítva egy bináris fájl.

settings-horizon-contract = Indítási szerződés:

settings-horizon-contract-note = A Horizon kimenete a konzol ablakba kerül; a motor leállításához ugyanazt a folyamatfa-megszüntetési eljárást használja, mint a Java-példányok esetében.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Telepítés észlelése

settings-horizon-detected = Észlelt összeállítások

settings-horizon-none-detected = Nem találtam helyi összeállítást.

settings-horizon-use = Használat

settings-horizon-releases = Elérhető kiadások

settings-horizon-latest = Legújabb stabil verzió

settings-horizon-install = A kiadás telepítése

settings-horizon-installed = Telepítettem a { $tag } fájlt. Ez most az aktív Horizon bináris fájl.

settings-horizon-no-platform = Ehhez a platformhoz nincs közzétett verzió.

dev-mode-unlocked = A fejlesztői mód fel van oldva.

settings-dev-title = Fejlesztő

settings-dev-desc = Fejlett diagnosztikai és hibakereső eszközök az indítóprogram- és mod-fejlesztők számára. Az itt végrehajtott módosítások minden JVM-indításra hatással vannak.

settings-dev-hint = TwilightMC verzió

settings-dev-mode = Fejlesztői mód

settings-dev-mode-desc = Megjeleníti a fejlesztői eszközöket, és engedélyezi a WebView-ellenőrző gyorsbillentyűjét (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = WebView fejlesztői eszközök megnyitása

settings-dev-debugging = Modifikálás és hibakeresés

settings-dev-jdwp = JDWP hibakereső (JVM indítások)

settings-dev-jdwp-port = JDWP-port

settings-dev-mixin = Mixin hibakeresés export + részletes naplózás

settings-dev-filesystem = Fájlrendszer és CAS diagnosztika

settings-dev-symlinks = Nem kiváltságos szimbolikus linkek

settings-dev-symlinks-na = Ezen a platformon nem alkalmazható

settings-dev-cas-root = CAS-blob gyökér

settings-dev-link-strategy = Linkelési stratégia

settings-dev-refresh = Diagnosztika frissítése

settings-dev-storage = Tárolás és előkészítés

settings-dev-inspect-config = Ellenőrizze a twilight_config.json fájlt

settings-dev-config-title = A Raw indítóprogram beállításai

settings-dev-close = Bezárás

dev-actions-title = A fejlesztő által végzett műveletek

dev-copy-command = A nyers indítási parancs másolása

dev-copy-id = Példányazonosító / Slug másolása

dev-copy-path = Tárolási útvonal másolása

dev-copied-command = A „Raw” indítási parancs másolva.

dev-copied-id = Az példányazonosító másolva.

dev-copied-path = A tárolási útvonal másolva.

settings-choose-horizon = Válassza ki a Horizon motor bináris fájlját

filter-executable = Futtatható fájl

settings-folders-title = Mappák

settings-folders-desc = Itt találhatók az alkalmazáspéldányok, könyvtárak, modok és letöltések. Ha a mezőket üresen hagyja, az alapértelmezett hely az „app data” mappa alatt marad.

cas-title = Globális CAS- és Zero-Copy-hivatkozások

cas-desc = A megosztott, tartalomcímzésű tároló (uv-stílusú) az egyes példányok között eltávolítja a mod-jar fájlok duplikátumait, miközben az indítás zavartalanul folytatódik — a modok a CAS-ból kapcsolódnak be, ahelyett, hogy duplikálódnának.

cas-enable = CAS-keményhivatkozások/szimbolikus hivatkozások/csatlakozások használata

cas-stats-blobs = CAS-blobok: { $count }

cas-stats-size = CAS-szám: { $size }

cas-refresh = Frissítés

cas-optimize = Az instanciák optimalizálása és duplikátumainak eltávolítása

cas-done-deduplicate = Optimalizált { $files } fájl(ok) — visszanyert { $size }.

cas-gc = A fel nem használt gyorsítótár (GC) törlése

cas-done-gc = { $count } darab fel nem használt CAS-blobot eltávolítottunk ({ $size } darabot visszanyertünk).

settings-app-data = Az alkalmazás adatmappája

settings-open-app-data = Nyisd meg az alkalmazásadatok mappáját a fájlkezelőben

settings-folder-default = (alapértelmezett)

settings-folder-custom = (egyedi)

settings-folder-reset-title = Vissza az „app-data” alapértelmezett almappába

settings-folder-pick = Válasszon ki egy könyvtárat

settings-folder-open = Nyisd meg ezt a mappát a Fájlkezelőben

settings-staging = Rendezés: { $path }

settings-purge = A staging-törlés

settings-purge-title = Tisztítja a közbenső tárolóterületet

settings-purge-running = A játék futása alatt nem érhető el

settings-folder-instances = Példák

settings-folder-instances-hint = Példánykönyvtár; ha létezik, akkor egy meglévő Prism- vagy FreesmLauncher-tárat vesz át

settings-folder-shared = Megosztott könyvtárak és erőforrások

settings-folder-shared-hint = A műtárgykönyvtár megnyitásakor az alábbi forrásokból merítenek:

settings-folder-versions = Verziók

settings-folder-versions-hint = Verziós metaadatok és JAR-fájlok

settings-folder-mods = Modok

settings-folder-mods-hint = Központi modok mappa / gyorsítótár

settings-folder-icons = Ikonok

settings-folder-icons-hint = Egyedi példányikonok

settings-folder-java = Java futtatókörnyezetek

settings-folder-java-hint = Automatikusan letöltött Java

settings-folder-skins = Bőrök

settings-folder-skins-hint = Helyi skin-ek és ingyenes köpenyek boltja

settings-folder-downloads = Letöltések

settings-folder-downloads-hint = Letöltések és ideiglenes tárolás

settings-folder-servers = Szerverek

settings-folder-servers-hint = Kiszolgálókezelő gyökérkönyvtár (kiszolgálónként egy mappa)

settings-api-title = Szolgáltatások

settings-api-desc = Opcionális kulcsok harmadik féltől származó API-khoz. Az indítóprogram ezek nélkül is teljes mértékben működik — minden alapértelmezett folyamat kulcs nélkül zajlik.

settings-cf-key = CurseForge API-kulcs

settings-cf-configured = (beállítva)

settings-cf-not-set = (nincs beállítva)

settings-cf-desc = Opcionális: szerezzen be saját kulcsot a CurseForge for Studios oldaláról, vagy ha úgy tetszik, a Freesm Launcher segítségével is beszerezhet egyet. Ezt használja az alkalmazáson belüli CurseForge mod-böngésző, valamint az importált CurseForge-csomagokból származó modok automatikus letöltéséhez; a kulcsot helyileg tárolja a rendszer, és soha nem kerül csomagba.

settings-cf-enabled = A CurseForge-integráció engedélyezése

settings-cf-enabled-hint = Minden CurseForge API-hívást kikapcsol. A kulcs nélküli importálás és a Modrinth-letöltések továbbra is működnek.

settings-cf-get-key = Szerezd be a CurseForge API-kulcsodat a console.curseforge.com oldalon

settings-cf-placeholder-saved = •••••••••••• (mentve — illessz be egy új kulcsot a helyére)

settings-cf-placeholder = Illessze be a CurseForge API-kulcsát

settings-cf-save-title = Mentse el a CurseForge API-kulcsot (az üres mező törli azt)

settings-cf-saved = Mentve. A CurseForge-ról importált csomagok automatikusan elintézik a modok letöltését.

settings-cf-cleared = Rendben. A „zero-key” folyamat (Modrinth core módosítások + kézi import) továbbra is aktív marad.

settings-a11y-title = Akadálymentesség

settings-a11y-desc = Segítő profilok, amelyek a képernyőolvasó- és feliratozás-használók számára testreszabják a javaslatokat, a telepítéseket és az indítás előtti beállításokat.

settings-blind-title = Vak mód

settings-blind-desc = Képernyőolvasó és hangalapú navigáció. A Fabric platformon elérhető Minecraft Access és térbeli hangmodulokat javasolja; a Fabric használatát a Vanilla vagy a Horizon helyett kifejezetten ajánljuk.

settings-blind-aria = Vak mód (képernyőolvasó és hangalapú navigáció): a Minecraft Access alkalmazást javasolja a Fabric platformon, és a Fabric-et részesíti előnyben a Vanilla vagy a Horizon helyett

settings-blind-toggle = Vak mód bekapcsolása/kikapcsolása

settings-deaf-title = Siket mód

settings-deaf-desc = Feliratok és vizuális hangjelzések. Minden indítás előtt érvényesíti a showSubtitles:true beállítást az options.txt fájlban, és javasolja a visual-sound Fabric-módok használatát.

settings-deaf-aria = Siket mód (feliratok és vizuális hangjelzések): az indítás előtt beállítja a showSubtitles értéket „true”-ra az options.txt fájlban, és javasolja a vizuális-hangjelzéses Fabric-módokat

settings-deaf-toggle = Siket mód bekapcsolása/kikapcsolása

settings-a11y-status = A „Blind Mode” { $blind }. A „Deaf Mode” { $deaf }.

settings-about-title = Rólunk és frissítések

settings-about-desc = A fejlesztéssel kapcsolatos információk és a projekthez kapcsolódó linkek.

settings-about-version = TwilightMC { $version }

settings-about-channel = Béta

settings-github = GitHub-tárhely

settings-releases = Kiadások (stabil verziók)

settings-report = Hiba jelentése

settings-kofi = Támogatás a Ko-fi-n

settings-about-footer = Egy nyílt forráskódú Minecraft-indítóprogram. Jelenleg a Vanilla, a Fabric és a Quilt támogatott; további betöltők a későbbi fejlesztési szakaszokban kerülnek bevezetésre.

## Edit instance

edit-sections-aria = Példa szakaszok

edit-back = Vissza a kezdőlapra

edit-components = A verzió összetevői

edit-mods = Modok

edit-screenshots = Képernyőképek

edit-logs = Naplók

edit-settings = Beállítások

edit-components-title = A verzió összetevői

edit-components-desc = Az a verzióhalmaz, amellyel ez az példány elindul.

edit-components-mc = Minecraft { $version }

edit-components-loader = Betöltő: { $loader }

edit-components-last = Utolsó lejátszás: { $date }

edit-components-never = soha

edit-components-future = A verziókomponens-váltás (a fejlődéssel járó frissítés/visszaminősítés) egy későbbi mérföldkőben kerül bevezetésre.

edit-mods-desc = Az adott példány „mods” mappájában található összes .jar fájl; a kapcsoló megnyomásával a fájl neve a helyén változik.

edit-mods-installed = Telepítve ({ $count })

edit-filter-mods = A telepített modok szűrése:…

edit-get-more-mods-title = Modok böngészése és telepítése közvetlenül a Modrinth-ről

edit-get-more-mods = További modok letöltése

edit-enable = Engedélyezés

edit-disable = Letiltás

edit-delete-mod = Törlés { $name }

edit-mods-loading = Modok betöltése…

edit-mods-empty = Nincs telepített mod — a „Mod hozzáadása” gombbal válassz ki .jar fájlokat, vagy kattints a „További modok” gombra.

edit-add-mod = Mod hozzáadása

edit-open-mods = A „Mods” mappa megnyitása

edit-open-mods-title = Megnyitja az „instance mods” mappát

edit-worlds = Világbajnokságok

edit-worlds-title = Világbajnokságok

edit-worlds-desc = Minecraft egyjátékos világai/mentések. A biztonsági másolatok ZIP-tárgyak formájában találhatók az „instance backups” mappában.

worlds-installed = Világok ({ $count })

worlds-launch = Lejátszás

worlds-launch-title = A játékot közvetlenül a { $name } oldalon indítja el

worlds-backup = Biztonsági mentés

worlds-backup-title = A { $name } fájlt a „backups” mappába másolja

worlds-backup-done = Biztonsági másolat készítve: { $name } → { $path }

worlds-loading = Világok betöltése…

worlds-empty = Még nincsenek világok — hozz létre egyet a játékban, és itt is megjelenik.

worlds-backups = Biztonsági másolatok ({ $count })

worlds-backups-empty = Még nincs biztonsági másolat — a „Backup” funkcióval tömörítheted a világot ZIP-fájlba.

worlds-open-backups = A „Backups” mappa megnyitása

worlds-open-backups-title = Megnyitja az „instance backups” mappát

worlds-restore-title = Visszaállítja a { $name } belsejében található világot a mentések mappájába

worlds-restore-confirm-title = Vissza szeretné állítani ezt a biztonsági másolatot?

worlds-restore-confirm = A { $name } mappában található világ visszaállítása felülírja az azonos nevű jelenlegi világmappát. A játéknak nem szabad futnia.

worlds-restore-done = A világot a { $name } címről állítottam vissza.

edit-resourcepacks = Erőforráscsomagok

edit-resourcepacks-title = Erőforráscsomagok

edit-resourcepacks-desc = A csomagokat a minecraft/resourcepacks mappába csomagold, a legújabbakat az elejére.

edit-shaderpacks = Shader-csomagok

edit-shaderpacks-title = Shader-csomagok

edit-shaderpacks-desc = A minecraft/shaderpacks mappában található árnyékolócsomagok, a legújabbakkal az élen.

packs-installed = Telepítve ({ $count })

packs-loading = Csomagok betöltése…

packs-empty = Még nincsenek csomagok — tölts le egyet a Modrinth-ről, vagy importálj egy .zip fájlt.

packs-browse-packs = Forráscsomagok böngészése a Modrinth-en

packs-browse-shaders = Shader-csomagok böngészése a Modrinth-en

packs-browse-title = Megkeresi a Modrinth-en az ehhez a buildhez kompatibilis csomagokat

packs-add = .zip fájl importálása…

packs-add-title = Válassza ki az importálandó csomag-archívumokat

packs-open-packs = Nyisd meg az erőforráscsomagok mappáját

packs-open-packs-title = Megnyitja a resourcepacks mappát

packs-open-shaders = A „Shader Packs” mappa megnyitása

packs-open-shaders-title = Megnyitja a „shaderpacks” mappát

packs-download = Letöltés

packs-download-title = Letölti a kiválasztott csomagot a „packs” mappába

packs-downloaded = Letöltve { $name }.

packs-delete-confirm-title = Törölje ezt a csomagot?

packs-delete-confirm = Véglegesen eltávolítja a { $name } elemet a „packs” mappából.

packs-fonts-confirm-title = Az erőforráscsomag betűtípusokat tartalmaz

packs-fonts-confirm =
    { $name } contains { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.

packs-fonts-confirm-action = Mindenképpen importálás

packs-fonts-cancelled = Az importálás törölve: { $name } betűtípusokat tartalmaz, ezért nem került másolásra.

screenshots-copy-image = Kép másolása

screenshots-copy-path = Útvonal másolása

screenshots-copied-image = A kép a vágólapra lett másolva.

screenshots-copied-path = Az elérési útvonal a vágólapra lett másolva.

screenshots-open-folder = Mappa megnyitása

screenshots-copy-image-error = A képernyőkép még nem töltődött be.

screenshots-preview-unavailable = Az előnézet nem érhető el

logs-copy-log = Másolási napló

logs-copied-log = A naplóbejegyzés a vágólapra másolva.

logs-empty-content = (üres naplófájl)

logs-select-hint = Válasszon ki egy naplófájlt vagy összeomlási jelentést a tartalmának megtekintéséhez.

screenshots-delete-confirm-title = Töröljük ezt a képernyőképet?

screenshots-delete-confirm = Véglegesen eltávolítja a { $name } elemet a screenshots mappából.

screenshots-deleted = A képernyőkép törölve.

edit-screenshots-title = Képernyőképek

edit-screenshots-desc = Minden PNG-fájl a „minecraft/screenshots” mappában, a legújabbakkal az élen.

edit-screenshots-loading = Képernyőképek betöltése…

edit-screenshots-empty = Még nincsenek képernyőképek — a játékban nyomd meg az F2 gombot, hogy készíts egyet.

edit-open-screenshots = A „Screenshots” mappa megnyitása

edit-open-screenshots-title = Megnyitja a képernyőképek mappáját

edit-logs-title = Naplók

edit-logs-desc = A minecraft/logs mappában található naplófájlok, a legújabbakkal az élen. Az élő játékmenet kimenete a konzolpanelen jelenik meg.

edit-logs-loading = Naplófájlok betöltése:…

edit-logs-empty = Még nincsenek naplófájlok — a naplók az első indítás után jelennek meg.

edit-open-log-title = Megnyitja ezt a naplófájlt

edit-open-console = Konzol megnyitása

edit-open-logs = A „Logs” mappa megnyitása

edit-open-logs-title = Megnyitja a „logs” mappát

edit-open-crash-reports = Baleseti jelentések

edit-open-crash-reports-title = Megnyitja a „crash-reports” mappát

edit-settings-title = Példánybeállítások

edit-settings-desc = Az adott példány lemezen való elrendezése.

edit-name = Példány neve

edit-name-desc = A rácsban és a kontextuspanelen megjelenő név; a mappa azonosítója változatlan marad.

edit-game-folder = A játék mappája: { $path }

edit-mods-folder = Mods mappa: { $path }

edit-icon-title = Példány ikon

edit-icon-desc = Válassz egy csomagban szereplő indítóikont, egy Twemojit vagy egy saját képet.

edit-change-icon = Ikon módosítása…

edit-export-title = Exportálás

edit-export-desc = A .zip fájl minden fájlt változatlan formában tárol. A .twpack egy 7z formátumú csomag, amely modokat, konfigurációs fájlokat, erőforrás- és árnyékolócsomagokat tartalmaz — a naplófájlokat, az összeomlási jelentéseket és a natív fájlokat kihagyja.

edit-export-zip = .zip fájl exportálása

edit-export-twpack = .twpack fájl exportálása

edit-cleanroom-title = Figyelmeztetés (haladó felhasználóknak)

edit-cleanroom-body = A CleanroomMC a 1.12.2-es verziót futtatja a modern Java (21+) környezetben. NE használd, hacsak nem érted, hogyan működik — hajlamos az összeomlásra, és a Forge-modok közül csak egy korlátozott rész támogatja.

edit-future = Az átnevezés, a betöltő váltás és az egyes példányokra vonatkozó Java-felülírások egy későbbi mérföldkőben kerülnek bevezetésre; a csoportok és másolatok létrehozásához használja a kontextuspanelt.

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.

edit-assist-install = Az ajánlott akadálymentesítési kiegészítők telepítése

edit-assist-installing = … telepítése

edit-assist-installed = A hozzáférhetőséget javító modok telepítve.

## New instance wizard

wizard-type-releases = Kiadványok

wizard-type-snapshots = Pillanatképek

wizard-type-betas = Béták

wizard-type-alphas = Alfák

wizard-type-experiments = Kísérletek

wizard-loader-none = Nincs

wizard-choose-icon = Válasszon egy példányikont

wizard-change = Módosítás

wizard-icon = Ikon

wizard-instance-name-version = Példány neve ({ $version })

wizard-instance-name = Példány neve

wizard-group = Csoport

wizard-no-group = Nincs csoport

wizard-loading-versions = A verziók listájának betöltése…

wizard-retry = Újrapróbálás

wizard-type-release = Kiadás

wizard-type-snapshot = Pillanatkép

wizard-type-beta = Béta

wizard-type-alpha = Alfa

wizard-type-experiment = Kísérlet

wizard-version = Verzió

wizard-released = Megjelent

wizard-type = Típus

wizard-latest = legújabb

wizard-no-versions = Nincs olyan verzió, amely megfelelne ennek a szűrőnek.

wizard-search = Verziók keresése…

wizard-shown = { $count } megjelenítve

wizard-types = Típusok

wizard-mod-loader = Mod-betöltő

wizard-unsupported = Ez a mod-betöltő egyelőre nem támogatott.

wizard-no-loader = Nincs kiválasztva mod-betöltő.

wizard-horizon-note = Natív Rust-motor: Java nélkül indítja el a „vanilla” világokat, a hitelesített Asset Store-t használva. Az első indítás előtt állítsd be a Horizon bináris fájljának elérési útját a Beállítások > Horizon Engine menüpontban.

wizard-cleanroom-title = Figyelmeztetés (haladó felhasználóknak)

wizard-cleanroom-body = A CleanroomMC a 1.12.2-es verziót futtatja a modern Java (21+) környezetben. NE használd, hacsak nem érted, hogyan működik — hajlamos az összeomlásra, és a Forge-modok közül csak egy korlátozott rész támogatja.

wizard-cleanroom-version = A Cleanroom kizárólag a Minecraft 1.12.2 verziót támogatja — válaszd ki ezt a verziót a folytatáshoz.

wizard-legacy-warning = A Legacy Fabric a Minecraft { $version } és korábbi verzióit célozza meg; az újabb verziókhoz a szokásos Fabric-et kell használni.

wizard-legacy-recommended = A Minecraft { $version } a modern Fabric megjelenése előtt készült — ehhez a Legacy Fabric a javasolt betöltő.

wizard-blind-notice = Figyelmeztetés a vak móddal kapcsolatban: A Vanilla Minecraft beépített Narrator funkciója nem támogatja a 3D-s világban való navigációt és a blokkok megtekintését. Határozottan javasoljuk a Fabric vagy a Quilt kiválasztását a Minecraft Access használatával.

wizard-a11y-mods = Akadálymentesítési modok

wizard-a11y-installed = Az instancia létrehozása után azonnal telepítésre kerül.

wizard-a11y-qfapi = A függőségek a QFAPI segítségével kerülnek feloldásra.

wizard-loader-version = A Loader verziója

wizard-loading-builds = … -es verziók betöltése

wizard-build-placeholder = verzió (üres = legújabb stabil verzió)

wizard-build-unavailable = A telepítési lista nem érhető el — írjon be egy verziót.

wizard-latest-stable = Legújabb stabil verzió

wizard-unstable = (instabil)

wizard-help = Segítség

wizard-help-title = Megnyitja a projekt README-fájlját

wizard-selected = Kiválasztott Minecraft { $version }

wizard-pick = Válasszon egy verziót a folytatáshoz

wizard-create-title = Az példány létrehozása

wizard-creating = … létrehozása

wizard-warning-icon = Az példány létrejött, de az ikon nem tudott alkalmazni: { $error }

wizard-warning-group = Az példány létrejött, de a csoport beállítása nem sikerült: { $error }

wizard-warning-group-append = A csoportot nem sikerült beállítani: { $error }

wizard-warning-mod = Az példány létrejött, de a { $mod } nem telepíthető: { $error }

wizard-warning-mod-append = A { $mod } nem telepíthető: { $error }

wizard-platforms-aria = Példányforrások

wizard-custom = Egyedi

wizard-import = Importálás

wizard-import-title = Példányarchívum importálása

wizard-import-filter = Példányarchívumok

wizard-import-note = Vizsgáld meg a Prism/MultiMC vagy a CurseForge .zip fájlt, illetve egy .mrpack vagy .twpack fájlt, majd válaszd ki az instáns nevét és a csoportot.

wizard-import-url = Az archívum elérési útja vagy URL-címe

wizard-import-inspect = Ellenőrizze

wizard-import-inspecting = … áttekintése

wizard-import-browse = … weboldal böngészése

wizard-import-source-required = Először válasszon ki egy archívumot, vagy illesszen be egy URL-címet.

wizard-import-preview-hint = Ellenőrizd az archívumot, hogy megtekintsd a formátumát, a Minecraft-verziót és a mod-betöltőt.

wizard-import-format-prism = Prism / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Modrinth

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanília

wizard-import-loader-fabric = Szövet

wizard-import-loader-quilt = Patchwork

wizard-import-loader-forge = Forge

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Hagyományos szövet

wizard-import-loader-cleanroom = Tiszta helyiség

wizard-import-loader-horizon = Horizont

wizard-import-entries = { $count } fájlok

wizard-import-overrides = { $count } felülírja

wizard-import-missing-title = Kézi letöltést igénylő modok

wizard-import-missing-hint = Nincs beállítva CurseForge API-kulcs, vagy a szerző letiltotta a harmadik féltől történő letöltéseket. Nyisd meg az egyes projekteket a böngésződben, és helyezd a JAR-fájlokat az instáns „mods” mappájába.

wizard-import-open-mod = Projekt megnyitása { $id }

wizard-import-required = kötelező

wizard-import-success = Beolvasta a „{ $name }” fájlt.

wizard-import-missing-status = { $count } A mod(ok) továbbra is manuálisan kell letölteni.

wizard-import-finish = Befejezés

wizard-import-install = Példány importálása

wizard-import-installing = … importálása

wizard-coming-soon = Hamarosan elérhető

wizard-soon = Hamarosan

wizard-refresh = Frissítés

wizard-refresh-versions-title = A Minecraft-verziók listájának újratöltése

wizard-refresh-loaders-title = A mod-betöltő verzióinak újratöltése

wizard-loader-none-label = Nincs

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horizon (Rust)

wizard-unsupported-short = nem támogatott

assist-minecraft-access-hint = Alapvető funkciók: képernyőolvasó és 3D-s térbeli navigáció

assist-sound-physics-hint = Opcionális: térbeli akusztika és irányított visszhangok

assist-echosight-hint = Irányított hangradar és prioritás szerinti feliratok

assist-subtitles-hint = A játékvilágban megjelenő irányjelző feliratjelölők

assist-visible-sound-hint = A játékvilágban megjelenő blokkok/objektumok hangjainak legfontosabb jellemzői

assist-soundsight-hint = Vizuális figyelmeztető gyűrű és továbbfejlesztett feliratok

## Modrinth browser

modrinth-title = Modok böngészése és letöltése

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }

modrinth-categories = Kategóriák

modrinth-sort = Rendezés

modrinth-sort-relevance = Relevancia

modrinth-sort-downloads = A leggyakrabban letöltöttek

modrinth-sort-updated = Legutóbb frissítve

modrinth-sort-newest = Legújabb

modrinth-search = Modrinth-modok keresése:…

browser-search-modrinth-mod = Modrinth-modok keresése:…

browser-search-modrinth-resourcepack = Modrinth-erőforráscsomagok keresése…

browser-search-modrinth-shader = Modrinth-shaderek keresése…

browser-search-curseforge-mod = Modok keresése a CurseForge-on:…

browser-search-curseforge-resourcepack = … keresése a CurseForge erőforráscsomagjai között

browser-search-curseforge-shader = … árnyékolók keresése a CurseForge-on

modrinth-searching = Keresés a Modrinth-on:…

modrinth-type-to-search = Írja be a keresendő szöveget.

modrinth-no-results = Nincs olyan MC-mod, amely megfelelne a „{ $query }” kifejezésnek { $version }{ $loader }.

modrinth-installed = telepítve

modrinth-queued = sorba állítva

modrinth-by = szerző: { $author } · { $downloads } letöltés

modrinth-by-author = szerző: { $author }

modrinth-download-count = { $downloads } letöltések

modrinth-unknown-author = ismeretlen

modrinth-select = Válasszon ki egy modot, hogy megvizsgálja!

modrinth-version = Verzió

modrinth-loading-versions = Verziók betöltése…

modrinth-latest = Legfrissebb ({ $version })

modrinth-latest-compatible = Legújabb kompatibilis

modrinth-no-mods = Nincs kiválasztott mod

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } selected

modrinth-clear = Törlés

modrinth-review = … áttekintése és megerősítése

modrinth-review-title = Minden sorba állított módosítást és az ahhoz szükséges függőségeket is feldolgozza a jóváhagyás céljából

modrinth-filters = Szűrők

modrinth-selected-version = Kiválasztott változat

modrinth-select-for-download = Kattintson a letöltéshez

modrinth-remove-from-queue = Eltávolítás a várólistából

curseforge-key-required = A CurseForge keresőjéhez szükség van a személyes API-kulcsodra.

curseforge-key-hint = Adja hozzá a Beállítások → API-kulcsok menüpontban, vagy telepítse a modokat manuálisan: töltse le a .jar fájlt a böngészőjében, majd a Modok fülön válassza az „Hozzáadás” lehetőséget.

curseforge-install = Telepítés

curseforge-installed = Telepítve: { $name }.

curseforge-imported = A { $name } fájlt átmásoltam a mods mappába.

curseforge-blocked = Letöltés blokkolva

curseforge-fallback-title = Kézi letöltés szükséges

curseforge-fallback-desc = A { $name } közvetlen terjesztése blokkolva van, ezért az indítóprogram nem tudja letölteni. Nyisd meg a böngésződben a letöltéshez, majd importáld a letöltött .jar fájlt.

curseforge-open-browser = Megnyitás a böngészőben

curseforge-import-jar = A letöltött .jar fájl importálása…

modrinth-category-optimization = Optimalizálás

modrinth-category-utility = Segédprogram

modrinth-category-library = Könyvtár

modrinth-category-worldgen = Világgenerálás

modrinth-category-accessibility = Akadálymentesség

modrinth-category-technology = Technológia

modrinth-category-adventure = Kaland

modrinth-category-decoration = Dekoráció

modrinth-category-mobs = Tömegek

modrinth-category-equipment = Felszerelés

modrinth-category-food = Élelmiszer

modrinth-category-storage = Tárolás

modrinth-category-transportation = Közlekedés

modrinth-category-game-mechanics = Játékmechanika

## Mod download review

review-title = Letöltés megerősítése

review-desc = A következő modokat fogod letölteni – csak a bejelölt sorok kerülnek letöltésre.

review-resolving = A modok és azok függőségeinek feloldása…

review-mod = Mod

review-version = Verzió

review-file = Fájl

review-source = Forrás

review-size = Méret

review-required-by = a { $mods } által előírt

review-already-installed = már telepítve van

review-selection = a választása

review-advisory = Kihagyva: { $note }

review-empty = A sor üres.

review-downloading =
    Downloading { $count } { $count ->
        [one] file
       *[other] files
    }…

review-will-download = { $selected } sor a { $total } sorok közül kerül letöltésre

review-back = Vissza

review-confirm = Megerősítés és letöltés

review-confirm-button = … letöltése

review-confirm-title = Minden bejelölt fájlt (SHA-1-ellenőrzéssel) letölt az adott példány „mods” mappájába

review-downloaded =
    Downloaded { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = A letöltés nem sikerült: { $error }

## Pack install modals

install-title = Modpack telepítése

install-reading = Olvasási csomag: „… ”

install-instance-name = Példány neve

install-busy = … telepítése

install-confirm = Modpack telepítése

install-title-attr = A csomag letöltéseit és felülírásait egy új példányba helyezi át

install-files = { $count } fájlok

install-downloaded-title = { $downloads } letöltve, { $overrides } felülírások kibontva

install-vanilla = Vanília

install-latest-stable = (legújabb stabil verzió)

twpack-title = .twpack fájl importálása

twpack-reading = Olvasási csomag: „… ”

twpack-desc = A csomag modokat, konfigurációs fájlokat, erőforráscsomagokat és árnyékolócsomagokat tartalmaz – soha nem tartalmaz naplófájlokat, összeomlásjelentéseket vagy natív fájlokat. Minden archívum elérési útját a kicsomagolás előtt ellenőrizzük.

twpack-import-busy = … importálása

twpack-import = .twpack fájl importálása

twpack-import-title = Ellenőrzi az összes archívum elérési útját, majd kibontja azokat egy új példányba

twpack-entries = { $count } bejegyzés

## Icon picker

icons-title = Példány ikon

icons-close = Bezárás

icons-close-aria = Az ikonválasztó bezárása

icons-sources-aria = Ikonok forrásai

icons-tab-prism = Prism / Freesm

icons-tab-legacy = Klasszikus (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Egyedi kép:…

icons-choose-aria = Válasszon egy példányikont

icons-custom-desc = Válasszon ki egy PNG, JPG, SVG, WEBP vagy ICO fájlt a merevlemezről. A fájl átmásolódik az instancia könyvtárába, így az instancia önálló marad.

icons-copying = … másolása

icons-choose-file = Válassza ki a „… ” fájlt

## Accent picker

accent-builtin = beépített

accent-preset-title = { $name } kiemelés

accent-preset-aria = { $name } kiemelő szín

accent-custom = Egyedi kiemelő szín

accent-hex = Kiemelés hexadecimális értéke

accent-invalid = érvénytelen hexadecimális érték

accent-live = élő előnézet

## 3D skin viewer

skin-3d-unavailable = 3D-előnézet nem elérhető

skin-outer-toggle = A sapka/kabát külső rétegének be- és kikapcsolása

skin-outer = Külső réteg: { $state }

## Servers

servers-title = Kiszolgálók és P2P

servers-new = Új szerver

servers-scanning = Szerverek keresése:…

servers-empty-title = Még nincsenek helyi szerverek

servers-empty-body = Hozz létre egyet a varázsló segítségével — Vanilla, Paper, Purpur, Fabric vagy a Rust-natív PumpkinMC.

server-state-running = Futás

server-state-starting = Kezdés

server-state-stopping = Megállás

server-state-stopped = Megállt

server-connect = Minekube Connect

server-tunnel-active = Az alagút üzemel

server-waiting-endpoint = Várakozás az… végpontra

server-offline = Offline

server-copy-share = Másolás, megosztás, link

server-start-tunnel = Indítsa el az alagút aktiválását

server-reinstall-connect = A Connect bővítmény (újra)telepítése

server-offline-notice = Offline szerverre vonatkozó figyelmeztetés: Az „online-mode=false” beállítás mellett bárki csatlakozhat bármilyen felhasználónévvel, illetve hamis rendszergazdai UUID-ket is használhat.

server-install-authme = Az AuthMeReloaded telepítése (ajánlott offline szerverekhez)

server-graceful-stop = Kíméletes leállás

server-start = Kezdés

server-restart = Újraindítás

server-open-folder = Mappa megnyitása

server-edit-properties = Tulajdonságok szerkesztése

server-delete = Törlés

server-no-output = Még nincs kimenet — indítsa el a szervert.

server-console-running = konzolparancs…

server-console-stopped = Először indítsd el a szervert!

server-props-aria = A szerver tulajdonságainak szerkesztése

server-props-title = server.properties — { $id }

server-props-saved = A beállítások mentve lettek — a változások érvénybe lépéséhez indítsa újra a szervert.

server-action-failed = A szerver művelete sikertelen volt

server-save-failed = A mentés nem sikerült

server-authme-installed = Az AuthMeReloaded a plugins/ mappába lett telepítve.

server-connect-installed = A Minekube Connect bővítmény telepítve a plugins/ mappába.

server-share-copied = A cím másolva — küldd el a barátaidnak!

server-share-copy-failed = A másolás nem sikerült — válassza ki a címet manuálisan.

server-delete-title = Törölni szeretné a szervert?

server-delete-message = Ezzel a paranccsal a szerverkönyvtár és az abban található összes fájl törlődik.

server-created = A { $name } szerver létrehozva.

server-orphaned-badge = Árvává vált (Futás)

server-kill-orphaned = Árvult folyamat leállítása

server-connect-status-disabled = Fogyatékkal élők

server-connect-instructions = A barátok az interneten keresztül, a megosztási címen keresztül csatlakoznak, miközben a szerver fut — portátirányítás nélkül. A cím a következő formátumú: yourname.connect.minekube.net.

server-connect-enable = A Connect engedélyezése

server-connect-disable = A „Connect” funkció letiltása

server-connect-install = Bővítmény telepítése

server-connect-remove = Kapcsolat bontása

server-connect-enabled-toast = A Minekube Connect engedélyezve — a bővítmény a szerver következő indításakor települ.

server-connect-disabled-toast = A Minekube Connect le van tiltva.

server-connect-removed = A Minekube Connect bővítmény eltávolítva.
# server control panel

servers-manage = Kezelés

server-tab-console = Konzol

server-tab-files = Fájlok

server-tab-properties = Tulajdonságok

server-tab-startup = Startup

server-tab-backups = Biztonsági mentések

server-tab-network = Hálózat

server-metric-cpu = CPU

server-metric-memory = Memória

server-metric-disk = Lemez

server-metric-uptime = Üzemidő

server-metric-state = Állam

server-metric-disk-hint = A szerver mappa teljes mérete.

server-address-label = Szervercím

server-address-copied = A szerver címe másolva.

server-copy-address = A szerver címének másolása

server-props-native-hint = A natív szerverek a portjukat a Pumpkin.toml fájlban tárolják — itt csak a szerver-port beállítása érvényesül.

server-startup-preview = Indítóparancs

server-startup-memory-min = Minimális memória (MiB)

server-startup-memory-max = Maximális memória (MiB)

server-startup-port = Kikötő

server-startup-jvm-flags = Egyéni JVM-parancssoropciók

server-startup-jvm-hint = Szóközzel elválasztva; a memóriajelzők elé illesztve.

server-startup-java = Java futtatási környezet

server-startup-java-hint = A „Blank” beállítás a szerververzióhoz az automatikusan felismert legjobb futási környezetet választja ki.

server-startup-eula = A felhasználói licencszerződés automatikus elfogadása

server-startup-eula-hint = Indításkor az „eula=true” értéket írja be; az „off” beállítás esetén az elfogadás függőben marad, amíg az eula.txt fájlt nem szerkeszted.

server-startup-running-block = A szerver indítási beállításainak módosítása előtt állítsa le a szervert.

server-startup-saved = A rendszerindítás beállítása elmentve — a következő indításkor érvénybe lép.

server-files-name = Név

server-files-size = Méret

server-files-modified = Módosítva

server-files-new-folder = Új mappa

server-files-folder-name = Mappa neve

server-files-folder-created = A mappa létrehozása megtörtént.

server-files-upload = Fájlok feltöltése

server-files-uploaded = { $count } fájl(ok) feltöltve.

server-files-archive = Archívum – Kiválasztott

server-files-archived = Archiválva a { $name } oldalon

server-files-delete-selected = Kijelölt elemek törlése

server-files-delete-confirm = Törölje a { $count } kijelölt bejegyzéseket?

server-files-deleted = { $count } elem(ek) törölve.

server-files-not-editable = Itt csak a szöveges konfigurációs fájlokat lehet szerkeszteni — az egyéb fájlokhoz használja az „Open Folder” funkciót.

server-files-empty = Ez a mappa üres.

server-files-editor-title = Szövegszerkesztő

server-files-unsaved = Még nem mentett módosítások

server-files-discard = Elvetés

server-files-saved = A fájl mentve.

server-backups-desc = A biztonsági mentések a „world” és az „identity” konfigurációs fájlokat ZIP-fájlba tömörítik, és a szerver biztonsági mentési mappájába mentik.

server-backups-create = Biztonsági másolat készítése

server-backups-created = Létrehozva

server-backups-created-toast = A biztonsági másolat elkészült.

server-backups-empty = Még nincsenek biztonsági másolatok.

server-backups-restore = Visszaállítani a biztonsági másolatot?

server-backups-restore-confirm = Visszaállítsa a { $name } fájlt az aktuális szerverfájlok helyett?

server-backups-restored = A biztonsági másolat visszaállítva — indítsa újra a szervert a változások érvénybe lépéséhez.

server-backups-delete-confirm = Törölje a { $name } elemet?

server-network-connect-desc = A Minekube Connect nyilvános megosztási címet rendel ehhez a szerverhez. Engedélyezze ezt a létrehozási varázslóban.

## New server wizard

newserver-title = Új szerver

newserver-aria = Új szerver

newserver-step1 = Válassza ki a szerver szoftvert.

newserver-checking = A rendelkezésre álló verziók ellenőrzése:…

newserver-cpu = Fogadó CPU-cél: { $target } — a natív fordítások ehhez vannak rendelve ({ $label }).

newserver-step2 = Válassza ki a { $software } verzióját.

newserver-fetching = Verziók lekérése:…

newserver-step3 = Név, port és memória.

newserver-name = Szerver neve

newserver-name-placeholder = A szerverem

newserver-port = Kikötő

newserver-memory = Memória: { $min }-{ $max } MiB

newserver-max-below-min = A maximális memóriaérték alacsonyabb a minimálisnál — a jelzőt kihagyják.

newserver-step4 = Ki fér hozzá a szerverhez?

newserver-local = Csak helyi

newserver-local-desc = LAN és localhost — nincs alagút.

newserver-connect = A Minekube Connect alagút engedélyezése

newserver-connect-desc = A barátok portátirányítás nélkül csatlakoznak az interneten keresztül (connect.minekube.com).

newserver-offline = Offline mód (online-mode=false)

newserver-offline-desc = Engedélyezi a feltört / harmadik féltől származó klienseket. A TwilightMC az AuthMeReloaded használatát javasolja ezekhez a szerverekhez.

newserver-offline-warning = Értesítés az offline szerverről: Az „online-mode=false” beállítás mellett bárki csatlakozhat bármilyen felhasználónévvel, illetve hamis rendszergazdai UUID-ket is használhat. Ezt követően a szerverkártyáról egy kattintással telepítheted az AuthMeReloaded programot.

newserver-create = Szerver létrehozása

newserver-creating = … létrehozása

newserver-next-networking = Következő: Hálózatépítés

newserver-next = Következő

newserver-back = Vissza

software-paper-note = Nagy teljesítményű Bukkit-szerver

software-purpur-note = Papírvilla, maximális testreszabhatóság

software-vanilla-note = Hivatalos Mojang-szerver

software-fabric-note = Könnyűsúlyú mod-betöltő

software-pumpkin-note = Többszálas natív szerver

software-velocity-note = Modern proxy (világ nélkül)

software-forge-note = Mod-betöltő — automatikus telepítő

software-neoforge-note = Mod-betöltő, automatikus telepítő

software-steel-note = Helyi szerver, automatikus letöltés

## BareBones gate

barebones-title = BareBones sablon szükséges

barebones-aria = BareBones sablon szükséges

barebones-message = A CleanroomMC-hez a BareBones Template (Cleanroom) modok (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) szükségesek az 1.12.2-es verzió biztonságos indításához.

barebones-install = Telepítsd a Modrinth-ről származó alapmodokat – nincs szükség kulcsra

barebones-install-note = Fugue, MixinBooter, ConfigAnytime az 1.12.2-es verzióhoz (Forge)

barebones-import = A letöltött .zip fájl importálása:…

barebones-import-note = CurseForge-csomag ZIP-fájl (manifest.json + overrides/)

barebones-open = Nyisd meg a BareBones sablont a CurseForge-on

barebones-open-note = Töltsd le onnan a ZIP-fájlt, majd importáld ide

barebones-scalar = A Scalar Legacy kizárólag a CurseForge-on érhető el: az egykattintásos telepítés a másik háromra is kiterjed, és a kapun anélkül is át lehet jutni.

barebones-close = Bezárás

barebones-launch = 1.12.2-es verzió kiadása

barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = A Scalar Legacy kizárólag a CurseForge-on érhető el, ezért kihagytuk — a feltétel ennek hiányában is teljesül. Ha azt is szeretnéd, töltsd le a teljes BareBones ZIP-fájlt.

barebones-imported =
    Imported { $name } { $version }: { $count } { $count ->
        [one] override file
       *[other] override files
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listed mod file was
       *[other] listed mod files were
    } not downloaded — add a CurseForge API key in Settings > API Keys to fetch them automatically.

barebones-import-filter = CurseForge modcsomag

barebones-import-title = CurseForge-modcsomag ZIP-fájl importálása

## Install prompts

install-modpack-title = Modpack telepítése

install-modpack-drop = Helyezz ide egy .mrpack vagy .twpack fájlt

install-modpack-or-paste = vagy írd be az alábbi mezőbe az elérési útját vagy URL-jét

install-modpack-placeholder = C:\downloads\pack.mrpack  |  https://modrinth.com/…

install-modpack-installing = … telepítése

install-modpack-install = Telepítse az .mrpack fájlt

delete-title = Példány törlése

delete-body = Töröljem a { $name } mappát és az összes hozzá tartozó játékfájlt?

delete-move-trash = Kukába helyezés

delete-move-trash-title = A mappát az instance gyökérkönyvtár melletti .twilight-trash mappába helyezi át

delete-permanently = Végleges törlés

delete-permanently-title = Véglegesen eltávolítja ezt az példánykönyvtárat

prompt-rename-title = Az példány átnevezése

prompt-rename-message = Válasszon új megjelenítési nevet a { $name } számára.

prompt-rename-placeholder = Példány neve

prompt-rename-confirm = Átnevezés

dialog-export-instance = Példány exportálása

dialog-export-twpack = Példány exportálása .twpack formátumban

dialog-export-zip = Példány exportálása .zip formátumban

filter-zip-archive = Zip-tárhely

filter-twilight-pack = Alkonyat-csomag

filter-images = Képek

filter-mods = Modok

edit-add-mods-title = Modok hozzáadása

dev-warning-banner = Nem támogatott / Fejlesztői mód: Az aláírás nélküli fejlesztői verziók, a HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 beállítás és a --developer-single-player parancs nem támogatottak, és károsíthatják a világokat, illetve tönkretehetik a mentéseket.

dev-copy-command-unredacted = A cenzúrázatlan indítási parancs másolása (tokeneket tartalmaz)

dev-copied-command-unredacted = A cenzúrázatlan indítási parancsot lemásoltam — ezt titokban kell tartani.

dev-unredacted-warning = Ez a parancs élő munkamenet-azonosítókat tartalmaz. Csak helyi hibakeresés céljából másold le, és soha ne add tovább!

dev-provenance = Származás

settings-dev-horizon = A Horizon fejlesztőjének zászlai

settings-dev-horizon-desc = Ezek a beállítások kizárólag a Horizon (natív Rust) indításaira vonatkoznak, és csak akkor kerülnek beépítésre, ha a Fejlesztői mód engedélyezve van.

settings-dev-horizon-offline = Állítsa be a HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 értéket (forráskódból történő fordítás / aláírás nélkül)

settings-dev-horizon-single-player = Pass --developer-single-player

settings-dev-horizon-allow-unsigned = A nem aláírt vagy helyi, forráskódból összeállított Horizon bináris fájlok engedélyezése

settings-dev-rss = Indítófolyamat RSS

settings-dev-cas-blobs = CAS-blobok

settings-dev-cas-size = CAS-szám

settings-dev-last-launch = Az indítás utolsó fázisai

settings-dev-phase-preflight = Előzetes ellenőrzés

settings-dev-phase-assets = Eszközök

settings-dev-phase-natives = Bennszülöttek

settings-dev-phase-spawn = Spawn

settings-dev-phase-total = Összesen

settings-dev-ms = { $value } ms

settings-dev-no-launch = Eddig még nem mértek felbocsátást.

settings-dev-history = A fejlesztő kiadási előzményei

settings-dev-history-desc = Korlátozott eredet-napló a fejlesztői módban végrehajtott indításokhoz.

settings-dev-history-clear = Előzmények törlése

settings-dev-history-clear-confirm = Törölni az összes rögzített fejlesztői indítást?

settings-dev-history-cleared = A fejlesztői kiadások története törölve.

settings-dev-history-empty = Nem rögzítettek indítást.

settings-dev-history-flags = Zászlók

settings-dev-config-redacted = Az érzékeny kulcsokat és azonosítókat a rendszer automatikusan elrejti.

dev-mode-tap-hint = Érintse meg többször a { $remaining } elemet a Fejlesztői mód feloldásához.

dev-mode-disabled = A fejlesztői mód ki van kapcsolva.

dev-mode-active = Fejlesztői mód

dev-mode-badge = Fejlesztő

settings-dev-master = Az alkalmazásfejlesztői mód engedélyezése

settings-dev-master-desc = Főkapcsoló a diagnosztikához, a hibakeresési jelzőkhöz és a Horizon fejlesztői származási adatokhoz. Kikapcsolásakor az összes fejlesztői eszköz azonnal elrejtésre kerül.

about-brand-title = TwilightMC { $channel } v{ $version }

about-workspace = Munkaterület v{ $version }

about-host = Házigazda { $os } / { $arch }

about-updates-title = Frissítések

about-updates-desc = A frissítések mindig a te döntésed: a TwilightMC soha nem kérdez le háttérben egy szervert, és nem telepít semmit anélkül, hogy rákattintanál.

about-updates-deferred = A béta-verziót megelőző fejlesztési tervben szerepel egy manuálisan működtethető, csatornára érzékeny „Frissítések keresése” gomb. Addig is a kiadások oldalon tekintheted át a címkéket és az ellenőrző összegeket.

about-update-channel = Csatorna frissítése

about-update-check = Frissítések keresése

about-update-checking = A GitHub-kiadások ellenőrzése…

about-update-current = Jelenlegi verzió: { $version }

about-update-latest = Legfrissebb hírek a { $channel } oldalon: { $tag }

about-update-newer = Elérhető egy újabb verzió.

about-update-current-ok = Ezen a csatornán mindig naprakész vagy.

about-update-open = A kiadás oldalának megnyitása

about-update-notes = Kiadási megjegyzések

about-update-error = A frissítés ellenőrzése sikertelen: { $error }

about-update-checksums = A letöltött verzió futtatása előtt ellenőrizze a checksums.sha256 fájlt.

about-channels-title = Csatornák áttekintése

about-channel-stable = Stabil

about-channel-stable-desc = Teljes mértékben támogatott kiadások; a hibajavítások kizárólag a legújabb stabil kisverzióba kerülnek be.

about-channel-star = Csillag (Béta)

about-channel-star-desc = A béta-ágból származó, teljes funkcionalitású verzió; ide már csak hibajavítások és finomítások kerülnek be.

about-channel-bolide = Bolide (Alfa)

about-channel-bolide-desc = Gyorsan változó előzetes verziók; a formátumok és a beállítási opciók verzióról verzióra változhatnak.

about-channel-snapshot = Pillanatkép

about-channel-snapshot-desc = A „main” ágból származó folyamatosan frissülő verzió, amelyet minden push alkalmával kicserélnek; soha nem javítják ki.

about-ecosystem-title = Ökoszisztéma és támogatás

about-link-issues = Hiba jelentése

about-link-crowdin = Crowdin-fordítások

about-link-cas = twilight-cas a crates.io oldalon

about-link-discord = Discord-közösség

about-support-title = Önkéntes támogatás

about-support-desc = A TwilightMC ingyenes, hirdetésmentes és telemetria-mentes: soha nem értékesítünk kozmetikai elemeket. A Ko-fi-n keresztül történő adományok önkéntesek, és a jövőbeli kódaláírási költségek fedezésére szolgálnak.

about-security-title = Biztonság és licencelés

about-security-desc = A bináris fájlok előjel nélküliek. A letöltéseket a checksums.sha256 fájl segítségével ellenőrizd, és futtatás előtt állítsd elő őket a nyilvános GitHub Actions munkafolyamatok alapján.

about-license-desc = Többszintű licencelés: a segédprogram-crate-ek (beleértve a twilight-cas-t is) Apache-2.0 licenc alatt állnak; az indítóprogram és az alkalmazás-crate-ek pedig AGPL-3.0 vagy újabb licenc alatt állnak.

about-credits-desc = Köszönet: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin és a Twitter Twemoji (CC-BY 4.0); köszönet cheryy_on_top-nak és mimoji-nak a látás- és hallássérültek számára biztosított akadálymentességhez nyújtott inspirációért.

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Java automatikus letöltése

settings-java-autodownload-desc = Töltsön le egy hitelesített JDK/JRE-t a hivatalos forgalmazóktól a beállított „Java Runtimes” mappába. A közzétett ellenőrző összegeket a kicsomagolás előtt ellenőrizzük.

java-download-major = Java-verzió

java-download-action = Letöltés és telepítés

java-download-working = A Java letöltése { $major }.

java-download-done = Telepített Java { $major }: { $path }

java-download-error = A letöltés nem sikerült: { $error }

## Launcher Home

settings-crash-title = Névtelen baleseti jelentések

settings-crash-desc = Alapértelmezés szerint ki van kapcsolva. A háttérben semmilyen adatot nem gyűjtenek és nem küldenek el. Összeomlás esetén megnyílik a szerkesztett jelentés előnézete, és te döntheted el, hogy másolod-e, hibajelentést nyitsz-e, vagy elküldöd-e.

settings-crash-enabled = A rendszerleállási jelentések előnézetének engedélyezése

settings-crash-prompt = Küldés előtt kérdezzen meg

settings-crash-endpoint = Jelentési végpont

settings-crash-endpoint-hint = A „Küldés” gomb által használt opcionális HTTPS-végpont.

settings-crash-saved = A baleseti jelentés beállításai el lettek mentve.

crash-title = Hiba jelentés (anonimizált)

crash-warning = Ellenőrizze az alábbi sorokat. A „Küldés” gombra kattintás nélkül semmi sem kerül elküldésre.

crash-no-endpoint = Nincs beállított végpont — ehelyett másolja át a jelentést, vagy nyisson meg egy hibajelentést.

crash-disable = Ne kérdezd meg még egyszer!

crash-copy = Jelentés másolása

crash-copied = A vágólapra másolva.

crash-issues = Nyitott hibajelentő rendszer

crash-send = Jelentés elküldése

## Developer debug protocol

crash-sending = … küldése

crash-sent = A jelentés elküldve.

crash-error = A küldés sikertelen: { $error }

crash-close = Bezárás

header-back-home = Vissza a kezdőlapra

nav-back-home-title = Vissza a kezdőlapra

client-oneclient-attribution = Polyfrost által készített közösségi modpack • A Modrinth-ről töltve le

client-oneclient-attribution-polyfrost = Polyfrost által készített közösségi modpack • Letöltve a Polyfrost CDN-ről

client-oneclient-mc-version = Minecraft-verzió

client-oneclient-fetching = Az OneClient verzióinak lekérése…

client-oneclient-fetching-detail = A Modrinth által kiadott, dedikált katalógus elolvasása

client-oneclient-refresh = OneClient-katalógus frissítése

client-oneclient-empty = Jelenleg nincs elérhető OneClient-verzió.

client-oneclient-install = Telepítés és indítás

client-oneclient-installing = … telepítése

client-oneclient-update = Frissítés és elindítás

client-oneclient-installed = Telepítve: { $name }

client-twilightmc-client-title = TwilightMC kliens modcsomag

client-twilightmc-client-desc = Hivatalos „vanilla+” optimalizálási és HUD-csomag

client-twilightmc-client-coming-soon = Hamarosan elérhető

## Accounts

settings-wallpaper = Háttérkép

settings-wallpaper-desc = Háttér megjelenítése az indítóprogram mögött: válasszon egy a csomagban található jelenetet, vagy használjon saját képet.

settings-wallpaper-none = Nincs háttérkép

settings-wallpaper-custom = Egyedi kép

settings-wallpaper-choose-image = Kép kiválasztása

settings-wallpaper-remove = Háttérkép eltávolítása

settings-wallpaper-dim = Az átfedés szilárdsága

settings-wallpaper-blur = Elmosódás

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Alkonyat

settings-wallpaper-preset-ocean = Óceán

settings-wallpaper-preset-forest = Erdő

settings-emoji-pack = Emoji-csomag

settings-emoji-pack-desc = A kezdőképernyőn az emojikhoz használt grafika. A hiányzó szimbólumok helyett a Twemoji kerül használatra.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter-grafika · az alapértelmezett

emoji-pack-noto = Noto színes emoji

emoji-pack-hint-noto = Google-grafika · egyszínű

emoji-pack-fluent-3d = Fluent 3D

emoji-pack-hint-fluent-3d = Microsoft-grafika · fényes 3D

emoji-pack-fluent-color = Fluent Color

emoji-pack-hint-fluent-color = Microsoft-grafika · egyszínű

emoji-pack-fluent-flat = Fluent Flat

emoji-pack-hint-fluent-flat = Microsoft grafika · minimalista, lapos stílusú

emoji-pack-fluent-high-contrast = Fluent High Contrast

emoji-pack-hint-fluent-high-contrast = Microsoft-grafika · erős kontraszt

cas-stats-reflinks = Visszautaló linkek: { $count }

cas-stats-hardlinks = Keményhivatkozások: { $count }

cas-stats-junctions = Csomópontok: { $count }

cas-stats-symlinks = Szimbolikus linkek: { $count }

cas-stats-copies = Másolatok: { $count }

server-tab-overview = Áttekintés

server-tab-analytics = Elemzés

server-tab-filesystem = Fájlrendszer

server-tab-snapshots = Pillanatképek

server-tab-schedules = Menetrendek

server-tab-resources = Források

server-tab-settings = Beállítások

server-tab-activity = Tevékenység

server-overview-loader = Betöltő

server-overview-software = Szoftver

server-overview-version = Verzió

server-overview-java = Java futtatási környezet

server-overview-java-auto = Automatikusan felismerve

server-overview-port = Kikötő

server-overview-disk-of = a { $total } közül

server-overview-recent = Legutóbbi tevékenységek

server-overview-no-activity = Még nem rögzítettek tevékenységet.

server-analytics-desc = A szerver futása közben élő minták; az adott munkamenethez tartozó előzmények megőrzésre kerülnek.

server-analytics-cpu = CPU

server-analytics-memory = Memória (MiB)

server-analytics-disk = Lemez

server-analytics-uptime = Üzemidő

server-analytics-samples = { $count } példák

server-analytics-avg = átlag

server-analytics-peak = csúcs

server-analytics-session = ülés

server-analytics-empty-title = Még nincsenek minták

server-analytics-empty = Indítsa el a szervert, hogy valós idejű adatokat gyűjtsön a CPU-ról, a memóriáról, a lemezről és az üzemidőről.

server-snapshots-desc = Könnyűsúlyú `snapshots/` időpont-alapú pillanatfelvételek (verzió, méret, időbélyeg, megjegyzés, különbség); megkülönböztetve a `backups/` mappától.

server-snapshots-create = Pillanatkép létrehozása

server-snapshots-created-toast = A pillanatkép elkészült.

server-snapshots-empty = Még nincsenek pillanatfelvételek.

server-snapshots-restore = Visszaállítani a pillanatképet?

server-snapshots-restore-confirm = Visszaállítsa a { $name } fájlt az aktuális szerverfájlok helyett?

server-snapshots-restored = A pillanatkép visszaállítva — a változások érvénybe lépéséhez indítsa újra a szervert.

server-snapshots-delete-confirm = Törölje a { $name } elemet?

server-schedules-desc = Ismétlődő feladatok, amelyeket az indítóprogram a szerver futása közben hajt végre.

server-schedules-add = Menetrend hozzáadása

server-schedules-empty = Még nincsenek menetrendek.

server-schedules-action = Akció

server-schedules-command = Konzolparancs elküldése

server-schedules-snapshot = Pillanatkép létrehozása

server-schedules-restart = A szerver újraindítása

server-schedules-command-label = Konzolparancs

server-schedules-interval = Minden (másodperc)

server-schedules-interval-hint = Legalább 10 másodperc.

server-schedules-enabled = Engedélyezve

server-schedules-run-now = Indítsd el most!

server-schedules-executed = A menetrend végrehajtva.

server-schedules-created = A menetrend felkerült.

server-schedules-deleted = A menetrendet eltávolítottuk.

server-schedules-needs-command = Írja be a küldeni kívánt konzolparancsot.

server-schedules-never = Soha

server-schedules-on = A

server-schedules-off = Ki

server-schedules-toggle = Ezt az ütemtervet be-/kikapcsolni

server-schedules-delete-confirm = Törölje a { $action } ütemezést?

server-schedules-col-action = Akció

server-schedules-col-interval = Intervallum

server-schedules-col-last = Utolsó futás

server-schedules-col-state = Állam

server-schedules-interval-value = { $secs }s

server-schedules-running-only = A feladatok csak akkor futnak, amíg a szerver működik.

server-resources-desc = A szerver konfigurációjának megjelenítése és a telepített bővítmények/módok.

server-resources-config = Szerverkonfiguráció

server-resources-port = Kikötő

server-resources-max-players = Maximális játékosok száma

server-resources-motd = A nap képe

server-resources-difficulty = Nehézségi szint

server-resources-gamemode = Játékmód

server-resources-online-mode = Online mód

server-resources-online-hint = Az online mód elutasítja a hitelesítetlen klienseket. A funkció kikapcsolásához az AuthMeReloaded szükséges.

server-resources-saved = A konfiguráció mentve — a változások érvénybe lépéséhez indítsa újra a szervert.

server-resources-content = Bővítmények és modok

server-resources-content-empty = Még nincs telepítve .jar fájl.

server-resources-content-hint = Kattints egy jar-fájlra annak engedélyezéséhez vagy letiltásához; importálj valódi jar-fájlokat a tartalom hozzáadásához.

server-resources-import = .jar fájl importálása

server-resources-imported = { $count } jar fájl(ok) importálva.

server-resources-enabled = Engedélyezve

server-resources-disabled = Fogyatékkal élők

server-resources-folder = Mappa

server-settings-identity = A szerver azonosítója

server-settings-name = Szerver neve

server-settings-name-hint = Az átnevezés során a szerver mappa helye megváltozik – először állítsa le a szervert.

server-settings-rename = Átnevezés

server-settings-renamed = A szerver neve megváltozott.

server-settings-maintenance = Karbantartás

server-settings-auto-eula = A felhasználói licencszerződés automatikus elfogadása

server-settings-auto-eula-hint = Minden indításkor beírja az „eula=true” értéket.

server-settings-orphan-none = Nincs elárvult folyamat.

server-settings-orphan-clean = Az árva eltávolítása

server-settings-danger = Veszélyes zóna

server-settings-delete-hint = Eltávolítja a szerverkönyvtárat és az abban található összes fájlt.

server-activity-desc = A szerver indítóprogramjának műveleteiről vezetett auditnapló (az utolsó 200 bejegyzés).

server-activity-empty = Még nem rögzítettek tevékenységet.

server-activity-col-time = Idő

server-activity-col-event = Esemény

server-activity-col-detail = Részletek

server-activity-refresh = Frissítés

server-activity-started = A szerver elindult

server-activity-stopped = A szerver leállt

server-activity-killed = A szerver leállt

server-activity-orphan_cleaned = Az „Orphan” elem törölve

server-activity-command = Parancs elküldve

server-activity-snapshot_created = Pillanatkép létrehozva

server-activity-snapshot_restored = A pillanatkép helyreállítva

server-activity-file_modified = A fájl módosítva

server-activity-file_uploaded = A fájl feltöltve

server-activity-schedule_executed = A menetrend végrehajtva

server-activity-schedule_failed = A ütemezés nem sikerült

server-activity-renamed = A szerver átnevezése

server-activity-eula = Az EULA beállítása megváltozott

about-link-tangled = Összegabalyodott tükör (csak olvasható)

about-credits-emoji = Emoji-grafikák: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) és Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Java automatikus letöltése...

java-download-vendor = Eladó

java-download-image-type = Csomag típusa

nav-home = Főoldal

page-home-title = Főoldal

page-home-subtitle = A könyvtár áttekintése

home-eyebrow = TwilightMC indítóprogram

home-welcome = Üdvözlünk újra, { $name }

home-welcome-guest = Üdvözöljük a TwilightMC-ben!

home-resume-hint = Az utolsó munkameneted: { $name }

home-resume-empty = Válassz egy példát, és kezdj el játszani!

home-resume-title = A legutóbb lejátszott példány elindítása

home-resume = Legutóbb lejátszott dal folytatása

home-recent = Vissza a játékba

home-open-library = Nyílt könyvtár

home-play = Lejátszás

home-open = Nyitás

home-open-title = Nyissa meg az instance mappát

home-never-played = Még soha nem játszottam vele

home-playtime-minutes = { $count } lejátszási idő

home-playtime-hours = { $count } h játszott

home-no-recent = Még nincsenek nemrég lejátszott példák. Kezdésként válasszon egyet a könyvtárból.

home-discover = Fedezze fel a Modrinth-en

home-discover-desc = A legnépszerűbb közösségi projektek, igény szerint elérhetők. Nincs reklám, nincs szponzor.

home-filter-mods = Modok

home-filter-modpacks = Modcsomagok

home-discover-loading = Projektek betöltése…

home-discover-offline = Offline — Modrinth nem elérhető.

home-discover-empty = Jelenleg nincs semmi trendi.

home-retry = Újrapróbálás

home-install = Telepítés

home-installed = Telepítve: { $name }

home-need-instance = Először hozz létre egy példányt, majd telepítsd a modokat a Home-ból.

home-view-project = Megtekintés

home-system = Rendszerpillanatfelvétel

home-servers-card = Kiszolgálók és P2P

home-servers-card-desc = A szerverek és a peer-kapcsolatok kezelése

home-cas-card = Megtakarított CAS-tér

home-cas-card-desc = { $size } a megosztott linktárban

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Hibakeresési protokoll

settings-dev-debug-protocol-warning = Kizárólag fejlesztői módban. Ezek az végpontok a helyi indítóprogram állapotát teszik közzé – kössék őket a localhost-hoz, és kérjenek API-kulcsot, mielőtt bárhol is közzétennék őket.

settings-dev-debug-http-plain-warning = Egyszerű HTTP: a forgalom nem titkosított.

settings-dev-debug-no-auth-warning = Nincs beállítva API-kulcs: minden helyi hívó megbízható.

settings-dev-debug-http-enabled = HTTP hibakeresési végpont engedélyezése

settings-dev-debug-protocol-port = Kikötő

settings-dev-debug-http-tls = Használja a TLS-t

settings-dev-debug-http-bind = Alapértelmezés szerint a 127.0.0.1 címhez van kötve.

settings-dev-debug-mcp-enabled = MCP végpont engedélyezése

settings-dev-debug-mcp-port = MCP-port

settings-dev-debug-mcp-bind = Alapértelmezés szerint a 127.0.0.1 címhez van kötve.

settings-dev-debug-require-key = API-kulcs szükséges

settings-dev-debug-no-key = Nem generálódott kulcs

settings-dev-debug-generate-key = Kulcs generálása

settings-dev-debug-clear-key = Törlés

settings-dev-debug-copy-key = Másolás

settings-dev-debug-cert = Tanúsítvány

settings-dev-debug-cert-pending = még nem készült el

settings-dev-debug-copy-cert = Útvonal másolása

settings-dev-debug-scopes = Olvasási hatókörök

settings-dev-debug-copy-mcp = MCP-konfiguráció másolása

settings-dev-debug-protocol-refresh = Frissítés

settings-dev-debug-protocol-export = Exportálási napló

settings-dev-debug-skill-path = Hibakeresési készség

settings-dev-debug-protocol-empty = Még nem rögzítettek hibakeresési eseményeket.

settings-dev-debug-key-generated = API-kulcs létrehozva.

settings-dev-debug-copied = A vágólapra másolva.

## Packs

packs-delete-title = Törölje a { $name } részt

wizard-modrinth-packs = Modrinth modcsomagok

wizard-modrinth-search = Modrinth modcsomagok keresése…

wizard-technic-packs = Technic modcsomagok

wizard-technic-search = Technic modcsomagok keresése…

wizard-atlauncher-packs = ATLauncher modcsomagok

wizard-atlauncher-search = Keresés az ATLauncher modcsomagok között:…

wizard-atlauncher-loading = Az ATLauncher modcsomagok betöltése…

wizard-atlauncher-empty = A keresésnek nem felel meg egyetlen ATLauncher-modcsomag sem.

wizard-atlauncher-mc = Minecraft { $version }

wizard-ftb-title = Tápláld a szörnyet!

wizard-ftb-import-only = Az FTB-csomagok kizárólag importálásra szolgálnak. Töltsd le a csomagot az FTB App segítségével vagy a feed-the-beast.com weboldalról, majd importáld ide az archívumot. A TwilightMC nem használ FTB API-kulcsot.

wizard-ftb-import-action = FTB-csomag importálása

wizard-pack-version = Verzió

wizard-pack-install = Telepítés

wizard-pack-installing = … telepítése

settings-services-pastebin = Pastebin szolgáltatás

settings-services-pastebin-desc = Opcionális napló-/hibajelentés-feltöltés és megosztás. A típus, az alap-URL és a token elmentésre kerül; üres alap-URL esetén a szolgáltatás alapértelmezett értéke kerül felhasználásra.

settings-pastebin-type = Szolgáltatástípus beillesztése

settings-pastebin-base-url = Alap-URL

settings-pastebin-token = API-token

settings-pastebin-token-placeholder = opcionális

settings-services-servers = Szolgáltatók

settings-metadata-server = Metadatakiszolgáló

settings-metadata-server-desc = Egyéni Meta v1 alap-URL; üres mező = alapértelmezett Mojang/Prism/Freesm átállási lánc.

settings-assets-server = Eszközszerver

settings-fml-libraries-server = Régi FML-könyvtárak szerver

settings-fml-libraries-server-desc = A Legacy Forge/FML könyvtárak egyéni alap-URL-je (Minecraft 1.5.2 és korábbi verziók); üres mező = alapértelmezett.

settings-user-agent = Felhasználói ügynök

settings-use-default = Alapértelmezett használata

settings-services-api-keys = API-kulcsok

settings-msa-client-id = Microsoft-hitelesítés (MSA-ügyfélazonosító)

settings-msa-client-id-desc = Egyéni felülírás; üres = beépített alapértelmezett érték.

settings-modrinth-token = Modrinth (Modrinth token)

settings-modrinth-token-placeholder = opcionális személyes azonosító

settings-modrinth-token-desc = Beállítás esetén az engedélyezésen keresztül csatolt opcionális személyes token; üres mező = kulcs nélküli. A mentés után többé nem jelenik meg.

settings-technic-key = Technic (Technic API / Platform Key)

settings-technic-api-base = A Technic API alap-URL-je

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = A szolgáltatások elmentve.

wizard-curseforge-packs = CurseForge modcsomagok

wizard-curseforge-search = Keresés a CurseForge modcsomagok között:…

wizard-curseforge-keyless = A CurseForge-hoz API-kulcsra és engedélyezett integrációra van szükség. A beállításokat a Beállítások -> Szolgáltatások -> API-kulcsok -> CurseForge menüpontban végezheted el.

wizard-curseforge-manual-fallback = Nyisd meg a böngészőben a kézi letöltéshez

worlds-browse-curseforge = CurseForge-világok böngészése

worlds-curseforge-title = CurseForge-világok

worlds-curseforge-notice = A CurseForge-világokhoz engedélyezni kell a CurseForge-ot, és szükség van egy API-kulcsra. Ha egy világ terjesztése blokkolva van, nyisd meg a böngésződben, és importáld kézzel.

worlds-curseforge-install = Telepítés

worlds-curseforge-blocked = Terjesztése tiltva

worlds-curseforge-installed = A CurseForge World telepítve.

settings-pastebin-type-custom = Egyedi

platform-custom = Egyedi

platform-import = Importálás

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = Modrinth

platform-technic = Technika

loader-none = Nincs

loader-neoforge = NeoForge

loader-forge = Forge

loader-fabric = Szövet

loader-quilt = Patchwork

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Tiszta helyiség

loader-legacy-fabric = Hagyományos szövet

loader-horizon = Horizon (Rust)

browse-search-worlds-curseforge = Keresés a CurseForge világai között.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }

browse-worlds-filter = Csak letölthető

browse-worlds-no-downloadable = Ezen szűrőnek megfelelő letölthető világ nincs.

browse-worlds-searching = Keresés a CurseForge-on.

browse-worlds-files-loading = A világfájlok betöltése.

browse-worlds-select = Válasszon ki egy világot, hogy megtekintse!

browse-worlds-files-empty = Ehhez a világhoz nincs felsorolva fájl.

browse-worlds-file-version = Világfájl

browse-worlds-download-install = A World letöltése és telepítése

browse-worlds-installing = A „world” telepítése.

browse-worlds-blocked-fallback = Ez a világ terjesztésre zárolva van. Nyisd meg a CurseForge-oldalát a böngésződben, hogy kézzel töltsd le.

browse-worlds-open-page = A CurseForge-oldal megnyitása

browse-worlds-file-meta = MC { $versions } - { $date }

browse-worlds-blocked-file = Terjesztése tiltva

download-stage-downloading = Letöltés

download-stage-installing = Telepítés

download-stage-resolving = Megoldás

download-stage-extracting = Kivonás

edit-components-loader-version = A betöltő verziója: { $version }

edit-components-loader-latest = legújabb stabil verzió

edit-loader-title = Mod-betöltő váltása

edit-loader-desc = Frissíti az adott példány metaadatait. A betöltő-artefaktumok az indításkor kerülnek letöltésre; jelenleg nem kerül sor fájlok másolására.

edit-loader-horizon-note = A Horizon egy natív Rust-motor, és innen nem lehet átállni másra.

edit-select-loader = Mod-betöltő

edit-loader-version = A Loader verziója (üres mező = legújabb stabil verzió)

edit-loader-save = Töltő alkalmazása

edit-loader-saving = Jelentkezés.

edit-loader-saved = A mod-betöltő frissült.

edit-vanilla-title = Nincs telepítve mod-betöltő

edit-vanilla-desc = A Vanilla és a Horizon példányok nem képesek modokat futtatni. Telepítsd a Fabric, a Quilt, a Forge, a NeoForge vagy egy másik támogatott betöltőt a „Version Components” mappába, majd térj vissza ide a modok hozzáadásához.

edit-vanilla-install = Telepíts egy mod-betöltőt

edit-download-mods-vanilla = A modok letöltése előtt telepíts egy mod-betöltőt.

edit-show-incompatible = Összeférhetetlenek megjelenítése

edit-sort-enabled = Engedélyezve

edit-sort-name = Név

edit-sort-version = Verzió

edit-sort-size = Méret

edit-sort-modified = Módosítva

edit-mods-no-match = Nincs olyan telepített mod, amely megfelelne ennek a szűrőnek.

edit-mod-actions = Műveletek

edit-mod-details = A mod részletei

edit-mod-enabled = Engedélyezve

edit-mod-disabled = Fogyatékkal élők

edit-mod-description-empty = Ennek a modnak a metaadatai nem tartalmaznak leírást.

edit-mod-mc-version = Minecraft

edit-mod-filename = Fájl

edit-mod-incompatible-badge = Összeférhetetlen

edit-mod-incompatible-version = Ezt a modot nem a Minecraft { $version } számára készítették.

edit-select-mod-hint = Válasszon ki egy modot, hogy megtekintse annak metaadatait, valamint engedélyezze, letiltsa vagy törölje azt.

edit-view-configs = Konfigurációk megtekintése

edit-view-configs-title = Megnyitja az instancia konfigurációs mappáját

mod-show-incompatible = Összeférhetetlenek megjelenítése

mod-incompatible = Összeférhetetlen

mod-incompatible-title = Összeférhetetlen verzió

mod-incompatible-confirm = Ez a verzió nem egyezik meg az instáns Minecraft-verziójával vagy betöltőjével. Akarod mégis telepíteni?

mod-install-anyway = Mindenképpen telepítsd
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Egyes modok nem töltődtek le automatikusan

curse-blocked-explain = Ezeket a CurseForge-modokat harmadik fél általi terjesztés céljából letiltották, vagy nem sikerült azonosítani őket. Töltsd le őket a böngésződben, majd a TwilightMC automatikusan telepíti a megfelelő JAR-fájlokat a minecraft/mods mappába.

curse-blocked-mod-name = Mod

curse-blocked-open = Nyitás

curse-blocked-open-all = Összes megnyitása

curse-blocked-downloads-watcher = A „Letöltések” mappa figyelése a megfelelő .jar fájlok után

curse-blocked-watching = Letöltések figyelése

curse-blocked-installed = Telepítve

curse-blocked-still-missing = Még mindig hiányzik

curse-blocked-exact-url = A letöltés pontos URL-címe
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Biztonsági adatok a Modgrade-től

modgrade-view-page = Megtekintés a Modgrade-en

modgrade-confirmed-malware = Megerősített kártevő szoftver

modgrade-warning = Biztonsági figyelmeztetés

modgrade-blocked-download = A letöltés blokkolva: ezen a platformon rosszindulatú szoftvert észleltek

modgrade-not-checked = Nincs bejelölve

modgrade-offline = Offline: gyorsítótárban tárolt biztonsági adatok használata

modgrade-feed-enabled = Modgrade kártevő-adatfolyam (offline, telemetria nélkül)

modgrade-live-lookup-enabled = Modgrade élő projektkeresés (önkéntes csatlakozás)

modgrade-settings-section = Modgrade Security

settings-instances-source = Az példánykönyvtár forrása

settings-instances-source-twilightmc = TwilightMC könyvtár

settings-instances-source-prism = Prism / MultiMC könyvtár

settings-instances-source-freesm = Freesm könyvtár

settings-instances-source-auto = Automatikus (lehetőleg Prism/Freesm)

dialog-export-mrpack = Modrinth-csomag exportálása

filter-mrpack = Modrinth-csomag (.mrpack)

edit-export-mrpack = .mrpack fájl exportálása

settings-unlocked-secrets = Felfedett titkok

settings-unlocked-secrets-desc = Az általad felfedezett titkos témák.

settings-secret-theme = Titkos téma

easter-egg-unlocked = Titkos téma feloldva: { $name }

badapple-title = Rossz alma!!

badapple-play = Lejátszás

badapple-pause = Szünet

badapple-reset = Visszaállítás

badapple-close = Bezárás

badapple-canvas-label = „Bad Apple” sziluettanimáció

badapple-note = Egy fekete-fehér sziluettből álló tisztelgés. Hanganyag nem tartozik hozzá.

theme-preset-christmas-dark = Karácsonyi sötétség

theme-preset-christmas-light = Karácsonyi fény

settings-seasonal-theme = Szezonális téma (automatikus karácsonyi beállítás decemberben)

settings-seasonal-theme-desc = Decemberben automatikusan átvált a „Christmas Dark” vagy a „Christmas Light” módra.

settings-seasonal-enabled = A szezonális téma engedélyezve van.

settings-seasonal-disabled = A szezonális téma le van tiltva.

settings-december-banner = December van – mit szólnál egy karácsonyi sötéthez vagy világoshoz?

settings-december-apply = Karácsonyi téma alkalmazása

settings-december-dismiss = Elutasítás
# Version Components (Prism-style component stack)

vc-loading = Komponensek betöltése.

vc-filter-placeholder = Szűrőalkatrészek.

vc-col-name = Név

vc-col-version = Verzió

vc-col-type = Típus

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod-betöltő

vc-kind-intermediary = Közvetítő leképezések

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar-módosítás

vc-kind-custom = Egyedi

vc-badge-custom = Egyedi

vc-badge-disabled = Fogyatékkal élők

vc-toggle-enabled = Be van kapcsolva

vc-saved = Az összetevő el lett mentve.

vc-removed = Az alkatrész eltávolítva.

vc-customized = A komponens helyi javításként testreszabva.

vc-reverted = A helyi javítás visszavonva.

vc-version-changed = A verzió beállítása: { $version }.

vc-patch-saved = A javítás elmentve.

vc-added = A komponens hozzáadva.

vc-jarmod-added = Hozzáadva a Jar-mod.

vc-install-loader = A Loader telepítése...

vc-change-version = Verzió módosítása...

vc-move-up = Feljebb

vc-move-down = Lefelé

vc-remove = Eltávolítás

vc-customize = Személyre szabás

vc-revert = Visszavonás

vc-edit-json = JSON szerkesztése...

vc-add-empty = Üres hozzáadása...

vc-add-jarmod = Hozzáadás a Minecraft.jar fájlhoz...

vc-download-all = Összes letöltése

vc-reload = Újratöltés

vc-apply = Jelentkezés

vc-add = Hozzáadás

vc-loader-installed = A betöltő telepítve.

vc-loader-note = A megfelelő köztes leképezések és az LWJGL szükség szerint automatikusan hozzáadódnak.

vc-mapping-version = Közbenső változat (üres = egyezik a Minecrafttal)

vc-mapping-version-hint = megegyezik a Minecrafttal

vc-change-version-title = Verzió módosítása: { $name }

vc-version-search = Verziók keresése.

vc-version-manual = Vagy adja meg a verziószámot kézzel.

vc-no-versions = Nem találtak verziókat.

vc-type-release = Kiadás

vc-type-snapshot = Pillanatkép

vc-type-old-beta = Régi béta

vc-type-old-alpha = Régi Alfa

vc-recommended = ajánlott

vc-detail-kind = Típus

vc-detail-local-patch = Helyi javítás

vc-detail-requires = Szükséges

vc-edit-json-hint = A helyi javítások szerkesztése /<uid>.json felülírása. Az UID nem módosítható.

vc-empty-name = Alkatrész neve

vc-download-all-done = A következő komponenseket töltötte be: { $count }.

vc-detail-provenance = Származás

vc-provenance-upstream = Upstream Meta

vc-detail-conflicts = Konfliktusok

common-copied = Másolva

server-copy-failed = A másolás nem sikerült

server-state-crashed = Baleset történt

server-section-minecraft = Minecraft

server-tab-software = Szoftver

server-tab-plugins = Bővítmények

server-address = Szervercím

server-backups-open = Nyitás

server-snapshots-note = Megjegyzés

server-snapshots-meta = Verzió / fájlok

server-snapshots-created = A pillanatkép elkészült.

server-software-desc = A szerver szoftverét és a Minecraft verzióját a helyén cserélheti, frissítheti, régebbi verzióra állíthatja vissza vagy újratelepítheti. A `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` és `eula.txt` fájlok megmaradnak.

server-software-current = Jelenlegi

server-software-label = Szerver szoftver

server-software-version = Minecraft-verzió

server-software-loader-version = A betöltő verziója (opcionális)

server-software-preserve = A `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` és `eula.txt` fájlok megmaradnak; az elavult artefaktumot újra feloldják.

server-software-blocked-running = A szoftver cseréje előtt állítsa le a szervert.

server-software-applying = Jelentkezés.

server-software-apply = Szoftver telepítése

server-software-updated = A szerver szoftvere frissült.

server-plugins-desc = A `plugins/` (Paper/Purpur/Velocity) vagy a `mods/` (Fabric/Forge/NeoForge) mappában található `.jar` fájlok kezelése; engedélyezés/letiltás (`.jar.disabled`), feltöltés, törlés és egy kattintással történő telepítés a Modrinth-ről. Modgrade biztonsági ellenőrzésen átesett.

server-plugins-add-local = .jar fájl feltöltése

server-plugins-empty = Nincs telepítve semmilyen bővítmény vagy mod.

server-plugins-added = A bővítmény hozzáadva.

server-plugins-installed = A bővítmény telepítve.

server-plugins-delete-confirm = Törölje a { $name } elemet?

server-plugins-enable = Engedélyezés

server-plugins-disable = Letiltás

server-plugins-search-placeholder = Modrinth-bővítmények / modok keresése...

server-plugins-no-results = Nincs találat.

server-plugins-install = Telepítés

server-stop = Állj!

security-passed = Megfelelt / Átment

security-warning = Figyelem

security-confirmed-malware = Megerősített kártevő szoftver

security-unverified = Nem ellenőrzött / Törölve

security-not-checked = Nincs bejelölve

security-scan-safety = Biztonsági szkennelés

security-scan-plugins-safety = A beolvasó bővítmények biztonsága

security-scanning = Beolvasás.

security-scanned = A biztonsági ellenőrzés befejeződött.

security-scan-failed = A szkennelés sikertelen volt.

security-attribution = Biztonsági adatok a Modgrade-től.

security-section = Biztonság és rosszindulatú programok ellenőrzése

security-offline-note = Az offline malware.json-adatforrás modulonként egyáltalán nem használ telemetriát; az élő lekérdezés csak a nyilvános Modrinth/CurseForge-azonosítókat vagy kiválasztott fájl-hashértékeket kér le, amikor elindul.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline kártevőadat-forrás (malware.json, ETag)

modrinth-hash-check-enabled = Modrinth hash-ellenőrzés (version_file SHA-1)

security-block-malware = A megerősített kártevő szoftverek nem tölthetők le.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java és a memória

inst-settings-tab-window = Ablak és konzol

inst-settings-tab-env = Környezet és parancsok

inst-settings-tab-notes = Megjegyzések

inst-settings-override = Globális beállítások felülírása

inst-settings-reset = Visszaállítás a globális alapértékekre

inst-settings-save = Beállítások mentése

inst-settings-saved = Az példánybeállítások el lettek mentve.

inst-settings-reset-done = Az példányszintű felülírások visszaállnak a globális alapértékekre.

inst-settings-loading = Az példány beállításainak betöltése...

inst-settings-save-failed = Nem sikerült elmenteni az példány beállításait.

inst-settings-using-global = A globális indító beállításainak használata.

inst-settings-java-title = Java telepítése

inst-settings-java-select = Felfedezett Java futtatókörnyezet

inst-settings-java-auto = Automatikus felismerés / Általános alapértelmezés

inst-settings-java-path = Egyedi Java-futtatható fájl

inst-settings-java-path-placeholder = A javaw / java futtatható fájl elérési útja

inst-settings-java-browse = Böngészés...

inst-settings-java-skip-compat = A Java-kompatibilitási ellenőrzés kihagyása

inst-settings-memory-title = Memória és szemétgyűjtő

inst-settings-memory-min = Minimális memória (MiB)

inst-settings-memory-max = Maximális memória (MiB)

inst-settings-gc-preset = GC-beállítás

inst-settings-gc-default = Alapértelmezett

inst-settings-gc-auto = Auto

inst-settings-gc-zgc = ZGC generáció

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikar G1GC-je

inst-settings-gc-custom = Egyedi

inst-settings-jvm-args-title = További JVM-argumentumok

inst-settings-jvm-mode = Argumentum alkalmazása

inst-settings-jvm-mode-replace = A globális JVM-argumentumok felülírása

inst-settings-jvm-mode-append = Hozzáadás a globális JVM-argumentumokhoz

inst-settings-jvm-args-placeholder = pl. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Játékablak

inst-settings-window-maximized = Indítás maximális méretben / Teljes képernyős módban

inst-settings-window-width = Ablak szélessége (px)

inst-settings-window-height = Ablak magassága (px)

inst-settings-console-title = Konzol és fiók

inst-settings-console-inherit = Globális változó öröklődése

inst-settings-console-yes = Igen

inst-settings-console-no = Nem

inst-settings-show-console = A futás közbeni konzol megjelenítése

inst-settings-auto-close-console = A konzol automatikus bezárása, ha a játék rendben leáll

inst-settings-account-label = Előnyös fiók

inst-settings-account-global = Aktív globális fiók használata

inst-settings-env-title = Környezeti változók

inst-settings-env-desc = A Minecraft gyermekfolyamatnak átadott egyéni környezeti változók.

inst-settings-env-key = Változó neve

inst-settings-env-value = Érték

inst-settings-env-add = Változó hozzáadása

inst-settings-env-empty = Nincs definiálva példányonkénti környezeti változó.

inst-settings-commands-title = Indítóparancsok és hookok

inst-settings-commands-warning = Biztonsági megjegyzés: A Wrapper, a programindítás előtti és a kilépés utáni parancsok közvetlenül a helyi felhasználói jogosultságaid alapján futnak. Csak olyan parancsokat írj be, amelyekben megbízol.

inst-settings-wrapper-cmd = Wrapper parancs

inst-settings-wrapper-placeholder = pl. gamemoderun vagy mangohud --dlsym

inst-settings-prelaunch-cmd = Indítás előtti parancs

inst-settings-prelaunch-placeholder = A Minecraft indítása előtt fut (ha a program kilépési kódja nem nulla, az indítás megszakad)

inst-settings-postexit-cmd = Kilépés utáni parancs

inst-settings-postexit-placeholder = A Minecraft bezárása után is fut

inst-settings-commands-vars-hint = Elérhető változók: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Példányjegyzetek

inst-settings-notes-desc = Személyes jegyzetek, modpack-emlékeztetők vagy szervercímek ehhez az példányhoz.

inst-settings-notes-placeholder = Írj megjegyzéseket ehhez az esethez...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = A telepítések után automatikus optimalizálás és duplikátumok eltávolítása

cas-auto-deduplicate-desc = Ha a zero-copy összekapcsolás engedélyezve van, akkor a mods/, resourcepacks/ és shaderpacks/ mappák tartalmát blokkolásmentes háttérbeli deduplikációval a globális CAS-tárolóba másolja.

security-partly-checked = Részben ellenőrizve

security-modgrade-lookup = Modgrade-keresés

security-modgrade-lookup-title = Modgrade Project Lookup API-ellenőrzés futtatása

security-modgrade-looking-up = Felnézve...

security-modgrade-lookup-done = A Modgrade-keresés befejeződött ({ $count } elem ellenőrizve).

security-modgrade-lookup-failed = A Modgrade-keresés sikertelen volt.

security-modgrade-view-page = Megtekintés a Modgrade-en
