# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Отмена

common-save = Сохранить

common-close = Закрыть

common-open = Открыть

common-reset = Reset

common-restore = Восстановить

common-delete = Удалить

common-clear = Очистить

common-copy = Копировать

common-rename = Переименовать

common-back = Назад

common-next = Следующий

common-add = Добавить

common-retry = Повторить

common-refresh = Обновить

common-loading = Загрузка…

common-unknown = неизвестно

common-none = нет

common-on = вкл

common-off = выкл

common-active = Активный

common-default = стандартный

common-custom = пользовательский

common-ok = ОК

backend-unavailable = Tauri бэкэнд недоступен в этом предварительном просмотре.

app-document-title = Сумеречный MC

## Alerts and toasts

alert-title = Оповещение

alert-cancel = Отмена

alert-ok = ОК

toast-dismiss = Нажмите, чтобы отклонить

toast-region-label = Уведомления

toast-logs-copied = Логи скопированы в буфер обмена.

toast-copy-failed = Сбой копирования: { $error}

toast-launch-failed = Сбой запуска: { $error}

toast-renamed = Переименовано в { $name}.

toast-rename-failed = Переименование не удалось: { $error}

toast-exported-twpack = Экспортирована { $name } как .twpack.

toast-export-failed = Ошибка экспорта: { $error}

toast-shortcut-created = Ярлык создан: { $path}

toast-shortcut-failed = Сбой ярлыка: { $error}

## Application shell

app-name = Сумеречный MC

app-channel = Бета

app-version = TwilightMC { $version}

nav-instances = Экземпляры

nav-servers = Серверы и P2P

nav-downloads = Загрузки

nav-settings = Настройки

nav-accounts = Аккаунты

nav-add-instance = Добавить экземпляр

nav-manage-accounts = Управление аккаунтами

nav-manage-signin = управление и вход

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = Свернуть боковую панель

nav-back-instances-title = Вернуться в библиотеку экземпляров

mode-launcher = Лаунчер

mode-client = Клиент

status-ready = Готово

status-launching = Выполняется { $name }…

status-launching-server = Выполняется { $name } → { $server }…

status-launching-world = Выполняется { $name } → мир "{ $world }"…

status-launch-failed = Не удалось запустить

status-modpack-installed = Modpack установлен.

status-instance-trash = Копия перемещена в корзину.

status-instance-deleted = Копия удалена.

status-moved-group = Перемещена { $name } в { $group}.

status-ungrouped = { $name } не сгруппирован.

status-copied = Скопирована { $name}.

status-copy-failed = Сбой копирования: { $error}

status-renamed = Переименовано { $name } в { $newName}.

status-exported = Экспортировано в { $path}.

status-packing = Упаковка с 7z…

status-shortcut-created = Ярлык создан: { $path}

status-instance-created = Копия { $name } создана.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = Выбор файлов недоступен в этой сборке.

status-java-saved = Настройки Java сохранены.

status-folders-updated = Папки обновлены.

status-staging-cleaned = Разбивка очищена.

page-instances-title = Экземпляры

page-instances-subtitle = Ваша библиотека — откройте мастер или удалите пакет.

page-servers-title = Серверы и P2P

page-servers-subtitle = Создавайте и запускайте локальные серверы с помощью туннеля Minekube.

page-downloads-title = Загрузки

page-downloads-subtitle = Прямая загрузка земли на более позднем этапе.

header-back-instances = Назад к экземплярам

action-add-instance = Добавить экземпляр

action-instance-folder = Папка экземпляра

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Настройки

filter-instances = Фильтр экземпляров…

console-title = Панель консолей (логи реального времени)

console-running = запущен

console-clear = Очистить

console-copy = Копировать

console-kill = Убить

console-hide = Скрыть

console-collapse = Свернуть консоль

console-expand = Развернуть консоль

console-collapse-short = Свернуть

console-kill-title = Завершить процесс игры

console-empty = Результат игры появляется здесь после запуска.

console-kill-requested = запрос на убийство

console-exit-code = Лаунчер обнаружил, что процесс завершен, с кодом exit { $code }, или 0x{ $hex}.

## Instance grid and card

grid-aria = Экземпляры

grid-no-match = Экземпляры не соответствуют "{ $query}".

grid-empty-title = Экземпляров пока нет

grid-empty-body = Создайте одну из списка версий, или добавьте .mrpack / .twpack в мастер.

grid-add = Добавить экземпляр

instance-never-played = Никогда не играл

instance-menu = Меню

instance-play = Играть

instance-edit = Изменить экземпляр

instance-open-folder = Открыть папку

instance-view-logs = Просмотр журналов

instance-delete = Удалить

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }, последний раз играл на { $date }, всего играл на { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] мод
       *[other] моды
    } установлены

instance-name = Имя экземпляра

## Instance context panel

ctx-aria = Выбранные детали экземпляра

ctx-close-title = Закрыть панель (Esc)

ctx-close-aria = Очистить выделение и закрыть панель экземпляра

ctx-change-icon-title = Изменить иконку экземпляра

ctx-change-icon-aria = Изменить значок для этого экземпляра

ctx-rename-title = Переименовать экземпляр

ctx-rename-aria = Переименовать экземпляр

ctx-group = Группа

ctx-launch-title = Запустить { $name}

ctx-launch-running = Игра уже запущена

ctx-kill-title = Остановить запущенную игру

ctx-change-group-title = Переместить этот экземпляр в другую группу

ctx-group-none = Нет группы

ctx-new-group = Новая группа…

ctx-add-group = Добавить

ctx-folder-title = Открывает папку экземпляра

ctx-folder-unknown = Хранилище неизвестно

ctx-export-zip-title = Экспортировать этот экземпляр в .zip

ctx-export-twpack-title = Экспортировать этот экземпляр как сжатый .twpack (7z)

ctx-copy-title = Клонировать эту копию

ctx-shortcut-title = Создать ярлык на рабочем столе, который запускает этот экземпляр

action-launch = Запуск

action-kill = Убить

action-edit = Редактирование

action-change-group = Сменить группу

action-folder = Папка

action-export = Экспорт

action-export-twpack = Export .twpack

action-copy = Копировать

action-delete = Удалить

action-shortcut = Создать ярлык

action-rename = Переименовать

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } час
       *[other] { $hours } часов
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } минута
       *[other] { $minutes } минут
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } second
       *[other] { $seconds } секунд
    }

## Client mode

client-no-account = Аккаунт не выбран

client-no-account-body = Выберите или создайте учетную запись, чтобы увидеть вашего персонажа здесь.

client-open-accounts = Открыть менеджер аккаунта

client-skin-title = Поменять местами кожу PNG

client-cape-title = Поменять местами мышь на PNG

client-reset-title = Вернуться к внешнему виду по умолчанию

client-skin = Скин…

client-cape = Кейп…

client-reset = Reset

client-quick-launch = Быстрый запуск

client-no-instances = Экземпляров пока нет

client-console-title = Открыть консоль

client-console = Консоль

client-launch = ПОЛУЧИТЬ ИГРУ

client-game-running = ПРОИЗВОДСТВО ИГР…

client-no-instance = экземпляр не выбран

client-my-servers = Мои серверы

client-servers-note = только вы решаете, что здесь живет

client-join = Присоединиться

client-join-title = Присоединиться к { $address } с { $instance}

client-remove-pin = Удалить с моих серверов

client-no-pins = Пока нет закрепленных серверов — добавьте ниже.

client-pin-name = Наименование

client-pin-address = host.or.ip[:port]

client-pin = Закрепить

client-pin-invalid = Адрес должен быть именем хоста (опционально хост:порт).

accounts-overview = Общий обзор

accounts-add = Добавить Аккаунт

accounts-saved = Сохраненные аккаунты

accounts-sections-aria = Разделы счетов

accounts-overview-title = Обзор аккаунта

accounts-overview-desc = Используемый символ запускается с внешним слоем шляпы/джекет.

accounts-preview-title = Предпросмотр { $name}

accounts-active-badge = АКТИВНЫЙ

accounts-uuid = UUID профиля

accounts-skin-source = Источник скина

accounts-cape = Кейп

accounts-renewable = Токен обновления

accounts-skin-default = по умолчанию (Steve/Alex)

accounts-skin-custom = пользовательский скин

accounts-cape-custom = кастомный мыс

accounts-none = нет

accounts-token-yes = да — доступно беззвучное обновление

accounts-token-no = нет

accounts-empty-title = Нет счетов

accounts-empty-body = Добавьте оффлайн профиль, войдите с помощью Ely.by или Microsoft, или выберите любой пользовательский сервер Yggdrasil — все живет в разделе Add Account (Добавить аккаунт).

accounts-add-one = Добавить аккаунт

accounts-add-title = Добавить аккаунт

accounts-add-desc = Offline profiles, Ely.by (браузер или код устройства), Microsoft и пользовательские Yggdrasil сервера.

accounts-saved-title = Сохраненные аккаунты

accounts-saved-desc = Установить активный профиль, беззвучное продление токенов, редактирование скинов — или удаление аккаунтов.

account-type-offline = Оффлайн

account-type-microsoft = Microsoft

account-type-elyby = Эли.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Кожа и мышь

account-refresh-title = Автоматически обновить токен этого аккаунта

account-refreshing = Обновление…

account-refresh = Обновить токен

account-set-active = Установить активность

account-remove = Удалить

accounts-remove-confirm-title = Удалить { $name}?

accounts-remove-confirm = Эта учетная запись и сохраненные в ней данные о скине будут удалены из лаунчера. Вы можете добавить их позже.

accounts-removed = Учетная запись удалена

account-no-accounts = Нет учетных записей — добавьте их выше.

account-skin-label = Облик:

account-cape-label = Заголовок:

account-editor-save = Сохранить

account-editor-clear = Очистить

choose-skin = Выберите PNG скина

choose-cape = Выберите мышь PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = Оффлайн

signin-tab-elyby = Эли.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Свой

signin-offline-placeholder = Имя пользователя в автономном режиме (3-16 букв, цифр, _)

signin-offline-uuid = Предпросмотр JVM UUID v3:

signin-offline-note = Нет пароля, нет проверки — игра запускается под именем пользователя с детерминированным идентификатором в автономном UUID.

signin-add = Добавить

signin-ms = Войти с помощью Microsoft

signin-ms-note = Код устройства открывает вход по адресу microsoft.com/link — пароль никогда не вводится в лаунчер.

signin-requesting = Запрос кода устройства…

signin-enter-code = Введите этот код в

signin-device-code = Код устройства

signin-copied = Скопировано

signin-copy-code = Копировать код

signin-restart = Перезапустить

signin-waiting = Ожидание завершения входа в систему…

signin-signed-in = Вход - учетная запись сохранена.

signin-ely-done = Вход - учетная запись Ely.by сохранена и активна.

signin-another = Войти в другую учетную запись

signin-ely-title = Войти с Ely.by

signin-ely-browser = Войти через браузер (рекомендуется)

signin-ely-waiting = Ожидание браузера…

signin-ely-browser-note = Открывает account.ely.by в вашем браузере и возвращает автоматически — ни один пароль не входит в лаунчер.

signin-ely-device = Использовать код устройства

signin-ely-open = Открыть страницу

signin-ely-classic = Классический логин (fallback) — имя пользователя и пароль

signin-ely-classic-note = Ваш скин, мышь и UUID приходят прямо из Ely.by. Запускает SHA-256 верифицированный агент authlib-injector направленный на authserver.ely.by — нет URL для настройки.

signin-username-email = Ely.by имя пользователя или email

signin-password = Пароль

signin-signing-in = Вход в…

signin-sign-in = Войти

signin-custom-url = URL сервера (authlib-injector)

signin-custom-username = Имя пользователя (3-16 букв, цифр, _)

