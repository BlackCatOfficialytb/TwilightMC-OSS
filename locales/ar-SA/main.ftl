# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = إلغاء

common-save = حفظ

common-close = أغلق

common-open = فتح

common-reset = Reset

common-restore = إستعادة

common-delete = حذف

common-clear = مسح

common-copy = نسخ

common-rename = إعادة تسمية

common-back = الرجوع

common-next = التالي

common-add = إضافة

common-retry = إعادة المحاولة

common-refresh = تحديث

common-loading = جاري التحميل…

common-unknown = غير معروف

common-none = لا

common-on = في

common-off = متوقف

common-active = نشط

common-default = الافتراضي

common-custom = مخصص

common-ok = حسناً

backend-unavailable = خلفية تاوري غير متوفرة في هذه المعاينة.

app-document-title = TwightMC

## Alerts and toasts

alert-title = تنبيه

alert-cancel = إلغاء

alert-ok = حسناً

toast-dismiss = انقر فوق لإلغاء

toast-region-label = الإشعارات

toast-logs-copied = تم نسخ السجلات إلى الحافظة.

toast-copy-failed = فشلت عملية النسخ: { $error}

toast-launch-failed = فشل الإطلاق: { $error}

toast-renamed = أعيد تسميتها إلى { $name}.

toast-rename-failed = فشلت إعادة التسمية: { $error}

toast-exported-twpack = تصدير { $name } ك.twpack.

toast-export-failed = فشل التصدير: { $error}

toast-shortcut-created = تم إنشاء الاختصار: { $path}

toast-shortcut-failed = فشل الاختصار: { $error}

## Application shell

app-name = TwightMC

app-channel = بيتا

app-version = TwilightMC { $version}

nav-instances = الحالات

nav-servers = الخوادم و P2P

nav-downloads = التنزيلات

nav-settings = الإعدادات

nav-accounts = الحسابات

nav-add-instance = إضافة مثيل

nav-manage-accounts = إدارة الحسابات

nav-manage-signin = إدارة وتسجيل الدخول

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = طي الشريط الجانبي

nav-back-instances-title = العودة إلى مكتبة المثيل

mode-launcher = المشغل

mode-client = العميل

status-ready = مستعد

status-launching = جارٍ تشغيل { $name }…

status-launching-server = جارٍ تشغيل { $name } → { $server }…

status-launching-world = جارٍ تشغيل { $name } → World "{ $world }"…

status-launch-failed = فشل الإطلاق

status-modpack-installed = تم تثبيت مودباك.

status-instance-trash = انتقل المثيل إلى سلة المهملات.

status-instance-deleted = تم حذف المثال.

status-moved-group = نقل { $name } إلى { $group}.

status-ungrouped = { $name } غير مجمع.

status-copied = نُسخ { $name}.

status-copy-failed = فشلت عملية النسخ: { $error}

status-renamed = أعيدت تسميته { $name } إلى { $newName}.

status-exported = تصدير إلى { $path}.

status-packing = حزم باستخدام 7z…

status-shortcut-created = تم إنشاء الاختصار: { $path}

status-instance-created = تم إنشاء المثيل { $name }.

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = منتقي الملفات غير متوفر في هذا الإصدار.

status-java-saved = تم حفظ إعدادات جافا.

status-folders-updated = تم تحديث المجلدات.

status-staging-cleaned = تم تنظيف التجهيز.

page-instances-title = الحالات

page-instances-subtitle = مكتبتك – افتح المعالج أو أسقط الحزمة.

page-servers-title = الخوادم و P2P

page-servers-subtitle = إنشاء وتشغيل خوادم محلية مع نفق اتصال Minekube.

page-downloads-title = التنزيلات

page-downloads-subtitle = وتنزيل الأرض مباشرة في مرحلة لاحقة.

header-back-instances = العودة إلى الحالات

action-add-instance = إضافة مثيل

action-instance-folder = مجلد مثيل

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = الإعدادات

filter-instances = تصفية مثيلات…

console-title = درج وحدة التحكم (السجلات في الوقت الحقيقي)

console-running = تشغيل

console-clear = مسح

console-copy = نسخ

console-kill = اقتل

console-hide = إخفاء

console-collapse = طي وحدة التحكم

console-expand = توسيع وحدة التحكم

console-collapse-short = تصغير

console-kill-title = اقتل عملية اللعبة

console-empty = يظهر مخرجات اللعبة هنا بمجرد إطلاقها.

console-kill-requested = قتل الطلب

console-exit-code = اكتشف المشغل أن العملية قد انتهت، مع رمز الخروج { $code }، أو 0x{ $hex}.

## Instance grid and card

grid-aria = الحالات

grid-no-match = لا توجد مثيلات تطابق "{ $query}".

grid-empty-title = لا توجد أمثلة بعد

grid-empty-body = إنشاء واحد من قائمة الإصدار، أو إسقاط .mrpack / .twpack إلى المعالج.

grid-add = إضافة مثيل

instance-never-played = لا تشغل ابدا

instance-menu = القائمة

instance-play = تشغيل

instance-edit = تعديل مثيل

instance-open-folder = فتح مجلد

instance-view-logs = عرض السجلات

instance-delete = حذف

instance-meta-never = Minecraft { $version}

instance-meta-played = Minecraft { $version }، آخر لعب على { $date }، إجمالي اللعب ل { $duration}

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } installed

instance-name = اسم مثيل

## Instance context panel

ctx-aria = تفاصيل المظهر المحدد

ctx-close-title = إغلاق اللوحة (Esc)

ctx-close-aria = مسح التحديد وإغلاق لوحة مثيل

ctx-change-icon-title = تغيير رمز المثال

ctx-change-icon-aria = تغيير الرمز لهذا المثيل

ctx-rename-title = إعادة تسمية المثيل

ctx-rename-aria = إعادة تسمية المثيل

ctx-group = مجموعة

ctx-launch-title = إطلاق { $name}

ctx-launch-running = اللعبة قيد التشغيل بالفعل

ctx-kill-title = إيقاف تشغيل اللعبة

ctx-change-group-title = نقل هذا المثيل إلى مجموعة أخرى

ctx-group-none = لا توجد مجموعة

ctx-new-group = مجموعة جديدة…

ctx-add-group = إضافة

ctx-folder-title = يفتح مجلد مثيل

ctx-folder-unknown = التخزين غير معروف

ctx-export-zip-title = تصدير هذا المثيل ك.zip

ctx-export-twpack-title = تصدير هذا المثيل كمضغوط .twpack (7z)

ctx-copy-title = استنسخ هذا المثيل

ctx-shortcut-title = إنشاء اختصار سطح المكتب الذي يطلق هذا المثيل

action-launch = تشغيل

action-kill = اقتل

action-edit = تحرير

action-change-group = تغيير المجموعة

action-folder = مجلد

action-export = تصدير

action-export-twpack = Export .twpack

action-copy = نسخ

action-delete = حذف

action-shortcut = إنشاء اختصار

action-rename = إعادة تسمية

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } ساعة
       *[other] { $hours } ساعات
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } دقيقة
       *[other] { $minutes } دقيقة
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } second
       *[other] { $seconds } seconds
    }

## Client mode

client-no-account = لا يوجد حساب محدد

client-no-account-body = اختر أو قم بإنشاء حساب لرؤية الشخصية الخاصة بك هنا.

client-open-accounts = فتح مدير الحساب

client-skin-title = مبادلة البشرة PNG

client-cape-title = مبادلة الحد الأقصى PNG

client-reset-title = العودة إلى المظهر الافتراضي

client-skin = الجلد…

client-cape = كيب…

client-reset = Reset

client-quick-launch = تشغيل سريع

client-no-instances = لا توجد أمثلة بعد

client-console-title = فتح درج وحدة التحكم

client-console = وحدة

client-launch = لعبة اللعب

client-game-running = جارٍ تشغيل اللعبة…

client-no-instance = لم يتم تحديد مثيل

client-my-servers = الخوادم الخاصة بي

client-servers-note = أنت فقط تقرر ما الذي يعيش هنا

client-join = الانضمام

client-join-title = انضم إلى { $address } مع { $instance}

client-remove-pin = إزالة من خوادمي

client-no-pins = لا يوجد خوادم مثبتة حتى الآن - أضف واحدة أدناه.

client-pin-name = الاسم

client-pin-address = host.or.ip[:port]

client-pin = تثبيت

client-pin-invalid = يجب أن يكون العنوان اسم مضيف (اختياري المضيف:port).

accounts-overview = نظرة عامة

accounts-add = إضافة حساب

accounts-saved = الحسابات المحفوظة

accounts-sections-aria = أقسام الحسابات

accounts-overview-title = نظرة عامة على الحساب

accounts-overview-desc = إطلاق الحرف مستخدم، مع تضمين الطبقة الخارجية للقاعدة/الستة.

accounts-preview-title = معاينة { $name}

accounts-active-badge = نشط

accounts-uuid = الملف الشخصي UUID

accounts-skin-source = مصدر الجلد

accounts-cape = كيب

accounts-renewable = رمز متجدد

accounts-skin-default = الافتراضي (Steve/Alex)

accounts-skin-custom = جلد مخصص

accounts-cape-custom = غطاء مخصص

accounts-none = لا

accounts-token-yes = نعم - التحديث الصامت متاح

accounts-token-no = لا

accounts-empty-title = لا توجد حسابات بعد

accounts-empty-body = إضافة ملف تعريف غير متصل، تسجيل الدخول باستخدام Ely.by أو Microsoft، أو الإشارة إلى أي خادم ييغدراسيل مخصص - كل شيء يسري في قسم إضافة الحساب.

accounts-add-one = إضافة حساب

accounts-add-title = إضافة حساب

accounts-add-desc = ملفات تعريف بدون اتصال، Ely.by (كود الجهاز)، مايكروسوفت وخوادم Yggdrasil مخصصة.

accounts-saved-title = الحسابات المحفوظة

accounts-saved-desc = تعيين الملف الشخصي النشط، تجديد الرموز الصامتة، تحرير الجلود - أو إزالة الحسابات.

account-type-offline = غير متصل

account-type-microsoft = Microsoft

account-type-elyby = إلي.بي

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = جلد و غطاء

account-refresh-title = تجديد رمز هذا الحساب بصمت

account-refreshing = تحديث…

account-refresh = تحديث الرمز

account-set-active = تعيين نشط

account-remove = إزالة

accounts-remove-confirm-title = إزالة { $name}؟

accounts-remove-confirm = سيتم إزالة هذا الحساب وبيانات جلده المحفوظة من المشغل. يمكنك إضافته مرة أخرى لاحقاً.

accounts-removed = تمت إزالة الحساب

account-no-accounts = لا توجد حسابات حتى الآن - أضف حساب واحد أعلاه.

account-skin-label = جلد:

account-cape-label = السعر:

account-editor-save = حفظ

account-editor-clear = مسح

choose-skin = اختر PNG الجلد

choose-cape = اختر PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = غير متصل

signin-tab-elyby = إلي.بي

signin-tab-microsoft = Microsoft

signin-tab-custom = مخصص

signin-offline-placeholder = اسم المستخدم دون اتصال (3-16 حرف ورقام، _)

signin-offline-uuid = معاينة JVM UUID v3 :

signin-offline-note = لا توجد كلمة مرور، ولا التحقق من صحة - اللعبة تعمل مثل اسم المستخدم هذا مع UUID حتمية دون اتصال.

signin-add = إضافة

signin-ms = تسجيل الدخول باستخدام مايكروسوفت

signin-ms-note = رمز الجهاز يفتح تسجيل الدخول على microsoft.com/link - لا تدخل كلمة المرور على الإطلاق إلى المشغل.

signin-requesting = طلب رمز الجهاز…

signin-enter-code = أدخل هذا الرمز في

signin-device-code = رمز الجهاز

signin-copied = منسوخ

signin-copy-code = نسخ الرمز

signin-restart = إعادة التشغيل

signin-waiting = في انتظار الانتهاء من تسجيل الدخول…

signin-signed-in = تسجيل الدخول - تم حفظ الحساب.

signin-ely-done = تسجيل الدخول - حساب Ely.by محفوظ ونشط.

signin-another = تسجيل الدخول إلى حساب آخر

signin-ely-title = تسجيل الدخول باستخدام Ely.by

signin-ely-browser = تسجيل الدخول باستخدام المتصفح (مستحسن)

signin-ely-waiting = في انتظار المتصفح…

signin-ely-browser-note = يفتح account.ely.by في المتصفح الخاص بك ويعود تلقائياً - لا توجد كلمة مرور تدخل المشغل.

signin-ely-device = استخدم رمز الجهاز بدلاً من ذلك

signin-ely-open = فتح الصفحة

signin-ely-classic = تسجيل الدخول الكلاسيكي (استرداد) - اسم المستخدم وكلمة المرور

signin-ely-classic-note = جلدك و كلمة المرور و UUID تأتي مباشرة من Ely.by. يطلق الحقن بوكيل SHA-256 الذي تم التحقق منه و authlib-injector الذي يهدف إلى authserver.ely.by - لا يوجد عنوان URL لتكوينه.

signin-username-email = Ely.by اسم المستخدم أو البريد الإلكتروني

signin-password = كلمة المرور

signin-signing-in = تسجيل الدخول…

signin-sign-in = تسجيل الدخول

signin-custom-url = رابط الخادم (authlib-injector)

signin-custom-username = اسم المستخدم (3-16 حروف، رقم، _)

signin-skin-png = Skin PNG:

signin-cape-png = كيب بينغ:

signin-add-custom = إضافة حساب مخصص

signin-custom-note = يقوم المشغل بجلب تلقائي لوكيل الـ SHA-256 الذي تم التحقق من تيليب-حقنه إلى <shared>/libraries/ عند الإطلاق التالي لهذا الحساب.

