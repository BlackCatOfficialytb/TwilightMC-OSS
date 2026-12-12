# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = Откажи

common-save = Сачувај

common-close = Затвори

common-open = Отвори

common-reset = Ресетовати

common-restore = Обнови

common-delete = Избриши

common-clear = Јасно

common-copy = Копирај

common-rename = Преименуј

common-back = Назад

common-next = Следеће

common-add = Додај

common-retry = Поново покушај

common-refresh = Освежи

common-loading = Учитавање…

common-unknown = непознато

common-none = никада

common-on = на

common-off = искључено

common-active = Активан

common-default = подразумјевано

common-custom = по мери

common-ok = У реду

backend-unavailable = Таури бекенд није доступан у овом прегледу.

app-document-title = Смркaвa МЦ

## Alerts and toasts

alert-title = Упозорење

alert-cancel = Откажи

alert-ok = У реду

toast-dismiss = Кликните да отклоните

toast-region-label = Обавештења

toast-logs-copied = Лог фајлови копирани у међуспремник.

toast-copy-failed = Копирање је неуспело: { $error}

toast-launch-failed = Лансирање је неуспело: { $error}

toast-renamed = Преименовано у { $name}.

toast-rename-failed = Преименовање није успело: { $error}

toast-exported-twpack = Извезен { $name } као .twpack.

toast-export-failed = Извоз је пропао: { $error}

toast-shortcut-created = Направљен пречица: { $path}

toast-shortcut-failed = Пречица није успела: { $error }

## Application shell

app-name = Смркaвa МЦ

app-channel = Бета

app-version = TwilightMC { $version}

nav-instances = Инстанце

nav-servers = Сервери и П2П

nav-downloads = Преузимања

nav-settings = Подешавања

nav-accounts = Рачуни

nav-add-instance = Додај инстанцу

nav-manage-accounts = Управљање налозима

nav-manage-signin = управљање и пријављивање

nav-expand-sidebar = Прошири бочну траку

nav-collapse-sidebar = Сакриј бочну траку

nav-back-instances-title = Повратак у библиотеку инстанци

mode-launcher = Ланчер

mode-client = Клијент

status-ready = Спремно

status-launching = Покретање { $name }…

status-launching-server = Покретање { $name } → { $server }…

status-launching-world = Покретање { $name } → свет "{ $world }"…

status-launch-failed = Лансирање је неуспело

status-modpack-installed = Модпак је инсталиран.

status-instance-trash = Инстанца је премештена у отпад.

status-instance-deleted = Инстанца је избрисана.

status-moved-group = Премештен { $name } на { $group}.

status-ungrouped = { $name } није у групи.

status-copied = Копирано { $name}.

status-copy-failed = Копирање је неуспело: { $error}

status-renamed = Преименовано { $name } у { $newName}.

status-exported = Извезено у { $path}.

status-packing = Паковање са 7z…

status-shortcut-created = Направљен пречица: { $path}

status-instance-created = Инстанца { $name } креирана.

status-twpack-imported = .twpack увезен.

status-file-picker-unavailable = Изабрач фајлова није доступан у овој изградњи.

status-java-saved = Подешавања Јаве сачувана.

status-folders-updated = Фолдери су ажурирани.

status-staging-cleaned = Сцена је очишћена.

page-instances-title = Инстанце

page-instances-subtitle = Ваша библиотека — отворите чаробњака или отпустите пакет.

page-servers-title = Сервери и П2П

page-servers-subtitle = Креирајте и покрените локалне сервере помоћу Minekube Connect тунела.

page-downloads-title = Преузимања

page-downloads-subtitle = Директни преузимања ће бити доступни у каснијој фази.

header-back-instances = Повратак на инстанце

action-add-instance = Додај инстанцу

action-instance-folder = Папка инстанце

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Подешавања

filter-instances = Филтрирајте инстанце…

console-title = Фиока конзоле (логови у реалном времену)

console-running = трчање

console-clear = Јасно

console-copy = Копирај

console-kill = Убиј

console-hide = Сакриј

console-collapse = Сакриј конзолу

console-expand = Прошири конзолу

console-collapse-short = Срушити се

console-kill-title = Убијте процес игре

console-empty = Излаз игре се појављује овде када покренете игру.

console-kill-requested = Убијање затражено

console-exit-code = Launcher discovered that the process had terminated, with exit code { $code }, or 0x{ $hex }.

## Instance grid and card

grid-aria = Инстанце

grid-no-match = Ниједна инстанца не одговара "{ $query }".

grid-empty-title = Још нема случајева

grid-empty-body = Креирајте једну из листе верзија или убаците .mrpack / .twpack у чаробњака.

grid-add = Додај инстанцу

instance-never-played = Никад није играо

instance-menu = Мени

instance-play = Пуни

instance-edit = Уреди инстанцу

instance-open-folder = Отвори фасциклу

instance-view-logs = Прикажи записе

instance-delete = Избриши

instance-meta-never = Мајнкрафт { $version}

instance-meta-played = Minecraft { $version }, последњи пут играно на { $date }, укупно играно { $duration }

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } инсталирано

instance-name = Име инстанце

## Instance context panel

ctx-aria = Подешавања изабраног примера

ctx-close-title = Затвори панел (Esc)

ctx-close-aria = Одаберите и затворите панел инстанце

ctx-change-icon-title = Промени икону инстанце

ctx-change-icon-aria = Промени икону за ову инстанцу

ctx-rename-title = Преименујте инстанцу

ctx-rename-aria = Преименујте инстанцу

ctx-group = Група

ctx-launch-title = Лансирање { $name}

ctx-launch-running = Игра се већ изводи

ctx-kill-title = Зауставите игру трчања

ctx-change-group-title = Преместите ову инстанцу у другу групу

ctx-group-none = Ниједна група

ctx-new-group = Нова група…

ctx-add-group = Додај

ctx-folder-title = Отвара фасциклу инстанце

ctx-folder-unknown = Складиште непознато

ctx-export-zip-title = Извезите ову инстанцу као .zip

ctx-export-twpack-title = Извезите ову инстанцу као компримовани .twpack (7z)

ctx-copy-title = Клонирај ову инстанцу

ctx-shortcut-title = Креирајте пречицу на радној површини која покреће ову инстанцу.

action-launch = Лансирање

action-kill = Убиј

action-edit = Уреди

action-change-group = Промени групу

action-folder = Фолдер

action-export = Извоз

action-export-twpack = Извези .twpack

action-copy = Копирај

action-delete = Избриши

action-shortcut = Креирај пречицу

action-rename = Преименуј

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

client-no-account = Није изабран ниједан налог

client-no-account-body = Изаберите или креирајте налог да бисте овде видели свог лика.

client-open-accounts = Отвори менаџер налога

client-skin-title = Замени ПНГ коже

client-cape-title = Замени PNG плашта

client-reset-title = Повратак на подразумевани изглед

client-skin = Кожа…

client-cape = Капе…

client-reset = Ресетовати

client-quick-launch = Брзо покретање

client-no-instances = Још нема случајева

client-console-title = Отвори фиоку конзоле

client-console = Конзола

client-launch = ПОКРЕНИ ИГРУ

client-game-running = Покретање игре…

client-no-instance = није изабран ниједан пример

client-my-servers = Моји сервери

client-servers-note = Само ти одлучујеш шта овде живи

client-join = Придружите се

client-join-title = Придружите се { $address } са { $instance}

client-remove-pin = Уклоните са мојих сервера

client-no-pins = Још нема прикованих сервера — додајте један испод.

client-pin-name = Име

client-pin-address = домаћин.или.ип[:порт]

client-pin = Закачи

client-pin-invalid = Адреса мора бити име хоста (опционално хост:порт).

accounts-overview = Преглед

accounts-add = Додај налог

accounts-saved = Сачувани рачуни

accounts-sections-aria = Одељци рачуна

accounts-overview-title = Преглед налога

accounts-overview-desc = Лансирања карактера користе спољашњи слој шешира/јакне.

accounts-preview-title = Преглед { $name}

accounts-active-badge = АКТИВНО

accounts-uuid = UUID профила

accounts-skin-source = Извор коже

accounts-cape = Кап

accounts-renewable = Обновни токен

accounts-skin-default = подразумјевано (Стив/Алекс)

accounts-skin-custom = прилагођена позадина

accounts-cape-custom = поруџбина капут

accounts-none = никада

accounts-token-yes = да — доступано тихо освежавање

accounts-token-no = не

accounts-empty-title = Још нема налога

accounts-empty-body = Додајте офлајн профил, пријавите се преко Ely.by или Microsoft-а, или укажите на било који прилагођени Yggdrasil сервер — све се налази у одељку "Додавање налога".

accounts-add-one = Додајте налог

accounts-add-title = Додај налог

accounts-add-desc = Офлајн профили, Ely.by (код прегледача или уређаја), Microsoft и прилагођени Yggdrasil сервери.

accounts-saved-title = Сачувани налози

accounts-saved-desc = Поставите активни профил, тихо обновите токене, уредите скинове — или уклоните налоге.

account-type-offline = Офлајн

account-type-microsoft = Мајкрософт

account-type-elyby = Ели.бай

account-type-yggdrasil = Игдрасиљ

account-skin-cape-title = Кожа и огртач

account-refresh-title = Тихо обнови токен овог налога

account-refreshing = Освежавајући…

account-refresh = Освежи токен

account-set-active = Постави активно

account-remove = Уклони

accounts-remove-confirm-title = Уклоните { $name}?

accounts-remove-confirm = Овај налог и његови сачувани подаци о кожи биће уклоњени из покретача. Можете их поново додати касније.

accounts-removed = Налог уклоњен

account-no-accounts = Још нема налога — додајте један изнад.

account-skin-label = Кожа:

account-cape-label = Кап:

account-editor-save = Сачувај

account-editor-clear = Јасно

choose-skin = Изаберите PNG кожу

choose-cape = Изаберите пелерин PNG

filter-png-textures = PNG текстуре

## Sign in

signin-tab-offline = Офлајн

signin-tab-elyby = Ели.бай

signin-tab-microsoft = Мајкрософт

signin-tab-custom = По мери

signin-offline-placeholder = Офлајн корисничко име (3–16 слова, цифара, _)

signin-offline-uuid = Преглед JVM UUID v3:

signin-offline-note = Без лозинке, без аутентификације — игра се изводи под овим корисничким именом са детерминистичким офлајн UUID-ом.

signin-add = Додај

signin-ms = Пријавите се помоћу Мајкрософта

signin-ms-note = Код уређаја отвара пријаву на microsoft.com/link — лозинка никада не улази у ланчер.

signin-requesting = Захтевање кода уређаја…

signin-enter-code = Унесите овај код на

signin-device-code = Код уређаја

signin-copied = Копирано

signin-copy-code = Копирај код

signin-restart = Поново покрени

signin-waiting = Чекам да завршите пријаву на…

signin-signed-in = Пријављено - налог сачуван.

signin-ely-done = Пријављено - налог Ely.by је сачуван и активан.

signin-another = Пријавите се на други налог

signin-ely-title = Пријавите се преко Ely.by

signin-ely-browser = Пријавите се преко прегледача (препоручује се)

signin-ely-waiting = Чекање прегледача…

signin-ely-browser-note = Отвара account.ely.by у вашем прегледачу и аутоматски се враћа — лозинка никада не улази у ланчер.

signin-ely-device = Уместо тога користите код уређаја.

signin-ely-open = Отвори страницу

signin-ely-classic = Класично пријављивање (резервно) — корисничко име и лозинка

signin-ely-classic-note = Ваша кожа, огртач и UUID долазе директно са Ely.by. Лаунчери убризгавају SHA-256 верификовани authlib-injector агент усмерен ка authserver.ely.by — нема URL-а за конфигурисање.

signin-username-email = Ely.by корисничко име или имејл

signin-password = Лозинка

signin-signing-in = Пријављивање на…

signin-sign-in = Пријавите се

signin-custom-url = URL сервера (аутхлиб-инјектор)

signin-custom-username = Корисничко име (3–16 слова, цифара, _)

signin-skin-png = Кожа PNG:

signin-cape-png = Капе ПНГ:

signin-add-custom = Додајте прилагођени налог

signin-custom-note = Ланчер аутоматски преузима SHA-256 верификовани authlib-injector агент у директоријум <shared>/libraries/ при следећем покретању овог налога.

## Settings

settings-sections-aria = Подешавања одељци

settings-back-title = Повратак у библиотеку инстанци

settings-appearance = Изглед

