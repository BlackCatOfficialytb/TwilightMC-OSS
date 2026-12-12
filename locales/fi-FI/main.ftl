# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Peruuta

common-save = Tallenna

common-close = Sulje

common-open = Avaa

common-reset = Reset

common-restore = Palauta

common-delete = Poista

common-clear = Tyhjennä

common-copy = Kopioi

common-rename = Uudelleennimeä

common-back = Takaisin

common-next = Seuraava

common-add = Lisää

common-retry = Yritä Uudelleen

common-refresh = Päivitä

common-loading = Ladataan…

common-unknown = tuntematon

common-none = ei

common-on = päällä

common-off = pois

common-active = Aktiivinen

common-default = oletus

common-custom = mukautettu

common-ok = Ok

backend-unavailable = Taurin taustaosa ei ole käytettävissä tässä esikatselussa.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Hälytys

alert-cancel = Peruuta

alert-ok = Ok

toast-dismiss = Hylkää napsauttamalla

toast-region-label = Ilmoitukset

toast-logs-copied = Lokit kopioitu leikepöydälle.

toast-copy-failed = Kopiointi epäonnistui: { $error}

toast-launch-failed = Käynnistys epäonnistui: { $error}

toast-renamed = Nimetään uudelleen { $name}.

toast-rename-failed = Uudelleennimeäminen epäonnistui: { $error}

toast-exported-twpack = Viety { $name } .twpack:nä.

toast-export-failed = Vienti epäonnistui: { $error}

toast-shortcut-created = Pikakuvake luotu: { $path}

toast-shortcut-failed = Pikakuvake epäonnistui: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beeta

app-version = TwilightMC { $version}

nav-instances = Ilmentymät

nav-servers = Palvelimet & P2P

nav-downloads = Lataukset

nav-settings = Asetukset

nav-accounts = Tilit

nav-add-instance = Lisää Paketti

nav-manage-accounts = Hallinnoi tilejä

nav-manage-signin = hallitse kirjautumista sisään

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Pienennä sivupalkki

nav-back-instances-title = Takaisin instanssikirjastoon

mode-launcher = Käynnistin

mode-client = Asiakas

status-ready = Valmis

status-launching = Käynnissä { $name }…

status-launching-server = Suoritetaan { $name } → { $server }…

status-launching-world = Running { $name } → world "{ $world }"…

status-launch-failed = Käynnistys epäonnistui

status-modpack-installed = Moduuli asennettu.

status-instance-trash = Paketti siirtyi roskakoriin.

status-instance-deleted = Instanssi poistettu.

status-moved-group = Moved { $name } kohteeseen { $group}.

status-ungrouped = { $name } on ryhmitelty.

status-copied = Kopioitu { $name}.

status-copy-failed = Kopiointi epäonnistui: { $error}

status-renamed = Nimeä { $name } kohteeseen { $newName}.

status-exported = Viety kohteeseen { $path}.

status-packing = Pakkaus 7z…

status-shortcut-created = Pikakuvake luotu: { $path}

status-instance-created = Instance { $name } luotu.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Tiedostovalitsin ei ole käytettävissä tässä versiossa.

status-java-saved = Java-asetukset tallennettu.

status-folders-updated = Kansiot päivitetty.

status-staging-cleaned = Lavastus puhdistettu.

page-instances-title = Ilmentymät

page-instances-subtitle = Kirjasto — avaa velho tai pudota paketti.

page-servers-title = Palvelimet & P2P

page-servers-subtitle = Luo ja aja paikallisia palvelimia Minekube Connect -tunnelin avulla.

page-downloads-title = Lataukset

page-downloads-subtitle = Suora lataus maa myöhemmin virstanpylväs.

header-back-instances = Takaisin ilmoituksiin

action-add-instance = Lisää Paketti

action-instance-folder = Instanssin Kansio

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Asetukset

filter-instances = Suodata ilmentymiä…

console-title = Konsoli Laatikko (reaaliaikaiset lokit)

console-running = käynnissä

console-clear = Tyhjennä

console-copy = Kopioi

console-kill = Tapa

console-hide = Piilota

console-collapse = Kutista konsoli

console-expand = Laajenna konsoli

console-collapse-short = Kutista

console-kill-title = Tapa pelin prosessi

console-empty = Pelin ulostulo ilmestyy täällä, kun käynnistät.

console-kill-requested = tappaa pyydetty

console-exit-code = Launcher havaitsi, että prosessi oli päättynyt, poistumiskoodi { $code }, tai 0x{ $hex}.

## Instance grid and card

grid-aria = Ilmentymät

grid-no-match = Mikään instanssi ei vastaa "{ $query}".

grid-empty-title = Ei vielä esiintymiä

grid-empty-body = Luo yksi versioluettelosta tai pudota .mrpack / .twpack ohjattuun versioon.

grid-add = Lisää Paketti

instance-never-played = Ei koskaan soitettu

instance-menu = Valikko

instance-play = Toista

instance-edit = Muokkaa Pakettia

instance-open-folder = Avaa Kansio

instance-view-logs = Näytä Lokit

instance-delete = Poista

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, pelataan viimeksi { $date }, pelataan yhteensä { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } asennettu

instance-name = Pakkauksen nimi

## Instance context panel

ctx-aria = Valitun instanssin tiedot

ctx-close-title = Sulje paneeli (Esc)

ctx-close-aria = Tyhjennä valinta ja sulje instanssipaneeli

ctx-change-icon-title = Vaihda instanssin kuvake

ctx-change-icon-aria = Vaihda tämän instanssin kuvake

ctx-rename-title = Nimeä instanssi uudelleen

ctx-rename-aria = Nimeä instanssi uudelleen

ctx-group = Ryhmä

ctx-launch-title = Käynnistä { $name}

ctx-launch-running = Peli on jo käynnissä

ctx-kill-title = Pysäytä käynnissä oleva peli

ctx-change-group-title = Siirrä tämä instanssi toiseen ryhmään

ctx-group-none = Ei ryhmää

ctx-new-group = Uusi ryhmä…

ctx-add-group = Lisää

ctx-folder-title = Avaa instanssikansion

ctx-folder-unknown = Tallennustila tuntematon

ctx-export-zip-title = Vie tämä instanssi .zip

ctx-export-twpack-title = Vie tämä instanssi tiivistettynä .twpack (7z)

ctx-copy-title = Kloonaa tämä instanssi

ctx-shortcut-title = Luo pikakuvake, joka käynnistää tämän instanssin

action-launch = Käynnistä

action-kill = Tapa

action-edit = Muokkaa

action-change-group = Vaihda Ryhmä

action-folder = Kansio

action-export = Vie

action-export-twpack = Export .twpack

action-copy = Kopioi

action-delete = Poista

action-shortcut = Luo Pikakuvake

action-rename = Uudelleennimeä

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

client-no-account = Tiliä ei ole valittu

client-no-account-body = Valitse tai luo tili nähdäksesi hahmosi täällä.

client-open-accounts = Avaa tilin hallinta

client-skin-title = Vaihda ulkoasua PNG

client-cape-title = Vaihda viitan PNG

client-reset-title = Takaisin oletuksena ulkoasuun

client-skin = Iho…

client-cape = Cape…

client-reset = Reset

client-quick-launch = Nopea käynnistys

client-no-instances = Ei vielä esiintymiä

client-console-title = Avaa konsoli valikko

client-console = Konsoli

client-launch = KÄYTÄ PELI

client-game-running = PELIN KÄYTTÖ…

client-no-instance = pakettia ei ole valittu

client-my-servers = Omat palvelimet

client-servers-note = vain sinä päätät mitä asuu täällä

client-join = Liity

client-join-title = Liitä { $address } ja { $instance }

client-remove-pin = Poista palvelimiltani

client-no-pins = Ei vielä kiinnitettyjä palvelimia — lisää yksi alle.

client-pin-name = Nimi

client-pin-address = host.or.ip[:port]

client-pin = Kiinnitä

client-pin-invalid = Osoitteen on oltava isäntänimi (valinnaisesti isäntä:port).

accounts-overview = Yleiskatsaus

accounts-add = Lisää Tili

accounts-saved = Tallennetut Tilit

accounts-sections-aria = Tilien osiot

accounts-overview-title = Tilin yleiskatsaus

accounts-overview-desc = Merkki käynnistää käytön, jossa luukku/takki ulompi kerros mukana.

accounts-preview-title = Esikatsele { $name}

accounts-active-badge = AKTIIVI

accounts-uuid = Profiilin UUID

accounts-skin-source = Ulkoasun lähde

accounts-cape = Teksti

accounts-renewable = Uusiutuva tunnus

accounts-skin-default = oletus (Steve/Alex)

accounts-skin-custom = mukautettu ulkoasu

accounts-cape-custom = mukautettu viitta

accounts-none = ei

accounts-token-yes = kyllä – hiljainen päivitys saatavilla

accounts-token-no = ei

accounts-empty-title = Ei vielä tilejä

accounts-empty-body = Lisää offline profiili, kirjaudu sisään Ely.by tai Microsoft, tai piste missä tahansa mukautetun Yggdrasil palvelin - kaikki asuu Lisää tili -osiossa.

accounts-add-one = Lisää tili

accounts-add-title = Lisää tili

accounts-add-desc = Offline-profiilit, Ely.by (selain- tai laitekoodi), Microsoft ja mukautetut Yggdrasil palvelimet.

accounts-saved-title = Tallennetut tilit

accounts-saved-desc = Aseta aktiivinen profiili, uudistaa tokenit hiljaisesti, muokkaa ulkoasuja — tai poista tilejä.

account-type-offline = Offline-tilassa

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Ulkoasu ja viitta

account-refresh-title = Uusi tämän tilin tunnus hiljaa

account-refreshing = Päivitetään…

account-refresh = Päivitä tunnus

account-set-active = Aseta aktiivinen

account-remove = Poista

accounts-remove-confirm-title = Poistetaanko { $name}?

accounts-remove-confirm = Tämä tili ja sen tallennetut ulkoasu tiedot poistetaan käynnistimestä. Voit lisätä ne uudelleen myöhemmin.

accounts-removed = Tili poistettu

account-no-accounts = Ei vielä tilejä – lisää yksi edellä.

account-skin-label = Ulkoasu:

account-cape-label = Kape:

account-editor-save = Tallenna

account-editor-clear = Tyhjennä

choose-skin = Valitse ulkoasu PNG

choose-cape = Valitse viitta PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Offline-tilassa

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Mukautettu

signin-offline-placeholder = Offline käyttäjätunnus (3-16 kirjainta, numeroa, _)

signin-offline-uuid = JVM UUID v3 esikatselu:

signin-offline-note = Ei salasanaa, ei vahvistusta — peli toimii tällä käyttäjänimellä deterministisellä offline UUID:llä.

signin-add = Lisää

signin-ms = Kirjaudu sisään Microsoftilla

signin-ms-note = Laitekoodi avaa sisäänkirjautumisen microsoft.com/link - salasanaa ei koskaan tule käynnistimeen.

signin-requesting = Pyydetään laitteen koodia…

signin-enter-code = Syötä tämä koodi

signin-device-code = Laitteen koodi

signin-copied = Kopioitu

signin-copy-code = Kopioi koodi

signin-restart = Käynnistä Uudelleen

signin-waiting = Odotamme, että kirjaudut sisään osoitteessa…

signin-signed-in = Kirjautunut sisään - tili tallennettu.

signin-ely-done = Kirjautuneena sisään - Ely.by tili on tallennettu ja aktiivinen.

signin-another = Kirjaudu toiselle tilille

signin-ely-title = Kirjaudu sisään Ely.b:llä

signin-ely-browser = Kirjaudu sisään selaimella (suositeltu)

signin-ely-waiting = Odotetaan selainta…

signin-ely-browser-note = Avaa account.ely.by selaimessasi ja palauttaa automaattisesti — salasanaa ei koskaan tule käynnistimeen.

signin-ely-device = Käytä laitteen koodia sen sijaan

signin-ely-open = Avaa sivu

signin-ely-classic = Classic kirjautuminen (fallback) — käyttäjätunnus & salasana

signin-ely-classic-note = Iho, viitat ja UUID tulevat suoraan Ely.bystä. Käynnistää SHA-256 tarkistetun authlib-injektorin jonka tarkoituksena on authserver.ely.by — ei URL:ää konfiguroitavaksi.

signin-username-email = Ely.by käyttäjätunnus tai sähköposti

signin-password = Salasana

signin-signing-in = Allekirjoitetaan…

signin-sign-in = Kirjaudu sisään

signin-custom-url = Palvelimen URL (authlib-injector)

signin-custom-username = Käyttäjätunnus (3-16 kirjainta, numeroa, _)

signin-skin-png = Skin PNG:

signin-cape-png = Cape PNG:

signin-add-custom = Lisää oma tili

signin-custom-note = Käynnistäjä noutaa automaattisesti SHA-256 varmistetun authlib-injector agentin <shared>/libraries/ seuraavan käynnistyksen tämän tilin.

## Settings

settings-sections-aria = Asetusten osat

settings-back-title = Takaisin instanssikirjastoon