## Settings

settings-sections-aria = أقسام الإعدادات

settings-back-title = العودة إلى مكتبة المثيل

settings-appearance = المظهر

settings-java = جافا و الذاكرة

settings-horizon = محرك الأفق

settings-storage = مجلدات

settings-api = الخدمات

settings-accessibility = إمكانية الوصول

settings-about = حول وتحديثات

settings-accounts-title = فتح صفحة الحسابات المخصصة

settings-appearance-title = المظهر

settings-appearance-desc = وضع الموضوع و اللكنة التي تستعيد المشغل بأكمله.

settings-theme = السمة

settings-theme-ground-title = { $name }: { $ground}

settings-dark-ground = أرض داكنة

settings-light-ground = أرض خفيفة

settings-accent = لون اللكنة

settings-icon-pack = حزمة الأيقونات

settings-icon-pack-desc = مجموعة الغلايش المستخدمة عبر المشغل. تتابع (تلقائي) السمة.

pack-hint-fluent-auto = فلوريد فرايسم · يتبع الموضوع

pack-hint-fluent = فلوريد الفراغ - حبر خفيف

pack-hint-fluent_dark = فلوريد فرايسم · حبر أبيض

pack-hint-breeze_dark = بريزم · كيد سكر مظلم

pack-hint-breeze_light = بريزم · نور نبيذ KDE

pack-hint-pe_colored = بريزمية · PE بالألوان الكاملة

pack-hint-twemoji = الرموز التعبيرية - النظرة الكلاسيكية

theme-preset-twilight-dark = الظلام الظلام

theme-preset-twilight-light = ضوء الشتاء

theme-preset-catppuccin-latte = لاتيه كتبتشين

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = غروفبوكس داكن

theme-preset-gruvbox-light = ضوء Gruvbox

theme-preset-high-contrast = تباين عالي

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = ضوء فاعل

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = تنزيف الظلام

icon-pack-breeze_light = إضاءة النوم

icon-pack-pe_colored = بريزمي بي لون

icon-pack-twemoji = Twemoji

settings-custom-theme = إنشاء سمة مخصصة

settings-custom-theme-desc = قم ببناء اللوحة الخاصة بك، وهي تعيش في هذا المتصفح وتنضم إلى الشبكة أعلاه.

settings-theme-name = اسم السمة

settings-ground-type = نوع الأرض

settings-dark = داكن

settings-light = فاتح

settings-token-bg1 = الكانفاس

settings-token-bg2 = السطح

settings-token-bg3 = خفية

settings-token-border1 = Border

settings-token-fg1 = نص

settings-token-fg2 = نص مكتم

settings-token-accent1 = اللكنة

settings-token-accent2 = لهجة النجم

settings-token-color-label = { $label } لون

settings-token-hex-label = { $label } hex

settings-clone-theme = استنساخ السمة النشطة

settings-save-theme = حفظ السمة

settings-import-export = استيراد / تصدير

settings-theme-json = لصق سمة تم تصديرها JSON هنا

settings-export-draft = تصدير المسودة

settings-import-json = استيراد من JSON

settings-clone-title = نسخ ألوان الموضوع النشط إلى وحدة الإنشاء

settings-export-title = يكتب مسودة وحدة الإنشاء في الحقل

settings-import-title = يحفظ JSON في الحقل كسمة مخصصة ويطبقها

settings-custom-loaded = تحميل الرموز المميزة للموضوع النشط - قم بالتبديل والحفظ.

settings-theme-saved = حفظ "{ $name}".

settings-theme-deleted = تم حذف السمة.

settings-theme-exported = السمة JSON مكتوبة أدناه - انسخها لمشاركتها.

settings-theme-expected = توقع كائن موضوع

settings-theme-imported = المستوردة "{ $name}".

settings-theme-import-failed = فشل الاستيراد: { $error}

settings-delete-theme = حذف { $name}

settings-language = اللغة

settings-language-desc = اختر لغة المشغل. يتم تطبيق التغييرات فورا.

language-en-US = الإنكليزية (الولايات المتحدة)

language-vi-VN = Tie<unk> ng Vie<unk> t (قيد الإعداد)

settings-language-translations-title = ساعد في ترجمة TwilightMC

settings-language-fluent-desc = جميع المقاطع هي ملفات المشروع Fluent .ftl في locales/<lang>/main.ftl. الترجمات مدفوعة بالمجتمع على Crowdin - اللغات المفقودة تعود إلى اللغة الإنجليزية.

settings-crowdin = ترجم على كراودِن

settings-java-title = جافا و الذاكرة

settings-java-desc = أي JVM يدير اللعبة وكمية الذاكرة التي تحصل عليها.

settings-java-runtime = وقت تشغيل جافا

settings-java-auto = اكتشاف تلقائي (مستحسن)

settings-java-option = Java { $major } — { $home}

settings-java-custom-option = مخصص — { $path}

settings-java-probing = جذور النظام…

settings-java-none = لم يتم الكشف عن أي تشغيل.

settings-java-rescan = Rescan JREs

settings-java-browse = تصفح / إضافة Java…

settings-java-checking = التحقق…

settings-java-apply = تطبيق

settings-java-active = تشغيل نشط:

settings-java-auto-lower = اكتشاف تلقائي

settings-java-not-applied = (التحديد غير مطبق بعد)

settings-java-added = تم إضافة Java { $major } ({ $version})

settings-java-applied = مطبق. عمليات الإطلاق سوف تستخدم هذا التشغيل.

settings-java-reverted = العودة إلى الاكتشاف التلقائي.

settings-java-active-badge = نشط

settings-memory-title = تخصيص الذاكرة

settings-memory-hint = 0 = الافتراضي للقاذف. موصى به: 2048–4096.

settings-save-java = حفظ إعدادات جافا

settings-gc-preset = جمع القمامة مسبقاً

settings-gc-default = الافتراضي (إفتراضي JVM)

settings-gc-auto = تلقائي (ذكي)

settings-gc-zgc = الجيل ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = إيكار G1GC

settings-gc-custom = مخصص

settings-gc-extra = Extra JVM arguments

settings-gc-preview = معاينة أعلام JVM المباشرة

settings-gc-badge-15plus = جافا 15+

settings-gc-badge-21to23 = جافا 21-23

settings-gc-badge-8to25 = جافا 8-25

settings-gc-badge-8u20 = جافا 8u20+

settings-choose-java = حدد جافا قابلة للتنفيذ

filter-java = جافا

settings-horizon-title = محرك الأفق

settings-horizon-desc = محرك Rust الأصلي. الحالات التي تم إنشاؤها مع محمل الأفق تدير عوالم الفانيليا بدون JVM؛ يقوم المشغل بتنزيل أصول Mojang، والتحقق منها في المتجر المشترك قبل كل عملية إطلاق. الثنائية لم يتم تجميعها أبدا - حدد المشغل على بنائك الخاص.

settings-horizon-store = أفق الموارد/+ الأصول/العناصر/…

settings-horizon-binary = أفق ثنائي

settings-horizon-placeholder = C:\Horizon\horizon.exe (فارغ = لم تكون)

settings-horizon-browse = تصفح…

settings-horizon-save = حفظ

settings-horizon-configured = التكوين

settings-horizon-not-configured = لم يتم تكوينه

settings-horizon-missing = (لم يتم العثور على الملف)

settings-horizon-saved = تم الحفظ. سيتم تشغيل مثيلات الأفق مع هذا الثنائي.

settings-horizon-cleared = تم تنظيفه. لا يمكن تشغيل مثيلات الأفق حتى يتم تعيين ثنائية.

settings-horizon-contract = عقد الإطلاق:

settings-horizon-contract-note = تدفق إخراج الأفق إلى درج وحدة التحكم؛ إيقاف المحرك يستخدم نفس قتل شجرة المعالجة مثل مثيلات جافا.

settings-horizon-contract-line = أفق-زبون--موارد <dir> --لعبة <dir> --المنزل <dir>

settings-horizon-detect = كشف المثبت

settings-horizon-detected = اكتشفت إصدارات

settings-horizon-none-detected = لم يتم العثور على بناء محلي.

settings-horizon-use = استخدام

settings-horizon-releases = الإصدارات المتاحة

settings-horizon-latest = أحدث مستقر

settings-horizon-install = تثبيت الإصدار

settings-horizon-installed = تم تثبيت { $tag }. هو الآن ثنائي الأفق النشط.

settings-horizon-no-platform = لا يوجد بناء منشور لهذا المنصة.

dev-mode-unlocked = تم فتح وضع المطور.

settings-dev-title = المطور

settings-dev-desc = التشخيصات المتقدمة وأدوات تصحيح الأخطاء لمطوري المشغل والمطورين. التغييرات هنا تؤثر على كل إطلاق JVM.

settings-dev-hint = إصدار TwilightMC

settings-dev-mode = وضع المطور

settings-dev-mode-desc = يكشف أدوات المطور ويمكّن اختصار مفتش WebView (F12 / Ctrl+Shift+I).

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = اقتراح وتصحيح

settings-dev-jdwp = مصحح JDWP (تشغيل JVM)

settings-dev-jdwp-port = منفذ JDWP

settings-dev-mixin = تصدير تصحيح أخطاء ميكسين + تسجيل الألوان

settings-dev-filesystem = تشخيص نظام الملفات و CAS

settings-dev-symlinks = الروابط الرمزية غير المميزة

settings-dev-symlinks-na = لا ينطبق على هذه المنصة

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = استراتيجية الربط

settings-dev-refresh = تحديث التشخيصات

settings-dev-storage = التخزين والتجهيز

settings-dev-inspect-config = فحص twilight_config.json

settings-dev-config-title = تكوين المشغل الخام

settings-dev-close = أغلق

dev-actions-title = إجراءات المطور

dev-copy-command = نسخ أمر الإطلاق الخام

dev-copy-id = نسخ معرف المثيل / Slug

dev-copy-path = نسخ مسار التخزين

dev-copied-command = تم نسخ أمر الإطلاق الخام.

dev-copied-id = تم نسخ معرف المثيل.

dev-copied-path = تم نسخ مسار التخزين.

settings-choose-horizon = حدد محرك الأفق الثنائي

filter-executable = قابل للتنفيذ

settings-folders-title = مجلدات

settings-folders-desc = حيثما تكون الحالات والمكتبات والمودعات والتنزيلات حية. تبقى المدخلات الفارغة الافتراضية تحت مجلد بيانات التطبيق.

cas-title = روابط CAS وZero-Copy العالمية

cas-desc = متجر عنوان محتوى مشترك (uv-style) يكرر شرائط المود عبر الأمثلة بينما يستمر الإطلاق في العمل - رابط المودز من CAS بدلاً من التكرار.

cas-enable = استخدام صلات/رموز/مفترق طرق CAS

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = حجم CAS: { $size}

cas-refresh = تحديث

cas-optimize = تحسين و جدولة تكرار الأمثلة

cas-done-deduplicate = تم تحسين ملف(ملفات) { $files } — وتم استعادة { $size }.

cas-gc = تنظيف ذاكرة التخزين المؤقت غير المستخدمة (GC)

cas-done-gc = تمت إزالة { $count } تم استرداد بلو(أو تلميحات CAS غير المستخدمة ({ $size}).

settings-app-data = مجلد بيانات التطبيق

settings-open-app-data = فتح مجلد بيانات التطبيق في مستكشف الملفات

settings-folder-default = (افتراضي)

settings-folder-custom = (مخصص)

settings-folder-reset-title = العودة إلى الدليل الفرعي للتطبيقات والبيانات الافتراضي

settings-folder-pick = اختر مجلد

settings-folder-open = فتح هذا المجلد في مستكشف الملفات

settings-staging = مرحلي: { $path}

settings-purge = إزالة التجهيز

settings-purge-title = يحث منطقة التجهيز

settings-purge-running = غير متوفر أثناء تشغيل اللعبة

settings-folder-instances = الحالات

settings-folder-instances-hint = مكتبة مثالية؛ يعتمد متجر بريزم موجود أو FreesmLauncher عند التواجد

settings-folder-shared = المكتبات المشتركة والأصول

settings-folder-shared-hint = تشغيل مكتبة الاداة يتم استخراجها من

settings-folder-versions = الإصدارات

settings-folder-versions-hint = إصدار البيانات الوصفية و الأحجار

settings-folder-mods = المودات

settings-folder-mods-hint = مجلد المودات المركزية / ذاكرة التخزين المؤقت

settings-folder-icons = أيقونات

settings-folder-icons-hint = أيقونات مثيل مخصصة

settings-folder-java = مرات تشغيل جافا

settings-folder-java-hint = تحميل تلقائي لـ Java

settings-folder-skins = جلود

settings-folder-skins-hint = مخزن المظاهر المحلية و أغطية مجانية

settings-folder-downloads = التنزيلات

settings-folder-downloads-hint = التنزيلات والتجهيز المؤقت

settings-folder-servers = خوادم

settings-folder-servers-hint = جذر مدير الخادم (مجلد واحد لكل خادم)

settings-api-title = الخدمات

settings-api-desc = المفاتيح الاختيارية لتطبيقات API طرف ثالث. يعمل المشغل بالكامل بدونهم - كل تدفق افتراضي هو المفتاح.

settings-cf-key = لعنة تصنيع مفتاح API

settings-cf-configured = (تكوين)

settings-cf-not-set = (لم يتم تعيين)

settings-cf-desc = اختياري: احصل على المفتاح الخاص بك من CurseForge for Studios، أو احصل على المفتاح عن طريق Freesm Launcher إذا كنت تفضل ذلك. يستخدم من قبل متصفح تعديل CurseForge داخل التطبيق والتحميل التلقائي للمودات من حزم اللعنة المستوردة؛ محفوظة محليا ولا يتم حزمها أبدا.

settings-cf-enabled = تمكين تكامل اللعنة

settings-cf-enabled-hint = إيقاف تشغيل كل مكالمة API لعنة التصنيع. يستمر تشغيل الواردات غير المفتاحية وتحميلات المودين.

settings-cf-get-key = احصل على مفتاح API لعنة اللعنة في console.curseforge.com

settings-cf-placeholder-saved = • ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية: ثانية) (محفوظة - ألصق مفتاح جديد للاستبدال)