signin-skin-png = Skin PNG:

signin-cape-png = Кейп-PNG:

signin-add-custom = Добавить пользовательский аккаунт

signin-custom-note = Лаунчер автоматически загружает SHA-256 при следующем запуске этой учетной записи верифицированный authlib-injector агент в <shared>/libraries.

## Settings

settings-sections-aria = Разделы настроек

settings-back-title = Вернуться в библиотеку экземпляров

settings-appearance = Внешний вид

settings-java = Java и память

settings-horizon = Горизонтальный двигатель

settings-storage = Папки

settings-api = Услуги

settings-accessibility = Доступность

settings-about = О и обновления

settings-accounts-title = Открыть страницу "Выделенные аккаунты"

settings-appearance-title = Внешний вид

settings-appearance-desc = Тема режим и акцент, который перекрашивает весь лаунчер.

settings-theme = Тема

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = Темная земля

settings-light-ground = Лёгкая земля

settings-accent = Цвет акцента

settings-icon-pack = Набор иконок

settings-icon-pack-desc = Набор глифов, используемый через лаунчер. Флютент (Авто) следует теме.

pack-hint-fluent-auto = Freesm Fluent · следует за темой

pack-hint-fluent = Freesm Fluent · светло-краска

pack-hint-fluent_dark = Freesm Fluent · Белый чернил

pack-hint-breeze_dark = Призма · Тёмный ветер KDE

pack-hint-breeze_light = Призма · Светильник KDE

pack-hint-pe_colored = Призма · полноцветная PE

pack-hint-twemoji = Классические глифы Emoji · вид

theme-preset-twilight-dark = Сумеречный темный

theme-preset-twilight-light = Сумеречный фонарь

theme-preset-catppuccin-latte = Катпуччинская лата

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Тёмный Gruvbox

theme-preset-gruvbox-light = Светлый Gruvbox

theme-preset-high-contrast = Высокая контрастность

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = Светящийся

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Тёмный ветер

icon-pack-breeze_light = Легкий ветер

icon-pack-pe_colored = Цвет призмы PE

icon-pack-twemoji = Twemoji

settings-custom-theme = Создать пользовательскую тему

settings-custom-theme-desc = Создайте свою палитру и она живет в этом браузере и присоединяется к сетке выше.

settings-theme-name = Название темы

settings-ground-type = Тип грунта

settings-dark = Тёмная

settings-light = Светлая

settings-token-bg1 = Холст

settings-token-bg2 = Поверхность

settings-token-bg3 = Тяжелая

settings-token-border1 = Border

settings-token-fg1 = Текст

settings-token-fg2 = Заглушенный текст

settings-token-accent1 = Акцент

settings-token-accent2 = Акцент на звезду

settings-token-color-label = { $label } цвет

settings-token-hex-label = { $label } hex

settings-clone-theme = Клонировать активную тему

settings-save-theme = Сохранить тему

settings-import-export = Импорт / экспорт

settings-theme-json = Вставьте экспортированную тему JSON здесь

settings-export-draft = Экспорт черновика

settings-import-json = Импорт из JSON

settings-clone-title = Скопировать цвета активной темы в конструктор

settings-export-title = Записывает встроенный черновик в поле

settings-import-title = Сохраняет JSON в поле в качестве пользовательской темы и применяет его

settings-custom-loaded = Загружены токены активных тем — настроены и сохранены.

settings-theme-saved = Сохранено «{ $name}».

settings-theme-deleted = Тема удалена.

settings-theme-exported = Тема JSON, написанная ниже, — скопируйте ее в раздел.

settings-theme-expected = Ожидался объект темы.

settings-theme-imported = Импортировано «{ $name}».

settings-theme-import-failed = Ошибка импорта: { $error}

settings-delete-theme = Удалить { $name}

settings-language = Язык

settings-language-desc = Выберите язык лаунчера. Изменения вступят в силу немедленно.

language-en-US = Английский

language-vi-VN = Tie<unk> ́ng Vie<unk> <unk> t (в процессе)

settings-language-translations-title = Помогите перевести TwilightMC

settings-language-fluent-desc = Все строки являются файлами .ftl проекта в locales/<lang>/main.ftl. Переводы поддерживаются сообществом Crowdin — недостающие языки возвращаются на английский.

settings-crowdin = Перевести на Crowdin

settings-java-title = Java и память

settings-java-desc = Какой JVM запускает игру и сколько памяти она получает.

settings-java-runtime = Java runtime

settings-java-auto = Автопоиск (рекомендуется)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Пользовательская — { $path}

settings-java-probing = Проверка системных корней…

settings-java-none = Время выполнения не обнаружено.

settings-java-rescan = Rescan JREs

settings-java-browse = Обзор / Добавить пользовательские Java…

settings-java-checking = Проверка…

settings-java-apply = Применить

settings-java-active = Текущее время выполнения:

settings-java-auto-lower = автопоиск

settings-java-not-applied = (выбор еще не применяется)

settings-java-added = Добавлена Java { $major } ({ $version})

settings-java-applied = Применено. Запуск будет использовать это время выполнения.

settings-java-reverted = Возвращено к автоматическому обнаружению.

settings-java-active-badge = активный

settings-memory-title = Выделение памяти

settings-memory-hint = 0 = лаунчер по умолчанию. Рекомендуется: 2048–4096.

settings-save-java = Сохранить настройки Java

settings-gc-preset = Пресет коллектора мусора

settings-gc-default = По умолчанию (JVM по умолчанию)

settings-gc-auto = Авто (умно)

settings-gc-zgc = Генерирующий ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = G1GC Айкара

settings-gc-custom = Свой

settings-gc-extra = Extra JVM arguments

settings-gc-preview = Предпросмотр текущих флагов JVM

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Выберите исполняемый файл Java

filter-java = Java

settings-horizon-title = Горизонтальный двигатель

settings-horizon-desc = Натуральный двигатель ржавчины. Instances created with the Horizon loader run vanilla worlds without a JVM; лаунчер загружает и проверяет ресурсы Mojang в общий магазин до каждого запуска. Двоичный файл никогда не объединяется — указывайте в лаунчере на вашей собственной сборке.

settings-horizon-store = горизонт-ресурсы/ + активы/объекты/…

settings-horizon-binary = Бинарный горизонт

settings-horizon-placeholder = C:\Horizon\horizon.exe (пустой = не настроен)

settings-horizon-browse = Просмотр…

settings-horizon-save = Сохранить

settings-horizon-configured = Настроено

settings-horizon-not-configured = Не настроен

settings-horizon-missing = (файл не найден)

settings-horizon-saved = Сохранено. Экземпляры Horizon будут запущены с этим двоичным файлом.

settings-horizon-cleared = Очищено. Горизонтальные экземпляры не могут запускаться до тех пор, пока не будет установлен двоичный файл.

settings-horizon-contract = Запуск контракта:

settings-horizon-contract-note = Вывод Horizon транслируется в консольный ящик, остановка движка использует тот же процесс-дерево, что и экземпляры Java.

settings-horizon-contract-line = horizon-клиент --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Обнаружение установлено

settings-horizon-detected = Обнаруженные сборки

settings-horizon-none-detected = Локальная сборка не найдена.

settings-horizon-use = Использовано

settings-horizon-releases = Доступные релизы

settings-horizon-latest = Последняя стабильная

settings-horizon-install = Установить релиз

settings-horizon-installed = Установлена { $tag }. Теперь это двоичный активен Horizon.

settings-horizon-no-platform = Для этой платформы не существует опубликованной сборки.

dev-mode-unlocked = Режим разработчика разблокирован.

settings-dev-title = Разработчик

settings-dev-desc = Улучшенные инструменты диагностики и отладки для разработчиков лаунчера и модов. Изменения влияют на каждый запуск JVM.

settings-dev-hint = Версия TwilightMC

settings-dev-mode = Режим разработчика

settings-dev-mode-desc = Откройте инструменты разработчика и включите ярлык инспектора WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = Модификация и отладка

settings-dev-jdwp = JDWP отладчик (JVM запускает)

settings-dev-jdwp-port = Порт JDWP

settings-dev-mixin = Экспорт отладки Mixin + подробное ведение журнала

settings-dev-filesystem = Диагностика файловой системы и CAS

settings-dev-symlinks = Символьные ссылки непривилегированы

settings-dev-symlinks-na = Не применимо на этой платформе

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = Стратегия связи

settings-dev-refresh = Обновить диагностику

settings-dev-storage = Хранилище и постановка

settings-dev-inspect-config = Осмотреть twilight_config.json

settings-dev-config-title = Настройка сырого лаунчера

settings-dev-close = Закрыть

dev-actions-title = Действия разработчика

dev-copy-command = Копировать команду запуска сырых данных

dev-copy-id = Копировать ID экземпляра / Slug

dev-copy-path = Копировать путь хранилища

dev-copied-command = Команда запуска скопирована.

dev-copied-id = ID экземпляра скопирован.

dev-copied-path = Путь к хранилищу скопирован.

settings-choose-horizon = Выберите бинарный движок Horizon

filter-executable = Исполняемый

settings-folders-title = Папки

settings-folders-desc = Где экземпляры, библиотеки, моды и загрузки в реальном времени. Пустые входные данные сохраняют значение по умолчанию в папке данных приложения.

cas-title = Глобальный CAS и нулевое копирование ссылки

cas-desc = Общий контент-адресный магазин (uv-style) deduplicates jars мода по всем экземплярам во время запуска продолжает работать — ссылка на моды из CAS, а не дублируется.

cas-enable = Использовать HAS-ссылки/символьные ссылки/развязки

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = Размер CAS: { $size}

cas-refresh = Обновить

cas-optimize = Оптимизировать и дедуплировать экземпляры

cas-done-deduplicate = Оптимизированная { $files } file(s) — reclaimed { $size}.

cas-gc = Очистить неиспользуемый кэш (GC)

cas-done-gc = Удалена { $count } неиспользуемая CAS blob(s) ({ $size } воскликнула).

settings-app-data = Папка данных приложения

settings-open-app-data = Открыть папку данных приложения в файловом обозревателе

settings-folder-default = (по умолчанию)

settings-folder-custom = (пользовательский)

settings-folder-reset-title = Вернуться к стандартному подкаталогу приложения

settings-folder-pick = Выберите каталог

settings-folder-open = Открыть эту папку в файловом обозревателе

settings-staging = Стадия: { $path}

settings-purge = Очистка этапов

settings-purge-title = Очищает зону разбивки

settings-purge-running = Недоступно во время игры

settings-folder-instances = Экземпляры

settings-folder-instances-hint = Библиотека экземпляров; при наличии существующего хранилища Призма или FreesmLauncher

settings-folder-shared = Общие библиотеки и активы

settings-folder-shared-hint = Библиотека артефактов запускает извлечение из

settings-folder-versions = Версии

settings-folder-versions-hint = Метаданные версии и jars

settings-folder-mods = Моды

settings-folder-mods-hint = Папка / кэш центральных модов

settings-folder-icons = Иконки

settings-folder-icons-hint = Пользовательские иконки экземпляра

settings-folder-java = Java Runtimes

settings-folder-java-hint = Автозагрузка Java

settings-folder-skins = Скины

settings-folder-skins-hint = Локальные скины и бесплатный магазин мышей

settings-folder-downloads = Загрузки

settings-folder-downloads-hint = Загрузки и временные этапы

settings-folder-servers = Серверы

settings-folder-servers-hint = Корень менеджера сервера (по одной папке на сервер)

settings-api-title = Услуги

settings-api-desc = Необязательные ключи для сторонних API. Лаунчер работает полностью без них — каждый поток по умолчанию не имеет ключей.

settings-cf-key = API ключ CurseForge

settings-cf-configured = (настроено)