settings-java = Јава и меморија

settings-horizon = Хоризон мотор

settings-storage = Фолдери

settings-api = Услуге

settings-accessibility = Приступачност

settings-about = О нама и новости

settings-accounts-title = Отвори страницу наменских рачуна

settings-appearance-title = Изглед

settings-appearance-desc = Тематски режим и акценат који мења боје целог ланчера.

settings-theme = Тема

settings-theme-ground-title = { $name }: { $ground }

settings-dark-ground = Тамно тло

settings-light-ground = Светло браон

settings-accent = Акцентна боја

settings-icon-pack = Паковање икона

settings-icon-pack-desc = Скуп глифова који се користи у целом ланчеру. Fluent (Auto) прати тему.

pack-hint-fluent-auto = Фрисем Флуент · прати тему

pack-hint-fluent = Фрисем Флуент · светла мастила

pack-hint-fluent_dark = Фрисем Флуент · бела мастила

pack-hint-breeze_dark = Призма · KDE Breeze тамно

pack-hint-breeze_light = Призма · KDE Breeze светло

pack-hint-pe_colored = Призма · пунобојна ПЕ

pack-hint-twemoji = Емотиконски глифови · класични изглед

theme-preset-twilight-dark = Смрачак мрака

theme-preset-twilight-light = Смерка светлост

theme-preset-catppuccin-latte = Каппучино лате

theme-preset-catppuccin-frappe = Катпучин фрапе

theme-preset-catppuccin-macchiato = Каппучино макијато

theme-preset-catppuccin-mocha = Катпучино мока

theme-preset-nord = Север

theme-preset-tokyo-night = Токијска ноћ

theme-preset-gruvbox-dark = Грувбокс Дарк

theme-preset-gruvbox-light = Грувбокс Лајт

theme-preset-high-contrast = Висок контраст

icon-pack-fluent-auto = Флуент (Ауто)

icon-pack-fluent = Флуент Лајт

icon-pack-fluent_dark = Флуент Дарк

icon-pack-breeze_dark = Бриз Дарк

icon-pack-breeze_light = Бриз Лајт

icon-pack-pe_colored = Призма ПЕ обојена

icon-pack-twemoji = Твемоджи

settings-custom-theme = Креирајте прилагођену тему

settings-custom-theme-desc = Саставите своју палету; она се налази у овом прегледачу и придружује се решетки изнад.

settings-theme-name = Име теме

settings-ground-type = Тип земље

settings-dark = Тамно

settings-light = Лагано

settings-token-bg1 = Платно

settings-token-bg2 = Површина

settings-token-bg3 = Суптилан

settings-token-border1 = Граница

settings-token-fg1 = Текст

settings-token-fg2 = Пригушен текст

settings-token-accent1 = Акценат

settings-token-accent2 = Звездани акценат

settings-token-color-label = { $label } боја

settings-token-hex-label = { $label } хекс

settings-clone-theme = Клонирај активну тему

settings-save-theme = Сачувај тему

settings-import-export = Увоз / извоз

settings-theme-json = Улепите овде извезен JSON тема

settings-export-draft = Извези нацрт

settings-import-json = Увоз из JSON-а

settings-clone-title = Копирајте боје активне теме у градитељ.

settings-export-title = Уноси градитељски нацрт у поље

settings-import-title = Сачувајте JSON у пољу као прилагођену тему и примените је

settings-custom-loaded = Учитани токени активне теме — прилагодите и сачувајте.

settings-theme-saved = Сачувано "{ $name}".

settings-theme-deleted = Тема избрисана.

settings-theme-exported = Тема JSON-а написана испод — копирајте је да бисте је поделили.

settings-theme-expected = Очекивао је тематски објекат.

settings-theme-imported = Увезено "{ $name }".

settings-theme-import-failed = Увоз је пропао: { $error}

settings-delete-theme = Избриши { $name}

settings-language = Језик

settings-language-desc = Изаберите језик покретача. Промене се примењују одмах.

language-en-US = Амерички енглески

language-vi-VN = Вијетнамски (у току)

settings-language-translations-title = Помозите у преводу TwilightMC

settings-language-fluent-desc = Све стрингove су Project Fluent .ftl фајлови у locals/<lang>/main.ftl. Преводи се воде заједницом на Crowdin-у — за недостајуће језике се користи енглески.

settings-crowdin = Преведите на Crowdin

settings-java-title = Јава и меморија

settings-java-desc = Који JVM покреће игру и колико меморије добија.

settings-java-runtime = Јава окружење за покретање

settings-java-auto = Аутоматско откривање (препоручено)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = Прилагођено — { $path}

settings-java-probing = Испитивање корена система…

settings-java-none = Није откривен ниједан програм за покретање.

settings-java-rescan = Поново скенирајте JRE-ове

settings-java-browse = Прегледај / Додај прилагођени Java…

settings-java-checking = Провера…

settings-java-apply = Примени

settings-java-active = Активно време извршавања:

settings-java-auto-lower = аутоматско откривање

settings-java-not-applied = (избор још није примењен)

settings-java-added = Додато Java { $major } ({ $version})

settings-java-applied = Примењено. Покретања ће користити овај рачунарски програмски енвиронмент.

settings-java-reverted = Враћено на аутоматско откривање.

settings-java-active-badge = активан

settings-memory-title = Додељивање меморије

settings-memory-hint = 0 = подразумевани ланчер. Препоручено: 2048–4096.

settings-save-java = Сачувај подешавања Јаве

settings-gc-preset = Пресет за прикупљање смећа

settings-gc-default = Подразумјевано (подразумјевано за JVM)

settings-gc-auto = Ауто (паметно)

settings-gc-zgc = Генерацијски ZGC

settings-gc-shenandoah = Шенандоа ГЦ

settings-gc-aikar = Аикаров Г1ГЦ

settings-gc-custom = По мери

settings-gc-extra = Додатни JVM аргументи

settings-gc-preview = Преглед JVM флага уживо

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Јава 21-23

settings-gc-badge-8to25 = Јава 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = Изаберите Јава извршну датотеку

filter-java = Џава

settings-horizon-title = Хоризон мотор

settings-horizon-desc = Урођени Rust мотор. Инстанце креиране Horizon учитавачем покрећу ванила светове без JVM; ланчер пре сваког покретања преузима и проверава Мојангове асете у заједничко складиште. Бинарна датотека никада се не спакује — упутите ланчер на вашу сопствену изградњу.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Хоризон бинарни

settings-horizon-placeholder = C:\Horizon\horizon.exe (празно = није конфигурисано)

settings-horizon-browse = Прегледајте…

settings-horizon-save = Сачувај

settings-horizon-configured = Конфигурисано

settings-horizon-not-configured = Није конфигурисано

settings-horizon-missing = (датотека није пронађена)

settings-horizon-saved = Сачувано. Инстанце Horizon-а ће се покретати овим бинарним фајлом.

settings-horizon-cleared = Одобрено. Инстанце Horizon-а не могу да се покрену док није постављена бинарна датотека.

settings-horizon-contract = Уговор о лансирању:

settings-horizon-contract-note = Излазни токови Horizon-а се упућују у конзолну фиоку; заустављање мотора користи исту команду kill у процесу као и код Java инстанци.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Откриј инсталирано

settings-horizon-detected = Откривене верзије

settings-horizon-none-detected = Није пронађен локални билд.

settings-horizon-use = Користи

settings-horizon-releases = Доступна издања

settings-horizon-latest = Најновија стаја

settings-horizon-install = Инсталирај издање

settings-horizon-installed = Инсталирао сам { $tag }. Сада је то активна Horizon бинарна датотека.

settings-horizon-no-platform = Не постоји објављена компајлирана верзија за ову платформу.

dev-mode-unlocked = Развојачки режим откључан.

settings-dev-title = Развојач

settings-dev-desc = Напредне дијагностичке и алати за отклањање грешака за програмере ланчера и модова. Промене овде утичу на сваки покретање JVM-а.

settings-dev-hint = TwilightMC верзија

settings-dev-mode = Развојачки режим