settings-cf-placeholder = لصق مفتاح API لعنة التصفح

settings-cf-save-title = حفظ مفتاح API لعنة التجانس (مسح فارغ)

settings-cf-saved = تم حفظها. حزم اللعنة المستوردة ستحل تنزيلات المود.

settings-cf-cleared = تم تنظيفه. يظل تدفق المفتاح صفر (المودات الأساسية للمودينث + الاستيراد اليدوي) نشطا.

settings-a11y-title = إمكانية الوصول

settings-a11y-desc = ملفات تعريف مساعدة تقوم بتكييف الاقتراحات، تثبيت وإعداد ما قبل الإطلاق لمستخدمي قارئ الشاشة والتعريف.

settings-blind-title = الوضع المكفوف

settings-blind-desc = قارئ الشاشة والتنقل الصوتي. يقترح الوصول إلى Minecraft والوحدات المكانية - الصوتية على Fabric؛ يوصى بشدة بالفانيليا أو الأفق الفوريزون.

settings-blind-aria = وضع المكفوفين (قارئ الشاشة والتنقل الصوتي): اقترح وصول Minecraft على الفانيليا أو الأفق

settings-blind-toggle = تبديل الوضع المكفوف

settings-deaf-title = وضع الصم

settings-deaf-desc = الإيضاحات التوضيحية المغلقة والمقالات الصوتية البصرية. تفعيل عرض الترجمة:true in Options.txt قبل كل عملية إطلاق واقتراح موديلات مرئية صوتية.

settings-deaf-aria = وضع الصم (التسميات التوضيحية المغلقة ومقتطفات الصوت المرئي): فرض الترجمة المسلسلة الصحيحة في الخيارات.txt قبل الإطلاق واقتراح موجات مرئية صوتية

settings-deaf-toggle = تبديل وضع الصم

settings-a11y-status = وضع المكفوفين هو { $blind }. وضع الصم هو { $deaf}.

settings-about-title = حول وتحديثات

settings-about-desc = بناء معلومات وروابط المشروع.

settings-about-version = TwilightMC { $version}

settings-about-channel = بيتا

settings-github = GitHub repository

settings-releases = الإصدارات (المباني المستقرة)

settings-report = الإبلاغ عن مشكلة

settings-kofi = الدعم في Ko-fi

settings-about-footer = منصة إطلاق مفتوحة المصدر لـ Minecraft. Vanilla, Fabric and Quilt اليوم؛ المزيد من التنزيلات في مراحل لاحقة.

## Edit instance

edit-sections-aria = أقسام مثيل

edit-back = العودة إلى الصفحة الرئيسية

edit-components = مكونات الإصدار

edit-mods = المودات

edit-screenshots = لقطات الشاشة

edit-logs = السجلات

edit-settings = الإعدادات

edit-components-title = مكونات الإصدار

edit-components-desc = الإصدار يتكدس تشغيل هذا المثيل.

edit-components-mc = Minecraft { $version}

edit-components-loader = التحميل: { $loader}

edit-components-last = آخر تشغيل: { $date}

edit-components-never = أبداً

edit-components-future = تحويل مكون الإصدار إلى الأراضي (صعودا / نزولا مع التقدم) في مرحلة لاحقة.

edit-mods-desc = كل .jar في مجلد مودز هذه الحالة؛ تبديل إعادة تسميته في مكانه.

edit-mods-installed = مثبت ({ $count})

edit-filter-mods = تصفية الإضافات المثبتة…

edit-get-more-mods-title = تصفح وتثبيت المودات مباشرة من Mrinth

edit-get-more-mods = احصل على المزيد من المودات

edit-enable = تمكين

edit-disable = تعطيل

edit-delete-mod = حذف { $name}

edit-mods-loading = تحميل المودات…

edit-mods-empty = لم يتم تثبيت مودز — استخدم إضافة مودة لاختيار ملفات .jar ، أو الحصول على المزيد من الموديات.

edit-add-mod = Add Mod

edit-open-mods = فتح مجلد المودات

edit-open-mods-title = يفتح مجلد المودرات المثيلة

edit-worlds = عوالم

edit-worlds-title = عوالم

edit-worlds-desc = عوالم اللاعب الواحد في ماينكرافت/حفظ. النسخ الاحتياطي هي أرشيف مضغوط في مجلد النسخ الاحتياطي للمثال.

worlds-installed = عوالم ({ $count})

worlds-launch = تشغيل

worlds-launch-title = يبدأ اللعبة مباشرة إلى { $name}

worlds-backup = النسخ الاحتياطي

worlds-backup-title = Zips { $name } في مجلد النسخ الاحتياطي

worlds-backup-done = النسخ الاحتياطي { $name } → { $path}

worlds-loading = تحميل العوالم…

worlds-empty = لا عوالم حتى الآن - أنشئ عالماً في اللعبة ويظهر هنا.

worlds-backups = النسخ الاحتياطي ({ $count})

worlds-backups-empty = لا توجد نسخ احتياطية حتى الآن — استخدم النسخة الاحتياطية لتضليل العالم.

worlds-open-backups = فتح مجلد النسخ الاحتياطي

worlds-open-backups-title = يفتح نموذج مجلد النسخ الاحتياطي

worlds-restore-title = استعادة العالم داخل { $name } إلى مجلد حفظ

worlds-restore-confirm-title = استعادة هذا النسخ الاحتياطي؟

worlds-restore-confirm = استعادة العالم داخل { $name } يحل محل المجلد العالمي الحالي بنفس الاسم. يجب ألا تكون اللعبة قيد التشغيل.

worlds-restore-done = استعاد العالم من { $name}.

edit-resourcepacks = حزم الموارد

edit-resourcepacks-title = حزم الموارد

edit-resourcepacks-desc = حزمة الأرشيف في ماينكرافت/أقراص الموارد، الأحدث أولاً.

edit-shaderpacks = حزم المشاهدة

edit-shaderpacks-title = حزم المشاهدة

edit-shaderpacks-desc = أرشيف الشبح في Minecraft/Shaderpackes، الأحدث أولاً.

packs-installed = مثبت ({ $count})

packs-loading = تحميل الحزم…

packs-empty = لا توجد حزم حتى الآن – قم بتنزيل واحدة من Modrinth أو قم باستيراد .zip.

packs-browse-packs = تصفح حزم الموارد على المعضلة

packs-browse-shaders = تصفح حزم شاطئ على المعضلة

packs-browse-title = البحث عن الحزم المتوافقة مع هذا البناء

packs-add = استيراد .zip…

packs-add-title = اختر أرشيف الحزمة لاستيرادها

packs-open-packs = فتح مجلد حزم الموارد

packs-open-packs-title = يفتح مجلد مستودعات الموارد

packs-open-shaders = فتح مجلد حزم اللمس

packs-open-shaders-title = يفتح مجلد حزم الظلال

packs-download = تنزيل

packs-download-title = تحميل الحزمة المحددة في مجلد الحزم

packs-downloaded = تم تنزيل { $name}.

packs-delete-confirm-title = حذف هذه الحزمة؟

packs-delete-confirm = إزالة { $name } من مجلد الحزم للجيد.

packs-fonts-confirm-title = حزمة الموارد تحتوي على خطوط