settings-appearance = Ulkoasu

settings-java = Java & Muisti

settings-horizon = Horizon Moottori

settings-storage = Kansiot

settings-api = Palvelut

settings-accessibility = Esteettömyys

settings-about = Tietoja & Päivityksistä

settings-accounts-title = Avaa oma tilisivu

settings-appearance-title = Ulkoasu

settings-appearance-desc = Teematila ja korostus, joka toistaa koko kantoraketin.

settings-theme = Teema

settings-theme-ground-title = { $name }: { $ground }

settings-dark-ground = Tumma maa

settings-light-ground = Vaalea pohja

settings-accent = Korostuksen väri

settings-icon-pack = Kuvakkeen paketti

settings-icon-pack-desc = Glyph asetettu käytetään koko kantoraketti. Fluent (Auto) seuraa teemaa.

pack-hint-fluent-auto = Freesm Fluent · seuraa teemaa

pack-hint-fluent = Freesm Fluent · vaaleanpunainen

pack-hint-fluent_dark = Freesm Fluent · valkoinen muste

pack-hint-breeze_dark = Prism · KDE Breeze tumma

pack-hint-breeze_light = Prism · KDE Breeze light

pack-hint-pe_colored = Prismi · täysivärinen PE

pack-hint-twemoji = Emoji glyfit · klassinen ulkoasu

theme-preset-twilight-dark = Hämärä Tumma

theme-preset-twilight-light = Hämärä Vaalea

theme-preset-catppuccin-latte = Catppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox Tumma

theme-preset-gruvbox-light = Gruvbox Valo

theme-preset-high-contrast = Korkea Kontrasti

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Fluent Light

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Hengitä Tumma

icon-pack-breeze_light = Breeze Light

icon-pack-pe_colored = Prism Pe Värilliset

icon-pack-twemoji = Twemoji

settings-custom-theme = Luo mukautettu teema

settings-custom-theme-desc = Rakenna oma paletti; se asuu tässä selaimessa ja liittyy yllä olevaan ruudukkoon.

settings-theme-name = Teeman nimi

settings-ground-type = Maan tyyppi

settings-dark = Tumma

settings-light = Vaalea

settings-token-bg1 = Kanava

settings-token-bg2 = Pinta

settings-token-bg3 = Hieno

settings-token-border1 = Border

settings-token-fg1 = Teksti

settings-token-fg2 = Mykistetty teksti

settings-token-accent1 = Korostus

settings-token-accent2 = Tähden aksentti

settings-token-color-label = { $label } väri

settings-token-hex-label = { $label } hex

settings-clone-theme = Kloonaa aktiivinen teema

settings-save-theme = Tallenna teema

settings-import-export = Tuonti / vienti

settings-theme-json = Liitä viety teema JSON tähän

settings-export-draft = Vie luonnos

settings-import-json = Tuo JSONista

settings-clone-title = Kopioi aktiivisen teeman värit rakentajaan

settings-export-title = Kirjoittaa rakentajan luonnoksen kenttään

settings-import-title = Säästää JSON kentän mukautettuna teemana ja ottaa sen käyttöön

settings-custom-loaded = Ladattu aktiivisen teeman kuponkia - heikennä ja säästää.

settings-theme-saved = Tallennettu “{ $name}”.

settings-theme-deleted = Teema poistettu.

settings-theme-exported = Teema JSON kirjoitettu alla — kopioi se jakaaksesi.

settings-theme-expected = Odotettiin teeman objektia.

settings-theme-imported = Tuotu ’{ $name}’.

settings-theme-import-failed = Tuonti epäonnistui: { $error}

settings-delete-theme = Poista { $name}

settings-language = Kieli

settings-language-desc = Valitse käynnistimen kieli. Muutokset tulevat voimaan välittömästi.

language-en-US = Englanti (US)

language-vi-VN = Tie¼ ng Näyttö (käynnissä)

settings-language-translations-title = Auta kääntämään TwilightMC

settings-language-fluent-desc = Kaikki kielet ovat Project Fluent .ftl tiedostoja paikalliset/<lang>/main.ftl. Käännökset ovat yhteisölähtöisiä Crowdin — puuttuvat kielet kuuluvat takaisin Englanti.

settings-crowdin = Käännä Crowdinissa

settings-java-title = Java & Muisti

settings-java-desc = Mikä JVM juoksee peliä ja kuinka paljon muistia se saa.

settings-java-runtime = Java-ajoaika

settings-java-auto = Automaattinen Löytäminen (suositeltu)

settings-java-option = Java { $major } — { $home }

settings-java-custom-option = Mukautettu – { $path}

settings-java-probing = Ylitysjärjestelmän juuret…

settings-java-none = Ajoaikoja ei havaittu.

settings-java-rescan = Rescan JREs

settings-java-browse = Selaa / Lisää Mukautettu Java-…

settings-java-checking = Tarkistetaan…

settings-java-apply = Käytä

settings-java-active = Aktiivinen ajoaika:

settings-java-auto-lower = automaattinen etsintä

settings-java-not-applied = (valintaa ei ole vielä käytössä)

settings-java-added = Lisätty Java { $major } ({ $version })

settings-java-applied = Käytetään. Käynnistykset käyttävät tätä ajoaikaa.

settings-java-reverted = Palautettu automaattiseen löytöön.

settings-java-active-badge = aktiivinen

settings-memory-title = Muistin varaaminen

settings-memory-hint = 0 = käynnistysohjelman oletusarvo. Suositeltu: 2048–4096.

settings-save-java = Tallenna Java-asetukset

settings-gc-preset = Jätteiden Keräilijän Esiasetus

settings-gc-default = Oletus (JVM oletus)

settings-gc-auto = Automaattinen (fiksu)

settings-gc-zgc = Generatiivinen ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikarin G1GC

settings-gc-custom = Mukautettu

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Live JVM lippujen esikatselu

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21–23

settings-gc-badge-8to25 = Java 8–25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Valitse suoritettava Java-tiedosto

filter-java = Java

settings-horizon-title = Horizon Moottori

settings-horizon-desc = Kotoisin ruoste moottori. Horizon kuormaajan kanssa luodut asenteet johtavat vaniljamaailmoja ilman JVM:ää; käynnistysohjelma lataa ja tarkistaa Mojangin varat jaettuun kauppaan ennen jokaista käynnistystä. Binary ei ole koskaan niputettu — osoita kantorakettia oman rakentaa.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Horizon binääri

settings-horizon-placeholder = C:\Horizon\horizon.exe (tyhjä = ei konfiguroitu)

settings-horizon-browse = Selaa…

settings-horizon-save = Tallenna

settings-horizon-configured = Määritetty

settings-horizon-not-configured = Ei määritetty

settings-horizon-missing = (tiedostoa ei löydy)

settings-horizon-saved = Tallennetaan. Horizon instanssit käynnistyvät tällä binäärillä.

settings-horizon-cleared = Selvitetty. Horizon ilmentymiä ei voi käynnistää ennen kuin binääri on asetettu.

settings-horizon-contract = Käynnistä sopimus:

settings-horizon-contract-note = Horizon lähtö virtaa konsoli laatikko; pysäyttäminen moottori käyttää samaa prosessipuu tappaa kuin Java.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Tunnista asennettu

settings-horizon-detected = Havaitut rakennukset

settings-horizon-none-detected = Paikallista versiota ei löytynyt.

settings-horizon-use = Käytä

settings-horizon-releases = Saatavilla olevat tiedotteet

settings-horizon-latest = Viimeisin vakaa

settings-horizon-install = Asenna julkaisu

settings-horizon-installed = Asennettu { $tag }. Se on nyt aktiivinen Horizon binaari.

settings-horizon-no-platform = Tällä alustalla ei ole julkaistua rakennusta.

dev-mode-unlocked = Kehittäjän tila avattu.

settings-dev-title = Kehittäjä

settings-dev-desc = Edistyneet diagnostiikka- ja vianetsintätyökalut käynnistimiä ja modikehittäjiä varten. Muutokset tässä vaikuttavat jokaiseen JVM-käynnistykseen.

settings-dev-hint = TwilightMC versio

settings-dev-mode = Kehittäjän Tila