settings-cf-not-set = (не настроено)

settings-cf-desc = Необязательно: получите свой собственный ключ от CurseForge for Studios, или получите его через Freesm Launcher, если хотите. Используется браузером CurseForge и автозагрузкой модов из импортированных CurseForge пакетов; сохранено локально и никогда не в комплекте.

settings-cf-enabled = Включить интеграцию CurseForge

settings-cf-enabled-hint = Выключает каждый вызов CurseForge API. Безграничные импорты и загрузки Modrinth продолжаются.

settings-cf-get-key = Получите ваш CurseForge API ключ на console.curseforge.com

settings-cf-placeholder-saved = ••••••••••• (сохранено — вставьте новый ключ для замены)

settings-cf-placeholder = Вставьте ваш CurseForge API ключ

settings-cf-save-title = Сохранить ключ API CurseForge (пустой очистить)

settings-cf-saved = Сохранено. Импортированные CurseForge наборы позволят разрешить их загрузки модов.

settings-cf-cleared = Очищено. Поток нулевого ключа (моды ядра Modrinth + ручной импорт) остается активным.

settings-a11y-title = Доступность

settings-a11y-desc = Дополнительные профили, адаптирующие подсказки, инсталляции и предустановочные настройки для пользователей с экраном.

settings-blind-title = Режим слепой

settings-blind-desc = Экран чтение и аудионавигация. Рекомендует Minecraft доступ и космические аудио моды на Тканье; Настоятельно рекомендуется использовать полотно над ванилью или Горизонтом.

settings-blind-aria = Слепой режим (читатель экрана и аудионавигация): предлагает Minecraft доступ на полотне и рекомендует полотно над ванилью или горизонтом

settings-blind-toggle = Вкл/выкл режим слепой

settings-deaf-title = Режим глухости

settings-deaf-desc = Закрытые субтитры и визуальные звуки. Обеспечивает showSubtitles:true в options.txt перед каждым запуском и предлагает визуально звуковой аппарат Fabric mods.

settings-deaf-aria = Режим глухости (закрытые субтитры и визуальные звуки): усиливает showSubtitles в options.txt до запуска и предлагает визуально звуковые моды

settings-deaf-toggle = Вкл/выкл режим глушителя

settings-a11y-status = Blind Mode is { $blind }. Deaf Mode is { $deaf}.

settings-about-title = О и обновления

settings-about-desc = Информация о сборке и ссылки на проекты.

settings-about-version = TwilightMC { $version}

settings-about-channel = Бета

settings-github = GitHub repository

settings-releases = Релизы (стабильные сборки)

settings-report = Сообщить о проблеме

settings-kofi = Поддержка Ko-fi

settings-about-footer = Лунчер Minecraft с открытым исходным кодом. Vanilla, Fabric и Quilt сегодня; больше погрузчиков приземлились в последующие этапы.

## Edit instance

edit-sections-aria = Разделы экземпляра

edit-back = Назад на главную

edit-components = Компоненты версии

edit-mods = Моды

edit-screenshots = Скриншот

edit-logs = Логи

edit-settings = Настройки

edit-components-title = Компоненты версии

edit-components-desc = Версия стека этой копии запускается.

edit-components-mc = Minecraft { $version}

edit-components-loader = Загрузка: { $loader}

edit-components-last = Последняя игра: { $date}

edit-components-never = никогда

edit-components-future = Переключение компонента версии (вверх/вниз с прогрессом) земель в более позднем этапе.

edit-mods-desc = Каждый .jar в папке модов этого экземпляра; переименовать его на месте.

edit-mods-installed = Установлено ({ $count})

edit-filter-mods = Фильтр установленных модов…

edit-get-more-mods-title = Просмотреть и установить моды прямо из Modrinth

edit-get-more-mods = Получить больше модов

edit-enable = Включить

edit-disable = Отключено

edit-delete-mod = Удалить { $name}

edit-mods-loading = Загрузка модов…

edit-mods-empty = Не установлены моды — используйте Добавить мод для выбора файлов .jar или получения дополнительных модов.

edit-add-mod = Add Mod

edit-open-mods = Открыть папку модов

edit-open-mods-title = Открывает папку модов

edit-worlds = Миры

edit-worlds-title = Миры

edit-worlds-desc = Одиночные миры в minecraft/saves. Резервные копии - это zip-архивы в папке резервных копий.

worlds-installed = Миры ({ $count})

worlds-launch = Играть

worlds-launch-title = Запускает игру прямо в { $name}

worlds-backup = Резервное копирование

worlds-backup-title = Zips { $name } в папку резервных копий

worlds-backup-done = Резервная копия { $name } → { $path}

worlds-loading = Загрузка миров…

worlds-empty = Пока нет миров — создайте их в игре и она появится здесь.

worlds-backups = Резервные копии ({ $count})

worlds-backups-empty = Пока нет резервных копий — используйте резервную копию в мире zip.

worlds-open-backups = Открыть папку резервных копий

worlds-open-backups-title = Открывает папку резервных копий экземпляра

worlds-restore-title = Восстанавливает мир внутри { $name } обратно в папку сохранения

worlds-restore-confirm-title = Восстановить эту резервную копию?

worlds-restore-confirm = Восстановление мира внутри { $name } заменяет текущую папку мира с одинаковым именем. Игра не должна выполняться.

worlds-restore-done = Восстановление мира из { $name}.

edit-resourcepacks = Наборы ресурсов

edit-resourcepacks-title = Наборы ресурсов

edit-resourcepacks-desc = Пакет архивов в minecraft/resourcepacks, новейших первых.

edit-shaderpacks = Наборы шейдеров

edit-shaderpacks-title = Наборы шейдеров

edit-shaderpacks-desc = Архивы шейдеров в minecraft/shaderpacks, новейшие первые.

packs-installed = Установлено ({ $count})

packs-loading = Загрузка наборов…

packs-empty = Пока никаких пакетов — скачайте один из Modrinth или импортируйте .zip.

packs-browse-packs = Обзор наборов ресурсов по мультфильму

packs-browse-shaders = Обзор наборов шейдеров на Modrinth

packs-browse-title = Поиск наборов, совместимых с этой сборкой Modrinth

packs-add = Импорт .zip…

packs-add-title = Выберите архивы для импорта

packs-open-packs = Открыть папку с наборами ресурсов

packs-open-packs-title = Открывает папку resourcepacks

packs-open-shaders = Открыть папку с наборами шейдеров

packs-open-shaders-title = Открывает папку shaderpacks

packs-download = Скачать

packs-download-title = Загружает выбранный пакет в папку наборов

packs-downloaded = Загружено { $name}.

packs-delete-confirm-title = Удалить этот набор?

packs-delete-confirm = Удаляет { $name } из папки наборов.

packs-fonts-confirm-title = Ресурсный пакет содержит шрифты

packs-fonts-confirm =
    { $name } содержит { $count } { $count ->
        [one] файл шрифтов
       *[other] файлы шрифтов
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 и новее могут выполнить код из вредоносного шрифта .ttf в наборе ресурсов (Minecraft2Shell). Только импортируемые наборы, которым вы доверяете.

packs-fonts-confirm-action = Все равно импортировать

packs-fonts-cancelled = Импорт отменен: { $name } содержит шрифты и не был скопирован.

screenshots-copy-image = Копировать изображение

screenshots-copy-path = Копировать путь

screenshots-copied-image = Изображение скопировано в буфер обмена.

screenshots-copied-path = Путь скопирован в буфер обмена.

screenshots-open-folder = Открыть папку

screenshots-copy-image-error = Скриншот еще не загружен.

screenshots-preview-unavailable = Предпросмотр недоступен

logs-copy-log = Копировать журнал

logs-copied-log = Журнал скопирован в буфер обмена.

logs-empty-content = (пустой файл журнала)

logs-select-hint = Выберите журнал или отчет об ошибке для просмотра содержимого.

screenshots-delete-confirm-title = Удалить этот скриншот?

screenshots-delete-confirm = Удаляет { $name } из папки скриншотов хорошо.

screenshots-deleted = Снимок экрана удалён.

edit-screenshots-title = Скриншот

edit-screenshots-desc = Каждый PNG в minecraft/ скриншоте первым.

edit-screenshots-loading = Загрузка скриншотов…

edit-screenshots-empty = Пока нет скриншотов — нажмите F2 в игре, чтобы захватить его.

edit-open-screenshots = Открыть папку скриншотов

edit-open-screenshots-title = Открывает папку скриншотов

edit-logs-title = Логи

edit-logs-desc = Записывайте файлы в minecraft/logs, новейшие версии.

edit-logs-loading = Загрузка журналов…

edit-logs-empty = Журналы пока отсутствуют — журналы появляются после первого запуска.

edit-open-log-title = Открывает этот файл журнала

edit-open-console = Открыть консоль

edit-open-logs = Открыть папку журналов

edit-open-logs-title = Открывает папку журналов

edit-open-crash-reports = Отчеты об ошибках

edit-open-crash-reports-title = Открывает папку отчётов об ошибках

edit-settings-title = Настройки экземпляра

edit-settings-desc = На диске макет этого экземпляра.

edit-name = Имя экземпляра

edit-name-desc = Отображаемое имя по сетке и контекстной панели, идентификатор папки остается включенным.

edit-game-folder = Папка игры: { $path}

edit-mods-folder = Папка модов: { $path}

edit-icon-title = Значок экземпляра

edit-icon-desc = Выберите набор значков лаунчера, Twemoji или собственное изображение.

edit-change-icon = Изменить иконку…

edit-export-title = Экспорт

edit-export-desc = .zip хранит каждый файл дословно. wpack — это 7z пакет модов, конфигураций, ресурсов и шейдеров — журналы, отчеты о сбоях и данные о пропущены.

edit-export-zip = Экспорт в .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = Предупреждение (дополнительные пользователи)

edit-cleanroom-body = CleanroomMC работает на современной Java (21+). Не используйте его, если вы не понимаете, как это работает, подвержено падениям и поддерживает только ограниченный набор модов Forge.

edit-future = Переименование, переключение погрузчиков и на экземпляр java переопределяет землю в более позднем этапе; используйте контекстную панель для групп и копий.

edit-assist-missing =
    { $mods } { $count ->
        [one] является
       *[other] являются
    } еще не установленными — рекомендуется для вашего профиля специальных возможностей. Требуемые зависимости (например, Fabric API) устанавливаются автоматически.

edit-assist-install = Установить рекомендуемые режимы специальных возможностей

edit-assist-installing = Установка…

edit-assist-installed = Моды специальных возможностей установлены.

## New instance wizard

wizard-type-releases = Релизы

wizard-type-snapshots = Снимки

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = Эксперимент

wizard-loader-none = Нет

wizard-choose-icon = Выберите иконку экземпляра

wizard-change = Изменить

wizard-icon = Иконка

wizard-instance-name-version = Имя копии ({ $version})

wizard-instance-name = Имя экземпляра

wizard-group = Группа

wizard-no-group = Нет группы

wizard-loading-versions = Загрузка списка версий…

wizard-retry = Повторить

wizard-type-release = Релиз

wizard-type-snapshot = Snapshot

wizard-type-beta = Бета

wizard-type-alpha = Альфа

wizard-type-experiment = Эксперимент

wizard-version = Версии

wizard-released = Выпущено

wizard-type = Тип

wizard-latest = последний

wizard-no-versions = Нет версий, соответствующих этому фильтру.

wizard-search = Поиск версий…

wizard-shown = { $count } показано

wizard-types = Типы

wizard-mod-loader = Mod loader

wizard-unsupported = Этот загрузчик модов еще не поддерживается.

wizard-no-loader = Не выбран загрузчик модов.

wizard-horizon-note = Ручной двигатель: запускает ванильные миры без Java, используя верифицированное хранилище активов. Установите двоичный путь Горизонта в Настройки > Горизонтальный двигатель перед первым запуском.

wizard-cleanroom-title = Предупреждение (дополнительные пользователи)

wizard-cleanroom-body = CleanroomMC работает на современной Java (21+). Не используйте его, если вы не понимаете, как это работает, подвержено падениям и поддерживает только ограниченный набор модов Forge.

wizard-cleanroom-version = В чистой комнате работает только Minecraft 1.12.2 — выберите эту версию, чтобы продолжить.

wizard-legacy-warning = Устаревшие цели Minecraft { $version } и старше. Новые версии должны использовать обычный Fabric.

wizard-legacy-recommended = Minecraft { $version } предаёт современное полотно — рекомендуемый для него погрузчик.

wizard-blind-notice = Слепой режим Notice: встроенный в Vanilla Minecraft Narrator не имеет 3D-навигации и проверки блоков. Мы настоятельно рекомендуем выбрать Fabric или Quilt с Access.

wizard-a11y-mods = Моды доступности

wizard-a11y-installed = Установлено сразу после создания экземпляра.

wizard-a11y-qfapi = Преобразование зависимостей через QFAPI.

wizard-loader-version = Версия загрузчика

wizard-loading-builds = Загрузка сборки…

wizard-build-placeholder = версия (пустая = последняя стабильная)

wizard-build-unavailable = Список сборки недоступен — введите версию.

wizard-latest-stable = Последняя стабильная

wizard-unstable = (нестабильный)

wizard-help = Справка

wizard-help-title = Открывает проект README

wizard-selected = Выбранный Minecraft { $version}

wizard-pick = Выберите версию для продолжения

wizard-create-title = Создать экземпляр

wizard-creating = Создание…

wizard-warning-icon = Копия создана, но иконка не может быть применена: { $error}

wizard-warning-group = Копия создана, но группа не может быть установлена: { $error}

wizard-warning-group-append = Группа не может быть установлена: { $error}

wizard-warning-mod = Копия создана, но { $mod } не может быть установлена: { $error}

wizard-warning-mod-append = { $mod } не может быть установлен: { $error}

wizard-platforms-aria = Источники экземпляра

wizard-custom = Свой

wizard-import = Импорт

wizard-import-title = Импортировать экземпляр архив

wizard-import-filter = Архивы экземпляров

wizard-import-note = Проверяйте Призма/MultiMC или CurseForge .zip, или .mrpack / .twpack, а затем выберите имя экземпляра и группу.

wizard-import-url = Путь к архиву или URL

wizard-import-inspect = Инспекция

wizard-import-inspecting = Проверка…

wizard-import-browse = Просмотр…

wizard-import-source-required = Сначала выберите архив или вставьте URL-адрес.

wizard-import-preview-hint = Проверяйте архив для просмотра его формата, версии Minecraft и загрузчика модов.

wizard-import-format-prism = Призма / MultiMC

wizard-import-format-curseforge = Кузница

wizard-import-format-modrinth = Модный напиток

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = Полотно

wizard-import-loader-quilt = Квилт

wizard-import-loader-forge = Кузница

wizard-import-loader-neoforge = НеоКузница

wizard-import-loader-legacyfabric = Наследие Полотно

wizard-import-loader-cleanroom = Очистка

wizard-import-loader-horizon = Горизонт

wizard-import-entries = { $count } файлов

wizard-import-overrides = { $count } переопределений

wizard-import-missing-title = Моды, которым нужна ручная загрузка

wizard-import-missing-hint = API ключ CurseForge не настроен, или автор блокирует загрузку третьими лицами. Откройте каждый проект в браузере и поместите jars в папку модов экземпляра.

wizard-import-open-mod = Открыть проект { $id}

wizard-import-required = обязательный

wizard-import-success = Импортировано «{ $name}».

wizard-import-missing-status = { $count } мод(ы) по-прежнему нуждаются в ручной загрузке.

wizard-import-finish = Закончить

wizard-import-install = Импорт экземпляра

wizard-import-installing = Импорт…

wizard-coming-soon = Скоро появится

wizard-soon = Скоро

wizard-refresh = Обновить

wizard-refresh-versions-title = Перезагрузить список версий Minecraft

wizard-refresh-loaders-title = Перезагрузить сборки с модами

wizard-loader-none-label = Нет

wizard-loader-neoforge = НеоКузница

wizard-loader-horizon = Горизонт (Rust)

wizard-unsupported-short = не поддерживается

assist-minecraft-access-hint = Ядро: пространственная навигация для чтения экрана и 3D

assist-sound-physics-hint = Опционально: пространственная акустика и направления

assist-echosight-hint = Направленный звуковой радар и приоритет субтитров

assist-subtitles-hint = Мировые маркеры направлений субтитров

assist-visible-sound-hint = Подсвечивать звук блока/сущности в мире

assist-soundsight-hint = Визуальное кольцо и расширенные субтитры

## Modrinth browser

modrinth-title = Просмотр и загрузка модов

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}