packs-fonts-confirm =
    { $name } يحتوي على { $count } { $count ->
        [one] الخط
       *[other] ملفات الخط
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 والأحدث يمكن تنفيذ التعليمات البرمجية من خط مضرر.ttf في حزمة موارد (Minecraft2Shell). فقط استيراد الحزم التي تثق بها.

packs-fonts-confirm-action = استيراد على أي حال

packs-fonts-cancelled = تم إلغاء الاستيراد: { $name } يحتوي على خطوط ولم يتم نسخها.

screenshots-copy-image = نسخ الصورة

screenshots-copy-path = نسخ المسار

screenshots-copied-image = تم نسخ الصورة إلى الحافظة.

screenshots-copied-path = تم نسخ المسار إلى الحافظة.

screenshots-open-folder = فتح مجلد

screenshots-copy-image-error = لم يتم تحميل لقطة الشاشة بعد.

screenshots-preview-unavailable = المعاينة غير متوفرة

logs-copy-log = نسخ السجل

logs-copied-log = تم نسخ السجل إلى الحافظة.

logs-empty-content = (ملف سجل فارغ)

logs-select-hint = حدد سجل أو تقرير تحطم لعرض محتوياته.

screenshots-delete-confirm-title = حذف لقطة الشاشة؟

screenshots-delete-confirm = إزالة { $name } من مجلد لقطات الشاشة للجيد.

screenshots-deleted = تم حذف لقطة الشاشة.

edit-screenshots-title = لقطات الشاشة

edit-screenshots-desc = كل PNG في ماينكرافت/لقطات الشاشة، الأحدث أولاً.

edit-screenshots-loading = تحميل لقطات الشاشة…

edit-screenshots-empty = لا توجد لقطات شاشة بعد – اضغط F2 في اللعبة لالتقاط لقطة واحدة.

edit-open-screenshots = فتح مجلد لقطات الشاشة

edit-open-screenshots-title = يفتح مجلد لقطات الشاشة

edit-logs-title = السجلات

edit-logs-desc = تسجيل الملفات في Minecraft/logs، الأحدث أولاً. إخراج اللعبة مباشرة في درج وحدة التحكم.

edit-logs-loading = تحميل السجلات…

edit-logs-empty = لا توجد ملفات تسجيل حتى الآن — تظهر السجلات بعد أول تشغيل.

edit-open-log-title = فتح ملف السجل هذا

edit-open-console = فتح وحدة التحكم

edit-open-logs = فتح مجلد السجلات

edit-open-logs-title = يفتح مجلد السجلات

edit-open-crash-reports = تقارير الانهيار

edit-open-crash-reports-title = يفتح مجلد تقارير التعطل

edit-settings-title = إعدادات المثيل

edit-settings-desc = تخطيط على القرص لهذا المثال.

edit-name = اسم مثيل

edit-name-desc = اسم العرض عبر الشبكة ولوحة السياق؛ معرف المجلد يبقى قيد النظر.

edit-game-folder = مجلد اللعبة: { $path}

edit-mods-folder = مجلد التعليمات: { $path}

edit-icon-title = رمز المثيل

edit-icon-desc = اختر أيقونة مشغل مجمعة، أو توموجي، أو صورة مخصصة.

edit-change-icon = تغيير الرمز…

edit-export-title = تصدير

edit-export-desc = يحتفظ .zip بكل ملف. A . الحزمة هي حزمة 7z من الموقوف، التكوينات، الموارد وحزم التشكيلات - يتم تخطي السجلات، تقارير الأعطال والأصول.

edit-export-zip = تصدير .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = تحذير (المستخدمين المتقدمين)

edit-cleanroom-body = وتعمل غرفة التنظيف 1.12.2 على جافا الحديثة (21+). لا تستخدمه إلا إذا كنت تفهم كيف تعمل - فهي عرضة للحطام، ولا تدعمها سوى مجموعة فرعية محدودة من مودعات التصنيع.

edit-future = إعادة التسمية، تبديل التحميل وتجاوز جافا لكل مثيل الأرض في مرحلة لاحقة؛ استخدام لوحة السياق للمجموعات والنسخ.

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.

edit-assist-install = تثبيت موديلات إمكانية الوصول الموصى بها

edit-assist-installing = تثبيت…

edit-assist-installed = تم تثبيت مودات إمكانية الوصول.

## New instance wizard

wizard-type-releases = الإصدارات

wizard-type-snapshots = لقطات

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = التجارب

wizard-loader-none = لا

wizard-choose-icon = اختر رمز مثيل

wizard-change = تغيير

wizard-icon = أيقونة

wizard-instance-name-version = اسم مثيل ({ $version})

wizard-instance-name = اسم مثيل

wizard-group = مجموعة

wizard-no-group = لا توجد مجموعة

wizard-loading-versions = تحميل قائمة الإصدارات…

wizard-retry = إعادة المحاولة

wizard-type-release = الإصدار

wizard-type-snapshot = Snapshot

wizard-type-beta = بيتا

wizard-type-alpha = ألفا

wizard-type-experiment = تجربة

wizard-version = الإصدار

wizard-released = صدر

wizard-type = نوع

wizard-latest = الأحدث

wizard-no-versions = لا توجد إصدارات تطابق هذا الفلتر

wizard-search = البحث عن الإصدارات…

wizard-shown = { $count } يظهر

wizard-types = أنواع

wizard-mod-loader = Mod loader

wizard-unsupported = محمل التعديل هذا غير معتمد حتى الآن.

wizard-no-loader = لم يتم تحديد أي محمل للمود.

wizard-horizon-note = محرك روست الأصلي: يطلق عوالم فانيليا بدون جافا، باستخدام متجر الأصول المتحقق. تعيين المسار الثنائي للأفق في الإعدادات> محرك الأفق قبل أول تشغيل.

wizard-cleanroom-title = تحذير (المستخدمين المتقدمين)

wizard-cleanroom-body = وتعمل غرفة التنظيف 1.12.2 على جافا الحديثة (21+). لا تستخدمه إلا إذا كنت تفهم كيف تعمل - فهي عرضة للحطام، ولا تدعمها سوى مجموعة فرعية محدودة من مودعات التصنيع.

wizard-cleanroom-version = تنظيف الغرفة يعمل فقط Minecraft 1.12.2 - حدد هذا الإصدار للاستمرار.

wizard-legacy-warning = مستهدف Fabric Minecraft { $version } و أقدم؛ يجب أن تستخدم الإصدارات الأحدث الفاتريكية العادية.

wizard-legacy-recommended = Minecraft { $version } قبل تاريخ الفابريك الحديث - الإرث الفبريك هو المحمل الموصى به.

wizard-blind-notice = إشعار بوضع المكفوفين: المعجّل المدمج في فانيليا ماينكرافت يفتقر إلى ثلاثي الأبعاد للملاحة في العالم وتفتيش الكتل. نوصي بشدة باختيار Fabric أو Quilt باستخدام Minecraft Access.

wizard-a11y-mods = مودات إمكانية الوصول

wizard-a11y-installed = تم التثبيت مباشرة بعد إنشاء مثيل الخادوم.

wizard-a11y-qfapi = وتتم معالجة التبعيات من خلال برنامج QFAPI.

wizard-loader-version = إصدار التحميل

wizard-loading-builds = تحميل الإصدارات…

wizard-build-placeholder = الإصدار (فارغ = أحدث مستقر)

wizard-build-unavailable = بناء قائمة غير متوفرة — اكتب إصدار.

wizard-latest-stable = أحدث مستقر

wizard-unstable = (غير مستقر)

wizard-help = مساعدة

wizard-help-title = يقوم بفتح المشروع

wizard-selected = اختر Minecraft { $version}

wizard-pick = اختر نسخة للمتابعة

wizard-create-title = إنشاء مثيل

wizard-creating = إنشاء…

wizard-warning-icon = تم إنشاء مثيل ، ولكن لا يمكن تطبيق الرمز : { $error}

wizard-warning-group = تم إنشاء مثيل ، ولكن لا يمكن تعيين المجموعة: { $error}

wizard-warning-group-append = تعذر تعيين المجموعة: { $error}

wizard-warning-mod = تم إنشاء مثال، ولكن { $mod } لا يمكن تثبيتها: { $error}

wizard-warning-mod-append = { $mod } لا يمكن تثبيتها: { $error}

wizard-platforms-aria = مصادر مثالية

wizard-custom = مخصص

wizard-import = استيراد

wizard-import-title = استيراد نموذج أرشيف

wizard-import-filter = أرشيف المثيل

wizard-import-note = افحص بريم/MultiMC أو CurseForge .zip، أو .mrpack / .twpack، ثم اختر اسم مثيل والمجموعة.

wizard-import-url = مسار الأرشيف أو عنوان URL

wizard-import-inspect = فحص

wizard-import-inspecting = فحص…

wizard-import-browse = تصفح…

wizard-import-source-required = اختر أرشيفا أو لصق عنوان URL أولا.

wizard-import-preview-hint = افحص الأرشيف لمعاينة تنسيقه، إصدار Minecraft و Mod.

wizard-import-format-prism = بريزمي / MultiMC

wizard-import-format-curseforge = لعنة التصنيع

wizard-import-format-modrinth = المعضلة

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = مزعج

wizard-import-loader-quilt = غلق

wizard-import-loader-forge = تصنيع

wizard-import-loader-neoforge = نيو فورج

wizard-import-loader-legacyfabric = موسيقى قديمة

wizard-import-loader-cleanroom = تنظيف

wizard-import-loader-horizon = الأفق

wizard-import-entries = { $count } ملفات

wizard-import-overrides = { $count } تجاوزات

wizard-import-missing-title = المشكلات التي تحتاج إلى تنزيل يدوي

wizard-import-missing-hint = لا يوجد مفتاح API لعنة اللعنة تم تكوينه، أو يقوم المؤلف بحجب التنزيلات من طرف ثالث. افتح كل مشروع في المتصفح الخاص بك ووضع النجوم في مجلد مودرات مثيل المشروع.

wizard-import-open-mod = فتح المشروع { $id}

wizard-import-required = مطلوب

wizard-import-success = المستوردة "{ $name}".

wizard-import-missing-status = { $count } الوضع لا يزال بحاجة إلى تنزيل يدوي.

wizard-import-finish = إنهاء

wizard-import-install = استيراد مثيل

wizard-import-installing = استيراد…

wizard-coming-soon = قريباً

wizard-soon = قريباً

wizard-refresh = تحديث

wizard-refresh-versions-title = إعادة تحميل قائمة الإصدار Minecraft

wizard-refresh-loaders-title = قم بإعادة تحميل اصدارات المودي

wizard-loader-none-label = لا

wizard-loader-neoforge = نيو فورج

wizard-loader-horizon = الأفق (سريع)

wizard-unsupported-short = غير مدعوم

assist-minecraft-access-hint = النواة الأساسية: قارئ الشاشة و التنقل المكاني ثلاثي الأبعاد

assist-sound-physics-hint = اختياري: أصداء الصوت المكاني والاتجاه

assist-echosight-hint = رادار الصوت الاتجاه وترجمات الأولوية

assist-subtitles-hint = علامات الترجمة في الاتجاه العالمي

assist-visible-sound-hint = الملامح البارزة لصوت الكتلة/الكيان داخل العالم

assist-soundsight-hint = رنين تهديد بصري وترجمات محسنة

## Modrinth browser

modrinth-title = تصفح وتحميل مودات

modrinth-subtitle = المعدّلة · { $instance } · MC { $version }{ $loader}

modrinth-categories = الفئات

modrinth-sort = فرز

modrinth-sort-relevance = الأهمية

modrinth-sort-downloads = الأكثر تنزيلا

modrinth-sort-updated = تم تحديثه مؤخرا

modrinth-sort-newest = الأحدث

modrinth-search = البحث عن المودات…

browser-search-modrinth-mod = البحث عن المودات…

browser-search-modrinth-resourcepack = البحث في حزم الموارد المودعة…

browser-search-modrinth-shader = ابحث في ظلال الموديل…

browser-search-curseforge-mod = ابحث عن تعديلات لعنة التصنيع…

browser-search-curseforge-resourcepack = حزم موارد لعنة البحث…

browser-search-curseforge-shader = البحث عن ظلال لعنة البحث…

modrinth-searching = جاري البحث عن الموديل…

modrinth-type-to-search = اكتب للبحث.

modrinth-no-results = لا توجد موديلات لMC { $version }{ $loader } تطابق "{ $query}".

modrinth-installed = مثبت

modrinth-queued = قائمة الانتظار

modrinth-by = بواسطة { $author } · { $downloads } تحميل

modrinth-by-author = بواسطة { $author}

modrinth-download-count = { $downloads } تنزيلات

modrinth-unknown-author = غير معروف

modrinth-select = اختر مودًا لتفتيشه.

modrinth-version = الإصدار

modrinth-loading-versions = جاري تحميل الإصدارات…

modrinth-latest = آخر ({ $version})

modrinth-latest-compatible = أحدث متوافق

modrinth-no-mods = لم يتم تحديد مودات

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } selected

modrinth-clear = مسح

modrinth-review = مراجعة وتأكيد…

modrinth-review-title = مراحل كل قائمة الانتظار بالإضافة إلى التبعيات المطلوبة للتأكيد

modrinth-filters = فلاتر

modrinth-selected-version = الإصدار المحدد

modrinth-select-for-download = حدد للتحميل

modrinth-remove-from-queue = إزالة من قائمة الانتظار

curseforge-key-required = يحتاج البحث عن لعنة التصفح إلى مفتاح API الشخصي الخاص بك.

curseforge-key-hint = أضفه في الإعدادات → مفاتيح API ، أو تثبيت المودات يدوياً: قم بتنزيل .jar في المتصفح الخاص بك، ثم استخدم الإضافة في علامة التبويب Mode .

curseforge-install = تثبيت

curseforge-installed = تم تثبيت { $name}.

curseforge-imported = تم استيراد { $name } إلى مجلد المودز.

curseforge-blocked = التحميل المحظور

curseforge-fallback-title = التحميل اليدوي مطلوب

curseforge-fallback-desc = { $name } محظور للتوزيع المباشر، لذلك لا يستطيع المشغل تنزيله. قم بفتحه في المتصفح الخاص بك للتنزيل، ثم قم باستيراد .jar الذي تم تنزيله.

curseforge-open-browser = فتح في المتصفح

curseforge-import-jar = استيراد .jar…

modrinth-category-optimization = تحسين

modrinth-category-utility = الفائدة

modrinth-category-library = المكتبة

modrinth-category-worldgen = الجيل العالمي

modrinth-category-accessibility = إمكانية الوصول

modrinth-category-technology = التكنولوجيا

modrinth-category-adventure = المغامرة

modrinth-category-decoration = زخرفة

modrinth-category-mobs = الموبس

modrinth-category-equipment = المعدات

modrinth-category-food = الطعام

modrinth-category-storage = التخزين

modrinth-category-transportation = النقل

modrinth-category-game-mechanics = ميكانيكا اللعبة

## Mod download review

review-title = تأكيد التحميل

review-desc = أنت على وشك تنزيل المودات التالية - سيتم تنزيل صفوف فقط مع الشيك.

review-resolving = حل المودات وتبعياتها…

review-mod = Mod

review-version = الإصدار

review-file = ملف

review-source = المصدر

review-size = الحجم

review-required-by = مطلوب بواسطة { $mods}

review-already-installed = مثبت مسبقاً

review-selection = إختيارك

review-advisory = تخط: { $note}

review-empty = قائمة الانتظار فارغة.

review-downloading =
    تنزيل { $count } { $count ->
        [one] الملف
       *[other] الملفات
    }…

review-will-download = { $selected } من { $total } صفوف سيتم تنزيلها

review-back = الرجوع

review-confirm = تأكيد و تنزيل

review-confirm-button = جاري تحميل…

review-confirm-title = تحميل كل ملف تم التحقق منه (SHA-1) إلى مجلد مودرات هذه الحالة

review-downloaded =
    تم تنزيل { $count } { $count ->
        [one] Mod file
       *[other] Mod files
    }.

review-download-failed = فشل التنزيل: { $error}

## Pack install modals

install-title = Install Modpack

install-reading = باقة القراءة…

install-instance-name = اسم مثيل

install-busy = تثبيت…

install-confirm = Install Modpack

install-title-attr = وضع تنزيلات الحزمة والتجاوزات في مثيل جديد

install-files = { $count } ملفات

install-downloaded-title = { $downloads } تم تحميل, { $overrides } تجاوزات مستخرجة

install-vanilla = Vanilla

install-latest-stable = (أحدث مستقر)

twpack-title = Import .twpack

twpack-reading = باقة القراءة…

twpack-desc = وضع حزمة السفن، تكوينها، حزم الموارد وحزم التشكيل، لا تسجل أبدا، تقارير تحطم أو السكان الأصليين. يتم التحقق من صحة كل مسار أرشيف قبل الاستخراج.

twpack-import-busy = استيراد…

twpack-import = Import .twpack

twpack-import-title = التحقق من صحة كل مسار أرشيف، ثم الاستخراج إلى مثيل جديد

twpack-entries = { $count } سجلات

## Icon picker

icons-title = رمز المثيل

icons-close = أغلق

icons-close-aria = إغلاق منتقي الأيقونة

icons-sources-aria = مصادر الأيقونة

icons-tab-prism = بريمي / فرايز