settings-dev-mode-desc = Paljastaa kehittäjän työkalut ja ottaa käyttöön WebViewen pikakuvakkeen (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modaus Ja Virheenkorjaus

settings-dev-jdwp = JDWP vianetsintä (JVM käynnistää)

settings-dev-jdwp-port = JDWP:n portti

settings-dev-mixin = Vianetsinnän vienti mixillä + kirjautuminen suulakkeella

settings-dev-filesystem = Tiedostojärjestelmä & CAS diagnostiikka

settings-dev-symlinks = Etuoikeudettomat symlinkit

settings-dev-symlinks-na = Ei sovelleta tällä alustalla

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Linkin strategia

settings-dev-refresh = Päivitä diagnostiikka

settings-dev-storage = Tallennustila ja vaiheistus

settings-dev-inspect-config = Tutki twilight_config.json

settings-dev-config-title = Raaka käynnistysohjelman asetukset

settings-dev-close = Sulje

dev-actions-title = Kehittäjän toiminnot

dev-copy-command = Kopioi Raaka Käynnistyskomento

dev-copy-id = Kopioi Paketti ID / Slug

dev-copy-path = Kopioi Tallennustiedoston Polku

dev-copied-command = Raaka käynnistyskomento kopioitu.

dev-copied-id = Paketti ID kopioitu.

dev-copied-path = Tallennustilan polku kopioitu.

settings-choose-horizon = Valitse Horizon moottori binääri

filter-executable = Suoritettava

settings-folders-title = Kansiot

settings-folders-desc = Jos esiintymät, kirjastot, modit ja lataukset elävät. Tyhjennä syötteet pysyvät oletusarvoisina sovelluksen datakansiossa.

cas-title = Yleiset CAS-& nollakopio -linkit

cas-desc = Jaettu sisältöosoitteellinen myymälä (uv-tyyli) poistaa mod-purkit eri esiintymismuodoissa ja käynnistää ne jatkuvasti – modit linkki CAS-numerosta kopioinnin sijaan.

cas-enable = Käytä CAS hardlinks/symlinks/junktiot

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = CAS-koko: { $size}

cas-refresh = Päivitä

cas-optimize = Optimoi & Kaksoiskappaleet

cas-done-deduplicate = Optimoitu { $files } tiedosto(t) – regeneroitu { $size}.

cas-gc = Puhdista Käyttämätön Välimuisti (GC)

cas-done-gc = Poistettu { $count } käyttämätöntä CAS-blobia ({ $size } vapautettu).

settings-app-data = Sovelluksen datakansio

settings-open-app-data = Avaa sovelluksen datakansio tiedoston tutkimusmatkailijassa

settings-folder-default = (oletus)

settings-folder-custom = (tulli)

settings-folder-reset-title = Takaisin sovelluksen oletusdatan alihakemistoon

settings-folder-pick = Valitse kansio

settings-folder-open = Avaa tämä kansio tiedostontutkimusohjelmassa

settings-staging = Julkaisu: { $path}

settings-purge = Tyhjennä vaiheistus

settings-purge-title = Purkaa vaiheistetun alueen

settings-purge-running = Ei saatavilla, kun peli on käynnissä

settings-folder-instances = Ilmentymät

settings-folder-instances-hint = Instance kirjasto; hyväksyy olemassa olevan Prism tai FreesmLauncher myymälä, kun se on esillä

settings-folder-shared = Jaetut Kirjastot Ja Varat

settings-folder-shared-hint = Artifact kirjasto käynnistyy piirtää

settings-folder-versions = Versiot

settings-folder-versions-hint = Version metatiedot & purkit

settings-folder-mods = Modit

settings-folder-mods-hint = Keski modit kansio / välimuisti

settings-folder-icons = Kuvakkeet

settings-folder-icons-hint = Mukautetut kuvakkeet

settings-folder-java = Java-ajoajat

settings-folder-java-hint = Lataa Java Automaattisesti

settings-folder-skins = Ulkoasut

settings-folder-skins-hint = Paikalliset nahat ja vapaat viitat myymälä

settings-folder-downloads = Lataukset

settings-folder-downloads-hint = Lataukset ja väliaikaiset vaiheistukset

settings-folder-servers = Palvelimet

settings-folder-servers-hint = Palvelinhallinta root (yksi kansio per palvelin)

settings-api-title = Palvelut

settings-api-desc = Valinnaiset näppäimet kolmannen osapuolen APIlle. Käynnistäjä toimii täysin ilman niitä — jokainen oletusvirta on avain.

settings-cf-key = CurseForge API avain

settings-cf-configured = (määritetty)

settings-cf-not-set = (ei asetettu)

settings-cf-desc = Valinnainen: hanki oma avain CurseForge for Studios, tai hanki yksi Freesm Launcherin kautta, jos haluat. Sovelluksen sisäinen CurseForge-mod-selain ja tuotujen CurseForge-pakettien modien automaattinen lataus; tallennettu paikallisesti eikä koskaan niputtu.

settings-cf-enabled = Ota CurseForge integrointi käyttöön

settings-cf-enabled-hint = Kytkee pois jokaisesta CurseForge API -puhelusta. Keyless tuonti ja Modrinth lataukset toimivat jatkuvasti.

settings-cf-get-key = Hanki CurseForge API-avain osoitteessa console.curseforge.com

settings-cf-placeholder-saved = •••••••••• (pelastettu — liitä uusi avain korvattavaksi)

settings-cf-placeholder = Liitä CurseForge API-avain

settings-cf-save-title = Tallenna CurseForge API-avain (tyhjentää sen)

settings-cf-saved = Tallennettu. Tuodut CurseForge-paketit ratkaisevat modin lataukset.

settings-cf-cleared = Tyhjennetty. Avaimen nollavirtaus (Modrinth core mods + manuaalinen tuonti) pysyy aktiivisena.

settings-a11y-title = Esteettömyys

settings-a11y-desc = Avustavat profiilit, jotka muokkaavat ehdotuksia, asentaa ja esikäynnistää asetukset näytönohjaimen ja kuvatekstin käyttäjille.

settings-blind-title = Sokea Tila

settings-blind-desc = Näytönlukijan ja äänen navigointi. Ehdottaa Minecraft Access ja spatial-audio modeja Fabric; Kangas on erittäin suositeltavaa Vanilla tai Horizon.

settings-blind-aria = Sokea tila (näytön lukija ja äänimerkinanto): ehdottaa Minecraft Access kankaalle ja suosittelee kankaan käyttöä Vanillan tai Horizon päälle

settings-blind-toggle = Vaihda Sokea Tila

settings-deaf-title = Deaf Tila

settings-deaf-desc = Suljetut kuvatekstit & visuaaliset äänivihjeet. Pakottaa näyttämäänTekstitykset:true in options.txt before every launch and suggests visual-sound Fabric mods.

settings-deaf-aria = Deaf-tila (suljetut kuvatekstit ja visuaaliset äänikaappaukset): vahvistaa tekstityksen totta optioilla.txt ennen käynnistämistä ja ehdottaa visuaalisia kankaan modeja

settings-deaf-toggle = Vaihda Kuoleman Tila

settings-a11y-status = Sokeiden tila on { $blind }. Kuurojen tila on { $deaf }.

settings-about-title = Tietoja & Päivityksistä

settings-about-desc = Koosta tietoa ja projektin linkkejä.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beeta

settings-github = GitHub repository

settings-releases = Julkaisut (vakaat rakennukset)

settings-report = Ilmoita ongelmasta

settings-kofi = Ko-fiin liittyvä tuki

settings-about-footer = Avoimen lähdekoodin Minecraft-kantoraketti. Vanilla, Fabric ja Quilt tänään; lisää kuormaajia laskeutuu myöhemmin välietappeihin.

## Edit instance

edit-sections-aria = Esiintyvät osat

edit-back = Takaisin kotiin

edit-components = Version Komponentit

edit-mods = Modit

edit-screenshots = Kuvakaappaukset

edit-logs = Lokit

edit-settings = Asetukset

edit-components-title = Version Komponentit

edit-components-desc = Versio pinon tämä instanssi käynnistää.

edit-components-mc = Minecraft { $version}

edit-components-loader = Loader: { $loader}

edit-components-last = Viimeksi pelattu: { $date}

edit-components-never = koskaan

edit-components-future = Versio komponentin kytkentä (up/downgrade ja progressio) laskeutuu myöhemmin virstanpylväs.

edit-mods-desc = Jokainen .jar tässä tapauksessa modit kansio; toggling nimeä sen paikallaan.

edit-mods-installed = Asennettu ({ $count})

edit-filter-mods = Suodata asennetut modit…

edit-get-more-mods-title = Selaa ja asenna modeja suoraan Modrinthistä

edit-get-more-mods = Hanki Lisää Modeja

edit-enable = Aktivoi

edit-disable = Poista Käytöstä

edit-delete-mod = Poista { $name}

edit-mods-loading = Ladataan modeja…

edit-mods-empty = Ei asennettuja modeja — käytä Lisää Modia valitaksesi .jar tiedostoja, tai Get More Mods.

edit-add-mod = Add Mod

edit-open-mods = Avaa Modien Kansio

edit-open-mods-title = Avaa instanssimodit kansion

edit-worlds = Maailmat

edit-worlds-title = Maailmat

edit-worlds-desc = Yhden pelaajan maailmoja minecraftissa/säästöissä. Varmuuskopiot ovat zip-arkistoja esimerkiksi varmuuskopiointikansiossa.

worlds-installed = Maailmat ({ $count})

worlds-launch = Toista

worlds-launch-title = Käynnistää pelin suoraan { $name}

worlds-backup = Varmuuskopio

worlds-backup-title = Zips { $name } varmuuskopiointikansioon

worlds-backup-done = Varmuuskopioitu { $name } → { $path }

worlds-loading = Ladataan maailmoja…

worlds-empty = Ei vielä maailmoja — luo yksi peli ja se näkyy täällä.

worlds-backups = Varmuuskopiot ({ $count})

worlds-backups-empty = Ei vielä varmuuskopioita — käytä varmuuskopiota kaataaksesi maailman.

worlds-open-backups = Avaa Varmuuskopiokansio

worlds-open-backups-title = Avaa instanssin varmuuskopiointikansion

worlds-restore-title = Palauttaa maailman { $name } sisällä takaisin Tallentaa kansioon

worlds-restore-confirm-title = Palauta varmuuskopio?

worlds-restore-confirm = Maailman palauttaminen sisällä { $name } korvaa nykyisen samannimisen maailmanhakemiston. Peli ei saa olla käynnissä.

worlds-restore-done = Palautettu maailma lähteestä { $name}.

edit-resourcepacks = Resurssipaketit

edit-resourcepacks-title = Resurssipaketit

edit-resourcepacks-desc = Pakkaa arkistoja minecraftissa/resurssikelloissa, uusin ensin.

edit-shaderpacks = Shader paketit

edit-shaderpacks-title = Shader paketit

edit-shaderpacks-desc = Shader arkistot minecraft/shaderpacks, uusin ensin.

packs-installed = Asennettu ({ $count})

packs-loading = Lataa paketteja…

packs-empty = Ei vielä paketteja — lataa ne Modrinth tai tuo .zip.

packs-browse-packs = Selaa resurssipaketteja Modrinth

packs-browse-shaders = Selaa Shader paketteja Modrinth

packs-browse-title = Etsii Modrinth tämän rakennuksen kanssa yhteensopiville pakkauksille

packs-add = Tuo .zip…

packs-add-title = Valitse pakettiarkistot tuodaksesi

packs-open-packs = Avaa Resurssipakettien Kansio

packs-open-packs-title = Avaa resurssicepacks kansion

packs-open-shaders = Avaa Shader Packs -kansio

packs-open-shaders-title = Avaa shaderpacks kansion

packs-download = Lataa

packs-download-title = Lataa valittu paketti pakettien kansioon

packs-downloaded = Ladattu { $name}.

packs-delete-confirm-title = Poistetaanko tämä paketti?

packs-delete-confirm = Poistaa { $name } pakkausten kansiosta lopullisesti.

packs-fonts-confirm-title = Resurssipaketti sisältää kirjasimia

packs-fonts-confirm =
    { $name } sisältää { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 ja uudemmat voivat suorittaa koodin haitalliselta .ttf fontilta resurssipaketissa (Minecraft2Shell). Tuo vain luottamiasi paketteja.

packs-fonts-confirm-action = Tuo joka tapauksessa

packs-fonts-cancelled = Tuonti peruutettu: { $name } sisältää fontteja eikä kopioitu.

screenshots-copy-image = Kopioi Kuva

screenshots-copy-path = Kopioi Polku

screenshots-copied-image = Kuva kopioitu leikepöydälle.

screenshots-copied-path = Polku kopioitu leikepöydälle.

screenshots-open-folder = Avaa Kansio

screenshots-copy-image-error = Kuvakaappausta ei ole vielä ladattu.

screenshots-preview-unavailable = Esikatselu ei saatavilla

logs-copy-log = Kopioi Loki

logs-copied-log = Loki kopioitu leikepöydälle.

logs-empty-content = (tyhjä lokitiedosto)

logs-select-hint = Valitse loki tai kaatumisilmoitus nähdäksesi sen sisällön.

screenshots-delete-confirm-title = Poistetaanko tämä kuvakaappaus?

screenshots-delete-confirm = Poistaa { $name } lopullisesti kuvakaappauksista kansiosta.

screenshots-deleted = Kuvakaappaus poistettu.

edit-screenshots-title = Kuvakaappaukset

edit-screenshots-desc = Jokainen PNG minecraftissa/kuvakaappauksissa, uusin ensin.

edit-screenshots-loading = Ladataan kuvakaappauksia…

edit-screenshots-empty = Ei vielä kuvakaappauksia - paina F2 pelissä kaapataksesi yhden.

edit-open-screenshots = Avaa Kuvakaappauskansio

edit-open-screenshots-title = Avaa kuvakaappauskansion

edit-logs-title = Lokit

edit-logs-desc = Loki tiedostoja minecraftissa/lokeissa, uusin ensin. Live-pelin ulostulo tekee konsoli valikossa.

edit-logs-loading = Lataa lokit…

edit-logs-empty = Ei vielä lokitiedostoja — lokit näkyvät ensimmäisen käynnistyksen jälkeen.

edit-open-log-title = Avaa tämän lokitiedoston

edit-open-console = Avaa konsoli

edit-open-logs = Avaa Lokikansio

edit-open-logs-title = Avaa lokit kansion

edit-open-crash-reports = Kaatumisilmoitukset

edit-open-crash-reports-title = Avaa kaatumisilmoitukset kansion

edit-settings-title = Instanssin Asetukset

edit-settings-desc = Tämän instanssin levyn asettelu.

edit-name = Pakkauksen nimi

edit-name-desc = Näytön nimi ruudukon ja kontekstipaneelissa; kansion id pysyy asetettuna.

edit-game-folder = Pelin kansio: { $path}

edit-mods-folder = Modien kansio: { $path}

edit-icon-title = Instance kuvake

edit-icon-desc = Valitse niputettu kantoraketti kuvake, Twemoji tai mukautettu kuva.

edit-change-icon = Vaihda kuvake…

edit-export-title = Vie

edit-export-desc = A .zip pitää jokaisen tiedoston sanatarina. A . wpack on 7z paketti modeja, konfiguraatioita, resurssi- ja shader-paketteja — lokit, kaatumisraportit ja alkuasukkaat ohitetaan.

edit-export-zip = Vie .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Varoitus (Edistyneet Käyttäjät)

edit-cleanroom-body = CleanroomMC toimii 1.12.2 moderni Java (21+). ÄLÄ käytä sitä, ellet ymmärrä, miten se toimii — se on altis kaatumiselle ja vain rajoitettu Forge modit tukevat sitä.

edit-future = Uudelleennimeäminen, lataajan vaihtaminen ja java ohittaa maan myöhemmässä virstanpylväässä; käytä kontekstipaneelia ryhmille ja kopioille.

edit-assist-missing =
    { $mods } { $count ->
        [one] on
       *[other] ovat
    } ei ole vielä asennettu — suositellaan saavutettavuusprofiiliisi. Tarvittavat riippuvuudet (esim. Fabric API) asenna automaattisesti.

edit-assist-install = Asenna Suositellut Esteettömyystavat

edit-assist-installing = Asennetaan…

edit-assist-installed = Esteettömyystilat asennettu.

## New instance wizard

wizard-type-releases = Julkaisut

wizard-type-snapshots = Kuvakaappaukset

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Kokeet

wizard-loader-none = Ei Mitään

wizard-choose-icon = Valitse instanssikuvake

wizard-change = Muuta

wizard-icon = Kuvake

wizard-instance-name-version = Pakkauksen nimi ({ $version})

wizard-instance-name = Pakkauksen nimi

wizard-group = Ryhmä

wizard-no-group = Ei ryhmää

wizard-loading-versions = Ladataan versioluetteloa…

wizard-retry = Yritä Uudelleen

wizard-type-release = Julkaisu

wizard-type-snapshot = Snapshot

wizard-type-beta = Beeta

wizard-type-alpha = Alfa

wizard-type-experiment = Kokeilu

wizard-version = Versio

wizard-released = Julkaistu

wizard-type = Tyyppi

wizard-latest = viimeisin

wizard-no-versions = Tätä suodatinta ei täsmää.

wizard-search = Hae versioita…

wizard-shown = { $count } näkyvissä

wizard-types = Tyypit

wizard-mod-loader = Mod loader

wizard-unsupported = Tätä modin lataajaa ei tueta vielä.

wizard-no-loader = Modin latausohjelmaa ei ole valittu.

wizard-horizon-note = Native Rust -moottori: käynnistää vaniljamaailmoja ilman Javaa käyttäen todennettuja omaisuuskauppoja. Aseta Horizon binääripolku Asetuksissa > Horizon moottori ennen ensimmäistä käynnistystä.

wizard-cleanroom-title = Varoitus (Edistyneet Käyttäjät)

wizard-cleanroom-body = CleanroomMC toimii 1.12.2 moderni Java (21+). ÄLÄ käytä sitä, ellet ymmärrä, miten se toimii — se on altis kaatumiselle ja vain rajoitettu Forge modit tukevat sitä.

wizard-cleanroom-version = Puhdastila käyttää vain Minecraft 1.12.2 - valitse tämä versio jatkaaksesi.

wizard-legacy-warning = Legacy Fabric tavoitteet Minecraft { $version } ja vanhemmat; uudemmat versiot käyttävät tavallista kangasta.

wizard-legacy-recommended = Minecraft { $version } edeltää modernia Fabric — Legacy Fabric on suositeltu latausohjelma.

wizard-blind-notice = Sokea tilailmoitus: Vanilla Minecraftin sisäänrakennettu Narratorista puuttuu 3D-navigointi ja lohkotarkastus. Suosittelemme vahvasti valitsemaan kankaan tai tikatun Minecraft Accessin avulla.

wizard-a11y-mods = Esteettömyystilat

wizard-a11y-installed = Asennettu heti instanssin luomisen jälkeen.

wizard-a11y-qfapi = Riippuvuudet ratkaistaan QFAPI:n kautta.

wizard-loader-version = Lataajan versio

wizard-loading-builds = Ladataan versioita…

wizard-build-placeholder = versio (tyhjä = viimeisin vakaa)

wizard-build-unavailable = Koodiluettelo ei ole käytettävissä — kirjoita versio.

wizard-latest-stable = Viimeisin vakaa

wizard-unstable = (epävakaa)

wizard-help = Ohje

wizard-help-title = Avaa projektin README

wizard-selected = Valittu Minecraft { $version}

wizard-pick = Valitse versio jatkaaksesi

wizard-create-title = Luo instanssi

wizard-creating = Luodaan…

wizard-warning-icon = Instance luotu, mutta kuvaketta ei voitu käyttää: { $error}

wizard-warning-group = Instanssi luotu, mutta ryhmää ei voitu asettaa: { $error}

wizard-warning-group-append = Ryhmää ei voitu asettaa: { $error}

wizard-warning-mod = Instance luotu, mutta { $mod } ei voitu asentaa: { $error}

wizard-warning-mod-append = { $mod } ei voitu asentaa: { $error }

wizard-platforms-aria = Instanssin lähteet

wizard-custom = Mukautettu

wizard-import = Tuo

wizard-import-title = Tuo instanssiarkisto

wizard-import-filter = Instanssin arkistot

wizard-import-note = Tarkasta Prism/MultiMC tai CurseForge .zip, tai .mrpack / .twpack, valitse sitten instanssinimi ja ryhmä.

wizard-import-url = Arkistopolku tai URL

wizard-import-inspect = Tutki

wizard-import-inspecting = Tarkastetaan…

wizard-import-browse = Selaa…

wizard-import-source-required = Valitse arkisto tai liitä URL ensin.

wizard-import-preview-hint = Tutki arkisto esikatseleaksesi sen muotoa, Minecraftin versiota ja mod loaderia.

wizard-import-format-prism = Prism / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Modrintti

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Kangas

wizard-import-loader-quilt = Tikattu

wizard-import-loader-forge = Forge

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Vanha Kangas

wizard-import-loader-cleanroom = Siivooja

wizard-import-loader-horizon = Horisontti

wizard-import-entries = { $count } tiedostot

wizard-import-overrides = { $count } ohittaa

wizard-import-missing-title = Modit jotka tarvitsevat manuaalisen lataamisen

wizard-import-missing-hint = CurseForge API-avainta ei ole määritetty, tai kirjoittaja estää kolmannen osapuolen lataukset. Avaa jokainen projekti selaimessasi ja aseta purkit instanssin modit kansioon.

wizard-import-open-mod = Avaa projekti { $id}

wizard-import-required = vaadittu

wizard-import-success = Tuotu ’{ $name}’.

wizard-import-missing-status = { $count } mod(t) tarvitsevat vielä manuaalisen latauksen.

wizard-import-finish = Valmis

wizard-import-install = Tuo instanssi

wizard-import-installing = Tuodaan…

wizard-coming-soon = Tulossa pian

wizard-soon = Pian

wizard-refresh = Päivitä

wizard-refresh-versions-title = Lataa Minecraftin versioluettelo uudelleen

wizard-refresh-loaders-title = Lataa modin latausversiot uudelleen

wizard-loader-none-label = Ei Mitään

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horizon (Rust)

wizard-unsupported-short = ei tueta

assist-minecraft-access-hint = Ydin: näytön lukija & 3D-paikkatietojen navigointi

assist-sound-physics-hint = Valinnainen: spatiaalinen akustiikka ja suuntakaikuja

assist-echosight-hint = Suunnatut äänitutka- ja prioriteettitekstitykset

assist-subtitles-hint = Suunnatut tekstityksen merkit maailmassa

assist-visible-sound-hint = Maailman sisäinen lohko/entiteetti äänikorostukset

assist-soundsight-hint = Visuaalisen uhan rengas ja tehostetut tekstitykset

## Modrinth browser

modrinth-title = Selaa & Lataa Modeja

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }

modrinth-categories = Kategoriat

modrinth-sort = Järjestä

modrinth-sort-relevance = Merkitys

modrinth-sort-downloads = Eniten ladattu

modrinth-sort-updated = Äskettäin päivitetty

modrinth-sort-newest = Uusin

modrinth-search = Hae Modrinth modeja…

browser-search-modrinth-mod = Hae Modrinth modeja…

browser-search-modrinth-resourcepack = Hae Modrinth resurssipaketteja…

browser-search-modrinth-shader = Etsi Modrinth shaders…

browser-search-curseforge-mod = Hae CurseForge-modeja…

browser-search-curseforge-resourcepack = Hae CurseForge-resurssipaketteja…

browser-search-curseforge-shader = Hae CurseForge-varjoja…

modrinth-searching = Etsitään Modrinth…

modrinth-type-to-search = Kirjoita hakeaksesi.

modrinth-no-results = No mods for MC { $version }{ $loader } täsmää “{ $query}”.

modrinth-installed = asennettu

modrinth-queued = jonossa

modrinth-by = by { $author } · { $downloads } lataukset

modrinth-by-author = { $author } mukaan

modrinth-download-count = { $downloads } lataus

modrinth-unknown-author = tuntematon

modrinth-select = Valitse modi tarkastaaksesi sen.

modrinth-version = Versio

modrinth-loading-versions = Ladataan versioita…

modrinth-latest = Viimeisin ({ $version})

modrinth-latest-compatible = Viimeisin yhteensopiva

modrinth-no-mods = Ei valittuja modeja

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } valittu

