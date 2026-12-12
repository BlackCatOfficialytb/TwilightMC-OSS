# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = ביטול

common-save = שמור

common-close = סגור

common-open = פתח

common-reset = איפוס

common-restore = שחזור

common-delete = מחק

common-clear = נקי

common-copy = העתק

common-rename = שינוי שם

common-back = חזרה

common-next = הבא

common-add = הוסף

common-retry = נסה שוב

common-refresh = רענן

common-loading = טוען את…

common-unknown = לא ידוע

common-none = אין

common-on = על

common-off = כבוי

common-active = פעיל

common-default = ברירת מחדל

common-custom = מותאם אישית

common-ok = בסדר

backend-unavailable = ה-backend של Tauri אינו זמין בגרסת התצוגה המקדימה הזו.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = התראה

alert-cancel = ביטול

alert-ok = בסדר

toast-dismiss = לחץ כדי לסגור

toast-region-label = התראות

toast-logs-copied = היומנים הועתקו ללוח.

toast-copy-failed = ההעתקה נכשלה: { $error }

toast-launch-failed = ההשקה נכשלה: { $error }

toast-renamed = שמו שונה ל-{ $name }.

toast-rename-failed = השינוי שם נכשל: { $error }

toast-exported-twpack = יוצא { $name } כקובץ .twpack.

toast-export-failed = הייצוא נכשל: { $error }

toast-shortcut-created = נוצר קיצור דרך: { $path }

toast-shortcut-failed = הקיצור נכשל: { $error }

## Application shell

app-name = TwilightMC

app-channel = בטא

app-version = TwilightMC { $version }

nav-instances = דוגמאות

nav-servers = שרתים ו-P2P

nav-downloads = הורדות

nav-settings = הגדרות

nav-accounts = חשבונות

nav-add-instance = הוסף מופע

nav-manage-accounts = ניהול חשבונות

nav-manage-signin = ניהול וכניסה

nav-expand-sidebar = הרחב את סרגל הצד

nav-collapse-sidebar = לסגור את סרגל הצד

nav-back-instances-title = חזרה לספריית המופעים

mode-launcher = משגר

mode-client = לקוח

status-ready = מוכן

status-launching = הפעלת { $name }…

status-launching-server = הרצת { $name } → { $server }…

status-launching-world = הרצת { $name } → world "{ $world }"…

status-launch-failed = ההשקה נכשלה

status-modpack-installed = חבילת המודלים הותקנה.

status-instance-trash = המופע הועבר לסל האשפה.

status-instance-deleted = המופע נמחק.

status-moved-group = הועבר מ-{ $name } ל-{ $group }.

status-ungrouped = { $name } אינו מקובץ.

status-copied = הועתק מ-{ $name }.

status-copy-failed = ההעתקה נכשלה: { $error }

status-renamed = שיניתי את השם מ-{ $name } ל-{ $newName }.

status-exported = יוצא אל { $path }.

status-packing = דחיסה באמצעות 7z…

status-shortcut-created = נוצר קיצור דרך: { $path }

status-instance-created = נוצר מופע { $name }.

status-twpack-imported = .twpack יובא.

status-file-picker-unavailable = בוחר הקבצים אינו זמין בגרסה זו.

status-java-saved = הגדרות Java נשמרו.

status-folders-updated = התיקיות עודכנו.

status-staging-cleaned = הבמה נוקתה.

page-instances-title = דוגמאות

page-instances-subtitle = הספרייה שלך — פתח את האשף או הוסף חבילה.

page-servers-title = שרתים ו-P2P

page-servers-subtitle = יצירת והפעלת שרתים מקומיים באמצעות מנהרת Minekube Connect.

page-downloads-title = הורדות

page-downloads-subtitle = ההורדות הישירות יכללו באבן דרך מאוחרת יותר.

header-back-instances = חזרה ל"אינסטנסים"

action-add-instance = הוסף מופע

action-instance-folder = תיקיית מופע

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = הגדרות

filter-instances = סינון מופעים…

console-title = מגירת קונסולה (יומני זמן אמת)

console-running = ריצה

console-clear = נקי

console-copy = העתק

console-kill = להרוג

console-hide = הסתר

console-collapse = סגור את מסך הקונסולה

console-expand = הרחב את המסוף

console-collapse-short = מקפל

console-kill-title = הפסק את תהליך המשחק

console-empty = תצוגת המשחק תופיע כאן ברגע שתפעיל את המשחק.

console-kill-requested = בקשה להריגה

console-exit-code = Launcher גילה שהתהליך הסתיים, עם קוד יציאה { $code }, או 0x{ $hex }.

## Instance grid and card

grid-aria = דוגמאות

grid-no-match = אין מופעים התואמים ל-"{ $query }".

grid-empty-title = עדיין אין מופעים

grid-empty-body = צרו קובץ כזה מרשימת הגרסאות, או גררו קובץ .mrpack / .twpack אל תוך האשף.

grid-add = הוסף מופע

instance-never-played = מעולם לא שיחקתי

instance-menu = תפריט

instance-play = הפעל

instance-edit = ערוך מופע

instance-open-folder = פתח תיקייה

instance-view-logs = הצג יומנים

instance-delete = מחק

instance-meta-never = Minecraft { $version }

instance-meta-played = Minecraft { $version }, שיחק לאחרונה ב-{ $date }, סך זמן המשחק: { $duration }

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } מותקן

instance-name = שם המופע

## Instance context panel

ctx-aria = פרטי מופע נבחר

ctx-close-title = סגור את החלונית (Esc)

ctx-close-aria = נקה את הבחירה וסגור את לוח המופעים

ctx-change-icon-title = שינוי סמל המופע

ctx-change-icon-aria = שנה את הסמל של מופע זה

ctx-rename-title = שינוי שם של מופע

ctx-rename-aria = שינוי שם של מופע

ctx-group = קבוצה

ctx-launch-title = הפעל { $name }

ctx-launch-running = המשחק כבר פועל

ctx-kill-title = עצרו את משחק הריצה

ctx-change-group-title = העבר את המופע הזה לקבוצה אחרת

ctx-group-none = אין קבוצה

ctx-new-group = קבוצה חדשה:…

ctx-add-group = הוסף

ctx-folder-title = פותח את תיקיית המופע

ctx-folder-unknown = מיקום לא ידוע

ctx-export-zip-title = ייצא את המופע הזה כקובץ .zip

ctx-export-twpack-title = ייצא את המופע הזה כקובץ .twpack (7z) דחוס

ctx-copy-title = שכפל את המופע הזה

ctx-shortcut-title = צור קיצור דרך על שולחן העבודה שיפעיל את המופע הזה

action-launch = השקה

action-kill = להרוג

action-edit = ערוך

action-change-group = שינוי קבוצה

action-folder = תיקייה

action-export = ייצוא

action-export-twpack = ייצא קובץ .twpack

action-copy = העתק

action-delete = מחק

action-shortcut = יצירת קיצור דרך

action-rename = שינוי שם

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

client-no-account = לא נבחר חשבון

client-no-account-body = בחר או צור חשבון כדי לראות את הדמות שלך כאן.

client-open-accounts = מנהל חשבונות פתוחים

client-skin-title = החלף את קובץ ה-PNG של העיצוב

client-cape-title = החלף את תמונת ה-PNG של הגלימה

client-reset-title = חזרה למראה ברירת המחדל

client-skin = אתר…

client-cape = קייפ…

client-reset = איפוס

client-quick-launch = הפעלה מהירה

client-no-instances = עדיין אין מופעים

client-console-title = פתח את מגירת הקונסולה

client-console = קונסולה

client-launch = הפעל את המשחק

client-game-running = הפעלת המשחק ב-…

client-no-instance = לא נבחר אף מופע

client-my-servers = השרתים שלי

client-servers-note = רק אתה מחליט מה יגור כאן

client-join = הצטרפו

client-join-title = חבר את { $address } עם { $instance }

client-remove-pin = הסר מהשרתים שלי

client-no-pins = עדיין אין שרתים מוצמדים — הוסף אחד למטה.

client-pin-name = שם

client-pin-address = host.or.ip[:port]

client-pin = סיכה

client-pin-invalid = הכתובת חייבת להיות שם מארח (או, לחלופין, מארח:יציאה).

accounts-overview = סקירה כללית

accounts-add = הוסף חשבון

accounts-saved = חשבונות שמורים

accounts-sections-aria = סעיפי חשבונות

accounts-overview-title = סקירת החשבון

accounts-overview-desc = הדמות מוצגת עם השכבה החיצונית של הכובע והמעיל.

accounts-preview-title = תצוגה מקדימה { $name }

accounts-active-badge = פעיל

accounts-uuid = UUID של הפרופיל

accounts-skin-source = מקור העור

accounts-cape = כף

accounts-renewable = אסימון מתחדש

accounts-skin-default = ברירת מחדל (סטיב/אלכס)

accounts-skin-custom = ערכת עיצוב מותאמת אישית

accounts-cape-custom = גלימה בהתאמה אישית

accounts-none = אין

accounts-token-yes = כן — ניתן לבצע רענון שקט

accounts-token-no = לא

accounts-empty-title = עדיין אין חשבונות

accounts-empty-body = הוסף פרופיל לא מקוון, התחבר באמצעות Ely.by או Microsoft, או הגדר חיבור לשרת Yggdrasil מותאם אישית כלשהו — הכל נמצא בקטע "הוסף חשבון".

accounts-add-one = הוסף חשבון

accounts-add-title = הוסף חשבון

accounts-add-desc = פרופילים לא מקוונים, Ely.by (קוד דפדפן או מכשיר), מיקרוסופט ושרתים מותאמים אישית של Yggdrasil.

accounts-saved-title = חשבונות שמורים

accounts-saved-desc = הגדר את הפרופיל הפעיל, חידש אסימונים באופן אוטומטי, ערוך ערכות נושא — או מחק חשבונות.

account-type-offline = לא מקוון

account-type-microsoft = מיקרוסופט

account-type-elyby = Ely.by

account-type-yggdrasil = יגדרסיל

account-skin-cape-title = עור וגלימה

account-refresh-title = לחדש את האסימון של חשבון זה באופן אוטומטי

account-refreshing = … מרענן

account-refresh = אסימון רענון

account-set-active = הגדר כפעיל

account-remove = הסר

accounts-remove-confirm-title = להסיר { $name }?

accounts-remove-confirm = חשבון זה ונתוני העיצוב השמורים שלו יוסרו מהתוכנה. תוכל להוסיף אותו שוב בהמשך.

accounts-removed = החשבון נמחק

account-no-accounts = עדיין אין חשבונות — הוסף חשבון למעלה.

account-skin-label = עור:

account-cape-label = כף:

account-editor-save = שמור

account-editor-clear = נקי

choose-skin = בחר תמונה מסוג PNG

choose-cape = בחר גלימה בפורמט PNG

filter-png-textures = מרקמי PNG

## Sign in

signin-tab-offline = לא מקוון

signin-tab-elyby = Ely.by

signin-tab-microsoft = מיקרוסופט

signin-tab-custom = מותאם אישית

signin-offline-placeholder = שם משתמש במצב לא מקוון (3–16 אותיות, ספרות, _)

signin-offline-uuid = תצוגה מקדימה של JVM UUID v3:

signin-offline-note = ללא סיסמה, ללא אימות — המשחק פועל תחת שם המשתמש הזה עם UUID דטרמיניסטי במצב לא מקוון.

signin-add = הוסף

signin-ms = התחבר באמצעות Microsoft

signin-ms-note = קוד המכשיר פותח את מסך הכניסה בכתובת microsoft.com/link — הסיסמה לעולם אינה מוזנת בתוכנת ההפעלה.

signin-requesting = בקשה לקבלת קוד מכשיר…

signin-enter-code = הזן את הקוד הזה בכתובת

signin-device-code = קוד המכשיר

signin-copied = הועתק

signin-copy-code = העתק את הקוד

signin-restart = הפעלה מחדש

signin-waiting = ממתינים שתסיים את תהליך הכניסה…

signin-signed-in = נכנסת - החשבון נשמר.

signin-ely-done = נכנסת - חשבון Ely.by נשמר ופעיל.

signin-another = התחבר לחשבון אחר

signin-ely-title = התחבר באמצעות Ely.by

signin-ely-browser = התחבר באמצעות הדפדפן (מומלץ)

signin-ely-waiting = ממתין לדפדפן…

signin-ely-browser-note = פותח את account.ely.by בדפדפן שלך וחוזר אליו באופן אוטומטי — הסיסמה לעולם לא נכנסת לתוכנת ההפעלה.

signin-ely-device = השתמש בקוד מכשיר במקום זאת

signin-ely-open = פתח את הדף

signin-ely-classic = כניסה קלאסית (כחלופה) — שם משתמש וסיסמה

signin-ely-classic-note = ה-skin, ה-cape וה-UUID שלך מגיעים ישירות מ-Ely.by. ההשקות מזריקות את הסוכן authlib-injector, המאומת באמצעות SHA-256, המכוון ל-authserver.ely.by — אין צורך להגדיר כתובת URL.

signin-username-email = שם משתמש או כתובת דוא"ל ב-Ely.by

signin-password = סיסמה

signin-signing-in = הרשמה ב-…

signin-sign-in = התחבר

signin-custom-url = כתובת ה-URL של השרת (authlib-injector)

signin-custom-username = שם משתמש (3–16 אותיות, ספרות, _)

signin-skin-png = תמונה בפורמט PNG של עור:

signin-cape-png = קייפ PNG:

signin-add-custom = הוסף חשבון מותאם אישית

signin-custom-note = תוכנת ההפעלה מורידה באופן אוטומטי את הסוכן authlib-injector, שאומת באמצעות SHA-256, אל התיקייה <shared>/libraries/ בהפעלה הבאה של חשבון זה.

## Settings

settings-sections-aria = סעיפי הגדרות

settings-back-title = חזרה לספריית המופעים

settings-appearance = מראה

settings-java = Java וזיכרון

settings-horizon = מנוע Horizon

settings-storage = תיקיות

settings-api = שירותים

settings-accessibility = נגישות

settings-about = אודות ועדכונים

settings-accounts-title = פתח את דף 'חשבונות' הייעודי

