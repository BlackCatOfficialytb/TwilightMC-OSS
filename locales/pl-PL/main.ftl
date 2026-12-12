# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Anuluj

common-save = Zapisz

common-close = Zamknij

common-open = Otwórz

common-reset = Reset

common-restore = Przywróć

common-delete = Usuń

common-clear = Wyczyść

common-copy = Kopiuj

common-rename = Zmień nazwę

common-back = Powrót

common-next = Następny

common-add = Dodaj

common-retry = Ponów próbę

common-refresh = Odśwież

common-loading = Ładowanie…

common-unknown = nieznany

common-none = brak

common-on = Włączone

common-off = wyłączony

common-active = Aktywne

common-default = domyślny

common-custom = niestandardowy

common-ok = OK

backend-unavailable = Tauri backend niedostępny w tym podglądzie.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Alarm

alert-cancel = Anuluj

alert-ok = OK

toast-dismiss = Kliknij, aby odrzucić

toast-region-label = Powiadomienia

toast-logs-copied = Logi skopiowane do schowka.

toast-copy-failed = Kopiowanie nie powiodło się: { $error}

toast-launch-failed = Uruchomienie nie powiodło się: { $error}

toast-renamed = Zmieniono nazwę na { $name}.

toast-rename-failed = Zmiana nazwy nie powiodła się: { $error}

toast-exported-twpack = Eksportowano { $name } jako .twpack.

toast-export-failed = Eksport nie powiódł się: { $error}

toast-shortcut-created = Skrót utworzony: { $path}

toast-shortcut-failed = Skrót nie powiódł się: { $error}

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version}

nav-instances = Instancje

nav-servers = Serwery i P2P

nav-downloads = Pobrania

nav-settings = Ustawienia

nav-accounts = Konta

nav-add-instance = Dodaj instancję

nav-manage-accounts = Zarządzaj kontami

nav-manage-signin = zarządzaj i zaloguj się

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Zwiń pasek boczny

nav-back-instances-title = Powrót do biblioteki instancji

mode-launcher = Launcher

mode-client = Klient

status-ready = Gotowy

status-launching = Uruchamianie { $name }…

status-launching-server = Uruchamianie { $name } → { $server }…

status-launching-world = Uruchamianie { $name } → świat "{ $world }"…

status-launch-failed = Uruchomienie nie powiodło się

status-modpack-installed = Pakiet modów zainstalowany.

status-instance-trash = Instancja przeniesiona do kosza.

status-instance-deleted = Instancja usunięta.

status-moved-group = Przeniesiono { $name } do { $group}.

status-ungrouped = { $name } jest niezgrupowany.

status-copied = Skopiowano { $name}.

status-copy-failed = Kopiowanie nie powiodło się: { $error}

status-renamed = Zmieniono nazwę { $name } na { $newName}.

status-exported = Wyeksportowano do { $path}.

status-packing = Pakowanie z 7z…

status-shortcut-created = Skrót utworzony: { $path}

status-instance-created = Instancja { $name } utworzona.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Wybór plików niedostępny w tej kompilacji.

status-java-saved = Zapisano ustawienia Javy.

status-folders-updated = Foldery zaktualizowane.

status-staging-cleaned = Przygotowanie oczyszczone.

page-instances-title = Instancje

page-instances-subtitle = Twoja biblioteka — otwórz kreatora lub upuść paczkę.

page-servers-title = Serwery i P2P

page-servers-subtitle = Tworzenie i uruchamianie lokalnych serwerów z tunelem Minekube Connect.

page-downloads-title = Pobrania

page-downloads-subtitle = Bezpośrednie pobieranie gruntów w późniejszym etapie.

header-back-instances = Powrót do instancji

action-add-instance = Dodaj instancję

action-instance-folder = Folder instancji

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Ustawienia

filter-instances = Filtruj instancje…

console-title = Szuflada konsoli (dzienniki w czasie rzeczywistym)

console-running = uruchomiony

console-clear = Wyczyść

console-copy = Kopiuj

console-kill = Zabij

console-hide = Ukryj

console-collapse = Zwiń konsolę

console-expand = Rozwiń konsolę

console-collapse-short = Zwiń

console-kill-title = Zabij proces gry

console-empty = Wyjście gry pojawia się tutaj po uruchomieniu.

console-kill-requested = Żądane zabójstwo

console-exit-code = Launcher odkrył, że proces zakończył się, z kodem wyjścia { $code }, lub 0x{ $hex}.

## Instance grid and card

grid-aria = Instancje

grid-no-match = Żadne instancje nie pasują do "{ $query}".

grid-empty-title = Brak wystąpień

grid-empty-body = Utwórz jedną z listy wersji lub upuść paczkę .mrpack do kreatora.

grid-add = Dodaj instancję

instance-never-played = Nigdy nie gra

instance-menu = Menu

instance-play = Odtwórz

instance-edit = Edytuj instancję

instance-open-folder = Otwórz folder

instance-view-logs = Zobacz dzienniki

instance-delete = Usuń

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, ostatnio grane na { $date }, w sumie grane dla { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } zainstalowane

instance-name = Nazwa instancji

## Instance context panel

ctx-aria = Szczegóły wybranej instancji

ctx-close-title = Zamknij panel (Esc)

ctx-close-aria = Wyczyść zaznaczenie i zamknij panel instancji

ctx-change-icon-title = Zmień ikonę instancji

ctx-change-icon-aria = Zmień ikonę dla tej instancji

ctx-rename-title = Zmień nazwę instancji

ctx-rename-aria = Zmień nazwę instancji

ctx-group = Grupa

ctx-launch-title = Uruchom { $name}

ctx-launch-running = Gra jest już uruchomiona

ctx-kill-title = Zatrzymaj uruchomioną grę

ctx-change-group-title = Przenieś to wystąpienie do innej grupy

ctx-group-none = Brak grupy

ctx-new-group = Nowa grupa…

ctx-add-group = Dodaj

ctx-folder-title = Otwiera folder instancji

ctx-folder-unknown = Pamięć nieznana

ctx-export-zip-title = Eksportuj to wystąpienie jako .zip

ctx-export-twpack-title = Eksportuj to wystąpienie jako skompresowany .twpack (7z)

ctx-copy-title = Sklonuj to wystąpienie

ctx-shortcut-title = Utwórz skrót na pulpicie, który uruchamia tę instancję

action-launch = Uruchom

action-kill = Zabij

action-edit = Edytuj

action-change-group = Zmień grupę

action-folder = Folder

action-export = Eksportuj

action-export-twpack = Export .twpack

action-copy = Kopiuj

action-delete = Usuń

action-shortcut = Utwórz skrót

action-rename = Zmień nazwę

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } godzina
       *[other] { $hours } godzin
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } minuta
       *[other] { $minutes } minut
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } sekund
       *[other] { $seconds } sekund
    }

## Client mode

client-no-account = Nie wybrano konta

client-no-account-body = Wybierz lub utwórz konto, aby zobaczyć swoją postać tutaj.

client-open-accounts = Otwórz menedżera kont

client-skin-title = Zamień PNG skóry

client-cape-title = Zamień PNG ratunkowy

client-reset-title = Powrót do domyślnego wyglądu

client-skin = Skórka…

client-cape = Przyciemnij…

client-reset = Reset

client-quick-launch = Szybkie uruchamianie

client-no-instances = Brak wystąpień

client-console-title = Otwórz szufladę konsoli

client-console = Konsola

client-launch = SZYBKA GRA

client-game-running = GRA ZAWIERAJĄCA…

client-no-instance = nie wybrano instancji

client-my-servers = Moje serwery

client-servers-note = tylko ty decydujesz, co tutaj żyje

client-join = Dołącz

client-join-title = Dołącz { $address } z { $instance}

client-remove-pin = Usuń z moich serwerów

client-no-pins = Brak serwerów przypiętych - dodaj jeden poniżej.

client-pin-name = Nazwisko

client-pin-address = host.or.ip[:port]

client-pin = Przypnij

client-pin-invalid = Adres musi być nazwą hosta (opcjonalnie host:port).

accounts-overview = Przegląd

accounts-add = Dodaj konto

accounts-saved = Zapisane konta

accounts-sections-aria = Sekcje Klientów

accounts-overview-title = Przegląd konta

accounts-overview-desc = Znak uruchamia użycie, z warstwą zewnętrzną kapelusz/kurtka.

accounts-preview-title = Podgląd { $name}

accounts-active-badge = AKTYWNE

accounts-uuid = UUID profilu

accounts-skin-source = Źródło skinów

accounts-cape = Pojemnik

accounts-renewable = Token odnawialny

accounts-skin-default = domyślne (teve/Alex)

accounts-skin-custom = niestandardowa skórka

accounts-cape-custom = Własna ucieczka

accounts-none = brak

accounts-token-yes = tak – dostępne ciche odświeżenie

accounts-token-no = nie

accounts-empty-title = Brak kont

accounts-empty-body = Dodaj profil offline, zaloguj się za pomocą Ely.by lub Microsoft, lub ustaw na dowolny niestandardowy serwer Yggdrasil — wszystko mieszka w sekcji Dodaj konto.

accounts-add-one = Dodaj konto

accounts-add-title = Dodaj konto

accounts-add-desc = Profile offline, Ely.by (kod kreski lub urządzenia), Microsoft i niestandardowe serwery Yggdrasil

accounts-saved-title = Zapisane konta

accounts-saved-desc = Ustaw aktywny profil, odnawiaj tokeny silnie, edytuj skórki - lub usuń konta.

account-type-offline = Offline

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Skórka i ucieczka

account-refresh-title = Cicho odśwież token tego konta

account-refreshing = Odświeżanie…

account-refresh = Odśwież token

account-set-active = Ustaw aktywny

account-remove = Usuń

accounts-remove-confirm-title = Usunąć { $name}?

accounts-remove-confirm = To konto i jego zapisane dane skórki zostaną usunięte z launchera. Możesz dodać je ponownie później.

accounts-removed = Konto usunięte

account-no-accounts = Brak kont — dodaj jeden powyżej.

account-skin-label = Skórka:

account-cape-label = Kapeluk:

account-editor-save = Zapisz

account-editor-clear = Wyczyść

choose-skin = Wybierz PNG skóry

choose-cape = Wybierz PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Offline

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Własny

signin-offline-placeholder = Nazwa użytkownika offline (3-16 liter, cyfr, _)

signin-offline-uuid = Podgląd JVM UUID v3:

signin-offline-note = Brak hasła, bez weryfikacji — gra działa jako ta nazwa użytkownika z deterministycznym UUID offline.

signin-add = Dodaj

signin-ms = Zaloguj się przez Microsoft

signin-ms-note = Kod urządzenia otwiera logowanie na microsoft.com/link — żadne hasło nie zostanie nigdy wprowadzone do launchera.

signin-requesting = Żądanie kodu urządzenia…

signin-enter-code = Wprowadź ten kod w

signin-device-code = Kod urządzenia

signin-copied = Skopiowano

signin-copy-code = Kopiuj kod

signin-restart = Uruchom ponownie

signin-waiting = Oczekiwanie na zakończenie logowania w…

signin-signed-in = Zalogowano - konto zapisane.

signin-ely-done = Zalogowano - konto Ely.by jest zapisane i aktywne.

signin-another = Zaloguj się na inne konto

signin-ely-title = Zaloguj się przez Ely.by

signin-ely-browser = Zaloguj się za pomocą przeglądarki (zalecane)

signin-ely-waiting = Oczekiwanie na przeglądarkę…

signin-ely-browser-note = Otwiera account.ely.by w przeglądarce i wraca automatycznie — żadne hasło nigdy nie wejdzie do launchera.

signin-ely-device = Użyj zamiast tego kodu urządzenia

signin-ely-open = Otwórz stronę

signin-ely-classic = Klasyczny login (fallback) - nazwa użytkownika i hasło

signin-ely-classic-note = Twój skórka, ucieczka i UUID pochodzą bezpośrednio z Ely.by. Uruchamia wstrzyknięcie zweryfikowanego agenta SHA-256 authlib-injector skierowanego do authserver.ely.by — brak URL do skonfigurowania.

signin-username-email = Nazwa użytkownika lub e-mail Ely.by

signin-password = Hasło

signin-signing-in = Logowanie w…

signin-sign-in = Zaloguj się

signin-custom-url = Adres URL serwera (authlib-injector)

signin-custom-username = Nazwa użytkownika (3-16 liter, cyfr, _)

signin-skin-png = Skin PNG:

signin-cape-png = Cape PNG:

signin-add-custom = Dodaj własne konto

signin-custom-note = Launcher automatycznie pobiera zweryfikowany agent SHA-256 authlib-injector do <shared>/libraries/ przy następnym uruchomieniu tego konta.

## Settings

settings-sections-aria = Sekcje ustawień

settings-back-title = Powrót do biblioteki instancji

settings-appearance = Wygląd

settings-java = Java i pamięć

settings-horizon = Silnik Horyzontu

settings-storage = Foldery

settings-api = Usługi