modrinth-categories = Категории

modrinth-sort = Сортировка

modrinth-sort-relevance = Актуальность

modrinth-sort-downloads = Самые загруженные

modrinth-sort-updated = Недавно обновленные

modrinth-sort-newest = Новейшие

modrinth-search = Поиск Моды Моды…

browser-search-modrinth-mod = Поиск Моды Моды…

browser-search-modrinth-resourcepack = Поиск наборов ресурсов Modrinth…

browser-search-modrinth-shader = Поиск шейдеров мороза…

browser-search-curseforge-mod = Поиск CurseForge модов…

browser-search-curseforge-resourcepack = Поиск пакетов ресурсов CurseForge…

browser-search-curseforge-shader = Поиск CurseForge шейдеров…

modrinth-searching = Поиск Modrinth…

modrinth-type-to-search = Введите для поиска.

modrinth-no-results = Нет модов для MC { $version }{ $loader } match «{ $query}».

modrinth-installed = установлен

modrinth-queued = в очереди

modrinth-by = by { $author } · { $downloads } загрузки

modrinth-by-author = by { $author}

modrinth-download-count = { $downloads } загрузки

modrinth-unknown-author = неизвестно

modrinth-select = Выберите мод, чтобы проверить его.

modrinth-version = Версии

modrinth-loading-versions = Загрузка версий…

modrinth-latest = Последние ({ $version})

modrinth-latest-compatible = Последнее совместимое

modrinth-no-mods = Моды не выбраны

modrinth-selected =
    { $count } { $count ->
        [one] выбран мод
       *[other] моды
    }

modrinth-clear = Очистить

modrinth-review = Проверить и подтвердить…

modrinth-review-title = Этапы каждого очереди мод плюс его необходимые зависимости для подтверждения

modrinth-filters = Фильтры

modrinth-selected-version = Выбранная версия

modrinth-select-for-download = Выберите для загрузки

modrinth-remove-from-queue = Удалить из очереди

curseforge-key-required = Для поиска CurseForge необходим ваш персональный API ключ.

curseforge-key-hint = Добавьте его в Настройки → Ключи API, или установите моды вручную: скачайте .jar в вашем браузере, затем используйте Добавить на вкладке моды.

curseforge-install = Установить

curseforge-installed = Установлена { $name}.

curseforge-imported = Импортирована { $name } в папку модов.

curseforge-blocked = Заблокированная загрузка

curseforge-fallback-title = Требуется ручная загрузка

curseforge-fallback-desc = { $name } заблокирован для прямого распространения, поэтому лаунчер не может загрузить его. Откройте его в браузере для загрузки, затем импортируйте скачанный .jar.

curseforge-open-browser = Открыть в браузере

curseforge-import-jar = Импорт загруженных .jar…

modrinth-category-optimization = Оптимизация

modrinth-category-utility = Утилита

modrinth-category-library = Библиотека

modrinth-category-worldgen = Генерация мира

modrinth-category-accessibility = Доступность

modrinth-category-technology = Технология

modrinth-category-adventure = Приключения

modrinth-category-decoration = Украшение

modrinth-category-mobs = Мобы

modrinth-category-equipment = Оборудование

modrinth-category-food = Еда

modrinth-category-storage = Хранилище

modrinth-category-transportation = Транспорт

modrinth-category-game-mechanics = Игровая механика

## Mod download review

review-title = Подтвердить загрузку

review-desc = Вы собираетесь загрузить следующие моды — будут загружены только строки с проверкой.

review-resolving = Решение модов и их зависимостей…

review-mod = Mod

review-version = Версии

review-file = Файл

review-source = Источник

review-size = Размер

review-required-by = требуется { $mods}

review-already-installed = уже установлен

review-selection = ваш выбор

review-advisory = Пропущено: { $note}

review-empty = Очередь пуста.

review-downloading =
    Загрузка { $count } { $count ->
        [one] файла
       *[other] файлов
    }…

review-will-download = { $selected } из { $total } строк будет загружено

review-back = Назад

review-confirm = Подтвердить и скачать

review-confirm-button = Загрузка…

review-confirm-title = Загружает каждый отмеченный файл (SHA-1) в папку модов этого экземпляра

review-downloaded =
    Скачано { $count } { $count ->
        [one] мод-файл
       *[other] мод файлов
    }.

review-download-failed = Ошибка загрузки: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = Чтение пакета…

install-instance-name = Имя экземпляра

install-busy = Установка…

install-confirm = Install Modpack

install-title-attr = Этапы загрузки пакета и переопределяет его в новый экземпляр

install-files = { $count } файлов

install-downloaded-title = { $downloads } загружен, { $overrides } переопределяет извлеченные

install-vanilla = Vanilla

install-latest-stable = (последняя стабильная)

twpack-title = Import .twpack

twpack-reading = Чтение пакета…

twpack-desc = Пакет поставляет модификации, конфигурации, наборы ресурсов и пакеты шейдеров — никогда не журналы, отчеты о сбоях или nativs. Перед извлечением проверяется путь к каждому архиву.

twpack-import-busy = Импорт…

twpack-import = Import .twpack

twpack-import-title = Проверяет каждый путь архива, а затем распакует в новый экземпляр

twpack-entries = { $count } записей

## Icon picker

icons-title = Значок экземпляра

icons-close = Закрыть

icons-close-aria = Закрыть выбор значков

icons-sources-aria = Источники значков

icons-tab-prism = Призма / Freesm

