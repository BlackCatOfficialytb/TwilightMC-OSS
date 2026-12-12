# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Скасувати

common-save = Зберегти

common-close = Закрити

common-open = Відкриті

common-reset = Reset

common-restore = Відновити

common-delete = Видалити

common-clear = Очистити

common-copy = Копія

common-rename = Перейменувати

common-back = Відмінити

common-next = Уперед

common-add = Додати

common-retry = Повторити спробу

common-refresh = Оновити

common-loading = Завантаження…

common-unknown = невідомо

common-none = нічого

common-on = вкл

common-off = вимкнено

common-active = Активний

common-default = за замовчуванням

common-custom = користувацька

common-ok = Гаразд

backend-unavailable = У цьому передперегляд недоступний.

app-document-title = Сутінкова тонка

## Alerts and toasts

alert-title = Оповіщення

alert-cancel = Скасувати

alert-ok = Гаразд

toast-dismiss = Натисніть, щоб відхилити

toast-region-label = Сповіщення

toast-logs-copied = Журнали скопійовано до буфера обміну.

toast-copy-failed = Не вдалося скопіювати: { $error}

toast-launch-failed = Запуск не вдався: { $error}

toast-renamed = Перейменовано у { $name}.

toast-rename-failed = Не вдалося перейменувати: { $error}

toast-exported-twpack = Експортовано { $name } як .twpack.

toast-export-failed = Не вдалося експортувати: { $error}

toast-shortcut-created = Ярлик створено: { $path}

toast-shortcut-failed = Не вдалося виконати клавішу: { $error}

## Application shell

app-name = Сутінкова тонка

app-channel = Бета

app-version = TwilightMC { $version}

nav-instances = Інстанси

nav-servers = Сервери і P2P

nav-downloads = Завантажень

nav-settings = Налаштування

nav-accounts = Облікові записи

nav-add-instance = Додати екземпляр

nav-manage-accounts = Керування обліковими записами

nav-manage-signin = керування і вхід

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Згорнути панель

nav-back-instances-title = Повернутися до бібліотеки екземплярів

mode-launcher = Лаунчер

mode-client = Клієнт

status-ready = Готовий

status-launching = Виконання { $name }…

status-launching-server = Запуск { $name } → { $server }…

status-launching-world = Запуск { $name } → світ "{ $world }"…

status-launch-failed = Не вдалося запустити

status-modpack-installed = Модпак встановлено.

status-instance-trash = Інстанс переміщено в кошик.

status-instance-deleted = Екземпляр видалено.

status-moved-group = Переміщено { $name } до { $group}.

status-ungrouped = { $name } ungrouped.

status-copied = Скопійовано { $name}.

status-copy-failed = Не вдалося скопіювати: { $error}

status-renamed = Перейменовано { $name } to { $newName}.

status-exported = Експортовано до { $path}.

status-packing = Купуються за допомогою 7z…

status-shortcut-created = Ярлик створено: { $path}

status-instance-created = Екземпляр { $name } створено.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Набір файлів недоступний в цій збірці.

status-java-saved = Параметри Java збережено.

status-folders-updated = Теки оновлено.

status-staging-cleaned = Постановка очищена.

page-instances-title = Інстанси

page-instances-subtitle = Ваша бібліотека - відкрийте чарівника чи видаліть упаковку.

page-servers-title = Сервери і P2P

page-servers-subtitle = Створюйте та запускайте локальні сервери за допомогою Minekube Connect тунелю.

page-downloads-title = Завантажень

page-downloads-subtitle = Прямі завантаження на рівень пізнішого етапу.

header-back-instances = Повернутися до екземплярів

action-add-instance = Додати екземпляр

action-instance-folder = Папка екземпляра

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Налаштування

filter-instances = Фільтр екземплярів…

console-title = Меню консолі (журнали реального часу)

console-running = працює

console-clear = Очистити

console-copy = Копія

console-kill = Убити

console-hide = Приховати

console-collapse = Згорнути консоль

console-expand = Розгорнути консоль

console-collapse-short = Згорнути

console-kill-title = Вбити ігровий процес

console-empty = Вивід гри з'являється тут після запуску.

console-kill-requested = запит на вбивство

console-exit-code = Лаунчер виявив, що процес припинився, з кодом виходу { $code }, або 0x{ $hex}.

## Instance grid and card

grid-aria = Інстанси

grid-no-match = Немає екземплярів, що відповідають "{ $query}".

grid-empty-title = Ще немає екземплярів

grid-empty-body = Створення з списку версій або видалення .mrpack / .twpack в майстрі.

grid-add = Додати екземпляр

instance-never-played = Ніколи не грали

instance-menu = Меню

instance-play = Відтворити

instance-edit = Редагувати екземпляр

instance-open-folder = Відкрити теку

instance-view-logs = Перегляд логів

instance-delete = Видалити

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, останні грали в { $date }, загальна кількість зіграна в { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } встановлено

instance-name = Назва інстансу

## Instance context panel

ctx-aria = Деталі обраного екземпляра

ctx-close-title = Закрити панель (Esc)

ctx-close-aria = Очистити вибір і закрити панель інстансу

ctx-change-icon-title = Змінити іконку інстанса

ctx-change-icon-aria = Змінити піктограму для цього екземпляра

ctx-rename-title = Перейменувати екземпляр

ctx-rename-aria = Перейменувати екземпляр

ctx-group = Група

ctx-launch-title = Запустіть { $name}

ctx-launch-running = Гра вже працює

ctx-kill-title = Зупинити запущену гру

ctx-change-group-title = Перемістити цей екземпляр до іншої групи

ctx-group-none = Немає групи

ctx-new-group = Нова група…

ctx-add-group = Додати

ctx-folder-title = Відкриває папку інстанса

ctx-folder-unknown = Сховище невідоме

ctx-export-zip-title = Експортувати це екземпляр як .zip

ctx-export-twpack-title = Експортувати цей екземпляр як стиснутий .twpack (7z)

ctx-copy-title = Клонувати цей екземпляр

ctx-shortcut-title = Створіть ярлик робочого столу, що запускає цей екземпляр

action-launch = Запустити

action-kill = Убити

action-edit = Редагувати

action-change-group = Змінити групу

action-folder = Тека

action-export = Експорт

action-export-twpack = Export .twpack

action-copy = Копія

action-delete = Видалити

action-shortcut = Створити ярлик

action-rename = Перейменувати

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } година
       *[other] { $hours } годин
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

client-no-account = Немає вибраного облікового запису

client-no-account-body = Виберіть або створіть обліковий запис, щоб побачити свій персонаж тут.

client-open-accounts = Відкрити менеджер облікових записів

client-skin-title = Зміна шкіри PNG

client-cape-title = Поміняти місцями келих PNG

client-reset-title = Повернути типовий вигляд

client-skin = Скін «… »

client-cape = Мис «… »

client-reset = Reset

client-quick-launch = Швидкий запуск

client-no-instances = Ще немає екземплярів

client-console-title = Відкрити меню консолі

client-console = Консоль

client-launch = ПОШУК ГРИ

client-game-running = ПРАЦЮВАННЯ ІГРИ…

client-no-instance = не вибрано жоден екземпляр

client-my-servers = Мої сервери

client-servers-note = тільки ви вирішуєте, які життя тут

client-join = Приєднатися до

client-join-title = Приєднуйтеся до { $address } з { $instance}

client-remove-pin = Видалити з моїх серверів

client-no-pins = До серверів прикріплених поки немає — додайте нижче.

client-pin-name = Ім'я

client-pin-address = хост.або.ip[:порт]

client-pin = Закріплення повідомлень