settings-appearance-title = מראה

settings-appearance-desc = מצב ערכת נושא והדגשה שמשנה את צבעי המשגר כולו.

settings-theme = נושא

settings-theme-ground-title = { $name }: { $ground }

settings-dark-ground = אדמה כהה

settings-light-ground = קרקע קלה

settings-accent = צבע הדגשה

settings-icon-pack = חבילת אייקונים

settings-icon-pack-desc = מערכת הגליפים המשמשת בכל רחבי תוכנת ההפעלה. האפשרות "Fluent (אוטומטי)" מתאימה לעיצוב.

pack-hint-fluent-auto = Freesm Fluent · תואם את הנושא

pack-hint-fluent = Freesm Fluent · דיו בהיר

pack-hint-fluent_dark = Freesm Fluent · דיו לבן

pack-hint-breeze_dark = Prism · KDE Breeze כהה

pack-hint-breeze_light = Prism · KDE Breeze light

pack-hint-pe_colored = Prism · PE צבעוני

pack-hint-twemoji = סמלי אמוג'י · המראה הקלאסי

theme-preset-twilight-dark = "דמדומים אפלים"

theme-preset-twilight-light = אור דמדומים

theme-preset-catppuccin-latte = קפוצ'ינו לאטה

theme-preset-catppuccin-frappe = קפוצ'ינו פרפה

theme-preset-catppuccin-macchiato = קפוצ'ינו מק'יאטו

theme-preset-catppuccin-mocha = קפוצ'ין מוקה

theme-preset-nord = נורד

theme-preset-tokyo-night = לילה בטוקיו

theme-preset-gruvbox-dark = Gruvbox Dark

theme-preset-gruvbox-light = Gruvbox Light

theme-preset-high-contrast = ניגודיות גבוהה

icon-pack-fluent-auto = שטף (אוטומטי)

icon-pack-fluent = אור שוטף

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = בריז דארק

icon-pack-breeze_light = אור בריזה

icon-pack-pe_colored = Prism PE צבעוני

icon-pack-twemoji = Twemoji

settings-custom-theme = יצירת ערכת נושא מותאמת אישית

settings-custom-theme-desc = הרכיבו את לוח הצבעים שלכם; הוא נשמר בדפדפן זה ומופיע ברשת שלמעלה.

settings-theme-name = שם הנושא

settings-ground-type = סוג הקרקע

settings-dark = חושך

settings-light = אור

settings-token-bg1 = קנבס

settings-token-bg2 = משטח

settings-token-bg3 = עדין

settings-token-border1 = גבול

settings-token-fg1 = טקסט

settings-token-fg2 = טקסט מושתק

settings-token-accent1 = מבטא

settings-token-accent2 = סימן כוכבית

settings-token-color-label = { $label } צבע

settings-token-hex-label = { $label } הקסדצימלי

settings-clone-theme = שכפל את העיצוב הפעיל

settings-save-theme = שמור ערכת נושא

settings-import-export = יבוא / ייצוא

settings-theme-json = הדבק כאן את קובץ ה-JSON של העיצוב שיוצא

settings-export-draft = טיוטת ייצוא

settings-import-json = ייבוא מ-JSON

settings-clone-title = העתק את הצבעים של העיצוב הפעיל לבונה

settings-export-title = כותב את טיוטת הבונה לשדה

settings-import-title = שומר את ה-JSON שבשדה כערכת נושא מותאמת אישית ומיישם אותה

settings-custom-loaded = הטענתי את האסימונים של העיצוב הפעיל — ביצעתי התאמות ושמרתי.

settings-theme-saved = נשמר “{ $name }”.

settings-theme-deleted = הנושא נמחק.

settings-theme-exported = קובץ ה-JSON של העיצוב המופיע להלן — העתיקו אותו כדי לשתף.

settings-theme-expected = צפוי אובייקט נושא.

settings-theme-imported = "{ $name }" יובא.

settings-theme-import-failed = הייבוא נכשל: { $error }

settings-delete-theme = מחק { $name }

settings-language = שפה

settings-language-desc = בחר את שפת המשגר. השינויים נכנסים לתוקף באופן מיידי.