icons-tab-legacy = كلاسيكي (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = صورة مخصصة…

icons-choose-aria = اختر رمز مثيل

icons-custom-desc = اختر PNG، JPG، SVG، WEBP أو ICO من القرص. يتم نسخ الملف إلى دليل الحالة ، لذلك يبقى المثال قائما بذاته.

icons-copying = نسخ…

icons-choose-file = اختر الملف…

## Accent picker

accent-builtin = مدمج

accent-preset-title = { $name } لكنة

accent-preset-aria = { $name } لون اللكنة

accent-custom = لون اللكنة المخصص

accent-hex = قيمة hex

accent-invalid = hex غير صالح

accent-live = معاينة حية

## 3D skin viewer

skin-3d-unavailable = معاينة ثلاثية الأبعاد غير متوفرة

skin-outer-toggle = تبديل الطبقة الخارجية للقبعة / السترة

skin-outer = الطبقة الخارجية: { $state}

## Servers

servers-title = الخوادم و P2P

servers-new = خادم جديد

servers-scanning = جارٍ فحص الخوادم…

servers-empty-title = لا توجد خوادم محلية بعد

servers-empty-body = إنشاء واحد مع المعالج - فانيا، الورق، بوربور، فابريتش أو الروست-الأصلي اليقطينMC.

server-state-running = تشغيل

server-state-starting = البدء

server-state-stopping = التوقف

server-state-stopped = توقفت

server-connect = اتصال Minekube

server-tunnel-active = نفق نشط

server-waiting-endpoint = في انتظار نقطة النهاية…

server-offline = غير متصل

server-copy-share = نسخ رابط المشاركة

server-start-tunnel = ابدأ بتفعيل النفق

server-reinstall-connect = (إعادة تثبيت) البرنامج المساعد للاتصال

server-offline-notice = إشعار الخادم دون اتصال: مع online-mode=false، يمكن لأي شخص الاتصال باستخدام أي اسم مستخدم أو مسرح مسؤول مستخدمي UID.

server-install-authme = تثبيت AuthMeReloed (موصى به للخوادم غير المتصلة)

server-graceful-stop = التوقف عن العمل

server-start = ابدأ

server-restart = إعادة التشغيل

server-open-folder = فتح مجلد

server-edit-properties = تعديل الخصائص

server-delete = حذف

server-no-output = لا يوجد إخراج بعد — بدء تشغيل الخادم.

server-console-running = أمر وحدة التحكم…

server-console-stopped = بدء تشغيل الخادم أولاً

server-props-aria = تعديل خصائص الخادم

server-props-title = الخادم.الخصائص — { $id}

server-props-saved = تم حفظ الخصائص — أعد تشغيل الخادم للتطبيق.

server-action-failed = فشل إجراء الخادم

server-save-failed = فشل الحفظ

server-authme-installed = تم تثبيت المصادقة في الملحقات/.

server-connect-installed = منيكوب توصيل البرنامج المساعد المثبت في الإضافات / .

server-share-copied = شارك العنوان نسخه – أرسله إلى أصدقائك!

server-share-copy-failed = فشلت نسخ - حدد العنوان يدويا.

server-delete-title = حذف الخادم؟

server-delete-message = هذا يزيل دليل الخادم وكل ملف داخله.

server-created = تم إنشاء الخادم { $name }.

server-orphaned-badge = الأيتام (التامة)

server-kill-orphaned = اقتل العملية اليتيمة

server-connect-status-disabled = معطل

server-connect-instructions = ينضم الأصدقاء عبر الإنترنت عبر عنوان المشاركة أثناء تشغيل الخادم - لا يوجد منفذ استرجاعي. يبدو العنوان مثل yourname.connect.minekube.net.

server-connect-enable = تمكين الاتصال

server-connect-disable = تعطيل الاتصال

server-connect-install = تثبيت الإضافة

server-connect-remove = إزالة الاتصال

server-connect-enabled-toast = تم تمكين اتصال Minekube - تثبيت المكون الإضافي على تشغيل الخادم التالي.

server-connect-disabled-toast = اتصال Minekube معطل.

server-connect-removed = تمت إزالة البرنامج المساعد لوصلات Minekube.
# server control panel

servers-manage = إدارة

server-tab-console = وحدة

server-tab-files = الملفات

server-tab-properties = الخصائص

server-tab-startup = Startup

server-tab-backups = النسخ الاحتياطية

server-tab-network = الشبكة

server-metric-cpu = المعالج

server-metric-memory = الذاكرة

server-metric-disk = قرص

server-metric-uptime = وقت التحديث

server-metric-state = الولاية

server-metric-disk-hint = الحجم الإجمالي لمجلد الخادم.

server-address-label = عنوان الخادم

server-address-copied = تم نسخ عنوان الخادم.

server-copy-address = نسخ عنوان الخادم

server-props-native-hint = الخوادم الأصلية تحافظ على منفذها في Pumpkin.toml - يتم تطبيق منفذ الخادم فقط هنا.

server-startup-preview = أمر بدء التشغيل

server-startup-memory-min = الحد الأدنى للذاكرة (MiB)

server-startup-memory-max = الذاكرة القصوى (MiB)

server-startup-port = المنفذ

server-startup-jvm-flags = أعلام JVM مخصصة

server-startup-jvm-hint = تم فصل الفراغ؛ تم إدخاله قبل أعلام الذاكرة.

server-startup-java = وقت تشغيل جافا

server-startup-java-hint = يختار فارغ أفضل وقت تشغيل تلقائي لاصدار الخادم.

server-startup-eula = قبول تلقائي لـ EULA

server-startup-eula-hint = كتابة eula=true عند البدء؛ إيقاف القبول يبقى معلقاً حتى تقوم بتحرير eula.txt.

server-startup-running-block = أوقف الخادم قبل تحرير بدء تشغيله.

server-startup-saved = تم حفظ بدء التشغيل - تم تطبيقه في البداية التالية.

server-files-name = الاسم

server-files-size = الحجم

server-files-modified = معدّل

server-files-new-folder = مجلد جديد

server-files-folder-name = اسم المجلد

server-files-folder-created = تم إنشاء المجلد.

server-files-upload = تحميل الملفات

server-files-uploaded = { $count } ملف (ملفات) تم تحميله.

server-files-archive = الأرشيف المحدد

server-files-archived = أرشيف إلى { $name}

server-files-delete-selected = حذف المحدد

server-files-delete-confirm = حذف { $count } إدخالات مختارة؟

server-files-deleted = { $count } تم حذف عنصر (عناصر).

server-files-not-editable = فقط تكوينات النص يمكن تعديلها هنا — استخدم المجلد المفتوح للملفات الأخرى.

server-files-empty = هذا المجلد فارغ.

server-files-editor-title = محرر النص

server-files-unsaved = التغييرات غير المحفوظة

server-files-discard = تجاهل

server-files-saved = تم حفظ الملف.

server-backups-desc = النسخ الاحتياطي يرسل العالم و تكوينات الهوية في مجلد النسخ الاحتياطي للخادم.

server-backups-create = إنشاء نسخة احتياطية

server-backups-created = أنشئ

server-backups-created-toast = تم إنشاء النسخ الاحتياطي.

server-backups-empty = لا توجد نسخ احتياطية حتى الآن.

server-backups-restore = استعادة النسخ الاحتياطي؟

server-backups-restore-confirm = استعادة { $name } فوق ملفات الخادم الحالية؟

server-backups-restored = تم استعادة النسخ الاحتياطي — أعد تشغيل الخادم للتطبيق.

server-backups-delete-confirm = حذف { $name}؟

server-network-connect-desc = اتصال Minekube يعطي هذا الخادم عنوان المشاركة العامة. فعله في معالج الإنشاء.

## New server wizard

newserver-title = خادم جديد

newserver-aria = خادم جديد

newserver-step1 = اختر برنامج الخادم.

newserver-checking = التحقق من الإصدارات المتاحة…

newserver-cpu = مستضيف هدف المعالج: { $target } — يتم مطابقة الإصدارات الأصلية معها ({ $label}).

newserver-step2 = اختر الإصدار ل { $software}.

newserver-fetching = جلب الإصدارات…

newserver-step3 = الاسم والميناء والذاكرة.

newserver-name = اسم الخادم

newserver-name-placeholder = الخادم الخاص بي

newserver-port = المنفذ

newserver-memory = الذاكرة: { $min }-{ $max } MiB

newserver-max-below-min = الحد الأقصى للذاكرة أسفل دقيقة - يتم تخطي العلم.

newserver-step4 = من يمكنه الوصول إلى الخادم؟

newserver-local = محلي فقط

newserver-local-desc = الشبكة المحلية والمستضيف المحلي - لا نفق.

newserver-connect = تمكين نفق اتصال Minekube

newserver-connect-desc = انضم الأصدقاء عبر الإنترنت بدون إعادة توجيه المنفذ (connect.minekube.com).

newserver-offline = وضع دون اتصال (online-mode=false)

newserver-offline-desc = يسمح للعملاء المصطهرين/ أطراف ثالثة. يوصى TwilightMC AuthMeReloed لهذه الخوادم.

newserver-offline-warning = إشعار الخادم دون اتصال: مع online-mode=false، يمكن لأي شخص الاتصال باستخدام أي اسم مستخدم أو مستخدم مسؤول مسرف. يمكنك بنقرة واحدة تثبيت AuthMeReloed من بطاقة الخادم بعد ذلك.

newserver-create = إنشاء خادم

newserver-creating = إنشاء…

newserver-next-networking = التالي: الربط الشبكي

newserver-next = التالي

newserver-back = الرجوع

software-paper-note = خادم بوكيت ذو أداء عالي

software-purpur-note = شكل ورقي، الحد الأقصى للتكوين

software-vanilla-note = خادم Mojang الرسمي

software-fabric-note = محمل مودر خفيف الوزن

software-pumpkin-note = خادم أصلي متعدد الوصلات

software-velocity-note = وكيل حديث (لا عالمي)

software-forge-note = مودي محمل - المثبت التلقائي

software-neoforge-note = محمل المود، المثبت التلقائي

software-steel-note = الخادم الأصلي، التحميل التلقائي

## BareBones gate

barebones-title = قالب BareBones مطلوب

barebones-aria = قالب BareBones مطلوب

barebones-message = تتطلب غرفة التنظيف مودفات قالب BareBones (Cleanroom) (الفتح، MixinBooter، تكوين في أي وقت، Scalar Legacy) لتشغيل 1.12.2 بأمان.

barebones-install = تثبيت المودات الأساسية من Modrinth - لا حاجة إلى مفتاح

barebones-install-note = الفجوة، MixinBooter، تكوين في وقت 1.12.2 (نسي)

barebones-import = استيراد ملف تنزيل.zip…

barebones-import-note = لعنة تشكيل حزمة zip (manifest.json + overrides/)

barebones-open = فتح قالب BareBones على لعنة التصنيع

barebones-open-note = قم بتنزيل الرمز البريدي هناك، ثم قم باستيراده أعلاه

barebones-scalar = Scalar Legacy هو CurseForge-وحده: التثبيت بنقرة واحدة يغطي الثلاث الأخرى والمرور بدون البوابة.

barebones-close = أغلق

barebones-launch = الإطلاق 1-12-2

barebones-installed =
    تم تثبيت { $count } { $count ->
        [one] الأساسية
       *[other] Mods
    }: Fugue, MixinBooter, Configytime.

barebones-scalar-note = Scalar Legacy هو لعنة فورج فقط وتم تخطي البوابة بدون ذلك. استورد برقية BareBones كاملة إذا كنت تريد ذلك أيضا.

barebones-imported =
    تم استيراد { $name } { $version }: { $count } { $count ->
        [one] تجاوز الملف
       *[other] تجاوز الملفات
    }.

barebones-skipped =
    { $count } { $count ->
        [one] لم يتم تنزيل ملف التعديل المدرج
       *[other] ملفات التعديل المدرجة
    } - أضف مفتاح API لعنونة التجانس في الإعدادات> مفاتيح API لجلبها تلقائياً.

barebones-import-filter = موديباك لعنة التصنيع

barebones-import-title = استيراد موديل بوك zip لعنونة التصنيع

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = إسقاط .mrpack أو .twpack هنا

install-modpack-or-paste = أو لصق المسار / URL أدناه

install-modpack-placeholder = C:\downloads\pack.mrpack <unk> https://modrinth.com/…

install-modpack-installing = تثبيت…

install-modpack-install = تثبيت .mrpack

delete-title = حذف مثيل

delete-body = حذف { $name } وجميع ملفاته اللعبة؟

delete-move-trash = الانتقال إلى سلة المهملات

delete-move-trash-title = نقل المجلد إلى .twilight سلة المهملات بجانب مثيلات الجذر

delete-permanently = حذف بشكل دائم

delete-permanently-title = إزالة دليل المثيل هذا بشكل دائم

prompt-rename-title = إعادة تسمية المثيل

prompt-rename-message = اختر اسم عرض جديد لـ { $name}.

prompt-rename-placeholder = اسم مثيل

prompt-rename-confirm = إعادة تسمية

dialog-export-instance = تصدير مثيل

dialog-export-twpack = تصدير مثيل ك.twpack

dialog-export-zip = تصدير مثيل ك.zip

filter-zip-archive = أرشيف Zip

filter-twilight-pack = باقة الشفق

filter-images = الصور

filter-mods = المودات

edit-add-mods-title = إضافة مودات

dev-warning-banner = وضع المطور/ غير المدعوم: المطور غير الموقع يبني، HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1، و --المطور - اللاعب الواحد غير مدعوم وقد يؤدي إلى إفساد العوالم أو قطع الحفظ.

dev-copy-command-unredacted = نسخ أمر الإطلاق الغير منقح (يحتوي على الرموز المميزة)

dev-copied-command-unredacted = تم نسخ أمر الإطلاق غير المعدل--إبقائه خاصًا.

dev-unredacted-warning = يحتوي هذا الأمر على رموز الجلسة المباشرة. انسخها فقط لتصحيح الأخطاء المحلية ولم تشاركها أبدا.

dev-provenance = مصدر

settings-dev-horizon = أعلام مطور الأفق

settings-dev-horizon-desc = هذه الأعلام تؤثر على اطلاق أفق (الأصلي Rust) فقط، ويتم حقنها فقط عندما يتم تمكين وضع المطور.

settings-dev-horizon-offline = تعيين HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-fro-source / غير موقع)

settings-dev-horizon-single-player = مرر --مطور-لاعب واحد

settings-dev-horizon-allow-unsigned = السماح لثنائيات الأفق غير الموقعة أو المحلية من مصدر البناء

settings-dev-rss = عملية التشغيل RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = مراحل الإطلاق الأخيرة

settings-dev-phase-preflight = ما قبل الطيران

settings-dev-phase-assets = الأصول

settings-dev-phase-natives = السكان

settings-dev-phase-spawn = توالد

settings-dev-phase-total = المجموع

settings-dev-ms = { $value } مللي ث

settings-dev-no-launch = لم يقاس الإطلاق بعد.

settings-dev-history = تاريخ إطلاق المطور

settings-dev-history-desc = سجل مصدر متقطع لعمليات الإطلاق التي تم القيام بها في وضع المطور.

settings-dev-history-clear = مسح المحفوظات

settings-dev-history-clear-confirm = مسح جميع عمليات تشغيل المطور المسجلة؟

settings-dev-history-cleared = تم مسح تاريخ إطلاق المطور.

settings-dev-history-empty = لم يتم تسجيل عمليات تشغيل المطور.

settings-dev-history-flags = الأعلام

settings-dev-config-redacted = يتم تعديل المفاتيح والعملات الرمزية الحساسة تلقائياً.

dev-mode-tap-hint = اضغط على { $remaining } عدة مرات لفتح «وضع المطور».

dev-mode-disabled = وضع المطور معطل.

dev-mode-active = وضع المطور