modrinth-clear = Tyhjennä

modrinth-review = Tarkista ja vahvista…

modrinth-review-title = Vaihtelee jokainen jonossa modi ja sen vaaditut riippuvuudet vahvistusta varten

modrinth-filters = Suodattimet

modrinth-selected-version = Valittu versio

modrinth-select-for-download = Valitse ladattavaksi

modrinth-remove-from-queue = Poista jonosta

curseforge-key-required = CurseForge haku tarvitsee henkilökohtaisen API-avaimen.

curseforge-key-hint = Lisää se kohdassa Asetukset → API Avaimet tai asenna modit manuaalisesti: lataa .jar selaimessasi ja käytä Lisää Modit -välilehteä.

curseforge-install = Asenna

curseforge-installed = Asennettu { $name}.

curseforge-imported = Tuotu { $name } modit kansioon.

curseforge-blocked = Estetty lataus

curseforge-fallback-title = Manuaalinen lataus vaaditaan

curseforge-fallback-desc = { $name } on estetty suoran jakelun, joten käynnistin ei voi ladata sitä. Avaa se selaimessasi ladataksesi ja sitten tuo ladattu .jar.

curseforge-open-browser = Avaa selaimessa

curseforge-import-jar = Tuo Ladattu .jar…

modrinth-category-optimization = Optimointi

modrinth-category-utility = Hyödyllisyys

modrinth-category-library = Kirjasto

modrinth-category-worldgen = Maailman sukupolvi

modrinth-category-accessibility = Esteettömyys

modrinth-category-technology = Teknologia

modrinth-category-adventure = Seikkailu

modrinth-category-decoration = Koristelu

modrinth-category-mobs = Hirviöt

modrinth-category-equipment = Laitteet

modrinth-category-food = Ruoka

modrinth-category-storage = Tallennustila

modrinth-category-transportation = Kuljetus

modrinth-category-game-mechanics = Pelimekaniikka

## Mod download review

review-title = Vahvista lataus

review-desc = Olet lataamassa seuraavat modit — vain rivit, joilla on shekki, ladataan.

review-resolving = Selvitetään modeja ja niiden riippuvuuksia…

review-mod = Mod

review-version = Versio

review-file = Tiedosto

review-source = Lähde

review-size = Koko

review-required-by = vaaditaan { $mods}

review-already-installed = jo asennettu

review-selection = valintasi

review-advisory = Ohitettu: { $note}

review-empty = Jono on tyhjä.

review-downloading =
    Lataaminen { $count } { $count ->
        [yksi] tiedosto
       *[muut] tiedostot
    }…

review-will-download = { $selected } / { $total } riviä lataa

review-back = Takaisin

review-confirm = Vahvista & Lataus

review-confirm-button = Ladataan…

review-confirm-title = Lataa jokainen tarkistettu tiedosto (SHA-1 vahvistettu) tämän instanssin modit kansioon

review-downloaded =
    Ladattu { $count } { $count ->
        [yksi] mod-tiedosto
       *[muut] mod-tiedostot
    }.

review-download-failed = Lataus epäonnistui: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Luetaan pakettia…

install-instance-name = Pakkauksen nimi

install-busy = Asennetaan…

install-confirm = Install Modpack

install-title-attr = Vaihtaa paketin lataukset ja ohittaa uuden instanssin

install-files = { $count } tiedostot

install-downloaded-title = { $downloads } ladattu, { $overrides } overrides extracted

install-vanilla = Vanilla

install-latest-stable = (viimeisin vakaa)

twpack-title = Import .twpack

twpack-reading = Luetaan pakettia…

twpack-desc = Pakettilaivojen modeja, konfiguroja, resurssipaketteja ja varjostuspaketteja — ei koskaan lokia, kaatumisraportteja tai natiiveita. Jokainen arkisto on validoitu ennen uuttamista.

twpack-import-busy = Tuodaan…

twpack-import = Import .twpack

twpack-import-title = Vahvista jokainen arkiston polku, sitten poimia uuteen instanssiin

twpack-entries = { $count } merkinnät

## Icon picker

icons-title = Instance kuvake

icons-close = Sulje

icons-close-aria = Sulje kuvakkeiden valitsin

icons-sources-aria = Kuvakkeen lähteet

icons-tab-prism = Prismi / Freesm