settings-dev-mode-desc = Приказује алате за програмере и омогућава пречицу за инспектор WebView-а (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Отвори WebView DevTools

settings-dev-debugging = Модирање и отклањање грешака

settings-dev-jdwp = JDWP дебагер (покретања JVM)

settings-dev-jdwp-port = ЈДВП порт

settings-dev-mixin = Миксин дебаг извоз + детаљно логовање

settings-dev-filesystem = Дијагностика фајл система и CAS

settings-dev-symlinks = Непривилеговани симлинктови

settings-dev-symlinks-na = Није применљиво на овој платформи

settings-dev-cas-root = CAS броб рут

settings-dev-link-strategy = Стратегија линкова

settings-dev-refresh = Освежи дијагностику

settings-dev-storage = Складиштење и припрема

settings-dev-inspect-config = Проверите twilight_config.json

settings-dev-config-title = Конфигурација ланчера у сировој форми

settings-dev-close = Затвори

dev-actions-title = Радње програмера

dev-copy-command = Копирајте команду за покретање у сировој форми

dev-copy-id = Копирајте ИД инстанце / Слаг

dev-copy-path = Копирајте пут до складишта

dev-copied-command = Копирана је команда за лансирање у сировој форми.

dev-copied-id = ИД инстанце копиран.

dev-copied-path = Пут до складишта копиран.

settings-choose-horizon = Изаберите бинарну датотеку Horizon енджина

filter-executable = Извршни

settings-folders-title = Фолдери

settings-folders-desc = Где се налазе инстанце, библиотеке, модови и преузимања. Празни уноси чувају подразумевано у папци са подацима апликације.

cas-title = Глобалне CAS и нулто-копиране везе

cas-desc = Заједничко складиште адресирано по садржају (uv-стил) дедупликује mod jar-ове преко инстанци, док launch наставља да ради — модови се повезују са CAS-а уместо да се дуплирају.

cas-enable = Користите CAS хард-линкове/симболичне везе/џункције

cas-stats-blobs = CAS блобови: { $count}

cas-stats-size = CAS број: { $size}

cas-refresh = Освежи

cas-optimize = Оптимизујте и уклоните дупликате инстанци

cas-done-deduplicate = Оптимизоване датотеке { $files } — повраћено { $size}.

cas-gc = Очистите неискоришћен кеш (GC)

cas-done-gc = Уклоњени неискоришћени CAS блобови { $count } ({ $size } враћен).

settings-app-data = Фолдер са подацима апликације

settings-open-app-data = Отворите фасциклу са подацима апликације у прегледачу фајлова.

settings-folder-default = (подразумјевано)

settings-folder-custom = (по мери)

settings-folder-reset-title = Повратак у поддиректоријум подразумеваних података апликације

settings-folder-pick = Изаберите директоријум

settings-folder-open = Отвори ову фасциклу у Проуживачу фајлова

settings-staging = Постављање: { $path }

settings-purge = Чишћење стејџирања

settings-purge-title = Чисти подручје за прикупљање

settings-purge-running = Није доступно док траје утакмица

settings-folder-instances = Инстанце

settings-folder-instances-hint = Библиотека инстанци; прихвата постојећу продавницу Prism или FreesmLauncher када је доступна

settings-folder-shared = Заједничке библиотеке и ресурси

settings-folder-shared-hint = Покретања библиотеке артефаката црпе из

settings-folder-versions = Верзије

settings-folder-versions-hint = Метаподаци верзије и џар датотеке

settings-folder-mods = Модови

settings-folder-mods-hint = Централна фолдера за модификације / кеш

settings-folder-icons = Иконе

settings-folder-icons-hint = Прилагођене иконе инстанци

settings-folder-java = Јава окружења за извршавање

settings-folder-java-hint = Аутоматски преузета Јава

settings-folder-skins = Коже

settings-folder-skins-hint = Локалне коже и продавница бесплатних плашта

settings-folder-downloads = Преузимања

settings-folder-downloads-hint = Преузимања и привремено постављање

settings-folder-servers = Сервери

settings-folder-servers-hint = Администратор сервера root (једна фасцикла по серверу)

settings-api-title = Услуге

settings-api-desc = Опционални кључеви за API-је трећих страна. Лаунчер ради у потпуности без њих — сваки подразумевани ток је без кључева.

settings-cf-key = Курсефорџ АПИ кључ

settings-cf-configured = (конфигурисано)

settings-cf-not-set = (није подешено)

settings-cf-desc = Опционално: преузмите свој кључ са CurseForge за Studios или га набавите преко Freesm Launcher-а ако више волите. Користи се у уграђеном CurseForge прегледачу модова и за аутоматско преузимање модова из увезених CurseForge пакета; сачуван локално и никада није укључен у пакет.

settings-cf-enabled = Омогућите интеграцију CurseForge

settings-cf-enabled-hint = Искључује све позиве CurseForge API-ја. Увоз без кључева и преузимања Modrinth-а и даље функционишу.

settings-cf-get-key = Добијте свој CurseForge API кључ на console.curseforge.com

settings-cf-placeholder-saved = •••••••••••• (сачувано — налепите нови кључ за замену)

settings-cf-placeholder = Улепите свој CurseForge API кључ

settings-cf-save-title = Сачувајте CurseForge API кључ (празан поље га брише)

settings-cf-saved = Сачувано. Увезени CurseForge пакети ће решити преузимање својих модова.

settings-cf-cleared = Одобрено. Проток нултог кључа (модификације језгра Modrinth + ручни увоз) остаје активан.

settings-a11y-title = Приступачност

settings-a11y-desc = Помоћни профили који прилагођавају предлоге, инсталације и подешавања пре покретања за кориснике читача екрана и титлова.

settings-blind-title = Слепи режим

settings-blind-desc = Читач екрана и аудио навигација. Предлаже Minecraft Access и модове просторног звука на Fabric; снажно се препоручује Fabric уместо Vanilla или Horizon.

settings-blind-aria = Слепи режим (читач екрана и аудио навигација): сугерише Minecraft Access на Fabric и препоручује Fabric уместо Vanilla или Horizon

settings-blind-toggle = Пребаци слепи режим

settings-deaf-title = Начин за глуве

settings-deaf-desc = Затворени титлови и визуелни звучни сигнали. Присилно укључује showSubtitles:true у options.txt пре сваког покретања и предлаже визуелно-звучне модификације тканине.

settings-deaf-aria = Начин за глуве (затворени титлови и визуелни звучни сигнали): у фајлу options.txt пре покретања подесите showSubtitles на true и предложите визуелне и звучне Fabric модове

settings-deaf-toggle = Пребаци режим за глуве

settings-a11y-status = Слепи режим је { $blind }. Глуви режим је { $deaf}.

settings-about-title = О нама и новости

settings-about-desc = Информације о изградњи и линкови ка пројектима.

settings-about-version = TwilightMC { $version}

settings-about-channel = Бета

settings-github = GitHub репозиторијум

settings-releases = Издања (стабилне изградње)

settings-report = Пријави проблем

settings-kofi = Подршка на Ко-фи

settings-about-footer = Ланчер за Minecraft отвореног кода. Данас подржава Vanilla, Fabric и Quilt; у наредним миљама стижу још лодера.

## Edit instance

edit-sections-aria = Инстанца секције

edit-back = Повратак на почетну страницу

edit-components = Компоненте верзије

edit-mods = Модови

edit-screenshots = Скриншотови

edit-logs = Лог фајлови

edit-settings = Подешавања

edit-components-title = Компоненте верзије

edit-components-desc = Скуп верзија са којим се ова инстанца покреће.

edit-components-mc = Мајнкрафт { $version}

edit-components-loader = Учитавач: { $loader}

edit-components-last = Последњи пут играно: { $date}

edit-components-never = никада

edit-components-future = Прелазак између верзија компоненти (напредовање/понижавање са прогресијом) биће уведен у каснијој прекретници.

edit-mods-desc = Сваки .jar у фолдеру модова ове инстанце; укључивање/искључивање га преименује на лицу места.

edit-mods-installed = Инсталирано ({ $count})

edit-filter-mods = Филтрирајте инсталиране модове…

edit-get-more-mods-title = Прегледајте и инсталирајте модове директно са Modrinth

edit-get-more-mods = Добијте више модова

edit-enable = Омогући

edit-disable = Онемогући

edit-delete-mod = Избриши { $name}

edit-mods-loading = Учитавање модова…

edit-mods-empty = Није инсталиран ниједан мод — користите "Додај мод" да изаберете .jar датотеке или "Набави још модова".

edit-add-mod = Додај Мод

edit-open-mods = Отвори фасциклу модова

edit-open-mods-title = Отвара фасциклу модова инстанце

edit-worlds = Светови

edit-worlds-title = Светови

edit-worlds-desc = Светови за једног играча у Minecraft-у/савеси.   Сигурносне копије су zip архиве у фасцикли instance backups.

worlds-installed = Светови ({ $count})

worlds-launch = Пуни

worlds-launch-title = Покреће игру директно у { $name}

worlds-backup = Сигурна копија

worlds-backup-title = Зип-ова у фасциклу резервних копија { $name}

worlds-backup-done = Поднето { $name } → { $path }

worlds-loading = Учитавање светова…

worlds-empty = Још нема светова — створите један у игри и он ће се појавити овде.

worlds-backups = Резервне копије ({ $count})

worlds-backups-empty = Још нема резервних копија — користите Backup да бисте закомпримовали свет у zip фајл.

worlds-open-backups = Отвори фасциклу резервних копија

worlds-open-backups-title = Отвара фолдер резервних копија инстанце

worlds-restore-title = Враћа свет унутар { $name } назад у фолдер сачуваја.

worlds-restore-confirm-title = Обновити ову резервну копију?

worlds-restore-confirm = Обновење света унутар { $name } замењује тренутну фасциклу са светом истог имена. Игра не сме да се покреће.

worlds-restore-done = Обновио свет из { $name}.

edit-resourcepacks = Пакети ресурса

edit-resourcepacks-title = Пакети ресурса

edit-resourcepacks-desc = Архивирајте пакете у мапe Minecraft/resourcepacks, најновији први.

edit-shaderpacks = Пакети шејдера

edit-shaderpacks-title = Пакети шејдера

edit-shaderpacks-desc = Шадер архиве у директоријуму minecraft/shaderpacks, најновије прво.

packs-installed = Инсталирано ({ $count})

packs-loading = Учитавање пакета…

packs-empty = Још нема пакета — преузмите један са Modrinth-а или увезите .zip.

packs-browse-packs = Прегледајте пакете ресурса на Modrinth

packs-browse-shaders = Прегледајте пакете шејдера на Modrinth

packs-browse-title = Претрага Modrinth-а за пакете компатибилне са овом конфигурацијом

packs-add = Увоз .zip…

packs-add-title = Изаберите архиве пакета за увоз

packs-open-packs = Отвори фасциклу са ресурс пакетима

packs-open-packs-title = Отвара фолдер resourcepacks

packs-open-shaders = Отвори фасциклу Shader Packs

packs-open-shaders-title = Отвара фолдер са шејдер пакетима

packs-download = Преузми

packs-download-title = Преузима одабрани пакет у фасциклу пакета

packs-downloaded = Преузето { $name}.

packs-delete-confirm-title = Избриши овај пакет?

packs-delete-confirm = Уклања { $name } из фасцикле пакета заувек.

packs-fonts-confirm-title = Паковање ресурса садржи фонтове

packs-fonts-confirm =
    { $name } contains { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.

packs-fonts-confirm-action = Увези ипак

packs-fonts-cancelled = Увоз отказан: { $name } садржи фонтове и није копиран.

screenshots-copy-image = Копирај слику

screenshots-copy-path = Копирај пут

screenshots-copied-image = Слика копирана у међуспремник.

screenshots-copied-path = Стаза копирана у међуспремник.

screenshots-open-folder = Отвори фасциклу

screenshots-copy-image-error = Скриншот још није учитан.

screenshots-preview-unavailable = Преглед недоступан

logs-copy-log = Копирај лог

logs-copied-log = Лог копиран у међуспремник.

logs-empty-content = (празна датотека за евиденцију)

logs-select-hint = Изаберите извештај о логу или крашу да бисте видели његов садржај.

screenshots-delete-confirm-title = Избриши овај снимак екрана?

screenshots-delete-confirm = Уклања { $name } из фасцикле са снимцима екрана заувек.

screenshots-deleted = Скриншот избрисан.

edit-screenshots-title = Скриншотови

edit-screenshots-desc = Сваки PNG у Minecraft/скриншотовима, најновији први.

edit-screenshots-loading = Учитавање снимака екрана…

edit-screenshots-empty = Још нема снимка екрана — притисните F2 у игри да бисте направили снимак.

edit-open-screenshots = Отвори фасциклу са снимцима екрана

edit-open-screenshots-title = Отвара фолдер са снимцима екрана

edit-logs-title = Лог фајлови

edit-logs-desc = Лог фајлови у директоријуму minecraft/logs, најновији први. Испис у реалном времену игре приказује се у фиоци конзоле.

edit-logs-loading = Учитавање логова…

edit-logs-empty = Још нема лог фајлова — логови се појављују након првог покретања.

edit-open-log-title = Отвара овај лог фајл

edit-open-console = Отвори конзолу

edit-open-logs = Отвори фасциклу за логове

edit-open-logs-title = Отвара фасциклу за логове

edit-open-crash-reports = Извештаји о саобраћајним незгодама

edit-open-crash-reports-title = Отвара фасциклу извештаја о кваровима

edit-settings-title = Подешавања инстанце

edit-settings-desc = Дискова структура ове инстанце.

edit-name = Име инстанце

edit-name-desc = Приказано име се појављује у мрежи и контекстном панелу; ИД фасцикле остаје непромењен.

edit-game-folder = Фолдер игре: { $path}

edit-mods-folder = Модс фасцикла: { $path}

edit-icon-title = Икона инстанце

edit-icon-desc = Изаберите икону покретача из пакета, Твемоји или прилагођену слику.

edit-change-icon = Промени икону…

edit-export-title = Извоз

edit-export-desc = .zip архива чува сваку датотеку непромењену. .twpack је 7z пакет модова, конфигурација, ресурс и шејдер пакета — логови, извештаји о падању и native датотеке се прескачу.

edit-export-zip = Извези .zip

edit-export-twpack = Извези .twpack

edit-cleanroom-title = Упозорење (напредни корисници)

edit-cleanroom-body = CleanroomMC ради на Јави 1.12.2 на модерној платформи (21+). НЕ користите га осим ако не разумете како функционише — склони су падовима и само ограничен скуп Forge модова га подржава.

edit-future = Преименовање, пребацивање учитавача и прекорачења Java-е по инстанци биће доступни у каснијем миљанику; користите панел контекста за групе и копије.

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.

edit-assist-install = Инсталирајте препоручене модове за приступачност

edit-assist-installing = Инсталирање…

edit-assist-installed = Инсталирани су модови за приступачност.

## New instance wizard

wizard-type-releases = Издања

wizard-type-snapshots = Снимци

wizard-type-betas = Бета

wizard-type-alphas = Алфа

wizard-type-experiments = Експерименти

wizard-loader-none = Ниједан

wizard-choose-icon = Изаберите икону инстанце

wizard-change = Промена

wizard-icon = Икона

wizard-instance-name-version = Име инстанце ({ $version})

wizard-instance-name = Име инстанце

wizard-group = Група

wizard-no-group = Ниједна група

wizard-loading-versions = Учитавање листе верзија…

wizard-retry = Поново покушај

wizard-type-release = Издање

wizard-type-snapshot = Тренутни снимак

wizard-type-beta = Бета

wizard-type-alpha = Алфа

wizard-type-experiment = Експеримент

wizard-version = Верзија

wizard-released = Објављено

wizard-type = Тип

wizard-latest = најновији

wizard-no-versions = Ниједна верзија не одговара овом филтеру.

wizard-search = Претрага верзија…

wizard-shown = { $count } приказано

wizard-types = Типови

wizard-mod-loader = Мод лоадер

wizard-unsupported = Овај лоадер модова још није подржан.

wizard-no-loader = Није изабран ниједан модуларни утоваривач.

wizard-horizon-note = Урођени Rust мотор: покреће ванила светове без Јаве, користећи проверену продавницу асета. Подесите путању до бинарне датотеке Horizon у Подешавања > Horizon Engine пре првог покретања.

wizard-cleanroom-title = Упозорење (напредни корисници)

wizard-cleanroom-body = CleanroomMC ради на Јави 1.12.2 на модерној платформи (21+). НЕ користите га осим ако не разумете како функционише — склони су падовима и само ограничен скуп Forge модова га подржава.

wizard-cleanroom-version = Чиста соба покреће само Minecraft 1.12.2 — изаберите ту верзију да бисте наставили.

wizard-legacy-warning = Legacy Fabric targets Minecraft { $version } and older; newer versions should use regular Fabric.

wizard-legacy-recommended = Minecraft { $version } претходи савременом Fabric-у — Legacy Fabric је препоручени утоваривач за њега.

wizard-blind-notice = Обавештење о режиму за слепе: уграђени Наратор у Vanilla Minecraft-у нема навигацију кроз 3D свет нити преглед блокова. Снажно препоручујемо да изаберете Fabric или Quilt са Minecraft Access-ом.

wizard-a11y-mods = Модификације приступачности

wizard-a11y-installed = Инсталирано одмах након креирања инстанце.

wizard-a11y-qfapi = Зависности се решавају преко QFAPI.

wizard-loader-version = Верзија утоваривача

wizard-loading-builds = Учитавање изградњи…

wizard-build-placeholder = верзија (празно = најновија стабилна)

wizard-build-unavailable = Листа за изградњу није доступна — унесите верзију.

wizard-latest-stable = Најновија стаја

wizard-unstable = (нестабилан)

wizard-help = Помоћ

wizard-help-title = Отвара README пројекта

wizard-selected = Изабрани Мајнкрафт { $version}

wizard-pick = Изаберите верзију да бисте наставили

wizard-create-title = Креирајте инстанцу

wizard-creating = Креирање…

wizard-warning-icon = Инстанца је креирана, али икона није могла да се примени: { $error}

wizard-warning-group = Инстанца креирана, али група није могла да се подеси: { $error}

wizard-warning-group-append = Група не може да се подеси: { $error}

wizard-warning-mod = Инстанца је креирана, али { $mod } није могла да се инсталира: { $error}

wizard-warning-mod-append = { $mod } није могла да се инсталира: { $error}

wizard-platforms-aria = Извори инстанце

wizard-custom = По мери

wizard-import = Увоз

wizard-import-title = Увезите архиву инстанци

wizard-import-filter = Архиве инстанци

wizard-import-note = Инспектирајте Prism/MultiMC или CurseForge .zip, или .mrpack / .twpack, затим изаберите име инстанце и групу.

wizard-import-url = Путњака архиве или URL

wizard-import-inspect = Провери

wizard-import-inspecting = Инспекцијски преглед…

wizard-import-browse = Прегледајте…

wizard-import-source-required = Прво изаберите архиву или налепите УРЛ.

wizard-import-preview-hint = Прегледајте архиву да бисте видели њен формат, верзију Minecraft-а и утоварач модова.

wizard-import-format-prism = Призма / МултиМЦ

wizard-import-format-curseforge = КурсФорџ

wizard-import-format-modrinth = Модринт

wizard-import-format-twpack = Смркни пакет

wizard-import-loader-none = Ванила

wizard-import-loader-fabric = Тканина

wizard-import-loader-quilt = Ћебе

wizard-import-loader-forge = Кованица

wizard-import-loader-neoforge = НеоФорџ

wizard-import-loader-legacyfabric = Наслеђени тканина

wizard-import-loader-cleanroom = Чиста соба

wizard-import-loader-horizon = Хоризонт

wizard-import-entries = { $count } фајлови

wizard-import-overrides = { $count } прекорачује

wizard-import-missing-title = Модови који захтевају ручно преузимање

wizard-import-missing-hint = Није конфигурисан CurseForge API кључ или аутор блокира преузимања трећих страна. Отворите сваки пројекат у прегледачу и ставите .jar датотеке у фолдер mods инстанце.

wizard-import-open-mod = Отвори пројекат { $id}

wizard-import-required = потребно

wizard-import-success = Увезено "{ $name}".

wizard-import-missing-status = { $count } модуси и даље захтевају ручно преузимање.

wizard-import-finish = Завршна обрада

wizard-import-install = Увоз инстанце

wizard-import-installing = Увоз…

wizard-coming-soon = Ускоро

wizard-soon = Ускоро

wizard-refresh = Освежи

wizard-refresh-versions-title = Освежи листу верзија Minecraft-а

wizard-refresh-loaders-title = Обновите изградње утоварача модула

wizard-loader-none-label = Ниједан

wizard-loader-neoforge = НеоФорџ

wizard-loader-horizon = Хоризонт (Руст)

wizard-unsupported-short = неподржано

assist-minecraft-access-hint = Језгро: читач екрана и 3Д просторна навигација

assist-sound-physics-hint = Опционо: просторна акустика и усмерени одјеци

assist-echosight-hint = Радар за усмеравање звука и приоритетни титлови

assist-subtitles-hint = Унутар света: оријентациони ознакачи за титлове

assist-visible-sound-hint = Истакнута звучна упозорења блокова/ентитета у свету

assist-soundsight-hint = Визуелни прстен претње и унапређени титлови

## Modrinth browser

modrinth-title = Прегледајте и преузмите модове

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }

modrinth-categories = Категорије

modrinth-sort = Сортирај

modrinth-sort-relevance = Релевантност

modrinth-sort-downloads = Најчешће преузимани

modrinth-sort-updated = Недавно ажурирано

modrinth-sort-newest = Најновији

modrinth-search = Претрага модова за Modrinth…

browser-search-modrinth-mod = Претрага Модринтх модова…

browser-search-modrinth-resourcepack = Претрага Модринтх пакета ресурса…

browser-search-modrinth-shader = Претрага Модринтх шејдера…

browser-search-curseforge-mod = Претрага CurseForge модова…

browser-search-curseforge-resourcepack = Претрагајте CurseForge пакете ресурса…

browser-search-curseforge-shader = Претрага CurseForge шејдера…

modrinth-searching = Претрага Модринтх…

modrinth-type-to-search = Унесите текст за претрагу.

modrinth-no-results = Нема модова за MC { $version }{ $loader } одговара "{ $query}".

modrinth-installed = инсталиран

modrinth-queued = у реду

modrinth-by = од { $author } · { $downloads } преузимања

modrinth-by-author = од { $author }

modrinth-download-count = { $downloads } преузимања

modrinth-unknown-author = непознато

modrinth-select = Изаберите мод да бисте га прегледали.

modrinth-version = Верзија

modrinth-loading-versions = Учитавање верзија…

modrinth-latest = Најновије ({ $version})

modrinth-latest-compatible = Најновија компатибилна

modrinth-no-mods = Није изабран ниједан мод

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } одабрано