icons-tab-legacy = Классика (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Собственное изображение…

icons-choose-aria = Выберите иконку экземпляра

icons-custom-desc = Выберите PNG, JPG, SVG, WEBP или ICO с диска. Файл копируется в каталог экземпляра, поэтому экземпляр остается самосодержащим.

icons-copying = Копирование…

icons-choose-file = Выберите файл…

## Accent picker

accent-builtin = встроенный

accent-preset-title = { $name } акцент

accent-preset-aria = { $name } цвет акцента

accent-custom = Пользовательский цвет акцента

accent-hex = Шестнадцатеричное значение

accent-invalid = неверный шестнадцатеричный

accent-live = предпросмотр в реальном времени

## 3D skin viewer

skin-3d-unavailable = Предпросмотр 3D недоступен

skin-outer-toggle = Вкл/выкл внешний слой шляпы/куртки

skin-outer = Внешний слой: { $state}

## Servers

servers-title = Серверы и P2P

servers-new = Новый сервер

servers-scanning = Сканирование серверов…

servers-empty-title = Нет локальных серверов

servers-empty-body = Создай его с помощью волшебника — Vanilla, Paper, Purpur, Fabric или Rust-native umpkinMC.

server-state-running = Выполняется

server-state-starting = Запуск

server-state-stopping = Остановка

server-state-stopped = Остановлено

server-connect = Подключить Minekube

server-tunnel-active = Туннель активен

server-waiting-endpoint = Ожидание конечной точки…

server-offline = Оффлайн

server-copy-share = Скопировать ссылку

server-start-tunnel = Начать активацию туннеля

server-reinstall-connect = (Пере)установить плагин Подключение

server-offline-notice = Оффлайн сервер уведомление: С online-mode=false, любой может подключиться используя имя пользователя или администраторские UUID.

server-install-authme = Установить AuthMeReloaded (Рекомендуется для автономных серверов)

server-graceful-stop = Плавно стоп

server-start = Начать

server-restart = Перезапустить

server-open-folder = Открыть папку

server-edit-properties = Изменить свойства

server-delete = Удалить

server-no-output = Пока нет результатов — запустите сервер.

server-console-running = консольная команда…

server-console-stopped = сначала запустить сервер

server-props-aria = Редактировать свойства сервера

server-props-title = server.properties — { $id}

server-props-saved = Свойства сохранены — перезапустите сервер, чтобы применить.

server-action-failed = Действие сервера не удалось

server-save-failed = Не удалось сохранить

server-authme-installed = AuthMeReloaded установлен в плагины/.

server-connect-installed = Плагин Minekube Connect установлен в плагины/.

server-share-copied = Поделиться скопированным адресом — отправьте его своим друзьям!

server-share-copy-failed = Не удалось скопировать — выберите адрес вручную.

server-delete-title = Удалить сервер?

server-delete-message = Это удаляет каталог сервера и каждый файл внутри него.

server-created = Сервер { $name } создан.

server-orphaned-badge = Осиротевшие (Красавица)

server-kill-orphaned = Убить просроченный процесс

server-connect-status-disabled = Отключено

server-connect-instructions = Друзья присоединяются к интернету по адресу общего доступа во время работы сервера — не перенаправлять порт. Адрес выглядит как yourname.connect.minekube.net.

server-connect-enable = Включить подключение

server-connect-disable = Отключить подключение

server-connect-install = Установить плагин

server-connect-remove = Удалить соединение

server-connect-enabled-toast = Minekube Connect включён — плагин устанавливается при следующем запуске сервера.

server-connect-disabled-toast = Minekube Подключение отключено.

server-connect-removed = Плагин Minekube Connect удален.
# server control panel

servers-manage = Управлять

server-tab-console = Консоль

server-tab-files = Файлы

server-tab-properties = Свойства

server-tab-startup = Startup

server-tab-backups = Резервные копии

server-tab-network = Сеть

server-metric-cpu = ЦП

server-metric-memory = Память

server-metric-disk = Диск

server-metric-uptime = Время работы

server-metric-state = Область

server-metric-disk-hint = Общий размер папки сервера.

server-address-label = Адрес сервера

server-address-copied = Адрес сервера скопирован.

server-copy-address = Копировать адрес сервера

server-props-native-hint = Нативные серверы сохраняют свой порт в Pumpkin.toml — здесь применяется только сервер-порт.

server-startup-preview = Команда запуска

server-startup-memory-min = Мин. память (MiB)

server-startup-memory-max = Макс. память (MiB)

server-startup-port = Порт

server-startup-jvm-flags = Пользовательские флаги JVM

server-startup-jvm-hint = Разделенный пробелом; вставляется перед флагами памяти.

server-startup-java = Java runtime

server-startup-java-hint = Пустой выбирает лучшее автоматическое определение времени выполнения для версии сервера.

server-startup-eula = Автоматически принимать EULA

server-startup-eula-hint = Записывает eula=true при запуске; отключите ожидание принятия до тех пор, пока вы не измените eula.txt.

server-startup-running-block = Остановить сервер перед редактированием его запуска.

server-startup-saved = Запуск сохранен — применяется при следующем запуске.

server-files-name = Наименование

server-files-size = Размер

server-files-modified = Изменено

server-files-new-folder = Новая папка

server-files-folder-name = Имя папки

server-files-folder-created = Папка создана.

server-files-upload = Загрузить файлы

server-files-uploaded = { $count } файл(ы) загружены.

server-files-archive = Архивировать выбранные

server-files-archived = Архивировано в { $name}

server-files-delete-selected = Удалить выбранные

server-files-delete-confirm = Удалить { $count } выбранных записей?

server-files-deleted = { $count } элемент(ов) удалено.

server-files-not-editable = Здесь можно редактировать только текстовые конфигурации — используйте Open Folder для других файлов.

server-files-empty = Эта папка пуста.

server-files-editor-title = Редактор текста

server-files-unsaved = Несохраненные изменения

server-files-discard = Сбросить

server-files-saved = Файл сохранен.

server-backups-desc = Резервные копии архивируют мир и конфигурацию идентификации в папку резервных копий сервера.

server-backups-create = Создать резервную копию

server-backups-created = Создано

server-backups-created-toast = Резервная копия создана.

server-backups-empty = Нет резервных копий.

server-backups-restore = Восстановить резервную копию?

server-backups-restore-confirm = Восстановить { $name } над текущими файлами сервера?

server-backups-restored = Резервная копия восстановлена — перезапустите сервер, чтобы применить.

server-backups-delete-confirm = Удалить { $name}?

server-network-connect-desc = Minekube Connect дает этому серверу публичный адрес. Включите его в мастере создания.

## New server wizard

newserver-title = Новый сервер

newserver-aria = Новый сервер

newserver-step1 = Выберите программное обеспечение сервера.

newserver-checking = Проверка доступных версий…

newserver-cpu = Host CPU target: { $target } — родные сборки совпадают с ними ({ $label}).

newserver-step2 = Выберите версию для { $software}.

newserver-fetching = Получение версий…

newserver-step3 = Имя, порт и память.

newserver-name = Имя сервера

newserver-name-placeholder = Мой сервер

newserver-port = Порт

newserver-memory = Память: { $min }-{ $max } MiB

newserver-max-below-min = Максимальное количество памяти меньше минуты — флаг пропущен.

newserver-step4 = Кто может получить доступ к серверу?

newserver-local = Только локальные

newserver-local-desc = LAN и localhost — нет туннеля.

newserver-connect = Включить соединение с Minekube туннелем

newserver-connect-desc = Друзья присоединяются к Интернету без перенаправления портов (connect.minekube.com).

newserver-offline = Оффлайн режим (онлайн=false)

newserver-offline-desc = Позволяет взломанным / сторонним клиентам. TwilightMC рекомендует AuthMeReloaded для этих серверов.

newserver-offline-warning = Оффлайн Server Notice: С online-mode=false, любой может подключиться используя имя пользователя или администраторские UUID. После этого вы можете установить AuthMeReloaded с карты сервера.

newserver-create = Создать сервер

newserver-creating = Создание…

newserver-next-networking = Далее: Сеть

newserver-next = Следующий

newserver-back = Назад

software-paper-note = Высокопроизводительный сервер Bukkit

software-purpur-note = Форка бумаги, максимальная конфигурация

software-vanilla-note = Официальный Mojang сервер

software-fabric-note = Легкий погрузчик модов

software-pumpkin-note = Многопоточный родной сервер

software-velocity-note = Современный прокси (нет в мире)

software-forge-note = Загрузчик модов — автоустановщик

software-neoforge-note = Загрузчик модов, автоустановщик

software-steel-note = Нативный сервер, автозагрузка

## BareBones gate

barebones-title = Требуется шаблон BareBones

barebones-aria = Требуется шаблон BareBones

barebones-message = Для очистки MC требуется <unk> комната шаблона BareBones (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) для безопасной загрузки 1.12.2.

barebones-install = Установить ядро модов от Modrinth — ключ не требуется

barebones-install-note = Fugue, MixinBooter, Конфигурация для 1.12.2 (ковка)

barebones-import = Импорт загруженных .zip…

barebones-import-note = zip-пакет CurseForge (manifest.json + overrides/)

barebones-open = Открыть шаблон BareBones на CurseForge

barebones-open-note = Загрузите архив там, затем импортируйте его выше

barebones-scalar = Скалярная Наследие - CurseForge: установка 1-click покрывает остальные три и ворота без него.

barebones-close = Закрыть

barebones-launch = Запуск 1.12.2

barebones-installed =
    Установлена { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, Configtime.

barebones-scalar-note = Скалярный Наследие является CurseForge-только и пропущен — ворота удовлетворены без этого. Импортируйте полный zip BareBones если хотите.

barebones-imported =
    Импортированная { $name } { $version }: { $count } { $count ->
        [one] переопределяет файл
       *[other] переопределяет файлы
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listed mod file was
       *[other] listed mod files were
    } not downloaded — add a CurseForge API key in Settings > API Keys to get them automatically.

barebones-import-filter = CurseForge мод-пак

barebones-import-title = Импортировать CurseForge модпак zip

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = Перетащите .mrpack или .twpack сюда

install-modpack-or-paste = или вставьте его путь / URL ниже

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = Установка…

install-modpack-install = Установить .mrpack

delete-title = Удалить экземпляр

delete-body = Удалить { $name } и все его игровые файлы?

delete-move-trash = Переместить в корзину

delete-move-trash-title = Перемещает папку в .twilight-корзину рядом с корневыми экземплярами

delete-permanently = Удалить навсегда

delete-permanently-title = Удаляет этот каталог экземпляра навсегда

prompt-rename-title = Переименовать экземпляр

prompt-rename-message = Выберите новое отображаемое имя для { $name}.

prompt-rename-placeholder = Имя экземпляра

prompt-rename-confirm = Переименовать

dialog-export-instance = Экспорт экземпляра

dialog-export-twpack = Экспортировать экземпляр как .twpack

dialog-export-zip = Экспортировать экземпляр как .zip

filter-zip-archive = Zip архив

filter-twilight-pack = Набор Сумеречных

filter-images = Изображения

filter-mods = Моды

edit-add-mods-title = Добавить моды

dev-warning-banner = Неподдерживаемый / Режим разработчика: Неподписанные разработчики, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, и --developer-single-player не поддерживаются и могут повредить миры или ломать сохранения.

dev-copy-command-unredacted = Копировать команду запуска Unredacted (содержит токены)

dev-copied-command-unredacted = Неотредактированная команда запуска скопирована — храните её конфиденциальной.

dev-unredacted-warning = Эта команда содержит токены живого сеанса. Скопируйте её только для локальной отладки и никогда не делитесь её.

dev-provenance = Доказательство

settings-dev-horizon = Флаги разработчика горизонтов

settings-dev-horizon-desc = Эти флаги влияют на Horizon (родной Rust) запускаются только и вводятся только при включенном режиме разработчика.

settings-dev-horizon-offline = Установить HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)

settings-dev-horizon-single-player = Пройти --разработчик-одиночный игрок

settings-dev-horizon-allow-unsigned = Разрешить неподписанные или локальные сборки из исходного кода Horizon

settings-dev-rss = RSS процесс лаунчера

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = Последние фазы запуска

settings-dev-phase-preflight = Предполет

settings-dev-phase-assets = Активы

settings-dev-phase-natives = Родословные

settings-dev-phase-spawn = Создать

settings-dev-phase-total = Итого

settings-dev-ms = { $value } мс

settings-dev-no-launch = Ничего не измеряется.

settings-dev-history = История запуска разработчика

settings-dev-history-desc = Сложный журнал, предназначенный для запуска в режиме разработчика.

settings-dev-history-clear = Очистить историю

settings-dev-history-clear-confirm = Очистить все записанные запуска разработчиков?

settings-dev-history-cleared = История запуска разработчика очищена.

settings-dev-history-empty = Не зарегистрировано ни одного разработчика.

settings-dev-history-flags = Флаги

settings-dev-config-redacted = Чувствительные ключи и токены обновляются автоматически.

dev-mode-tap-hint = Нажмите { $remaining } больше для разблокировки режима разработчика.

dev-mode-disabled = Режим разработчика отключен.

dev-mode-active = Режим разработчика

dev-mode-badge = Разработчик

settings-dev-master = Включить режим разработчика приложений

settings-dev-master-desc = Мастер переключатель для диагностики, флаги отладки и разработчик Horizon. Отключение его немедленно скрывает все инструменты разработчика.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Рабочая область v{ $version}

about-host = Хост { $os } / { $arch}

about-updates-title = Обновления

about-updates-desc = Обновления всегда на ваш выбор: TwilightMC никогда не опрашивает сервер в фоновом режиме или ничего не устанавливает без вашего нажатия.

about-updates-deferred = Кнопка "Проверить наличие обновлений" находится на дорожной карте перед бета-версией. До тех пор используйте страницу релизов для проверки тегов и контрольных сумм.

about-update-channel = Обновить канал

about-update-check = Проверить обновления

about-update-checking = Checking GitHub Releases…

about-update-current = Текущая версия: { $version}

about-update-latest = Последнее на { $channel }: { $tag}

about-update-newer = Доступна новая версия.

about-update-current-ok = Вы обновлены на этом канале.

about-update-open = Открыть страницу выпуска

about-update-notes = Примечания к выпуску

about-update-error = Проверка обновлений не удалась: { $error}

about-update-checksums = Проверьте checksums.sha256 перед запуском любой загруженной сборки.

about-channels-title = Обзор канала

about-channel-stable = Конюшня

about-channel-stable-desc = Полностью поддерживаемые релизы; исправляет ошибки только на последних стабильных версиях.

about-channel-star = Звезда (бета)

about-channel-star-desc = Полное замораживание в бета-версии; только исправления ошибок и полировать там землю.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = Быстроходные сборки предварительного просмотра; форматы и флаги могут переключаться между версиями.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = Роллинг сборка от main, заменена на каждый push; никогда не патча.

about-ecosystem-title = Экосистема и поддержка

about-link-issues = Сообщить об ошибке

about-link-crowdin = Переводы Crowdin

about-link-cas = сумерки на crates.io

about-link-discord = Сообщество Discord

about-support-title = Добровольная поддержка

about-support-desc = Сумерки MC бесплатны, без рекламы и телеметрии - безвозмездные средства никогда не продаются.

about-security-title = Безопасность и лицензирование

about-security-desc = Бинарные файлы не подписаны. Перед запуском проверьте загрузки на контрольные суммы.sha256 и воспроизведите их из публичных процессов действий GitHub.

about-license-desc = Многоступенчатая лицензия: утилита (включая светильники) являются Apache-2.0; лаунчер и ящики приложений являются AGPL-3.0-или более поздние.

about-credits-desc = Credits: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin и Twitter Twemoji (CC-BY 4.0); thanks to cheryyy_on_top and mimoji for the Blind/Deaf accessibility inspiration.

about-credits-discord = Сабатанк Discord

## Java auto-download

settings-java-autodownload-title = Автозагрузка Java

settings-java-autodownload-desc = Загрузите проверенные JDK/JRE от официальных поставщиков в сконфигурированную папку Java Runtime. Перед извлечением проверяются контрольные суммы опубликованных файлов.

java-download-major = Версия Java

java-download-action = Скачать и установить

java-download-working = Загрузка Java { $major}.

java-download-done = Установленная Java { $major }: { $path}

java-download-error = Ошибка загрузки: { $error}

## Launcher Home

settings-crash-title = Анонимные отчеты об ошибках

settings-crash-desc = По умолчанию выключено. Ничего не собирается или не отправляется в фоновом режиме. При сбое открывается предварительный просмотр отредактированного отчета и вы решаете, копировать ли его, открыть или отправить его.

settings-crash-enabled = Включить превью отчёта об ошибке

settings-crash-prompt = Спросите перед отправкой отчета об ошибке

settings-crash-endpoint = Сообщить о конечной точке

settings-crash-endpoint-hint = Опциональная HTTPS конечная точка, используемая кнопкой Отправить.

settings-crash-saved = Настройки отчета об ошибке сохранены.

crash-title = Отчет об ошибке (анонимизирован)

crash-warning = Просмотрите все строки ниже. Ничего не отправляется, если вы нажимаете кнопку Отправить.

crash-no-endpoint = Конечная точка не настроена — скопируйте отчёт или откройте проблему.

crash-disable = Больше не спрашивать

crash-copy = Скопировать отчет

crash-copied = Скопировано в буфер обмена.

crash-issues = Открыть трекер задач

crash-send = Отправить отчет

## Developer debug protocol

crash-sending = Отправка…

crash-sent = Отчет отправлен.

crash-error = Отправка не удалась: { $error}

crash-close = Закрыть

header-back-home = Назад на главную

nav-back-home-title = Вернуться к дому

client-oneclient-attribution = Модпак сообщества от Polyfrost • загружен через Modrinth

client-oneclient-attribution-polyfrost = Модпак Сообщества от Polyfrost • загружен из Polyfrost CDN

client-oneclient-mc-version = Версия Minecraft

client-oneclient-fetching = Получение OneClient версий…

client-oneclient-fetching-detail = Чтение подписанного каталога из Modrinth

client-oneclient-refresh = Обновить каталог OneClient

client-oneclient-empty = Нет доступных версий OneClient прямо сейчас.

client-oneclient-install = Установить и запустить

client-oneclient-installing = Установка…

client-oneclient-update = Обновить и запустить

client-oneclient-installed = Установлена { $name}

client-twilightmc-client-title = TwilightMC Клиентский Модпак

client-twilightmc-client-desc = Официальная vanilla+ оптимизация и набор HUD

client-twilightmc-client-coming-soon = Скоро

## Accounts

settings-wallpaper = Обои

settings-wallpaper-desc = Показать фон за лаунчером: выберите комплект сцены или используйте свое собственное изображение.

settings-wallpaper-none = Нет обоев

settings-wallpaper-custom = Пользовательское изображение

settings-wallpaper-choose-image = Выбрать изображение

settings-wallpaper-remove = Удалить обои

settings-wallpaper-dim = Сила наслоения

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Сумерек

settings-wallpaper-preset-ocean = Океан

settings-wallpaper-preset-forest = Леса

settings-emoji-pack = Набор эмодзи

settings-emoji-pack-desc = Обложка используется для эмодзи через лаунчер. Отсутствие глифов возвращается на Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Обложка Twitter · по умолчанию

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = Картинка Google · плоский цвет

emoji-pack-fluent-3d = Fluent 3D

emoji-pack-hint-fluent-3d = Microsoft - глянцевый 3D

emoji-pack-fluent-color = Цвет пламени

emoji-pack-hint-fluent-color = Microsoft artwork · плоский цвет

emoji-pack-fluent-flat = Плоский Fluent

emoji-pack-hint-fluent-flat = Microsoft artwork · минимальный плоский

emoji-pack-fluent-high-contrast = Высокая контрастность

emoji-pack-hint-fluent-high-contrast = Microsoft artwork · жирный контраст

cas-stats-reflinks = Reflinks: { $count}

cas-stats-hardlinks = Hardlinks: { $count}

cas-stats-junctions = Хунчеры: { $count}

cas-stats-symlinks = Симлинки: { $count}

cas-stats-copies = Копии: { $count}

server-tab-overview = Общий обзор

server-tab-analytics = Статистика

server-tab-filesystem = Файловая система

server-tab-snapshots = Снимки

server-tab-schedules = Графики

server-tab-resources = Ресурсы

server-tab-settings = Настройки

server-tab-activity = Активность

server-overview-loader = Погрузчик

server-overview-software = Программный

server-overview-version = Версии

server-overview-java = Java runtime

server-overview-java-auto = Авто обнаружено

server-overview-port = Порт

server-overview-disk-of = { $total}

server-overview-recent = Последние действия

server-overview-no-activity = Нет активности еще.

server-analytics-desc = Live примеры при запуске сервера; история сохранена для этого сеанса.

server-analytics-cpu = ЦП

server-analytics-memory = Память (MiB)

server-analytics-disk = Диск

server-analytics-uptime = Время работы

server-analytics-samples = { $count } образцов

server-analytics-avg = авг

server-analytics-peak = пик

server-analytics-session = сессия

server-analytics-empty-title = Пока нет образцов

server-analytics-empty = Запустите сервер для сбора образцов процессора, памяти, дисков и нерабочих мест.

server-snapshots-desc = Легкие снимки `snapshots/` point-in-time snapshots (версия, размер, метка времени, заметка, отдельно); отличные от `backups/`.

server-snapshots-create = Создать снимок

server-snapshots-created-toast = Снимок создан.

server-snapshots-empty = Снапшоты пока нет.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = Восстановить { $name } над текущими файлами сервера?

server-snapshots-restored = Снимок восстановлен — перезапустите сервер, чтобы применить.

server-snapshots-delete-confirm = Удалить { $name}?

server-schedules-desc = Повторяющиеся задачи, которые запускается лаунчер во время работы сервера.

server-schedules-add = Добавить расписание

server-schedules-empty = Пока нет расписаний.

server-schedules-action = Действие

server-schedules-command = Отправить консольную команду

server-schedules-snapshot = Создать снимок

server-schedules-restart = Перезапустить сервер

server-schedules-command-label = Команда консоли

server-schedules-interval = Каждые (секунды)

server-schedules-interval-hint = Минимум 10 секунд.

server-schedules-enabled = Включено

server-schedules-run-now = Запустить сейчас

server-schedules-executed = Расписание выполнено.

server-schedules-created = Расписание добавлено.

server-schedules-deleted = Расписание удалено.

server-schedules-needs-command = Введите команду консоли для отправки.

server-schedules-never = Никогда

server-schedules-on = На

server-schedules-off = Выкл

server-schedules-toggle = Переключить это расписание

server-schedules-delete-confirm = Удалить расписание { $action}?

server-schedules-col-action = Действие

server-schedules-col-interval = Интервал

server-schedules-col-last = Последний запуск

server-schedules-col-state = Область

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Запланировать огонь только во время работы сервера.

server-resources-desc = Конфигурация Visual сервера и установленные плагины/моды.

server-resources-config = Конфигурация сервера

server-resources-port = Порт

server-resources-max-players = Макс. игроков

server-resources-motd = МОТД

server-resources-difficulty = Сложность

server-resources-gamemode = Режим игры

server-resources-online-mode = Режим онлайн

server-resources-online-hint = Онлайн режим отвергает неавторизованных клиентов. Отключение его требует AuthMeReloaded.

server-resources-saved = Конфигурация сохранена — перезапустите сервер, чтобы применить.

server-resources-content = Плагины и моды

server-resources-content-empty = Файлы .jar пока не установлены.

server-resources-content-hint = Переключить jar, чтобы включить или отключить его, импортируйте настоящие jars для добавления содержимого.

server-resources-import = Импорт .jar

server-resources-imported = { $count } jar(s) импортировано.

server-resources-enabled = Включено

server-resources-disabled = Отключено

server-resources-folder = Папка

server-settings-identity = Идентификатор сервера

server-settings-name = Имя сервера

server-settings-name-hint = Переименование перемещает папку сервера — сначала остановить сервер.

server-settings-rename = Переименовать

server-settings-renamed = Сервер переименован.

server-settings-maintenance = Техническое обслуживание

server-settings-auto-eula = Автоматически принимать EULA

server-settings-auto-eula-hint = Записывает eula=true при каждом запуске.

server-settings-orphan-none = Нет осиротевших процессов.

server-settings-orphan-clean = Очистить сирот

server-settings-danger = Опасная зона

server-settings-delete-hint = Удаляет каталог сервера и каждый файл внутри него.

server-activity-desc = Сохраняется журнал аудита действий лаунчера для этого сервера (последние 200 записей).

server-activity-empty = Нет активности еще.

server-activity-col-time = Время

server-activity-col-event = Событие

server-activity-col-detail = Детали

server-activity-refresh = Обновить

server-activity-started = Сервер запущен

server-activity-stopped = Сервер остановлен

server-activity-killed = Сервер убит

server-activity-orphan_cleaned = Очистка сирот

server-activity-command = Команда отправлена

server-activity-snapshot_created = Снимок создан

server-activity-snapshot_restored = Снимок восстановлен

server-activity-file_modified = Файл изменен

server-activity-file_uploaded = Файл загружен

server-activity-schedule_executed = Расписание выполнено

server-activity-schedule_failed = График не удался

server-activity-renamed = Сервер переименован

server-activity-eula = Настройки EULA изменены

about-link-tangled = Округлённое зеркало (только для чтения)

about-credits-emoji = Обложка эмоций: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) и Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Автозагрузка Java...