dev-mode-badge = المطور

settings-dev-master = تمكين وضع مطور التطبيقات

settings-dev-master-desc = التبديل الرئيسي لأجهزة التشخيص، أعلام التصحيح ومصدر مطور الأهيريزون. قم بتشغيله يخفي كل أداة مطورة على الفور.

about-brand-title = TwilightMC { $channel } v{ $version}

about-workspace = مساحة العمل v{ $version}

about-host = المضيف { $os } / { $arch}

about-updates-title = التحديثات

about-updates-desc = التحديثات هي دائما اختيارك: TwilightMC لا يقوم أبدا باستطلاع خادم في الخلفية أو يقوم بتثبيت أي شيء بدون النقر الخاص بك.

about-updates-deferred = يوجد في خريطة الطريق ما قبل بيتا الزر "التحقق من التحديثات" الذي يدرك القناة. حتى ذلك الحين، استخدم صفحة الإصدارات لمراجعة العلامات و الاختبار.

about-update-channel = تحديث القناة

about-update-check = التحقق من وجود تحديثات

about-update-checking = Checking GitHub Releases…

about-update-current = الإصدار الحالي: { $version}

about-update-latest = آخر ما حدث في { $channel }: { $tag}

about-update-newer = وهناك إصدار أحدث متاح.

about-update-current-ok = أنت تحديث على هذه القناة.

about-update-open = فتح صفحة الإصدار

about-update-notes = ملاحظات الإصدار

about-update-error = فشل التحقق من التحديث: { $error}

about-update-checksums = التحقق من checksums.sha256 قبل تشغيل أي نسخة تم تنزيلها.

about-channels-title = نظرة عامة للقناة

about-channel-stable = اسطبل

about-channel-stable-desc = الاطلاقات المدعومة تماماً؛ اصلاح الشوائب الأرض فقط على آخر قاصر مستقر.

about-channel-star = نجوم (بيتا)

about-channel-star-desc = التجميد الكامل للميزات من فرع بيتا؛ فقط إصلاح الشوائب والأراضي المصقولة هناك.

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = معاينة المباني السريعة الحركة؛ قد تتغير الصيغ والأعلام بين الإصدار.

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = البناء المتدحرج من الأساس، استبدل في كل دفعة؛ لم تصحح أبدا.

about-ecosystem-title = دعم النظام الإيكولوجي

about-link-issues = أبلغ عن خلل

about-link-crowdin = ترجمات كراودِن

about-link-cas = تأجوج-كاس على الكدش.يو

about-link-discord = مجتمع ديسكورد

about-support-title = الدعم الطوعي

about-support-desc = TwightMC مجاني، وخالي من الإعلانات وخالي من القياسات عن بعد: مستحضرات التجميل لا تباع أبدا. مساهمات Ko-fi طوعية وتذهب إلى تكاليف توقيع الشفرة في المستقبل.

about-security-title = الأمن والترخيص

about-security-desc = لم يتم توقيع الثنائيين. تحقق من التنزيلات ضد checksums.sha256 وإعادة استنساخها من سير عمل GitHub العام قبل التشغيل.

about-license-desc = ترخيص متعدد الطبقات: صناديق المنافع العامة (بما في ذلك twight-cas) هي Apache-2.0؛ ومنصة التشغيل وصناديق التطبيقات هي AGPL-3.0-أو لاحقاً.

about-credits-desc = الائتمانات: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catpuccin and Twitter Twemoji (CC-BY 4.0)؛ بفضل chery_on_top and mimoji لإلهام المكفوفين/الصمم.

about-credits-discord = ديسكورد Sabatank

## Java auto-download

settings-java-autodownload-title = التنزيل التلقائي لجافا

settings-java-autodownload-desc = قم بتحميل JDK/JRE من البائعين الرسميين إلى مجلد Java Runtimes الذي تم تكوينه. يتم التحقق من الفحوص المنشورة قبل الاستخراج.

java-download-major = إصدار جافا

java-download-action = تحميل وتثبيت

java-download-working = جارٍ تنزيل Java { $major}.

java-download-done = تم تثبيت Java { $major }: { $path}

java-download-error = فشل التنزيل: { $error}

## Launcher Home

settings-crash-title = تقارير الأعطال المجهولة

settings-crash-desc = مغلق بشكل افتراضي. لا شيء يتم جمعه أو إرساله في الخلفية. العطل يفتح معاينة مسبقة للتقرير المنقح، وتقرر ما إذا كنت تريد نسخه، أو فتح مشكلة، أو إرساله.

settings-crash-enabled = تمكين معاينات تقرير الأعطال

settings-crash-prompt = السؤال قبل إرسال تقرير تحطم

settings-crash-endpoint = تقرير نقطة النهاية

settings-crash-endpoint-hint = نقطة نهاية HTTPS اختيارية مستخدمة من قبل زر الإرسال.

settings-crash-saved = تم حفظ إعدادات تقرير التعطل.

crash-title = تقرير الأعطال (مجهول)

crash-warning = مراجعة كل سطر أدناه. لا يوجد شيء يتم إرساله إلا إذا قمت بالنقر على إرسال.

crash-no-endpoint = لا توجد نقطة نهاية تم تكوينها – انسخ التقرير أو فتح مشكلة بدلا من ذلك.

crash-disable = لا تسأل مرة أخرى

crash-copy = نسخ التقرير

crash-copied = نسخ إلى الحافظة.

crash-issues = فتح متتبع المشكلة

crash-send = إرسال التقرير

## Developer debug protocol

crash-sending = إرسال…

crash-sent = تم إرسال التقرير.

crash-error = فشل الإرسال: { $error}

crash-close = أغلق

header-back-home = العودة إلى الصفحة الرئيسية

nav-back-home-title = العودة إلى الصفحة الرئيسية

client-oneclient-attribution = مودباك المجتمع بواسطة Polyfrost • جلب عبر Modrinth

client-oneclient-attribution-polyfrost = موديل المجتمع بواسطة Polyfrost • جلب من Polyfrost CDN

client-oneclient-mc-version = إصدار Minecraft

client-oneclient-fetching = جلب إصدارات OneClient…

client-oneclient-fetching-detail = قراءة الكتالوج الموقع من المعضلة

client-oneclient-refresh = تحديث كتالوج العميل

client-oneclient-empty = لا توجد إصدارات عميل متاحة الآن.

client-oneclient-install = تثبيت & تشغيل

client-oneclient-installing = تثبيت…

client-oneclient-update = التحديث و التشغيل

client-oneclient-installed = تم تثبيت { $name}

client-twilightmc-client-title = واجهة العملاء TwilightMC

client-twilightmc-client-desc = تحسين الفانيليلا+ الرسمي و مجموعة HUD

client-twilightmc-client-coming-soon = قريباً

## Accounts

settings-wallpaper = الخلفية

settings-wallpaper-desc = إظهار خلفية خلف المشغل: اختر مشهد مجمع أو استخدم صورتك الخاصة.

settings-wallpaper-none = لا توجد خلفية

settings-wallpaper-custom = صورة مخصصة

settings-wallpaper-choose-image = اختر صورة

settings-wallpaper-remove = إزالة الخلفية

settings-wallpaper-dim = القوام التراكبي

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = الدسك

settings-wallpaper-preset-ocean = المحيط

settings-wallpaper-preset-forest = الغابة

settings-emoji-pack = حزمة الرموز التعبيرية

settings-emoji-pack-desc = الأعمال الفنية المستخدمة للرموز التعبيرية عبر المشغل. الغليف المفقودة تعود إلى تويموجي.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = عمل فني تويتر · الافتراضي

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = أعمال جوجل الفنية · لون ثابت

emoji-pack-fluent-3d = ثلاثي الأبعاد متطاول

emoji-pack-hint-fluent-3d = أعمال مايكروسوفت الفنية · ثلاثية الأبعاد رائعة

emoji-pack-fluent-color = لون متسلسل

emoji-pack-hint-fluent-color = مايكروسوفت الفن · لون مسطح

emoji-pack-fluent-flat = مسطح مقوى

emoji-pack-hint-fluent-flat = مايكروسوفت الفن · الحد الأدنى من المسطح

emoji-pack-fluent-high-contrast = التباين الزائد العالي

emoji-pack-hint-fluent-high-contrast = مايكروسوفت الأعمال الفنية · تباين جريء

cas-stats-reflinks = الأرقام: { $count}

cas-stats-hardlinks = الروابط الصعدة: { $count}

cas-stats-junctions = الغازات: { $count}

cas-stats-symlinks = الروابط الرمزية: { $count}

cas-stats-copies = النسخ: { $count}

server-tab-overview = نظرة عامة

server-tab-analytics = التحليلات

server-tab-filesystem = نظام الملفات

server-tab-snapshots = لقطات

server-tab-schedules = الجداول

server-tab-resources = الموارد

server-tab-settings = الإعدادات

server-tab-activity = النشاط

server-overview-loader = محمل

server-overview-software = البرمجيات

server-overview-version = الإصدار

server-overview-java = وقت تشغيل جافا

server-overview-java-auto = اكتشاف تلقائي

server-overview-port = المنفذ

server-overview-disk-of = من { $total}

server-overview-recent = أحدث نشاط

server-overview-no-activity = لا يوجد نشاط مسجل حتى الآن.

server-analytics-desc = عينات حية أثناء تشغيل الخادم؛ يتم الاحتفاظ بالتاريخ لهذه الجلسة.

server-analytics-cpu = المعالج

server-analytics-memory = الذاكرة (MiB)

server-analytics-disk = قرص

server-analytics-uptime = وقت التحديث

server-analytics-samples = { $count } عينات

server-analytics-avg = متوسط

server-analytics-peak = الذروة

server-analytics-session = الجلسة

server-analytics-empty-title = لا توجد عينات بعد

server-analytics-empty = ابدأ الخادم لجمع عينات من المعالج الحي والذاكرة والقرص وأوقات الفراغ.

server-snapshots-desc = لقطات 'snapapauts/' خفيفة الوزن في الوقت (الإصدار، الحجم، الطوابع الزمنية، الملاحظة، مختلفة)؛ متميزة عن 'النسخ الاحتياطية/`.

server-snapshots-create = إنشاء لقطة

server-snapshots-created-toast = تم إنشاء لقطة.

server-snapshots-empty = لا توجد لقطات حتى الآن.

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = استعادة { $name } فوق ملفات الخادم الحالية؟

server-snapshots-restored = تم استعادة لقطة – أعد تشغيل الخادم للتطبيق.

server-snapshots-delete-confirm = حذف { $name}؟

server-schedules-desc = المهام المتكررة التي يعمل بها المشغل أثناء تشغيل الخادم.

server-schedules-add = إضافة جدول

server-schedules-empty = لا توجد جداول حتى الآن.

server-schedules-action = اجراء

server-schedules-command = إرسال أمر وحدة التحكم

server-schedules-snapshot = إنشاء لقطة

server-schedules-restart = إعادة تشغيل الخادم

server-schedules-command-label = أمر وحدة التحكم

server-schedules-interval = كل (ثانية)

server-schedules-interval-hint = الحد الأدنى 10 ثوان.

server-schedules-enabled = تمكين

server-schedules-run-now = تشغيل الآن

server-schedules-executed = تم تنفيذ الجدول.

server-schedules-created = تمت إضافة الجدول.

server-schedules-deleted = تمت إزالة الجدول.

server-schedules-needs-command = أدخل أمر وحدة التحكم لإرساله.

server-schedules-never = لا

server-schedules-on = تشغيل

server-schedules-off = متوقف

server-schedules-toggle = تبديل هذا الجدول الزمني

server-schedules-delete-confirm = حذف جدول { $action}؟

server-schedules-col-action = اجراء

server-schedules-col-interval = الفاصل

server-schedules-col-last = آخر تشغيل

server-schedules-col-state = الولاية

server-schedules-interval-value = { $secs }s

server-schedules-running-only = جدولة النار فقط أثناء تشغيل الخادم.

server-resources-desc = تكوين الخادم المرئي والملحقات/المودات المثبتة.

server-resources-config = تكوين الخادم

server-resources-port = المنفذ

server-resources-max-players = الحد الأقصى للاعبين

server-resources-motd = مشرف

server-resources-difficulty = صعوبة

server-resources-gamemode = ألعاب

server-resources-online-mode = وضع الاتصال

server-resources-online-hint = الوضع على الإنترنت يرفض العملاء غير المصادقين. إيقاف تشغيله يحتاج المصادقة (AuthMeReloade).

server-resources-saved = تم حفظ الإعدادات — أعد تشغيل الخادم لتطبيقه.

server-resources-content = الإضافات و المودات

server-resources-content-empty = لم يتم تثبيت ملفات .jar بعد.

server-resources-content-hint = قم بتبديل الجار لتفعيله أو تعطيله؛ قم باستيراد المحتويات الحقيقية لإضافة محتوى.

server-resources-import = استيراد .jar

server-resources-imported = { $count } تم استيراد ملف (ملفات) jar.

server-resources-enabled = تمكين

server-resources-disabled = معطل

server-resources-folder = مجلد

server-settings-identity = هوية الخادم

server-settings-name = اسم الخادم

server-settings-name-hint = إعادة تسمية ينقل مجلد الخادم - أوقف الخادم أولا.

server-settings-rename = إعادة تسمية

server-settings-renamed = تم إعادة تسمية الخادم.

server-settings-maintenance = صيانة

server-settings-auto-eula = قبول تلقائي لـ EULA

server-settings-auto-eula-hint = كتب eula=true في كل بداية.

server-settings-orphan-none = لا توجد عملية أيتمة.

server-settings-orphan-clean = تنظيف اليتيم

server-settings-danger = منطقة الخطر