modrinth-clear = Јасно

modrinth-review = Прегледајте и потврдите…

modrinth-review-title = Инсталира сваки мод из реда чекања и све његове потребне зависности за потврду

modrinth-filters = Филтери

modrinth-selected-version = Изабрана верзија

modrinth-select-for-download = Изаберите за преузимање

modrinth-remove-from-queue = Уклонити из реда

curseforge-key-required = Претрага CurseForge захтева ваш лични API кључ.

curseforge-key-hint = Додајте га у Подешавања → API кључеви или ручно инсталирајте модове: преузмите .jar фајл у свом прегледачу, а затим га додајте у картици Модови.

curseforge-install = Инсталирај

curseforge-installed = Инсталирано { $name}.

curseforge-imported = Увезао сам { $name } у фолдер модова.

curseforge-blocked = Заблокирано преузимање

curseforge-fallback-title = Потребно је ручно преузимање

curseforge-fallback-desc = { $name } је блокиран за директну дистрибуцију, па ланчер не може да га преузме. Отворите га у прегледачу да бисте га преузели, а затим увезите преузети .jar фајл.

curseforge-open-browser = Отвори у прегледачу

curseforge-import-jar = Увоз преузетог .jar…

modrinth-category-optimization = Оптимизација

modrinth-category-utility = Јавно комунално предузеће

modrinth-category-library = Библиотека

modrinth-category-worldgen = Генерација света

modrinth-category-accessibility = Приступачност

modrinth-category-technology = Технологија

modrinth-category-adventure = Авантура

modrinth-category-decoration = Декорација

modrinth-category-mobs = Мобови

modrinth-category-equipment = Опрема

modrinth-category-food = Храна

modrinth-category-storage = Складиштење

modrinth-category-transportation = Транспорт

modrinth-category-game-mechanics = Гејм механика

## Mod download review

review-title = Потврдите преузимање

review-desc = Ускоро ћете преузети следеће модове — преузети ће се само редови са ознаком.

review-resolving = Решавање модова и њихових зависности…

review-mod = Мод

review-version = Верзија

review-file = Датотека

review-source = Извор

review-size = Величина

review-required-by = захтевано од стране { $mods}

review-already-installed = већ инсталирано

review-selection = ваш избор

review-advisory = Прескочено: { $note }

review-empty = Ред је празан.

review-downloading =
    Downloading { $count } { $count ->
        [one] file
       *[other] files
    }…

review-will-download = { $selected } редова из { $total } ће бити преузето

review-back = Назад

review-confirm = Потврди и преузми

review-confirm-button = Преузимање…

review-confirm-title = Преузима све проверене фајлове (верификоване SHA-1) у фолдер модова ове инстанце.