client-pin-invalid = Адреса має бути назвою хоста (не обов'язково, хост:порт).

accounts-overview = Перегляд попереднього контакту

accounts-add = Додати акаунт

accounts-saved = Збережені облікові записи

accounts-sections-aria = Розділи облікових записів

accounts-overview-title = Огляд облікового запису

accounts-overview-desc = Характер запускається з шаром капелюха/жакет в тому числі з шаром.

accounts-preview-title = Попередній перегляд { $name}

accounts-active-badge = АКТИВНА

accounts-uuid = UUID профілю

accounts-skin-source = Джерело скіна

accounts-cape = Мис

accounts-renewable = Поновлюваний токен

accounts-skin-default = за замовчуванням (Стів/Алекс)

accounts-skin-custom = користувацька шкіра

accounts-cape-custom = спеціальна область

accounts-none = нічого

accounts-token-yes = так - безшумне оновлення

accounts-token-no = нема

accounts-empty-title = Ще немає облікових записів

accounts-empty-body = Додайте автономний профіль, увійдіть за допомогою Ely.by або Microsoft, або точку на будь-якому сервері користувацького Yggdrasil - все живе в розділі "Додати".

accounts-add-one = Додати обліковий запис

accounts-add-title = Додати обліковий запис

accounts-add-desc = Оффлайн профілі, Ely.by (веб-переглядач або код пристрою), сервери Microsoft і користувальницькі Yggdrasil.

accounts-saved-title = Збережені рахунки

accounts-saved-desc = Встановити активний профіль, відновити токени та редагувати скіни або видаляти облікові записи.

account-type-offline = В автономному режимі

account-type-microsoft = Microsoft

account-type-elyby = Автор

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Шкіра і плащ

account-refresh-title = Беззвучно поновлювати токен цього облікового запису

account-refreshing = Оновлення…

account-refresh = Оновити токен

account-set-active = Встановити активним

account-remove = Видалити

accounts-remove-confirm-title = Видалити { $name}?

accounts-remove-confirm = Цей обліковий запис та його збережені дані шкіри будуть видалені з лаунчера. Ви можете додати їх знову пізніше.

accounts-removed = Обліковий запис видалено

account-no-accounts = Ще немає облікових записів - додати їх вище.

account-skin-label = Тема оформлення:

account-cape-label = Є:

account-editor-save = Зберегти

account-editor-clear = Очистити

choose-skin = Оберіть скін PNG

choose-cape = Оберіть кепку PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = В автономному режимі

signin-tab-elyby = Автор

signin-tab-microsoft = Microsoft

signin-tab-custom = Користувацька

signin-offline-placeholder = Ім'я користувача в режимі оффлайн (3-16 літер, цифри, _)

signin-offline-uuid = Попередній перегляд JVM UUID v3:

signin-offline-note = Немає пароля, жодної перевірки - гра працює як це ім'я користувача з детермінованим Оффлайн UUID.

signin-add = Додати

signin-ms = Увійти через Microsoft

signin-ms-note = Код пристрою відкриває вхід на microsoft.com/link - пароль ніколи не входить в лаунчер.

signin-requesting = Запит коду пристрою…

signin-enter-code = Введіть цей код на

signin-device-code = Код пристрою

signin-copied = Скопійовано

signin-copy-code = Копіювати код

signin-restart = Перезапустити

signin-waiting = Чекаємо, поки ви завершите вхід на сайті…

signin-signed-in = Ви ввійшли - обліковий запис збережено.

signin-ely-done = Вхід до облікового запису Ely.by збережено та активний.

signin-another = Увійдіть в інший обліковий запис

signin-ely-title = Увійти через Ely.by

signin-ely-browser = Увійти за допомогою браузера (рекомендується)

signin-ely-waiting = Чекаємо на браузер…

signin-ely-browser-note = Відкриває обліковий запис .ely.by у вашому браузері і повертається автоматично - ніколи пароль не входить в панель запуску.

signin-ely-device = Натомість використайте код пристрою

signin-ely-open = Відкрити сторінку

signin-ely-classic = Класичний Логін (fallback) — логін і пароль

signin-ely-classic-note = Ваш скін, плащ та UUID приходять прямо з Ely.by. запускає утиліту SHA-256 перевірений агент authlib-injector, призначений на authserver.ely.by — немає URL-адреси для налаштування.

signin-username-email = Ely.by ім'я користувача або електронна пошта

signin-password = Пароль

signin-signing-in = Вхід в…

signin-sign-in = Увійти

signin-custom-url = URL-адреса сервера (authlib-injector)

signin-custom-username = Ім'я користувача (3-16 букв, цифри, _)

signin-skin-png = Skin PNG:

signin-cape-png = Мис ПНГ:

signin-add-custom = Додати свій обліковий запис

signin-custom-note = Лаунчер автоматично отримує SHA-256 перевірений агент authlib-injector в <shared>/libraries/ при наступному запуску цього облікового запису.

## Settings

settings-sections-aria = Налаштування розділів

settings-back-title = Повернутися до бібліотеки екземплярів

settings-appearance = Зовнішній вигляд

settings-java = Java і пам'ять

settings-horizon = Рушій горизонту

settings-storage = Папки

settings-api = Послуги

settings-accessibility = Доступність

settings-about = Про & оновлення

settings-accounts-title = Відкрити сторінку присвячених облікових записів

settings-appearance-title = Зовнішній вигляд

settings-appearance-desc = Режим тем та акцент, який викидає весь лаунчер.

settings-theme = Тема

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Темна земля

settings-light-ground = Світлий майданчик

settings-accent = Колір акценту

settings-icon-pack = Набір іконок

settings-icon-pack-desc = Гліф, позначений за лаунчером. Пульт (Автовим) відповідає темі.

pack-hint-fluent-auto = Freesm Fluent · дотримується теми

pack-hint-fluent = Вільна яскравість · світло

pack-hint-fluent_dark = Фрісім тонкий · біле чорнило

pack-hint-breeze_dark = Призма · ВДС темрява

pack-hint-breeze_light = Призма · ВДС відпочинку

pack-hint-pe_colored = В'язниця · повний колір PE

pack-hint-twemoji = Гліфи Emoji · класичний вигляд

theme-preset-twilight-dark = Сутінки темний

theme-preset-twilight-light = Сутінкове світло

theme-preset-catppuccin-latte = Катппуцин-Латте

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Темний грубокс

theme-preset-gruvbox-light = Світло грубокс

theme-preset-high-contrast = Висока контрастність

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Світло рідини

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Бриз темний

icon-pack-breeze_light = Світлий вітер

icon-pack-pe_colored = Призма PE кольорові

icon-pack-twemoji = Twemoji

settings-custom-theme = Створити власну тему

settings-custom-theme-desc = Побудуйте свій власний палітра; він живе в цьому браузері та приєднується до сітки вище.

settings-theme-name = Назва теми

settings-ground-type = Наземний тип

settings-dark = Темна

settings-light = Світла

settings-token-bg1 = Полотно

settings-token-bg2 = Поверхня

settings-token-bg3 = Витончене

settings-token-border1 = Border

settings-token-fg1 = Текст

settings-token-fg2 = Приглушений текст

settings-token-accent1 = Акцент

settings-token-accent2 = Зоряний акцент

settings-token-color-label = { $label } колір

settings-token-hex-label = { $label } hex

settings-clone-theme = Клонувати активну тему

settings-save-theme = Зберегти тему

settings-import-export = Імпорт / експорт

settings-theme-json = Вставити тут експортовану тему JSON

settings-export-draft = Експортувати чернетку

settings-import-json = Імпорт з JSON

settings-clone-title = Скопіювати кольори активних тем в конструктор

settings-export-title = Записує проект конструктора в поле

settings-import-title = Зберігає JSON в якості користувацької теми та застосовується її

settings-custom-loaded = Завантажено маркери активної теми - оптимізація і збереження.

settings-theme-saved = Збережено “{ $name}”.

settings-theme-deleted = Тема видалена.

settings-theme-exported = Тема JSON написана нижче - скопіюйте її, щоб поділитися.

settings-theme-expected = Очікувалося об'єкт теми.

settings-theme-imported = Імпортовано «{ $name}».

settings-theme-import-failed = Не вдалося виконати імпорт: { $error}

settings-delete-theme = Видалити { $name}

settings-language = Мова:

settings-language-desc = Вибір мови запуску. Зміни застосовуються негайно.

language-en-US = Українська (UA)

language-vi-VN = Tieng Viẹt (У процесі)

settings-language-translations-title = Допоможіть перекласти TwilightMC

settings-language-fluent-desc = Всі рядки - це файли Fluent .ftl в locales/<lang>/main.ftl. Переклади працюють на Crowdin - відсутні мови повертаються до англійської.

settings-crowdin = Перекласти на Crowdin

settings-java-title = Java і пам'ять

settings-java-desc = Який JVM керує грою, і скільки пам'яті вона отримує.

settings-java-runtime = Java runtime

settings-java-auto = Автовизначення (рекомендовано)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Користувацький — { $path}

settings-java-probing = Дослідження кореневої системи…

settings-java-none = runtime не виявлено.

settings-java-rescan = Rescan JREs

settings-java-browse = Перегляд / Додати користувацьку Java…

settings-java-checking = Перевірка…

settings-java-apply = Прийняти

settings-java-active = Активний час виконання:

settings-java-auto-lower = автоматичне виявлення

settings-java-not-applied = (вибір ще не застосовано)

settings-java-added = Додано Java { $major } ({ $version})

settings-java-applied = Застосовано. Запуск буде використовувати цей час виконання.

settings-java-reverted = Відновлено до автоматичного виявлення.

settings-java-active-badge = активний

settings-memory-title = Розподіл пам'яті

settings-memory-hint = 0 = лаунчер за замовчуванням. Рекомендується: 2048–4096.

settings-save-java = Зберегти налаштування Java

settings-gc-preset = Пресет Збирача сміття

settings-gc-default = Типово (JVM за замовчуванням)

settings-gc-auto = Авто (смарт)

settings-gc-zgc = Генеральний ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Айкару G1GC

settings-gc-custom = Користувацька

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Попередній перегляд JVM

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Виберіть виконуваний файл Java

filter-java = Ява

settings-horizon-title = Рушій горизонту

settings-horizon-desc = Рідний Рештан. Інстанси, створені за допомогою горизонтального завантажувача зникли світи без JVM; файли запуску і перевірка активів Mojang. в спільному магазині перед кожним запускачем. Двійковий режим ніколи не об'єднується - направте панель запуску на власну збірку.

settings-horizon-store = horizon-resources/ + предмети/…

settings-horizon-binary = Бінарний горизонт

settings-horizon-placeholder = C:\Horizon\horizon.exe (порожнім = не налаштовано)

settings-horizon-browse = Переглядати…

settings-horizon-save = Зберегти

settings-horizon-configured = Налаштовано

settings-horizon-not-configured = Не налаштовано

settings-horizon-missing = (файл не знайдено)

settings-horizon-saved = Збережено. Екземпляри буде запущено по горизонталі з цим двійковим файлом.

settings-horizon-cleared = Очищено. Uni екземпляри не зможуть запустити бінарний запуск, поки не буде встановлено.

settings-horizon-contract = Запустити контракт:

settings-horizon-contract-note = Горизонтальне виведення трансляції в шухляду консолі; зупинення двигуна використовує той самий процес знищування, як і екземпляри Java.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Виявлення встановлено

settings-horizon-detected = Виявлені збірки

settings-horizon-none-detected = Локальної збірки не знайдено.

settings-horizon-use = Використати

settings-horizon-releases = Доступні випуски

settings-horizon-latest = Остання стійкість

settings-horizon-install = Встановити реліз

settings-horizon-installed = Встановлено { $tag }. В даний час це активний файл Horizon.

settings-horizon-no-platform = Для цієї платформи не існує опублікованої збірки.

dev-mode-unlocked = Режим розробника розблоковано.

settings-dev-title = Розробник

settings-dev-desc = Додаткові інструменти діагностики та налагодження для запуску лаунчера і розробників. Зміни тут впливають на кожен запуск JVM.

settings-dev-hint = Версія TwilightMC

settings-dev-mode = Режим розробника

settings-dev-mode-desc = Показати інструменти розробника та увімкнути ярлик інспектора WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Модифікація й відлагодження

settings-dev-jdwp = JDWP налагоджувач (JVM запущений)

settings-dev-jdwp-port = JDWP порт

settings-dev-mixin = Перенесення налагодження + детальне логування

settings-dev-filesystem = Діагностика Filesystem & CAS

settings-dev-symlinks = Непривілейовані символьні посилання

settings-dev-symlinks-na = Не застосовується на цій платформі

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Стратегія посилання

settings-dev-refresh = Оновити діагностику

settings-dev-storage = Пам'ять та постановка

settings-dev-inspect-config = Дослідити twilight_config.json

settings-dev-config-title = Raw конфігурація лаунчера

settings-dev-close = Закрити

dev-actions-title = Дії для розробників

dev-copy-command = Скопіювати виконання RAW

dev-copy-id = Копіювати екземпляр ID / Слаг

dev-copy-path = Копіювати шлях до сховища

dev-copied-command = Необроблена команда запуску скопійована.

dev-copied-id = Інстанс ID скопійовано.

dev-copied-path = Шлях до сховища скопійовано.

settings-choose-horizon = Виберіть двійковий бінарник з горизонтом

filter-executable = Виконуваний файл

settings-folders-title = Папки

settings-folders-desc = І де живуть екземпляри, бібліотеки, модифікації та завантаження. Пустий вхід зберігає значення за замовчуванням у теці даних додатків.

cas-title = Глобальні CAS та нульові посилання

cas-desc = Спільний магазин content-addressed store (uv-style) deduplicplicates mod jars через інстанси під час запуску - посилання на моди в CAS замість дублювання.

cas-enable = Використовувати жорсткі посилання й символічні посилання/переходи

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = Розмір CAS: { $size}

cas-refresh = Оновити

cas-optimize = Оптимізувати & Deduplicate екземпляри

cas-done-deduplicate = Оптимізовано { $files } файлів - повторено { $size}.

cas-gc = Очистити невикористаний кеш (GC)

cas-done-gc = Видалено { $count } невикористані бінарні дані CAS ({ $size } повторено).

settings-app-data = Тека даних програми

settings-open-app-data = Відкрити папку даних програм у файлі провідника

settings-folder-default = (типово)

settings-folder-custom = (власна)

settings-folder-reset-title = Повернутися до стандартної підкаталогу застосунків

settings-folder-pick = Виберіть теку

settings-folder-open = Відкрити цю папку у файловому провіднику

settings-staging = Стагна: { $path}

settings-purge = Очистити постановку

settings-purge-title = Видаляє постановку області

settings-purge-running = Недоступно під час роботи гри

settings-folder-instances = Інстанси

settings-folder-instances-hint = Бібліотека інстансу; приймає існуючу призму або FreesmLauncher магазин, коли присутній

settings-folder-shared = Загальні бібліотеки та активи

settings-folder-shared-hint = Бібліотека артефактів запускає нічию

settings-folder-versions = Версії

settings-folder-versions-hint = Версія метаданих і банок

settings-folder-mods = Модифікації

settings-folder-mods-hint = Центральна тека модів / кеш

settings-folder-icons = Іконки

settings-folder-icons-hint = Власні значки інстанса

settings-folder-java = Середні виконання Java

settings-folder-java-hint = Автоматично завантажувати Java

settings-folder-skins = Скіни

settings-folder-skins-hint = Локальні скіни та безкоштовні сховища карт

settings-folder-downloads = Завантажень

settings-folder-downloads-hint = Завантаження та тимчасова постановка

settings-folder-servers = Сервери

settings-folder-servers-hint = Менеджер сервера root (одна папка на сервер)

settings-api-title = Послуги

settings-api-desc = Необов'язкові ключі для сторонніх API. Лаунчер працює повністю без них, кожен типовий потік є ключовим.

settings-cf-key = Ключ API CurseForge

settings-cf-configured = (налаштовано)

settings-cf-not-set = (не встановлено)

settings-cf-desc = Додатково: отримайте ваш власний ключ від CurseForge для Студії, або отримайте його через Freesm Launcher якщо ви бажаєте. Використовується в програмі переглядач модів CurseForge та для автоматичного завантаження модів з імпортованих пакетів CurseForg; зберігаються локально та ніколи не вбудовані.

settings-cf-enabled = Увімкнути інтеграцію з CurseForge

settings-cf-enabled-hint = Вимикає кожний виклик CurseForge API. Безперервний імпорт та Завантаження модоїв продовжують працювати.

settings-cf-get-key = Отримайте ключ API з CurseForge на console.curseforge.com

settings-cf-placeholder-saved = ••••••••• (збережений - вставте новий ключ для замінити)

settings-cf-placeholder = Вставте ваш ключ CurseForge API

settings-cf-save-title = Зберегти ключ CurseForge API (очистити це)

settings-cf-saved = Збережено. Імпортовані пакети CurseForge вирішать їх завантаження модів.

settings-cf-cleared = Очищено. Функція нульового ключового потоку (моди Modrinth + ручний імпорт) залишається активною.

settings-a11y-title = Доступність

settings-a11y-desc = Допоміжні профілі, які адаптують пропозиції, встановлюють та налаштування попереднього запуску для користувачів читання екрану та субтитрів.

settings-blind-title = Сліпий режим

settings-blind-desc = Програма зчитування екрана та аудіо-навігації. Пропонує Minecraft доступ і моди для просторового аудіо на Fabric; Рекомендується перебувати на оригінальній чи Horizon.

settings-blind-aria = Режим Сліпа (зчитування та навігація екрану): пропонує Minecraft доступ на Фабрику і рекомендує Фабрику над Vanilla або Horizon

settings-blind-toggle = Перемкнути режим сліпих

settings-deaf-title = Режим глуху

settings-deaf-desc = Закриті підписи і візуальні звукові сигнали. Триває показує субтитри: true в options.txt перед кожним запуском і пропонує спеціальні моди для видимого звуку.

settings-deaf-aria = Режим глухого звуку (закриті підписи і зорові наочні звуки): змушує субтитри відображати true у параметрах options.txt перед запуском і пропонує візуальні звукові тканини

settings-deaf-toggle = Перемкнути режим глухих

settings-a11y-status = Сліпий режим { $blind }. Режим глухих { $deaf}.

settings-about-title = Про & оновлення

settings-about-desc = Будуйте інформацію і посилання на проект.

settings-about-version = TwilightMC { $version}

settings-about-channel = Бета

settings-github = GitHub repository

settings-releases = Релізи (стабільні збірки)

settings-report = Повідомити про проблему

settings-kofi = Підтримка в Ko-fi

settings-about-footer = Майнкрафт з відкритим вихідним кодом. Ванілла, Фабрік і Квілль сьогодні; більше навантажувальних земель у пізніших етапах.

## Edit instance

edit-sections-aria = Розділи інстансу

edit-back = На головну

edit-components = Компоненти версії

edit-mods = Модифікації

edit-screenshots = Скріншоти

edit-logs = Логи

edit-settings = Налаштування

edit-components-title = Компоненти версії

edit-components-desc = стек версій запускається.

edit-components-mc = Minecraft { $version}

edit-components-loader = Завантаження: { $loader}

edit-components-last = Остання гра: { $date}

edit-components-never = ніколи

edit-components-future = Змінення версій версій (з прогресом) земляння в більш пізньому етапі.

edit-mods-desc = Кожен .jar в папці модифікацій цього екземпляру; перемикання перейменувань на це місце.

edit-mods-installed = Встановлено ({ $count})

edit-filter-mods = Фільтр встановлених модів…

edit-get-more-mods-title = Перегляд та встановлення модів прямо від Моделі

edit-get-more-mods = Отримати більше модифікацій

edit-enable = Увімкнено

edit-disable = Вимкнено

edit-delete-mod = Видалити { $name}

edit-mods-loading = Завантаження модифікацій…

edit-mods-empty = Не встановлені моди. Використовуйте Додати мод для вибору .jar файлів або отримайте більше модів.

edit-add-mod = Add Mod

edit-open-mods = Відкрити папку модів

edit-open-mods-title = Відкриває папку модів екземплярів

edit-worlds = Світи

edit-worlds-title = Світи

edit-worlds-desc = Світи гравця у minecraft/saves. Резервні копії це zip-архіви в теці резервних копій.

worlds-installed = Світи ({ $count})

worlds-launch = Відтворити

worlds-launch-title = Запускає гру прямо у { $name}

worlds-backup = Резервне копіювання

worlds-backup-title = Zips { $name } в папці резервування

worlds-backup-done = Скопійовано { $name } → { $path}

worlds-loading = Завантаження світів…

worlds-empty = Ще немає світів - створюйте одну в грі, і вона тут з'явиться.

worlds-backups = Резервні копії ({ $count})

worlds-backups-empty = Жодних резервних копій - використовувати резервне копіювання для zip-світу.

worlds-open-backups = Відкрити теку резервних копій

worlds-open-backups-title = Відкриває папку резервних копій екземплярів

worlds-restore-title = Відновлює світ у { $name } назад в папку збереження

worlds-restore-confirm-title = Відновити цю резервну копію?

worlds-restore-confirm = Відновлення світу в { $name } замінює поточну папку світу тієї ж назви. Гра не повинна бути запущена.

worlds-restore-done = Відновлено світ із { $name}.

edit-resourcepacks = Пакети ресурсів

edit-resourcepacks-title = Пакети ресурсів

edit-resourcepacks-desc = Створити архів у minecraft/resourcepacks, спочатку новішому.

edit-shaderpacks = Пакети шейдерів

edit-shaderpacks-title = Пакети шейдерів

edit-shaderpacks-desc = Архіви шейдерів у minecraft/shaderpacks, спочатку найновіших.

packs-installed = Встановлено ({ $count})

packs-loading = Завантаження пакунків…

packs-empty = Ще немає пакетів — завантажити з Modrinth або імпортувати .zip.

packs-browse-packs = Переглянути пакети ресурсів в Modrth

packs-browse-shaders = Перегляд пакетів Шейдера в Модерні

packs-browse-title = Пошукає Modrinth для пакетів, сумісних з цією збіркою

packs-add = Імпортувати .zip…

packs-add-title = Виберіть архів для імпорту

packs-open-packs = Відкрити папку з наборами ресурсів

packs-open-packs-title = Відкриває папку ресурсів

packs-open-shaders = Відкрити папку з Шейдерами

packs-open-shaders-title = Відкриває папку shaderpacks

packs-download = Звантажити

packs-download-title = Завантажити обраний пакет в папку пакетів

packs-downloaded = Завантажений { $name}.

packs-delete-confirm-title = Видалити цей пакет?

packs-delete-confirm = Видаляє { $name } з папки пакетів назавжди.

packs-fonts-confirm-title = Пакет ресурсів містить шрифти

packs-fonts-confirm =
    { $name } contains { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.

packs-fonts-confirm-action = Все одно імпортувати

packs-fonts-cancelled = Імпортування скасовано: { $name } містить шрифти та не було скопійовано.

screenshots-copy-image = Копіювати зображення

screenshots-copy-path = Копіювати шлях

screenshots-copied-image = Зображення скопійовано до буфера обміну.

screenshots-copied-path = Шлях скопійовано до буфера обміну.

screenshots-open-folder = Відкрити теку

screenshots-copy-image-error = Знімок екрану ще не завантажено.

screenshots-preview-unavailable = Попередній перегляд недоступний

logs-copy-log = Копіювати лог

logs-copied-log = Логи скопійовано до буфера обміну.

logs-empty-content = (порожній файл журналу)

logs-select-hint = Виберіть звіт або помилку, щоб переглянути його вміст.

screenshots-delete-confirm-title = Видалити цей скріншот?

screenshots-delete-confirm = Видаляє { $name } з папки скріншотів назавжди.

screenshots-deleted = Скріншот видалений.

edit-screenshots-title = Скріншоти

edit-screenshots-desc = Кожен PNG в minecraft/скріншотах, спочатку новіший.

edit-screenshots-loading = Завантаження скріншотів…

edit-screenshots-empty = Жодного знімку екрану - натисніть F2 в грі, щоб зробити це.

edit-open-screenshots = Відкрити папку скріншотів

edit-open-screenshots-title = Відкриває папку з скріншотами

edit-logs-title = Логи

edit-logs-desc = Спочатку журналювання файлів у списку minecraft/logs, нові. Пряма гра виходить в шторці консолі.

edit-logs-loading = Завантаження журналів…

edit-logs-empty = Ще немає файлів журналів - журнали з'являються після першого запуску.

edit-open-log-title = Відкриває цей файл журналу

edit-open-console = Відкрити консоль

edit-open-logs = Відкрити папку логів

edit-open-logs-title = Відкриває папку журналів

edit-open-crash-reports = Звіти про падіння

edit-open-crash-reports-title = Відкриває папку аварійних звітів

edit-settings-title = Налаштування інстанса

edit-settings-desc = Розміщення на диску цього екземпляра.

edit-name = Назва інстансу

edit-name-desc = Коротке ім'я для відображення сітки та контексту панелі; ідентифікатор папки залишається вводом.

edit-game-folder = Тека гри: { $path}

edit-mods-folder = Тека модифікацій: { $path}

edit-icon-title = Іконка інстанса

edit-icon-desc = Виберіть вбудовану іконку лаунчеру, Twemoji, або ваше зображення.

edit-change-icon = Змінити піктограму…

edit-export-title = Експорт

edit-export-desc = .zip зберігає кожен файл вербатиму. A . wpack це 7z пакет модів, конфігурацій, ресурсів і shader пакунків - журнали, звіти про збої і инвативи пропущені.

edit-export-zip = Експортувати .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Попередження (Розширені користувачі)

edit-cleanroom-body = CleanroomMC виконується 1.12.2 на сучасній Java (21+). Не використовуйте його, якщо ви не розумієте, як воно працює - він схильні до аварій і підтримує лише обмежений підмножину модів Forge.

edit-future = Перейменування, перемикання завантажувача та окремих екземплярів ява замінює землю в більш пізньому етапі; використовувати контекстну панель для груп і копій.

edit-assist-missing =
    { $mods } { $count ->
        [one] це
       *[other] це
    } ще не встановлено — рекомендується для профілю доступності. Необхідні залежності (наприклад, тканина API) встановлюються автоматично.

edit-assist-install = Встановити рекомендовані моди спеціальних можливостей

edit-assist-installing = Інсталяція…

edit-assist-installed = Модифікації спеціальних можливостей встановлено.

## New instance wizard

wizard-type-releases = Випуски

wizard-type-snapshots = Знімки

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Експерименти

wizard-loader-none = Без ефекту

wizard-choose-icon = Виберіть іконку інстанса

wizard-change = Змінити

wizard-icon = Іконка

wizard-instance-name-version = Ім'я інстансу ({ $version})

wizard-instance-name = Назва інстансу

wizard-group = Група

wizard-no-group = Немає групи

wizard-loading-versions = Завантаження списку версій…

wizard-retry = Повторити спробу

wizard-type-release = Звільнити

wizard-type-snapshot = Snapshot

wizard-type-beta = Бета

wizard-type-alpha = Альфа

wizard-type-experiment = Експеримент

wizard-version = Версія

wizard-released = Випущений

wizard-type = Тип

wizard-latest = останній

wizard-no-versions = Немає версій, що відповідають цьому фільтру.

wizard-search = Пошук версій…

wizard-shown = { $count } показано

wizard-types = Типи

wizard-mod-loader = Mod loader

wizard-unsupported = Ця модифікація завантажувач ще не підтримується.

wizard-no-loader = Не вибрано завантаження модів.

wizard-horizon-note = Рідний двигун Rust: запуск зникаючих світів без Java, використовуючи переконаний магазин активів. Задати двійковий шлях по горизонталі в Налаштуваннях > Horizon Engine перед початком запуску.

wizard-cleanroom-title = Попередження (Розширені користувачі)

wizard-cleanroom-body = CleanroomMC виконується 1.12.2 на сучасній Java (21+). Не використовуйте його, якщо ви не розумієте, як воно працює - він схильні до аварій і підтримує лише обмежений підмножину модів Forge.

wizard-cleanroom-version = Cleanroom запускає лише Minecraft 1.12.2 — оберіть цю версію для продовження.

wizard-legacy-warning = Старий Fabric велетень Minecraft { $version } та старше; новіші версії повинні використовувати звичайний Fabric.

wizard-legacy-recommended = Minecraft { $version } до сьогоднішньої тканини — Застаріла тканина — рекомендована для нього завантажувач.

wizard-blind-notice = Примітка: для багатокористувацького режиму Minecraft не має вбудованого Narrator і не блокує інспекцію 3D-світу. Ми наполегливо рекомендуємо вибрати Fabric або Quilt з доступом до Minecraft.

wizard-a11y-mods = Модифікації спеціальних можливостей

wizard-a11y-installed = Встановлено відразу після створення екземпляра.

wizard-a11y-qfapi = Залежності вирішення через QFAPI.

wizard-loader-version = Версія завантажувача

wizard-loading-builds = Завантаження збірок…

wizard-build-placeholder = версія (порожня = остання стабільна)

wizard-build-unavailable = Список збірки недоступний — введіть версію.

wizard-latest-stable = Остання стійкість

wizard-unstable = (нестабільний)

wizard-help = Довідка

wizard-help-title = Відкриває проект README

wizard-selected = Обрано Minecraft { $version}

wizard-pick = Оберіть версію для продовження

wizard-create-title = Створити екземпляр

wizard-creating = Створення файлу «… »

wizard-warning-icon = Інстанс створений, але піктограму не може бути застосована: { $error}

wizard-warning-group = Інстанс створений, але група не може бути встановлена: { $error}

wizard-warning-group-append = Група не може бути встановлена: { $error}

wizard-warning-mod = Інстанс створений, а { $mod } не вдалося встановити: { $error}

wizard-warning-mod-append = { $mod } неможливо установити: { $error}

wizard-platforms-aria = Джерела інстансу

wizard-custom = Користувацька

wizard-import = Імпорт

wizard-import-title = Імпортувати архів екземпляра

wizard-import-filter = Архів інстанса

wizard-import-note = Перевірте призму / MultiMC або CurseForge .zip, або .mrpack / .twpack і виберіть ім'я екземпляра і групу.

wizard-import-url = Шлях до архіву або URL-адреса

wizard-import-inspect = Оглянути

wizard-import-inspecting = Огляд сайту…

wizard-import-browse = Переглядати…

wizard-import-source-required = Спочатку виберіть архів або вставте URL-адресу.

wizard-import-preview-hint = Дослідити архів для попереднього перегляду її формату, версію Minecraft і завантажувач.

wizard-import-format-prism = Призма / МультиMC

wizard-import-format-curseforge = Кюрсідж

wizard-import-format-modrinth = Мохрінт

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Тканина

wizard-import-loader-quilt = Кільта

wizard-import-loader-forge = Кузня

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Застаріла тканина

wizard-import-loader-cleanroom = Чисті приміщення

wizard-import-loader-horizon = Горизонт

wizard-import-entries = { $count } файлів

wizard-import-overrides = { $count } замінює

wizard-import-missing-title = Моди, яким потрібні ручне завантаження

wizard-import-missing-hint = Немає налаштованого ключа API Curseorge, або автор блокує сторонні завантаження. Відкривайте кожен проект у вашому браузері та розмістіть банки у теці модів.

wizard-import-open-mod = Відкрити проект { $id}

wizard-import-required = обов’язково

wizard-import-success = Імпортовано «{ $name}».

wizard-import-missing-status = { $count } модів все ще потребують ручне завантаження.

wizard-import-finish = Закінчити

wizard-import-install = Імпортувати екземпляр

wizard-import-installing = Імпортування…

wizard-coming-soon = Чекайте вже скоро

wizard-soon = Незабаром

wizard-refresh = Оновити

wizard-refresh-versions-title = Перезавантажити список версій Minecraft

wizard-refresh-loaders-title = Перезавантажити збірку модів завантажувача

wizard-loader-none-label = Без ефекту

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Горизонт (іржавий)

wizard-unsupported-short = не підтримується

assist-minecraft-access-hint = Ядро: читання екрана та 3D навігація

assist-sound-physics-hint = Необов'язково: просторова акустика і пряме ехо

assist-echosight-hint = Субтитри прямих звукових радарів і пріоритетів

assist-subtitles-hint = Дочірні маркери прямих імен

assist-visible-sound-hint = Відображення звуку в світі

assist-soundsight-hint = Візуальна загроза кільця та посилення субтитрів

## Modrinth browser

modrinth-title = Перегляд та завантаження модів

modrinth-subtitle = Модрина · { $instance } · MC { $version }{ $loader}

modrinth-categories = Категорії

modrinth-sort = Упорядкувати

modrinth-sort-relevance = Релевантність

modrinth-sort-downloads = Найбільш завантажувані

modrinth-sort-updated = Нещодавно оновлені

modrinth-sort-newest = Найновіші

modrinth-search = Пошук модів модів одягу…

browser-search-modrinth-mod = Пошук модів модів одягу…

browser-search-modrinth-resourcepack = Пошук пакетів ресурсів Modrinth…

browser-search-modrinth-shader = Пошук у модулях…

browser-search-curseforge-mod = Пошук модів CurseForge…

browser-search-curseforge-resourcepack = Пошук пакетів ресурсів на CurseForge…

browser-search-curseforge-shader = Пошук у хустях CurseForge…

modrinth-searching = Пошук у Модиці…

modrinth-type-to-search = Введіть текст для пошуку.

modrinth-no-results = Немає модів для MC { $version }{ $loader } відповідає “{ $query}”.

modrinth-installed = встановлено

modrinth-queued = поставлено в чергу

modrinth-by = автор: { $author } · { $downloads } завантажень

modrinth-by-author = за { $author}

modrinth-download-count = { $downloads } завантажень

modrinth-unknown-author = невідомо

modrinth-select = Виберіть мод для перевірки його.

modrinth-version = Версія

modrinth-loading-versions = Завантаження версій…

modrinth-latest = Останні ({ $version})

modrinth-latest-compatible = Остання сумісність

modrinth-no-mods = Ніяких модифікацій

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] моди
    } вибрано