icons-tab-legacy = Klassinen (32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Mukautettu kuva…

icons-choose-aria = Valitse instanssikuvake

icons-custom-desc = Valitse PNG, JPG, SVG, WEBP tai ICO levyltä. Tiedosto kopioidaan instanssihakemistoon, joten instanssi pysyy itsestään sisällään.

icons-copying = Kopioidaan…

icons-choose-file = Valitse tiedosto…

## Accent picker

accent-builtin = sisäänrakennettu

accent-preset-title = { $name } aksentti

accent-preset-aria = { $name } aksentti väri

accent-custom = Mukautettu aksentti väri

accent-hex = Korostuksen hex arvo

accent-invalid = virheellinen heksi

accent-live = live esikatselu

## 3D skin viewer

skin-3d-unavailable = 3D-esikatselu ei käytettävissä

skin-outer-toggle = Vaihda luukku/takki ulompi kerros

skin-outer = Ulkokerros: { $state}

## Servers

servers-title = Palvelimet & P2P

servers-new = Uusi Palvelin

servers-scanning = Skannataan palvelimia…

servers-empty-title = Ei vielä paikallisia palvelimia

servers-empty-body = Luo yksi velho - Vanilla, Paper, Purpur, Kangas tai Rust-natiivi PumpkinMC.

server-state-running = Käynnissä

server-state-starting = Aloitetaan

server-state-stopping = Pysäytetään

server-state-stopped = Pysäytetty

server-connect = Yhdistä Minekube

server-tunnel-active = Tunneli aktiivinen

server-waiting-endpoint = Odotetaan päätepistettä…

server-offline = Offline-tilassa

server-copy-share = Kopioi Jaa Linkki

server-start-tunnel = Aloita aktivoimaan tunneli

server-reinstall-connect = (Uudelleen)Asenna Yhdistä liitännäinen

server-offline-notice = Offline-palvelimen ilmoitus: online-mode=false, kuka tahansa voi yhdistää millä tahansa käyttäjätunnuksella tai spotilla järjestelmänvalvojan UUID.

server-install-authme = Asenna AuthMeReloaded (Suositeltu offline-palvelimille)

server-graceful-stop = Armollinen Pysäytys

server-start = Aloita

server-restart = Käynnistä Uudelleen

server-open-folder = Avaa Kansio

server-edit-properties = Muokkaa Ominaisuuksia

server-delete = Poista

server-no-output = Ei vielä tulostetta — käynnistä palvelin.

server-console-running = konsoli komento…

server-console-stopped = käynnistä palvelin ensin

server-props-aria = Muokkaa palvelimen ominaisuuksia

server-props-title = server.properties — { $id}

server-props-saved = Ominaisuudet tallennetut — käynnistä palvelin uudelleen.

server-action-failed = Palvelimen toiminto epäonnistui

server-save-failed = Tallennus epäonnistui

server-authme-installed = AuthMeReloaded asennettu plugins/.

server-connect-installed = Minekube Connect liitännäinen, joka on asennettu liitännäisiin/.

server-share-copied = Jaa osoite kopioitu — lähetä se ystävillesi!

server-share-copy-failed = Kopiointi epäonnistui — valitse osoite manuaalisesti.

server-delete-title = Poistetaanko palvelin?

server-delete-message = Tämä poistaa palvelimen hakemiston ja jokaisen tiedoston sen sisällä.

server-created = Palvelin { $name } luotu.

server-orphaned-badge = Orvot (juoksevat)

server-kill-orphaned = Tapa Orvottu Prosessi

server-connect-status-disabled = Pois Käytöstä

server-connect-instructions = Ystävät liittyvät internetin kautta jaetun osoitteen kautta, kun palvelin toimii — ei portti huolintaa. Osoite näyttää sinunname.connect.minekube.net.

server-connect-enable = Ota Yhteys Käyttöön

server-connect-disable = Poista Yhteys Käytöstä

server-connect-install = Asenna Liitännäinen

server-connect-remove = Poista Yhdistä

server-connect-enabled-toast = Minekube Connect on käytössä — liitännäinen asentaa seuraavan palvelimen käynnistykseen.

server-connect-disabled-toast = Minekube Connect pois käytöstä.

server-connect-removed = Minekube Connect -liitännäinen poistettu.
# server control panel

servers-manage = Hallitse

server-tab-console = Konsoli

server-tab-files = Tiedostot

server-tab-properties = Ominaisuudet

server-tab-startup = Startup

server-tab-backups = Varmuuskopiot

server-tab-network = Verkko

server-metric-cpu = Suoritin

server-metric-memory = Muisti

server-metric-disk = Levy

server-metric-uptime = Käyttöaika

server-metric-state = Tila

server-metric-disk-hint = Palvelimen kansion koko yhteensä.

server-address-label = Palvelimen Osoite

server-address-copied = Palvelimen osoite kopioitu.

server-copy-address = Kopioi palvelimen osoite

server-props-native-hint = Native palvelimet pitää portti Pumpkin.toml - vain palvelinportti käytetään täällä.

server-startup-preview = Käynnistys komento

server-startup-memory-min = Minimi muisti (MiB)

server-startup-memory-max = Maksimi muisti (MiB)

server-startup-port = Portti

server-startup-jvm-flags = Mukautetut JVM-liput

server-startup-jvm-hint = Tilalla erotettu; aseta ennen muistin liput.

server-startup-java = Java-ajoaika

server-startup-java-hint = Tyhjä valitsee parhaan automaattisesti havaitun suoritusajan palvelimen versiolle.

server-startup-eula = Hyväksy EULA automaattisesti

server-startup-eula-hint = Kirjoittaa eula=true käynnissä; pois päältä odottaa hyväksyntää kunnes muokkaat eula.txt.

server-startup-running-block = Pysäytä palvelin ennen sen käynnistyksen muokkaamista.

server-startup-saved = Käynnistys tallennettu — otettu käyttöön seuraavassa käynnistyksessä.

server-files-name = Nimi

server-files-size = Koko

server-files-modified = Muokattu

server-files-new-folder = Uusi Kansio

server-files-folder-name = Kansion nimi

server-files-folder-created = Kansio luotu.

server-files-upload = Lataa Tiedostoja

server-files-uploaded = { $count } tiedosto(t) ladattu.

server-files-archive = Arkistoi Valitut

server-files-archived = Arkistoitu kohteeseen { $name}

server-files-delete-selected = Poista Valitut

server-files-delete-confirm = Poistetaanko { $count } valittu?

server-files-deleted = { $count } tuote poistettu.

server-files-not-editable = Vain tekstiasetuksia voidaan muokata tässä — käytä avointa kansiota muille tiedostoille.

server-files-empty = Tämä kansio on tyhjä.

server-files-editor-title = Tekstin muokkain

server-files-unsaved = Tallentamattomat muutokset

server-files-discard = Hylkää

server-files-saved = Tiedosto tallennettu.

server-backups-desc = Varmuuskopioi zip the world and identity configs into the server's backups kansioon.

server-backups-create = Luo Varmuuskopio

server-backups-created = Luotu

server-backups-created-toast = Varmuuskopio luotu.

server-backups-empty = Ei varmuuskopioita vielä.

server-backups-restore = Palauta varmuuskopio?

server-backups-restore-confirm = Palauta { $name } nykyisten palvelintiedostojen yli?

server-backups-restored = Varmuuskopiointi palautettu — käynnistä palvelin uudelleen.

server-backups-delete-confirm = Poistetaanko { $name}?

server-network-connect-desc = Minekube Connect antaa tälle palvelimelle julkisen jaetun osoitteen. Ota se käyttöön luomisen ohjauksessa.

## New server wizard

newserver-title = Uusi Palvelin

newserver-aria = Uusi palvelin

newserver-step1 = Valitse palvelin ohjelmisto.

newserver-checking = Tarkistetaan saatavilla olevia versioita…

newserver-cpu = Host CPU target: { $target } — natiivi builds are matched to it ({ $label}).

newserver-step2 = Valitse versio: { $software}.

newserver-fetching = Haetaan versioita…

newserver-step3 = Nimi, portti ja muisti.

newserver-name = Palvelimen nimi

newserver-name-placeholder = Oma Palvelin

newserver-port = Portti

newserver-memory = Muisti: { $min }-{ $max } MiB

newserver-max-below-min = Maksimi muisti on alle minuutissa — lippu ohitetaan.

newserver-step4 = Kuka voi tavoittaa palvelimen?

newserver-local = Vain Paikallinen

newserver-local-desc = LAN ja localhost - ei tunnelia.

newserver-connect = Ota Minekube Connect -tunneli Käyttöön

newserver-connect-desc = Ystävät liittyvät internetiin ilman portti huolinta (connect.minekube.com).

newserver-offline = Offline-tila (online-mode=false)

newserver-offline-desc = Mahdollistaa säröillä / kolmannen osapuolen asiakkaat. TwilightMC suosittelee AuthMeReloaded näille palvelimille.

newserver-offline-warning = Offline Server Notice: Online-mode=false, kuka tahansa voi yhdistää millä tahansa käyttäjätunnuksella tai spotilla järjestelmänvalvojan UUID. Voit 1 klikkaa Asenna AuthMeReloaded palvelinkortista jälkikäteen.

newserver-create = Luo Palvelin

newserver-creating = Luodaan…

newserver-next-networking = Seuraava: Verkosto

newserver-next = Seuraava

newserver-back = Takaisin

software-paper-note = Suuren suorituskyvyn Bukkit-palvelin

software-purpur-note = Paperi haarukka, suurin konfiguroitavuus

software-vanilla-note = Virallinen Mojang-palvelin

software-fabric-note = Kevyt modin lataaja

software-pumpkin-note = Monisäikeinen natiivi palvelin

software-velocity-note = Moderni välityspalvelin (ei maailmaa)

software-forge-note = Mod Loader – auto-installer

software-neoforge-note = Mod loader, automaattinen asennusohjelma

software-steel-note = Natiivi palvelin, automaattinen lataus

## BareBones gate

barebones-title = BareBones malli vaaditaan

barebones-aria = BareBones malli vaaditaan

barebones-message = PuhdastilaMC vaatii BareBones mallin (Cleanroom) modit (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) käynnistääksesi 1.12.2 turvallisesti.

barebones-install = Asenna Modrinthin ydinmodit — avainta ei tarvita

barebones-install-note = Fugue, MixinBooter, ConfigAnytime for 1.12.2 (forge)

barebones-import = Tuo Ladattu .zip…

barebones-import-note = CurseForge pack zip (manifest.json + overrides/)

barebones-open = Avaa BareBones malli CurseForge

barebones-open-note = Lataa zip, sitten tuo se yläpuolelle

barebones-scalar = Scalar Legacy on vain CurseForge-ohjelma: 1-napsautuksen asennus kattaa kolme muuta ja portti kulkee ilman sitä.

barebones-close = Sulje

barebones-launch = Käynnistä 1.12.2

barebones-installed =
    Asennettu { $count } { $count ->
        [yksi] ydinmoduuli
       *[muut] ydinmoduulit
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy on vain CurseForge-ja ohitettiin - portti on tyytyväinen ilman sitä. Tuo koko BareBones zip jos haluat sen.

barebones-imported =
    Tuotu { $name } { $version }: { $count } { $count ->
        [yksi] ohitus-tiedosto
       *[muut] ohitus-tiedostot
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listattu mod-tiedosto oli
       *[other] listattuja mod-tiedostoja oli
    } ei ladattu — lisää CurseForge API avain Asetuksissa > API Keys noutaaksesi ne automaattisesti.

barebones-import-filter = CurseForge modpack

barebones-import-title = Tuo CurseForge modpack zip

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Pudota .mrpack tai .twpack tähän

install-modpack-or-paste = tai liitä sen polku / URL alle

install-modpack-placeholder = C:\downloads\pack.mrpack:https://modrinth.com/…

install-modpack-installing = Asennetaan…

install-modpack-install = Asenna .mrpack

delete-title = Poista instanssi

delete-body = Poista { $name } ja kaikki sen pelitiedostot?

delete-move-trash = Siirrä roskakoriin

delete-move-trash-title = Siirtää kansion .twilight-roskakoriin instanssien juuritason viereen

delete-permanently = Poista Pysyvästi

delete-permanently-title = Poistaa tämän instanssikansion pysyvästi

prompt-rename-title = Nimeä instanssi uudelleen

prompt-rename-message = Valitse uusi näyttönimi kohteelle { $name}.

prompt-rename-placeholder = Pakkauksen nimi

prompt-rename-confirm = Uudelleennimeä

dialog-export-instance = Vie instanssi

dialog-export-twpack = Vie instanssi .twpack

dialog-export-zip = Vie instanssi .zip

filter-zip-archive = Postinumero arkisto

filter-twilight-pack = Hämärä pakkaus

filter-images = Kuvat

filter-mods = Modit

edit-add-mods-title = Lisää modeja

dev-warning-banner = Ei tuettu / Kehittäjätila: Allekirjoittamattomat kehittäjärakennukset, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, ja --kehittäjä-yksinpelaajaa ei tueta ja se saattaa pilata maailmoja tai rikkoa säästöjä.

dev-copy-command-unredacted = Kopioi Unredacted Launch Command (sisältää kuponkia)

dev-copied-command-unredacted = Unredacted käynnistyskomento kopioitu — pidä se yksityisenä.

dev-unredacted-warning = Tämä komento sisältää live-istunnon poletteja. Kopioi se vain paikalliseen vianetsintään eikä koskaan jaa sitä.

dev-provenance = Alkuperä

settings-dev-horizon = Horizon kehittäjän liput

settings-dev-horizon-desc = Nämä liput vaikuttavat Horizon (natiivi Rust) käynnistää vain ja ruiskutetaan vain kun kehittäjätila on käytössä.

settings-dev-horizon-offline = Aseta HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-From / unsigned)

settings-dev-horizon-single-player = Ohita --developer-single-player

settings-dev-horizon-allow-unsigned = Salli allekirjoittamattomat tai paikalliset sisäänrakennetut Horizon kansiot

settings-dev-rss = Käynnistimen prosessi RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Viimeisimmät käynnistysvaiheet

settings-dev-phase-preflight = Taskulamppu

settings-dev-phase-assets = Laitteet

settings-dev-phase-natives = Natiivit

settings-dev-phase-spawn = Luo

settings-dev-phase-total = Yhteensä

settings-dev-ms = { $value } ms

settings-dev-no-launch = Käynnistystä ei mitattu vielä.

settings-dev-history = Kehittäjän julkaisuhistoria

settings-dev-history-desc = Bounded provenance log for launches made in Developer Mode.

settings-dev-history-clear = Tyhjennä historia

settings-dev-history-clear-confirm = Tyhjennetäänkö kaikki tallennetut kehittäjän julkaisut?

settings-dev-history-cleared = Kehittäjän julkaisuhistoria tyhjennetty.

settings-dev-history-empty = Kehittäjän käynnistämistä ei tallennettu.

settings-dev-history-flags = Liput

settings-dev-config-redacted = Herkkiä avaimia ja kuponkia punnitaan automaattisesti.

dev-mode-tap-hint = Napauta { $remaining } kertaa avataksesi kehittäjätilassa.

dev-mode-disabled = Kehittäjätila ei ole käytössä.

dev-mode-active = Kehittäjän Tila

dev-mode-badge = Kehittäjä

settings-dev-master = Ota Sovelluksen Kehittäjän Tila Käyttöön

settings-dev-master-desc = Master kytkin diagnostiikan, virheenjäljitysliput ja Horizon kehittäjä alkuperä. Käännä se pois piilottaa jokaisen kehittäjän työkalu välittömästi.

about-brand-title = TwilightMC { $channel } v{ $version }

about-workspace = Työtila v{ $version}

about-host = Isäntä { $os } / { $arch }

about-updates-title = Päivitykset

about-updates-desc = Päivitykset ovat aina valintasi: TwilightMC ei koskaan kysele palvelinta taustalla tai asentaa mitään ilman klikkausta.

about-updates-deferred = Manuaalinen kanavatietoinen "Tarkista päivitykset" -painike on ennen Betaa -tiekartassa. Käytä siihen asti julkaisusivua tarkistaaksesi tunnisteet ja tarkistussummat.

about-update-channel = Päivitä kanava

about-update-check = Tarkista päivitykset

about-update-checking = Checking GitHub Releases…

about-update-current = Nykyinen versio: { $version}

about-update-latest = Uusimmat uutiset osoitteessa { $channel }: { $tag }

about-update-newer = Uudempi julkaisu on saatavilla.

about-update-current-ok = Olet ajan tasalla tällä kanavalla.

about-update-open = Avaa Julkaisusivu

about-update-notes = Vapauta muistiinpanot

about-update-error = Päivityksen tarkistus epäonnistui: { $error}

about-update-checksums = Vahvista checksums.sha256 ennen kuin suoritat ladatun käännöksen.

about-channels-title = Kanavan yleiskatsaus

about-channel-stable = Vakaa

about-channel-stable-desc = Täysin tuetut julkaisut; vika korjaa maata vain uusimmalla Stable vähäinen.

about-channel-star = Tähti (Beta)

about-channel-star-desc = Ominaisuuden täydellinen jäädytys beeta-haarasta; vain korjauksia ja kiillottaa maata siellä.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Nopeasti liikkuvat esikatseluversiot; muodot ja liput voivat muuttua versioiden välillä.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Pyöräily rakentaa päältä, korvattu jokaisen työn; koskaan laastari.

about-ecosystem-title = Ekosysteemi & tuki

about-link-issues = Ilmoita virheestä

about-link-crowdin = Crowdin käännökset

about-link-cas = twilight-cas on crates.io

about-link-discord = Discord-yhteisö

about-support-title = Vapaaehtoinen tuki

about-support-desc = TwilightMC on ilmainen, mainokseton ja telemetriaton: kosmetiikkaa ei koskaan myydä. Ko-fi maksuosuudet ovat vapaaehtoisia ja menevät kohti tulevia koodauskuluja.

about-security-title = Turvallisuus ja lisensointi

about-security-desc = Binaries are unsigned. Verify downloads against checksums.sha256 and reproduce them from the public GitHub Actions workflows before running.

about-license-desc = Monitasoinen lisensointi: hyödyllisyyslaatikot (mukaan lukien twilight-cas) ovat Apache-2.0; kantoraketti ja sovelluslaatikot ovat AGPL-3.0-tai myöhemmin.

about-credits-desc = Luotto: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin ja Twitter Twemoji (CC-BY 4.0); kiitos cheryy_on_top ja mimoji sokea/Deaf esteettömyysinspiraatiosta.

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Lataa Java Automaattisesti

settings-java-autodownload-desc = Lataa vahvistettu JDK/JRE virallisilta toimittajilta määritettyyn Java Runtimes -kansioon. Julkaistut tarkistussummat tarkistetaan ennen uuttamista.

java-download-major = Java-versio

java-download-action = Lataa Ja Asenna

java-download-working = Ladataan Java { $major}.

java-download-done = Asennettu Java { $major }: { $path}

java-download-error = Lataus epäonnistui: { $error}

## Launcher Home

settings-crash-title = Anonyymit kaatumisilmoitukset

settings-crash-desc = Oletusarvoisesti pois päältä. Mikään ei ole kerätty tai lähetetty taustalla. Kaatuminen avaa esikatselun punaiselle raportille ja päätät kopioida sen, avata ongelman tai lähettää sen.

settings-crash-enabled = Ota kaatumisilmoitusten esikatselut käyttöön

settings-crash-prompt = Kysy ennen kaatumisilmoituksen lähettämistä

settings-crash-endpoint = Raportoi päätetapahtuma

settings-crash-endpoint-hint = Valinnainen HTTPS-päätepiste, jota käytetään Lähetä -painikkeessa.

settings-crash-saved = Kaatumisraportin asetukset tallennettu.

crash-title = Kaatumisilmoitus (anonymisoitu)

crash-warning = Tarkista jokainen rivi alla. Mitään ei lähetetä, ellet klikkaa Lähetä.

crash-no-endpoint = Ei päätepistettä määritetty — kopioi raportti tai avaa ongelma sen sijaan.

crash-disable = Älä kysy uudelleen

crash-copy = Kopioi raportti

crash-copied = Kopioitu leikepöydälle.

crash-issues = Avaa virheenseuranta

crash-send = Lähetä raportti

## Developer debug protocol

crash-sending = Lähetetään…

crash-sent = Raportti lähetetty.

crash-error = Lähetys epäonnistui: { $error}

crash-close = Sulje

header-back-home = Takaisin kotiin

nav-back-home-title = Takaisin kotiin

client-oneclient-attribution = Community modpack by Polyfrost • Fetched via Modrinth

client-oneclient-attribution-polyfrost = Community modpack by Polyfrost • Fetched from Polyfrost CDN

client-oneclient-mc-version = Minecraft versio

client-oneclient-fetching = Haetaan OneClient-versioita…

client-oneclient-fetching-detail = Luetaan allekirjoitettua katalogia Modrinth

client-oneclient-refresh = Päivitä OneClient-luettelo

client-oneclient-empty = OneClient-versioita ei ole saatavilla juuri nyt.

client-oneclient-install = Asenna Ja Käynnistä

client-oneclient-installing = Asennetaan…

client-oneclient-update = Päivitä Ja Käynnistä

client-oneclient-installed = Asennettu { $name}

client-twilightmc-client-title = TwilightMc Client Modpack

client-twilightmc-client-desc = Virallinen vanilla+ optimointi ja HUD sviitti

client-twilightmc-client-coming-soon = Tulossa Pian

## Accounts

settings-wallpaper = Taustakuva

settings-wallpaper-desc = Näytä kantorakettien takana oleva tausta: valitse niputettu skene tai käytä omaa kuvaa.

settings-wallpaper-none = Ei taustakuvaa

settings-wallpaper-custom = Mukautettu kuva

settings-wallpaper-choose-image = Valitse kuva

settings-wallpaper-remove = Poista taustakuva

settings-wallpaper-dim = Peitteen vahvuus

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Hämärä

settings-wallpaper-preset-ocean = Meri

settings-wallpaper-preset-forest = Metsä

settings-emoji-pack = Emoji-paketti

settings-emoji-pack-desc = Teos käytetään emojeihin kantorakettien läpi. Puuttuvat glyfit palaavat Twemojiin.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter taideteos · oletus

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Googlen taideteos · tasainen väri

emoji-pack-fluent-3d = Fluent 3D

emoji-pack-hint-fluent-3d = Microsoft kuvitus · kiiltävä 3D

emoji-pack-fluent-color = Fluent Väri

emoji-pack-hint-fluent-color = Microsoft kuvitus · tasainen väri

emoji-pack-fluent-flat = Fluent Flat

emoji-pack-hint-fluent-flat = Microsoft taideteos · minimaalinen tasainen

emoji-pack-fluent-high-contrast = Fluent High Contrast

emoji-pack-hint-fluent-high-contrast = Microsoft kuvitus · rohkea kontrasti

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Junat: { $count}

cas-stats-symlinks = Symlinkit: { $count}

cas-stats-copies = Kopioita: { $count}

server-tab-overview = Yleiskatsaus

server-tab-analytics = Analytiikka

server-tab-filesystem = Tiedostojärjestelmä

server-tab-snapshots = Kuvakaappaukset

server-tab-schedules = Aikataulut

server-tab-resources = Resurssit

server-tab-settings = Asetukset

server-tab-activity = Toiminta

server-overview-loader = Loader

server-overview-software = Ohjelmisto

server-overview-version = Versio

server-overview-java = Java-ajoaika

server-overview-java-auto = Tunnistetaan Automaattisesti

server-overview-port = Portti

server-overview-disk-of = of { $total}

server-overview-recent = Viimeisin toiminta

server-overview-no-activity = Ei aktiviteetteja vielä tallennettu.

server-analytics-desc = Elävät näytteet palvelimen juoksuaikana; historia pidetään tätä istuntoa varten.

server-analytics-cpu = Suoritin

server-analytics-memory = Muisti (MiB)

server-analytics-disk = Levy

server-analytics-uptime = Käyttöaika

server-analytics-samples = { $count } näytteitä

server-analytics-avg = avg

server-analytics-peak = huippu

server-analytics-session = istunto

server-analytics-empty-title = Ei vielä näytteitä

server-analytics-empty = Käynnistä palvelin kerätäksesi live-suorittimen, muistin, levyn ja käyttöajan näytteitä.

server-snapshots-desc = Kevyet `snapshots/`-point-in-time snapshots (version, size, timestamp, note, diff); erota `backups/`.

server-snapshots-create = Luo Tilannevedos

server-snapshots-created-toast = Tilannevedos luotu.

server-snapshots-empty = Ei vielä tilannekuvia

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Palauta { $name } nykyisten palvelintiedostojen yli?

server-snapshots-restored = Snapshot palautettu — käynnistä palvelin uudelleen.

server-snapshots-delete-confirm = Poistetaanko { $name}?

server-schedules-desc = Toistuvat tehtävät käynnistin toimii palvelimen ollessa käynnissä.

server-schedules-add = Lisää Aikataulu

server-schedules-empty = Ei ajoituksia vielä.

server-schedules-action = Toiminto

server-schedules-command = Lähetä konsoli komento

server-schedules-snapshot = Luo tilannekuva

server-schedules-restart = Käynnistä palvelin uudelleen

server-schedules-command-label = Konsoli komento

server-schedules-interval = Joka (sekuntia)

server-schedules-interval-hint = Vähintään 10 sekuntia.

server-schedules-enabled = Käytössä

server-schedules-run-now = Suorita Nyt

server-schedules-executed = Aikataulu suoritettu.

server-schedules-created = Aikataulu lisätty.

server-schedules-deleted = Aikataulu poistettu.

server-schedules-needs-command = Syötä lähetettävä konsolikomento

server-schedules-never = Ei Koskaan

server-schedules-on = Päällä

server-schedules-off = Pois

server-schedules-toggle = Valitse tämä ajastus

server-schedules-delete-confirm = Poistetaanko { $action } -ajoitus?

server-schedules-col-action = Toiminto

server-schedules-col-interval = Aikaväli

server-schedules-col-last = Viimeksi ajettu

server-schedules-col-state = Tila

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Aikataulut palavat vain palvelimen ollessa käynnissä.

server-resources-desc = Visual server config ja asennetut plugins/mods.

server-resources-config = Palvelimen asetukset

server-resources-port = Portti

server-resources-max-players = Suurin pelaajien määrä

server-resources-motd = MOTD

server-resources-difficulty = Vaikeustaso

server-resources-gamemode = Pelitila

server-resources-online-mode = Online tila

server-resources-online-hint = Verkkotila hylkää tunnistamattomat asiakkaat. Sen poistaminen käytöstä vaatii AuthMeReloaded.

server-resources-saved = Asetukset tallennettu — käynnistä palvelin uudelleen.

server-resources-content = Liitännäiset & modit

server-resources-content-empty = Ei vielä asennettu .jar tiedostoja.

server-resources-content-hint = Ota purkki käyttöön tai poista se käytöstä; tuo todellisia purkkeja lisätäksesi sisältöä.

server-resources-import = Tuo .jar

server-resources-imported = { $count } purkki tuotu.

server-resources-enabled = Käytössä

server-resources-disabled = Pois Käytöstä

server-resources-folder = Kansio

server-settings-identity = Palvelimen henkilöllisyys

server-settings-name = Palvelimen nimi

server-settings-name-hint = Nimeäminen siirtää palvelinkansiota - pysäytä palvelin ensin.

server-settings-rename = Uudelleennimeä

server-settings-renamed = Palvelin nimetty uudelleen.

server-settings-maintenance = Huolto

server-settings-auto-eula = Hyväksy EULA automaattisesti

server-settings-auto-eula-hint = Kirjoittaa eula=totta jokaisessa käynnistyksessä.

server-settings-orphan-none = Ei orvot prosessia.

server-settings-orphan-clean = Isännän siivoaminen

server-settings-danger = Vaaratilanne alue

server-settings-delete-hint = Poistaa palvelimen hakemiston ja jokaisen tiedoston sen sisällä.

server-activity-desc = Jatkuva kirjausloki käynnistimen toiminnoista tälle palvelimelle (viimeiset 200 merkintää).

server-activity-empty = Ei aktiviteetteja vielä tallennettu.

server-activity-col-time = Aika

server-activity-col-event = Tapahtuma

server-activity-col-detail = Yksityiskohta

server-activity-refresh = Päivitä

server-activity-started = Palvelin käynnistetty

server-activity-stopped = Palvelin pysäytetty

server-activity-killed = Palvelin tapettu

server-activity-orphan_cleaned = Orpo siivottu

server-activity-command = Komento lähetetty

server-activity-snapshot_created = Tilannevedos luotu

server-activity-snapshot_restored = Tilannevedos palautettu

server-activity-file_modified = Tiedostoa muokattu

server-activity-file_uploaded = Tiedosto ladattu

server-activity-schedule_executed = Aikataulu suoritettu

server-activity-schedule_failed = Aikataulu epäonnistui

server-activity-renamed = Palvelin nimetty uudelleen

server-activity-eula = EULA-asetus muutettu

about-link-tangled = Tangled peili (vain luku)

about-credits-emoji = Emojin kuvat: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) ja Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Lataa Java Automaattisesti...