review-downloaded =
    Downloaded { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = Преузимање је неуспело: { $error}

## Pack install modals

install-title = Инсталирај модпак

install-reading = Паковање за читање "… "

install-instance-name = Име инстанце

install-busy = Инсталирање "… "

install-confirm = Инсталирај модпак

install-title-attr = Координише преузимања и замену постојећих вредности пакета у нову инстанцу.

install-files = { $count } фајлови

install-downloaded-title = { $downloads } преузето, { $overrides } прекосило извлачење

install-vanilla = Ванила

install-latest-stable = (најновија стабилна)

twpack-title = Увези .twpack

twpack-reading = Пакети за читање "… "

twpack-desc = Паковање испоручује модове, конфигурације, ресурс-пакете и шејдер-пакете — никада логове, извештаје о падању или нативне датотеке. Сваки пут до архиве се проверава пре извлачења.

twpack-import-busy = Увоз…

twpack-import = Увези .twpack

twpack-import-title = Важи сваки пут до архиве, а затим извлачи у нову инстанцу.

twpack-entries = { $count } уносе

## Icon picker

icons-title = Икона инстанце

icons-close = Затвори

icons-close-aria = Затвори изабрач икона

icons-sources-aria = Извори икона

icons-tab-prism = Призма / Фрисем

icons-tab-legacy = Класик (Freesm 32×32)

icons-tab-twemoji = Твемоджи

icons-tab-custom = Прилагођена слика…

icons-choose-aria = Изаберите икону инстанце

icons-custom-desc = Изаберите PNG, JPG, SVG, WEBP или ICO са диска. Датотека се копира у директоријум инстанце, тако да инстанца остаје самостална.

icons-copying = Копирање…

icons-choose-file = Одаберите фајл…

## Accent picker

accent-builtin = уграђени

accent-preset-title = { $name } акценат

accent-preset-aria = { $name } акцентна боја

accent-custom = Прилагођена акцентна боја

accent-hex = Акцентни хексадецимални број

accent-invalid = неважећи хексадецимални

accent-live = преглед уживо

## 3D skin viewer

skin-3d-unavailable = 3D преглед није доступан

skin-outer-toggle = Пребаци спољашњи слој капе/јакне

skin-outer = Спољашњи слој: { $state }

## Servers

servers-title = Сервери и П2П

servers-new = Нови сервер

servers-scanning = Скенирање сервера…

servers-empty-title = Још нема локалних сервера

servers-empty-body = Креирајте једног помоћу чаробњака — Ванила, Папир, Пурпур, Тканина или изворни ПумпкинМЦ.

server-state-running = Трчање

server-state-starting = Почетак

server-state-stopping = Заустављање

server-state-stopped = Заустављен

server-connect = Минекубе Конект

server-tunnel-active = Тунел активан

server-waiting-endpoint = Чекање на крајњу тачку…

server-offline = Офлајн

server-copy-share = Копирај дели линк

server-start-tunnel = Почните да активирате тунел

server-reinstall-connect = (Поново) инсталирајте додатак Connect

server-offline-notice = Обавештење о офлајн серверу: са online-mode=false, свако може да се повеже користећи било које корисничко име или лажирајући UUID-ове администратора.

server-install-authme = Инсталирајте AuthMeReloaded (препоручује се за офлајн сервере)

server-graceful-stop = Грациозно заустављање

server-start = Почни

server-restart = Поново покрени

server-open-folder = Отвори фасциклу

server-edit-properties = Уреди својства

server-delete = Избриши

server-no-output = Још нема излаза — покрените сервер.

server-console-running = команда конзоле…

server-console-stopped = Прво покрените сервер

server-props-aria = Уређивање својстава сервера

server-props-title = server.properties — { $id }

server-props-saved = Својства сачувана — поново покрените сервер да бисте их применили.

server-action-failed = Акција сервера је неуспела

server-save-failed = Сачување није успело

server-authme-installed = AuthMeReloaded је инсталиран у plugins/.

server-connect-installed = Плугин Minekube Connect је инсталиран у директоријум plugins/.

server-share-copied = Адреса за дељење копирана — пошаљите је својим пријатељима!

server-share-copy-failed = Копирање је неуспело — ручно изаберите адресу.

server-delete-title = Избриши сервер?

server-delete-message = Ово уклања директоријум сервера и све датотеке у њему.

server-created = Сервер { $name } креиран.

server-orphaned-badge = Сироче (У току)

server-kill-orphaned = Убијте сирочад процес

server-connect-status-disabled = Онеспособљен

server-connect-instructions = Пријатељи се придружују преко интернета користећи дељену адресу док сервер ради — без прослеђивања порта. Адреса изгледа овако: yourname.connect.minekube.net.

server-connect-enable = Омогући повезивање

server-connect-disable = Онемогући повезивање

server-connect-install = Инсталирај додатак

server-connect-remove = Уклони повезивање

server-connect-enabled-toast = Minekube Connect омогућен — додатак се инсталира при следећем покретању сервера.

server-connect-disabled-toast = Minekube Connect онемогућен.

server-connect-removed = Плугин Minekube Connect је уклоњен.
# server control panel

servers-manage = Управљај

server-tab-console = Конзола

server-tab-files = Датотеке

server-tab-properties = Својства

server-tab-startup = Стартап

server-tab-backups = Резервне копије

server-tab-network = Мрежа

server-metric-cpu = централна процесорска јединица

server-metric-memory = Сећање

server-metric-disk = Диск

server-metric-uptime = Радно време

server-metric-state = Држава

server-metric-disk-hint = Укупна величина серверске фасцикле.

server-address-label = Адреса сервера

server-address-copied = Адреса сервера копирана.

server-copy-address = Копирајте адресу сервера

server-props-native-hint = Урођени сервери чувају свој порт у датотеци Pumpkin.toml — овде се примењује само сервер-порт.

server-startup-preview = Команда за покретање

server-startup-memory-min = Минимална меморија (МиБ)

server-startup-memory-max = Максимална меморија (МиБ)

server-startup-port = Лука

server-startup-jvm-flags = Прилагођене JVM опције

server-startup-jvm-hint = Одвојено размаком; убачено испред ознака за меморију.

server-startup-java = Јава окружење за покретање

server-startup-java-hint = Blank бира најбоље аутоматски детектовано време извршавања за верзију сервера.

server-startup-eula = Аутоматски прихватити ЕУЛА

server-startup-eula-hint = При покретању пише eula=true; опција off одлаже прихватање док не уредите eula.txt.

server-startup-running-block = Зауставите сервер пре него што уредите његово покретање.

server-startup-saved = Старт-ап сачуван — примењује се при следећем покретању.

server-files-name = Име

server-files-size = Величина

server-files-modified = Модификовано

server-files-new-folder = Нова фасцикла

server-files-folder-name = Име фасцикле

server-files-folder-created = Фолдер је креиран.

server-files-upload = Отпреми фајлове

server-files-uploaded = { $count } фајлови су отпремљени.

server-files-archive = Изабрани архив

server-files-archived = Архивирано на { $name}

server-files-delete-selected = Избриши одабрано

server-files-delete-confirm = Избришите { $count } изабране ставке?

server-files-deleted = { $count } ставка(е) избрисане.

server-files-not-editable = Само текстуалне конфигурације могу се овде уређивати — за друге фајлове користите Отвори фасциклу.

server-files-empty = Овај фасцикл је празан.

server-files-editor-title = Уређивач текста

server-files-unsaved = Несачуване измене

server-files-discard = Баци

server-files-saved = Датотека сачувана.

server-backups-desc = Сигурносне копије компримују фајлове и конфигурације идентитета у фасциклу за резервне копије сервера.

server-backups-create = Креирај резервну копију

server-backups-created = Креирано

server-backups-created-toast = Резервна копија креирана.

server-backups-empty = Још нема резервних копија.

server-backups-restore = Обновити резервну копију?

server-backups-restore-confirm = Обновити { $name } преко постојећих серверских датотека?

server-backups-restored = Резервна копија је враћена — поново покрените сервер да би се промене примениле.

server-backups-delete-confirm = Избриши { $name}?

server-network-connect-desc = Minekube Connect додељује овом серверу јавну адресу за дељење. Омогућите је у чаробњаку за креирање.

## New server wizard

newserver-title = Нови сервер

newserver-aria = Нови сервер

newserver-step1 = Изаберите софтвер за сервер.

newserver-checking = Провера доступних верзија…

newserver-cpu = Циљни CPU хоста: { $target } — нативна изградња се поклапа са њим ({ $label}).

newserver-step2 = Изаберите верзију за { $software}.

newserver-fetching = Преузимање верзија…

newserver-step3 = Име, порт и меморија.

newserver-name = Име сервера

newserver-name-placeholder = Мој сервер

newserver-port = Лука

newserver-memory = Меморија: { $min }-{ $max } MiB

newserver-max-below-min = Максимална меморија је испод минималне — ознака се прескаче.

newserver-step4 = Ко може да приступи серверу?

newserver-local = Само локално

newserver-local-desc = LAN и localhost — без тунела.

newserver-connect = Омогућите Minekube Connect Tunnel

newserver-connect-desc = Пријатељи се придружују преко интернета без прослеђивања порта (connect.minekube.com).

newserver-offline = Офлајн режим (онлајн-режим=false)

newserver-offline-desc = Дозвољава клијенте са пукотинама / клијенте трећих страна. TwilightMC препоручује AuthMeReloaded за ове сервере.

newserver-offline-warning = Обавештење о офлајн серверу: са online-mode=false, свако може да се повеже користећи било које корисничко име или лажирајући UUID администратора. Након тога можете једним кликом инсталирати AuthMeReloaded са картице сервера.

newserver-create = Креирај сервер

newserver-creating = Креирање…

newserver-next-networking = Следеће: умрежавање

newserver-next = Следеће

newserver-back = Назад

software-paper-note = Сервер Bukkit-а високих перформанси

software-purpur-note = Папер Форк, максимална конфигурабилност

software-vanilla-note = Званични Mojang сервер

software-fabric-note = Лагани мод лоадер

software-pumpkin-note = Вишенишки изворни сервер

software-velocity-note = Модеран прокси (без света)

software-forge-note = Мод лоадер — ауто-инсталатер

software-neoforge-note = Мод лоадер, ауто-инсталатер

software-steel-note = Нативни сервер, аутоматско преузимање

## BareBones gate

barebones-title = Потребан је BareBones шаблон

barebones-aria = Потребан је BareBones шаблон

barebones-message = CleanroomMC захтева BareBones Template (Cleanroom) модове (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) за безбедно покретање верзије 1.12.2.

barebones-install = Инсталирајте основне модове са Modrinth — није потребан кључ

barebones-install-note = Фуга, МиксинБутер, КонфигЕнитим за 1.12.2 (Форџ)

barebones-import = Увоз преузетог .zip…

barebones-import-note = CurseForge zip пакет (manifest.json + overrides/)

barebones-open = Отвори BareBones шаблон на CurseForge

barebones-open-note = Преузмите zip одатле, затим га увезите горе.

barebones-scalar = Scalar Legacy је само на CurseForge: инсталација једним кликом обухвата још три, а GatePass функционише без ње.

barebones-close = Затвори

barebones-launch = Лансирање 1.12.2

barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy је само за CurseForge и прескочен је — капија се задовољава и без њега. Увезите цео BareBones zip ако га такође желите.

barebones-imported =
    Увезено { $name } { $version }: { $count } { $count ->
        [one] прекопирај датотеку
       *[other] прекопирај датотеке
    }.

barebones-skipped =
    { $count } { $count ->
        [one] listed mod file was
       *[other] listed mod files were
    } not downloaded — add a CurseForge API key in Settings > API Keys to fetch them automatically.

barebones-import-filter = КерсФорџ модпак

barebones-import-title = Увезите zip пакет модпака са CurseForge

## Install prompts

install-modpack-title = Инсталирај модпак

install-modpack-drop = Ставите овде .mrpack или .twpack

install-modpack-or-paste = или налепите његову путању / УРЛ у наставку

install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…

install-modpack-installing = Инсталирање "… "

install-modpack-install = Инсталирајте .mrpack

delete-title = Избриши инстанцу

delete-body = Избришите { $name } и све њене игре?

delete-move-trash = Помести у Отпад

delete-move-trash-title = Премешта фасциклу у .twilight-trash поред корена инстанце

delete-permanently = Трајно обриши

delete-permanently-title = Трајно уклања овај директоријум инстанце

prompt-rename-title = Преименујте инстанцу

prompt-rename-message = Изаберите ново име за приказивање за { $name}.

prompt-rename-placeholder = Име инстанце

prompt-rename-confirm = Преименуј

dialog-export-instance = Извоз инстанце

dialog-export-twpack = Извези инстанцу као .twpack

dialog-export-zip = Извези инстанцу као .zip

filter-zip-archive = Зип архива

filter-twilight-pack = Пакет сумрака

filter-images = Слике

filter-mods = Модови

edit-add-mods-title = Додај модове

dev-warning-banner = Неподржано / Девелоперски режим: непотписане девелоперске изградње, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 и --developer-single-player нису подржани и могу да оштете светове или покварите сачуване игре.

dev-copy-command-unredacted = Копирајте нецензурисану команду за покретање (садржи токене)

dev-copied-command-unredacted = Копирана нецензурисана команда за лансирање — чувајте је приватном.

dev-unredacted-warning = Ова команда садржи токене за активну сесију. Копирајте је само за локално отклањање грешака и никада је не делите.

dev-provenance = Порекло

settings-dev-horizon = Заставе развијача Хоризонта

settings-dev-horizon-desc = Ови флаги утичу само на покретања Horizon-а (нативног Rust-а) и убризгавају се само док је омогућен режим програмера.

settings-dev-horizon-offline = Поставите HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (изградња из извора / без потписа)

settings-dev-horizon-single-player = Прођи --developer-single-player

settings-dev-horizon-allow-unsigned = Дозволите непотписане или локално изграђене Horizon бинарне датотеке из извора

settings-dev-rss = Процес ланчера RSS

settings-dev-cas-blobs = CAS блобови

settings-dev-cas-size = CAS величина

settings-dev-last-launch = Последње фазе лансирања

settings-dev-phase-preflight = Прелет

settings-dev-phase-assets = Имовина

settings-dev-phase-natives = Домороци

settings-dev-phase-spawn = Икра

settings-dev-phase-total = Укупно

settings-dev-ms = { $value } мс

settings-dev-no-launch = Покретање још није измерeno.

settings-dev-history = Историја лансирања развојног софтвера

settings-dev-history-desc = Ограничен дневник порекла за покретања извршена у програмерском режиму.

settings-dev-history-clear = Избриши историју

settings-dev-history-clear-confirm = Очистити све записане лансирања програмера?

settings-dev-history-cleared = Историја лансирања програмера је избрисана.

settings-dev-history-empty = Није забележено лансирање ниједног развојног пакета.

settings-dev-history-flags = Застави

settings-dev-config-redacted = Осетљиви кључеви и токени аутоматски се затамњују.

dev-mode-tap-hint = Притисните { $remaining } још пута да бисте откључали режим програмера.

dev-mode-disabled = Режим програмера онемогућен.

dev-mode-active = Развојачки режим

dev-mode-badge = Развојач

settings-dev-master = Омогући режим програмера апликације

settings-dev-master-desc = Главно прекидаче за дијагностику, дебаг ознаке и порекло програмера Horizon. Искључивање истог одмах сакрива све програмерске алате.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = Радни простор v{ $version }

about-host = Домаћин { $os } / { $arch}

about-updates-title = Ажурирања

about-updates-desc = Ажурирања су увек ваш избор: TwilightMC никада не проверава сервер у позадини нити инсталира било шта без вашег клика.

about-updates-deferred = Ручна, канално-свесна дугма "Провери ажурирања" је на пред-бета путу. До тада користите страницу издања да прегледате ознаке и контролне суме.

about-update-channel = Ажурирај канал

about-update-check = Провери ажурирања

about-update-checking = Провера издања на GitHub-у…

about-update-current = Тренутна верзија: { $version }

about-update-latest = Најновије о { $channel }: { $tag }

about-update-newer = Доступно је новије издање.

about-update-current-ok = Ви сте у току са овим каналом.

about-update-open = Отвори страницу за објављивање

about-update-notes = Белешке о издању

about-update-error = Проверка ажурирања није успела: { $error}

about-update-checksums = Проверите checksums.sha256 пре покретања било које преузете изградње.

about-channels-title = Преглед канала

about-channel-stable = Стабилно

about-channel-stable-desc = Пуно подржана издања; исправке грешака се налазе само у најновијој стабилној мањој верзији.

about-channel-star = Звезда (Бета)

about-channel-star-desc = Завршна стабилизација са бета гране; тамо се уносе само исправке грешака и усавршавања.

about-channel-bolide = Болид (Алфа)

about-channel-bolide-desc = Брзо праћене прегледне изградње; формати и ознаке могу се мењати између верзија.

about-channel-snapshot = Тренутни снимак

about-channel-snapshot-desc = Ролинг билд из главне гране, замењује се при сваком пушу; никада није патчован.

about-ecosystem-title = Екосистем и подршка

about-link-issues = Пријавити грешку

about-link-crowdin = Преводи Crowdin

about-link-cas = twilight-cas на crates.io

about-link-discord = Discord заједница

about-support-title = Добровољна подршка

about-support-desc = TwilightMC је бесплатан, без огласа и без телеметрије: козметика се никада не продаје. Доприноси на Ko-fi су добровољни и намењени су за будуће трошкове потписивања кода.

about-security-title = Безбедност и лиценцирање

about-security-desc = Бинарне датотеке су без знака. Проверите преузимања помоћу SHA256 чексумова и репродукујте их из јавних GitHub Actions радних токова пре покретања.

about-license-desc = Вишеслојно лиценцирање: контејнери услуга (укључујући twilight-cas) су под лиценцом Apache-2.0; контејнери покретача и апликације су под лиценцом AGPL-3.0 или новијом.

about-credits-desc = Заслуге: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin и Twitter Twemoji (CC-BY 4.0); захваљујући cheryy_on_top и mimoji на инспирацији за приступачност за слепе и глуве.

about-credits-discord = Сабатанк Дискорд

## Java auto-download

settings-java-autodownload-title = Аутоматско преузимање Јаве

settings-java-autodownload-desc = Преузмите проверени JDK/JRE од званичних добављача у конфигурисану фасциклу Java Runtimes. Објављени контролни збирови се проверавају пре извлачења.

java-download-major = Јава верзија

java-download-action = Преузмите и инсталирајте

java-download-working = Преузимање Јаве { $major }.

java-download-done = Инсталиран Java { $major }:{ $path}

java-download-error = Преузимање није успело: { $error}

## Launcher Home

settings-crash-title = Анонимни извештаји о саобраћајним незгодама

settings-crash-desc = По подразумеваном подешавању искључено. Ништа се не прикупља нити се шаље у позадини. У случају пада отвара се преглед редагованог извештаја и ви одлучујете да ли да га копирате, отворите тикет или пошаљете.

settings-crash-enabled = Омогућите прегледе извештаја о падању

settings-crash-prompt = Питајте пре него што пошаљете извештај о квару.

settings-crash-endpoint = Пријави крајњу тачку

settings-crash-endpoint-hint = Опционални HTTPS крајњи пункт који користи дугме за слање.

settings-crash-saved = Подешавања извештаја о судару сачувана.

crash-title = Извештај о судару (анонимизован)

crash-warning = Прегледајте сваки ред испод. Ништа се не шаље док не кликнете на "Пошаљи".

crash-no-endpoint = Није конфигурисан ниједан крајњи уређај — копирајте извештај или отворите захтев уместо тога.

crash-disable = Немој више да питаш

crash-copy = Копирај извештај

crash-copied = Копирано у међуспремник.

crash-issues = Отвори пратилац проблема

crash-send = Пошаљи извештај

## Developer debug protocol

crash-sending = Послано…

crash-sent = Извештај послат.

crash-error = Послање је неуспело: { $error}

crash-close = Затвори

header-back-home = Повратак на почетну страницу

nav-back-home-title = Повратак на почетну страницу

client-oneclient-attribution = Заједнички модпак Polyfrosta • Преузето преко Modrintha

client-oneclient-attribution-polyfrost = Заједнички модпак Polyfrost-а • Преузето са Polyfrost CDN-а

client-oneclient-mc-version = Верзија Мајнкрафта

client-oneclient-fetching = Преузимање OneClient верзија…

client-oneclient-fetching-detail = Читање потписаног каталога из Модринта

client-oneclient-refresh = Освежи каталог OneClient

client-oneclient-empty = Тренутно није доступна ниједна верзија OneClient-а.

client-oneclient-install = Инсталирајте и покрените

client-oneclient-installing = Инсталирање…

client-oneclient-update = Ажурирање и покретање

client-oneclient-installed = Инсталирано { $name}

client-twilightmc-client-title = TwilightMC пакет модификација за клијент

client-twilightmc-client-desc = Званични пакет за оптимизацију и ХУД Vanilla+

client-twilightmc-client-coming-soon = Ускоро

## Accounts

settings-wallpaper = Обоји за зид

settings-wallpaper-desc = Прикажи позадину иза покретача: изабери једну од укључених сцена или користи своју слику.

settings-wallpaper-none = Нема тапета

settings-wallpaper-custom = Прилагођена слика

settings-wallpaper-choose-image = Изабери слику

settings-wallpaper-remove = Уклоните позадину

settings-wallpaper-dim = Снага преклапања

settings-wallpaper-blur = Замућење

settings-wallpaper-preset-aurora = Аурора

settings-wallpaper-preset-dusk = Смеркање

settings-wallpaper-preset-ocean = Океан

settings-wallpaper-preset-forest = Шума

settings-emoji-pack = Паковање емотикона

settings-emoji-pack-desc = Уметнички радови који се користе за емотиконе у целом ланчеру. За недостајуће глифове се користе Twemoji.

emoji-pack-twemoji = Твемоджи

emoji-pack-hint-twemoji = Твитер уметнички рад · подразумевано

emoji-pack-noto = Ното колор емотикони

emoji-pack-hint-noto = Гугл уметничко дело · равна боја

emoji-pack-fluent-3d = Флуент 3Д

emoji-pack-hint-fluent-3d = Микрософт илустрација · сјајна 3Д

emoji-pack-fluent-color = Флуент Колор

emoji-pack-hint-fluent-color = Микрософт илустрација · равна боја

emoji-pack-fluent-flat = Флуент Флат

emoji-pack-hint-fluent-flat = Микрософт илустрација · минималистички раван

emoji-pack-fluent-high-contrast = Јасан висок контраст

emoji-pack-hint-fluent-high-contrast = Микрософт илустрација · снажан контраст

cas-stats-reflinks = Рефлинкови: { $count }

cas-stats-hardlinks = Хардлинкс: { $count }

cas-stats-junctions = Јункције: { $count}

cas-stats-symlinks = Симлинкс: { $count }

cas-stats-copies = Копије: { $count }

server-tab-overview = Преглед

server-tab-analytics = Аналитика

server-tab-filesystem = Датотечни систем

server-tab-snapshots = Снимци

server-tab-schedules = Распореди

server-tab-resources = Ресурси

server-tab-settings = Подешавања

server-tab-activity = Активност

server-overview-loader = Утоварач

server-overview-software = Софтвер

server-overview-version = Верзија

server-overview-java = Јава окружење за покретање

server-overview-java-auto = Аутоматски детектовано

server-overview-port = Лука

server-overview-disk-of = од { $total }

server-overview-recent = Најновија активност

server-overview-no-activity = Још није забележена никаква активност.

server-analytics-desc = Уживо узорци док сервер ради; историја се чува за ову сесију.

server-analytics-cpu = централна процесорска јединица

server-analytics-memory = Меморија (МиБ)

server-analytics-disk = Диск

server-analytics-uptime = Радно време

server-analytics-samples = { $count } узорци

server-analytics-avg = просечно

server-analytics-peak = врх

server-analytics-session = сесија

server-analytics-empty-title = Још нема узорака

server-analytics-empty = Покрените сервер да прикупи уживо узорке ЦПУ-а, меморије, диска и времена непрекидног рада.

server-snapshots-desc = Лагане временске снимке у `snapshots/` (верзија, величина, временски жиг, белешка, разлика); разликују се од `backups/`.

server-snapshots-create = Креирај снимак

server-snapshots-created-toast = Снимak је креиран.

server-snapshots-empty = Још нема снимка.

server-snapshots-restore = Обновити снимак?

server-snapshots-restore-confirm = Обновити { $name } преко тренутних серверских датотека?

server-snapshots-restored = Снимak је враћен — поново покрените сервер да би се промене примениле.

server-snapshots-delete-confirm = Избриши { $name}?

server-schedules-desc = Понављајући задаци које покретач извршава док сервер ради.

server-schedules-add = Додај распоред

server-schedules-empty = Још нема распореда.

server-schedules-action = Акција

server-schedules-command = Пошаљи конзолну команду

server-schedules-snapshot = Креирајте снимке

server-schedules-restart = Поново покрените сервер

server-schedules-command-label = Команда конзоле

server-schedules-interval = Сваких (секунди)

server-schedules-interval-hint = Минимално 10 секунди.

server-schedules-enabled = Омогућено

server-schedules-run-now = Покрени сада

server-schedules-executed = Распоред извршен.

server-schedules-created = Распоред је додато.

server-schedules-deleted = Распоред уклоњен.

server-schedules-needs-command = Унесите конзолну команду за слање.

server-schedules-never = Никада

server-schedules-on = На

server-schedules-off = Искључено

server-schedules-toggle = Пребаци овај распоред

server-schedules-delete-confirm = Избришите распоред { $action}?

server-schedules-col-action = Акција

server-schedules-col-interval = Интервал

server-schedules-col-last = Последња вожња

server-schedules-col-state = Држава

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Распореди се извршавају само док сервер ради.

server-resources-desc = Визуелна конфигурација сервера и инсталирани додаци/модови.

server-resources-config = Конфигурација сервера

server-resources-port = Лука

server-resources-max-players = Макс играчи

server-resources-motd = Мотд

server-resources-difficulty = Тешкоћа

server-resources-gamemode = Режим игре

server-resources-online-mode = Онлајн режим

server-resources-online-hint = Онлајн режим одбија неаутентификоване клијенте. За искључивање је потребан AuthMeReloaded.

server-resources-saved = Конфигурација сачувана — поново покрените сервер да би се примењивала.

server-resources-content = Плугини и модови

server-resources-content-empty = Још нису инсталиране .jar датотеке.

server-resources-content-hint = Пребаците џар да га омогућите или онемогућите; увезите стварне џарове да додате садржај.

server-resources-import = Увоз .jar

server-resources-imported = { $count } увожено(е) jar(ови).

server-resources-enabled = Омогућено

server-resources-disabled = Онеспособљен

server-resources-folder = Фолдер

server-settings-identity = Идентитет сервера

server-settings-name = Име сервера

server-settings-name-hint = Преименовање премешта фолдер сервера — прво зауставите сервер.

server-settings-rename = Преименуј

server-settings-renamed = Сервер је преименован.

server-settings-maintenance = Одрживање

server-settings-auto-eula = Аутоматски прихватити ЕУЛА

server-settings-auto-eula-hint = На сваком покретању пише eula=true.

server-settings-orphan-none = Нема сирочаних процеса.

server-settings-orphan-clean = Очисти сироче

server-settings-danger = Зона опасности

server-settings-delete-hint = Брише директоријум сервера и све фајлове у њему.

server-activity-desc = Сачувани дневник аудита акција покретача за овај сервер (последњих 200 уноса).

server-activity-empty = Још није забележена никаква активност.

server-activity-col-time = Време

server-activity-col-event = Догађај

server-activity-col-detail = Детаљ

server-activity-refresh = Освежи

server-activity-started = Сервер је покренут

server-activity-stopped = Сервер је заустављен

server-activity-killed = Сервер убијен

server-activity-orphan_cleaned = Сироче је очишћено

server-activity-command = Команда послата

server-activity-snapshot_created = Снимak је креиран

server-activity-snapshot_restored = Снимak је враћен

server-activity-file_modified = Датотека измењена

server-activity-file_uploaded = Датотека је отпремљена

server-activity-schedule_executed = Распоред извршен

server-activity-schedule_failed = Распоред је пропао

server-activity-renamed = Сервер је преименован

server-activity-eula = Подешавање EULA промењено

about-link-tangled = Запетљано огледало (само за читање)

about-credits-emoji = Уметнички рад са емотиконима: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) и Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Аутоматско преузимање Јаве...