modrinth-clear = Очистити

modrinth-review = Переглянути та підтвердити…

modrinth-review-title = Ставка кожного з черг моду плюс його необхідні залежності для підтвердження

modrinth-filters = Фільтри

modrinth-selected-version = Обрана версія

modrinth-select-for-download = Вибрати для завантаження

modrinth-remove-from-queue = Видалити з черги

curseforge-key-required = Пошуку CurseForge потрібен ваш персональний ключ API.

curseforge-key-hint = Додайте це в Налаштуваннях → Ключі API або встановіть моди вручну: завантажте .jar у вашому браузері, а потім використовуйте Додати на вкладці Мод.

curseforge-install = Інсталювати

curseforge-installed = Встановлено { $name}.

curseforge-imported = Імпортовано { $name } у папку модів.

curseforge-blocked = Завантаження заблокованих

curseforge-fallback-title = Необхідне завантаження вручну

curseforge-fallback-desc = { $name } заблокований для прямого дистрибутиву, тому лаунчер не може завантажити його. Відкрийте у вашому браузері, щоб завантажити, а потім імпортуйте завантажений .jar.

curseforge-open-browser = Відкрити у браузері

curseforge-import-jar = Імпорт завантажених .jar…

modrinth-category-optimization = Оптимізація

modrinth-category-utility = Службові програми