language-en-US = אנגלית (ארה"ב)

language-vi-VN = וייטנאמית (בתהליך)

settings-language-translations-title = עזרו לתרגם את TwilightMC

settings-language-fluent-desc = כל המחרוזות הן קבצי .ftl של Project Fluent הנמצאים בתיקייה locales/<lang>/main.ftl. התרגומים נעשים על ידי הקהילה ב-Crowdin — בשפות שאינן מתורגמות, ברירת המחדל היא אנגלית.

settings-crowdin = תרגם ב-Crowdin

settings-java-title = Java וזיכרון

settings-java-desc = איזו JVM מריצה את המשחק וכמה זיכרון מוקצה לה.

settings-java-runtime = סביבת הרצה של Java

settings-java-auto = זיהוי אוטומטי (מומלץ)

settings-java-option = Java { $major } — { $home }

settings-java-custom-option = מותאם אישית — { $path }

settings-java-probing = בדיקת שורשי המערכת…

settings-java-none = לא אותרו סביבות ריצה.

settings-java-rescan = סריקה חוזרת של JREs

settings-java-browse = עיון / הוספת קובץ Java מותאם אישית…

settings-java-checking = בדיקת…

settings-java-apply = הגש בקשה

settings-java-active = זמן ריצה פעיל:

settings-java-auto-lower = זיהוי אוטומטי

settings-java-not-applied = (הבחירה טרם יושמה)

settings-java-added = נוסף Java { $major } ({ $version })

settings-java-applied = יושם. ההשקות ישתמשו בסביבת הרצה זו.

settings-java-reverted = הוחזר למצב של זיהוי אוטומטי.

settings-java-active-badge = פעיל

settings-memory-title = הקצאת זיכרון

settings-memory-hint = 0 = ברירת המחדל של תוכנת ההפעלה. מומלץ: 2048–4096.

settings-save-java = שמור את הגדרות Java

settings-gc-preset = הגדרה קבועה מראש של מנגנון איסוף הזבל

settings-gc-default = ברירת מחדל (ברירת מחדל של ה-JVM)

settings-gc-auto = אוטומטי (חכם)

settings-gc-zgc = דור ZGC

settings-gc-shenandoah = מועדון הגולף שננדואה

settings-gc-aikar = G1GC של אייקאר

settings-gc-custom = מותאם אישית

settings-gc-extra = ארגומנטים נוספים ל-JVM

settings-gc-preview = תצוגה מקדימה של דגלי JVM בזמן אמת

settings-gc-badge-15plus = Java 15 ומעלה

settings-gc-badge-21to23 = Java 21–23

settings-gc-badge-8to25 = Java 8–25

settings-gc-badge-8u20 = Java 8u20 ומעלה

settings-choose-java = בחר קובץ הפעלה של Java

filter-java = Java

settings-horizon-title = מנוע Horizon

settings-horizon-desc = מנוע Rust המקורי. מופעים שנוצרו באמצעות מטעין Horizon מריצים עולמות "ואנילה" ללא JVM; תוכנת ההפעלה מורידה ומאמתת את הנכסים של Mojang למאגר המשותף לפני כל הפעלה. הקובץ הבינארי לעולם אינו נכלל בחבילה — יש להפנות את תוכנת ההפעלה אל הגרסה שבנית בעצמך.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = קובץ בינארי Horizon

settings-horizon-placeholder = C:\Horizon\horizon.exe (ריק = לא מוגדר)

settings-horizon-browse = עיין באתר…

settings-horizon-save = שמור

settings-horizon-configured = הוגדר

settings-horizon-not-configured = לא הוגדר

settings-horizon-missing = (הקובץ לא נמצא)

settings-horizon-saved = נשמר. מופעי Horizon יופעלו באמצעות קובץ הבינארי הזה.

settings-horizon-cleared = אושר. לא ניתן להפעיל מופעים של Horizon עד להגדרת קובץ בינארי.

settings-horizon-contract = חוזה השקה:

settings-horizon-contract-note = הפלט של Horizon מוזרם למגירת הקונסולה; עצירת המנוע מתבצעת באמצעות אותה פקודת kill לעץ התהליכים כמו במקרה של מופעי Java.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = זיהוי תוכנה מותקנת

settings-horizon-detected = גרסאות שזוהו

settings-horizon-none-detected = לא נמצאה גרסה מקומית.

settings-horizon-use = שימוש

settings-horizon-releases = מהדורות זמינות

settings-horizon-latest = הגרסה היציבה האחרונה

settings-horizon-install = התקנת הגרסה

settings-horizon-installed = התקנתי את { $tag }. כעת זהו קובץ הבינארי הפעיל של Horizon.

settings-horizon-no-platform = אין גרסה שפורסמה עבור פלטפורמה זו.

dev-mode-unlocked = מצב מפתחים נפתח.

settings-dev-title = מפתח

settings-dev-desc = כלי אבחון וניפוי באגים מתקדמים למפתחי משגרים ומודלים. השינויים כאן משפיעים על כל הפעלה של ה-JVM.

settings-dev-hint = גרסת TwilightMC

settings-dev-mode = מצב מפתח

settings-dev-mode-desc = מציג את כלי המפתחים ומפעיל את קיצור הדרך של בודק WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = פתיחת כלי הפיתוח של WebView

settings-dev-debugging = שינויים ותיקון באגים

settings-dev-jdwp = מנתח באגים של JDWP (הפעלות JVM)

settings-dev-jdwp-port = נמל JDWP

settings-dev-mixin = ייצוא ניפוי באגים של Mixin + רישום יומנים מפורט

settings-dev-filesystem = אבחון מערכת הקבצים ו-CAS

settings-dev-symlinks = קישורים סימליים ללא הרשאות

settings-dev-symlinks-na = לא רלוונטי בפלטפורמה זו

settings-dev-cas-root = שורש ה-blob של CAS

settings-dev-link-strategy = אסטרטגיית קישורים

settings-dev-refresh = רענון האבחון

settings-dev-storage = אחסון והכנה

settings-dev-inspect-config = בדוק את הקובץ twilight_config.json

settings-dev-config-title = תצורת משגר Raw

settings-dev-close = סגור

dev-actions-title = פעולות של מפתחים

dev-copy-command = העתק את פקודת ההפעלה הגולמית

dev-copy-id = העתק את מזהה המופע / הסלאג

dev-copy-path = העתק את נתיב האחסון

dev-copied-command = הפקודה "launch" הועתקה.

dev-copied-id = מזהה המופע הועתק.

dev-copied-path = נתיב האחסון הועתק.

settings-choose-horizon = בחר את הקובץ הבינארי של מנוע Horizon

filter-executable = קובץ הפעלה

settings-folders-title = תיקיות

settings-folders-desc = המקום שבו מאוחסנים מופעים, ספריות, תוספים והורדות. שדות ריקים משמרים את ברירת המחדל בתיקיית נתוני האפליקציה.

cas-title = קישורים גלובליים מסוג CAS ו-Zero-Copy

cas-desc = מאגר משותף המבוסס על כתובות תוכן (בסגנון UV) מבצע דה-דופליקציה של קבצי JAR של מודים בין מופעים שונים, תוך שההפעלה ממשיכה לפעול כרגיל — המודים נקשרים מה-CAS במקום שייווצרו עותקים כפולים.

cas-enable = השתמש בקישורים קשיחים/קישורים סימליים/צמתים של CAS

cas-stats-blobs = בלוקים של CAS: { $count }

cas-stats-size = גודל CAS: { $size }

cas-refresh = רענן

cas-optimize = אופטימיזציה וחיסול כפילויות של מופעים

cas-done-deduplicate = קובץ/קבצים { $files } שעברו אופטימיזציה — שטח פנוי { $size }.

cas-gc = ניקוי מטמון שאינו בשימוש (GC)

cas-done-gc = הוסרו { $count } בלוקים CAS שאינם בשימוש ({ $size } שוחררו).

settings-app-data = תיקיית נתוני האפליקציה

settings-open-app-data = פתח את תיקיית נתוני האפליקציה בסייר הקבצים

settings-folder-default = (ברירת מחדל)

settings-folder-custom = (מותאם אישית)

settings-folder-reset-title = חזרה לספריית המשנה "app-data" המוגדרת כברירת מחדל

settings-folder-pick = בחר תיקייה

settings-folder-open = פתח את התיקייה הזו בסייר הקבצים

settings-staging = העלאה לבמה: { $path }

settings-purge = ניקוי שלב הביניים

settings-purge-title = מנקה את אזור הביניים

settings-purge-running = לא זמין בזמן שמשחק פועל

settings-folder-instances = דוגמאות

settings-folder-instances-hint = ספריית מופעים; משתמשת בחנות Prism או FreesmLauncher קיימת, אם קיימת

settings-folder-shared = ספריות ונכסים משותפים

settings-folder-shared-hint = השקות ספריית הארטפקטים נשענות על

settings-folder-versions = גרסאות

settings-folder-versions-hint = מטא-נתונים של הגרסה וקבצי JAR

settings-folder-mods = מודלים

settings-folder-mods-hint = תיקיית המודולים המרכזית / מטמון

settings-folder-icons = סמלים

settings-folder-icons-hint = סמלי מופעים מותאמים אישית

settings-folder-java = סביבות הרצה של Java

settings-folder-java-hint = Java שהורדה באופן אוטומטי

settings-folder-skins = עורות

settings-folder-skins-hint = חנות לעורות מקומיים ולגלימות בחינם

settings-folder-downloads = הורדות

settings-folder-downloads-hint = הורדות וסביבת ביניים

settings-folder-servers = שרתים

settings-folder-servers-hint = תיקיית השורש של מנהל השרתים (תיקייה אחת לכל שרת)

settings-api-title = שירותים

settings-api-desc = מפתחות אופציונליים עבור ממשקי API של צד שלישי. המשגר פועל באופן מלא גם בלעדיהם — כל תהליך ברירת המחדל מתבצע ללא מפתחות.

settings-cf-key = מפתח ה-API של CurseForge

settings-cf-configured = (מוגדר)

settings-cf-not-set = (לא הוגדר)

settings-cf-desc = אופציונלי: ניתן להשיג מפתח אישי מ-CurseForge for Studios, או לקבל מפתח דרך Freesm Launcher אם אתם מעדיפים. המפתח משמש לדפדפן המודולים של CurseForge בתוך האפליקציה, וכן להורדה אוטומטית של מודולים מחבילות CurseForge שיובאו; הוא נשמר באופן מקומי ואינו נכלל בשום חבילה.

settings-cf-enabled = הפעל שילוב עם CurseForge

settings-cf-enabled-hint = מכבה את כל קריאות ה-API של CurseForge. ייבוא ללא מפתח והורדות מ-Modrinth ממשיכים לפעול.

settings-cf-get-key = השג את מפתח ה-API שלך ב-CurseForge בכתובת console.curseforge.com

settings-cf-placeholder-saved = •••••••••••• (נשמר — הדבק מפתח חדש להחלפה)

settings-cf-placeholder = הדבק את מפתח ה-API שלך מ-CurseForge

settings-cf-save-title = שמור את מפתח ה-API של CurseForge (השארת השדה ריק מוחקת אותו)

settings-cf-saved = נשמר. חבילות CurseForge שיובאו יבצעו את הורדת המודולים שלהן.

settings-cf-cleared = אושר. זרימת ה-Zero-Key (שינויים בליבת Modrinth + ייבוא ידני) נשארת פעילה.

settings-a11y-title = נגישות

settings-a11y-desc = פרופילים מסייעים המותאמים להצעות, להתקנות ולהגדרות טרום-הפעלה עבור משתמשי תוכנות קריאת מסך ותקצירים.

settings-blind-title = מצב עיוור

settings-blind-desc = קורא מסך וניווט באמצעות שמע. מציע את המוד "Minecraft Access" ומודים של שמע מרחבי ב-Fabric; מומלץ מאוד להשתמש ב-Fabric על פני Vanilla או Horizon.

settings-blind-aria = מצב עיוור (קורא מסך וניווט קולי): מציע את Minecraft Access ב-Fabric וממליץ על Fabric על פני Vanilla או Horizon

settings-blind-toggle = הפעל/כבה את מצב עיוורון

settings-deaf-title = מצב חירשים

settings-deaf-desc = כתוביות סגורות וסימנים חזותיים-קוליים. מאלץ את ההגדרה showSubtitles:true בקובץ options.txt לפני כל הפעלה ומציע שינויים ב-Fabric הקשורים לסימנים חזותיים-קוליים.

settings-deaf-aria = מצב לחירשים (כתוביות וסימנים חזותיים לצלילים): מאלץ את הערך showSubtitles true בקובץ options.txt לפני ההפעלה ומציע תוספים של Fabric הכוללים סימנים חזותיים לצלילים

settings-deaf-toggle = הפעל/כבה את מצב החירשים

settings-a11y-status = "מצב עיוור" הוא { $blind }. "מצב חירש" הוא { $deaf }.

settings-about-title = אודות ועדכונים

settings-about-desc = מידע על הבנייה וקישורים לפרויקט.

settings-about-version = TwilightMC { $version }

settings-about-channel = בטא

settings-github = מאגר GitHub

settings-releases = מהדורות (גרסאות יציבות)

settings-report = דווח על בעיה

settings-kofi = תמיכה ב-Ko-fi

settings-about-footer = משגר ל-Minecraft בקוד פתוח. כיום תומך ב-Vanilla, Fabric ו-Quilt; מטענים נוספים יתווספו באבני דרך עתידיות.

## Edit instance

edit-sections-aria = סעיפי מופע

edit-back = חזרה לדף הבית

edit-components = רכיבי הגרסה

edit-mods = מודלים

edit-screenshots = צילומי מסך

edit-logs = יומנים

edit-settings = הגדרות

edit-components-title = רכיבי הגרסה

edit-components-desc = ערימת הגרסאות שאיתה מופעל מופע זה.

edit-components-mc = Minecraft { $version }

edit-components-loader = מטעין: { $loader }

edit-components-last = המשחק האחרון: { $date }

edit-components-never = לעולם לא

edit-components-future = המעבר בין רכיבי הגרסה (שדרוג/הורדת גרסה בהתאם להתקדמות) יכלל באבן דרך מאוחרת יותר.

edit-mods-desc = כל קובץ .jar בתיקיית ה-mods של האינסטנס הזה; לחיצה על הכפתור משנה את שמו במקום.

edit-mods-installed = מותקן ({ $count })

edit-filter-mods = סינון תוספים מותקנים…

edit-get-more-mods-title = עיינו במודלים והתקינו אותם ישירות מ-Modrinth

edit-get-more-mods = קבלו עוד מודים

edit-enable = הפעל

edit-disable = השבת

edit-delete-mod = מחק { $name }

edit-mods-loading = טוען תוספים…

edit-mods-empty = אין מודים מותקנים — השתמש ב"הוסף מוד" כדי לבחור קבצי .jar, או ב"קבל עוד מודים".

edit-add-mod = הוסף מוד

edit-open-mods = פתח את תיקיית Mods

edit-open-mods-title = פותח את תיקיית המודלים של המופע

edit-worlds = עולמות

edit-worlds-title = עולמות

edit-worlds-desc = עולמות לשחקן יחיד ב-Minecraft/קובצי שמירה. הגיבויים הם קבצי ZIP הנמצאים בתיקיית הגיבויים של המכונה הווירטואלית.

worlds-installed = עולמות ({ $count })

worlds-launch = הפעל

worlds-launch-title = מפעיל את המשחק ישירות בכתובת { $name }

worlds-backup = גיבוי

worlds-backup-title = מעביר { $name } לתיקיית הגיבויים

worlds-backup-done = גיבוי { $name } → { $path }

worlds-loading = טעינת עולמות…

worlds-empty = עדיין אין עולמות — צור עולם במשחק והוא יופיע כאן.

worlds-backups = גיבויים ({ $count })

worlds-backups-empty = עדיין אין גיבויים — השתמש ב-Backup כדי לדחוס עולם לקובץ ZIP.

worlds-open-backups = פתח את תיקיית הגיבויים

worlds-open-backups-title = פותח את תיקיית הגיבויים של המופע

worlds-restore-title = משחזר את העולם הנמצא בתוך { $name } חזרה לתיקיית השמירות

worlds-restore-confirm-title = האם לשחזר גיבוי זה?

worlds-restore-confirm = שחזור העולם הנמצא בתוך { $name } מחליף את תיקיית העולם הנוכחית בעלת אותו שם. המשחק לא אמור לפעול.

worlds-restore-done = שוחזר העולם מ-{ $name }.

edit-resourcepacks = חבילות משאבים

edit-resourcepacks-title = חבילות משאבים

edit-resourcepacks-desc = ארכיון החבילות בתיקייה minecraft/resourcepacks, מהחדש ביותר תחילה.

edit-shaderpacks = חבילות שיידרים

edit-shaderpacks-title = חבילות שיידרים

edit-shaderpacks-desc = ארכיוני שיידרים בתיקייה minecraft/shaderpacks, מהחדש ביותר תחילה.

packs-installed = מותקן ({ $count })

packs-loading = טוען חבילות…

packs-empty = עדיין אין חבילות — הורידו אחת מ-Modrinth או ייבאו קובץ .zip.

packs-browse-packs = עיון בחבילות משאבים ב-Modrinth

packs-browse-shaders = עיין בחבילות שיידרים ב-Modrinth

packs-browse-title = מחפש ב-Modrinth חבילות התואמות לבנייה זו

packs-add = ייבא קובץ .zip…

packs-add-title = בחר ארכיונים של חבילות לייבוא

packs-open-packs = פתח את תיקיית חבילות המשאבים

packs-open-packs-title = פותח את התיקייה resourcepacks

packs-open-shaders = פתח את תיקיית חבילות השיידרים

packs-open-shaders-title = פותח את התיקייה shaderpacks

packs-download = הורדה

packs-download-title = מוריד את החבילה שנבחרה לתיקיית החבילות

packs-downloaded = הורדתי { $name }.

packs-delete-confirm-title = למחוק את החבילה הזו?

packs-delete-confirm = מסיר את { $name } מתיקיית ה-packs לצמיתות.

packs-fonts-confirm-title = חבילת המשאבים מכילה גופנים

packs-fonts-confirm =
    { $name } contains { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.

packs-fonts-confirm-action = לייבא בכל מקרה

packs-fonts-cancelled = היבוא בוטל: { $name } מכיל גופנים ולכן לא הועתק.

screenshots-copy-image = העתק תמונה

screenshots-copy-path = העתק נתיב

screenshots-copied-image = התמונה הועתקה ללוח.

screenshots-copied-path = הנתיב הועתק ללוח.

screenshots-open-folder = פתח תיקייה

screenshots-copy-image-error = צילום המסך עדיין לא נטען.

screenshots-preview-unavailable = תצוגה מקדימה אינה זמינה

logs-copy-log = יומן העתקות

logs-copied-log = היומן הועתק ללוח.

logs-empty-content = (קובץ יומן ריק)

logs-select-hint = בחר יומן או דוח תקלה כדי להציג את תוכנו.

screenshots-delete-confirm-title = למחוק את צילום המסך הזה?

screenshots-delete-confirm = מסיר את { $name } מתיקיית צילומי המסך לצמיתות.

screenshots-deleted = צילום המסך נמחק.

edit-screenshots-title = צילומי מסך

edit-screenshots-desc = כל קבצי ה-PNG בתיקייה minecraft/screenshots, מהחדש ביותר תחילה.

edit-screenshots-loading = טוען צילומי מסך…

edit-screenshots-empty = עדיין אין צילומי מסך — לחץ על F2 במשחק כדי לצלם אחד.

edit-open-screenshots = פתח את תיקיית צילומי המסך

edit-open-screenshots-title = פותח את תיקיית צילומי המסך

edit-logs-title = יומנים

edit-logs-desc = קובצי יומן בתיקייה minecraft/logs, מהחדש ביותר תחילה. פלט המשחק בזמן אמת מוצג במגירת הקונסולה.

edit-logs-loading = טעינת יומנים…

edit-logs-empty = עדיין אין קבצי יומן — היומנים מופיעים לאחר ההפעלה הראשונה.

edit-open-log-title = פותח את קובץ היומן הזה

edit-open-console = פתח את המסוף

edit-open-logs = פתח את תיקיית היומנים

edit-open-logs-title = פותח את תיקיית היומנים

edit-open-crash-reports = דוחות תאונות

edit-open-crash-reports-title = פותח את התיקייה 'crash-reports'

edit-settings-title = הגדרות מופע

edit-settings-desc = פריסת הנתונים בדיסק של מופע זה.

edit-name = שם המופע

edit-name-desc = שם התצוגה המופיע ברחבי הטבלה ובחלונית ההקשר; מזהה התיקייה נשאר ללא שינוי.

edit-game-folder = תיקיית המשחק: { $path }

edit-mods-folder = תיקיית Mods: { $path }

edit-icon-title = סמל מופע

edit-icon-desc = בחר סמל משגר מתוך החבילה, Twemoji או תמונה מותאמת אישית.

edit-change-icon = החלף סמל…

edit-export-title = ייצוא

edit-export-desc = קובץ .zip שומר על כל קובץ כפי שהוא. קובץ .twpack הוא חבילת 7z המכילה מודים, קבצי תצורה, חבילות משאבים וחבילות שיידרים — יומנים, דוחות קריסה וקבצים מקוריים אינם נכללים.

edit-export-zip = ייצא קובץ .zip

edit-export-twpack = ייצא קובץ .twpack

edit-cleanroom-title = אזהרה (למשתמשים מתקדמים)

edit-cleanroom-body = CleanroomMC פועל בגרסה 1.12.2 על Java עדכנית (21 ומעלה). אל תשתמשו בו אלא אם כן אתם מבינים כיצד הוא פועל — הוא נוטה לקרוס ורק חלק מצומצם מהמודלים של Forge תומכים בו.

edit-future = שינוי שמות, החלפת מטעין והחלפות Java לכל מופע יכללו באבן דרך מאוחרת יותר; השתמשו בלוח ההקשר עבור קבוצות והעתקים.

edit-assist-missing =
    { $mods } { $count ->
        [one] הוא
       *[other] הם
    } עדיין לא מותקנים — מומלצים לפרופיל הנגישות שלך. התלות הנדרשות (למשל, Fabric API) מותקנות באופן אוטומטי.

edit-assist-install = התקן את תוספי הנגישות המומלצים

edit-assist-installing = התקנת ה-…

edit-assist-installed = התקנתי תוספים לשיפור הנגישות.

## New instance wizard

wizard-type-releases = הודעות לעיתונות

wizard-type-snapshots = תמונות

wizard-type-betas = גרסאות בטא

wizard-type-alphas = אלפא

wizard-type-experiments = ניסויים

wizard-loader-none = אין

wizard-choose-icon = בחר סמל של מופע

wizard-change = שינוי

wizard-icon = סמל

wizard-instance-name-version = שם המופע ({ $version })

wizard-instance-name = שם המופע

wizard-group = קבוצה

wizard-no-group = אין קבוצה

wizard-loading-versions = טוען את רשימת הגרסאות…

wizard-retry = נסה שוב

wizard-type-release = הודעה לעיתונות

wizard-type-snapshot = תמונת מצב

wizard-type-beta = בטא

wizard-type-alpha = אלפא

wizard-type-experiment = ניסוי

wizard-version = גרסה

wizard-released = פורסם

wizard-type = סוג

wizard-latest = העדכני ביותר

wizard-no-versions = אין גרסאות העונות על תנאי הסינון הללו.

wizard-search = חפש גרסאות…

wizard-shown = { $count } מוצג

wizard-types = סוגים

wizard-mod-loader = מטעין מודים

wizard-unsupported = מטעין המוד הזה עדיין אינו נתמך.

wizard-no-loader = לא נבחר מטעין מודולים.

wizard-horizon-note = מנוע Rust מקורי: מפעיל עולמות "ונילה" ללא Java, תוך שימוש בחנות הנכסים המאושרת. יש להגדיר את נתיב הקובץ הבינארי של Horizon בתפריט "הגדרות" > "מנוע Horizon" לפני ההפעלה הראשונה.

wizard-cleanroom-title = אזהרה (למשתמשים מתקדמים)

wizard-cleanroom-body = CleanroomMC פועל בגרסה 1.12.2 על Java עדכנית (21 ומעלה). אל תשתמשו בו אלא אם כן אתם מבינים כיצד הוא פועל — הוא נוטה לקרוס ורק חלק מצומצם מהמודלים של Forge תומכים בו.

wizard-cleanroom-version = Cleanroom תומך אך ורק בגרסת Minecraft 1.12.2 — בחר בגרסה זו כדי להמשיך.

wizard-legacy-warning = Fabric Legacy מיועד ל-Minecraft { $version } ולגרסאות ישנות יותר; בגרסאות חדשות יותר יש להשתמש ב-Fabric הרגיל.

wizard-legacy-recommended = Minecraft { $version } קדם ל-Fabric המודרני — Legacy Fabric הוא המטען המומלץ עבורו.

wizard-blind-notice = הודעה בנוגע למצב עיוור: ל-Narrator המובנה ב-Minecraft Vanilla אין תמיכה בניווט בעולם תלת-ממדי ובבדיקת בלוקים. אנו ממליצים בחום לבחור ב-Fabric או ב-Quilt עם Minecraft Access.

wizard-a11y-mods = תוספים לשיפור הנגישות

wizard-a11y-installed = מותקן מיד לאחר יצירת המופע.

wizard-a11y-qfapi = התלות נפתרות באמצעות QFAPI.

wizard-loader-version = גרסת ה-Loader

wizard-loading-builds = טעינת גרסאות…

wizard-build-placeholder = גרסה (ריק = הגרסה היציבה העדכנית ביותר)

wizard-build-unavailable = רשימת הגרסאות אינה זמינה — הזן גרסה.

wizard-latest-stable = הגרסה היציבה האחרונה

wizard-unstable = (לא יציב)

wizard-help = עזרה

wizard-help-title = פותח את קובץ ה-README של הפרויקט

wizard-selected = מינקראפט נבחר { $version }

wizard-pick = בחר גרסה כדי להמשיך

wizard-create-title = יצירת המופע

wizard-creating = יצירת קובץ `… `

wizard-warning-icon = נוצר מופע, אך לא ניתן היה להחיל את הסמל: { $error }

wizard-warning-group = נוצר מופע, אך לא ניתן היה להגדיר את הקבוצה: { $error }

wizard-warning-group-append = לא ניתן היה להגדיר את הקבוצה: { $error }

wizard-warning-mod = נוצר מופע, אך לא ניתן היה להתקין את { $mod }: { $error }

wizard-warning-mod-append = { $mod } לא ניתן להתקין: { $error }

wizard-platforms-aria = מקורות מופעים

wizard-custom = מותאם אישית

wizard-import = ייבוא

wizard-import-title = ייבוא ארכיון מופע

wizard-import-filter = ארכיוני מופעים

wizard-import-note = בדוק קובץ .zip של Prism/MultiMC או CurseForge, או קובץ .mrpack / .twpack, ולאחר מכן בחר את שם האינסטנס והקבוצה.

wizard-import-url = נתיב הארכיון או כתובת ה-URL

wizard-import-inspect = לבדוק

wizard-import-inspecting = בדיקת האתר…

wizard-import-browse = עיין באתר…

wizard-import-source-required = בחר ארכיון או הדבק תחילה כתובת URL.

wizard-import-preview-hint = בדוק ארכיון כדי לקבל תצוגה מקדימה של הפורמט שלו, גרסת Minecraft ומטעין המודולים.

wizard-import-format-prism = Prism / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = מודרינת'

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = וניל

wizard-import-loader-fabric = בד

wizard-import-loader-quilt = שמיכת טלאים

wizard-import-loader-forge = פורג'

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = בד מסורתי

wizard-import-loader-cleanroom = חדר נקי

wizard-import-loader-horizon = Horizon

wizard-import-entries = { $count } קבצים

wizard-import-overrides = { $count } עוקף

wizard-import-missing-title = תוספים שדורשים הורדה ידנית

wizard-import-missing-hint = לא הוגדר מפתח API של CurseForge, או שהיוצר חוסם הורדות מצד שלישי. פתח כל פרויקט בדפדפן שלך והעבר את קבצי ה-jar לתיקיית ה-mods של האינסטנס.

wizard-import-open-mod = פתח פרויקט { $id }

wizard-import-required = חובה

wizard-import-success = "{ $name }" יובא.

wizard-import-missing-status = { $count } עדיין יש להוריד את המוד(ים) באופן ידני.

wizard-import-finish = סיום

wizard-import-install = ייבוא מופע

wizard-import-installing = ייבוא ה-…

wizard-coming-soon = בקרוב

wizard-soon = בקרוב

wizard-refresh = רענן

wizard-refresh-versions-title = רענן את רשימת הגרסאות של Minecraft

wizard-refresh-loaders-title = טען מחדש את הגרסאות של מטעין המודולים

wizard-loader-none-label = אין

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horizon (Rust)

wizard-unsupported-short = לא נתמך

assist-minecraft-access-hint = ליבה: תוכנת קריאת מסך וניווט מרחבי בתלת-ממד

assist-sound-physics-hint = אופציונלי: אקוסטיקה מרחבית והדים כיווניים

assist-echosight-hint = מכ"ם קול כיווני וכתוביות בעדיפות

assist-subtitles-hint = סמני כיווניות לכתוביות בתוך העולם הווירטואלי

assist-visible-sound-hint = נקודות בולטות בתחום הצלילים של בלוקים/ישויות בעולם המשחק

assist-soundsight-hint = טבעת אזהרה חזותית וכתוביות משופרות

## Modrinth browser

modrinth-title = עיון והורדת מודים

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }

modrinth-categories = קטגוריות

modrinth-sort = מיון

modrinth-sort-relevance = רלוונטיות

modrinth-sort-downloads = הנפוצים ביותר להורדה

modrinth-sort-updated = עודכן לאחרונה

modrinth-sort-newest = החדש ביותר

modrinth-search = חפש מודים של Modrinth ב-…

browser-search-modrinth-mod = חפש מודים של Modrinth ב-…

browser-search-modrinth-resourcepack = חפש חבילות משאבים של Modrinth…

browser-search-modrinth-shader = חפש שדרים של Modrinth…

browser-search-curseforge-mod = חפש תוספים ב-CurseForge…

browser-search-curseforge-resourcepack = חפש חבילות משאבים ב-CurseForge…

browser-search-curseforge-shader = חפש שדרים ב-CurseForge…

modrinth-searching = חיפוש ב-Modrinth…

modrinth-type-to-search = הקלד כדי לחפש.

modrinth-no-results = אין תוספים ל-MC { $version }{ $loader } שמתאימים ל-“{ $query }”.

modrinth-installed = מותקן

modrinth-queued = בתור

modrinth-by = מאת { $author } · { $downloads } הורדות

modrinth-by-author = מאת { $author }

modrinth-download-count = { $downloads } הורדות

modrinth-unknown-author = לא ידוע

modrinth-select = בחר מוד כדי לבחון אותו.

modrinth-version = גרסה

modrinth-loading-versions = טוען גרסאות…

modrinth-latest = העדכני ביותר ({ $version })

modrinth-latest-compatible = הגרסה התואמת העדכנית ביותר

modrinth-no-mods = לא נבחרו תוספים

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } נבחר