server-settings-delete-hint = إزالة دليل الخادم وكل ملف داخله.

server-activity-desc = سجل التدقيق المستمر لإجراءات المشغل لهذا الخادم (آخر 200 إدخال).

server-activity-empty = لا يوجد نشاط مسجل حتى الآن.

server-activity-col-time = الوقت

server-activity-col-event = الحدث

server-activity-col-detail = التفاصيل

server-activity-refresh = تحديث

server-activity-started = بدأ الخادم

server-activity-stopped = توقف الخادم

server-activity-killed = تم قتل الخادم

server-activity-orphan_cleaned = تم تنظيف اليتيم

server-activity-command = تم إرسال الأمر

server-activity-snapshot_created = تم إنشاء لقطة

server-activity-snapshot_restored = استعادة اللقطة

server-activity-file_modified = تم تعديل الملف

server-activity-file_uploaded = تم رفع الملف

server-activity-schedule_executed = الجدول الزمني المنفذ

server-activity-schedule_failed = فشل الجدول

server-activity-renamed = تم إعادة تسمية الخادم

server-activity-eula = تم تغيير إعدادات EULA

about-link-tangled = مرآة مرآة متداخلة (قراءة فقط)

about-credits-emoji = أعمال Emoji الفنية: Google Noto Emoji (Apache-2.0) و Microsoft Fluent Emoji (MIT) و Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = تنزيل تلقائي لـ Java...

java-download-vendor = البائع

java-download-image-type = نوع الحزمة

nav-home = المنزل

page-home-title = المنزل

page-home-subtitle = مكتبتك في لمحة

home-eyebrow = مشغل TwilightMC

home-welcome = مرحبا بعودتك, { $name}

home-welcome-guest = مرحبا بكم في TwilightMC

home-resume-hint = الدورة الأخيرة: { $name}

home-resume-empty = اختر مثالاً لبدء التشغيل

home-resume-title = تشغيل المثيل الذي تم تشغيله مؤخرا

home-resume = استئناف آخر لعبة

home-recent = الانتقال إلى الوراء

home-open-library = فتح المكتبة

home-play = تشغيل

home-open = فتح

home-open-title = فتح مجلد مثيل

home-never-played = لا تشغل ابدا

home-playtime-minutes = { $count } دقيقة لعبت

home-playtime-hours = { $count } ساعة لعبت

home-no-recent = لا توجد أمثلة تم تشغيلها مؤخرا بعد. أضف واحدة من المكتبة للبدء.

home-discover = اكتشف على المعالج

home-discover-desc = مشاريع مجتمعية متداخلة، جلبت بناء على الطلب. لا إعلانات، لا راعيين.

home-filter-mods = المودات

home-filter-modpacks = حزم

home-discover-loading = تحميل المشاريع…

home-discover-offline = دون اتصال - لم يتسن الوصول إلى المعتدلة.

home-discover-empty = لا شيء يميل الآن.

home-retry = إعادة المحاولة

home-install = تثبيت

home-installed = تم تثبيت { $name}

home-need-instance = إنشاء مثيل أولا ، ثم تثبيت المودات من Home.

home-view-project = عرض

home-system = لقطة النظام

home-servers-card = الخوادم و P2P

home-servers-card-desc = إدارة الخوادم واتصالات الأقران الخاصة بك

home-cas-card = تم حفظ مساحة CAS

home-cas-card-desc = { $size } في متجر الرابط المشترك

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = وضع المطور فقط. نقاط النهاية هذه تكشف حالة المشغل المحلي - ربطها بالمستضيف المحلي وتتطلب مفتاح API قبل الكشف عنها في أي مكان.

settings-dev-debug-http-plain-warning = Play HTTP: حركة المرور غير مشفرة.

settings-dev-debug-no-auth-warning = لا توجد مجموعة مفاتيح API: كل متصل محلي موثوق.

settings-dev-debug-http-enabled = تمكين نقطة النهاية لتصحيح أخطاء HTTP

settings-dev-debug-protocol-port = المنفذ

settings-dev-debug-http-tls = استخدام TLS

settings-dev-debug-http-bind = ربط بـ 127.0.0.1 بشكل افتراضي.

settings-dev-debug-mcp-enabled = تمكين نقطة النهاية MCP

settings-dev-debug-mcp-port = منفذ MCP

settings-dev-debug-mcp-bind = ربط بـ 127.0.0.1 بشكل افتراضي.

settings-dev-debug-require-key = يتطلب مفتاح API

settings-dev-debug-no-key = لا يوجد مفتاح تم إنشاؤه

settings-dev-debug-generate-key = توليد المفتاح

settings-dev-debug-clear-key = مسح

settings-dev-debug-copy-key = نسخ

settings-dev-debug-cert = شهادة

settings-dev-debug-cert-pending = لم يتم إنشاؤها بعد

settings-dev-debug-copy-cert = نسخ المسار

settings-dev-debug-scopes = قراءة النطاقات

settings-dev-debug-copy-mcp = نسخ إعدادات MCP

settings-dev-debug-protocol-refresh = تحديث

settings-dev-debug-protocol-export = أثر التصدير

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = لم يتم التقاط أحداث التصحيح بعد.

settings-dev-debug-key-generated = تم إنشاء مفتاح API.

settings-dev-debug-copied = نسخ إلى الحافظة.

## Packs

packs-delete-title = إزالة { $name}

wizard-modrinth-packs = حزم الموديل

wizard-modrinth-search = البحث عن المودبايت…

wizard-technic-packs = المجموعات التقنية

wizard-technic-search = البحث عن وحدات التقنيات…

wizard-atlauncher-packs = حزم وحدات ATLauncher

wizard-atlauncher-search = البحث عن حزم ATLauncher…

wizard-atlauncher-loading = جارٍ تحميل حزم modpackerchar@@0…

wizard-atlauncher-empty = لا يوجد مودباكس ATLauncher يطابق هذا البحث.

wizard-atlauncher-mc = Minecraft { $version}

wizard-ftb-title = تغذية الوحش

wizard-ftb-import-only = حزم الـ FTB مستوردة فقط. قم بتنزيل الحزمة مع تطبيق FTB أو من تغذية الوحوش. حسنا، ثم قم باستيراد الأرشيف هنا. TwightMC لا يستخدم مفتاح API FTB.

wizard-ftb-import-action = استيراد حزمة FTB

wizard-pack-version = الإصدار

wizard-pack-install = تثبيت

wizard-pack-installing = تثبيت…

settings-services-pastebin = خدمة Pastebin

settings-services-pastebin-desc = سجل اختياري / تحميل و مشاركة. النوع و URL الأساسي و الرمز المميز مستمر؛ عنوان URL الأساسي فارغ يستخدم الخدمة الافتراضي.

settings-pastebin-type = لصق نوع الخدمة

settings-pastebin-base-url = الرابط الأساسي

settings-pastebin-token = API token

settings-pastebin-token-placeholder = اختياري

settings-services-servers = خوادم الخدمة

settings-metadata-server = خادم بيانات التعريف

settings-metadata-server-desc = رابط قاعدة Meta v1؛ فارغ = فشل Mojang/Prism/Freesm الافتراضي في السلسلة.

settings-assets-server = خادم الأصول

settings-fml-libraries-server = خادم مكتبات FML القديمة

settings-fml-libraries-server-desc = رابط قاعدة المكتبات القديمة المخصصة (Minecraft 1.5.2 وما قبل)؛ فارغ = افتراضي.

settings-user-agent = وكيل المستخدم

settings-use-default = استخدام الافتراضي

settings-services-api-keys = مفاتيح API

settings-msa-client-id = مصادقة مايكروسوفت (معرف عميل مايكروسوفت)

settings-msa-client-id-desc = تجاوز مخصص؛ فارغ = الافتراضي المدمج.

settings-modrinth-token = متوسط (الرمز المميز للمودين)

settings-modrinth-token-placeholder = رمز شخصي اختياري

settings-modrinth-token-desc = رمز شخصي اختياري مرتبط عن طريق التفويض عند تكوينه؛ فارغ = المفتاح. لا تظهر مرة أخرى أبدا بعد الحفظ.

settings-technic-key = تقنية (تقنية API / مفتاح المنصة )

settings-technic-api-base = رابط قاعدة API التقنية

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = تم حفظ الخدمات.

wizard-curseforge-packs = حزم لعنة التصنيع

wizard-curseforge-search = وضع لعنة البحث…

wizard-curseforge-keyless = لعنة التصنيع تحتاج إلى مفتاح API وتفعيل التكامل. تكوينه في الإعدادات-> الخدمات -> مفاتيح API -> اللعنة.

wizard-curseforge-manual-fallback = افتح في المتصفح للتحميل يدوياً

worlds-browse-curseforge = تصفح عوالم اللعنة

worlds-curseforge-title = عالم لعنة التصنيع

worlds-curseforge-notice = عالم لعنة التصنيف, يحتاج إلى لعنة التصنيف, تمكين + مفتاح API. إذا تم حظر العالم للتوزيع, قم بفتحه في المتصفح الخاص بك واستيراده يدوياً.

worlds-curseforge-install = تثبيت

worlds-curseforge-blocked = محظور للتوزيع

worlds-curseforge-installed = تم تثبيت عالم لعنة فورج.

settings-pastebin-type-custom = مخصص

platform-custom = مخصص

platform-import = استيراد

platform-atlauncher = ATLauncher

platform-curseforge = لعنة التصنيع

platform-ftb = FTB

platform-modrinth = المعضلة

platform-technic = تقنيّة

loader-none = لا

loader-neoforge = نيو فورج

loader-forge = تصنيع

loader-fabric = مزعج

loader-quilt = غلق

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = تنظيف

loader-legacy-fabric = موسيقى قديمة

loader-horizon = الأفق (سريع)

browse-search-worlds-curseforge = عالم لعنة البحث.

browse-worlds-subtitle = اللعنة - { $instance } - MC { $version}

browse-worlds-filter = قابل للتنزيل فقط

browse-worlds-no-downloadable = لا توجد عوالم قابلة للتحميل تطابق هذا الفلتر

browse-worlds-searching = البحث عن لعنة التصنيع.

browse-worlds-files-loading = تحميل الملفات العالمية.

browse-worlds-select = اختر عالمًا لتفتيشه.

browse-worlds-files-empty = لا توجد ملفات مدرجة لهذا العالم.

browse-worlds-file-version = الملف العالمي

browse-worlds-download-install = تحميل وتثبيت العالم

browse-worlds-installing = تثبيت العالم.

browse-worlds-blocked-fallback = هذا العالم محظور للتوزيع. افتح صفحة لعنة التصفح في متصفحك لتنزيله يدويًا.

browse-worlds-open-page = فتح صفحة اللعنة

browse-worlds-file-meta = MC { $versions } - { $date}

browse-worlds-blocked-file = محظور للتوزيع

download-stage-downloading = تنزيل

download-stage-installing = تثبيت

download-stage-resolving = حل

download-stage-extracting = استخراج

edit-components-loader-version = إصدار التحميل: { $version}

edit-components-loader-latest = أحدث مستقر

edit-loader-title = تغيير محمل الموديل

edit-loader-desc = تحديث البيانات الوصفية لهذا المثال. يتم تحميل حمولات عند التشغيل؛ لا توجد ملفات يتم نسخها الآن.

edit-loader-horizon-note = الأفق هو محرك زحف أصلي ولا يمكن تبديله من هنا.

edit-select-loader = Mod loader

edit-loader-version = إصدار التحميل (فارغ = أحدث مستقر)

edit-loader-save = تطبيق المحمل

edit-loader-saving = تطبيق.

edit-loader-saved = تم تحديث محمل المود.

edit-vanilla-title = لا يوجد محمل مورد مثبت

edit-vanilla-desc = لا يمكن لمثيلات الفانيليا والأفق تشغيل المودعات. تثبيت Fabric, Quilt, Forge, NeoForge أو محمل آخر مدعوم في مكونات الإصدار، ثم العودة لإضافة المود.

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = تثبيت محمل التعديل قبل وضع التحميل.

edit-show-incompatible = إظهار غير متوافقة

edit-sort-enabled = تمكين

edit-sort-name = الاسم

edit-sort-version = الإصدار

edit-sort-size = الحجم

edit-sort-modified = معدّل

edit-mods-no-match = لا توجد موديلات مثبتة تطابق هذا الفلتر

edit-mod-actions = الإجراءات

edit-mod-details = Mod details

edit-mod-enabled = تمكين

edit-mod-disabled = معطل

edit-mod-description-empty = ولا تحمل البيانات الوصفية لهذه الطريقة أي وصف.

edit-mod-mc-version = ماينكرافت

edit-mod-filename = ملف

edit-mod-incompatible-badge = غير متوافق

edit-mod-incompatible-version = لم يتم بناء هذا التعديل لـ Minecraft { $version}.

edit-select-mod-hint = حدد مودًا لتفتيش بياناته الوصفية وتمكينه أو تعطيله أو حذفه.

edit-view-configs = عرض الإعدادات

edit-view-configs-title = يفتح مجلد تهيئة مثيل

mod-show-incompatible = إظهار غير متوافقة

mod-incompatible = غير متوافق

mod-incompatible-title = نسخة غير متوافقة

mod-incompatible-confirm = هذا الإصدار لا يتطابق مع إصدار أو تحميل مثيل ماين كرافت. تثبيته على أي حال؟

mod-install-anyway = تثبيت على أي حال
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = تعذر تنزيل بعض المودات تلقائياً

curse-blocked-explain = يتم حظر موديلات لعنق التجول هذه للتوزيع من طرف ثالث أو تعذر حلها. قم بتنزيلها في المتصفح الخاص بك، ثم تثبيت TwilightMC مطابقة الجرات في Minecraft/mods تلقائياً.