modrinth-category-library = Бібліотека

modrinth-category-worldgen = Світове покоління

modrinth-category-accessibility = Доступність

modrinth-category-technology = Технологія

modrinth-category-adventure = Пригода

modrinth-category-decoration = Декорація

modrinth-category-mobs = Моби

modrinth-category-equipment = Устаткування

modrinth-category-food = Продукти харчування

modrinth-category-storage = Сховище

modrinth-category-transportation = Транспорт

modrinth-category-game-mechanics = Механіка гри

## Mod download review

review-title = Підтвердити завантаження

review-desc = Ви збираєтеся завантажити наступні моди - завантажаться тільки рядки з галочкою.

review-resolving = Розв'язування модів та їх залежностей…

review-mod = Mod

review-version = Версія

review-file = Файл

review-source = Джерело

review-size = Розмір

review-required-by = вимагається { $mods}

review-already-installed = встановлено

review-selection = ваш вибір

review-advisory = Пропущено: { $note}

review-empty = Черга пуста.

review-downloading =
    Downloading { $count } { $count ->
        [one] file
       *[other] files
    }…

review-will-download = { $selected } { $total } рядків буде завантажено

review-back = Відмінити

review-confirm = Підтвердити і завантажити

review-confirm-button = Завантажується…

review-confirm-title = Завантаження усіх вибраних файлів (SHA-1 перевірено) в папку модифікацій цієї інсталяції

review-downloaded =
    Завантажено { $count } { $count ->
        [one] файл моду
       *[other] файли модів
    }.

review-download-failed = Завантаження не вдалося: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Читаючий пакет…

install-instance-name = Назва інстансу

install-busy = Інсталяція…

install-confirm = Install Modpack

install-title-attr = Змінює завантаження пакунка та замінює його в новий екземпляр

install-files = { $count } файлів

install-downloaded-title = { $downloads } завантажено, { $overrides } замінених добутих

install-vanilla = Vanilla

install-latest-stable = (останній стабільний)

twpack-title = Import .twpack

twpack-reading = Читаючий пакет…

twpack-desc = Пакет здійснює моди, конфігурації, пакети ресурсів та пакети шейдера — ніколи не журнали, звіти про аварійне завершення роботи або інші. Кожен шлях буде перевірений перед вилученням.

twpack-import-busy = Імпортування…

twpack-import = Import .twpack

twpack-import-title = Перевіряє кожен архівний шлях, а потім виділяє його в новий екземпляр

twpack-entries = { $count } записів

## Icon picker

icons-title = Іконка інстанса

icons-close = Закрити

icons-close-aria = Закрити вибір значків

icons-sources-aria = Джерела значків

icons-tab-prism = Призма / Фрізм