java-download-vendor = Поставщик

java-download-image-type = Тип пакета

nav-home = Домашний

page-home-title = Домашний

page-home-subtitle = Ваша библиотека на взгляд

home-eyebrow = Сумеречный лончер MC

home-welcome = С возвращением, { $name}

home-welcome-guest = Добро пожаловать в TwilightMC

home-resume-hint = Ваша последняя сессия: { $name}

home-resume-empty = Выберите экземпляр для начала воспроизведения

home-resume-title = Запустить последний воспроизводимый экземпляр

home-resume = Возобновить последнее воспроизведение

home-recent = Перейти назад в

home-open-library = Открыть библиотеку

home-play = Играть

home-open = Открыть

home-open-title = Открыть папку экземпляра

home-never-played = Никогда не играл

home-playtime-minutes = { $count } мин сыграно

home-playtime-hours = { $count } h сыграно

home-no-recent = Нет недавних экземпляров пока что добавьте их из библиотеки, чтобы начать.

home-discover = Откройте для себя на Моде

home-discover-desc = Популярные проекты сообщества загружены по требованию. Без рекламы, без спонсоров.

home-filter-mods = Моды

home-filter-modpacks = Модули

home-discover-loading = Загрузка проектов…

home-discover-offline = Оффлайн — не удалось добраться до Мотрока.