java-download-vendor = Продавац

java-download-image-type = Тип пакета

nav-home = Почетна

page-home-title = Почетна

page-home-subtitle = Ваша библиотека на први поглед

home-eyebrow = Ланчер TwilightMC

home-welcome = Добродошли назад, { $name }

home-welcome-guest = Добродошли на TwilightMC

home-resume-hint = Ваша последња сесија: { $name }

home-resume-empty = Изабери инстанцу да почнеш да играш

home-resume-title = Покрените најновије покренуту инстанцу

home-resume = Настави од последње игре

home-recent = Поново ускочи

home-open-library = Отвори библиотеку

home-play = Пуни

home-open = Отвори

home-open-title = Отворите фасциклу инстанце

home-never-played = Никад није играо

home-playtime-minutes = { $count } минута одиграно

home-playtime-hours = { $count } h је одиграо

home-no-recent = Још нема недавно играних инстанци. Додајте једну из библиотеке да бисте започели.

home-discover = Откријте на Модринтху

home-discover-desc = Пројекти заједнице у тренду, преузети на захтев. Без огласа, без спонзора.

home-filter-mods = Модови

home-filter-modpacks = Модпакови

home-discover-loading = Учитавање пројеката…

home-discover-offline = Офлајн — Модринт није био доступан.