icons-tab-legacy = Класика (32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Власне зображення…

icons-choose-aria = Виберіть іконку інстанса

icons-custom-desc = Виберіть PNG, JPG, SVG, WEBP або ICO з диску. Файл скопійовано у вказаний екземпляр, тому екземпляр залишається само собою.

icons-copying = Копіювання…

icons-choose-file = Виберіть файл «… »

## Accent picker

accent-builtin = вбудовані

accent-preset-title = { $name } акцент

accent-preset-aria = { $name } колір акцентів

accent-custom = Власний колір акценту

accent-hex = Максимальне значення акценту

accent-invalid = неприпустимий шістнадцятковий

accent-live = попередній перегляд

## 3D skin viewer

skin-3d-unavailable = 3D-перегляд недоступний

skin-outer-toggle = Перемкнути капелюх/жакет в шар

skin-outer = Зовнішній шар: { $state}

## Servers

servers-title = Сервери і P2P

servers-new = Новий сервер

servers-scanning = Сканування серверів…

servers-empty-title = Немає локальних серверів

servers-empty-body = Створюйте щось із майстром - ваніллу, Паперу, Пурпуру, тканина або Колодязь Пурпуровом.

server-state-running = Біг

server-state-starting = Запускається

server-state-stopping = Зупиняю

server-state-stopped = Зупинено

server-connect = Minekube підключення

server-tunnel-active = Тунель активний

server-waiting-endpoint = Очікування відповіді від кінцевої точки…

server-offline = В автономному режимі

server-copy-share = Копіювати посилання на завдання

server-start-tunnel = Почніть активувати тунель

server-reinstall-connect = (Перезавантажити )встановити плагін підключення

server-offline-notice = Оффлайн - зверніть увагу: З онлайн-режимом =false, будь-хто може підключитися, використовуючи будь-яке ім'я користувача чи UUID адміністратора.

server-install-authme = Встановити AuthMeReloaded (Рекомендується для автономних серверів)

server-graceful-stop = Мила зупинка

server-start = Старт

server-restart = Перезапустити

server-open-folder = Відкрити теку

server-edit-properties = Редагувати властивості

server-delete = Видалити

server-no-output = Ще немає виходу - запустіть сервер.

server-console-running = команда консолі…

server-console-stopped = спочатку запустити сервер

server-props-aria = Редагувати властивості сервера

server-props-title = server.properties — { $id}

server-props-saved = Властивостей збережено - перезапустіть сервер для застосування.

server-action-failed = Не вдалося виконати дію з сервером

server-save-failed = Помилка збереження

server-authme-installed = AuthMeперезавантажений до плагінів/.

server-connect-installed = Модуль Minekube Connect встановлений у плагіни / .

server-share-copied = Поділіться адресою скопійованою - надсилайте своїм друзям!

server-share-copy-failed = Не вдалося - виберіть адресу вручну.

server-delete-title = Видалити сервер?

server-delete-message = Це видаляє каталог сервера і кожен файл всередині нього.

server-created = Сервер { $name } створено.

server-orphaned-badge = Природжений (покручений)

server-kill-orphaned = Вбити благополуччя

server-connect-status-disabled = Вимкнено

server-connect-instructions = Друзі приєднуються через інтернет через адресу обміну даними на сервері — без переадресації портів. Адреса виглядає як yourname.connect.minekube.net.

server-connect-enable = Увімкнути підключення

server-connect-disable = Вимкнути підключення

server-connect-install = Встановити плагін

server-connect-remove = Видалити підключення

server-connect-enabled-toast = Minekube Connect увімкнений - плагін встановлює під час наступного запуску сервера.

server-connect-disabled-toast = Minekube Connect вимкнено.

server-connect-removed = Модуль Minekube Connect видалено.
# server control panel

servers-manage = Керування

server-tab-console = Консоль

server-tab-files = Файли

server-tab-properties = Властивості

server-tab-startup = Startup

server-tab-backups = Резервні копії

server-tab-network = Мережа

server-metric-cpu = ЦП

server-metric-memory = Пам'ять

server-metric-disk = Диск

server-metric-uptime = Час роботи

server-metric-state = Держава

server-metric-disk-hint = Загальний розмір папки сервера.

server-address-label = Адреса сервера

server-address-copied = Адреса сервера скопійована.

server-copy-address = Копіювати адресу сервера

server-props-native-hint = Нативні сервери зберігатимуть свій порт у Pumpkin.toml - тут застосовується тільки серверний порт.

server-startup-preview = Команда запуску

server-startup-memory-min = Мін. пам'ять (Міб)

server-startup-memory-max = Максимум пам'яті (Міб)

server-startup-port = Порт

server-startup-jvm-flags = Користувальницькі JVM прапори

server-startup-jvm-hint = Розділення пробілу; вставлено перед прапорцями пам'яті.

server-startup-java = Java runtime

server-startup-java-hint = Пустий набір обирає найбільш автоматично виявлений runtime для версії сервера.

server-startup-eula = Автоматично приймати ліцензійні угоди

server-startup-eula-hint = Записує eula=true на початку; вимкнути приймання до розгляду, поки не відредагуєте eula.txt.

server-startup-running-block = Зупинити сервер перед редагуванням його запуску.

server-startup-saved = Запуск збережений — застосовується під час наступного запуску.

server-files-name = Ім'я

server-files-size = Розмір

server-files-modified = Змінено

server-files-new-folder = Нова папка

server-files-folder-name = Ім'я папки

server-files-folder-created = Теку створено.

server-files-upload = Завантажити файли

server-files-uploaded = { $count } файлів завантажено.

server-files-archive = Архівувати вибране

server-files-archived = Архівовано до { $name}

server-files-delete-selected = Видалити вибране

server-files-delete-confirm = Видалити { $count } вибраних записів?

server-files-deleted = { $count } елементів видалені.

server-files-not-editable = Тут можуть бути відредаговані тільки текстові конфігурації - використовуйте відкриту теку для інших файлів.

server-files-empty = Ця папка порожня.

server-files-editor-title = Текстовий редактор

server-files-unsaved = Незбережені зміни

server-files-discard = Відкинути

server-files-saved = Файл збережено.

server-backups-desc = Резервний архів архівів світу і ідентифікації налаштовані в папку резервних копій серверів.

server-backups-create = Створити резервну копію

server-backups-created = Створений

server-backups-created-toast = Резервна копія створена.

server-backups-empty = Резервних копій поки немає.

server-backups-restore = Відновити резервну копію?

server-backups-restore-confirm = Відновити { $name } над поточними файлами сервера?

server-backups-restored = Відновлено резервну копію — перезапустіть сервер для застосування.

server-backups-delete-confirm = Видалити { $name}?

server-network-connect-desc = Minekube Connect дає цьому серверу загальнодоступну адресу. Увімкніть його у майстра розробників.

## New server wizard

newserver-title = Новий сервер

newserver-aria = Новий сервер

newserver-step1 = Виберіть серверне програмне забезпечення.

newserver-checking = Перевірка доступних версій…

newserver-cpu = Мета хоста: { $target } - нативні збірки з'єднані з ним ({ $label}).

newserver-step2 = Виберіть версію для { $software}.

newserver-fetching = Отримання версій…

newserver-step3 = Назва, порт і пам'ять.

newserver-name = Ім'я сервера

newserver-name-placeholder = Мій сервер

newserver-port = Порт

newserver-memory = Пам'ять: { $min }-{ $max } MiB

newserver-max-below-min = Максимум пам'яті нижче хв. - пропущений прапор .

newserver-step4 = Хто може зв'язатися з сервером?

newserver-local = Лише локально

newserver-local-desc = LAN та localhost - немає тунелю.

newserver-connect = Увімкнути Minekube Connect

newserver-connect-desc = Друзі приєднуються через інтернет без пересилки портів (connect.minekube.com).

newserver-offline = Офлайн режим (онлайн-режим=false)

newserver-offline-desc = Дозволяє тріскати або сторонні клієнти. TwilightMC рекомендує AuthMeReloaded для цих серверів.

newserver-offline-warning = Оффлайн - Зауваження: З online-mode=false, кожен може підключитися з використанням будь-якого імені користувача або логічного інтерфейсу адміністратора. Ви можете натиснути кнопку "AuthMeперезавантажити" з карти серверу.

newserver-create = Створити сервер

newserver-creating = Створення файлу «… »

newserver-next-networking = Далі: Мережа

newserver-next = Уперед

newserver-back = Відмінити

software-paper-note = Високопродуктивний сервер Bukkit

software-purpur-note = Паперовий форк, максимальна здатність конфігурації

software-vanilla-note = Офіційний сервер Mojang

software-fabric-note = Легкий завантажувач модів

software-pumpkin-note = Рідний сервер з кількома потоками

software-velocity-note = Сучасний проксі (без світу)

software-forge-note = Завантажувач модів - автовстановлення

software-neoforge-note = Завантажувач модів, автоматичне встановлення

software-steel-note = Рідний сервер, автоматичне завантаження

## BareBones gate

barebones-title = Потрібен шаблон BareBones

barebones-aria = Потрібен шаблон BareBones

barebones-message = CleanroomMC потребує модів BareBones (Cleanroom) (трубка, MixinBooter, Configtime Anyar Legacy) для завантаження 1.12.2 безпечно.

barebones-install = Встановити моди ядра з Modrinth - ключ не потрібен

barebones-install-note = Fugue, MixinBooter, ConfigAnytime для 1.12.2 (forge)

barebones-import = Імпортувати завантажений файл .zip…

barebones-import-note = zip з пакунку CurseForge (manifest.json + overrides/)

barebones-open = Відкрити шаблон BareBones на CurseForge

barebones-open-note = Завантажте zip, а потім імпортуйте його вище

barebones-scalar = Скальяр - це лише CurseForge-only: 1-клік встановить обкладинку інших трьох воріт без неї.

barebones-close = Закрити

barebones-launch = Запустіть 1.12.2

barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Складова спадщина - це лише Курсефорг і пропущена — ворота задоволені без неї. Імпортуйте повний Zip-BareBones , якщо ви також хочете її.

barebones-imported =
    Імпортовано { $name } { $version }: { $count } { $count ->
        [one] перевизначити файл
       *[other] перевизначити файли
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listed mod file was
       *[other] listed mod files were
    } not downloaded — add a CurseForge API key in Settings > API Keys to fetch them automatically.

barebones-import-filter = Програма modpack CurseForge

barebones-import-title = Імпорт архіву modpack з CurseForge

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Кинути .mrpack або .twpack тут

install-modpack-or-paste = або вставте свій шлях / URL нижче

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = Інсталяція…

install-modpack-install = Встановити .mrpack

delete-title = Видалити екземпляр

delete-body = Видалити { $name } та всі його ігрові файли?

delete-move-trash = Перемістити у Кошик

delete-move-trash-title = Перемістити папку в .twilight-сміття поруч з кореневим екземпляром

delete-permanently = Остаточно видалити

delete-permanently-title = Остаточно видаляє цей екземплярський каталог

prompt-rename-title = Перейменувати екземпляр

prompt-rename-message = Виберіть нове ім'я дисплея для { $name}.

prompt-rename-placeholder = Назва інстансу

prompt-rename-confirm = Перейменувати

dialog-export-instance = Експортуючий екземпляр

dialog-export-twpack = Експортувати екземпляр .twpack

dialog-export-zip = Експортувати екземпляр як .zip

filter-zip-archive = Архів Zip

filter-twilight-pack = Сутінковий пакет

filter-images = Малюнки

filter-mods = Модифікації

edit-add-mods-title = Додати моди

dev-warning-banner = Непідтримуваний / Режим розробника: непідписані розробники збірки, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, і --developer-single-player не підтримується і може зіпсувати світи або скасувати збереження.

dev-copy-command-unredacted = Скопіювати невгамовну команду запуску (містить токени)

dev-copied-command-unredacted = Не скопійована команда запуску. Тримайте її приватною.

dev-unredacted-warning = Ця команда містить маркери сесії наживо. Скопіюйте тільки для локального налагодження і ніколи не діліться ним.

dev-provenance = Провенанс

settings-dev-horizon = Прапори розробника горизонтів

settings-dev-horizon-desc = Ці прапори впливають лише на горизонтальні (нативні Rust), і вставляються лише під час увімкненого режиму розробника.

settings-dev-horizon-offline = Установка HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (збірка з джерела / без підписання)

settings-dev-horizon-single-player = Просити - одного гравця розробника

settings-dev-horizon-allow-unsigned = Дозволити непідписані або локальні двійкові файли з горизонту для збірки

settings-dev-rss = Launcher процес RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Фази останнього запуску

settings-dev-phase-preflight = Попереднє світло

settings-dev-phase-assets = Вкладення

settings-dev-phase-natives = Девативи

settings-dev-phase-spawn = Спавн

settings-dev-phase-total = Загальна сума замовлення

settings-dev-ms = { $value } мс

settings-dev-no-launch = Не вимірюється запуск.

settings-dev-history = Історія запуску розробників

settings-dev-history-desc = Обмежений журнал походження для запуску, зроблених в режимі розробника.

settings-dev-history-clear = Вичистити історію

settings-dev-history-clear-confirm = Очистити всі записані запуски розробника?

settings-dev-history-cleared = Історію запуску розробника очищено.

settings-dev-history-empty = Відсутні запуски розробника.

settings-dev-history-flags = Прапори

settings-dev-config-redacted = Конфіденційні ключі і токени автоматично червоні.

dev-mode-tap-hint = Натисніть { $remaining } більше разів, щоб розблокувати режим розробника.

dev-mode-disabled = Режим розробника вимкнено.

dev-mode-active = Режим розробника

dev-mode-badge = Розробник

settings-dev-master = Увімкнути режим розробника додатків

settings-dev-master-desc = Майстерний перемикач для діагностики, прапори налагодження і центри розробника. Вимкнення його приховує кожен інструмент розробника негайно.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Робочий простір v{ $version}

about-host = Хост { $os } / { $arch}

about-updates-title = Оновлення

about-updates-desc = Оновлення завжди є вашим вибором: TwilightMC ніколи не публікує сервер у фоновому режимі або не встановлює нічого без вашого кліку.

about-updates-deferred = Вручну, канал показує кнопку "Перевіряти оновлення" на графіку перед бета-версії. До цього часу використовуйте сторінку релізів для перегляду тегів та контрольних сум.

about-update-channel = Канал оновлень

about-update-check = Перевірити наявність оновлень

about-update-checking = Checking GitHub Releases…

about-update-current = Поточна версія: { $version}

about-update-latest = Останній в { $channel }: { $tag}

about-update-newer = Доступний новіший реліз.

about-update-current-ok = Ви знаходитесь в курсі цього каналу.

about-update-open = Відкрити сторінку випуску

about-update-notes = Примітки до випуску

about-update-error = Не вдалося перевірити оновлення: { $error}

about-update-checksums = Перевірити checksums.sha256 перед запуском будь-якої завантаженої збірки.

about-channels-title = Огляд каналів

about-channel-stable = Стабільний

about-channel-stable-desc = Звільнені релізи; помилки ремонтують землю лише на найновішому нестабільному мінорі.

about-channel-star = Зірка (бета)

about-channel-star-desc = Повний вклад заморозить з бета-гілки, там лише виправлення помилок та полірування землі.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Швидко змінити кнопки попереднього перегляду; формати та прапори можуть змінюватися між версіями.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Побутова збірка з материка, замінюється кожен push, ніколи не пропатчена.

about-ecosystem-title = Екосистема та підтримка

about-link-issues = Повідомити про помилку

about-link-crowdin = Переклади Crowdin

about-link-cas = twilight-cas на crates.io

about-link-discord = Спільнота Discord

about-support-title = Добровільна підтримка

about-support-desc = TwilightMC є безкоштовним без реклами, без реклами: косметичні вправи ніколи не продаються. внески Ko-fi є добровільним і спрямовані до майбутніх витрат на підписання коду.

about-security-title = Безпека та ліцензування

about-security-desc = Бінарні файли є непідписаними. Перевір завантаження на контрольні суми.sha256 і відтворює їх з публічних дій GitHub GitHub до виконання.

about-license-desc = Ліцензування на кілька рівень: утиліта (разом із скрізь) є Apache-2.0; лаунчер та скриня програми - AGPL-3.0-або-3.0-або пізніше.

about-credits-desc = Облікові дані: Призм Launcher, FreesmLauncher, Modrinth, Horizon, Catppucin та Twitter Twemoji (CC-BY 4.0); дякуємо cheryy_on_top та mimoji для Blind/Deaf Спец. натхнення.

about-credits-discord = Диванний Discord

## Java auto-download

settings-java-autodownload-title = Автозавантаження Java

settings-java-autodownload-desc = Завантажте перевірений JDK/JRE з офіційних постачальників у папку налаштованого середовища Java. Випущення контрольних сум будуть перевірені перед вилученням.

java-download-major = Версія Java

java-download-action = Звантажити і Встановити

java-download-working = Завантаження Java { $major}.

java-download-done = Встановлена Java { $major }: { $path}

java-download-error = Завантаження не вдалося: { $error}

## Launcher Home

settings-crash-title = Анонімні звіти про збої

settings-crash-desc = Вимкнено за замовчуванням. Нічого не зібрано або надіслано у фоновому режимі. Крах відкриває попередній перегляд червоного звіту і ви вирішуєте чи скопіювати його, відкрити помилку чи надіслати її.

settings-crash-enabled = Увімкнути попередній перегляд звіту про помилки

settings-crash-prompt = Запитувати перед надсиланням звіту про збій

settings-crash-endpoint = Кінцева точка звіту

settings-crash-endpoint-hint = Необов'язкова кінцева точка HTTPS, що використовується кнопкою відправлення.

settings-crash-saved = Налаштування звіту про збої збережено.

crash-title = Звіт про падіння (анонімно)

crash-warning = Перегляньте усі наступні рядки. Нічого не надсилається, доки ви не натиснете Надіслати.

crash-no-endpoint = Немає налаштованої кінцевої точки - скопіюйте звіт або відкрийте проблему.

crash-disable = Не запитувати знову

crash-copy = Копіювати звіт

crash-copied = Скопійовано до буфера обміну.

crash-issues = Відкрити баг-трекер

crash-send = Надіслати звіт

## Developer debug protocol

crash-sending = Надсилання…

crash-sent = Звіт надіслано.

crash-error = Відправити не вдалося: { $error}

crash-close = Закрити

header-back-home = На головну

nav-back-home-title = Повернутися на головну

client-oneclient-attribution = Спільнота modpack від Polyfrost • Зроблено за допомогою Modrinth

client-oneclient-attribution-polyfrost = Спільнота модпак з Поліморозу • Завантажено з Polyfrost CDN

client-oneclient-mc-version = Версія Minecraft

client-oneclient-fetching = Отримання версій OneClient…

client-oneclient-fetching-detail = Читання підписаного каталогу з Modrinth

client-oneclient-refresh = Оновити каталог OneClient

client-oneclient-empty = Наразі немає доступних версій для Oneклієнтів.

client-oneclient-install = Встановити та запустити

client-oneclient-installing = Інсталяція…

client-oneclient-update = Оновити та запустити

client-oneclient-installed = Встановлено { $name}

client-twilightmc-client-title = TwilightMC Client Modpack

client-twilightmc-client-desc = Офіційний набір Vanilla+ оптимізація і HUD

client-twilightmc-client-coming-soon = Скоро

## Accounts

settings-wallpaper = Шпалери

settings-wallpaper-desc = Показувати фон за лаунчем: вибрати комплектовану сцену або використовувати власне зображення.

settings-wallpaper-none = Без шпалер

settings-wallpaper-custom = Користувацьке зображення

settings-wallpaper-choose-image = Вибрати зображення

settings-wallpaper-remove = Вилучити шпалери

settings-wallpaper-dim = Інтенсивність перекриття

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Сутінки

settings-wallpaper-preset-ocean = Океан

settings-wallpaper-preset-forest = Форест

settings-emoji-pack = Emoji пакет

settings-emoji-pack-desc = Фотографії використовуються для емодзі через лаунчер. Відсутні гліфи повертаються до Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Налаштування твітів Twitter — типова

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Google artwork - тонкий колір

emoji-pack-fluent-3d = Рівна 3D

emoji-pack-hint-fluent-3d = Microsoft artwork - глосарій 3D

emoji-pack-fluent-color = Колір рідини

emoji-pack-hint-fluent-color = Microsoft art · тонкий колір

emoji-pack-fluent-flat = Флуент

emoji-pack-hint-fluent-flat = Microsoft artwork - мінімальна плоска

emoji-pack-fluent-high-contrast = Висока контрастність

emoji-pack-hint-fluent-high-contrast = Microsoft artwork - · смілива контрастність

cas-stats-reflinks = Посилання : { $count}

cas-stats-hardlinks = Жорсткі посилання: { $count}

cas-stats-junctions = Поєднання: { $count}

cas-stats-symlinks = Посилання на символи: { $count}

cas-stats-copies = Копії: { $count}

server-tab-overview = Перегляд попереднього контакту

server-tab-analytics = Аналітика

server-tab-filesystem = Файлова система

server-tab-snapshots = Знімки

server-tab-schedules = Розклади

server-tab-resources = Ресурси

server-tab-settings = Налаштування

server-tab-activity = Активність

server-overview-loader = Завантажувач

server-overview-software = Програмне забезпечення

server-overview-version = Версія

server-overview-java = Java runtime

server-overview-java-auto = Автовизначення

server-overview-port = Порт

server-overview-disk-of = { $total}

server-overview-recent = Остання активність

server-overview-no-activity = Ще не записано жодної діяльності.

server-analytics-desc = Живі зразки поки працює сервера; історія зберігається для цього сеансу.

server-analytics-cpu = ЦП

server-analytics-memory = Пам'ять (Міб)

server-analytics-disk = Диск

server-analytics-uptime = Час роботи

server-analytics-samples = { $count } зразків

server-analytics-avg = сварка

server-analytics-peak = пік

server-analytics-session = сесія

server-analytics-empty-title = Поки що немає зразків

server-analytics-empty = Запустіть сервер, щоб зібрати живий процесор, пам'ять, диск та оптимізацію.

server-snapshots-desc = Легкий `знімки/` під час створення знімків (версія, часова мітка, note, diff); відмінне від `backups/`.

server-snapshots-create = Створити знімок

server-snapshots-created-toast = Знімок створено.

server-snapshots-empty = Поки що немає знімків.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Відновити { $name } над поточними файлами сервера?

server-snapshots-restored = Знімок відновлено — перезапустіть сервер для застосування.

server-snapshots-delete-confirm = Видалити { $name}?

server-schedules-desc = Повторювані завдання, які запускається під час роботи сервера.

server-schedules-add = Додати розклад

server-schedules-empty = Поки що немає розкладів.

server-schedules-action = Дія

server-schedules-command = Надіслати консольну команду

server-schedules-snapshot = Створити знімок

server-schedules-restart = Перезапустити сервер

server-schedules-command-label = Консольна команда

server-schedules-interval = Кожні (секунди)

server-schedules-interval-hint = Мінімум 10 секунд.

server-schedules-enabled = Увімкнено

server-schedules-run-now = Запустити зараз

server-schedules-executed = Заплановано виконано.

server-schedules-created = Розклад доданий.

server-schedules-deleted = Розклад видалено.

server-schedules-needs-command = Введіть команду консолі для відправки.

server-schedules-never = Ніколи

server-schedules-on = Увімк

server-schedules-off = Вимкнено

server-schedules-toggle = Перемкнути цей розклад

server-schedules-delete-confirm = Видалити { $action } розклад?

server-schedules-col-action = Дія

server-schedules-col-interval = Проміжок

server-schedules-col-last = Останній запуск

server-schedules-col-state = Держава

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Планування вогню тільки під час роботи сервера.

server-resources-desc = Візуальна конфігурація сервера і встановлені плагіни/моди.

server-resources-config = Конфігурація сервера

server-resources-port = Порт

server-resources-max-players = Максимум гравців

server-resources-motd = МОТР

server-resources-difficulty = Складність

server-resources-gamemode = Ігровий режим

server-resources-online-mode = Онлайн режим

server-resources-online-hint = Онлайн режим відхиляє неавторизованих клієнтів. Вимкнення його потребує AuthMeReloaded.

server-resources-saved = Конфігурацію збережено — перезапустіть сервер для застосування.

server-resources-content = Плагіни та моди

server-resources-content-empty = Відсутній .jar файл.

server-resources-content-hint = Переключіть баночку для включення або відключення її; імпортувати реальні банки, щоб додати вміст.

server-resources-import = Імпортувати .jar

server-resources-imported = { $count } барах(ів) імпортовано.

server-resources-enabled = Увімкнено

server-resources-disabled = Вимкнено

server-resources-folder = Тека

server-settings-identity = Ідентичність сервера

server-settings-name = Ім'я сервера

server-settings-name-hint = Перейменування ходів до папки сервера — спочатку зупиніть сервер.

server-settings-rename = Перейменувати

server-settings-renamed = Сервер перейменовано.

server-settings-maintenance = Ремонт

server-settings-auto-eula = Автоматично приймати ліцензійні угоди

server-settings-auto-eula-hint = Запис eula=true при кожному запуску.

server-settings-orphan-none = Немає сиротинних процесів.

server-settings-orphan-clean = Очистити сироту

server-settings-danger = Небезпечна зона

server-settings-delete-hint = Видаляє каталог сервера і кожен файл всередині нього.

server-activity-desc = Журнал аудиту дій запуску для цього сервера (останні 200 записів).

server-activity-empty = Ще не записано жодної діяльності.

server-activity-col-time = Час

server-activity-col-event = Подія

server-activity-col-detail = Докладно

server-activity-refresh = Оновити

server-activity-started = Сервер запущено

server-activity-stopped = Сервер зупинено

server-activity-killed = Сервер зупинено

server-activity-orphan_cleaned = Сирота очищені

server-activity-command = Команду надіслано

server-activity-snapshot_created = Знімок створено

server-activity-snapshot_restored = Знімок відновлено

server-activity-file_modified = Файл змінено

server-activity-file_uploaded = Файл завантажено

server-activity-schedule_executed = Розклад виконано

server-activity-schedule_failed = Помилка розкладу

server-activity-renamed = Сервер перейменовано

server-activity-eula = Налаштування EULA змінено

about-link-tangled = Віддзеркалення під час перегляду (лише для читання)

about-credits-emoji = Emoji artwork: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) та Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Автоматично завантажити Java...