modrinth-clear = נקי

modrinth-review = סקירה ואישור…

modrinth-review-title = מפעיל כל מוד שנמצא בתור, יחד עם התלות הנדרשות שלו, לצורך אישור

modrinth-filters = מסננים

modrinth-selected-version = גרסה נבחרת

modrinth-select-for-download = בחר להורדה

modrinth-remove-from-queue = הסר מהתור

curseforge-key-required = החיפוש ב-CurseForge דורש את מפתח ה-API האישי שלך.

curseforge-key-hint = הוסף אותו תחת 'הגדרות' → 'מפתחות API', או התקן את המודלים באופן ידני: הורד את קובץ ה-.jar בדפדפן שלך, ולאחר מכן השתמש באפשרות 'הוסף' בלשונית 'מודלים'.

curseforge-install = התקן

curseforge-installed = התקנתי { $name }.

curseforge-imported = ייבאתי את { $name } לתיקיית ה-mods.

curseforge-blocked = ההורדה נחסמה

curseforge-fallback-title = נדרשת הורדה ידנית

curseforge-fallback-desc = { $name } חסום להפצה ישירה, ולכן תוכנת ההפעלה אינה יכולה להוריד אותו. יש לפתוח אותו בדפדפן כדי להוריד אותו, ולאחר מכן לייבא את קובץ ה-.jar שהורדת.

curseforge-open-browser = פתח בדפדפן

curseforge-import-jar = ייבוא קובץ .jar שהורד…

modrinth-category-optimization = אופטימיזציה

modrinth-category-utility = שירותים

modrinth-category-library = ספרייה

modrinth-category-worldgen = יצירת עולמות

modrinth-category-accessibility = נגישות

modrinth-category-technology = טכנולוגיה

modrinth-category-adventure = הרפתקה

modrinth-category-decoration = קישוט

modrinth-category-mobs = המונים

modrinth-category-equipment = ציוד

modrinth-category-food = אוכל

modrinth-category-storage = אחסון

modrinth-category-transportation = תחבורה

modrinth-category-game-mechanics = מכניקת המשחק

## Mod download review

review-title = אשר את ההורדה

review-desc = אתה עומד להוריד את המודלים הבאים — רק השורות המסומנות בסימון יירדו.

review-resolving = פתרון בעיות במודלים ותלותיהם…

review-mod = Mod

review-version = גרסה

review-file = קובץ

review-source = מקור

review-size = גודל

review-required-by = נדרש על ידי { $mods }

review-already-installed = כבר מותקן

review-selection = הבחירה שלך

review-advisory = הושמט: { $note }

review-empty = התור ריק.

review-downloading =
    Downloading { $count } { $count ->
        [one] file
       *[other] files
    }…

review-will-download = { $selected } מתוך { $total } שורות יירדו

review-back = חזרה

review-confirm = אשר והורד

review-confirm-button = הורדת "… "

review-confirm-title = מוריד כל קובץ שנבדק (מאומת באמצעות SHA-1) לתיקיית המודלים של המופע הזה