home-discover-empty = Тренутно ништа није у тренду.

home-retry = Поново покушај

home-install = Инсталирај

home-installed = Инсталирано { $name}

home-need-instance = Прво креирајте инстанцу, а затим инсталирајте модове из Хоме.

home-view-project = Приказ

home-system = Снимак система

home-servers-card = Сервери и П2П

home-servers-card-desc = Управљајте својим серверима и везама са вршњацима

home-cas-card = Поштеђена просторија у ЦАС-у

home-cas-card-desc = { $size } у продавници заједничких веза

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Протокол за отклањање грешака

settings-dev-debug-protocol-warning = Само у режиму програмера. Ови крајњи пунктови откривају стање локалног покретача — повежите их на localhost и захтевајте API кључ пре него што их учините доступним било где.

settings-dev-debug-http-plain-warning = Обичан HTTP: саобраћај није шифрован.

settings-dev-debug-no-auth-warning = Није подешен API кључ: сваки локални позивалац се сматра поузданим.

settings-dev-debug-http-enabled = Омогући HTTP ендпоинт за дебагирање

settings-dev-debug-protocol-port = Лука

settings-dev-debug-http-tls = Користи TLS

settings-dev-debug-http-bind = По подразумеваном подешавању повезано на 127.0.0.1.

settings-dev-debug-mcp-enabled = Омогућите MCP крајњу тачку

settings-dev-debug-mcp-port = MCP порт

settings-dev-debug-mcp-bind = Подразумевано везано за 127.0.0.1.

settings-dev-debug-require-key = Потребан АПИ кључ

settings-dev-debug-no-key = Кључ није генерисан

settings-dev-debug-generate-key = Генеришите кључ

settings-dev-debug-clear-key = Јасно

settings-dev-debug-copy-key = Копирај

settings-dev-debug-cert = Сертификат

settings-dev-debug-cert-pending = Још није генерисано

settings-dev-debug-copy-cert = Копирај путњу

settings-dev-debug-scopes = Прочитај опсеге

settings-dev-debug-copy-mcp = Копирај МЦП конфигурацију

settings-dev-debug-protocol-refresh = Освежи

settings-dev-debug-protocol-export = Извези траг

settings-dev-debug-skill-path = Вештина отклањања грешака

settings-dev-debug-protocol-empty = Још није записан ниједан догађај за отклањање грешака.

settings-dev-debug-key-generated = Кључ АПИ-ја је генерисан.

settings-dev-debug-copied = Копирано у међуспремник.

## Packs

packs-delete-title = Уклоните { $name}

wizard-modrinth-packs = Модринтх Модпакови

wizard-modrinth-search = Претрага Модринтх модпакова…

wizard-technic-packs = Техник модпаковања

wizard-technic-search = Претрага Technic модпакова…

wizard-atlauncher-packs = АТЛанчер модпакети

wizard-atlauncher-search = Претрага ATLauncher модпакова…

wizard-atlauncher-loading = Учитавање ATLauncher модпакова…

wizard-atlauncher-empty = Ниједан ATLauncher модпак не одговара овом претрагу.

wizard-atlauncher-mc = Мајнкрафт { $version}

wizard-ftb-title = Нахрани звер

wizard-ftb-import-only = FTB пакети су само за увоз. Преузмите пакет преко FTB апликације или са feed-the-beast.com, а затим увезите архиву овде. TwilightMC не користи FTB API кључ.

wizard-ftb-import-action = Увезите FTB пакет

wizard-pack-version = Верзија

wizard-pack-install = Инсталирај

wizard-pack-installing = Инсталирање…

settings-services-pastebin = Пастебин сервис

settings-services-pastebin-desc = Опционално отпремање и дељење лога/извештаја о квару. Тип, основни URL и токен се чувају; празан основни URL користи подразумевану вредност сервиса.

settings-pastebin-type = Улепите тип услуге

settings-pastebin-base-url = Основни УРЛ

settings-pastebin-token = АПИ токен

settings-pastebin-token-placeholder = опционално

settings-services-servers = Сервисни сервери

settings-metadata-server = Сервер метаподата

settings-metadata-server-desc = Прилагођена Meta v1 основна URL адреса; празно = подразумевано Мојанг/Призм/Фрисм ланац преласка приликом отказа.

settings-assets-server = Сервер за имовину

settings-fml-libraries-server = Наслеђени FML сервер библиотека

settings-fml-libraries-server-desc = Прилагођена база URL-а за библиотеке Legacy Forge/FML (Minecraft 1.5.2 и раније); празан = подразумевано.

settings-user-agent = Кориснички агент

settings-use-default = Користи подразумевано

settings-services-api-keys = АПИ кључеви

settings-msa-client-id = Мајкрософт аутентификација (MSA клијентски ИД)

settings-msa-client-id-desc = Прилагођено прекорачење; празно = уграђени подразумевани.

settings-modrinth-token = Модринт (Модринт токен)

settings-modrinth-token-placeholder = опционални лични токен

settings-modrinth-token-desc = Опционални лични токен прикључен преко аутентификације када је конфигурисан; празан = без кључа. Никада се више не приказује након сачувања.

settings-technic-key = Техник (Техник АПИ / Кључ платформе)

settings-technic-api-base = Базна URL адреса Technic API-ја

settings-polyplus = ПолиПлус

settings-polyplus-url = ПолиПлус УРЛ

settings-services-saved = Услуге сачуване.

wizard-curseforge-packs = Керсефорџ модпакети

wizard-curseforge-search = Претрагајте CurseForge мод-пакете…

wizard-curseforge-keyless = CurseForge захтева API кључ и омогућену интеграцију. Подесите га у Подешавања -> Услуге -> API кључеви -> CurseForge.

wizard-curseforge-manual-fallback = Отворите у прегледачу да бисте преузели ручно

worlds-browse-curseforge = Прегледај CurseForge светове

worlds-curseforge-title = Светови CurseForge

worlds-curseforge-notice = Светови на CurseForge захтевају омогућен CurseForge и API кључ. Ако је свет блокиран за дистрибуцију, отворите га у прегледачу и увезите га ручно.

worlds-curseforge-install = Инсталирај

worlds-curseforge-blocked = Забрањено за дистрибуцију

worlds-curseforge-installed = Инсталиран свет CurseForge.

settings-pastebin-type-custom = По мери

platform-custom = По мери

platform-import = Увоз

platform-atlauncher = АТЛанчер

platform-curseforge = КурсФорџ

platform-ftb = ФТБ

platform-modrinth = Модринт

platform-technic = Техник

loader-none = Ниједан

loader-neoforge = НеоФорџ

loader-forge = Коваоница

loader-fabric = Тканина

loader-quilt = Ћебе

loader-ornithe = Орните

loader-liteloader = Лајтлоадер

loader-cleanroom = Чиста соба

loader-legacy-fabric = Наслеђени тканина

loader-horizon = Хоризонт (Руст)

browse-search-worlds-curseforge = Претражи CurseForge светове.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }

browse-worlds-filter = Доступно само за преузимање

browse-worlds-no-downloadable = Нема преузимајућих светова који одговарају овом филтеру.

browse-worlds-searching = Претрага CurseForge.

browse-worlds-files-loading = Учитавање светских фајлова.

browse-worlds-select = Изаберите свет да бисте га прегледали.

browse-worlds-files-empty = За овај свет нису наведене никакве датотеке.

browse-worlds-file-version = Светска датотека

browse-worlds-download-install = Преузмите и инсталирајте свет

browse-worlds-installing = Инсталирање света.

browse-worlds-blocked-fallback = Овај свет је блокиран за дистрибуцију. Отворите његову страницу на CurseForge у свом прегледачу да бисте га преузели ручно.

browse-worlds-open-page = Отвори страницу CurseForge

browse-worlds-file-meta = MC { $versions } - { $date }

browse-worlds-blocked-file = Забрањено за дистрибуцију

download-stage-downloading = Преузимање

download-stage-installing = Инсталирање

download-stage-resolving = Решавање

download-stage-extracting = Извлачење

edit-components-loader-version = Верзија учитавача: { $version}

edit-components-loader-latest = најновија стабилна

edit-loader-title = Промени мод лоадер

edit-loader-desc = Ажурира метаподатке ове инстанце. Артифакти лоадера се преузимају при покретању; датотеке се више не копирају.

edit-loader-horizon-note = Хоризон је изворни Rust енджин и одавде се не може променити.

edit-select-loader = Мод лоадер

edit-loader-version = Верзија утоваривача (празно = најновија стабилна)

edit-loader-save = Применити утоваривач

edit-loader-saving = Примена

edit-loader-saved = Мод лоадер је ажуриран.

edit-vanilla-title = Није инсталиран ниједан мод лоадер

edit-vanilla-desc = Инстанце Vanilla и Horizon не могу да покрећу модове. Инсталирајте Fabric, Quilt, Forge, NeoForge или неки други подржани лоадер у Version Components, а затим се вратите да додате модове.

edit-vanilla-install = Инсталирајте мод лоадер

edit-download-mods-vanilla = Инсталирајте мод лоадер пре преузимања модова.

edit-show-incompatible = Прикажи неспојиво

edit-sort-enabled = Омогућено

edit-sort-name = Име

edit-sort-version = Верзија

edit-sort-size = Величина

edit-sort-modified = Модификовано

edit-mods-no-match = Ниједна инсталирана модификација не одговара овом филтеру.

edit-mod-actions = Акције

edit-mod-details = Детаљи мода

edit-mod-enabled = Омогућено

edit-mod-disabled = Онеспособљен

edit-mod-description-empty = Метаподаци овог мода не садрже опис.

edit-mod-mc-version = Мајнкрафт

edit-mod-filename = Датотека

edit-mod-incompatible-badge = Неспојиво

edit-mod-incompatible-version = Овај мод није направљен за Minecraft { $version}.

edit-select-mod-hint = Изаберите мод да бисте прегледали његове метаподатке и омогућили, онемогућили или обрисали га.

edit-view-configs = Прикажи конфигурације

edit-view-configs-title = Отвара фасциклу конфигурације инстанце

mod-show-incompatible = Прикажи неспојиво

mod-incompatible = Неспојиво

mod-incompatible-title = Некомпатибилна верзија

mod-incompatible-confirm = Ова верзија не одговара верзији Minecraft-а или учитавачу инстанце. Инсталирати ипак?

mod-install-anyway = Инсталирај ипак
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Неки модови нису могли да се преузму аутоматски.

curse-blocked-explain = Ови CurseForge модови су блокирани за дистрибуцију од стране трећих лица или нису могли бити решени. Преузмите их у свом прегледачу, а затим TwilightMC аутоматски инсталира одговарајуће .jar датотеке у директоријум minecraft/mods.

curse-blocked-mod-name = Мод

curse-blocked-open = Отвори

curse-blocked-open-all = Отвори све

curse-blocked-downloads-watcher = Пратите фасциклу Преузимања ради проналажења одговарајућих .jar фајлова

curse-blocked-watching = Праћење преузимања

curse-blocked-installed = Инсталирано