java-download-vendor = Постачальник

java-download-image-type = Тип пакету

nav-home = Домашній екран

page-home-title = Домашній екран

page-home-subtitle = Ваша бібліотека на перший погляд

home-eyebrow = Пусник TwilightMC

home-welcome = Ласкаво просимо, { $name}

home-welcome-guest = Ласкаво просимо до TwilightMC

home-resume-hint = Ваша остання сесія: { $name}

home-resume-empty = Виберіть екземпляр, щоб почати грати

home-resume-title = Запустити останній запущений екземпляр

home-resume = Відновити останній зіграний

home-recent = Назад

home-open-library = Відкрити бібліотеку

home-play = Відтворити

home-open = Відкриті

home-open-title = Відкрити папку інстанса

home-never-played = Ніколи не грали

home-playtime-minutes = { $count } хвилин зіграно

home-playtime-hours = { $count } год зіграно

home-no-recent = Ще немає жодного нещодавно відтвореного екземпляра. Додайте його з бібліотеки, щоб почати.

home-discover = Відкрийте на Модриті

home-discover-desc = Популярні проекти спільнот отримували за попит. Без реклами, без спонсорів.

home-filter-mods = Модифікації

home-filter-modpacks = Модпаки

home-discover-loading = Завантаження проектів…

home-discover-offline = Офлайн — Монапитись не вдалося дістатися.