java-download-vendor = Valmistaja

java-download-image-type = Paketin tyyppi

nav-home = Koti

page-home-title = Koti

page-home-subtitle = Kirjastosi yhdellä silmäyksellä

home-eyebrow = TwilightMc Launcher

home-welcome = Tervetuloa takaisin, { $name}

home-welcome-guest = Tervetuloa TwilightMC:ään

home-resume-hint = Viimeinen istunto: { $name}

home-resume-empty = Valitse instanssi aloittaaksesi toiston

home-resume-title = Käynnistä viimeksi soitettu instanssi

home-resume = Jatka Viimeksi Soitettua

home-recent = Siirry Takaisin

home-open-library = Avaa kirjasto

home-play = Toista

home-open = Avaa

home-open-title = Avaa instanssikansio

home-never-played = Ei koskaan soitettu

home-playtime-minutes = { $count } min soitettu

home-playtime-hours = { $count } h soitettu

home-no-recent = Yhtään äskettäin soitettua instanssia ei vielä. Lisää yksi kirjastosta aloittaaksesi.

home-discover = Tutustu Modrinthiin

home-discover-desc = Suositut yhteisön projektit, haettu pyynnöstä. Ei mainoksia, ei sponsoreita.

home-filter-mods = Modit

home-filter-modpacks = Modpaketit