home-discover-empty = Ничего актуального в данный момент.

home-retry = Повторить

home-install = Установить

home-installed = Установлена { $name}

home-need-instance = Сначала создайте экземпляр, а затем установите моды из Дома.

home-view-project = Вид

home-system = Системный снимок

home-servers-card = Серверы и P2P

home-servers-card-desc = Управление вашими серверами и соединениями с пирами

home-cas-card = Область CAS сохранена

home-cas-card-desc = { $size } в общем хранилище ссылок

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = Только для режима разработчика. Эти конечные точки открывают состояние локального лаунчера — связывают их на локальный хост и требуют API ключ, прежде чем раскрывать их в любом месте.

settings-dev-debug-http-plain-warning = Обычный HTTP: трафик не зашифрован.

settings-dev-debug-no-auth-warning = Ключ API не установлен: каждому локальному вызывающему доверяется.

settings-dev-debug-http-enabled = Включить HTTP-отладочную точку

settings-dev-debug-protocol-port = Порт

settings-dev-debug-http-tls = Использовать TLS

settings-dev-debug-http-bind = По умолчанию привязано к 127.0.0.1.

settings-dev-debug-mcp-enabled = Включить конечную точку MCP

settings-dev-debug-mcp-port = Порт MCP

settings-dev-debug-mcp-bind = По умолчанию привязано к 127.0.0.1.

settings-dev-debug-require-key = Требовать API-ключ

settings-dev-debug-no-key = Ключ не создан

settings-dev-debug-generate-key = Сгенерировать ключ

settings-dev-debug-clear-key = Очистить

settings-dev-debug-copy-key = Копировать

settings-dev-debug-cert = Сертификат

settings-dev-debug-cert-pending = еще не сгенерировано

settings-dev-debug-copy-cert = Копировать путь

settings-dev-debug-scopes = Чтение рамок

settings-dev-debug-copy-mcp = Копировать конфигурацию MCP

settings-dev-debug-protocol-refresh = Обновить

settings-dev-debug-protocol-export = Экспорт трассировки

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = Событий отладки еще не захвачено.

settings-dev-debug-key-generated = Ключ API создан.

settings-dev-debug-copied = Скопировано в буфер обмена.

## Packs

packs-delete-title = Удалить { $name}

wizard-modrinth-packs = Модные наборы мудрости

wizard-modrinth-search = Поиск мод-паков Modrinth…

wizard-technic-packs = Технические модули

wizard-technic-search = Поиск наборов модификаций…

wizard-atlauncher-packs = Модули ATLauncher

wizard-atlauncher-search = Поиск наборов модулей ATLauncher…

wizard-atlauncher-loading = Загрузка наборов модулей ATLauncher…

wizard-atlauncher-empty = Нет наборов модулей ATLauncher, соответствующих этому поиску.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = Лента зверя

wizard-ftb-import-only = Пакеты FTB только импортированы. Загрузите пакет с помощью FTB App или с помощью фид-зверя. , затем импортируйте архив здесь. TwilightMC не использует FTB API ключ.

wizard-ftb-import-action = Импортировать FTB пакет

wizard-pack-version = Версии

wizard-pack-install = Установить

wizard-pack-installing = Установка…

settings-services-pastebin = Служба Pastebin

settings-services-pastebin-desc = Необязательный журнал / выгрузка и совместное использование. Тип, URL-адрес и токен сохраняются; пустой URL-адрес использует сервис по умолчанию.

settings-pastebin-type = Вставить тип сервиса

settings-pastebin-base-url = Базовый URL

settings-pastebin-token = API token

settings-pastebin-token-placeholder = опционально

settings-services-servers = Серверы сервиса

settings-metadata-server = Сервер метаданных

settings-metadata-server-desc = Основной URL пользовательского мета v1, пустой = цепочка отказов Mojang/Prism/Freesm.

settings-assets-server = Сервер активов

settings-fml-libraries-server = Устаревший сервер библиотек FML

settings-fml-libraries-server-desc = Пользовательский URL базовых библиотек Forge/FML (Minecraft 1.5.2 и выше); пустой = по умолчанию.

settings-user-agent = User Agent

settings-use-default = Использовать по умолчанию

settings-services-api-keys = Ключи API

settings-msa-client-id = Аутентификация Microsoft (MSA Client ID)

settings-msa-client-id-desc = Пользовательское переопределение; пустой = встроенный по умолчанию.

settings-modrinth-token = Модный напиток (токен Моды Моды)

settings-modrinth-token-placeholder = необязательный персональный токен

settings-modrinth-token-desc = Необязательный персональный токен, прикрепленный через Авторизацию при настройке; пустой = без ключа. Никогда не показывается после сохранения.

settings-technic-key = Технический (Technic API / ключ платформы)

settings-technic-api-base = Базовый URL-адрес API Technic

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = Сервисы сохранены.

wizard-curseforge-packs = Модные пакеты CurseForge

wizard-curseforge-search = Поиск CurseForge мод-паки…

wizard-curseforge-keyless = CurseForge нужен ключ API и включенная интеграция. Настройте его в Настройки-> Услуги -> API Keys -> CurseForge.

wizard-curseforge-manual-fallback = Открыть в браузере для ручной загрузки

worlds-browse-curseforge = Просмотр миров CurseForge

worlds-curseforge-title = Миры CurseForge

worlds-curseforge-notice = CurseForge миры требуют CurseForge + ключ API. Если мир заблокирован для распространения, откройте его в вашем браузере и импортируйте вручную.

worlds-curseforge-install = Установить

worlds-curseforge-blocked = Заблокирован для распределения

worlds-curseforge-installed = Мир CurseForge установлен.

settings-pastebin-type-custom = Свой

platform-custom = Свой

platform-import = Импорт

platform-atlauncher = Боеприпасы

platform-curseforge = Кузница

platform-ftb = FTB

platform-modrinth = Модный напиток

platform-technic = Технический

loader-none = Нет

loader-neoforge = НеоКузница

loader-forge = Кузница

loader-fabric = Полотно

loader-quilt = Квилт

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Очистка

loader-legacy-fabric = Наследие Полотно

loader-horizon = Горизонт (Rust)

browse-search-worlds-curseforge = Поиск миров CurseForge.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}

browse-worlds-filter = Только для загрузки

browse-worlds-no-downloadable = Миры для скачивания не соответствуют этому фильтру.

browse-worlds-searching = Поиск CurseForge.

browse-worlds-files-loading = Загрузка файлов мира.

browse-worlds-select = Выберите мир, чтобы исследовать его.

browse-worlds-files-empty = Для этого мира нет файлов.

browse-worlds-file-version = Файл мира

browse-worlds-download-install = Скачать и установить мир

browse-worlds-installing = Установка мира.

browse-worlds-blocked-fallback = Этот мир заблокирован для распространения. Откройте страницу CurseForge в вашем браузере, чтобы загрузить его вручную.

browse-worlds-open-page = Открыть CurseForge

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = Заблокирован для распределения

download-stage-downloading = Скачивание

download-stage-installing = Установка

download-stage-resolving = Разрешение

download-stage-extracting = Извлечение

edit-components-loader-version = Версия загрузчика: { $version}

edit-components-loader-latest = последняя стабильная

edit-loader-title = Сменить загрузчик модов

edit-loader-desc = Обновляет метаданные этого экземпляра. Загрузка файлов загружается при запуске; файлы не копируются.

edit-loader-horizon-note = Горизонт является собственным двигателем ржавчины и не может быть переключен отсюда.

edit-select-loader = Mod loader

edit-loader-version = Версия загрузчика (пустая = последняя стабильная)

edit-loader-save = Применить погрузчик

edit-loader-saving = Применение.

edit-loader-saved = Загрузчик модов обновлен.

edit-vanilla-title = Загрузчик модов не установлен

edit-vanilla-desc = Экземпляры Vanilla и Horizon не могут запускать моды. Установите Fabric, Quilt, Forge, NeoForge или другой поддерживаемый загрузчик в компонентах Version и вернитесь назад к добавлению модов.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = Установите загрузчик модов перед загрузкой модов.

edit-show-incompatible = Показать несовместимые

edit-sort-enabled = Включено

edit-sort-name = Наименование

edit-sort-version = Версии

edit-sort-size = Размер

edit-sort-modified = Изменено

edit-mods-no-match = Нет установленных модов, соответствующих этому фильтру.

edit-mod-actions = Действия

edit-mod-details = Mod details

edit-mod-enabled = Включено

edit-mod-disabled = Отключено

edit-mod-description-empty = Метаданные этого мода не содержат описания.

edit-mod-mc-version = Майнкрафт

edit-mod-filename = Файл

edit-mod-incompatible-badge = Несовместимый

edit-mod-incompatible-version = Этот мод не был создан для Minecraft { $version}.

edit-select-mod-hint = Выберите мод, чтобы проверить его метаданные и включить, отключить или удалить его.

edit-view-configs = Конфигурация

edit-view-configs-title = Открывает папку конфигурации экземпляра

mod-show-incompatible = Показать несовместимые

mod-incompatible = Несовместимый

mod-incompatible-title = Несовместимая версия

mod-incompatible-confirm = Эта версия не соответствует версии Minecraft экземпляра. Установить ее в любом случае?

mod-install-anyway = Всё равно установить
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Некоторые моды не могут быть загружены автоматически

curse-blocked-explain = Эти CurseForge моды заблокированы для сторонних дистрибутивов или не могут быть решены. Загрузите их в вашем браузере, затем TwilightMC автоматически устанавливает jars в minecraft/mods.

curse-blocked-mod-name = Mod

curse-blocked-open = Открыть