home-discover-empty = Нічого не тренувалося прямо зараз.

home-retry = Повторити спробу

home-install = Інсталювати

home-installed = Встановлено { $name}

home-need-instance = Спочатку створіть екземпляр, а потім встановіть моди з Home.

home-view-project = Дивитись

home-system = Знімок системи

home-servers-card = Сервери і P2P

home-servers-card-desc = Керуйте вашими серверами та з’єднаннями з учасниками

home-cas-card = CAS простір збережено

home-cas-card-desc = { $size } у спільному магазині посилань

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Режим розробника. Тільки ці кінцеві точки розкривають стан локального лаунчера - прив'яжіть їх до localhost і вимагають ключ API перед їх розкриттям в будь-якому місці.

settings-dev-debug-http-plain-warning = Простий HTTP: трафік не зашифрований.

settings-dev-debug-no-auth-warning = Ключ API не встановлено: кожен локальний абонент довірений.

settings-dev-debug-http-enabled = Увімкнути кінцеву точку налагодження HTTP

settings-dev-debug-protocol-port = Порт

settings-dev-debug-http-tls = Використовувати TLS

settings-dev-debug-http-bind = За замовчуванням - 127.0.1.

settings-dev-debug-mcp-enabled = Увімкнути кінцеву точку MCP

settings-dev-debug-mcp-port = MCP-порт

settings-dev-debug-mcp-bind = За замовчуванням - 127.0.1.

settings-dev-debug-require-key = Вимагати ключ API

settings-dev-debug-no-key = Немає створених ключів

settings-dev-debug-generate-key = Згенерувати ключ

settings-dev-debug-clear-key = Очистити

settings-dev-debug-copy-key = Копія

settings-dev-debug-cert = Сертифікат

settings-dev-debug-cert-pending = ще не згенеровано

settings-dev-debug-copy-cert = Копіювати шлях

settings-dev-debug-scopes = Зчитати область видимості

settings-dev-debug-copy-mcp = Копіювати налаштування MCP

settings-dev-debug-protocol-refresh = Оновити

settings-dev-debug-protocol-export = Експортувати трасування

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Ви ще не захопили події зневадження.

settings-dev-debug-key-generated = Створено ключ API.

settings-dev-debug-copied = Скопійовано до буфера обміну.

## Packs

packs-delete-title = Видалити { $name}

wizard-modrinth-packs = Моддапс Модапс

wizard-modrinth-search = Пошук модпаків Modrinth…

wizard-technic-packs = Технічні Модпаки

wizard-technic-search = Пошук Технічних модпак…

wizard-atlauncher-packs = Аптечки ATLauncher

wizard-atlauncher-search = Пошук в modpacks ATLauncher…

wizard-atlauncher-loading = Завантаження modpacks ATLauncher…

wizard-atlauncher-empty = Немає modpacks ATLauncher підходить для цього пошуку.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Нагодуйте звіра

wizard-ftb-import-only = Пакети FTB імпортуються. Завантажте пакет з програмою FTB або через канал збуту. Емм, а потім імпорт архіву тут. TwilightMC не використовує ключ API FTB.

wizard-ftb-import-action = Імпорт пакунка FTB

wizard-pack-version = Версія

wizard-pack-install = Інсталювати

wizard-pack-installing = Інсталяція…

settings-services-pastebin = Служба Pastebin

settings-services-pastebin-desc = Необов'язковий лог / звіт про аварійне завантаження та спільний доступ. Тип, базовий URL та маркер постійно; базовий URL використовує стандартну інформацію.

settings-pastebin-type = Вставте тип сервісу

settings-pastebin-base-url = Базова URL-адреса

settings-pastebin-token = API token

settings-pastebin-token-placeholder = необов'язково

settings-services-servers = Сервіс-сервери

settings-metadata-server = Сервер метаданих

settings-metadata-server-desc = Користувацька URL-адреса бази Meta v1, порожня = типовий Mojang/Prism/Freesm помилка ланцюжка.

settings-assets-server = Сервер медіафайлів

settings-fml-libraries-server = Застарілий сервер FML бібліотеки

settings-fml-libraries-server-desc = Користувальницькі старі бібліотеки Forge/FML (Minecraft 1.5.2 або більш рання); пустим = за замовчуванням.

settings-user-agent = Ідентифікатор браузера

settings-use-default = Використовувати за замовчуванням

settings-services-api-keys = Ключі API

settings-msa-client-id = Автентифікація Microsoft (клієнт MSA ID)

settings-msa-client-id-desc = Користувацькі override; порожні = вбудовані налаштування за замовчуванням.

settings-modrinth-token = Наземний (Токен Модрі)

settings-modrinth-token-placeholder = необов'язковий особистий токен

settings-modrinth-token-desc = Додатковий персональний токен, прикріплений через Авторизацію при налаштуванні; порожній = ключово. Ніколи більше не показується після збереження.

settings-technic-key = Техніка (позначка API / Ключ платформи)

settings-technic-api-base = Технічна базова URL-адреса API

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Сервіси збережено.

wizard-curseforge-packs = Набори CurseForge

wizard-curseforge-search = Пошук модпак CurseForge…

wizard-curseforge-keyless = CurseForge потребує ключ API і включена інтеграція. Налаштуйте його в меню Налаштування -> Services -> API Keys -> CurseForge.

wizard-curseforge-manual-fallback = Відкрити в браузері, щоб завантажити вручну

worlds-browse-curseforge = Перегляд світів CurseForge

worlds-curseforge-title = Світи CurseForge

worlds-curseforge-notice = Світ CurseForge потребує, щоб CurseForge включив + ключ API. Якщо світ заблоковано для дистрибуції, відкрийте його у вашому браузері та імпортуйте вручну.

worlds-curseforge-install = Інсталювати

worlds-curseforge-blocked = Заблоковано для розподілу

worlds-curseforge-installed = Світ CurseForge встановлений.

settings-pastebin-type-custom = Користувацька

platform-custom = Користувацька

platform-import = Імпорт

platform-atlauncher = Кнайпер

platform-curseforge = Кюрсідж

platform-ftb = FTB

platform-modrinth = Мохрінт

platform-technic = Техніка

loader-none = Без ефекту

loader-neoforge = NeoForge

loader-forge = Кузня

loader-fabric = Тканина

loader-quilt = Кільта

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Чисті приміщення

loader-legacy-fabric = Застаріла тканина

loader-horizon = Горизонт (іржавий)

browse-search-worlds-curseforge = Пошук світу з CurseForge

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Тільки завантажувані

browse-worlds-no-downloadable = Немає доступних світів, що відповідають цьому фільтру.

browse-worlds-searching = Пошук в CurseForge.

browse-worlds-files-loading = Завантаження файлів світу.

browse-worlds-select = Оберіть світ, щоб оглянути його.

browse-worlds-files-empty = Немає файлів, перерахованих для цього світу.

browse-worlds-file-version = Файл світу

browse-worlds-download-install = Завантажити та встановити світ

browse-worlds-installing = Світ встановлення.

browse-worlds-blocked-fallback = Цей світ заблоковано для розподілу. Відкрийте сторінку CurseForge у вашому браузері, щоб завантажити його вручну.

browse-worlds-open-page = Відкрити сторінку CurseForge

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Заблоковано для розподілу

download-stage-downloading = Завантажується

download-stage-installing = Встановлення

download-stage-resolving = Вирішено

download-stage-extracting = Видобування

edit-components-loader-version = Версія завантажувача: { $version}

edit-components-loader-latest = остання стійка

edit-loader-title = Змінити режим завантажувача

edit-loader-desc = Оновлює метадані цього інстансу. Завантажувальні артефакти завантажуються при запуску; зараз відсутні файли.

edit-loader-horizon-note = Горизонт - це рідна рушія іржі, тому його не можна перемкнути звідси.

edit-select-loader = Mod loader

edit-loader-version = Завантажувач версії (порожній = останній стабільний)

edit-loader-save = Застосувати завантажувач

edit-loader-saving = Застосовування.

edit-loader-saved = Завантажувач модів оновлено.

edit-vanilla-title = Не встановлено завантаження моду

edit-vanilla-desc = Ваніль і Горизонтні екземпляри не можуть запускати моди. Встановіть Fabric, Quilt, Forge, NeoForge або інший підтримуваний завантажувач у компонентах версії, а потім повертайтесь щоб додати моди.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Встановити завантажувач модів перед завантаженням модів.

edit-show-incompatible = Показувати несумісні

edit-sort-enabled = Увімкнено

edit-sort-name = Ім'я

edit-sort-version = Версія

edit-sort-size = Розмір

edit-sort-modified = Змінено

edit-mods-no-match = Не встановлені моди, що відповідають цьому фільтру.

edit-mod-actions = Дії

edit-mod-details = Mod details

edit-mod-enabled = Увімкнено

edit-mod-disabled = Вимкнено

edit-mod-description-empty = Метадані цього мода не містить опису.

edit-mod-mc-version = Майнкрафт

edit-mod-filename = Файл

edit-mod-incompatible-badge = Несумісно

edit-mod-incompatible-version = Ця модифікація не була побудована для Minecraft { $version}.

edit-select-mod-hint = Виберіть мод щоб оглянути його метадані та включити, вимкнути чи видалити його.

edit-view-configs = Перегляд конфігурацій

edit-view-configs-title = Відкриває папку конфігурації інстанса

mod-show-incompatible = Показувати несумісні

mod-incompatible = Несумісно

mod-incompatible-title = Несумісна версія

mod-incompatible-confirm = Ця версія не відповідає версії Minecraft або завантажувач. Встановити її все одно?

mod-install-anyway = Встановити у будь-якому разі
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Деякі моди не могли завантажуватися автоматично

curse-blocked-explain = Ці CurseForge моди заблоковані для стороннього розподілу або не можуть бути вирішені. Завантажте їх у вашому браузері, а потім TwilightMC встановить, відповідні jars в minecraft/mods автоматично.

curse-blocked-mod-name = Mod

curse-blocked-open = Відкриті

curse-blocked-open-all = Відкрити все