curse-blocked-still-missing = Још увек недостаје

curse-blocked-exact-url = Прецизна URL адреса за преузимање
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Безбедносни подаци компаније Modgrade

modgrade-view-page = Погледајте на Модгрејду

modgrade-confirmed-malware = Потврђен малвер

modgrade-warning = Безбедносно упозорење

modgrade-blocked-download = Преузимање блокирано: на овој платформи потврђен малвер

modgrade-not-checked = Није проверено

modgrade-offline = Офлајн: коришћење кешираних безбедносних података

modgrade-feed-enabled = Модгрејд фид малвера (офлајн, без телеметрије)

modgrade-live-lookup-enabled = Претрага Модграде пројеката уживо (опционално)

modgrade-settings-section = Модгрејд Сигурност

settings-instances-source = Извор директоријума инстанце

settings-instances-source-twilightmc = Директоријум TwilightMC

settings-instances-source-prism = Директоријум Prism / MultiMC

settings-instances-source-freesm = Фрисем директоријум

settings-instances-source-auto = Ауто (преферирај Призм/Фрисм)

dialog-export-mrpack = Извези пакет Modrinth

filter-mrpack = Модринт пакет (.mrpack)

edit-export-mrpack = Извези .mrpack

settings-unlocked-secrets = Откривене тајне

settings-unlocked-secrets-desc = Тајне теме које сте открили.

settings-secret-theme = Тајна тема

easter-egg-unlocked = Откључана тајна тема: { $name}

badapple-title = Лоша јабука!!

badapple-play = Пуни

badapple-pause = Пауза

badapple-reset = Ресетовати

badapple-close = Затвори

badapple-canvas-label = Анимација силуете "лоше јабуке"

badapple-note = Монахромна силуета у част. Без звука.

theme-preset-christmas-dark = Божићна тама

theme-preset-christmas-light = Божићно светло

settings-seasonal-theme = Сезонска тема (Аутоматски Божић у децембру)

settings-seasonal-theme-desc = Аутоматски прелазите на божићну тамну или светлу тему током децембра.

settings-seasonal-enabled = Сезонска тема је омогућена.

settings-seasonal-disabled = Сезонска тема онемогућена.

settings-december-banner = Децембар је — пробајте Божићни тамни / светли?

settings-december-apply = Применити божићну тему

settings-december-dismiss = Одбаци
# Version Components (Prism-style component stack)

vc-loading = Учитавање компоненти.

vc-filter-placeholder = Филтрирајте компоненте.

vc-col-name = Име

vc-col-version = Верзија

vc-col-type = Тип

vc-kind-minecraft = Мајнкрафт

vc-kind-loader = Мод Лоадер

vc-kind-intermediary = Посредничка мапирања

vc-kind-lwjgl = ЛВЈГЛ

vc-kind-jarmod = Џар Мод

vc-kind-custom = По мери

vc-badge-custom = По мери

vc-badge-disabled = Онеспособљен

vc-toggle-enabled = Прекини/Омогући

vc-saved = Компонента сачувана.

vc-removed = Компонента уклоњена.

vc-customized = Компонента је прилагођена у локални закрпа.

vc-reverted = Локална измена враћена.

vc-version-changed = Верзија подешена на { $version}.

vc-patch-saved = Закрпа сачувана.

vc-added = Компонента додата.

vc-jarmod-added = Додат је Jar мод.

vc-install-loader = Инсталирајте утоваривач...

vc-change-version = Промени верзију...

vc-move-up = Помери се горе

vc-move-down = Померите надоле

vc-remove = Уклони

vc-customize = Прилагоди

vc-revert = Врати

vc-edit-json = Уређивање JSON-а...

vc-add-empty = Додај празно...

vc-add-jarmod = Додајте у Minecraft.jar...

vc-download-all = Преузми све

vc-reload = Освежи

vc-apply = Примени

vc-add = Додај

vc-loader-installed = Утоваривач је инсталиран.

vc-loader-note = Одговарајућа посредна мапирања и LWJGL се аутоматски додају када је то потребно.

vc-mapping-version = Посредничка верзија (празно = одговара Minecraft-у)

vc-mapping-version-hint = упари Минимајнкрафт

vc-change-version-title = Промени верзију: { $name}

vc-version-search = Претражи верзије.

vc-version-manual = Или унесите верзију ручно.

vc-no-versions = Није пронађена ниједна верзија.

vc-type-release = Издање

vc-type-snapshot = Тренутни снимак

vc-type-old-beta = Стара Бета

vc-type-old-alpha = Стари Алфа

vc-recommended = препоручено

vc-detail-kind = Љубазан

vc-detail-local-patch = Локални закрпа

vc-detail-requires = Потребно је

vc-edit-json-hint = Уређивање локалних закрпа /<uid>.json прекорачење. UID се не може променити.

vc-empty-name = Име компоненте

vc-download-all-done = Преузети су компоненти { $count}.

vc-detail-provenance = Порекло

vc-provenance-upstream = Апстрим Мета

vc-detail-conflicts = Сукоби

common-copied = Копирано

server-copy-failed = Није могуће копирати

server-state-crashed = Срушио се

server-section-minecraft = Мајнкрафт

server-tab-software = Софтвер

server-tab-plugins = Плугини

server-address = Адреса сервера

server-backups-open = Отвори

server-snapshots-note = Напомена

server-snapshots-meta = Верзија / датотеке

server-snapshots-created = Снимak је креиран.

server-software-desc = Пребаците, унапредите, вратите на претходну верзију или поново инсталирајте серверски софтвер и верзију Minecraft-а на месту. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` и `eula.txt` се чувају.

server-software-current = Тренутни

server-software-label = Серверски софтвер

server-software-version = Верзија Мајнкрафта

server-software-loader-version = Верзија утоваривача (опционално)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` се чувају; застарели артефакт се поново решава.

server-software-blocked-running = Зауставите сервер пре него што промените софтвер.

server-software-applying = Примена

server-software-apply = Применити софтвер

server-software-updated = Серверски софтвер је ажуриран.

server-plugins-desc = Управљајте `.jar` фајловима у `plugins/` (Paper/Purpur/Velocity) или `mods/` (Fabric/Forge/NeoForge); омогућите/онемогућите (.jar.disabled), отпремите, обришите и инсталирајте једним кликом са Modrinth. Modgrade безбедност проверена.

server-plugins-add-local = Отпреми .jar

server-plugins-empty = Није инсталиран ниједан додатак/мод.

server-plugins-added = Плугин је додато.

server-plugins-installed = Плугин је инсталиран.

server-plugins-delete-confirm = Избриши { $name}?

server-plugins-enable = Омогући

server-plugins-disable = Онемогући

server-plugins-search-placeholder = Претрага Модринтх додатака / модова...

server-plugins-no-results = Нема резултата.

server-plugins-install = Инсталирај

server-stop = Стоп

security-passed = Прошло / Допуштено

security-warning = Упозорење

security-confirmed-malware = Потврђен малвер

security-unverified = Неверификовано / Избрисано

security-not-checked = Није проверено

security-scan-safety = Скен безбедности

security-scan-plugins-safety = Скенирајте безбедност додатака

security-scanning = Скенирање.

security-scanned = Безбедносно скенирање завршено.

security-scan-failed = Скенирање је неуспело.

security-attribution = Безбедносни подаци компаније Modgrade.

security-section = Безбедност и скенирање малвера

security-offline-note = Офлајн feed за malware.json не користи никакву телеметрију по моду; при уживо претрази се упитују само јавни Modrinth/CurseForge ИД-ови или изабрани хашови датотека када се покрене.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Офлајн фид малвера (malware.json, ETag)

modrinth-hash-check-enabled = Модринтх хаш верификација (SHA-1 фајла верзије)

security-block-malware = Потврђено да малвер не може бити преузет.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Јава и меморија

inst-settings-tab-window = Прозор и конзола

inst-settings-tab-env = Окружење и команде

inst-settings-tab-notes = Белешке

inst-settings-override = Прекорачи глобална подешавања

inst-settings-reset = Ресетовање на глобалне подразумеване вредности

inst-settings-save = Сачувај подешавања

inst-settings-saved = Подешавања инстанце сачувана.

inst-settings-reset-done = Прекописи инстанце се ресетују на глобалне подразумеване вредности.

inst-settings-loading = Учитавање подешавања инстанце...

inst-settings-save-failed = Није могуће сачувати подешавања инстанце.

inst-settings-using-global = Коришћење глобалних подешавања покретача.

inst-settings-java-title = Инсталација Јаве

inst-settings-java-select = Откривен Java Runtime

inst-settings-java-auto = Ауто-детекција / глобално подразумевано

inst-settings-java-path = Прилагођена извршна Јава датотека

inst-settings-java-path-placeholder = Пут до javaw / java извршне датотеке

inst-settings-java-browse = Прегледај...

inst-settings-java-skip-compat = Прескочи проверу компатибилности са Јавом

inst-settings-memory-title = Памет и сакупљач смећа

inst-settings-memory-min = Минимална меморија (MiB)

inst-settings-memory-max = Максимална меморија (МиБ)

inst-settings-gc-preset = GC пресет

inst-settings-gc-default = Стандардно

inst-settings-gc-auto = Ауто

inst-settings-gc-zgc = Генерацијски ZGC

inst-settings-gc-shenandoah = Шенандоа

inst-settings-gc-aikar = Аикаров Г1ГЦ

inst-settings-gc-custom = По мери

inst-settings-jvm-args-title = Додатни JVM аргументи

inst-settings-jvm-mode = Примена аргумента

inst-settings-jvm-mode-replace = Замени глобалне JVM аргументе

inst-settings-jvm-mode-append = Додај у глобалне JVM аргументе

inst-settings-jvm-args-placeholder = нпр. -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Прозор за игру

inst-settings-window-maximized = Покрени у максималној величини / у пуном екрану

inst-settings-window-width = Ширина прозора (px)

inst-settings-window-height = Висина прозора (px)

inst-settings-console-title = Конзола и налог

inst-settings-console-inherit = Наследи глобално

inst-settings-console-yes = Да

inst-settings-console-no = Не

inst-settings-show-console = Прикажи конзолу током извршавања

inst-settings-auto-close-console = Аутоматски затвори конзолу када игра безбедно изађе

inst-settings-account-label = Преферирани рачун

inst-settings-account-global = Користи активни глобални налог

inst-settings-env-title = Променљиве окружења

inst-settings-env-desc = Прилагођене променљиве окружења које се преносе у подређени процес Minecraft-а.

inst-settings-env-key = Име променљиве

inst-settings-env-value = Вредност

inst-settings-env-add = Додај променљиву

inst-settings-env-empty = Није дефинисана ниједна променљива окружења по инстанци.

inst-settings-commands-title = Покретање команди и кука

inst-settings-commands-warning = Безбедносна напомена: команде Wrapper, pre-launch и post-exit извршавају се директно са вашим локалним корисничким овлашћењима. Уносите само команде којима верујете.

inst-settings-wrapper-cmd = Команда омота

inst-settings-wrapper-placeholder = нпр. gamemoderun или mangohud --dlsym

inst-settings-prelaunch-cmd = Команда пре лансирања

inst-settings-prelaunch-placeholder = Покреће се пре покретања Minecraft-а (излазак са ненултом вредношћу отказаће покретање)

inst-settings-postexit-cmd = Команда након изласка

inst-settings-postexit-placeholder = Ради након изласка из Мајнкрафта

inst-settings-commands-vars-hint = Доступне променљиве: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR $INST_JAVA

inst-settings-notes-title = Белешке о инстанци

inst-settings-notes-desc = Личне белешке, подсетници за модпакове или адресе сервера за ову инстанцу.

inst-settings-notes-placeholder = Напишите белешке за овај случај...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Аутоматски оптимизујте и уклоните дупликате након инсталација

cas-auto-deduplicate-desc = Извршава неблокирајућу позадинску дедупликацију директоријума mods/, resourcepacks/ и shaderpacks/ у глобалну CAS базу података кад год је омогућено повезивање без копирања.

security-partly-checked = Делимично проверено

security-modgrade-lookup = Претрага Модгрејда

security-modgrade-lookup-title = Покрените проверу Modgrade Project Lookup API-ја

security-modgrade-looking-up = Гледајући горе...

security-modgrade-lookup-done = Претрага Modgrade завршена (проверена { $count } ставка(е)).

security-modgrade-lookup-failed = Претрага Modgrade је неуспела.

security-modgrade-view-page = Погледајте на Модгрејду