curse-blocked-open-all = Открыть все

curse-blocked-downloads-watcher = Просмотр папки загрузок для поиска .jar файлов

curse-blocked-watching = Просмотр загрузок

curse-blocked-installed = Установлено

curse-blocked-still-missing = Все еще отсутствует

curse-blocked-exact-url = Точная ссылка на скачивание
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Данные по модулям

modgrade-view-page = Просмотр в Modgrade

modgrade-confirmed-malware = Подтверждение вредоносного ПО

modgrade-warning = Предупреждение о безопасности

modgrade-blocked-download = Загрузка заблокирована: вредоносное ПО подтверждено на этой платформе

modgrade-not-checked = Не проверено

modgrade-offline = Офлайн: использование кэшированных данных безопасности

modgrade-feed-enabled = Лента вредоносных программ в модном режиме (оффлайн, нулевое телеметрия)

modgrade-live-lookup-enabled = Поиск проекта в формате мод-град (opt-in)

modgrade-settings-section = Безопасность модграда

settings-instances-source = Источник каталогов экземпляров

settings-instances-source-twilightmc = Директория TwilightMC

settings-instances-source-prism = Призма / MultiMC каталог

settings-instances-source-freesm = Каталог Freesm

settings-instances-source-auto = Авто (предпочтительнее призма/Фризм)

dialog-export-mrpack = Экспортировать пакет морозов

filter-mrpack = Пакет водки (.mrpack)

edit-export-mrpack = Экспорт .mrpack

settings-unlocked-secrets = Разблокированные секреты

settings-unlocked-secrets-desc = Секретные темы, которые вы открыли.

settings-secret-theme = Секретная тема

easter-egg-unlocked = Секретная тема разблокирована: { $name}

badapple-title = Плохое Apple!!

badapple-play = Играть

badapple-pause = Пауза

badapple-reset = Reset

badapple-close = Закрыть

badapple-canvas-label = Неверная анимация яблочного силуэта

badapple-note = Монохромный атрибут силуэта. Аудио не комплектуется.

theme-preset-christmas-dark = Рождественский темный

theme-preset-christmas-light = Рождественский фонарь

settings-seasonal-theme = Сезонная тема (Авто Рождество в декабре)

settings-seasonal-theme-desc = Автоматически переключать на Рождественский темный или Свет во время декабря.

settings-seasonal-enabled = Сезонная тема включена.

settings-seasonal-disabled = Сезонная тема отключена.

settings-december-banner = Декабрь — попробуйте Рождественский темный / свет?

settings-december-apply = Применить тему «Рождество»

settings-december-dismiss = Отклонить
# Version Components (Prism-style component stack)

vc-loading = Загрузка компонентов.

vc-filter-placeholder = Фильтр компонентов.

vc-col-name = Наименование

vc-col-version = Версии

vc-col-type = Тип

vc-kind-minecraft = Майнкрафт

vc-kind-loader = Mod Loader

vc-kind-intermediary = Сопоставления посредников

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = Свой

vc-badge-custom = Свой

vc-badge-disabled = Отключено

vc-toggle-enabled = Включить/выключить

vc-saved = Компонент сохранен.

vc-removed = Компонент удален.

vc-customized = Компонент настроен в локальный патч.

vc-reverted = Локальный патч вернулся.

vc-version-changed = Версия установлена в { $version}.

vc-patch-saved = Патч сохранен.

vc-added = Компонент добавлен.

vc-jarmod-added = Jar mod добавлен.

vc-install-loader = Установить загрузчик...

vc-change-version = Изменить версию...

vc-move-up = Переместить вверх

vc-move-down = Вниз

vc-remove = Удалить

vc-customize = Настроить

vc-revert = Восстановить

vc-edit-json = Изменить JSON...

vc-add-empty = Добавить пусто...

vc-add-jarmod = Добавить в Minecraft.jar...

vc-download-all = Скачать все

vc-reload = Reload

vc-apply = Применить

vc-add = Добавить

vc-loader-installed = Загрузчик установлен.

vc-loader-note = Соответствующие промежуточные сопоставления и LWJGL автоматически добавляются при необходимости.

vc-mapping-version = Версия Intermediary (пустой = совпадение с Minecraft)

vc-mapping-version-hint = матч с Minecraft

vc-change-version-title = Изменить версию: { $name}

vc-version-search = Поиск версий.

vc-version-manual = Или введите версию вручную.

vc-no-versions = Версии не найдены.

vc-type-release = Релиз

vc-type-snapshot = Snapshot

vc-type-old-beta = Старая бета-версия

vc-type-old-alpha = Старый Альфа

vc-recommended = рекомендуемый

vc-detail-kind = Вид

vc-detail-local-patch = Локальный патч

vc-detail-requires = Требуется

vc-edit-json-hint = Редактирование локальных патчей/<uid>.json переопределения. UID не может быть изменен.

vc-empty-name = Имя компонента

vc-download-all-done = Полученные компоненты { $count}.

vc-detail-provenance = Доказательство

vc-provenance-upstream = Восходящий мета

vc-detail-conflicts = Конфликты

common-copied = Скопировано

server-copy-failed = Не удалось скопировать

server-state-crashed = Сбой

server-section-minecraft = Майнкрафт

server-tab-software = Программный

server-tab-plugins = Плагины

server-address = Адрес сервера

server-backups-open = Открыть

server-snapshots-note = Примечание

server-snapshots-meta = Версия / файлы

server-snapshots-created = Снимок создан.

server-software-desc = Сохраняются `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt`.

server-software-current = Текущее

server-software-label = Серверное программное обеспечение

server-software-version = Версия Minecraft

server-software-loader-version = Версия загрузчика (опционально)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` сохраняется; повторно решается старый артефакт.

server-software-blocked-running = Остановить сервер перед изменением программного обеспечения.

server-software-applying = Применение.

server-software-apply = Применить программное обеспечение

server-software-updated = Серверное программное обеспечение обновлено.

server-plugins-desc = Управляйте `.jar в `plugins/` (Paper/Purpur/Velocity) или `mods/` (Фабрика/Forge/NeoForge); включить/отключить (`.jar.disabled`), upload, delete и 1 клик установки из Modrinth.

server-plugins-add-local = Загрузить .jar

server-plugins-empty = Плагины/моды не установлены.

server-plugins-added = Дополнение добавлено.

server-plugins-installed = Плагин установлен.

server-plugins-delete-confirm = Удалить { $name}?

server-plugins-enable = Включить

server-plugins-disable = Отключено

server-plugins-search-placeholder = Поиск плагинов Modrink / модов...

server-plugins-no-results = Нет результатов.

server-plugins-install = Установить

server-stop = Остановить

security-passed = Безопасный / Пройден

security-warning = Предупреждение

security-confirmed-malware = Подтверждение вредоносного ПО

security-unverified = Непроверенные / очищенные

security-not-checked = Не проверено

security-scan-safety = Сканировать безопасность

security-scan-plugins-safety = Сканировать плагины безопасности

security-scanning = Сканирование.

security-scanned = Проверка безопасности завершена.

security-scan-failed = Сканирование не удалось.

security-attribution = Данные о безопасности по модулям.

security-section = Сканирование и вредоносных программ

security-offline-note = Offline malware.json feed uses zero per-mod telemetry; live lookup only queries public Modrinth/CurseForge IDs or selected file hashes when triggeed.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Хэш-проверка Modrinth (version_file SHA-1)

security-block-malware = Подтвержденные вредоносные программы не могут быть загружены.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java и память

inst-settings-tab-window = Окно и консоль

inst-settings-tab-env = Окружение и команды

inst-settings-tab-notes = Примечания

inst-settings-override = Переопределить глобальные настройки

inst-settings-reset = Сбросить настройки по умолчанию

inst-settings-save = Сохранить настройки

inst-settings-saved = Настройки экземпляра сохранены.

inst-settings-reset-done = Переопределения экземпляра сброшены на глобальные значения по умолчанию.

inst-settings-loading = Загрузка настроек экземпляра...

inst-settings-save-failed = Не удалось сохранить настройки экземпляра.

inst-settings-using-global = Использование глобальных настроек лаунчера.

inst-settings-java-title = Установка Java

inst-settings-java-select = Найден исполняемый файл Java

inst-settings-java-auto = Автоопределение / Глобальный по умолчанию

inst-settings-java-path = Пользовательский исполняемый файл Java

inst-settings-java-path-placeholder = Путь к исполняемому javaw / java

inst-settings-java-browse = Обзор...

inst-settings-java-skip-compat = Пропустить проверку совместимости Java

inst-settings-memory-title = Собиратель памяти и мусора

inst-settings-memory-min = Минимальная память (MiB)

inst-settings-memory-max = Максимум памяти (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = По умолчанию

inst-settings-gc-auto = Авто

inst-settings-gc-zgc = Генерирующий ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = G1GC Айкара

inst-settings-gc-custom = Свой

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = Приложение аргумента

inst-settings-jvm-mode-replace = Замените глобальные арги JVM

inst-settings-jvm-mode-append = Добавить в глобальные JVM арги

inst-settings-jvm-args-placeholder = напр. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Игровое окно

inst-settings-window-maximized = Развертывание / полноэкранный запуск

inst-settings-window-width = Ширина окна (px)

inst-settings-window-height = Высота окна (px)

inst-settings-console-title = Консоль и Аккаунт

inst-settings-console-inherit = Наследовать мир

inst-settings-console-yes = Да

inst-settings-console-no = Нет

inst-settings-show-console = Показывать консоль во время работы

inst-settings-auto-close-console = Автозакрытие консоли при чистом выходе из игры

inst-settings-account-label = Предпочитаемый аккаунт

inst-settings-account-global = Использовать активный глобальный аккаунт

inst-settings-env-title = Переменные окружения

inst-settings-env-desc = Пользовательские переменные окружения переданы дочернему процессу Minecraft.

inst-settings-env-key = Имя переменной

inst-settings-env-value = Значение

inst-settings-env-add = Добавить переменную

inst-settings-env-empty = Не определены переменные окружения для каждого экземпляра.

inst-settings-commands-title = Запуск команд и хуков

inst-settings-commands-warning = Примечание безопасности: команды Wrapper, pre-launch, post-exit выполняются непосредственно с вашими привилегиями локального пользователя. Только вводите команды, которым вы доверяете.

inst-settings-wrapper-cmd = Оберпечная команда

inst-settings-wrapper-placeholder = напр. gamemoderun или mangohud --dlsym

inst-settings-prelaunch-cmd = Команда предварительного запуска

inst-settings-prelaunch-placeholder = Выполняется до запуска Minecraft (запуск абортов вне нуля)

inst-settings-postexit-cmd = Команда после выхода

inst-settings-postexit-placeholder = Выполняется после выхода из Minecraft

inst-settings-commands-vars-hint = Доступные переменные: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Примечания к экземпляру

inst-settings-notes-desc = Личные заметки, напоминания о модпаке или адреса сервера для этого экземпляра.

inst-settings-notes-placeholder = Написать заметки для этого экземпляра...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Автоматически оптимизировать и дедуплировать после установки

cas-auto-deduplicate-desc = Выполняет неблокирующую фоновую deduplication модов/, resourcepacks/, и shaderpacks/ в глобальный CAS магазин при включении нулевой ссылки копий.

security-partly-checked = Частично проверено

security-modgrade-lookup = Поиск в мод-графе

security-modgrade-lookup-title = Запуск проверки API поиска проекта Modgrade

security-modgrade-looking-up = Идёт поиск...

security-modgrade-lookup-done = Поиск по модулю завершен ({ $count } элемент(ов) проверено).

security-modgrade-lookup-failed = Не удалось выполнить поиск в Modgrade.

security-modgrade-view-page = Просмотр в Modgrade