review-downloaded =
    Downloaded { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = ההורדה נכשלה: { $error }

## Pack install modals

install-title = התקן את חבילת המודלים

install-reading = חוברת קריאה "… "

install-instance-name = שם המופע

install-busy = התקנת ה-…

install-confirm = התקן את חבילת המודלים

install-title-attr = מרכז את ההורדות וההחלפות של החבילה לתוך מופע חדש

install-files = { $count } קבצים

install-downloaded-title = { $downloads } הורד, { $overrides } קבצי ההחלפה חולצו

install-vanilla = וניל

install-latest-stable = (הגרסה היציבה העדכנית ביותר)

twpack-title = ייבוא קובץ .twpack

twpack-reading = חוברת קריאה "… "

twpack-desc = החבילה כוללת מודים, קבצי תצורה, חבילות משאבים וחבילות שיידרים — אך לעולם לא יומנים, דוחות קריסה או קבצים מקוריים. כל נתיב ארכיון נבדק לפני החילוץ.

twpack-import-busy = ייבוא ה-…

twpack-import = ייבוא קובץ .twpack

twpack-import-title = בודק את תקינותו של כל נתיב ארכיון, ולאחר מכן מחלץ את התוכן לתוך מופע חדש

twpack-entries = { $count } רשומות

## Icon picker

icons-title = סמל מופע

icons-close = סגור

icons-close-aria = סגור את בורר הסמלים

icons-sources-aria = מקורות הסמלים

icons-tab-prism = Prism / Freesm

icons-tab-legacy = קלאסי (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = תמונה מותאמת אישית…

icons-choose-aria = בחר סמל של מופע

icons-custom-desc = בחר קובץ PNG, JPG, SVG, WEBP או ICO מהדיסק. הקובץ מועתק לספריית המופע, כך שהמופע נשאר עצמאי.

icons-copying = העתקת…

icons-choose-file = בחר קובץ…

## Accent picker

accent-builtin = מובנה

accent-preset-title = { $name } הדגשה

accent-preset-aria = { $name } צבע הדגשה

accent-custom = צבע הדגשה מותאם אישית

accent-hex = ערך הקסדצימלי של הצבע

accent-invalid = הקסדצימלי לא חוקי

accent-live = תצוגה מקדימה בזמן אמת

## 3D skin viewer

skin-3d-unavailable = תצוגה מקדימה בתלת-ממד אינה זמינה

skin-outer-toggle = להחליף בין שכבת החיצונית של הכובע/המעיל

skin-outer = שכבה חיצונית: { $state }

## Servers

servers-title = שרתים ו-P2P

servers-new = שרת חדש

servers-scanning = סריקת שרתים…

servers-empty-title = עדיין אין שרתים מקומיים

servers-empty-body = צרו אחד באמצעות האשף — וניל, נייר, פורפור, בד או PumpkinMC, המובנה ב-Rust.

server-state-running = ריצה

server-state-starting = התחלה

server-state-stopping = עצירה

server-state-stopped = נעצר

server-connect = Minekube Connect

server-tunnel-active = המנהרה פעילה

server-waiting-endpoint = ממתין לנקודת הקצה…

server-offline = לא מקוון

server-copy-share = העתק את הקישור ושתף אותו

server-start-tunnel = התחל להפעיל את המנהרה

server-reinstall-connect = (התקנה מחדש) של תוסף Connect

server-offline-notice = הודעה בנוגע לשרת במצב לא מקוון: כאשר ההגדרה online-mode=false, כל אחד יכול להתחבר באמצעות כל שם משתמש שהוא או לזייף מזהי UUID של מנהל מערכת.

server-install-authme = התקן את AuthMeReloaded (מומלץ לשרתים לא מקוונים)

server-graceful-stop = עצירה חלקה

server-start = התחל

server-restart = הפעלה מחדש

server-open-folder = פתח תיקייה

server-edit-properties = ערוך מאפיינים

server-delete = מחק

server-no-output = עדיין אין פלט — הפעל את השרת.

server-console-running = פקודת קונסולה…

server-console-stopped = הפעל תחילה את השרת

server-props-aria = ערוך את מאפייני השרת

server-props-title = server.properties — { $id }

server-props-saved = ההגדרות נשמרו — יש להפעיל מחדש את השרת כדי להחיל את השינויים.

server-action-failed = פעולת השרת נכשלה

server-save-failed = השמירה נכשלה

server-authme-installed = AuthMeReloaded הותקן בתיקיית plugins/.

server-connect-installed = התוסף Minekube Connect הותקן בתיקיית plugins/.

server-share-copied = הכתובת הועתקה — שלחו אותה לחברים שלכם!

server-share-copy-failed = ההעתקה נכשלה — בחר את הכתובת באופן ידני.

server-delete-title = למחוק את השרת?

server-delete-message = פעולה זו מוחקת את ספריית השרת ואת כל הקבצים הנמצאים בתוכה.

server-created = השרת { $name } נוצר.

server-orphaned-badge = יתום (ריצה)

server-kill-orphaned = הפסקת תהליך יתום

server-connect-status-disabled = נכים

server-connect-instructions = חברים מצטרפים דרך האינטרנט באמצעות כתובת השיתוף בזמן שהשרת פועל — ללא העברת יציאות. הכתובת נראית כך: yourname.connect.minekube.net.

server-connect-enable = הפעל את Connect

server-connect-disable = השבת את החיבור

server-connect-install = התקן תוסף

server-connect-remove = הסר חיבור

server-connect-enabled-toast = Minekube Connect מופעל — התוסף יותקן בהפעלה הבאה של השרת.

server-connect-disabled-toast = Minekube Connect מושבת.

server-connect-removed = התוסף Minekube Connect הוסר.
# server control panel

servers-manage = ניהול

server-tab-console = קונסולה

server-tab-files = קבצים

server-tab-properties = מאפיינים

server-tab-startup = סטארט-אפ

server-tab-backups = גיבויים

server-tab-network = רשת

server-metric-cpu = מעבד

server-metric-memory = זיכרון

server-metric-disk = דיסק

server-metric-uptime = זמן פעילות

server-metric-state = מדינה

server-metric-disk-hint = הגודל הכולל של תיקיית השרת.

server-address-label = כתובת השרת

server-address-copied = כתובת השרת הועתקה.

server-copy-address = העתק את כתובת השרת

server-props-native-hint = שרתים מקוריים שומרים את היציאה שלהם בקובץ Pumpkin.toml — כאן מיושמת רק היציאה של השרת.

server-startup-preview = פקודת הפעלה

server-startup-memory-min = זיכרון מינימלי (MiB)

server-startup-memory-max = זיכרון מרבי (MiB)

server-startup-port = נמל

server-startup-jvm-flags = דגלים מותאמים אישית של ה-JVM

server-startup-jvm-hint = מופרדים ברווחים; מוחדרים לפני דגלי הזיכרון.

server-startup-java = סביבת הרצה של Java

server-startup-java-hint = Blank בוחר את זמן הריצה הטוב ביותר שזוהה באופן אוטומטי עבור גרסת השרת.

server-startup-eula = קבלת הסכם הרישיון למשתמש הקצה (EULA) באופן אוטומטי

server-startup-eula-hint = כותב eula=true בעת ההפעלה; ההגדרה off משאירה את תהליך הקבלה בהמתנה עד שתערוך את הקובץ eula.txt.

server-startup-running-block = עצור את השרת לפני שתערוך את קובץ ההפעלה שלו.

server-startup-saved = ההגדרה נשמרה — תיכנס לתוקף בהפעלה הבאה.

server-files-name = שם

server-files-size = גודל

server-files-modified = ערוך

server-files-new-folder = תיקייה חדשה

server-files-folder-name = שם התיקייה

server-files-folder-created = התיקייה נוצרה.

server-files-upload = העלאת קבצים

server-files-uploaded = { $count } קבצים הועלו.

server-files-archive = ארכיון נבחר

server-files-archived = הועבר לארכיון בכתובת { $name }

server-files-delete-selected = מחק את הנבחרים

server-files-delete-confirm = האם למחוק { $count } את הערכים שנבחרו?

server-files-deleted = { $count } פריט/ים נמחקו.

server-files-not-editable = ניתן לערוך כאן רק קבצי תצורה טקסטואליים — השתמש באפשרות "פתח תיקייה" עבור קבצים אחרים.

server-files-empty = התיקייה הזו ריקה.

server-files-editor-title = עורך טקסט

server-files-unsaved = שינויים שלא נשמרו

server-files-discard = למחוק

server-files-saved = הקובץ נשמר.

server-backups-desc = הגיבויים דוחסים את קבצי ה-world ואת קבצי תצורת הזהויות לתוך תיקיית הגיבויים של השרת.

server-backups-create = יצירת גיבוי

server-backups-created = נוצר

server-backups-created-toast = הגיבוי נוצר.

server-backups-empty = עדיין אין גיבויים.

server-backups-restore = לשחזר גיבוי?

server-backups-restore-confirm = האם לשחזר את { $name } על גבי קבצי השרת הנוכחיים?

server-backups-restored = הגיבוי שוחזר — הפעל מחדש את השרת כדי להחיל את השינויים.

server-backups-delete-confirm = למחוק { $name }?

server-network-connect-desc = Minekube Connect מעניק לשרת זה כתובת שיתוף ציבורית. יש להפעיל את האפשרות הזו באשף היצירה.

## New server wizard

newserver-title = שרת חדש

newserver-aria = שרת חדש

newserver-step1 = בחר את תוכנת השרת.

newserver-checking = בדיקת הגרסאות הזמינות…

newserver-cpu = יעד מעבד המארח: { $target } — גרסאות מקוריות מותאמות אליו ({ $label }).

newserver-step2 = בחר את הגרסה עבור { $software }.

newserver-fetching = מביא גרסאות…

newserver-step3 = שם, יציאה וזיכרון.

newserver-name = שם השרת

newserver-name-placeholder = השרת שלי

newserver-port = נמל

newserver-memory = זיכרון: { $min }-{ $max } MiB

newserver-max-below-min = זיכרון מקסימלי נמוך מהמינימום — הדגל מדלג.

newserver-step4 = מי יכול לגשת לשרת?

newserver-local = מקומי בלבד

newserver-local-desc = רשת מקומית (LAN) ו-localhost — ללא מנהרה.

newserver-connect = הפעל את מנהרת Minekube Connect

newserver-connect-desc = חברים מצטרפים דרך האינטרנט ללא העברת יציאות (connect.minekube.com).

newserver-offline = מצב לא מקוון (online-mode=false)

newserver-offline-desc = מאפשר שימוש בלקוחות פרוצים או של צד שלישי. TwilightMC ממליץ על AuthMeReloaded עבור שרתים אלה.

newserver-offline-warning = הודעה בנוגע לשרת במצב לא מקוון: כאשר ההגדרה online-mode=false, כל אחד יכול להתחבר באמצעות כל שם משתמש שהוא או לזייף מזהי UUID של מנהל מערכת. לאחר מכן, תוכל להתקין את AuthMeReloaded בלחיצה אחת מכרטיס השרת.

newserver-create = יצירת שרת

newserver-creating = יצירת קובץ `… `

newserver-next-networking = הבא: יצירת קשרים

newserver-next = הבא

newserver-back = חזרה

software-paper-note = שרת Bukkit בעל ביצועים גבוהים

software-purpur-note = מזלג מנייר, גמישות מרבית בהתאמה אישית

software-vanilla-note = השרת הרשמי של Mojang

software-fabric-note = מטעין מודים קל משקל

software-pumpkin-note = שרת מקורי רב-תהליכים

software-velocity-note = פרוקסי מודרני (ללא עולם)

software-forge-note = מטעין מודים — מתקין אוטומטי

software-neoforge-note = מטעין מודים, מתקין אוטומטי

software-steel-note = שרת מקומי, הורדה אוטומטית

## BareBones gate

barebones-title = נדרשת תבנית BareBones

barebones-aria = נדרשת תבנית BareBones

barebones-message = CleanroomMC זקוק לתוספים של תבנית BareBones (Cleanroom) (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) כדי לאתחל את גרסה 1.12.2 בבטחה.

barebones-install = התקן מודים בסיסיים מ-Modrinth — אין צורך במפתח

barebones-install-note = Fugue, MixinBooter, ConfigAnytime לגרסה 1.12.2 (Forge)

barebones-import = ייבא את קובץ ה-.zip שהורדת…

barebones-import-note = קובץ ZIP של חבילת CurseForge (manifest.json + overrides/)

barebones-open = פתח את תבנית BareBones ב-CurseForge

barebones-open-note = הורד משם את קובץ ה-zip, ואז ייבא אותו למעלה

barebones-scalar = Scalar Legacy זמין אך ורק ב-CurseForge: ההתקנה בלחיצה אחת מכסה את שלושת האחרות, והמעבר מתבצע גם בלעדיה.

barebones-close = סגור

barebones-launch = השקה 1.12.2

barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = "Scalar Legacy" זמין אך ורק ב-CurseForge ולכן הושמט — ניתן לעמוד בדרישות גם בלעדיו. ייבאו את קובץ ה-zip המלא של BareBones אם אתם מעוניינים בו.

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

barebones-import-filter = חבילת המודלים CurseForge

barebones-import-title = ייבוא קובץ ZIP של חבילת מודים מ-CurseForge

## Install prompts

install-modpack-title = התקן את חבילת המודלים

install-modpack-drop = העלה כאן קובץ בפורמט .mrpack או .twpack

install-modpack-or-paste = או הדבק את הנתיב / כתובת ה-URL שלה כאן למטה

install-modpack-placeholder = C:\downloads\pack.mrpack  |  https://modrinth.com/…

install-modpack-installing = התקנת ה-…

install-modpack-install = התקן את קובץ ה-.mrpack

delete-title = מחק מופע

delete-body = להסיר את { $name } ואת כל קבצי המשחק שלו?

delete-move-trash = העבר לסל האשפה

delete-move-trash-title = מעביר את התיקייה לתיקיית .twilight-trash הנמצאת בסמוך לתיקיית השורש של המופעים

delete-permanently = מחיקה לצמיתות

delete-permanently-title = מסיר את ספריית המופע הזו לצמיתות

prompt-rename-title = שינוי שם של מופע

prompt-rename-message = בחר שם תצוגה חדש עבור { $name }.

prompt-rename-placeholder = שם המופע

prompt-rename-confirm = שינוי שם

dialog-export-instance = ייצוא מופע

dialog-export-twpack = ייצא את המופע כקובץ .twpack

dialog-export-zip = ייצא את המופע כקובץ .zip

filter-zip-archive = ארכיון ZIP

filter-twilight-pack = חבילת "דמדומים"

filter-images = תמונות

filter-mods = מודלים

edit-add-mods-title = הוסף תוספים

dev-warning-banner = לא נתמך / מצב מפתח: גרסאות מפתח לא חתומות, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, והאפשרות --developer-single-player אינן נתמכות ועלולות לפגוע בעולמות או לשבש קבצי שמירה.

dev-copy-command-unredacted = העתק את פקודת ההפעלה ללא צנזורה (מכילה אסימונים)

dev-copied-command-unredacted = הועתק פקודת השיגור ללא צנזורה — יש לשמור על סודיות.

dev-unredacted-warning = פקודה זו מכילה אסימוני הפעלה פעילים. העתק אותה אך ורק לצורך ניפוי באגים מקומי, ואל תשתף אותה לעולם.

dev-provenance = מקור

settings-dev-horizon = דגלי מפתחי Horizon

settings-dev-horizon-desc = דגלים אלה משפיעים אך ורק על הפעלות של Horizon (ב-Rust מקורי), ומוזנים רק כאשר מצב המפתחים מופעל.

settings-dev-horizon-offline = הגדר את HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (הידור מקוד מקור / ללא חתימה)

settings-dev-horizon-single-player = Pass --developer-single-player

settings-dev-horizon-allow-unsigned = אפשר קבצי בינאריים של Horizon שנבנו מקוד מקור, ללא חתימה או מקומיים

settings-dev-rss = תהליך המשגר RSS

settings-dev-cas-blobs = כתמי CAS

settings-dev-cas-size = גודל CAS

settings-dev-last-launch = שלבי השיגור האחרונים

settings-dev-phase-preflight = בדיקה מקדימה

settings-dev-phase-assets = נכסים

settings-dev-phase-natives = ילידים

settings-dev-phase-spawn = ספאוון

settings-dev-phase-total = סה"כ

settings-dev-ms = { $value } ms

settings-dev-no-launch = עדיין לא נמדד שום שיגור.

settings-dev-history = היסטוריית ההשקות של המפתחים

settings-dev-history-desc = יומן מקור מוגבל עבור הפעלות שבוצעו במצב מפתח.

settings-dev-history-clear = נקה את ההיסטוריה

settings-dev-history-clear-confirm = למחוק את כל ההשקות של המפתחים שנרשמו?

settings-dev-history-cleared = היסטוריית ההשקות של המפתח נמחקה.

settings-dev-history-empty = לא נרשמו השקות של מפתחים.

settings-dev-history-flags = דגלים

settings-dev-config-redacted = מפתחות ו-tokens רגישים מוסתרים באופן אוטומטי.

dev-mode-tap-hint = הקש על { $remaining } מספר פעמים נוספות כדי לבטל את נעילת מצב המפתחים.

dev-mode-disabled = מצב מפתח מושבת.

dev-mode-active = מצב מפתח

dev-mode-badge = מפתח

settings-dev-master = הפעל את מצב מפתח האפליקציות

settings-dev-master-desc = מתג ראשי לאבחון, דגלי ניפוי באגים ומקור המפתחים ב-Horizon. כיבויו מסתיר באופן מיידי את כל כלי המפתחים.

about-brand-title = TwilightMC { $channel } v{ $version }

about-workspace = סביבת עבודה v{ $version }

about-host = מארח { $os } / { $arch }

about-updates-title = עדכונים

about-updates-desc = ההחלטות לגבי עדכונים הן תמיד בידיך: TwilightMC לעולם לא מבצע סקירה של השרת ברקע או מתקין דבר כלשהו ללא לחיצה מצדך.

about-updates-deferred = כפתור "בדוק אם יש עדכונים" ידני, המותאם לערוצים, נכלל בתוכנית העבודה לקראת גרסת הבטא. עד אז, השתמשו בדף הגרסאות כדי לעיין בתגיות ובסכומי הבדיקה.

about-update-channel = ערוץ עדכונים

about-update-check = בדוק אם יש עדכונים

about-update-checking = בדיקת המהדורות ב-GitHub…

about-update-current = הגרסה הנוכחית: { $version }

about-update-latest = העדכונים האחרונים ב-{ $channel }: { $tag }

about-update-newer = קיימת גרסה חדשה יותר.

about-update-current-ok = אתה מעודכן בערוץ זה.

about-update-open = פתח את דף ההודעה לעיתונות

about-update-notes = הערות למשתמשים

about-update-error = בדיקת העדכונים נכשלה: { $error }

about-update-checksums = יש לאמת את הקובץ checksums.sha256 לפני הפעלת כל גרסה שהורדת.

about-channels-title = סקירה כללית על הערוץ

about-channel-stable = יציב

about-channel-stable-desc = גרסאות הנתמכות במלואן; תיקוני באגים משולבים רק בגרסה המשנית היציבה העדכנית ביותר.

about-channel-star = כוכב (בטא)

about-channel-star-desc = הקפאת גרסה עם כל התכונות מהענף "beta"; רק תיקוני באגים ושיפורים קוסמטיים יוכנסו אליה.

about-channel-bolide = בוליד (אלפא)

about-channel-bolide-desc = גרסאות תצוגה מקדימה המתעדכנות במהירות; הפורמטים והדגלים עשויים להשתנות בין הגרסאות.

about-channel-snapshot = תמונת מצב

about-channel-snapshot-desc = גרסה מתעדכנת באופן רציף מהענף הראשי, מוחלפת בכל דחיפה; לעולם לא מתוקנת.

about-ecosystem-title = מערכת אקולוגית ותמיכה

about-link-issues = דווח על באג

about-link-crowdin = תרגומים ב-Crowdin

about-link-cas = twilight-cas באתר crates.io

about-link-discord = קהילת Discord

about-support-title = תמיכה מרצון

about-support-desc = TwilightMC הוא שירות חינמי, ללא פרסומות וללא נתוני טלמטריה: פריטי קוסמטיקה אינם נמכרים לעולם. התרומות ב-Ko-fi הן מרצון ומשמשות למימון עלויות חתימת הקוד בעתיד.

about-security-title = אבטחה ורישוי

about-security-desc = הקבצים הבינאריים הם ללא סימן. יש לאמת את ההורדות באמצעות checksums.sha256 ולשחזר אותן מתוך זרימות העבודה הציבוריות של GitHub Actions לפני ההפעלה.

about-license-desc = רישוי רב-שכבתי: חבילות השירות (כולל twilight-cas) כפופות לרישיון Apache-2.0; חבילות המשגר והאפליקציה כפופות לרישיון AGPL-3.0 או גרסה מאוחרת יותר.

about-credits-desc = קרדיטים: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin ו-Twitter Twemoji (CC-BY 4.0); תודה ל-cheryy_on_top ול-mimoji על ההשראה בנושא נגישות לעיוורים ולחירשים.

about-credits-discord = דיסקורד של Sabatank

## Java auto-download

settings-java-autodownload-title = הורדה אוטומטית של Java

settings-java-autodownload-desc = הורד JDK/JRE מאומת מספקים רשמיים אל התיקייה "Java Runtimes" שהוגדרה. סכומי הבדיקה שפורסמו נבדקים לפני החילוץ.

java-download-major = גרסת Java

java-download-action = הורדה והתקנה

java-download-working = הורדת Java { $major }.

java-download-done = Java מותקן { $major }: { $path }

java-download-error = ההורדה נכשלה: { $error }

## Launcher Home

settings-crash-title = דיווחים אנונימיים על תקלות

settings-crash-desc = מוגדר ככבוי כברירת מחדל. לא נאסף או נשלח דבר ברקע. במקרה של קריסה, נפתחת תצוגה מקדימה של הדוח המעובד, ואתה מחליט אם להעתיק אותו, לפתוח כרטיס תקלה או לשלוח אותו.

settings-crash-enabled = הפעל תצוגה מקדימה של דוחות קריסה

settings-crash-prompt = יש לשאול לפני שליחת דוח תקלה

settings-crash-endpoint = נקודת קצה של הדוח

settings-crash-endpoint-hint = נקודת קצה HTTPS אופציונלית המשמשת את כפתור 'שלח'.

settings-crash-saved = הגדרות דוח התאונה נשמרו.

crash-title = דוח תקלה (אנונימי)

crash-warning = בדוק כל שורה מהרשומות שלהלן. שום דבר לא יישלח אלא אם תלחץ על "שלח".

crash-no-endpoint = לא הוגדר יעד — העתק את הדוח או פתח בקשה במקום זאת.

crash-disable = אל תשאל שוב

crash-copy = העתק את הדוח

crash-copied = הועתק ללוח.

crash-issues = מערכת מעקב אחר תקלות פתוחה

crash-send = שלח דוח

## Developer debug protocol

crash-sending = שליחת…

crash-sent = הדו"ח נשלח.

crash-error = השיגור נכשל: { $error }

crash-close = סגור

header-back-home = חזרה לדף הבית

nav-back-home-title = חזרה לדף הבית

client-oneclient-attribution = חבילת מודים קהילתית מאת Polyfrost • נלקחה מ-Modrinth

client-oneclient-attribution-polyfrost = חבילת מודים קהילתית מאת Polyfrost • נלקחה מ-CDN של Polyfrost

client-oneclient-mc-version = גרסת Minecraft

client-oneclient-fetching = הבאת גרסאות OneClient…

client-oneclient-fetching-detail = קריאת הקטלוג החתום של Modrinth

client-oneclient-refresh = רענן את קטלוג OneClient

client-oneclient-empty = כרגע אין גרסאות של OneClient זמינות.

client-oneclient-install = התקנה והפעלה

client-oneclient-installing = התקנת ה-…

client-oneclient-update = עדכון והשקה

client-oneclient-installed = התקנתי { $name }

client-twilightmc-client-title = חבילת מודים ללקוח TwilightMC

client-twilightmc-client-desc = חבילת אופטימיזציה ו-HUD רשמית של Vanilla+

client-twilightmc-client-coming-soon = בקרוב

## Accounts

settings-wallpaper = טפט

settings-wallpaper-desc = הצג רקע מאחורי המשגר: בחר סצנה כלולה בחבילה או השתמש בתמונה משלך.

settings-wallpaper-none = ללא טפט

settings-wallpaper-custom = תמונה מותאמת אישית

settings-wallpaper-choose-image = בחר תמונה

settings-wallpaper-remove = הסרת טפט

settings-wallpaper-dim = עוצמת השכבה העליונה

settings-wallpaper-blur = טשטוש

settings-wallpaper-preset-aurora = אורורה

settings-wallpaper-preset-dusk = שקיעה

settings-wallpaper-preset-ocean = אוקיינוס

settings-wallpaper-preset-forest = יער

settings-emoji-pack = חבילת אמוג'י

settings-emoji-pack-desc = הגרפיקה המשמשת לאמוג'ים ברחבי המשגר. סמלים חסרים מוחלפים ב-Twemoji.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = איור בטוויטר · ברירת המחדל

emoji-pack-noto = אמוג'י בצבע נוטו

emoji-pack-hint-noto = יצירות אמנות של גוגל · צבע שטוח

emoji-pack-fluent-3d = Fluent 3D

emoji-pack-hint-fluent-3d = איור של מיקרוסופט · תלת-ממד מבריק

emoji-pack-fluent-color = צבע שוטף

emoji-pack-hint-fluent-color = גרפיקה של מיקרוסופט · צבע שטוח

emoji-pack-fluent-flat = דירה מרווחת

emoji-pack-hint-fluent-flat = גרפיקה של מיקרוסופט · מינימליסטית ושטוחה

emoji-pack-fluent-high-contrast = גופן "Fluent" בניגודיות גבוהה

emoji-pack-hint-fluent-high-contrast = גרפיקה של מיקרוסופט · ניגודיות בולטת

cas-stats-reflinks = קישורים: { $count }

cas-stats-hardlinks = קישורים קשיחים: { $count }

cas-stats-junctions = צמתים: { $count }

cas-stats-symlinks = קישורים סימליים: { $count }

cas-stats-copies = עותקים: { $count }

server-tab-overview = סקירה כללית

server-tab-analytics = ניתוח נתונים

server-tab-filesystem = מערכת הקבצים

server-tab-snapshots = תמונות

server-tab-schedules = לוחות זמנים

server-tab-resources = משאבים

server-tab-settings = הגדרות

server-tab-activity = פעילות

server-overview-loader = מטעין

server-overview-software = תוכנה

server-overview-version = גרסה

server-overview-java = סביבת הרצה של Java

server-overview-java-auto = זוהה אוטומטית

server-overview-port = נמל

server-overview-disk-of = של { $total }

server-overview-recent = פעילות אחרונה

server-overview-no-activity = עדיין לא נרשמה פעילות.

server-analytics-desc = דוגמאות בזמן אמת בזמן שהשרת פועל; ההיסטוריה נשמרת עבור הפעלה זו.

server-analytics-cpu = מעבד

server-analytics-memory = זיכרון (MiB)

server-analytics-disk = דיסק

server-analytics-uptime = זמן פעילות

server-analytics-samples = { $count } דוגמאות

server-analytics-avg = ממוצע

server-analytics-peak = שיא

server-analytics-session = מפגש

server-analytics-empty-title = עדיין אין דוגמאות

server-analytics-empty = הפעל את השרת כדי לאסוף דגימות בזמן אמת של המעבד, הזיכרון, הדיסק וזמן הפעילות.

server-snapshots-desc = תמונות מצב קלות משקל של `snapshots/` המציינות נקודת זמן ספציפית (גרסה, גודל, חותמת זמן, הערה, הבדלים); נבדלות מ-`backups/`.

server-snapshots-create = יצירת תמונת מצב

server-snapshots-created-toast = נוצרה תמונת מצב.

server-snapshots-empty = עדיין אין תמונות.

server-snapshots-restore = לשחזר תמונת מצב?

server-snapshots-restore-confirm = האם לשחזר את { $name } על גבי קבצי השרת הנוכחיים?

server-snapshots-restored = התמונת מצב שוחזרה — הפעל מחדש את השרת כדי להחיל את השינויים.

server-snapshots-delete-confirm = למחוק { $name }?

server-schedules-desc = משימות חוזרות שהמשגר מבצע בזמן שהשרת פועל.

server-schedules-add = הוסף לוח זמנים

server-schedules-empty = עדיין אין לוחות זמנים.

server-schedules-action = פעולה

server-schedules-command = שלח פקודה לקונסולה

server-schedules-snapshot = יצירת תמונת מצב

server-schedules-restart = הפעל מחדש את השרת

server-schedules-command-label = פקודה בקונסולה

server-schedules-interval = כל (שניות)

server-schedules-interval-hint = לפחות 10 שניות.

server-schedules-enabled = מופעל

server-schedules-run-now = הפעל עכשיו

server-schedules-executed = הלו"ז בוצע.

server-schedules-created = הוספה לוח זמנים.

server-schedules-deleted = לוח הזמנים הוסר.

server-schedules-needs-command = הזן את הפקודה שיש לשלוח לקונסולה.

server-schedules-never = לעולם לא

server-schedules-on = ב-

server-schedules-off = כבוי

server-schedules-toggle = הצג/הסתר לוח זמנים זה

server-schedules-delete-confirm = האם למחוק את לוח הזמנים { $action }?

server-schedules-col-action = פעולה

server-schedules-col-interval = מרווח

server-schedules-col-last = הריצה האחרונה

server-schedules-col-state = מדינה

server-schedules-interval-value = { $secs }s

server-schedules-running-only = המשימות המתוזמנות פועלות רק בזמן שהשרת פועל.

server-resources-desc = תצורת השרת הוויזואלית והתוספים/המודולים המותקנים.

server-resources-config = תצורת השרת

server-resources-port = נמל

server-resources-max-players = מספר השחקנים המרבי

server-resources-motd = MOTD

server-resources-difficulty = רמת קושי

server-resources-gamemode = מצב משחק

server-resources-online-mode = מצב מקוון

server-resources-online-hint = המצב המקוון דוחה לקוחות שלא עברו אימות. כדי להשבית אותו יש צורך ב-AuthMeReloaded.

server-resources-saved = ההגדרות נשמרו — הפעל מחדש את השרת כדי להחיל את השינויים.

server-resources-content = תוספים ומודלים

server-resources-content-empty = עדיין לא הותקנו קבצי .jar.

server-resources-content-hint = הפעל או השבת קובץ JAR כדי להפעיל או להשבית אותו; ייבא קבצי JAR אמיתיים כדי להוסיף תוכן.

server-resources-import = ייבוא קובץ .jar

server-resources-imported = { $count } קובץ/קבצי jar יובאו.

server-resources-enabled = מופעל

server-resources-disabled = נכים

server-resources-folder = תיקייה

server-settings-identity = זהות השרת

server-settings-name = שם השרת

server-settings-name-hint = שינוי השם כרוך בהעברת תיקיית השרת — יש לעצור את השרת תחילה.

server-settings-rename = שינוי שם

server-settings-renamed = שם השרת שונה.

server-settings-maintenance = תחזוקה

server-settings-auto-eula = קבלת הסכם הרישיון למשתמש הקצה (EULA) באופן אוטומטי

server-settings-auto-eula-hint = כותב eula=true בכל הפעלה.

server-settings-orphan-none = אין תהליכים יתומים.

server-settings-orphan-clean = ניקוי יתומים

server-settings-danger = אזור מסוכן

server-settings-delete-hint = מסיר את ספריית השרת ואת כל הקבצים שבתוכה.

server-activity-desc = יומן ביקורת קבוע של פעולות המשגר עבור שרת זה (200 הרשומות האחרונות).

server-activity-empty = עדיין לא נרשמה פעילות.

server-activity-col-time = זמן

server-activity-col-event = אירוע

server-activity-col-detail = פרטים

server-activity-refresh = רענן

server-activity-started = השרת הושק

server-activity-stopped = השרת הופסק

server-activity-killed = השרת הושבת

server-activity-orphan_cleaned = "יתום" נוקה

server-activity-command = הפקודה נשלחה

server-activity-snapshot_created = נוצרה תמונת מצב

server-activity-snapshot_restored = התמונה שוחזרה

server-activity-file_modified = הקובץ שונה

server-activity-file_uploaded = הקובץ הועלה

server-activity-schedule_executed = לוח הזמנים בוצע

server-activity-schedule_failed = הלו"ז נכשל

server-activity-renamed = השרת שונה שמו

server-activity-eula = הגדרת הסכם הרישיון למשתמש הקצה (EULA) שונתה

about-link-tangled = מראה סבוכה (לקריאה בלבד)

about-credits-emoji = איורי אמוג'י: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) ו-Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = הורדה אוטומטית של Java...

java-download-vendor = ספק

java-download-image-type = סוג החבילה

nav-home = דף הבית

page-home-title = דף הבית

page-home-subtitle = הספרייה שלך במבט אחד

home-eyebrow = TwilightMC Launcher

home-welcome = ברוך שובך, { $name }

home-welcome-guest = ברוכים הבאים ל-TwilightMC

home-resume-hint = הפעם האחרונה שבה התחברת: { $name }

home-resume-empty = בחר מופע כדי להתחיל לשחק

home-resume-title = הפעל את המופע שהושמע לאחרונה

home-resume = חזור למשחק האחרון

home-recent = חזור למשחק

home-open-library = ספרייה פתוחה

home-play = הפעל

home-open = פתח

home-open-title = פתח את תיקיית המופע

home-never-played = מעולם לא שיחקתי

home-playtime-minutes = { $count } דקות משחק

home-playtime-hours = { $count } h ניגן

home-no-recent = עדיין אין אינסטנסים ששיחקת בהם לאחרונה. הוסף אינסטנס מהספרייה כדי להתחיל.

home-discover = גלו ב-Modrinth

home-discover-desc = פרויקטים קהילתיים פופולריים, המוצגים לפי דרישה. ללא פרסומות, ללא נותני חסות.

home-filter-mods = מודלים

home-filter-modpacks = חבילות מודים

home-discover-loading = טוען פרויקטים…

home-discover-offline = מחוץ לרשת — לא ניתן היה ליצור קשר עם Modrinth.

home-discover-empty = אין כרגע שום דבר פופולרי.

home-retry = נסה שוב

home-install = התקן

home-installed = התקנתי { $name }

home-need-instance = יש ליצור תחילה מופע, ולאחר מכן להתקין תוספים מ-Home.

home-view-project = הצג

home-system = תמונת מצב של המערכת

home-servers-card = שרתים ו-P2P

home-servers-card-desc = נהל את השרתים שלך ואת חיבורי ה-peer

home-cas-card = חיסכון במקום ב-CAS

home-cas-card-desc = { $size } במאגר הקישורים המשותף

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = פרוטוקול ניפוי באגים

settings-dev-debug-protocol-warning = למצב מפתחים בלבד. נקודות קצה אלה חושפות את מצב המשגר המקומי — יש לקשר אותן ל-localhost ולדרוש מפתח API לפני חשיפתן בכל מקום שהוא.

settings-dev-debug-http-plain-warning = HTTP רגיל: התעבורה אינה מוצפנת.

settings-dev-debug-no-auth-warning = לא הוגדר מפתח API: כל מתקשר מקומי נחשב לאמין.

settings-dev-debug-http-enabled = הפעל נקודת קצה לאיתור באגים ב-HTTP

settings-dev-debug-protocol-port = נמל

settings-dev-debug-http-tls = השתמש ב-TLS

settings-dev-debug-http-bind = מוגדר כברירת מחדל לכתובת 127.0.0.1.

settings-dev-debug-mcp-enabled = הפעל את נקודת הקצה של MCP

settings-dev-debug-mcp-port = יציאת MCP

settings-dev-debug-mcp-bind = מוגדר כברירת מחדל לכתובת 127.0.0.1.

settings-dev-debug-require-key = נדרש מפתח API

settings-dev-debug-no-key = לא נוצר מפתח

settings-dev-debug-generate-key = יצירת מפתח

settings-dev-debug-clear-key = נקי

settings-dev-debug-copy-key = העתק

settings-dev-debug-cert = תעודה

settings-dev-debug-cert-pending = עדיין לא נוצר

settings-dev-debug-copy-cert = העתק את הנתיב

settings-dev-debug-scopes = קריאת טווחי מדידה

settings-dev-debug-copy-mcp = העתקת תצורת MCP

settings-dev-debug-protocol-refresh = רענן

settings-dev-debug-protocol-export = מעקב אחר ייצוא

settings-dev-debug-skill-path = מיומנות באיתור באגים

settings-dev-debug-protocol-empty = עדיין לא נרשמו אירועי ניפוי באגים.

settings-dev-debug-key-generated = מפתח ה-API נוצר.

settings-dev-debug-copied = הועתק ללוח.

## Packs

packs-delete-title = הסר { $name }

wizard-modrinth-packs = חבילות מודים של Modrinth

wizard-modrinth-search = חפש חבילות מודים של Modrinth…

wizard-technic-packs = חבילות מודים של Technic

wizard-technic-search = חפש חבילות מודים של Technic…

wizard-atlauncher-packs = חבילות מודים ל-ATLauncher

wizard-atlauncher-search = חפש חבילות מודים ל-ATLauncher…

wizard-atlauncher-loading = טוען חבילות מודים של ATLauncher…

wizard-atlauncher-empty = אין חבילות מודים של ATLauncher התואמות לחיפוש זה.

wizard-atlauncher-mc = Minecraft { $version }

wizard-ftb-title = להאכיל את החיה

wizard-ftb-import-only = חבילות FTB מיועדות לייבוא בלבד. הורידו את החבילה באמצעות אפליקציית FTB או מהאתר feed-the-beast.com, ולאחר מכן ייבאו את הקובץ הארכיוני לכאן. TwilightMC אינו משתמש במפתח API של FTB.

wizard-ftb-import-action = ייבוא חבילת FTB

wizard-pack-version = גרסה

wizard-pack-install = התקן

wizard-pack-installing = התקנת ה-…

settings-services-pastebin = שירות Pastebin

settings-services-pastebin-desc = העלאה ושיתוף יומנים/דוחות קריסה (אופציונלי). הסוג, כתובת ה-URL הבסיסית והאסימון נשמרים; כתובת URL בסיסית ריקה משתמשת בברירת המחדל של השירות.

settings-pastebin-type = הדבק את סוג השירות

settings-pastebin-base-url = כתובת URL בסיסית

settings-pastebin-token = אסימון API

settings-pastebin-token-placeholder = לא חובה

settings-services-servers = שרתי שירות

settings-metadata-server = שרת מטא-נתונים

settings-metadata-server-desc = כתובת URL בסיסית מותאמת אישית של Custom Meta v1; ריק = שרשרת מעבר לגיבוי ברירת המחדל של Mojang/Prism/Freesm.

settings-assets-server = שרת הנכסים

settings-fml-libraries-server = שרת ספריות FML הישן

settings-fml-libraries-server-desc = כתובת URL בסיסית של ספריות Legacy Forge/FML מותאמות אישית (Minecraft 1.5.2 ומטה); שדה ריק = ברירת מחדל.

settings-user-agent = סוכן המשתמש

settings-use-default = השתמש בהגדרה המוגדרת כברירת מחדל

settings-services-api-keys = מפתחות API

settings-msa-client-id = אימות של מיקרוסופט (MSA Client ID)

settings-msa-client-id-desc = הגדרה מותאמת אישית; ריק = ברירת מחדל מובנית.

settings-modrinth-token = Modrinth (אסימון Modrinth)

settings-modrinth-token-placeholder = אסימון אישי אופציונלי

settings-modrinth-token-desc = אסימון אישי אופציונלי המצורף באמצעות "אישור" כאשר הוא מוגדר; ריק = ללא מפתח. לא יוצג שוב לאחר השמירה.

settings-technic-key = Technic (ממשק ה-API של Technic / מפתח הפלטפורמה)

settings-technic-api-base = כתובת ה-URL הבסיסית של ממשק ה-API של Technic

settings-polyplus = PolyPlus

settings-polyplus-url = כתובת ה-URL של PolyPlus

settings-services-saved = השירותים נשמרו.

wizard-curseforge-packs = חבילות מודים של CurseForge

wizard-curseforge-search = חפש חבילות מודים ב-CurseForge…

wizard-curseforge-keyless = CurseForge דורש מפתח API ואינטגרציה מופעלת. יש להגדיר זאת תחת 'הגדרות' -> 'שירותים' -> 'מפתחות API' -> 'CurseForge'.

wizard-curseforge-manual-fallback = פתח בדפדפן כדי להוריד באופן ידני

worlds-browse-curseforge = עיון בעולמות ב-CurseForge

worlds-curseforge-title = עולמות CurseForge

worlds-curseforge-notice = עולמות ב-CurseForge דורשים הפעלת CurseForge ומפתח API. אם עולם חסום להפצה, פתח אותו בדפדפן שלך וייבא אותו באופן ידני.

worlds-curseforge-install = התקן

worlds-curseforge-blocked = חסום להפצה

worlds-curseforge-installed = העולם CurseForge הותקן.

settings-pastebin-type-custom = מותאם אישית

platform-custom = מותאם אישית

platform-import = ייבוא

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = מודרינת'

platform-technic = טכניקה

loader-none = אין

loader-neoforge = NeoForge

loader-forge = פורג'

loader-fabric = בד

loader-quilt = שמיכת טלאים

loader-ornithe = אורניטה

loader-liteloader = LiteLoader

loader-cleanroom = חדר נקי

loader-legacy-fabric = בד מסורתי

loader-horizon = Horizon (Rust)

browse-search-worlds-curseforge = חפש עולמות ב-CurseForge.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }

browse-worlds-filter = ניתן להורדה בלבד

browse-worlds-no-downloadable = אין עולמות להורדה העונים על תנאי הסינון הללו.

browse-worlds-searching = חיפוש ב-CurseForge.

browse-worlds-files-loading = טעינת קבצי עולם.

browse-worlds-select = בחר עולם כדי לבחון אותו.

browse-worlds-files-empty = אין קבצים המפורטים עבור עולם זה.

browse-worlds-file-version = קובץ עולמי

browse-worlds-download-install = הורדה והתקנה של World

browse-worlds-installing = התקנת world.

browse-worlds-blocked-fallback = הגרסה הזו חסומה להפצה. פתח את דף ה-CurseForge שלה בדפדפן שלך כדי להוריד אותה באופן ידני.

browse-worlds-open-page = פתח את דף CurseForge

browse-worlds-file-meta = MC { $versions } - { $date }

browse-worlds-blocked-file = חסום להפצה

download-stage-downloading = הורדה

download-stage-installing = התקנה

download-stage-resolving = פתרון

download-stage-extracting = חילוץ

edit-components-loader-version = גרסת ה-Loader: { $version }

edit-components-loader-latest = הגרסה היציבה האחרונה

edit-loader-title = החלפת מטעין המודולים

edit-loader-desc = מעדכן את המטא-נתונים של מופע זה. ארטפקטים של ה-Loader יורדים בעת ההפעלה; כרגע לא מועתקים קבצים.

edit-loader-horizon-note = Horizon הוא מנוע Rust מובנה, ולא ניתן להחליפו מכאן.

edit-select-loader = מטעין מודים

edit-loader-version = גרסת ה-Loader (ריק = הגרסה היציבה העדכנית ביותר)

edit-loader-save = הפעל את ה-Loader

edit-loader-saving = הגשת בקשה.

edit-loader-saved = מטעין המודלים עודכן.

edit-vanilla-title = לא מותקן מטעין מודולים

edit-vanilla-desc = ב-Vanilla וב-Horizon לא ניתן להריץ מודים. התקן את Fabric, Quilt, Forge, NeoForge או מטעין נתמך אחר ב-"Version Components", ולאחר מכן חזור לכאן כדי להוסיף מודים.

edit-vanilla-install = התקן מטעין מודים

edit-download-mods-vanilla = התקן תוכנת טעינת מודים לפני שתוריד מודים.

edit-show-incompatible = הצג פריטים שאינם תואמים

edit-sort-enabled = מופעל

edit-sort-name = שם

edit-sort-version = גרסה

edit-sort-size = גודל

edit-sort-modified = ערוך

edit-mods-no-match = אין תוספים מותקנים התואמים למסנן זה.

edit-mod-actions = פעולות

edit-mod-details = פרטי המוד

edit-mod-enabled = מופעל

edit-mod-disabled = נכים

edit-mod-description-empty = במטא-נתונים של המוד הזה אין תיאור.

edit-mod-mc-version = מיינקראפט

edit-mod-filename = קובץ

edit-mod-incompatible-badge = לא תואם

edit-mod-incompatible-version = המוד הזה לא נוצר עבור Minecraft { $version }.

edit-select-mod-hint = בחר מוד כדי לבדוק את המטא-נתונים שלו ולהפעיל, להשבית או למחוק אותו.

edit-view-configs = הצג הגדרות

edit-view-configs-title = פותח את תיקיית התצורה של המופע

mod-show-incompatible = הצג פריטים שאינם תואמים

mod-incompatible = לא תואם

mod-incompatible-title = גרסה שאינה תואמת

mod-incompatible-confirm = גרסה זו אינה תואמת את גרסת Minecraft או את המטען של המכונה הווירטואלית. האם ברצונך להתקין אותה בכל זאת?

mod-install-anyway = להתקין בכל מקרה
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = לא ניתן היה להוריד חלק מהתוספים באופן אוטומטי

curse-blocked-explain = המודלים הללו מ-CurseForge חסומים להפצה על ידי צד שלישי או שלא ניתן היה לזהותם. הורידו אותם בדפדפן שלכם, ולאחר מכן TwilightMC יתקין את קבצי ה-jar המתאימים בתיקיית minecraft/mods באופן אוטומטי.

curse-blocked-mod-name = Mod

curse-blocked-open = פתח

curse-blocked-open-all = פתח הכל

curse-blocked-downloads-watcher = מעקב אחר תיקיית ההורדות שלך לאיתור קבצי .jar תואמים

curse-blocked-watching = מעקב אחר הורדות

curse-blocked-installed = מותקן

curse-blocked-still-missing = עדיין נעדר

curse-blocked-exact-url = כתובת ה-URL המדויקת להורדה
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = נתוני אבטחה מאת Modgrade

modgrade-view-page = צפה ב-Modgrade

modgrade-confirmed-malware = תוכנה זדונית שאושרה

modgrade-warning = אזהרת אבטחה

modgrade-blocked-download = ההורדה נחסמה: אומת קיומה של תוכנה זדונית בפלטפורמה זו

modgrade-not-checked = לא נבדק

modgrade-offline = במצב לא מקוון: שימוש בנתוני אבטחה שמורים במטמון

modgrade-feed-enabled = עדכון תוכנות זדוניות של Modgrade (מחוץ לרשת, ללא טלמטריה)

modgrade-live-lookup-enabled = חיפוש פרויקטים של Modgrade בזמן אמת (בהרשמה מראש)

modgrade-settings-section = Modgrade Security

settings-instances-source = מקור ספריית המופעים

settings-instances-source-twilightmc = ספריית TwilightMC

settings-instances-source-prism = ספריית Prism / MultiMC

settings-instances-source-freesm = מדריך Freesm

settings-instances-source-auto = אוטומטי (עדיף Prism/Freesm)

dialog-export-mrpack = ייצא את חבילת Modrinth

filter-mrpack = חבילת Modrinth (.mrpack)

edit-export-mrpack = ייצא קובץ .mrpack

settings-unlocked-secrets = סודות שנחשפו

settings-unlocked-secrets-desc = נושאים סודיים שגילית.

settings-secret-theme = נושא סודי

easter-egg-unlocked = נושא סודי נפתח: { $name }

badapple-title = תפוח רקוב!!

badapple-play = הפעל

badapple-pause = השהיה

badapple-reset = איפוס

badapple-close = סגור

badapple-canvas-label = אנימציה של צללית "תפוח רקוב"

badapple-note = מחווה בצורת צללית מונוכרומית. לא נכלל קובץ אודיו.

theme-preset-christmas-dark = חג המולד האפל

theme-preset-christmas-light = אורות חג המולד

settings-seasonal-theme = נושא עונתי (חג המולד האוטומטי בדצמבר)

settings-seasonal-theme-desc = במהלך חודש דצמבר, המערכת תעבור אוטומטית למצב "חושך חג המולד" או "אור חג המולד".

settings-seasonal-enabled = נושא עונתי מופעל.

settings-seasonal-disabled = הנושא העונתי מושבת.

settings-december-banner = אנחנו כבר בדצמבר — מה דעתכם על "חושך/אור של חג המולד"?

settings-december-apply = החל ערכת נושא לחג המולד

settings-december-dismiss = סגור
# Version Components (Prism-style component stack)

vc-loading = טוען רכיבים.

vc-filter-placeholder = רכיבי סינון.

vc-col-name = שם

vc-col-version = גרסה

vc-col-type = סוג

vc-kind-minecraft = מיינקראפט

vc-kind-loader = מטעין מודים

vc-kind-intermediary = מיפויים מתווכים

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = מותאם אישית

vc-badge-custom = מותאם אישית

vc-badge-disabled = נכים

vc-toggle-enabled = האפשרות מופעלת

vc-saved = הרכיב נשמר.

vc-removed = הרכיב הוסר.

vc-customized = רכיב שהותאם אישית לתוך תיקון מקומי.

vc-reverted = התיקון המקומי בוטל.

vc-version-changed = הגרסה מוגדרת ל-{ $version }.

vc-patch-saved = התיקון נשמר.

vc-added = הרכיב התווסף.

vc-jarmod-added = נוסף מוד ל-Jar.

vc-install-loader = התקן את ה-Loader...

vc-change-version = שנה גרסה...

vc-move-up = לעלות למעלה

vc-move-down = למטה

vc-remove = הסר

vc-customize = התאמה אישית

vc-revert = חזרה

vc-edit-json = ערוך JSON...

vc-add-empty = הוסף ריק...

vc-add-jarmod = הוסף ל-Minecraft.jar...

vc-download-all = הורד הכל

vc-reload = רענן

vc-apply = הגש בקשה

vc-add = הוסף

vc-loader-installed = התוכנה הותקנה.

vc-loader-note = מיפויים מתווכים תואמים ו-LWJGL מתווספים באופן אוטומטי לפי הצורך.

vc-mapping-version = גרסה ביניים (ריק = תואם ל-Minecraft)

vc-mapping-version-hint = להתאים ל-Minecraft

vc-change-version-title = שינוי גרסה: { $name }

vc-version-search = חיפוש גרסאות.

vc-version-manual = או הזן גרסה באופן ידני.

vc-no-versions = לא נמצאו גרסאות.

vc-type-release = הודעה לעיתונות

vc-type-snapshot = תמונת מצב

vc-type-old-beta = גרסת בטא ישנה

vc-type-old-alpha = אלפא הישנה

vc-recommended = מומלץ

vc-detail-kind = סוג

vc-detail-local-patch = תיקון מקומי

vc-detail-requires = נדרש

vc-edit-json-hint = עריכת קובץ ה-json של התיקונים המקומיים (<uid>). לא ניתן לשנות את ה-UID.

vc-empty-name = שם הרכיב

vc-download-all-done = הורדו את הרכיבים { $count }.

vc-detail-provenance = מקור

vc-provenance-upstream = מטה-נתונים במעלה הזרם

vc-detail-conflicts = סכסוכים

common-copied = הועתק

server-copy-failed = לא ניתן היה להעתיק

server-state-crashed = התרסק

server-section-minecraft = מיינקראפט

server-tab-software = תוכנה

server-tab-plugins = תוספים

server-address = כתובת השרת

server-backups-open = פתח

server-snapshots-note = הערה

server-snapshots-meta = גרסה / קבצים

server-snapshots-created = נוצרה תמונת מצב.

server-software-desc = החלף, שדרג, הורד גרסה או התקן מחדש את תוכנת השרת ואת גרסת Minecraft מבלי להסיר את הקבצים הקיימים. הקבצים `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` ו-`eula.txt` נשמרים.

server-software-current = נוכחי

server-software-label = תוכנת שרת

server-software-version = גרסת Minecraft

server-software-loader-version = גרסת ה-Loader (לא חובה)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` נשמרים; הארטפקט המיושן עובר פתרון מחדש.

server-software-blocked-running = יש לעצור את השרת לפני שינוי התוכנה.

server-software-applying = הגשת בקשה.

server-software-apply = התקן תוכנה

server-software-updated = תוכנת השרת עודכנה.

server-plugins-desc = ניהול קבצי `.jar` בתיקייה `plugins/` (Paper/Purpur/Velocity) או `mods/` (Fabric/Forge/NeoForge); הפעלה/השבתה (`.jar.disabled`), העלאה, מחיקה והתקנה בלחיצה אחת מ-Modrinth. נבדק על ידי Modgrade.

server-plugins-add-local = העלה קובץ .jar

server-plugins-empty = לא מותקנים תוספים או מודים.

server-plugins-added = התוסף נוסף.

server-plugins-installed = התוסף הותקן.

server-plugins-delete-confirm = למחוק { $name }?

server-plugins-enable = הפעל

server-plugins-disable = השבת

server-plugins-search-placeholder = חפש תוספים / מודים של Modrinth...

server-plugins-no-results = אין תוצאות.

server-plugins-install = התקן

server-stop = עצור

security-passed = בטוח / עבר

security-warning = אזהרה

security-confirmed-malware = תוכנות זדוניות שאושרו

security-unverified = לא מאומת / נמחק

security-not-checked = לא נבדק

security-scan-safety = בטיחות הסריקה

security-scan-plugins-safety = בדיקת תוספים – בטיחות

security-scanning = סריקה.

security-scanned = סריקת הבטיחות הושלמה.

security-scan-failed = הסריקה נכשלה.

security-attribution = נתוני אבטחה מאת Modgrade.

security-section = אבטחה וסריקת תוכנות זדוניות

security-offline-note = עדכון ה-malware.json במצב לא מקוון אינו משתמש כלל בטלמטריה לכל מוד; חיפוש בזמן אמת שואל רק מזהים ציבוריים של Modrinth/CurseForge או חתימות קובץ נבחרות כאשר הוא מופעל.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = עדכון תוכנות זדוניות במצב לא מקוון (malware.json, ETag)

modrinth-hash-check-enabled = אימות באמצעות חשיש Modrinth (SHA-1 של קובץ הגרסה)

security-block-malware = לא ניתן להוריד תוכנות זדוניות שאושרו.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java וזיכרון

inst-settings-tab-window = חלון וקונסולה

inst-settings-tab-env = סביבה ופקודות

inst-settings-tab-notes = הערות

inst-settings-override = עקיפת הגדרות כלליות

inst-settings-reset = איפוס להגדרות ברירת המחדל הגלובליות

inst-settings-save = שמור הגדרות

inst-settings-saved = הגדרות המופע נשמרו.

inst-settings-reset-done = הגדרות עקיפה של מופע מוחזרות לערכי ברירת המחדל הגלובליים.

inst-settings-loading = טוען את הגדרות המופע...

inst-settings-save-failed = לא ניתן לשמור את הגדרות המופע.

inst-settings-using-global = שימוש בהגדרות המשגר הגלובלי.

inst-settings-java-title = התקנת Java

inst-settings-java-select = סביבת הרצה של Java שהתגלתה

inst-settings-java-auto = זיהוי אוטומטי / ברירת מחדל כללית

inst-settings-java-path = קובץ הפעלה מותאם אישית ב-Java

inst-settings-java-path-placeholder = הנתיב לקובץ ההפעלה javaw / java

inst-settings-java-browse = עיין...

inst-settings-java-skip-compat = דלג על בדיקת תאימות Java

inst-settings-memory-title = זיכרון ומנגנון איסוף הזבל

inst-settings-memory-min = זיכרון מינימלי (MiB)

inst-settings-memory-max = זיכרון מרבי (MiB)

inst-settings-gc-preset = הגדרה קבועה מראש של GC

inst-settings-gc-default = ברירת מחדל

inst-settings-gc-auto = אוטומטי

inst-settings-gc-zgc = דור ZGC

inst-settings-gc-shenandoah = שננדואה

inst-settings-gc-aikar = G1GC של אייקאר

inst-settings-gc-custom = מותאם אישית

inst-settings-jvm-args-title = ארגומנטים נוספים ל-JVM

inst-settings-jvm-mode = יישום הטיעון

inst-settings-jvm-mode-replace = החלפת ארגומנטים גלובליים של ה-JVM

inst-settings-jvm-mode-append = הוספה לטיעוני ה-JVM הגלובליים

inst-settings-jvm-args-placeholder = לדוגמה: -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = חלון המשחק

inst-settings-window-maximized = הפעל במצב מוגדל / מסך מלא

inst-settings-window-width = רוחב החלון (px)

inst-settings-window-height = גובה החלון (px)

inst-settings-console-title = קונסולה וחשבון

inst-settings-console-inherit = יורש את המשתנה הגלובלי

inst-settings-console-yes = כן

inst-settings-console-no = לא

inst-settings-show-console = הצג את מסך הקונסולה במהלך ההפעלה

inst-settings-auto-close-console = סגירת הקונסולה באופן אוטומטי כאשר המשחק נסגר כהלכה

inst-settings-account-label = חשבון מועדף

inst-settings-account-global = השתמש בחשבון גלובלי פעיל

inst-settings-env-title = משתני סביבה

inst-settings-env-desc = משתני סביבה מותאמים אישית המועברים לתהליך-הבן של Minecraft.

inst-settings-env-key = שם המשתנה

inst-settings-env-value = ערך

inst-settings-env-add = הוסף משתנה

inst-settings-env-empty = לא הוגדרו משתני סביבה לכל מופע.

inst-settings-commands-title = פקודות הפעלה ו-hooks

inst-settings-commands-warning = הערה בנושא אבטחה: פקודות ה-Wrapper, פקודות טרום-הפעלה ופקודות לאחר יציאה מבוצעות ישירות עם הרשאות המשתמש המקומי שלך. הזן רק פקודות שאתה סומך עליהן.

inst-settings-wrapper-cmd = פקודת Wrapper

inst-settings-wrapper-placeholder = למשל: gamemoderun או mangohud --dlsym

inst-settings-prelaunch-cmd = פקודה לקראת ההשקה

inst-settings-prelaunch-placeholder = מתבצע לפני שמאינקראפט מתחיל לפעול (יציאה שאינה אפס מפסיקה את ההפעלה)

inst-settings-postexit-cmd = פקודה לאחר יציאה

inst-settings-postexit-placeholder = פועל לאחר סגירת Minecraft

inst-settings-commands-vars-hint = משתנים זמינים: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = הערות על מופע

inst-settings-notes-desc = הערות אישיות, תזכורות לגבי חבילות מודים או כתובות שרתים עבור מופע זה.

inst-settings-notes-placeholder = כתוב הערות לגבי מקרה זה...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = ביצוע אופטימיזציה והסרת כפילויות באופן אוטומטי לאחר ההתקנה

cas-auto-deduplicate-desc = מבצע דה-דופליקציה ברקע ללא חסימה של התיקיות mods/, resourcepacks/ ו-shaderpacks/ אל מאגר ה-CAS הגלובלי, בכל פעם שקישור "zero-copy" מופעל.

security-partly-checked = נבדק חלקית

security-modgrade-lookup = חיפוש Modgrade

security-modgrade-lookup-title = הפעל בדיקה באמצעות ממשק ה-API לחיפוש פרויקטים של Modgrade

security-modgrade-looking-up = מביט למעלה...

security-modgrade-lookup-done = החיפוש ב-Modgrade הושלם ({ $count } פריט/ים נבדקו).

security-modgrade-lookup-failed = החיפוש ב-Modgrade נכשל.

security-modgrade-view-page = צפה ב-Modgrade