home-discover-loading = Ladataan projekteja…

home-discover-offline = Offline — Modrinth ei voitu saavuttaa.

home-discover-empty = Mikään ei suuntaile juuri nyt.

home-retry = Yritä Uudelleen

home-install = Asenna

home-installed = Asennettu { $name}

home-need-instance = Luo instanssi ensin ja asenna modeja kotona.

home-view-project = Näytä

home-system = Järjestelmän tilannekuva

home-servers-card = Palvelimet & P2P

home-servers-card-desc = Hallinnoi palvelimia ja vertaisyhteyksiä

home-cas-card = CAS-tila tallennettu

home-cas-card-desc = { $size } jaetussa linkkikaupassa

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Vain kehittäjätila. Nämä päätepisteet paljastavat paikallisen kantorakettien tilan — yhdistä ne paikalliseen ja vaativat API-avaimen ennen kuin ne paljastetaan missä tahansa.

settings-dev-debug-http-plain-warning = Pelkkä HTTP: liikenne ei ole salattu.

settings-dev-debug-no-auth-warning = API-avainta ei ole asetettu: jokaiseen paikalliseen soittajaan luotetaan.

settings-dev-debug-http-enabled = Ota HTTP-vianjäljityspäätetapahtuma käyttöön

settings-dev-debug-protocol-port = Portti

settings-dev-debug-http-tls = Käytä TLS

settings-dev-debug-http-bind = Joukko on oletusarvoisesti 127.0.0.1

settings-dev-debug-mcp-enabled = Ota MCP päätepiste käyttöön

settings-dev-debug-mcp-port = MCP portti

settings-dev-debug-mcp-bind = Joukko on oletusarvoisesti 127.0.0.1

settings-dev-debug-require-key = Vaadi API-avain

settings-dev-debug-no-key = Avainta ei luotu

settings-dev-debug-generate-key = Luo avain

settings-dev-debug-clear-key = Tyhjennä

settings-dev-debug-copy-key = Kopioi

settings-dev-debug-cert = Varmenne

settings-dev-debug-cert-pending = ei vielä luotu

settings-dev-debug-copy-cert = Kopioi polku

settings-dev-debug-scopes = Lue soveltamisalaa

settings-dev-debug-copy-mcp = Kopioi MCP asetukset

settings-dev-debug-protocol-refresh = Päivitä

settings-dev-debug-protocol-export = Vie jäljitys

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Mitään vianjäljitystapahtumia ei ole vielä tallennettu.

settings-dev-debug-key-generated = API-avain luotu.

settings-dev-debug-copied = Kopioitu leikepöydälle.

## Packs

packs-delete-title = Poista { $name}

wizard-modrinth-packs = Modrrinth Modpacks

wizard-modrinth-search = Etsi Modrinth modpacks…

wizard-technic-packs = Technic Modpacks

wizard-technic-search = Etsi Technic modpackejä…

wizard-atlauncher-packs = ATLauncher Modpaketit

wizard-atlauncher-search = Etsi ATLauncherin modpaketit…

wizard-atlauncher-loading = Ladataan ATLauncher modpaketteja…

wizard-atlauncher-empty = Ei ATLauncherin modpaketteja täsmää tähän hakuun.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Feed The Beast

wizard-ftb-import-only = FTB-paketit ovat vain tuontia. Lataa pakkaus FTB App tai feed-the-beast. joko tuo arkisto tähän. TwilightMC ei käytä FTB API -avainta.

wizard-ftb-import-action = Tuo FTB-paketti

wizard-pack-version = Versio

wizard-pack-install = Asenna

wizard-pack-installing = Asennetaan…

settings-services-pastebin = Pastebin Palvelu

settings-services-pastebin-desc = Valinnainen loki / kaatumisen lataus & jako. Tyyppi, perusosoite ja tunniste on säilytetty; tyhjä perusosoite käyttää palvelua oletusarvoisesti.

settings-pastebin-type = Liitä palvelutyyppi

settings-pastebin-base-url = Base URL

settings-pastebin-token = API token

settings-pastebin-token-placeholder = valinnainen

settings-services-servers = Palvelun palvelimet

settings-metadata-server = Metadatan Palvelin

settings-metadata-server-desc = Mukautettu Meta v1 perusURL; tyhjä = oletus Mojang/Prism/Freesm failover chain.

settings-assets-server = Assettien Palvelin

settings-fml-libraries-server = Legacy FML Kirjastojen Palvelin

settings-fml-libraries-server-desc = Custom Legacy Forge / FML kirjastojen pohja URL (Minecraft 1.5.2 ja aikaisemmin); tyhjä = oletusarvo.

settings-user-agent = Käyttäjän Agentti

settings-use-default = Käytä Oletusta

settings-services-api-keys = Api Avaimet

settings-msa-client-id = Microsoft Authentication (MSA Client ID)

settings-msa-client-id-desc = Mukautettu ohitus; tyhjä = sisäänrakennettu oletus.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = valinnainen henkilökohtainen tunnus

settings-modrinth-token-desc = Valinnainen henkilökohtainen tunnus liitetty valtuutuksen kautta, kun asetetaan; tyhjä = avain. Koskaan ei näytetä tallennuksen jälkeen.

settings-technic-key = Technic (Technic API / Platform Key)

settings-technic-api-base = Technic API base URL

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Palvelut tallennettu.

wizard-curseforge-packs = CurseForge Modpacks

wizard-curseforge-search = Hae CurseForge modpaketeista…

wizard-curseforge-keyless = CurseForge tarvitsee API-avaimen ja aktivoidun integraation. Määritä se kohdassa Asetukset -> Palvelut -> API-avaimet -> CurseForge.

wizard-curseforge-manual-fallback = Avaa selaimessa ladataksesi manuaalisesti

worlds-browse-curseforge = Selaa CurseForge Maailmoja

worlds-curseforge-title = CurseForge Worlds

worlds-curseforge-notice = CurseForge-maailmoissa tarvitaan CurseForge + API-avain. Jos maailma on estetty jakelua varten, avaa se selaimessasi ja tuo se manuaalisesti.

worlds-curseforge-install = Asenna

worlds-curseforge-blocked = Jakamista varten estetty

worlds-curseforge-installed = CurseForge maailma asennettuna.

settings-pastebin-type-custom = Mukautettu

platform-custom = Mukautettu

platform-import = Tuo

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = Modrintti

platform-technic = Technic

loader-none = Ei Mitään

loader-neoforge = NeoForge

loader-forge = Forge

loader-fabric = Kangas

loader-quilt = Tikattu

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Siivooja

loader-legacy-fabric = Vanha Kangas

loader-horizon = Horizon (Rust)

browse-search-worlds-curseforge = Etsi CurseForge-maailmoja.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }

browse-worlds-filter = Vain ladattavissa

browse-worlds-no-downloadable = Ei ladattavia maailmoja vastaa tätä suodatinta.

browse-worlds-searching = Haetaan CurseForgea.

browse-worlds-files-loading = Ladataan maailman tiedostoja.

browse-worlds-select = Valitse maailma tarkastaaksesi sen.

browse-worlds-files-empty = Tässä maailmassa ei ole listattuja tiedostoja.

browse-worlds-file-version = Maailman tiedosto

browse-worlds-download-install = Lataa Ja Asenna Maailma

browse-worlds-installing = Asennetaan maailmaa.

browse-worlds-blocked-fallback = Tämä maailma on estetty jakelua varten. Avaa CurseForge sivu selaimessasi ja lataa se manuaalisesti.

browse-worlds-open-page = Avaa CurseForge sivu

browse-worlds-file-meta = MC { $versions } - { $date }

browse-worlds-blocked-file = Jakamista varten estetty

download-stage-downloading = Ladataan

download-stage-installing = Asennetaan

download-stage-resolving = Selvitetään

download-stage-extracting = Puretaan

edit-components-loader-version = Loader versio: { $version}

edit-components-loader-latest = viimeisin vakaa

edit-loader-title = Vaihda modin lataaja

edit-loader-desc = Päivittää tämän instanssin metadatan. Loader artifaktat ladataan käynnistettäessä; tiedostoja ei kopioida nyt.

edit-loader-horizon-note = Horizon on natiivi ruoste eikä sitä voi kytkeä täältä.

edit-select-loader = Mod loader

edit-loader-version = Loader versio (blank = uusin vakaa)

edit-loader-save = Käytä lataajaa

edit-loader-saving = Toteutetaan.

edit-loader-saved = Modin lataaja päivitetty.

edit-vanilla-title = Moduulin lataajaa ei ole asennettu

edit-vanilla-desc = Vanilla ja Horizon instanssit eivät voi ajaa modeja. Asenna Fabric, Quilt, Forge, NeoForge tai jokin muu tuettu lataaja versiokomponenteissa ja palaa sitten lisäämään modeja.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Asenna mod lataaja ennen modien lataamista.

edit-show-incompatible = Näytä yhteensopimaton

edit-sort-enabled = Käytössä

edit-sort-name = Nimi

edit-sort-version = Versio

edit-sort-size = Koko

edit-sort-modified = Muokattu

edit-mods-no-match = Ei asennetut modit täsmäävät tähän suodattimeen.

edit-mod-actions = Toiminnot

edit-mod-details = Mod details

edit-mod-enabled = Käytössä

edit-mod-disabled = Pois Käytöstä

edit-mod-description-empty = Tämän moodin metatiedoissa ei ole kuvausta.

edit-mod-mc-version = Minecraft

edit-mod-filename = Tiedosto

edit-mod-incompatible-badge = Yhteensopimaton

edit-mod-incompatible-version = Tätä modia ei ole rakennettu Minecraft { $version }:lle.

edit-select-mod-hint = Valitse modi tarkastaaksesi sen metatiedot ja ottaaksesi käyttöön tai poistaaksesi sen käytöstä.

edit-view-configs = Näytä asetukset

edit-view-configs-title = Avaa instanssin asetuskansion

mod-show-incompatible = Näytä yhteensopimaton

mod-incompatible = Yhteensopimaton

mod-incompatible-title = Yhteensopimaton versio

mod-incompatible-confirm = Tämä versio ei vastaa instanssin Minecraft-versiota tai lataajaa. Asenna se joka tapauksessa?

mod-install-anyway = Asenna kuitenkin
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Joitakin modeja ei voitu ladata automaattisesti

curse-blocked-explain = Nämä CurseForge-modit on estetty kolmannen osapuolen jakelua varten tai niitä ei voitu ratkaista. Lataa ne selaimessasi, sitten TwilightMC asentaa vastaavat purkit minecraft/modit automaattisesti.

curse-blocked-mod-name = Mod

curse-blocked-open = Avaa

curse-blocked-open-all = Avaa Kaikki