curse-blocked-downloads-watcher = Перегляд теки для завантажень, для їх відповідності .jar

curse-blocked-watching = Перегляд завантажень

curse-blocked-installed = Встановлено

curse-blocked-still-missing = Не вистачає

curse-blocked-exact-url = Точний URL завантаження
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Дані безпеки по Modgrade

modgrade-view-page = Переглянути в Модграді

modgrade-confirmed-malware = Підтверджені шкідливі програми

modgrade-warning = Попередження безпеки

modgrade-blocked-download = Завантаження заблоковано: підтверджено на цій платформі

modgrade-not-checked = Не перевірено

modgrade-offline = В автономному режимі: використовується кешовані дані безпеки

modgrade-feed-enabled = Стрічка шкідливих програм (offline, zero-telemetry)

modgrade-live-lookup-enabled = Модульне фільтрування проекту (opt-in)

modgrade-settings-section = Модградна безпека

settings-instances-source = Джерело каталогу інстанса

settings-instances-source-twilightmc = Каталог TwilightMC

settings-instances-source-prism = Prism / MultiMC каталог

settings-instances-source-freesm = Каталог Freesm

settings-instances-source-auto = Авто (віддавати перевагу призма/Вільним)

dialog-export-mrpack = Експорт модоїв пакет

filter-mrpack = Наземний пакет (.mrpack)

edit-export-mrpack = Експортувати .mrpack

settings-unlocked-secrets = Секрети розблоковано

settings-unlocked-secrets-desc = Секретні теми, які ви виявили.

settings-secret-theme = Секретна тема

easter-egg-unlocked = Секретна тема розблокована: { $name}

badapple-title = Поганий Apple!!

badapple-play = Відтворити

badapple-pause = Пауза

badapple-reset = Reset

badapple-close = Закрити

badapple-canvas-label = Помилкова анімація силуету Apple

badapple-note = Монохромна силуетна данина. Відсутність аудіо.

theme-preset-christmas-dark = Різдвяна темрява

theme-preset-christmas-light = Різдвяний світильник

settings-seasonal-theme = Сезонна тема (автоматично Різдво у грусні)

settings-seasonal-theme-desc = Автоматично переключитися на Різдвяну Темну або Світлу протягом грудня.

settings-seasonal-enabled = Seasonal theme увімкнено.

settings-seasonal-disabled = Сезонна тема вимкнена.

settings-december-banner = Грудень - спробуйте Різдвяні / світло?

settings-december-apply = Застосувати Різдвяну тему

settings-december-dismiss = Відхилити
# Version Components (Prism-style component stack)

vc-loading = Завантаження компонентів.

vc-filter-placeholder = Фільтр компонентів.

vc-col-name = Ім'я

vc-col-version = Версія

vc-col-type = Тип

vc-kind-minecraft = Майнкрафт

vc-kind-loader = Mod Loader

vc-kind-intermediary = Проміжне зіставлення

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Користувацька

vc-badge-custom = Користувацька

vc-badge-disabled = Вимкнено

vc-toggle-enabled = Увімкнути або вимкнути

vc-saved = Компонент збережено.

vc-removed = Компонент видалено.

vc-customized = Компонент налаштований в локальний патч.

vc-reverted = Локальний патч відновлено.

vc-version-changed = Версія задається { $version}.

vc-patch-saved = Патч збережено.

vc-added = Компонент додано.

vc-jarmod-added = Додано Jar mod

vc-install-loader = Встановити завантажувач...

vc-change-version = Змінити версію...

vc-move-up = Підняти вгору

vc-move-down = Донизу

vc-remove = Видалити

vc-customize = Налаштовувати

vc-revert = Відмінити

vc-edit-json = Редагувати JSON...

vc-add-empty = Додати порожнього...

vc-add-jarmod = Додати в Minecraft.jar...

vc-download-all = Завантажити все

vc-reload = Reload

vc-apply = Прийняти

vc-add = Додати

vc-loader-installed = Завантажувач встановлено.

vc-loader-note = Підбір проміжних зіставлень і LWJGL додається автоматично при потребі.

vc-mapping-version = Проміжна версія (порожня = відповідає Minecraft)

vc-mapping-version-hint = матч із Minecraft

vc-change-version-title = Змінити версію: { $name}

vc-version-search = Пошук версій.

vc-version-manual = Або введіть версію вручну.

vc-no-versions = Версій не знайдено.

vc-type-release = Звільнити

vc-type-snapshot = Snapshot

vc-type-old-beta = Старий Бета

vc-type-old-alpha = Стара Альфа

vc-recommended = рекомендовано

vc-detail-kind = Тип

vc-detail-local-patch = Локальний патч

vc-detail-requires = Вимагає

vc-edit-json-hint = Редагування локального patches/<uid>.json перевизначення неможливе. UID неможливо змінити.

vc-empty-name = Назва компонента

vc-download-all-done = Обрано { $count } компонентів.

vc-detail-provenance = Провенанс

vc-provenance-upstream = Мета Upstream

vc-detail-conflicts = Конфлікти

common-copied = Скопійовано

server-copy-failed = Не вдалося скопіювати

server-state-crashed = Аварійне завершення роботи

server-section-minecraft = Майнкрафт

server-tab-software = Програмне забезпечення

server-tab-plugins = Плагіни

server-address = Адреса сервера

server-backups-open = Відкриті

server-snapshots-note = Примітка

server-snapshots-meta = Версія / файли

server-snapshots-created = Знімок створено.

server-software-desc = Switch, upgrade, downgrade, або перевстановити програмне забезпечення сервера та версію Minecraft в місці. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, та `eula.txt` зберігаються.

server-software-current = Поточна версія

server-software-label = Серверне програмне забезпечення

server-software-version = Версія Minecraft

server-software-loader-version = Версія Loader (необов'язково)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` збережені; застарілі артефакти знову вирішені.

server-software-blocked-running = Зупиніть сервер перед зміною програмного забезпечення.

server-software-applying = Застосовування.

server-software-apply = Застосовувати програмне забезпечення

server-software-updated = Оновлення програмного забезпечення сервера.

server-plugins-desc = Управляйте `.jar`s в `plugins/` (Паперо/Purpur/Velocity) або 'mods/` (Fabric/Forge/NeoForge); enable/disable (`.jar.disabled`), upload, delet, і 1-кладіть з модів безпеки.

server-plugins-add-local = Завантажити .jar

server-plugins-empty = Не встановлено плагінів/моди.

server-plugins-added = Плагін доданий.

server-plugins-installed = Плагін встановлено.

server-plugins-delete-confirm = Видалити { $name}?

server-plugins-enable = Увімкнено

server-plugins-disable = Вимкнено

server-plugins-search-placeholder = Пошук модів плагінів / модів...

server-plugins-no-results = Нічого не знайдено.

server-plugins-install = Інсталювати

server-stop = Зупинити

security-passed = Безпека/Продано

security-warning = Застереження

security-confirmed-malware = Підтверджені шкідливі програми

security-unverified = Непідтверджені/очищено

security-not-checked = Не перевірено

security-scan-safety = Сканування безпеки

security-scan-plugins-safety = Сканування плагінів безпеки

security-scanning = Аналіз.

security-scanned = Безпечне сканування завершено.

security-scan-failed = Помилка сканування.

security-attribution = Дані безпеки від Modgrade.

security-section = Сканування безпеки та зловмисних програм

security-offline-note = Оффлайн запис malware.json використовує нуль даних для телеметрію; фільтрування відноситься лише до публічних запитів Modrinth/CurseForge або вибрані хеші файлів при запуску.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Хеш-перевірка модов (version_file SHA-1)

security-block-malware = Підтверджений зловмисник не може бути завантажений.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java і пам'ять

inst-settings-tab-window = Вікно і консоль

inst-settings-tab-env = Середовище і команди

inst-settings-tab-notes = Нотатки

inst-settings-override = Перевизначити глобальні налаштування

inst-settings-reset = Відновити значення за замовчуванням

inst-settings-save = Зберегти Налаштування

inst-settings-saved = Налаштування інстансу збережено.

inst-settings-reset-done = Програма інстансу скидається на глобальні параметри за умовчанням.

inst-settings-loading = Завантаження налаштувань примірника...

inst-settings-save-failed = Не вдалося зберегти налаштування екземпляра.

inst-settings-using-global = Використання параметрів глобального лаунчера

inst-settings-java-title = Встановлення Java

inst-settings-java-select = Виявлено Java Runtime

inst-settings-java-auto = Автовизначення / Глобальне за замовчуванням

inst-settings-java-path = Користувацький Java виконуваний файл

inst-settings-java-path-placeholder = Шлях до javaw / java виконуваний файл

inst-settings-java-browse = Огляд...

inst-settings-java-skip-compat = Пропустити перевірку сумісності Java

inst-settings-memory-title = Збирач пам'яті і сміття

inst-settings-memory-min = Мінімальна пам'ять (Міб)

inst-settings-memory-max = Максимальний об'єм пам'яті (Міб)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = Типово

inst-settings-gc-auto = Авто

inst-settings-gc-zgc = Генеральний ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Айкару G1GC

inst-settings-gc-custom = Користувацька

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Програма аргументу

inst-settings-jvm-mode-replace = Заміна глобальних JVM-арґів

inst-settings-jvm-mode-append = Додати до глобальних JVM символів

inst-settings-jvm-args-placeholder = напр. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Вікно гри

inst-settings-window-maximized = Запустити розгорнуто/повний екран

inst-settings-window-width = Ширина вікна (пікс.)

inst-settings-window-height = Висота вікна (px)

inst-settings-console-title = Консоль і обліковий запис

inst-settings-console-inherit = Успадковувати в усьому світі

inst-settings-console-yes = Так

inst-settings-console-no = Ні

inst-settings-show-console = Показувати консоль під час запуску

inst-settings-auto-close-console = Автозакриття консолі при чистому виході з гри

inst-settings-account-label = Бажаний обліковий запис

inst-settings-account-global = Використовувати активний глобальний обліковий запис

inst-settings-env-title = Змінні середовища

inst-settings-env-desc = Користувацькі змінні середовища передані в дочірній процес Minecraft.

inst-settings-env-key = Ім'я змінної

inst-settings-env-value = Цінність

inst-settings-env-add = Додати змінну

inst-settings-env-empty = Не визначено змінних середовища для кожного екземпляру.

inst-settings-commands-title = Запуск Команд та Гуків

inst-settings-commands-warning = Нотатка безпеки: Wrapper, pre-launch, та команди пост-виходу, виконуються безпосередньо з вашими правами доступу локальних користувачів. Тільки вводьте команди, яким ви довіряєте.

inst-settings-wrapper-cmd = Команда Wrapper

inst-settings-wrapper-placeholder = наприклад, gamemoderun або Мангогуд - dlsym

inst-settings-prelaunch-cmd = Команда передузапуску

inst-settings-prelaunch-placeholder = Запускає перед початком Minecraft (запуск переривання переривання)

inst-settings-postexit-cmd = Командування ПостІз

inst-settings-postexit-placeholder = Виконання після виходу з Minecraft

inst-settings-commands-vars-hint = Доступні змінні: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Примітки інстансу

inst-settings-notes-desc = Особисті нотатки, нагадування про модпак або адреси сервера для цього екземпляру.

inst-settings-notes-placeholder = Записати нотатки для цього екземпляру...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Автоматично оптимізувати & дублювати після встановлення

cas-auto-deduplicate-desc = Запускає неблокуючі фонові deduplication модів / , ресурси/, а також shaderpacks/ у глобальний магазин CAS при увімкненні нульового копіювання.

security-partly-checked = Частково перевірено

security-modgrade-lookup = Пошук за модулем

security-modgrade-lookup-title = Запустіть API фільтрування проекту Modgrade

security-modgrade-looking-up = Дивиться...

security-modgrade-lookup-done = Фільтрування Modgrade завершено ({ $count } елемент(ів) перевірено).

security-modgrade-lookup-failed = Не вдалося знайти модульне фільтрування.

security-modgrade-view-page = Переглянути в Модграді