curse-blocked-mod-name = Mod

curse-blocked-open = فتح

curse-blocked-open-all = فتح الكل

curse-blocked-downloads-watcher = مشاهدة مجلد التنزيلات الخاص بك لمطابقة ملفات .jar

curse-blocked-watching = مشاهدة التنزيلات

curse-blocked-installed = مثبت

curse-blocked-still-missing = لا تزال مفقودة

curse-blocked-exact-url = رابط تحميل محدد
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = بيانات الأمان حسب الطريقة

modgrade-view-page = عرض على الوضع

modgrade-confirmed-malware = البرامج الضارة المؤكدة

modgrade-warning = تحذير الأمان

modgrade-blocked-download = تم حظر التحميل: تم تأكيد البرامج الضارة على هذه المنصة

modgrade-not-checked = لم يتم التحقق

modgrade-offline = دون اتصال: استخدام بيانات الأمان المخزنة مؤقتاً

modgrade-feed-enabled = تعديل تغذية البرامج الضارة (دون اتصال، القياس الصفري)

modgrade-live-lookup-enabled = طريقة البحث المباشر عن المشروع (opt-in)

modgrade-settings-section = طريقة أمان

settings-instances-source = مصدر الدليل المثالي

settings-instances-source-twilightmc = دليل TwilightMC

settings-instances-source-prism = دليل Prism / MultiMC

settings-instances-source-freesm = مجلد فرايز

settings-instances-source-auto = تلقائي (يفضل بريزم/حرفي)

dialog-export-mrpack = تصدير حزمة المعضلة

filter-mrpack = باقة مودرينث (.mrpack)

edit-export-mrpack = تصدير .mrpack

settings-unlocked-secrets = أسرار غير مقفلة

settings-unlocked-secrets-desc = المواضيع السرية التي اكتشفتها.

settings-secret-theme = السمة السرية

easter-egg-unlocked = تم فتح السمة السرية: { $name}

badapple-title = أبل سيء!!

badapple-play = تشغيل

badapple-pause = إيقاف

badapple-reset = Reset

badapple-close = أغلق

badapple-canvas-label = حركة فضة أبل سيئة

badapple-note = جزيل أحادي الروم. لا يوجد صوت مجمع.

theme-preset-christmas-dark = مظلم عيد الميلاد

theme-preset-christmas-light = ضوء عيد الميلاد

settings-seasonal-theme = السمة الموسمية (عيد الميلاد التلقائي في كانون الأول/ديسمبر)

settings-seasonal-theme-desc = التبديل تلقائياً إلى مظلم عيد الميلاد أو الضوء خلال شهر ديسمبر.

settings-seasonal-enabled = السمة الموسمية مفعلة.

settings-seasonal-disabled = السمة الموسمية معطلة.

settings-december-banner = إنه ديسمبر — جرب عيد الميلاد الظلام / الضوء؟

settings-december-apply = تطبيق سمة عيد الميلاد

settings-december-dismiss = تجاهل
# Version Components (Prism-style component stack)

vc-loading = تحميل المكونات.

vc-filter-placeholder = تصفية المكونات.

vc-col-name = الاسم

vc-col-version = الإصدار

vc-col-type = نوع

vc-kind-minecraft = ماينكرافت

vc-kind-loader = Mod Loader

vc-kind-intermediary = الخرائط الوسيطة

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = مخصص

vc-badge-custom = مخصص

vc-badge-disabled = معطل

vc-toggle-enabled = تمكين التبديل

vc-saved = تم حفظ المكون.

vc-removed = تمت إزالة المكون.

vc-customized = المكون مصمم خصيصا في صورة صورة محلية.

vc-reverted = تم عكس التصحيح المحلي.

vc-version-changed = تم تعيين الإصدار إلى { $version}.

vc-patch-saved = تم حفظ التصحيح.

vc-added = تمت إضافة العنصر.

vc-jarmod-added = تم إضافة وضع الجار.

vc-install-loader = تثبيت التحميل...

vc-change-version = تغيير الإصدار...

vc-move-up = تحريك للأعلى

vc-move-down = تحريك للأسفل

vc-remove = إزالة

vc-customize = تخصيص

vc-revert = العودة

vc-edit-json = تحرير JSON...

vc-add-empty = إضافة فارغة...

vc-add-jarmod = إضافة إلى Minecraft.jar...

vc-download-all = تنزيل الكل

vc-reload = Reload

vc-apply = تطبيق

vc-add = إضافة

vc-loader-installed = تم تثبيت التحميل.

vc-loader-note = تتم إضافة التطابق بين الخرائط الوسيطة و LWJGL تلقائيًا عند الحاجة.

vc-mapping-version = النسخة الوسيطة (فارغة = تطابق Minecraft)

vc-mapping-version-hint = مطابقة ماين كرافت

vc-change-version-title = تغيير الإصدار: { $name}

vc-version-search = ابحث في الإصدارات

vc-version-manual = أو أدخل الإصدار يدوياً.

vc-no-versions = لم يتم العثور على إصدارات

vc-type-release = الإصدار

vc-type-snapshot = Snapshot

vc-type-old-beta = بيتا قديمة

vc-type-old-alpha = ألفا قديمة

vc-recommended = موصى

vc-detail-kind = مميّز

vc-detail-local-patch = التصحيح المحلي

vc-detail-requires = يتطلب

vc-edit-json-hint = تعديل التصحيحات المحلية/<uid>تجاوز.json لا يمكن تغييرها. UID

vc-empty-name = اسم المكون

vc-download-all-done = تم استدعاء { $count } مكونات.

vc-detail-provenance = مصدر

vc-provenance-upstream = ميتا الجزء العلوي

vc-detail-conflicts = تناقضات

common-copied = منسوخ

server-copy-failed = تعذر نسخ

server-state-crashed = تحطم

server-section-minecraft = ماينكرافت

server-tab-software = البرمجيات

server-tab-plugins = الإضافات

server-address = عنوان الخادم

server-backups-open = فتح

server-snapshots-note = ملاحظة

server-snapshots-meta = الإصدار / الملفات

server-snapshots-created = تم إنشاء لقطة.

server-software-desc = تم الحفاظ على برامج الخادم أو ترقيتها أو خفضها أو إعادة تثبيتها وإصدارها Minecraft في المكان.

server-software-current = الحالي

server-software-label = برنامج الخادم

server-software-version = إصدار Minecraft

server-software-loader-version = إصدار التحميل (اختياري)

server-software-preserve = `world/`, `server.properties', `pumpkin.toml' , `plugins/`, `mods/`, `eula.txt' محفوظة ؛ يعاد حل مشكلة الأداة المستمرة.

server-software-blocked-running = إيقاف الخادم قبل تغيير البرنامج.

server-software-applying = تطبيق.

server-software-apply = تطبيق البرنامج

server-software-updated = تم تحديث برنامج الخادم.

server-plugins-desc = إدارة `.jar`s في `plugins/` (Paper/Purpur/Velocity) أو `mods/` (Fabric/Forge/NeoForge)؛ تمكين/تعطيل (`.jar.disabled`)، تحميل وحذف وتثبيت بنقرة واحدة من Modrinth. تم التحقق من وضعية السلامة.

server-plugins-add-local = تحميل .jar

server-plugins-empty = لا توجد إضافات / مودز مثبتة.

server-plugins-added = إضافة الإضافة.

server-plugins-installed = تم تثبيت الإضافة.

server-plugins-delete-confirm = حذف { $name}؟

server-plugins-enable = تمكين

server-plugins-disable = تعطيل

server-plugins-search-placeholder = البحث عن إضافات / مودات...

server-plugins-no-results = لا توجد نتائج.

server-plugins-install = تثبيت

server-stop = توقف

security-passed = أمن / اجتاز

security-warning = تحذير

security-confirmed-malware = البرامج الخبيثة المؤكدة

security-unverified = لم يتم التحقق / حثّ

security-not-checked = لم يتم التحقق

security-scan-safety = فحص السلامة

security-scan-plugins-safety = فحص سلامة الإضافات

security-scanning = المسح.

security-scanned = اكتمل فحص السلامة.

security-scan-failed = فشل المسح.

security-attribution = بيانات الأمان حسب النمط.

security-section = فحص الأمان و البرامج الضارة

security-offline-note = يستخدم تغذية malware.json دون اتصال اتصال اتصال الاتصال عن بعد صفر في كل مود؛ البحث المباشر فقط استفسارات عن معرفات مودرينث/كورسيفورج العامة أو تجزئة الملفات المحددة عند تشغيلها.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = التحقق من تجزئة الموديل (version_file SHA-1)

security-block-malware = لا يمكن تنزيل البرامج الخبيثة المؤكدة.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = جافا و الذاكرة

inst-settings-tab-window = النافذة و وحدة التحكم

inst-settings-tab-env = البيئة و الأوامر

inst-settings-tab-notes = الحواشي

inst-settings-override = تجاوز الإعدادات العامة

inst-settings-reset = إعادة تعيين إلى الافتراضات العالمية

inst-settings-save = حفظ الإعدادات

inst-settings-saved = تم حفظ إعدادات المثيل.

inst-settings-reset-done = تجاوز المثل إعادة تعيين إلى الافتراضات العالمية.

inst-settings-loading = جاري تحميل إعدادات المثيل...

inst-settings-save-failed = تعذر حفظ إعدادات المثيل.

inst-settings-using-global = استخدام إعدادات المشغل العالمية.

inst-settings-java-title = تثبيت جافا

inst-settings-java-select = اكتشف وقت تشغيل جافا

inst-settings-java-auto = الكشف التلقائي / الافتراضي العالمي

inst-settings-java-path = جافا مخصصة قابلة للتنفيذ

inst-settings-java-path-placeholder = المسار إلى جافا / جافا قابلة للتنفيذ

inst-settings-java-browse = تصفح...

inst-settings-java-skip-compat = تخطي التحقق من توافق جافا

inst-settings-memory-title = جمع الذاكرة والقمامة

inst-settings-memory-min = الحد الأدنى للذاكرة (MiB)

inst-settings-memory-max = الحد الأقصى للذاكرة (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = الافتراضي

inst-settings-gc-auto = تلقائي

inst-settings-gc-zgc = الجيل ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = إيكار G1GC

inst-settings-gc-custom = مخصص

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = تطبيق الحجة

inst-settings-jvm-mode-replace = استبدال قوالب JVM العالمية

inst-settings-jvm-mode-append = إلحاق بصلات JVM العالمية

inst-settings-jvm-args-placeholder = مثال: -XX:+unlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = نافذة اللعبة

inst-settings-window-maximized = بدء تشغيل الحد الأقصى / ملء الشاشة

inst-settings-window-width = عرض النافذة (px)

inst-settings-window-height = ارتفاع النافذة (px)

inst-settings-console-title = وحدة التحكم والحساب

inst-settings-console-inherit = وراثة العالم

inst-settings-console-yes = نعم

inst-settings-console-no = لا

inst-settings-show-console = إظهار وحدة التحكم أثناء التشغيل

inst-settings-auto-close-console = إغلاق وحدة التحكم التلقائي عند الخروج من اللعبة بشكل نظيف

inst-settings-account-label = الحساب المفضل

inst-settings-account-global = استخدام الحساب العام النشط

inst-settings-env-title = المتغيرات البيئية

inst-settings-env-desc = وانتقلت متغيرات البيئة المخصصة إلى عملية الطفل في ماينكراف.

inst-settings-env-key = اسم المتغير

inst-settings-env-value = القيمة

inst-settings-env-add = إضافة متغير

inst-settings-env-empty = لم يتم تحديد متغيرات البيئة لكل مثال.

inst-settings-commands-title = أوامر التشغيل و الروابط

inst-settings-commands-warning = ملاحظة أمانية: الأوامر المغلفة والمسبقة للإطلاق وما بعد الخروج تنفذ مباشرة مع امتيازات المستخدم المحلي الخاصة بك. أدخل فقط الأوامر التي تثق بها.

inst-settings-wrapper-cmd = أمر تغليف

inst-settings-wrapper-placeholder = مثل gamemoderun أو mangohud --dlsym

inst-settings-prelaunch-cmd = أمر ما قبل الإطلاق

inst-settings-prelaunch-placeholder = تشغيل قبل بدء ماينكرافت (يؤدي عدم الخروج إلى إلغاء الإطلاق)

inst-settings-postexit-cmd = قيادة ما بعد الخروج

inst-settings-postexit-placeholder = تشغيل بعد خروج ماين كرافت

inst-settings-commands-vars-hint = المتغيرات المتاحة: $INST_NAME، $INST_ID، $INST_DIR، $INST_MC_DIR، $INST_JAVA

inst-settings-notes-title = ملاحظات مثيل

inst-settings-notes-desc = ملاحظات شخصية، تذكير modpack، أو عناوين الخادم لهذا المثال.

inst-settings-notes-placeholder = كتابة ملاحظات لهذا المثال...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = تحسين تلقائي و إزالة التكرار بعد التثبيت

cas-auto-deduplicate-desc = يعمل على عدم حظر خلفية فك الازدواجية في المودع/، ومصادر / ، و الظلال/ في متجر CAS العالمي كلما تم تمكين الربط صفر النسخ.

security-partly-checked = تم التحقق جزئيا

security-modgrade-lookup = طريقة البحث

security-modgrade-lookup-title = تشغيل مشرف البحث عن مشروع API

security-modgrade-looking-up = جارٍ البحث إلى...

security-modgrade-lookup-done = تم التحقق من عنصر (عناصر) البحث عن الطريقة ({ $count}).

security-modgrade-lookup-failed = فشل البحث عن طريقة التصنيف.

security-modgrade-view-page = عرض على الوضع