curse-blocked-downloads-watcher = Katsele Lataukset kansiota vastaavat .jar tiedostoja

curse-blocked-watching = Katsotaan Latauksia

curse-blocked-installed = Asennettu

curse-blocked-still-missing = Yhä puuttuu

curse-blocked-exact-url = Tarkka latausosoite
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Tietoturvaa koskevat tiedot Modgradin mukaan

modgrade-view-page = Näytä modulissa

modgrade-confirmed-malware = Vahvistettu haittaohjelma

modgrade-warning = Turvallisuusvaroitus

modgrade-blocked-download = Lataa estetty: haittaohjelma vahvistettu tällä alustalla

modgrade-not-checked = Ei tarkistettu

modgrade-offline = Offline-tilassa: välimuistissa olevan tietoturvan käyttö

modgrade-feed-enabled = Moduuli haittaohjelmistojen syöte (offline, nolla-telemetria)

modgrade-live-lookup-enabled = Modgrade live projektin haku (opt-in)

modgrade-settings-section = Moduulin Turvallisuus

settings-instances-source = Instanssin kansion lähde

settings-instances-source-twilightmc = TwilightMC hakemisto

settings-instances-source-prism = Prism / MultiMC hakemisto

settings-instances-source-freesm = Freesmin kansio

settings-instances-source-auto = Automaattinen (mieluummin Prism/Freesm)

dialog-export-mrpack = Vie Modrinth-paketti

filter-mrpack = Modrenttipakkaus (.mrpack)

edit-export-mrpack = Vie .mrpack

settings-unlocked-secrets = Lukitsemattomat Salaisuudet

settings-unlocked-secrets-desc = Salainen teemat olet löytänyt.

settings-secret-theme = Salainen teema

easter-egg-unlocked = Salainen teema avattu: { $name}

badapple-title = Huono Apple!!

badapple-play = Toista

badapple-pause = Tauko

badapple-reset = Reset

badapple-close = Sulje

badapple-canvas-label = Huono Apple siluetti animaatio

badapple-note = Yksivärinen siluettituloste. Ääntä ei ole niputettu.

theme-preset-christmas-dark = Joulu Tumma

theme-preset-christmas-light = Joulu Vaalea

settings-seasonal-theme = Kausiluonteinen teema (joulukuun autojoulu)

settings-seasonal-theme-desc = Vaihda automaattisesti joulun pimeään tai valoon joulukuun aikana.

settings-seasonal-enabled = Kausiluonteinen teema käytössä.

settings-seasonal-disabled = Kausiluonteinen teema poistettu käytöstä.

settings-december-banner = On joulukuu — kokeile joulua Tumma / Valo?

settings-december-apply = Käytä joulun teemaa

settings-december-dismiss = Hylkää
# Version Components (Prism-style component stack)

vc-loading = Ladataan komponentteja.

vc-filter-placeholder = Suodata komponentteja.

vc-col-name = Nimi

vc-col-version = Versio

vc-col-type = Tyyppi

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Keskitason Kartoitukset

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Mukautettu

vc-badge-custom = Mukautettu

vc-badge-disabled = Pois Käytöstä

vc-toggle-enabled = Vaihda päälle

vc-saved = Komponentti tallennettu.

vc-removed = Komponentti poistettu.

vc-customized = Komponentti räätälöity paikalliseen laastariin.

vc-reverted = Paikallinen laastari peruutettu.

vc-version-changed = Versio asetettu { $version}.

vc-patch-saved = Paikka tallennettu.

vc-added = Komponentti lisätty.

vc-jarmod-added = Pura modi lisätty.

vc-install-loader = Asenna Lataaja...

vc-change-version = Vaihda Versio...

vc-move-up = Siirrä Ylös

vc-move-down = Siirrä Alas

vc-remove = Poista

vc-customize = Mukauta

vc-revert = Palauta

vc-edit-json = Muokkaa JSONia...

vc-add-empty = Lisää Tyhjä...

vc-add-jarmod = Lisää Minecraft.jar...

vc-download-all = Lataa Kaikki

vc-reload = Reload

vc-apply = Käytä

vc-add = Lisää

vc-loader-installed = Lataaja asennettu.

vc-loader-note = Välittäjien kartoitukset ja LWJGL lisätään automaattisesti, kun niitä tarvitaan.

vc-mapping-version = Intermediary versio (blank = ottelun Minecraft)

vc-mapping-version-hint = vastaa Minecraftia

vc-change-version-title = Vaihda versio: { $name}

vc-version-search = Hae versioita.

vc-version-manual = Tai kirjoita versio manuaalisesti.

vc-no-versions = Versioita ei löytynyt.

vc-type-release = Julkaisu

vc-type-snapshot = Snapshot

vc-type-old-beta = Vanha Beeta

vc-type-old-alpha = Vanha Alpha

vc-recommended = suositellaan

vc-detail-kind = Ystävällinen

vc-detail-local-patch = Paikallinen laastari

vc-detail-requires = Vaatii

vc-edit-json-hint = Paikallisten patsaiden/<uid>.json ohittaa. UID:tä ei voi muuttaa.

vc-empty-name = Komponentin nimi

vc-download-all-done = Noudetaan { $count } komponentteja.

vc-detail-provenance = Alkuperä

vc-provenance-upstream = Ylävirran Meta

vc-detail-conflicts = Ristiriidat

common-copied = Kopioitu

server-copy-failed = Ei voitu kopioida

server-state-crashed = Kaatunut

server-section-minecraft = Minecraft

server-tab-software = Ohjelmisto

server-tab-plugins = Liitännäiset

server-address = Palvelimen Osoite

server-backups-open = Avaa

server-snapshots-note = Huomautus

server-snapshots-meta = Versio / tiedostot

server-snapshots-created = Tilannevedos luotu.

server-software-desc = Vaihda tai asenna palvelinohjelmisto ja Minecraft versio paikallaan. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, ja `eula.txt` säilytetään.

server-software-current = Nykyinen

server-software-label = Palvelimen ohjelmisto

server-software-version = Minecraft versio

server-software-loader-version = Loader versio (valinnainen)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` säilytetään; stale artifact ratkaistaan uudelleen.

server-software-blocked-running = Pysäytä palvelin ennen ohjelmistojen vaihtamista.

server-software-applying = Toteutetaan.

server-software-apply = Käytä ohjelmistoa

server-software-updated = Palvelimen ohjelmisto päivitetty.

server-plugins-desc = Hallitse `.jar`s `plugins/` (Paper/Purpur/Velocity) tai `mods/` (Fabric/Forge/NeoForge); ota käyttöön/poista käytöstä (`.jar.disabled`), lataa, poista ja 1-klikkaa asennusta Modrinthista. Modgrade turvallisuus tarkistettu.

server-plugins-add-local = Lataa .jar

server-plugins-empty = Liitännäisiä/modeja ei ole asennettu.

server-plugins-added = Liitännäinen lisätty.

server-plugins-installed = Liitännäinen asennettu.

server-plugins-delete-confirm = Poistetaanko { $name}?

server-plugins-enable = Aktivoi

server-plugins-disable = Poista Käytöstä

server-plugins-search-placeholder = Etsi Modrinth plugins / mods...

server-plugins-no-results = Ei tuloksia.

server-plugins-install = Asenna

server-stop = Pysäytä

security-passed = Turvallinen / Hyväksytty

security-warning = Varoitus

security-confirmed-malware = Vahvistettu Haittaohjelma

security-unverified = Vahvistamaton / Puhdistettu

security-not-checked = Ei tarkistettu

security-scan-safety = Lue Turvallisuus

security-scan-plugins-safety = Skannaa Liitännäisten Turvallisuus

security-scanning = Skannaus.

security-scanned = Turvallisuus skannaus valmis.

security-scan-failed = Skannaus epäonnistui.

security-attribution = Turvallisuustiedot Modgradin mukaan.

security-section = Turvallisuus Ja Haittaohjelmien Skannaus

security-offline-note = Offline malware.json syöte käyttää nollaa mod telemetriaa; live lookup vain kyselyt julkinen Modrinth/CurseForge IDs tai valittu tiedosto tiivistyy käynnistyessä.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Modrinth hash verifiointi (version_file SHA-1)

security-block-malware = Vahvistettua haittaohjelmistoa ei voi ladata.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & Muisti

inst-settings-tab-window = Ikkuna & Konsoli

inst-settings-tab-env = Ympäristö & Komennot

inst-settings-tab-notes = Muistiinpanot

inst-settings-override = Ohita Yleiset Asetukset

inst-settings-reset = Palauta yleiset oletukset

inst-settings-save = Tallenna Asetukset

inst-settings-saved = Instanssin asetukset tallennettu.

inst-settings-reset-done = Instanssi ohittaa nollauksen globaaleille oletuksille.

inst-settings-loading = Ladataan instanssiasetuksia...

inst-settings-save-failed = Esimerkkiasetuksia ei voitu tallentaa.

inst-settings-using-global = Käytetään yleisiä käynnistysohjelman asetuksia.

inst-settings-java-title = Java- Asennus

inst-settings-java-select = Löydetty Java-ajoaika

inst-settings-java-auto = Tunnista automaattisesti / Global oletus

inst-settings-java-path = Mukautettu Java-Suoritus

inst-settings-java-path-placeholder = Polku javaw / java suoritettavaan

inst-settings-java-browse = Selaa...

inst-settings-java-skip-compat = Ohita Java-yhteensopivuuden tarkistus

inst-settings-memory-title = Muisti & Roskakorin Keräilijä

inst-settings-memory-min = Minimi Muisti (MiB)

inst-settings-memory-max = Muistin Enimmäismäärä (Mib)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Oletus

inst-settings-gc-auto = Automaattinen

inst-settings-gc-zgc = Generatiivinen ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikarin G1GC

inst-settings-gc-custom = Mukautettu

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Argumentin Soveltaminen

inst-settings-jvm-mode-replace = Korvaa globaalit JVM kaaret

inst-settings-jvm-mode-append = Liitä globaaleihin JVM kaariin

inst-settings-jvm-args-placeholder = esim. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Pelin Ikkuna

inst-settings-window-maximized = Käynnistä Suurennettu / Kokoruutu

inst-settings-window-width = Ikkunan Leveys (px)

inst-settings-window-height = Ikkunan Korkeus (px)

inst-settings-console-title = Konsoli & Tili

inst-settings-console-inherit = Perii globaali

inst-settings-console-yes = Kyllä

inst-settings-console-no = Ei

inst-settings-show-console = Näytä konsoli käynnissä

inst-settings-auto-close-console = Sulje konsoli automaattisesti kun peli poistuu puhtaasti

inst-settings-account-label = Ensisijainen Tili

inst-settings-account-global = Käytä aktiivista globaalia tiliä

inst-settings-env-title = Ympäristön Muuttujat

inst-settings-env-desc = Minecraftin lapsiturvallisuuteen siirtyvät mukautetut ympäristömuuttujat.

inst-settings-env-key = Muuttujan Nimi

inst-settings-env-value = Arvo

inst-settings-env-add = Lisää Muuttuja

inst-settings-env-empty = Esimerkkikohtaisia ympäristömuuttujia ei ole määritelty.

inst-settings-commands-title = Käynnistä Komennot Ja Koukut

inst-settings-commands-warning = Turvallisuushuomautus: Wrapper, pre-launch ja post-exit komennot suoritetaan suoraan paikallisella käyttäjäoikeudella. Syötä vain komentoja, joihin luotat.

inst-settings-wrapper-cmd = Wrapperin Komento

inst-settings-wrapper-placeholder = esim. gamemoderun tai mangohud --dlsym

inst-settings-prelaunch-cmd = Esikäynnistys Komento

inst-settings-prelaunch-placeholder = Suorittaa ennen Minecraftin käynnistymistä (poistumiskeskeytykset eivät ole nolla)

inst-settings-postexit-cmd = Poistumisen Jälkeen Komento

inst-settings-postexit-placeholder = Juoksee Minecraftin poistumisen jälkeen

inst-settings-commands-vars-hint = Käytettävissä olevat muuttujat: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Instanssin Muistiinpanot

inst-settings-notes-desc = Henkilökohtaiset muistiinpanot, modpack muistutukset tai palvelimen osoitteet tässä tapauksessa.

inst-settings-notes-placeholder = Kirjoita muistiinpanot tähän instanssiin...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Optimoi automaattisesti ja poista kaksoiskappaleet asennuksen jälkeen

cas-auto-deduplicate-desc = Suorittaa ei-estävän taustan päällekkäisyyden mods/, resourcepacks/, ja shaderpacks/ osaksi globaalia CAS store aina kun nollakopio linkitys on käytössä.

security-partly-checked = Osittain Tarkistettu

security-modgrade-lookup = Moduulin Haku

security-modgrade-lookup-title = Suorita Modgrade Project Lookup API tarkistus

security-modgrade-looking-up = Katsotaan...

security-modgrade-lookup-done = Moduulin haku täydellinen ({ $count } kohde tarkistettu).

security-modgrade-lookup-failed = Moduulin haku epäonnistui.

security-modgrade-view-page = Näytä modulissa