settings-accessibility = Dostępność

settings-about = O aktualizacjach i aktualizacji

settings-accounts-title = Otwórz stronę dedykowanych kont

settings-appearance-title = Wygląd

settings-appearance-desc = Tryb motywu i akcent, który zmienia kolor całego launchera.

settings-theme = Motyw

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Ciemne ziemie

settings-light-ground = Lekki grunt

settings-accent = Kolor akcentu

settings-icon-pack = Pakiet ikon

settings-icon-pack-desc = Zestaw glifów używany w launcherze. Fluent (Auto) podąża za tematem.

pack-hint-fluent-auto = Fluent Freesm · śledzi motyw

pack-hint-fluent = Płyn Freesm · lekki atrament

pack-hint-fluent_dark = Fluent Freesm · biały tusz

pack-hint-breeze_dark = Pryzm · ciemny Breeze KDE

pack-hint-breeze_light = Pryzm · Światło Breeze KDE

pack-hint-pe_colored = Pryzm · pełen kolor PE

pack-hint-twemoji = Glify emoji · klasyczny wygląd

theme-preset-twilight-dark = Ciemny podświetlenie

theme-preset-twilight-light = Podświetlenie

theme-preset-catppuccin-latte = Katppukcyna Sat

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Ciemny Gruvbox

theme-preset-gruvbox-light = Jasny Gruvbox

theme-preset-high-contrast = Wysoki Kontrast

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Płynne światło

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Ciemny Breeze

icon-pack-breeze_light = Lampa Breeze

icon-pack-pe_colored = Kolorowy Prism PE

icon-pack-twemoji = Twemoji

settings-custom-theme = Utwórz niestandardowy motyw

settings-custom-theme-desc = Zbuduj własną paletę; mieszka w tej przeglądarce i dołącza do powyższej siatki.

settings-theme-name = Nazwa motywu

settings-ground-type = Typ gruntu

settings-dark = Ciemny

settings-light = Światło

settings-token-bg1 = Płótno

settings-token-bg2 = Powierzchnia

settings-token-bg3 = Subtelny

settings-token-border1 = Border

settings-token-fg1 = Tekst

settings-token-fg2 = Wyciszony tekst

settings-token-accent1 = Akcent

settings-token-accent2 = akcent gwiazdy

settings-token-color-label = Kolor { $label}

settings-token-hex-label = { $label } hex

settings-clone-theme = Sklonuj aktywny motyw

settings-save-theme = Zapisz motyw

settings-import-export = Import / eksport

settings-theme-json = Wklej tutaj wyeksportowany motyw JSON

settings-export-draft = Eksportuj szkic

settings-import-json = Importuj z JSON

settings-clone-title = Skopiuj kolory aktywnego motywu do konstruktora

settings-export-title = Zapisuje szkic konstruktora w polu

settings-import-title = Zapisuje JSON w polu jako niestandardowy motyw i stosuje go

settings-custom-loaded = Załadowano tokeny aktywnego motywu — ulepszanie i zapisywanie.

settings-theme-saved = Zapisano „{ $name}”.

settings-theme-deleted = Motyw usunięty.

settings-theme-exported = Motyw JSON napisany poniżej — skopiuj go do udostępnienia.

settings-theme-expected = Oczekiwano obiektu motywu.

settings-theme-imported = Zaimportowano “{ $name}”.

settings-theme-import-failed = Importowanie nie powiodło się: { $error}

settings-delete-theme = Usuń { $name}

settings-language = Język

settings-language-desc = Wybierz język launchera. Zmiany są natychmiast stosowane.

language-en-US = Angielski

language-vi-VN = Wiek Tie<unk> <unk> t (w toku)

settings-language-translations-title = Pomóż przetłumaczyć TwilightMC

settings-language-fluent-desc = Wszystkie ciągi są plikami Projektu Fluent .ftl w locales/<lang>/main.ftl. Tłumaczenia są oparte na społeczności Crowdin — brakujące języki wracają do języka angielskiego.

settings-crowdin = Tłumacz na Crowdin

settings-java-title = Java i pamięć

settings-java-desc = Który JVM uruchamia grę i ile pamięci.

settings-java-runtime = Czas pracy Java

settings-java-auto = Automatyczne odkrywanie (zalecane)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Niestandardowy — { $path}

settings-java-probing = Wydobywanie korzeni systemu…

settings-java-none = Nie wykryto czasu pracy.

settings-java-rescan = Rescan JREs

settings-java-browse = Przeglądaj / dodaj niestandardową Javę…

settings-java-checking = Sprawdzanie…

settings-java-apply = Zastosuj

settings-java-active = Aktywny czas uruchomienia:

settings-java-auto-lower = automatyczne odkrywanie

settings-java-not-applied = (wybór nie został jeszcze zastosowany)

settings-java-added = Dodano Java { $major } ({ $version})

settings-java-applied = Zastosowane. Uruchamianie użyje tego czasu pracy.

settings-java-reverted = Przywrócono do automatycznego odkrycia.

settings-java-active-badge = aktywna

settings-memory-title = Przydział pamięci

settings-memory-hint = 0 = domyślny launcher. Zalecane: 2048–4096.

settings-save-java = Zapisz ustawienia Java

settings-gc-preset = Ustawienia Śmieci Kolekcjonerskich

settings-gc-default = Domyślne (domyślne JVM)

settings-gc-auto = Auto (inteligentne)

settings-gc-zgc = Wytwórczy ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = G1GC Aikara

settings-gc-custom = Własny

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Podgląd flag JVM na żywo

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Wybierz plik wykonywalny Java

filter-java = Java

settings-horizon-title = Silnik Horyzontu

settings-horizon-desc = Natywny silnik Rust. Instancje stworzone przez ładowarkę Horyzont uruchamia światy vanilla bez JVM; launcher pobiera i weryfikuje zasoby Mojang do współdzielonego sklepu przed każdym uruchomieniem. Plik binarny nigdy nie jest wbudowany — ustaw launcher na własną budowę.

settings-horizon-store = horyzont – zasoby/+ zasoby/obiekty/…

settings-horizon-binary = Program binarny Horyzontu

settings-horizon-placeholder = C:\Horizon\horizon.exe (puste = nie skonfigurowane)

settings-horizon-browse = Przeglądaj…

settings-horizon-save = Zapisz

settings-horizon-configured = Skonfigurowane

settings-horizon-not-configured = Nie skonfigurowano

settings-horizon-missing = (plik nie znaleziony)

settings-horizon-saved = Zapisane. Instancje programu Horyzont zostaną uruchomione z tym binarnym.

settings-horizon-cleared = Wyczyszczone. Instancje Horyzont nie mogą uruchamiać się dopóki nie zostanie ustawiony binar.

settings-horizon-contract = Kontrakt na uruchomienie:

settings-horizon-contract-note = Horyzont wyjściowy strumień do szuflady konsoli; zatrzymanie silnika używa tego samego zabijania drzewa procesowego jak instancje Java.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Wykryj zainstalowane

settings-horizon-detected = Wykryte kompilacje

settings-horizon-none-detected = Nie znaleziono lokalnej kompilacji.

settings-horizon-use = Użycie

settings-horizon-releases = Dostępne wydania

settings-horizon-latest = Najnowsza stabilna

settings-horizon-install = Zainstaluj wydanie

settings-horizon-installed = Zainstalowano { $tag }. Jest to teraz aktywny program binarny Horyzont .

settings-horizon-no-platform = Dla tej platformy nie ma opublikowanej kompilacji.

dev-mode-unlocked = Tryb dewelopera odblokowany.

settings-dev-title = Programista

settings-dev-desc = Zaawansowane narzędzia diagnostyczne i debugowania dla programistów launchera i modów. Zmiany tutaj dotyczą każdego uruchomienia JVM.

settings-dev-hint = Wersja TwilightMC

settings-dev-mode = Tryb deweloperski

settings-dev-mode-desc = Pokazuje narzędzia deweloperskie i włącza skrót kontrolera WebView (F12/ Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Modowanie i debugowanie

settings-dev-jdwp = Debuger JDWP (uruchamianie JVM)

settings-dev-jdwp-port = Port JDWP

settings-dev-mixin = Eksport debugowania Mixin + błędne logowanie

settings-dev-filesystem = System plików i diagnostyka CAS

settings-dev-symlinks = Nieuprzywilejowane dowiązania symboliczne

settings-dev-symlinks-na = Nie dotyczy na tej platformie

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Strategia połączenia

settings-dev-refresh = Odśwież diagnostykę

settings-dev-storage = Pamięć i etapy

settings-dev-inspect-config = Sprawdź twilight_config.json

settings-dev-config-title = Konfiguracja nieprzetworzonego launchera

settings-dev-close = Zamknij

dev-actions-title = Działania programistów

dev-copy-command = Kopiuj polecenie uruchamiania

dev-copy-id = Kopiuj ID instancji / Slug

dev-copy-path = Kopiuj ścieżkę przechowywania

dev-copied-command = Raw start polecenie skopiowane.

dev-copied-id = ID instancji skopiowane.

dev-copied-path = Skopiowano ścieżkę przechowywania.

settings-choose-horizon = Wybierz plik binarny Horyzontu

filter-executable = Wykonane

settings-folders-title = Foldery

settings-folders-desc = Gdzie instancje, biblioteki, mody i pobierane są na żywo. Puste dane wejściowe zachowują domyślnie w folderze danych aplikacji.

cas-title = Globalne linki CAS i zerowe

cas-desc = Udostępniony sklep adresowany treścią (uv-style) pozwala oddzielić pliki z modami między instancjami, podczas gdy uruchamianie nadal działa — link z modów zamiast duplikowania.

cas-enable = Użyj CAS hardlinks/symlinks/skrzyżowań

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = Rozmiar CAS: { $size}

cas-refresh = Odśwież

cas-optimize = Optymalizuj i deduplikuj instancje

cas-done-deduplicate = Zoptymalizowane pliki { $files } — odzyskane { $size}.

cas-gc = Wyczyść nieużywaną pamięć podręczną (GC)

cas-done-gc = Usunięto { $count } nieużywane bloby CAS ({ $size } odzyskane).

settings-app-data = Folder danych aplikacji

settings-open-app-data = Otwórz folder danych aplikacji w eksploratorze plików

settings-folder-default = (domyślnie)

settings-folder-custom = (standardowy)

settings-folder-reset-title = Wróć do domyślnego podkatalogu danych aplikacji

settings-folder-pick = Wybierz katalog

settings-folder-open = Otwórz ten folder w eksploratorze plików

settings-staging = Stagowanie: { $path}

settings-purge = Wyczyść etapy

settings-purge-title = Wątpliwości obszaru postojowego

settings-purge-running = Niedostępne, gdy gra jest uruchomiona

settings-folder-instances = Instancje

settings-folder-instances-hint = Biblioteka instancji; jeśli jest obecna przyjmuje istniejący sklep Prism lub FreesmLauncher

settings-folder-shared = Współdzielone biblioteki i aktywa

settings-folder-shared-hint = Biblioteka artefaktów uruchamia rysowanie z

settings-folder-versions = Wersje

settings-folder-versions-hint = Metadane wersji i jary

settings-folder-mods = Modyfikacje

settings-folder-mods-hint = Folder modów centralnych / pamięć podręczna

settings-folder-icons = Ikony

settings-folder-icons-hint = Niestandardowe ikony instancji

settings-folder-java = Java Runtime

settings-folder-java-hint = Automatycznie pobrana Java

settings-folder-skins = Skórki

settings-folder-skins-hint = Lokalne skórki i darmowe plamki

settings-folder-downloads = Pobrania

settings-folder-downloads-hint = Pobieranie i tymczasowe testowanie

settings-folder-servers = Serwery

settings-folder-servers-hint = Główny menedżer serwera (jeden folder na serwer)

settings-api-title = Usługi

settings-api-desc = Opcjonalne klucze dla API innych firm. Launcher działa całkowicie bez nich — każdy domyślny przepływ jest bezkluczowy.

settings-cf-key = Klucz API CurseForge

settings-cf-configured = (skonfigurowane)

settings-cf-not-set = (nie ustawiono)

settings-cf-desc = Opcjonalnie: uzyskaj swój własny klucz z CurseForge do Studios lub uzyskaj go za pośrednictwem Freesm Launcher jeśli chcesz. Używane przez przeglądarkę modów CurseForge w aplikacji oraz do automatycznego pobierania modów z zaimportowanych pakietów CurseForge; zapisane lokalnie i nigdy nie pakietowo.

settings-cf-enabled = Włącz integrację CurseForge

settings-cf-enabled-hint = Wyłącza każde wywołanie API CurseForge. Bezkluczowy import i pobieranie Modrinth nadal działają.

settings-cf-get-key = Pobierz swój klucz API CurseForge na console.curseforge.com

settings-cf-placeholder-saved = •••••••••• (zapisane — wklej nowy klucz, aby zastąpić)

settings-cf-placeholder = Wklej swój klucz API CurseForge

settings-cf-save-title = Zapisz klucz API CurseForge (puste czyści go)

settings-cf-saved = Zapisano. Zaimportowane pakiety CurseForge rozwiążą ich pobieranie modyfikacji.

settings-cf-cleared = Wyczyszczone. Przepływ klucza zerowego (Mods rdzenia Modrinth + ręczny import) pozostaje aktywny.

settings-a11y-title = Dostępność

settings-a11y-desc = Profile asystujące, które dostosowują sugestie, instalują i konfigurują przed uruchomieniem dla użytkowników czytnika ekranu i podpisów.

settings-blind-title = Tryb ślepej

settings-blind-desc = Czytnik ekranu i nawigacja dźwiękowa. Sugeruje dostęp do Minecraft oraz modyfikacje przestrzenne audio na tkaninie; tkanina jest zdecydowanie zalecana na Vanilla lub Horizon.

settings-blind-aria = Tryb niewidomy (czytnik ekranu i nawigacja dźwiękowa): sugeruje dostęp do tkaniny Minecraft i zaleca tkaninę nad Vanilla lub Horyzont

settings-blind-toggle = Przełącz tryb ślepej

settings-deaf-title = Tryb głuchy

settings-deaf-desc = Zamknięte napisy i wizualne kostki dźwięku. Wymuś wyświetlanie napisów:true w options.txt przed każdym uruchomieniem i sugeruje wizualne modyfikacje tkaniny.

settings-deaf-aria = Tryb głuchy (zamknięte podpisy i wizualne kostki dźwiękowe): wymusza pokazywanie napisów prawdziwych w opcjach.txt przed uruchomieniem i sugeruje wizualne modyfikacje tkaniny

settings-deaf-toggle = Przełącz tryb głuchy

settings-a11y-status = Tryb ślepej jest { $blind }. Tryb niesłyszący to { $deaf}.

settings-about-title = O aktualizacjach i aktualizacji

settings-about-desc = Zbuduj informacje i linki do projektu.

settings-about-version = TwilightMC { $version}

settings-about-channel = Beta

settings-github = GitHub repository

settings-releases = Wydania (stabilne budynki)

settings-report = Zgłoś problem

settings-kofi = Wsparcie dla Ko-fi

settings-about-footer = Otwarty launcher Minecraft. Vanilla, Tkanina i Quilt dzisiaj; więcej ładunków ląduje w późniejszych kamieniach milowych.

## Edit instance

edit-sections-aria = Sekcje instancji

edit-back = Powrót do strony głównej

edit-components = Komponenty wersji

edit-mods = Modyfikacje

edit-screenshots = Zrzuty ekranu

edit-logs = Logi

edit-settings = Ustawienia

edit-components-title = Komponenty wersji

edit-components-desc = Wersja stosu tego wystąpienia uruchamia się.

edit-components-mc = Minecraft { $version}

edit-components-loader = Loader: { $loader}

edit-components-last = Ostatnio odtwarzane: { $date}

edit-components-never = nigdy

edit-components-future = Przełączanie komponentu wersji (w górę/w dół z postępem) ląduje w późniejszym etapie.

edit-mods-desc = Każdy plik .jar w folderze modów tego instancji; przełączanie zmieniło jego nazwę.

edit-mods-installed = Zainstalowano ({ $count})

edit-filter-mods = Filtruj zainstalowane modyfikacje…

edit-get-more-mods-title = Przeglądaj i instaluj modyfikacje prosto z Modrinth

edit-get-more-mods = Zdobądź więcej modów

edit-enable = Włącz

edit-disable = Wyłącz

edit-delete-mod = Usuń { $name}

edit-mods-loading = Ładowanie modyfikacji…

edit-mods-empty = Brak zainstalowanych modów — dodaj mod, aby wybrać pliki .jar, lub zdobądź więcej modów.

edit-add-mod = Add Mod

edit-open-mods = Otwórz folder modów

edit-open-mods-title = Otwiera folder modów instancji

edit-worlds = Światy

edit-worlds-title = Światy

edit-worlds-desc = Światy pojedynczych graczy w minecraft/zapisach. Kopie zapasowe są archiwami zip w folderze kopii zapasowych.

worlds-installed = Światy ({ $count})

worlds-launch = Odtwórz

worlds-launch-title = Uruchamia grę prosto w { $name}

worlds-backup = Kopia zapasowa

worlds-backup-title = Zipy { $name } w folderze kopii zapasowych

worlds-backup-done = Wykonano kopię zapasową { $name } → { $path}

worlds-loading = Ładowanie światów…

worlds-empty = Brak światów — stwórz je w grze i pojawia się tutaj.

worlds-backups = Kopie zapasowe ({ $count})

worlds-backups-empty = Brak kopii zapasowych — użyj kopii zapasowej do zip świata.

worlds-open-backups = Otwórz folder kopii zapasowych

worlds-open-backups-title = Otwiera folder kopii zapasowych instancji

worlds-restore-title = Przywraca świat wewnątrz { $name } z powrotem do folderu zapisu

worlds-restore-confirm-title = Przywrócić tę kopię zapasową?

worlds-restore-confirm = Przywracanie świata wewnątrz { $name } zastępuje bieżący folder świata o tej samej nazwie. Gra nie powinna być uruchomiona.

worlds-restore-done = Przywrócono świat z { $name}.

edit-resourcepacks = Pakiety zasobów

edit-resourcepacks-title = Pakiety zasobów

edit-resourcepacks-desc = Pakiet archiwów w minecraft/resourcepacks, najpierw najnowszych.

edit-shaderpacks = Pakiety cieni

edit-shaderpacks-title = Pakiety cieni

edit-shaderpacks-desc = Archiwum cieniowania w pakietach minecraft/shaderpacks, najpierw najnowszych.

packs-installed = Zainstalowano ({ $count})

packs-loading = Ładowanie pakietów…

packs-empty = Brak pakietów — pobierz jeden z Modrinth lub zaimportuj .zip.

packs-browse-packs = Przeglądaj zestawy zasobów w Modrinth

packs-browse-shaders = Przeglądaj paczki cieniowania na Modrinth

packs-browse-title = Wyszukuje Modrinth dla pakietów kompatybilnych z tą kompilacją

packs-add = Importuj .zip…

packs-add-title = Wybierz archiwum paczek do zaimportowania

packs-open-packs = Otwórz folder pakietów zasobów

packs-open-packs-title = Otwiera folder zasobów

packs-open-shaders = Otwórz folder paczek Cieniera

packs-open-shaders-title = Otwiera folder shaderpack

packs-download = Pobierz

packs-download-title = Pobiera wybraną paczkę do folderu paczki

packs-downloaded = Pobrano { $name}.

packs-delete-confirm-title = Usunąć ten pakiet?

packs-delete-confirm = Usuwa { $name } z folderu paczek na dobre.

packs-fonts-confirm-title = Pakiet zasobów zawiera czcionki

packs-fonts-confirm =
    { $name } zawiera { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 i nowsze mogą wykonywać kod ze złośliwej czcionki .ttf w paczce zasobów (Minecraft2Shell). Importować tylko paczki które ufasz.

packs-fonts-confirm-action = Import mimo to

packs-fonts-cancelled = Import anulowany: { $name } zawiera czcionki i nie został skopiowany.

screenshots-copy-image = Kopiuj obraz

screenshots-copy-path = Kopiuj ścieżkę

screenshots-copied-image = Obraz skopiowany do schowka.

screenshots-copied-path = Ścieżka skopiowana do schowka.

screenshots-open-folder = Otwórz folder

screenshots-copy-image-error = Zrzut ekranu nie został jeszcze załadowany.

screenshots-preview-unavailable = Podgląd niedostępny

logs-copy-log = Kopiuj dziennik

logs-copied-log = Dziennik skopiowany do schowka.

logs-empty-content = (pusty plik dziennika)

logs-select-hint = Wybierz dziennik lub raport awarii, aby wyświetlić jego zawartość.

screenshots-delete-confirm-title = Usunąć ten zrzut ekranu?

screenshots-delete-confirm = Usuwa { $name } z folderu zrzutów ekranu na dobre.

screenshots-deleted = Zrzut ekranu usunięty.

edit-screenshots-title = Zrzuty ekranu

edit-screenshots-desc = Każdy PNG w minecraft/screenshots, najpierw najnowsze.

edit-screenshots-loading = Ładowanie zrzutów ekranu…

edit-screenshots-empty = Brak zrzutów ekranu — naciśnij F2 w grze, aby je przechwycić.

edit-open-screenshots = Otwórz folder zrzutów ekranu

edit-open-screenshots-title = Otwiera folder zrzutów ekranu

edit-logs-title = Logi

edit-logs-desc = Loguj pliki w minecraft/logach, najpierw najnowszych. Wygląd gier na żywo w szufladzie konsoli.

edit-logs-loading = Wczytywanie logów…

edit-logs-empty = Brak plików dziennika — wpisy pojawiają się po pierwszym uruchomieniu.

edit-open-log-title = Otwiera ten plik dziennika

edit-open-console = Otwórz konsolę

edit-open-logs = Otwórz folder dzienników

edit-open-logs-title = Otwiera folder dzienników

edit-open-crash-reports = Raporty awarii

edit-open-crash-reports-title = Otwiera folder raportów awarii

edit-settings-title = Ustawienia instancji

edit-settings-desc = Układ na dysku tego wystąpienia.

edit-name = Nazwa instancji

edit-name-desc = Wyświetlana nazwa w siatki i panelu kontekstowym; identyfikator folderu pozostaje wprowadzony.

edit-game-folder = Katalog gry: { $path}

edit-mods-folder = Folder modyfikacji: { $path}

edit-icon-title = Ikona instancji

edit-icon-desc = Wybierz wbudowaną ikonę launchera, Twemoji lub niestandardowy obraz.

edit-change-icon = Zmień ikonę…

edit-export-title = Eksportuj

edit-export-desc = .zip zachowuje każdy plik słownika. A . wpack jest pakietem 7z modów, konfiguracji, pakietów zasobów i cieniowania — dzienniki, raporty o awariach i tereny są pomijane.

edit-export-zip = Eksportuj .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Ostrzeżenie (Zaawansowani użytkownicy)

edit-cleanroom-body = CleanroomMC działa 1.12.2 na nowoczesnej Java (21+). NIE używać, chyba że rozumiesz jak to działa — jest on podatny na awarie i tylko ograniczony podzbiór modów Forge je obsługuje.

edit-future = Zmiana nazwy, przełączanie ładowarki i java na instancję zastępuje ziemię w późniejszym etapie; użyj panelu kontekstowego dla grup i kopii.

edit-assist-missing =
    { $mods } { $count ->
        [one] to
       *[other] to
    } jeszcze nie zainstalowane — zalecane dla Twojego profilu dostępności. Wymagane zależności (np. Fabric API) zainstalują automatycznie.

edit-assist-install = Zainstaluj Zalecane Modyfikacje Dostępności

edit-assist-installing = Instalowanie…

edit-assist-installed = Mody ułatwień dostępu zainstalowane.

## New instance wizard

wizard-type-releases = Wydania

wizard-type-snapshots = Zrzuty stanu

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Eksperymenty

wizard-loader-none = Brak

wizard-choose-icon = Wybierz ikonę instancji

wizard-change = Zmiana

wizard-icon = Ikona

wizard-instance-name-version = Nazwa instancji ({ $version})

wizard-instance-name = Nazwa instancji

wizard-group = Grupa

wizard-no-group = Brak grupy

wizard-loading-versions = Ładowanie listy wersji…

wizard-retry = Ponów próbę

wizard-type-release = Wydanie

wizard-type-snapshot = Snapshot

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Eksperyment

wizard-version = Wersja

wizard-released = Wydano

wizard-type = Typ

wizard-latest = najnowsze

wizard-no-versions = Żadna wersja nie pasuje do tego filtra.

wizard-search = Szukaj wersji…

wizard-shown = { $count } pokazane

wizard-types = Typy

wizard-mod-loader = Mod loader

wizard-unsupported = Ten ładunek modyfikacji nie jest jeszcze obsługiwany.

wizard-no-loader = Nie wybrano ładowania modyfikacji.

wizard-horizon-note = Natywny silnik Ruste: uruchamia światy vanilla bez Javy przy użyciu zweryfikowanego sklepu aktywów. Ustaw ścieżkę binarną Horyzontu w Ustawieniach > Horyzont Silnik przed pierwszym uruchomieniem.

wizard-cleanroom-title = Ostrzeżenie (Zaawansowani użytkownicy)

wizard-cleanroom-body = CleanroomMC działa 1.12.2 na nowoczesnej Java (21+). NIE używać, chyba że rozumiesz jak to działa — jest on podatny na awarie i tylko ograniczony podzbiór modów Forge je obsługuje.

wizard-cleanroom-version = Cleanroom uruchamia tylko Minecraft 1.12.2 — wybierz tę wersję, aby kontynuować.

wizard-legacy-warning = Starsza tkanina jest skierowana do Minecraft { $version } i starszy; nowsze wersje powinny używać zwykłej tkaniny.

wizard-legacy-recommended = Minecraft { $version } poprzedza nowoczesną tkaninę — starsza tkanina to dla niej zalecany ładunek.

wizard-blind-notice = Powiadomienie o trybie niewidomym: Wbudowany Narrator Vanilla Minecraft nie posiada 3D światowej nawigacji i kontroli bloków. Zdecydowanie zalecamy wybór tkaniny lub czworoboku z dostępem do Minecraft.

wizard-a11y-mods = Mody ułatwień dostępu

wizard-a11y-installed = Zainstalowane bezpośrednio po utworzeniu instancji.

wizard-a11y-qfapi = Zależności rozwiązywane za pomocą QFAPI.

wizard-loader-version = Wersja ładowania

wizard-loading-builds = Ładowanie kompilacji…

wizard-build-placeholder = wersja (pusta = najnowsza stabilna)

wizard-build-unavailable = Zbuduj listę niedostępną — wpisz wersję.

wizard-latest-stable = Najnowsza stabilna

wizard-unstable = (niestabilne)

wizard-help = Pomoc

wizard-help-title = Otwiera projekt README

wizard-selected = Wybrana Minecraft { $version}

wizard-pick = Wybierz wersję, aby kontynuować

wizard-create-title = Utwórz instancję

wizard-creating = Tworzenie…

wizard-warning-icon = Instancja utworzona, ale nie można zastosować ikony: { $error}

wizard-warning-group = Instancja utworzona, ale grupa nie może być ustawiona: { $error}

wizard-warning-group-append = Nie można ustawić grupy: { $error}

wizard-warning-mod = Instancja utworzona, ale { $mod } nie może być zainstalowana: { $error}

wizard-warning-mod-append = { $mod } nie można zainstalować: { $error}

wizard-platforms-aria = Źródła instancji

wizard-custom = Własny

wizard-import = Importuj

wizard-import-title = Importuj archiwum instancji

wizard-import-filter = Archiwum instancji

wizard-import-note = Sprawdź Prism/MultiMC lub CurseForge .zip, lub .mrpack / .twpack, a następnie wybierz nazwę instancji i grupę.

wizard-import-url = Archiwizuj ścieżkę lub URL

wizard-import-inspect = Zbadaj

wizard-import-inspecting = Sprawdzanie…

wizard-import-browse = Przeglądaj…

wizard-import-source-required = Wybierz najpierw archiwum lub wklej adres URL.

wizard-import-preview-hint = Przeglądaj archiwum, aby wyświetlić jego format, wersję Minecraft i ładowanie modów.

wizard-import-format-prism = Pryzm/MultiMC

wizard-import-format-curseforge = Kuźnia CurseForge

wizard-import-format-modrinth = Modrint

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Szkło bezpieczne hartowane

wizard-import-loader-quilt = Kwiat

wizard-import-loader-forge = Kuźnia

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = starsza tkanina

wizard-import-loader-cleanroom = Czysty pokój

wizard-import-loader-horizon = Horyzontalne

wizard-import-entries = { $count } plików

wizard-import-overrides = { $count } nadpisanych

wizard-import-missing-title = Modyfikacje, które wymagają ręcznego pobrania

wizard-import-missing-hint = Klucz API CurseForge nie jest skonfigurowany lub autor blokuje pobierania. Otwórz każdy projekt w przeglądarce i umieść jscowione jary w folderze modów instancji.

wizard-import-open-mod = Otwórz projekt { $id}

wizard-import-required = wymagane

wizard-import-success = Zaimportowano “{ $name}”.

wizard-import-missing-status = Mody { $count } nadal wymagają ręcznego pobrania.

wizard-import-finish = Zakończ

wizard-import-install = Importuj instancję

wizard-import-installing = Importowanie…

wizard-coming-soon = Już wkrótce

wizard-soon = Wkrótce

wizard-refresh = Odśwież

wizard-refresh-versions-title = Odśwież listę wersji Minecraft

wizard-refresh-loaders-title = Odśwież wersje ładowania modyfikacji

wizard-loader-none-label = Brak

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horyzont (ustaj)

wizard-unsupported-short = nieobsługiwane

assist-minecraft-access-hint = Rdzeń: czytnik ekranu i nawigacja przestrzenna 3D

assist-sound-physics-hint = Opcjonalne: przestrzenne akustyczne i kierunkowe echo

assist-echosight-hint = Radar kierunkowy dźwięku i napisy priorytetowe

assist-subtitles-hint = Wewnątrzświatowe kierunkowe znaczniki napisów

assist-visible-sound-hint = Światowy dźwięk bloku/obiektu

assist-soundsight-hint = Wywołanie zagrożenia wizualnego i ulepszone napisy

## Modrinth browser

modrinth-title = Przeglądaj i pobieraj Modyfikacje

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Kategorie

modrinth-sort = Sortuj

modrinth-sort-relevance = Znaczenie

modrinth-sort-downloads = Najczęściej pobierane

modrinth-sort-updated = Ostatnio zaktualizowane

modrinth-sort-newest = Najnowsze

modrinth-search = Szukaj modów Modrinth…

browser-search-modrinth-mod = Szukaj modów Modrinth…

browser-search-modrinth-resourcepack = Szukaj paczek zasobów Modrinth…

browser-search-modrinth-shader = Szukaj shaderów Modrinth…

browser-search-curseforge-mod = Przeszukaj modyfikacje CurseForge…

browser-search-curseforge-resourcepack = Szukaj pakietów zasobów CurseForge…

browser-search-curseforge-shader = Wyszukaj cienie CurseForge…

modrinth-searching = Wyszukiwanie Modrinth…

modrinth-type-to-search = Wpisz aby wyszukać.

modrinth-no-results = Brak modów dla MC { $version }{ $loader } pasujących do "{ $query}".

modrinth-installed = zainstalowane

modrinth-queued = w kolejce

modrinth-by = przez { $author } · { $downloads } pobrań

modrinth-by-author = przez { $author}

modrinth-download-count = { $downloads } pobrania

modrinth-unknown-author = nieznany

modrinth-select = Wybierz modyfikację, aby ją sprawdzić.

modrinth-version = Wersja

modrinth-loading-versions = Ładowanie wersji…

modrinth-latest = Najnowsze ({ $version})

modrinth-latest-compatible = Najnowsze kompatybilne

modrinth-no-mods = Nie wybrano modyfikacji

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } wybrane

modrinth-clear = Wyczyść

modrinth-review = Przejrzyj i potwierdź…

modrinth-review-title = Etapy każdej kolejki modyfikacji plus jej wymagane zależności dla potwierdzenia

modrinth-filters = Filtry

modrinth-selected-version = Wybrana wersja

modrinth-select-for-download = Wybierz do pobrania

modrinth-remove-from-queue = Usuń z kolejki

curseforge-key-required = Wyszukiwanie CurseForge wymaga Twojego osobistego klucza API.

curseforge-key-hint = Dodaj go w Ustawieniach → Klucze API lub zainstaluj modyfikacje ręcznie: pobierz .jar w swojej przeglądarce, a następnie użyj Dodaj w zakładce Mody.

curseforge-install = Zainstaluj

curseforge-installed = Zainstalowano { $name}.

curseforge-imported = Zaimportowano { $name } do folderu modów.

curseforge-blocked = Zablokowane pobieranie

curseforge-fallback-title = Wymagane ręczne pobieranie

curseforge-fallback-desc = { $name } jest zablokowany do dystrybucji bezpośredniej, więc launcher nie może go pobrać. Otwórz go w przeglądarce, aby pobrać, a następnie zaimportuj pobrany .jar.

curseforge-open-browser = Otwórz w przeglądarce

curseforge-import-jar = Importuj pobrane .jar…

modrinth-category-optimization = Optymalizacja

modrinth-category-utility = Użyteczność

modrinth-category-library = Biblioteka

modrinth-category-worldgen = Generacja świata

modrinth-category-accessibility = Dostępność

modrinth-category-technology = Technologia

modrinth-category-adventure = Przygoda

modrinth-category-decoration = Dekoracja

modrinth-category-mobs = Moby

modrinth-category-equipment = Sprzęt

modrinth-category-food = Żywność

modrinth-category-storage = Pamięć

modrinth-category-transportation = Transport

modrinth-category-game-mechanics = Mechaniki gry

## Mod download review

review-title = Potwierdź pobranie

review-desc = Zamierzasz pobrać następujące modyfikacje — pobrane zostaną tylko wiersze z zaznaczeniem.

review-resolving = Rozwiązywanie modyfikacji i ich zależności…

review-mod = Mod

review-version = Wersja

review-file = Plik

review-source = Źródło

review-size = Rozmiar

review-required-by = wymagane przez { $mods}

review-already-installed = już zainstalowany

review-selection = Twój wybór

review-advisory = Pominięto: { $note}

review-empty = Kolejka jest pusta.

review-downloading =
    Pobieranie { $count } { $count ->
        [one] plik
       *[other] pliki
    }…

review-will-download = { $selected } z { $total } wierszy zostaną pobrane

review-back = Powrót

review-confirm = Potwierdź i Pobierz

review-confirm-button = Pobieranie…

review-confirm-title = Pobiera każdy sprawdzony plik (SHA-1 zweryfikowany) do folderu modów tego instancji

review-downloaded =
    Pobrano { $count } { $count ->
        [one] plik moda
       *[other] pliki moda
    }.

review-download-failed = Pobieranie nie powiodło się: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Czytanie pakietu…

install-instance-name = Nazwa instancji

install-busy = Instalowanie…

install-confirm = Install Modpack

install-title-attr = Etapy pobierania i nadpisywania paczki w nowej instancji

install-files = { $count } plików

install-downloaded-title = { $downloads } pobrany, { $overrides } nadpisane

install-vanilla = Vanilla

install-latest-stable = (najnowsza stabilna)

twpack-title = Import .twpack

twpack-reading = Czytanie pakietu…

twpack-desc = Pakiet modów, konfiguracji, pakietów zasobów i paczek shader — nigdy nie loguje, raportów awarii lub natis. Każda ścieżka archiwum jest zatwierdzona przed wydobyciem.

twpack-import-busy = Importowanie…

twpack-import = Import .twpack

twpack-import-title = Sprawdza poprawność każdej ścieżki archiwum, a następnie wyciąga do nowej instancji

twpack-entries = { $count } wpisów

## Icon picker

icons-title = Ikona instancji

icons-close = Zamknij

icons-close-aria = Zamknij wybór ikon

icons-sources-aria = Źródła ikon

icons-tab-prism = Pryzm/Freesm

icons-tab-legacy = Klasyczny (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Niestandardowy obraz…

icons-choose-aria = Wybierz ikonę instancji

icons-custom-desc = Wybierz PNG, JPG, SVG, WEBP lub ICO z dysku. Plik jest kopiowany do katalogu instancji, więc instancja pozostaje samodzielna.

icons-copying = Kopiowanie…

icons-choose-file = Wybierz plik…

## Accent picker

accent-builtin = wbudowany

accent-preset-title = { $name } akcent

accent-preset-aria = { $name } kolor akcentu

accent-custom = Niestandardowy kolor akcentu

accent-hex = Akcentowa wartość hex

accent-invalid = niepoprawny szesnastkowy

accent-live = podgląd na żywo

## 3D skin viewer

skin-3d-unavailable = Podgląd 3D niedostępny

skin-outer-toggle = Przełącz zewnętrzną warstwę kapelusz/kurtki

skin-outer = Warstwa zewnętrzna: { $state}

## Servers

servers-title = Serwery i P2P

servers-new = Nowy serwer

servers-scanning = Skanowanie serwerów…

servers-empty-title = Brak serwerów lokalnych

servers-empty-body = Stwórz jedną z kreatora - Vanilla, Paper, Purpur, Tkanina lub Rust-native PumpkinMC.

server-state-running = Uruchamianie

server-state-starting = Rozpoczęcie

server-state-stopping = Zatrzymanie

server-state-stopped = Zatrzymano

server-connect = Minekube Connect

server-tunnel-active = Tunel aktywny

server-waiting-endpoint = Oczekiwanie na punkt końcowy…

server-offline = Offline

server-copy-share = Kopiuj link udostępniania

server-start-tunnel = Zacznij aktywować tunel

server-reinstall-connect = Zainstaluj wtyczkę Connect

server-offline-notice = Powiadomienie o serwerze offline: W trybie online-mode=false, każdy może połączyć się za pomocą dowolnej nazwy użytkownika lub spoczynku administratora UUUID.

server-install-authme = Zainstaluj AuthMeReload (Zalecane dla serwerów offline)

server-graceful-stop = Wspaniały przystanek

server-start = Rozpocznij

server-restart = Uruchom ponownie

server-open-folder = Otwórz folder

server-edit-properties = Edytuj właściwości

server-delete = Usuń

server-no-output = Brak wyjścia — uruchom serwer.

server-console-running = polecenie konsoli…

server-console-stopped = najpierw uruchom serwer

server-props-aria = Edytuj właściwości serwera

server-props-title = server.properties — { $id}

server-props-saved = Zapisane właściwości — zrestartuj serwer aby zastosować.

server-action-failed = Akcja serwera nie powiodła się

server-save-failed = Zapisanie nie powiodło się

server-authme-installed = AutthMeReload zainstalowany w wtyczkach/.

server-connect-installed = Wtyczka Minekube Connect zainstalowana w wtyczkach/.

server-share-copied = Udostępnij adres skopiowany — wyślij go do znajomych!

server-share-copy-failed = Kopiowanie nie powiodło się — wybierz adres ręcznie.

server-delete-title = Usunąć serwer?

server-delete-message = To usuwa katalog serwera i każdy plik wewnątrz niego.

server-created = Serwer { $name } utworzony.

server-orphaned-badge = Uosierocone (Rozbijanie)

server-kill-orphaned = Zabij osierocony proces

server-connect-status-disabled = Wyłączone

server-connect-instructions = Znajomi dołączają przez Internet poprzez adres udostępniania podczas działania serwera — bez przekierowywania portu. Adres wygląda jak twojwaname.connect.minekube.net.

server-connect-enable = Włącz połączenie

server-connect-disable = Wyłącz połączenie

server-connect-install = Zainstaluj plugin

server-connect-remove = Usuń połączenie

server-connect-enabled-toast = Minekube Connect włączony — wtyczka instaluje się przy następnym uruchomieniu serwera.

server-connect-disabled-toast = Minekube Connect wyłączone.

server-connect-removed = Wtyczka Minekube Connect usunięta.
# server control panel

servers-manage = Zarządzaj

server-tab-console = Konsola

server-tab-files = Pliki

server-tab-properties = Właściwości

server-tab-startup = Startup

server-tab-backups = Kopie zapasowe

server-tab-network = Sieć

server-metric-cpu = Procesor

server-metric-memory = Pamięć

server-metric-disk = Dysk

server-metric-uptime = Czas pracy

server-metric-state = Stan

server-metric-disk-hint = Całkowity rozmiar folderu serwera.

server-address-label = Adres serwera

server-address-copied = Adres serwera skopiowany.

server-copy-address = Kopiuj adres serwera

server-props-native-hint = Serwery natywne przechowują swój port w Pumpkin.toml — tutaj stosuje się tylko port serwera.

server-startup-preview = Polecenie startowe

server-startup-memory-min = Min. pamięć (MiB)

server-startup-memory-max = Maksymalna pamięć (MiB)

server-startup-port = Port

server-startup-jvm-flags = Własne flagi JVM

server-startup-jvm-hint = Oddzielone spacją; wstawione przed flagami pamięci.

server-startup-java = Czas pracy Java

server-startup-java-hint = Puste wybiera najlepszy auto-wykryty czas pracy dla wersji serwera.

server-startup-eula = Automatyczne akceptowanie EULA

server-startup-eula-hint = Zapisuje eula=true na początku; wyłącza akceptację oczekującą do czasu edycji eula.txt.

server-startup-running-block = Zatrzymaj serwer przed edycją jego uruchomienia.

server-startup-saved = Uruchamianie zapisano — zastosowane przy następnym uruchomieniu.

server-files-name = Nazwisko

server-files-size = Rozmiar

server-files-modified = Zmodyfikowane

server-files-new-folder = Nowy folder

server-files-folder-name = Nazwa folderu

server-files-folder-created = Folder utworzony.

server-files-upload = Prześlij pliki

server-files-uploaded = { $count } plików przesłanych.

server-files-archive = Archiwum zaznaczone

server-files-archived = Zarchiwizowano do { $name}

server-files-delete-selected = Usuń zaznaczone

server-files-delete-confirm = Usunąć { $count } wybrane wpisy?

server-files-deleted = Usunięto element(y) { $count}.

server-files-not-editable = Tylko konfiguracje tekstowe mogą być edytowane tutaj — użyj Otwórz Folder dla innych plików.

server-files-empty = Ten folder jest pusty.

server-files-editor-title = Edytor tekstu

server-files-unsaved = Niezapisane zmiany

server-files-discard = Odrzuć

server-files-saved = Plik zapisany.

server-backups-desc = Backups zip świat i konfiguracje tożsamości do folderu kopii zapasowych serwera.

server-backups-create = Utwórz kopię zapasową

server-backups-created = Utworzono

server-backups-created-toast = Kopia zapasowa utworzona.

server-backups-empty = Brak kopii zapasowych.

server-backups-restore = Przywrócić kopię zapasową?

server-backups-restore-confirm = Przywrócić { $name } przez bieżące pliki serwera?

server-backups-restored = Kopia zapasowa przywrócona — zrestartuj serwer, aby zastosować.

server-backups-delete-confirm = Usunąć { $name}?

server-network-connect-desc = Minekube Connect daje temu serwerowi publicznie udostępniony adres. Włącz go w kreatorze tworzenia.

## New server wizard

newserver-title = Nowy serwer

newserver-aria = Nowy serwer

newserver-step1 = Wybierz oprogramowanie serwera.

newserver-checking = Sprawdzanie dostępnych wersji…

newserver-cpu = Cel CPU hosta: { $target } — natywne kompilacje są do niego dopasowane ({ $label}).

newserver-step2 = Wybierz wersję dla { $software}.

newserver-fetching = Pobieranie wersji…

newserver-step3 = Nazwa, port i pamięć.

newserver-name = Nazwa serwera

newserver-name-placeholder = Mój serwer

newserver-port = Port

newserver-memory = Pamięć: { $min }-{ $max } MiB

newserver-max-below-min = Maksymalna pamięć jest poniżej min — flaga jest pominięta.

newserver-step4 = Kto może połączyć się z serwerem?

newserver-local = Tylko lokalne

newserver-local-desc = LAN i localhost – brak tunelu.

newserver-connect = Włącz Tunel Minekube Connect

newserver-connect-desc = Znajomi dołączają do Internetu bez przekierowywania portów (connect.minekube.com).

newserver-offline = Tryb offline (tryb online-mode=false)

newserver-offline-desc = Pozwala na krakowanie / innych klientów. TwilightMC rekomenduje AuthMeReload dla tych serwerów.

newserver-offline-warning = Powiadomienie o serwerze offline: Z trybem online-=false, każdy może połączyć się za pomocą dowolnej nazwy użytkownika lub spoof administratora UUUID. Następnie możesz kliknąć 1 przycisk zainstalować AuthMeReload z karty serwera.

newserver-create = Utwórz serwer

newserver-creating = Tworzenie…

newserver-next-networking = Następne: Sieć

newserver-next = Następny

newserver-back = Powrót

software-paper-note = Serwer Bukkit o wysokiej wydajności

software-purpur-note = Widł papierowy, maksymalna konfigurowalność

software-vanilla-note = Oficjalny serwer Mojang

software-fabric-note = Ładowarka modów lekkich

software-pumpkin-note = Serwer natywny wielowątkowy

software-velocity-note = Nowoczesne proxy (bez świata)

software-forge-note = Mod loader - auto-installer

software-neoforge-note = Ładowarka modyfikacji, auto-instalator

software-steel-note = Serwer natywny, automatyczne pobieranie

## BareBones gate

barebones-title = Szablon BareBones wymagany

barebones-aria = Szablon BareBones wymagany

barebones-message = CleanroomMC wymaga modów szablonu BareBones (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) do bezpiecznego uruchomienia 1.12.2.

barebones-install = Zainstaluj podstawowe modyfikacje z Modrinth — klucz nie jest wymagany

barebones-install-note = Fugue, MixinBooter, ConfigAnytime dla 1.12.2 (forge)

barebones-import = Importuj pobrane .zip…

barebones-import-note = CurseForge pack zip (manifest.json + nadpisywanie/)

barebones-open = Otwórz szablon BareBones na CurseForge

barebones-open-note = Pobierz tam zip, a następnie zaimportuj go powyżej

barebones-scalar = Scalar Legacy jest tylko CurseForge: 1 kliknięcie instaluje pokrywę pozostałych trzech i brama przechodzi bez niego.

barebones-close = Zamknij

barebones-launch = Uruchomienie 1.12.2

barebones-installed =
    Zainstalowano { $count } { $count ->
        [one] mod rdzeniowy
       *[other] modyfikacje główne
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy to CurseForge-only i został pominięty — brama jest zadowolona bez niej. Zaimportuj cały zip BareBones jeśli chcesz.

barebones-imported =
    Zaimportowano { $name } { $version }: { $count } { $count ->
        [one] nadpisz plik
       *[other] nadpisz pliki
    }.

barebones-skipped =
    { $count } { $count ->
        [one] wymieniony plik modu był
       *[other] wymienione pliki modów były
    } nie pobrane — dodaj klucz API CurseForge w Ustawieniach > Klucze API, aby je pobrać automatycznie.

barebones-import-filter = Pakiet modów CurseForge

barebones-import-title = Importuj zip z modptem CurseForge

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Upuść tutaj .mrpack lub .twpack

install-modpack-or-paste = lub wklej ścieżkę / adres URL poniżej

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = Instalowanie…

install-modpack-install = Zainstaluj pakiet .mrpack

delete-title = Usuń instancję

delete-body = Usunąć { $name } i wszystkie jego pliki gry?

delete-move-trash = Przenieś do kosza

delete-move-trash-title = Przenosi folder do .twilight-trash obok katalogu głównego instancji

delete-permanently = Usuń na stałe

delete-permanently-title = Usuwa katalog instancji na stałe

prompt-rename-title = Zmień nazwę instancji

prompt-rename-message = Wybierz nową nazwę wyświetlania dla { $name}.

prompt-rename-placeholder = Nazwa instancji

prompt-rename-confirm = Zmień nazwę

dialog-export-instance = Eksportuj instancję

dialog-export-twpack = Eksportuj instancję jako .twpack

dialog-export-zip = Eksportuj instancję jako .zip

filter-zip-archive = Archiwum ZIP

filter-twilight-pack = Zestaw podświetlenia

filter-images = Obrazy

filter-mods = Modyfikacje

edit-add-mods-title = Dodaj modyfikacje

dev-warning-banner = Nieobsługiwany / Tryb deweloperski: Niepodpisane kompilacje deweloperów, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 i --developer-one-player są nieobsługiwane i mogą uszkodzić światy lub uszkodzić zapisy.

dev-copy-command-unredacted = Skopiuj niezmienione polecenie uruchamiania (zawiera tokeny)

dev-copied-command-unredacted = Niepoprawiona komenda uruchamiania skopiowana — zachowaj prywatność.

dev-unredacted-warning = Ta komenda zawiera tokeny sesji na żywo. Skopiuj ją tylko dla debugowania lokalnego i nigdy nie udostępniaj go.

dev-provenance = Pochodzenie

settings-dev-horizon = Flagi programistów Horyzontu

settings-dev-horizon-desc = Te flagi mają wpływ tylko na Horyzont (natywny Rust) i są wstrzykiwane tylko wtedy, gdy włączony jest tryb programisty.

settings-dev-horizon-offline = Ustaw HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / niepodpisany)

settings-dev-horizon-single-player = Przekaż --developer-jednoosobowy

settings-dev-horizon-allow-unsigned = Zezwalaj na niepodpisane lub lokalne pliki binarne typu build-from source

settings-dev-rss = Uruchamianie procesu RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Ostatnia faza uruchamiania

settings-dev-phase-preflight = Odśwież

settings-dev-phase-assets = Aktywa

settings-dev-phase-natives = Mieszkańcy

settings-dev-phase-spawn = Zespawnuj

settings-dev-phase-total = Łącznie

settings-dev-ms = { $value } ms

settings-dev-no-launch = Nie mierzono jeszcze startu.

settings-dev-history = Historia uruchomienia dewelopera

settings-dev-history-desc = Rejestr ograniczonego pochodzenia dla uruchamiania w trybie deweloperskim.

settings-dev-history-clear = Wyczyść historię

settings-dev-history-clear-confirm = Wyczyścić wszystkie nagrane uruchamiania programistów?

settings-dev-history-cleared = Historia uruchomienia dewelopera wyczyszczona.

settings-dev-history-empty = Brak zapisanych uruchomień programisty.

settings-dev-history-flags = Flagi

settings-dev-config-redacted = Wrażliwe klucze i tokeny są zmieniane automatycznie.

dev-mode-tap-hint = Dotknij { $remaining } więcej razy, aby odblokować tryb programisty.

dev-mode-disabled = Tryb deweloperski wyłączony.

dev-mode-active = Tryb deweloperski

dev-mode-badge = Programista

settings-dev-master = Włącz tryb programisty aplikacji

settings-dev-master-desc = Główny przełącznik dla diagnostyki, flagi debugowania i wyróżnienia programisty. Wyłączenie go ukrywa natychmiast każde narzędzie programisty.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Obszar roboczy v{ $version}

about-host = Host { $os } / { $arch}

about-updates-title = Aktualizacje

about-updates-desc = Aktualizacje są zawsze twoim wyborem: TwilightMC nigdy nie sprawdza serwera w tle lub instaluje cokolwiek bez kliknięcia.

about-updates-deferred = Na mapie drogowej pre-Beta znajduje się przycisk "Sprawdź dostępność aktualizacji". Do tego czasu użyj strony wydań aby przejrzeć tagi i sumy kontrolne.

about-update-channel = Aktualizuj kanał

about-update-check = Sprawdź aktualizacje

about-update-checking = Checking GitHub Releases…

about-update-current = Aktualna wersja: { $version}

about-update-latest = Najnowsze na { $channel }: { $tag}

about-update-newer = Nowsze wydanie jest dostępne.

about-update-current-ok = Jesteś na bieżąco na tym kanale.

about-update-open = Otwórz stronę wydania

about-update-notes = Informacje o wydaniu

about-update-error = Sprawdzanie aktualizacji nie powiodło się: { $error}

about-update-checksums = Zweryfikuj checksums.sha256 przed uruchomieniem pobranej wersji.

about-channels-title = Przegląd kanału

about-channel-stable = Stabilność

about-channel-stable-desc = W pełni obsługiwane wersje; błąd naprawia ziemię tylko na najnowszym stabilnym małoletnim.

about-channel-star = Gwiazda (Beta)

about-channel-star-desc = Funkcjonalnie zamrażaj z gałęzi beta; tylko poprawki błędów i poluj ziemię.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Szybko poruszające się budynki podglądu; formaty i flagi mogą zmieniać się między wersjami.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Kąt budowlany z głównego, wymieniany na każdym pchnięciu; nigdy nie patchowano.

about-ecosystem-title = Ekosystemy i wsparcie

about-link-issues = Zgłoś błąd

about-link-crowdin = Tłumaczenia Crowdin

about-link-cas = twitwilight-cas na krates.io

about-link-discord = Społeczność Discorda

about-support-title = Dobrowolne wsparcie

about-support-desc = TwilightMC jest darmowe, wolne od reklam i bez telemetrów: kosmetyki nigdy nie są sprzedawane. Składki Ko-fi są dobrowolne i idą w stronę przyszłych kosztów podpisywania kodów.

about-security-title = Bezpieczeństwo i licencjonowanie

about-security-desc = Pliki binarne są niepodpisane. Zweryfikuj pobrane z checksums.sha256 i odtwarzaj je z publicznych działań GitHub przed uruchomieniem.

about-license-desc = Licencjonowanie wielopoziomowe: Kraty użyteczności publicznej (w tym bliźniacze) to Apache-2.0; Kratki launchera i aplikacji są AGPL-3.0-lub nowsze.

about-credits-desc = Kredyty: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin i Twitter Twemoji (CC-BY 4.0); dzięki cheryy_on_top i mimoji za inspirację dla dostępu ślepego i głuchego.

about-credits-discord = Discord Sabatanka

## Java auto-download

settings-java-autodownload-title = Automatyczne pobieranie Java

settings-java-autodownload-desc = Pobierz zweryfikowane JDK/JRE od oficjalnych dostawców do skonfigurowanego folderu Java Runtimes . Publikowane sumy kontrolne są weryfikowane przed wyciągnięciem.

java-download-major = Wersja Java

java-download-action = Pobierz i zainstaluj

java-download-working = Pobieranie Java { $major}.

java-download-done = Zainstalowano Java { $major }: { $path}

java-download-error = Pobieranie nie powiodło się: { $error}

## Launcher Home

settings-crash-title = Anonimowe raporty o awarii

settings-crash-desc = Domyślnie wyłączone. Nic nie jest zbierane ani wysyłane w tle. Awaria otwiera podgląd poprawionego raportu i decydujesz, czy skopiować go, otworzyć problem, czy wysłać go.

settings-crash-enabled = Włącz podglądy raportu awarii

settings-crash-prompt = Zapytaj przed wysłaniem raportu o awarii

settings-crash-endpoint = Raport końcowy

settings-crash-endpoint-hint = Opcjonalny punkt końcowy HTTPS używany przez przycisk Wyślij.

settings-crash-saved = Zapisano ustawienia raportu awarii.

crash-title = Zgłoszenie awarii (anonimowe)

crash-warning = Przejrzyj każdy wiersz poniżej. Nic nie zostanie wysłane, chyba że klikniesz przycisk Wyślij.

crash-no-endpoint = Nie skonfigurowano punktu końcowego — zamiast tego skopiuj raport lub otwórz problem.

crash-disable = Nie pytaj ponownie

crash-copy = Kopiuj raport

crash-copied = Skopiowano do schowka.

crash-issues = Otwórz tracker problemów

crash-send = Wyślij raport

## Developer debug protocol

crash-sending = Wysyłanie…

crash-sent = Raport wysłany.

crash-error = Wysyłanie nie powiodło się: { $error}

crash-close = Zamknij

header-back-home = Powrót do strony głównej

nav-back-home-title = Powrót do domu

client-oneclient-attribution = Pakiet modów społecznościowych przez Polyfrost • pobrany przez Modrinth

client-oneclient-attribution-polyfrost = Pakiet modów społecznościowych przez Polyfrost • pobrany z poliszronów CDN

client-oneclient-mc-version = Wersja Minecraft

client-oneclient-fetching = Pobieranie wersji OneClient…

client-oneclient-fetching-detail = Czytanie podpisanego katalogu z Modrinth

client-oneclient-refresh = Odśwież katalog OneClient

client-oneclient-empty = Brak dostępnych wersji OneClient.

client-oneclient-install = Zainstaluj i uruchom

client-oneclient-installing = Instalowanie…

client-oneclient-update = Aktualizuj i uruchom

client-oneclient-installed = Zainstalowano { $name}

client-twilightmc-client-title = Pakiet Modelowy Klienta TwilightMC

client-twilightmc-client-desc = Oficjalna optymalizacja vanilla+ & pakiet HUD

client-twilightmc-client-coming-soon = Wkrótce

## Accounts

settings-wallpaper = Tapeta

settings-wallpaper-desc = Pokaż tło za launcherem: wybierz scenę pakietową lub użyj własnego obrazu.

settings-wallpaper-none = Brak tapety

settings-wallpaper-custom = Własny obraz

settings-wallpaper-choose-image = Wybierz obraz

settings-wallpaper-remove = Usuń tapetę

settings-wallpaper-dim = Siła nakładki

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Zupa

settings-wallpaper-preset-ocean = Ocean

settings-wallpaper-preset-forest = Las

settings-emoji-pack = Pakiet emoji

settings-emoji-pack-desc = Grafika używana do emoji w launcherze. Brak glifów z powrotem do Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Domyślna grafika Twittera ·

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Grafika Google · płaski kolor

emoji-pack-fluent-3d = Fluor 3D

emoji-pack-hint-fluent-3d = Grafika Microsoft · błyszcząca 3D

emoji-pack-fluent-color = Kolor cieczy

emoji-pack-hint-fluent-color = Grafika Microsoft · płaski kolor

emoji-pack-fluent-flat = Płaski Płaski

emoji-pack-hint-fluent-flat = Grafika Microsoft · minimalna płaska

emoji-pack-fluent-high-contrast = Płynny wysoki kontrast

emoji-pack-hint-fluent-high-contrast = Grafika Microsoft · pogrubiony kontrast

cas-stats-reflinks = Odnośniki: { $count}

cas-stats-hardlinks = Sprzęt linków: { $count}

cas-stats-junctions = Skrzyżowania: { $count}

cas-stats-symlinks = Dowiązania symboliczne: { $count}

cas-stats-copies = Copies: { $count}

server-tab-overview = Przegląd

server-tab-analytics = Analityka

server-tab-filesystem = System plików

server-tab-snapshots = Zrzuty stanu

server-tab-schedules = Harmonogramy

server-tab-resources = Zasoby

server-tab-settings = Ustawienia

server-tab-activity = Aktywność

server-overview-loader = Ładowarka

server-overview-software = Oprogramowanie

server-overview-version = Wersja

server-overview-java = Czas pracy Java

server-overview-java-auto = Wykryto automatycznie

server-overview-port = Port

server-overview-disk-of = od { $total}

server-overview-recent = Ostatnia aktywność

server-overview-no-activity = Nie zarejestrowano jeszcze aktywności.

server-analytics-desc = Próbki na żywo podczas działania serwera; historia jest przechowywana dla tej sesji.

server-analytics-cpu = Procesor

server-analytics-memory = Pamięć (MiB)

server-analytics-disk = Dysk

server-analytics-uptime = Czas pracy

server-analytics-samples = { $count } próbek

server-analytics-avg = średnia

server-analytics-peak = szczyt

server-analytics-session = sesja

server-analytics-empty-title = Brak próbek

server-analytics-empty = Uruchom serwer, aby zebrać próbki CPU na żywo, pamięci, dysku i uptime

server-snapshots-desc = Lekki `snapshots/` punkt w czasie (wersja, rozmiar, znacznik czasu, różnica); różny od `backups/`.

server-snapshots-create = Utwórz zrzut ekranu

server-snapshots-created-toast = Snapshot utworzony.

server-snapshots-empty = Brak zrzutów.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Przywrócić { $name } przez bieżące pliki serwera?

server-snapshots-restored = Snapshot przywrócony — zrestartuj serwer aby zastosować.

server-snapshots-delete-confirm = Usunąć { $name}?

server-schedules-desc = Powtarzające się zadania uruchamiane podczas uruchamiania serwera.

server-schedules-add = Dodaj harmonogram

server-schedules-empty = Brak harmonogramów.

server-schedules-action = Akcja

server-schedules-command = Wyślij polecenie konsoli

server-schedules-snapshot = Utwórz zrzut ekranu

server-schedules-restart = Uruchom ponownie serwer

server-schedules-command-label = Polecenie konsoli

server-schedules-interval = Co (w sekundach)

server-schedules-interval-hint = Co najmniej 10 sekund.

server-schedules-enabled = Włączone

server-schedules-run-now = Uruchom teraz

server-schedules-executed = Harmonogram wykonany.

server-schedules-created = Harmonogram dodany.

server-schedules-deleted = Harmonogram usunięty.

server-schedules-needs-command = Wprowadź polecenie konsoli, aby wysłać.

server-schedules-never = Nigdy

server-schedules-on = Włączone

server-schedules-off = Wyłączony

server-schedules-toggle = Przełącz ten harmonogram

server-schedules-delete-confirm = Usunąć harmonogram { $action}?

server-schedules-col-action = Akcja

server-schedules-col-interval = Interwał

server-schedules-col-last = Ostatnio uruchomione

server-schedules-col-state = Stan

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Zaplanuje ogień tylko gdy serwer jest uruchomiony.

server-resources-desc = Wizualna konfiguracja serwera i zainstalowane wtyczki/modyfikacje.

server-resources-config = Konfiguracja serwera

server-resources-port = Port

server-resources-max-players = Maksymalna liczba graczy

server-resources-motd = MOTD

server-resources-difficulty = Trudności

server-resources-gamemode = Gra

server-resources-online-mode = Tryb online

server-resources-online-hint = Tryb online odrzuca nieuwierzytelnionych klientów. Wyłączenie tego wymaga AuthMeReloaded.

server-resources-saved = Konfiguracja zapisana — zrestartuj serwer, aby zastosować.

server-resources-content = Wtyczki i modyfikacje

server-resources-content-empty = Brak zainstalowanych plików .jar.

server-resources-content-hint = Przełącz jar aby włączyć lub wyłączyć; zaimportuj prawdziwe jary aby dodać zawartość.

server-resources-import = Importuj .jar

server-resources-imported = { $count } zaimportowano jar(y).

server-resources-enabled = Włączone

server-resources-disabled = Wyłączone

server-resources-folder = Folder

server-settings-identity = Identyfikacja serwera

server-settings-name = Nazwa serwera

server-settings-name-hint = Zmiana nazwy przesuwa folder serwera - najpierw zatrzymaj serwer.

server-settings-rename = Zmień nazwę

server-settings-renamed = Zmieniono nazwę serwera.

server-settings-maintenance = Konserwacja

server-settings-auto-eula = Automatyczne akceptowanie EULA

server-settings-auto-eula-hint = Zapisuje eula=prawda na każdym początku.

server-settings-orphan-none = Brak osieroconego procesu.

server-settings-orphan-clean = Wyczyść sieroce

server-settings-danger = Strefa zagrożenia

server-settings-delete-hint = Usuwa katalog serwera i każdy plik wewnątrz niego.

server-activity-desc = Trwały dziennik audytów akcji launchera dla tego serwera (ostatnie 200 wpisów).

server-activity-empty = Nie zarejestrowano jeszcze aktywności.

server-activity-col-time = Czas

server-activity-col-event = Wydarzenie

server-activity-col-detail = Szczegóły

server-activity-refresh = Odśwież

server-activity-started = Serwer uruchomiony

server-activity-stopped = Serwer zatrzymany

server-activity-killed = Serwer zabity

server-activity-orphan_cleaned = Osieroce oczyszczone

server-activity-command = Polecenie wysłane

server-activity-snapshot_created = Zrzut stanu utworzony

server-activity-snapshot_restored = Zrzut stanu przywrócony

server-activity-file_modified = Plik zmodyfikowany

server-activity-file_uploaded = Plik przesłany

server-activity-schedule_executed = Harmonogram wykonania

server-activity-schedule_failed = Harmonogram nie powiódł się

server-activity-renamed = Zmieniono nazwę serwera

server-activity-eula = Zmieniono ustawienie EULA

about-link-tangled = Lusterko splątane (tylko do odczytu)

about-credits-emoji = Emoji okładki: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) i Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Automatyczne pobieranie Java...

java-download-vendor = Sprzedawca

java-download-image-type = Typ paczki

nav-home = Strona główna

page-home-title = Strona główna

page-home-subtitle = Twoja biblioteka na pierwszy rzut oka

home-eyebrow = TwilightMC Launcher

home-welcome = Witamy ponownie, { $name}

home-welcome-guest = Witaj w TwilightMC

home-resume-hint = Twoja ostatnia sesja: { $name}

home-resume-empty = Wybierz instancję, aby rozpocząć odtwarzanie

home-resume-title = Uruchom ostatnio odtwarzaną instancję

home-resume = Wznów ostatnią odtwarzaną

home-recent = Skocz wstecz

home-open-library = Otwórz bibliotekę

home-play = Odtwórz

home-open = Otwórz

home-open-title = Otwórz folder instancji

home-never-played = Nigdy nie gra

home-playtime-minutes = { $count } min odtwarzanych

home-playtime-hours = { $count } godzina odtworzona

home-no-recent = Brak ostatnio odtwarzanych instancji. Dodaj jedną z bibliotek, aby rozpocząć.

home-discover = Odkryj na Modrinth

home-discover-desc = Popularne projekty społeczności, pobrane na żądanie. Brak reklam, bez sponsorów.

home-filter-mods = Modyfikacje

home-filter-modpacks = Paczki modów

home-discover-loading = Wczytywanie projektów…

home-discover-offline = Offline — Modrinth nie mógł zostać osiągnięty.

home-discover-empty = W tej chwili nic się nie zmienia.

home-retry = Ponów próbę

home-install = Zainstaluj

home-installed = Zainstalowano { $name}

home-need-instance = Najpierw utwórz instancję, a następnie zainstaluj modyfikacje z Domu.

home-view-project = Widok

home-system = Zrzut systemu

home-servers-card = Serwery i P2P

home-servers-card-desc = Zarządzaj serwerami i połączeniami peerów

home-cas-card = Zapisano przestrzeń CAS

home-cas-card-desc = { $size } w sklepie z linkami udostępnionymi

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Tylko w trybie dewelopera. Te punkty końcowe wystawiają lokalny stan launchera. Powiąż je z localhost i wymagają klucza API przed wystawieniem ich wszędzie.

settings-dev-debug-http-plain-warning = Zwykły HTTP: ruch nie jest szyfrowany.

settings-dev-debug-no-auth-warning = Nie ustawiono klucza API: każdy lokalny dzwoniący jest zaufany.

settings-dev-debug-http-enabled = Włącz punkt końcowy debugowania HTTP

settings-dev-debug-protocol-port = Port

settings-dev-debug-http-tls = Użyj TLS

settings-dev-debug-http-bind = Domyślnie powiązanie z 127.0.0.1.

settings-dev-debug-mcp-enabled = Włącz punkt końcowy MCP

settings-dev-debug-mcp-port = Port MCP

settings-dev-debug-mcp-bind = Domyślnie powiązanie z 127.0.0.1.

settings-dev-debug-require-key = Wymagaj klucza API

settings-dev-debug-no-key = Nie wygenerowano klucza

settings-dev-debug-generate-key = Wygeneruj klucz

settings-dev-debug-clear-key = Wyczyść

settings-dev-debug-copy-key = Kopiuj

settings-dev-debug-cert = Certyfikat

settings-dev-debug-cert-pending = jeszcze nie wygenerowano

settings-dev-debug-copy-cert = Kopiuj ścieżkę

settings-dev-debug-scopes = Odczytywanie zakresu

settings-dev-debug-copy-mcp = Kopiuj konfigurację MCP

settings-dev-debug-protocol-refresh = Odśwież

settings-dev-debug-protocol-export = Eksportuj ślad

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Nie wykryto jeszcze żadnych zdarzeń debugowania.

settings-dev-debug-key-generated = Wygenerowano klucz API.

settings-dev-debug-copied = Skopiowano do schowka.

## Packs

packs-delete-title = Usuń { $name}

wizard-modrinth-packs = Modele Modelowe

wizard-modrinth-search = Szukaj paczek modów Modrinth…

wizard-technic-packs = Modele techniczne

wizard-technic-search = Szukaj pakietów modyfikacji Technicznych…

wizard-atlauncher-packs = Modkiety ATLauncher

wizard-atlauncher-search = Szukaj paczek modów ATLauncher…

wizard-atlauncher-loading = Ładowanie paczek modów ATLauncher…

wizard-atlauncher-empty = Żaden modpack ATLauncher nie pasuje do tego wyszukiwania.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Kanał Bestii

wizard-ftb-import-only = Pakiety FTB są tylko importowane. Pobierz pakiet z aplikacją FTB lub z feed-the-beast. om, następnie zaimportuj archiwum tutaj. TwilightMC nie używa klucza FTB API.

wizard-ftb-import-action = Importuj pakiet FTB

wizard-pack-version = Wersja

wizard-pack-install = Zainstaluj

wizard-pack-installing = Instalowanie…

settings-services-pastebin = Usługa pastebin

settings-services-pastebin-desc = Opcjonalny dziennik / wysyłanie i udostępnianie błędów. Typ, bazowy adres URL i token są trwałe; pusty bazowy adres URL używa domyślnej usługi.

settings-pastebin-type = Wklej typ usługi

settings-pastebin-base-url = Podstawowy adres URL

settings-pastebin-token = API token

settings-pastebin-token-placeholder = fakultatywne

settings-services-servers = Serwery serwisowe

settings-metadata-server = Serwer metadanych

settings-metadata-server-desc = Własny bazowy adres URL Meta v1; puste = domyślny łańcuch awaryjny Mojang/Prism/Freesm.

settings-assets-server = Serwer zasobów

settings-fml-libraries-server = Starszy serwer bibliotek FML

settings-fml-libraries-server-desc = Niestandardowy bazowy URL bibliotek Forge/FML (Minecraft 1.5.2 i wcześniej); pusty = domyślny.

settings-user-agent = Agent użytkownika

settings-use-default = Użyj domyślnych

settings-services-api-keys = Klucze API

settings-msa-client-id = Uwierzytelnianie Microsoft (identyfikator klienta MSA)

settings-msa-client-id-desc = Nadpisanie niestandardowe; puste = wbudowane domyślnie.

settings-modrinth-token = Modrinth (Token Modrinth)

settings-modrinth-token-placeholder = opcjonalny osobisty token

settings-modrinth-token-desc = Opcjonalny osobisty token dołączony za pomocą autoryzacji, gdy skonfigurowany; pusty = kluczy. Nigdy nie pokazuj ponownie po zapisaniu.

settings-technic-key = Techniczny (Technic API / Platforma Key)

settings-technic-api-base = Podstawowy URL Technicznego API

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Usługi zapisane.

wizard-curseforge-packs = Paczki modów CurseForge

wizard-curseforge-search = Przeszukaj paczki modów CurseForge…

wizard-curseforge-keyless = CurseForge potrzebuje klucza API i włączonej integracji. Skonfiguruj go w Ustawieniach -> Usługi -> Klucze API -> CurseForge.

wizard-curseforge-manual-fallback = Otwórz w przeglądarce, aby pobrać ręcznie

worlds-browse-curseforge = Przeglądaj światy CurseForge

worlds-curseforge-title = Światy CurseForge

worlds-curseforge-notice = CurseForge wymaga włączenia CurseForge + klucza API. Jeśli świat jest zablokowany do dystrybucji, otwórz go w przeglądarce i importuj ręcznie.

worlds-curseforge-install = Zainstaluj

worlds-curseforge-blocked = Zablokowane do dystrybucji

worlds-curseforge-installed = Świat CurseForge zainstalowany.

settings-pastebin-type-custom = Własny

platform-custom = Własny

platform-import = Importuj

platform-atlauncher = ATLauncher

platform-curseforge = Kuźnia CurseForge

platform-ftb = FTB

platform-modrinth = Modrint

platform-technic = Technika

loader-none = Brak

loader-neoforge = NeoForge

loader-forge = Kuźnia

loader-fabric = Szkło bezpieczne hartowane

loader-quilt = Kwiat

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Czysty pokój

loader-legacy-fabric = starsza tkanina

loader-horizon = Horyzont (ustaj)

browse-search-worlds-curseforge = Przeszukaj światy CurseForge.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Tylko do pobrania

browse-worlds-no-downloadable = Żaden świat do pobrania nie pasuje do tego filtra.

browse-worlds-searching = Wyszukiwanie CurseForge.

browse-worlds-files-loading = Wczytywanie plików świata.

browse-worlds-select = Wybierz świat, aby go sprawdzić.

browse-worlds-files-empty = Brak plików dla tego świata.

browse-worlds-file-version = Plik świata

browse-worlds-download-install = Pobierz i zainstaluj świat

browse-worlds-installing = Instalowanie świata.

browse-worlds-blocked-fallback = Ten świat jest zablokowany do dystrybucji. Otwórz jego stronę CurseForge w przeglądarce, aby pobrać ją ręcznie.

browse-worlds-open-page = Otwórz stronę CurseForge

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Zablokowane do dystrybucji

download-stage-downloading = Pobieranie

download-stage-installing = Instalowanie

download-stage-resolving = Rozwiązywanie

download-stage-extracting = Rozpakowywanie

edit-components-loader-version = Wersja ładująca: { $version}

edit-components-loader-latest = najnowsza stabilna

edit-loader-title = Zmień ładowarkę modyfikacji

edit-loader-desc = Aktualizuje metadane tej instancji. Artefakty ładowania są pobierane przy uruchomieniu; żadne pliki nie są teraz kopiowane.

edit-loader-horizon-note = Horyzont jest rodzimym silnikiem Rust i nie można z tego miejsca przełączać.

edit-select-loader = Mod loader

edit-loader-version = Wersja ładowania (puste = najnowsze stabilne)

edit-loader-save = Zastosuj ładowarkę

edit-loader-saving = Stosowanie.

edit-loader-saved = Ładowarka modyfikacji została zaktualizowana.

edit-vanilla-title = Nie zainstalowano ładowania modyfikacji

edit-vanilla-desc = Instancje Vanilla i Horyzont nie mogą uruchamiać modów. Zainstaluj Fabric, Quilt, Forge, NeoForge lub inny wspierany loader w Komponentach Wersji, a następnie wróć aby dodać mody.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Zainstaluj loader modyfikacji przed pobraniem modyfikacji.

edit-show-incompatible = Pokaż niekompatybilne

edit-sort-enabled = Włączone

edit-sort-name = Nazwisko

edit-sort-version = Wersja

edit-sort-size = Rozmiar

edit-sort-modified = Zmodyfikowane

edit-mods-no-match = Żadne zainstalowane modyfikacje nie pasują do tego filtra.

edit-mod-actions = Akcje

edit-mod-details = Mod details

edit-mod-enabled = Włączone

edit-mod-disabled = Wyłączone

edit-mod-description-empty = Metadane tego moda nie zawierają opisu.

edit-mod-mc-version = Minecraft

edit-mod-filename = Plik

edit-mod-incompatible-badge = Niekompatybilny

edit-mod-incompatible-version = Ta modyfikacja nie została zbudowana dla Minecraft { $version}.

edit-select-mod-hint = Wybierz modyfikację, aby sprawdzić jego metadane i włączyć, wyłączyć lub usunąć.

edit-view-configs = Zobacz konfiguracje

edit-view-configs-title = Otwiera katalog konfiguracji instancji

mod-show-incompatible = Pokaż niekompatybilne

mod-incompatible = Niekompatybilny

mod-incompatible-title = Niekompatybilna wersja

mod-incompatible-confirm = Ta wersja nie pasuje do wersji Minecraft lub loadera instancji. Zainstalować ją mimo to?

mod-install-anyway = Zainstaluj mimo to
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Niektóre modyfikacje nie mogły zostać pobrane automatycznie

curse-blocked-explain = Te modyfikacje CurseForge są zablokowane dla dystrybucji zewnętrznej lub nie mogą zostać rozwiązane. Pobierz je w przeglądarce, a następnie TwilightMC instaluje pasujące pliki do minecraft/mods automatycznie.

curse-blocked-mod-name = Mod

curse-blocked-open = Otwórz

curse-blocked-open-all = Otwórz wszystko

curse-blocked-downloads-watcher = Oglądanie folderu Downloads dla pasujących plików .jar

curse-blocked-watching = Oglądanie Pobranych

curse-blocked-installed = Zainstalowane

curse-blocked-still-missing = Nadal brakuje

curse-blocked-exact-url = Dokładny adres URL pobierania
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Bezpieczeństwo danych wg Modyfikacji

modgrade-view-page = Zobacz w Modefie

modgrade-confirmed-malware = Potwierdzone złośliwe oprogramowanie

modgrade-warning = Ostrzeżenie o zabezpieczeniach

modgrade-blocked-download = Pobieranie zablokowane: złośliwe oprogramowanie potwierdzone na tej platformie

modgrade-not-checked = Nie sprawdzono

modgrade-offline = Offline: korzystanie z pamięci podręcznej danych bezpieczeństwa

modgrade-feed-enabled = Moderowanie kanału złośliwego (offline, zero-telemetry)

modgrade-live-lookup-enabled = Moderowanie projektu na żywo (opt-in)

modgrade-settings-section = Modyfikacja bezpieczeństwa

settings-instances-source = Źródło katalogu instancji

settings-instances-source-twilightmc = Katalog TwilightMC

settings-instances-source-prism = Katalog Prism / MultiMC

settings-instances-source-freesm = Katalog Freesm

settings-instances-source-auto = Auto (preferowane więzienie / Freesm)

dialog-export-mrpack = Eksportuj paczkę Modrinth

filter-mrpack = Pakiet Modrinth (.mrpack)

edit-export-mrpack = Eksportuj .mrpack

settings-unlocked-secrets = Odblokowane sekrety

settings-unlocked-secrets-desc = Wykryto tajne motywy.

settings-secret-theme = Tajny motyw

easter-egg-unlocked = Sekretny motyw odblokowany: { $name}

badapple-title = Złe jabłko!!

badapple-play = Odtwórz

badapple-pause = Wstrzymaj

badapple-reset = Reset

badapple-close = Zamknij

badapple-canvas-label = Zła animacja sylwetki Apple

badapple-note = Monochromatyczny atrybut sylwetki. Żaden dźwięk nie jest połączony.

theme-preset-christmas-dark = Świąteczny Ciemny

theme-preset-christmas-light = Świąteczne Światło

settings-seasonal-theme = Motyw Sezonowy (Auto Boże Narodzenie w grudniu)

settings-seasonal-theme-desc = Automatycznie przełącz się na Świąteczne Mroczne lub Światło podczas grudnia.

settings-seasonal-enabled = Włączono sezonowy motyw.

settings-seasonal-disabled = Sezonowy motyw wyłączony.

settings-december-banner = To Grudzień — spróbuj Świątecznego Mroku / Świetli?

settings-december-apply = Zastosuj motyw świąteczny

settings-december-dismiss = Odrzuć
# Version Components (Prism-style component stack)

vc-loading = Wczytywanie komponentów.

vc-filter-placeholder = Elementy filtrujące.

vc-col-name = Nazwisko

vc-col-version = Wersja

vc-col-type = Typ

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = Mapowanie pośrednie

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Własny

vc-badge-custom = Własny

vc-badge-disabled = Wyłączone

vc-toggle-enabled = Przełącz włączone

vc-saved = Komponent zapisany.

vc-removed = Komponent usunięty.

vc-customized = Komponent dostosowany do lokalnego plastra.

vc-reverted = Plaster miejscowy został przywrócony.

vc-version-changed = Wersja ustawiona na { $version}.

vc-patch-saved = Aktualizacja zapisana.

vc-added = Komponent dodany.

vc-jarmod-added = Dodano mod jar.

vc-install-loader = Zainstaluj ładowarkę...

vc-change-version = Zmień wersję...

vc-move-up = Przesuń w górę

vc-move-down = Przesuń w dół

vc-remove = Usuń

vc-customize = Dostosuj

vc-revert = Odwróć

vc-edit-json = Edytuj JSON...

vc-add-empty = Dodaj pustą...

vc-add-jarmod = Dodaj do Minecraft.jar...

vc-download-all = Pobierz wszystko

vc-reload = Reload

vc-apply = Zastosuj

vc-add = Dodaj

vc-loader-installed = Ładowanie zainstalowane.

vc-loader-note = Pasujące mapowanie pośrednika i LWJGL są dodawane automatycznie, gdy jest to konieczne.

vc-mapping-version = Wersja pośrednicząca (pusta = dopasuj Minecraft)

vc-mapping-version-hint = dopasuj do Minecraft

vc-change-version-title = Zmień wersję: { $name}

vc-version-search = Szukaj wersji.

vc-version-manual = Lub wprowadź wersję ręcznie.

vc-no-versions = Nie znaleziono wersji.

vc-type-release = Wydanie

vc-type-snapshot = Snapshot

vc-type-old-beta = Stara Beta

vc-type-old-alpha = Stara Alfa

vc-recommended = rekomendowane

vc-detail-kind = Rodzaj

vc-detail-local-patch = Plaster miejscowy

vc-detail-requires = Wymaga

vc-edit-json-hint = Edycja lokalnych patches/<uid>.json nadpisania. UID nie może zostać zmienione.

vc-empty-name = Nazwa komponentu

vc-download-all-done = Pobierz { $count } komponentów.

vc-detail-provenance = Pochodzenie

vc-provenance-upstream = Meta upstream

vc-detail-conflicts = Konflikty

common-copied = Skopiowano

server-copy-failed = Nie można skopiować

server-state-crashed = Rozbił się

server-section-minecraft = Minecraft

server-tab-software = Oprogramowanie

server-tab-plugins = Wtyczki

server-address = Adres serwera

server-backups-open = Otwórz

server-snapshots-note = Uwaga

server-snapshots-meta = Wersja / pliki

server-snapshots-created = Snapshot utworzony.

server-software-desc = Przełączaj, aktualizuj, obniżaj lub ponownie zainstaluj oprogramowanie serwera i wersję Minecraft. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, i `eula.txt` są zachowane.

server-software-current = Bieżący

server-software-label = Oprogramowanie serwera

server-software-version = Wersja Minecraft

server-software-loader-version = Wersja ładowania (opcjonalnie)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` są zachowane; nieoczekiwany artefakt jest ponownie rozwiązany.

server-software-blocked-running = Zatrzymaj serwer przed zmianą oprogramowania.

server-software-applying = Stosowanie.

server-software-apply = Zastosuj program

server-software-updated = Zaktualizowano oprogramowanie serwera.

server-plugins-desc = Zarządzaj `.jar`s w `plugins/` (Paper/Purpur/Velocity) lub `mods/` (Fabric/Forge/NeoForge); włącz/wyłącz (`.jar.disabled`), wgraj, usuń i zainstaluj 1-kliknij z Modrinth. Sprawdzono bezpieczeństwo modelu.

server-plugins-add-local = Prześlij .jar

server-plugins-empty = Brak zainstalowanych wtyczek/modów.

server-plugins-added = Dodano wtyczkę.

server-plugins-installed = Wtyczka zainstalowana.

server-plugins-delete-confirm = Usunąć { $name}?

server-plugins-enable = Włącz

server-plugins-disable = Wyłącz

server-plugins-search-placeholder = Szukaj wtyczek Modrinth / modyfikacji...

server-plugins-no-results = Brak wyników.

server-plugins-install = Zainstaluj

server-stop = Zatrzymaj

security-passed = Bezpieczne / Przesłane

security-warning = Ostrzeżenie

security-confirmed-malware = Potwierdzone złośliwe oprogramowanie

security-unverified = Niezweryfikowane / Wyczyszczone

security-not-checked = Nie sprawdzono

security-scan-safety = Bezpieczeństwo skanowania

security-scan-plugins-safety = Bezpieczeństwo skanowania wtyczek

security-scanning = Skanowanie.

security-scanned = Skanowanie bezpieczeństwa zakończone.

security-scan-failed = Skanowanie nie powiodło się.

security-attribution = Bezpieczeństwo danych wg trybu

security-section = Skanowanie zabezpieczeń i złośliwego oprogramowania

security-offline-note = Kanał malware.json offline używa zerowej telemetrii dla modów; tylko wyszukiwanie na żywo zapytań publicznych ID Modrinth/CurseForge lub wybranych hashów plików po uruchomieniu.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Weryfikacja skrótu Modrinth (wersja_file SHA-1)

security-block-malware = Potwierdzone złośliwe oprogramowanie nie może zostać pobrane.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java i pamięć

inst-settings-tab-window = Okno i konsola

inst-settings-tab-env = Środowisko i polecenia

inst-settings-tab-notes = Uwagi

inst-settings-override = Nadpisz ustawienia globalne

inst-settings-reset = Przywróć ustawienia domyślne

inst-settings-save = Zapisz ustawienia

inst-settings-saved = Ustawienia instancji zostały zapisane.

inst-settings-reset-done = Instancja zastępuje domyślne ustawienia domyślne.

inst-settings-loading = Ładowanie ustawień instancji...

inst-settings-save-failed = Nie można zapisać ustawień instancji.

inst-settings-using-global = Używanie ustawień globalnego launchera.

inst-settings-java-title = Instalacja Java

inst-settings-java-select = Odkryta Java Runtime

inst-settings-java-auto = Automatyczne wykrywanie / Globalne domyślne

inst-settings-java-path = Własny plik wykonywalny Java

inst-settings-java-path-placeholder = Ścieżka do javaw / plik wykonywalny java

inst-settings-java-browse = Przeglądaj...

inst-settings-java-skip-compat = Pomiń sprawdzanie zgodności Java

inst-settings-memory-title = Kolekcjoner pamięci i śmieci

inst-settings-memory-min = Minimalna pamięć (MiB)

inst-settings-memory-max = Maksymalna pamięć (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Domyślny

inst-settings-gc-auto = Auto

inst-settings-gc-zgc = Wytwórczy ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = G1GC Aikara

inst-settings-gc-custom = Własny

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Argument Aplikacji

inst-settings-jvm-mode-replace = Zastąp globalne argumenty JVM

inst-settings-jvm-mode-append = Dołącz do globalnych argów JVM

inst-settings-jvm-args-placeholder = np. -XX:+UnlockExperimentalVMoptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Okno gry

inst-settings-window-maximized = Uruchom maksymalizację/pełny ekran

inst-settings-window-width = Szerokość okna (px)

inst-settings-window-height = Wysokość okna (px)

inst-settings-console-title = Konsola i konto

inst-settings-console-inherit = Dziedzicz świat

inst-settings-console-yes = Tak

inst-settings-console-no = Nie

inst-settings-show-console = Pokaż konsolę podczas pracy

inst-settings-auto-close-console = Automatycznie zamykaj konsolę podczas zamykania gry w sposób czysty

inst-settings-account-label = Preferowane konto

inst-settings-account-global = Użyj aktywnego konta globalnego

inst-settings-env-title = Zmienne środowiskowe

inst-settings-env-desc = Własne zmienne środowiskowe przekazane do procesu podrzędnego Minecraft.

inst-settings-env-key = Nazwa zmiennej

inst-settings-env-value = Wartość

inst-settings-env-add = Dodaj zmienną

inst-settings-env-empty = Nie zdefiniowano zmiennych środowiskowych dla każdej instancji.

inst-settings-commands-title = Uruchom polecenia i haki

inst-settings-commands-warning = Notatka bezpieczeństwa: Wrapper, komendy przed uruchomieniem i po wyjściu są wykonywane bezpośrednio z uprawnieniami użytkowników lokalnych. Wprowadź tylko komendy które ufasz.

inst-settings-wrapper-cmd = Polecenie Wrapper

inst-settings-wrapper-placeholder = np. gamemoderun lub mangohud --dlsym

inst-settings-prelaunch-cmd = Polecenie przed uruchomieniem

inst-settings-prelaunch-placeholder = Uruchamia się przed uruchomieniem Minecraft (poza zerowym wyjściem przerywa uruchomienie)

inst-settings-postexit-cmd = Polecenie po wyjściu

inst-settings-postexit-placeholder = Uruchamianie po wyjściu z Minecrafta

inst-settings-commands-vars-hint = Dostępne zmienne: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Uwagi instancji

inst-settings-notes-desc = Osobiste notatki, przypomnienia paczki modów lub adresy serwerów dla tej instancji.

inst-settings-notes-placeholder = Napisz notatki dla tej instancji...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Automatycznie zoptymalizuj i odlicz po zainstalowaniu

cas-auto-deduplicate-desc = Uruchamia nie blokowanie odpisywania w tle modów/, pakietów zasobów/, oraz pakietów cieniowania / do globalnego sklepu CAS gdy włączono łączenie zerowego kopiowania.

security-partly-checked = Częściowo sprawdzone

security-modgrade-lookup = Wyszukiwanie modelu:

security-modgrade-lookup-title = Uruchom sprawdzanie API wyszukiwania projektów Modgradu

security-modgrade-looking-up = Sprawdzanie...

security-modgrade-lookup-done = Wyszukiwarka modgradu zakończona ({ $count } zaznaczonych elementów).

security-modgrade-lookup-failed = Modyfikacja nie powiodła się.

security-modgrade-view-page = Zobacz w Modefie
