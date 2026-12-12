const r=`# TwilightMC launcher — English (US), canonical source and fallback.\r
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.\r
\r
\r
## Common\r
\r
common-cancel = 取消\r
\r
common-save = 保存\r
\r
common-close = 关闭\r
\r
common-open = 打开\r
\r
common-reset = Reset\r
\r
common-restore = 恢复\r
\r
common-delete = 删除\r
\r
common-clear = 清空\r
\r
common-copy = 复制\r
\r
common-rename = 重命名：\r
\r
common-back = 后退\r
\r
common-next = 下一个\r
\r
common-add = 添加\r
\r
common-retry = 重试\r
\r
common-refresh = 刷新\r
\r
common-loading = 正在加载…\r
\r
common-unknown = 未知\r
\r
common-none = 无\r
\r
common-on = 在\r
\r
common-off = 关闭\r
\r
common-active = 已启用\r
\r
common-default = 默认\r
\r
common-custom = 自定义\r
\r
common-ok = 好的\r
\r
backend-unavailable = Tauri后端在此预览中不可用。\r
\r
app-document-title = 双ightMC\r
\r
## Alerts and toasts\r
\r
alert-title = 警告\r
\r
alert-cancel = 取消\r
\r
alert-ok = 好的\r
\r
toast-dismiss = 单击以关闭\r
\r
toast-region-label = 通知\r
\r
toast-logs-copied = 日志已复制到剪贴板。\r
\r
toast-copy-failed = 复制失败：{ $error }\r
\r
toast-launch-failed = 启动失败：{ $error }\r
\r
toast-renamed = 已重命名为 { $name }。\r
\r
toast-rename-failed = 重命名失败：{ $error }\r
\r
toast-exported-twpack = 已将 { $name } 导出为 .twpack 文件。\r
\r
toast-export-failed = 导出失败：{ $error }\r
\r
toast-shortcut-created = 已创建快捷方式：{ $path }\r
\r
toast-shortcut-failed = 快捷方式失败：{ $error }\r
\r
## Application shell\r
\r
app-name = 双ightMC\r
\r
app-channel = 测试版\r
\r
app-version = TwilightMC { $version }\r
\r
nav-instances = 实例\r
\r
nav-servers = 服务器 & P2P\r
\r
nav-downloads = 下载\r
\r
nav-settings = 设置\r
\r
nav-accounts = 账户\r
\r
nav-add-instance = 添加实例\r
\r
nav-manage-accounts = 管理账户\r
\r
nav-manage-signin = 管理并登录\r
\r
nav-expand-sidebar = Expand sidebar\r
\r
nav-collapse-sidebar = 折叠侧边栏\r
\r
nav-back-instances-title = 返回实例库\r
\r
mode-launcher = 启动器\r
\r
mode-client = 客户端：\r
\r
status-ready = 准备好\r
\r
status-launching = 运行 { $name }…\r
\r
status-launching-server = 运行 { $name } → { $server }…\r
\r
status-launching-world = 运行 { $name } → world "{ $world }"…\r
\r
status-launch-failed = 启动失败\r
\r
status-modpack-installed = 已安装模块包。\r
\r
status-instance-trash = 实例移动到回收站。\r
\r
status-instance-deleted = 实例已删除。\r
\r
status-moved-group = 已将 { $name } 移至 { $group }。\r
\r
status-ungrouped = { $name } 已取消分组。\r
\r
status-copied = 转载自 { $name }。\r
\r
status-copy-failed = 复制失败：{ $error }\r
\r
status-renamed = 将 { $name } 重命名为 { $newName }。\r
\r
status-exported = 已导出至 { $path }。\r
\r
status-packing = 用7z… 打包\r
\r
status-shortcut-created = 已创建快捷方式：{ $path }\r
\r
status-instance-created = 已创建实例 { $name }。\r
\r
status-twpack-imported = .twpack imported.\r
\r
status-file-picker-unavailable = 在此构建中不可用文件选择器。\r
\r
status-java-saved = Java 设置已保存。\r
\r
status-folders-updated = 文件夹已更新。\r
\r
status-staging-cleaned = 清理待办事项。\r
\r
page-instances-title = 实例\r
\r
page-instances-subtitle = 您的库 — — 打开向导或丢弃一个包。\r
\r
page-servers-title = 服务器 & P2P\r
\r
page-servers-subtitle = 使用 Minekube Connect 隧道创建和运行本地服务器。\r
\r
page-downloads-title = 下载\r
\r
page-downloads-subtitle = 在稍后的里程碑里直接下载土地。\r
\r
header-back-instances = 返回实例\r
\r
action-add-instance = 添加实例\r
\r
action-instance-folder = 实例文件夹\r
\r
action-install-mrpack = Install .mrpack\r
\r
action-install-mrpack-title = Install a Modrinth .mrpack into a new instance\r
\r
action-settings = 设置\r
\r
filter-instances = 过滤实例…\r
\r
console-title = 控制台抽屉(实时记录)\r
\r
console-running = 正在运行\r
\r
console-clear = 清空\r
\r
console-copy = 复制\r
\r
console-kill = 击杀数\r
\r
console-hide = 隐藏\r
\r
console-collapse = 折叠控制台\r
\r
console-expand = 展开控制台\r
\r
console-collapse-short = 收起\r
\r
console-kill-title = 结束游戏进程\r
\r
console-empty = 一旦启动，游戏输出就会显示在这里。\r
\r
console-kill-requested = 击杀请求\r
\r
console-exit-code = 启动器发现该进程已终止，退出代码为 { $code } 或 0x{ $hex }。\r
\r
## Instance grid and card\r
\r
grid-aria = 实例\r
\r
grid-no-match = 没有实例与“{ $query }”匹配。\r
\r
grid-empty-title = 尚无实例\r
\r
grid-empty-body = 从版本列表中创建一个，或将.mrpack/ .twpack 拖放到向导。\r
\r
grid-add = 添加实例\r
\r
instance-never-played = 从未播放\r
\r
instance-menu = 菜单\r
\r
instance-play = 播放\r
\r
instance-edit = 编辑实例\r
\r
instance-open-folder = 打开文件夹\r
\r
instance-view-logs = 查看日志\r
\r
instance-delete = 删除\r
\r
instance-meta-never = 《我的世界》 { $version }\r
\r
instance-meta-played = 《我的世界》{ $version }，最后一次游玩时间为 { $date }，总游玩时长为 { $duration }\r
\r
instance-mods-count =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } 已安装\r
\r
instance-name = 实例名称\r
\r
## Instance context panel\r
\r
ctx-aria = 所选实例详细信息\r
\r
ctx-close-title = 关闭面板(Esc)\r
\r
ctx-close-aria = 清除选区并关闭实例面板\r
\r
ctx-change-icon-title = 更改实例图标\r
\r
ctx-change-icon-aria = 更改此实例的图标\r
\r
ctx-rename-title = 重命名实例\r
\r
ctx-rename-aria = 重命名实例\r
\r
ctx-group = 组别\r
\r
ctx-launch-title = 启动 { $name }\r
\r
ctx-launch-running = 游戏已经在运行\r
\r
ctx-kill-title = 停止正在运行的游戏\r
\r
ctx-change-group-title = 移动此实例到另一个组\r
\r
ctx-group-none = 没有组\r
\r
ctx-new-group = 新建组…\r
\r
ctx-add-group = 添加\r
\r
ctx-folder-title = 打开实例文件夹\r
\r
ctx-folder-unknown = 存储未知\r
\r
ctx-export-zip-title = 将此实例导出为 .zip\r
\r
ctx-export-twpack-title = 将此实例导出为压缩的 .twpack (7z)\r
\r
ctx-copy-title = 克隆此实例\r
\r
ctx-shortcut-title = 创建启动此实例的桌面快捷方式\r
\r
action-launch = 启动\r
\r
action-kill = 击杀数\r
\r
action-edit = 编辑\r
\r
action-change-group = 更改组\r
\r
action-folder = 文件夹\r
\r
action-export = 导出\r
\r
action-export-twpack = Export .twpack\r
\r
action-copy = 复制\r
\r
action-delete = 删除\r
\r
action-shortcut = 创建快捷方式\r
\r
action-rename = 重命名：\r
\r
## Durations (Fluent plural selectors)\r
\r
duration-hours =\r
    { $hours ->\r
        [one] { $hours } 小时\r
       *[other] { $hours } 小时\r
    }\r
\r
duration-minutes =\r
    { $minutes ->\r
        [one] { $minutes } 分钟\r
       *[other] { $minutes } 分钟\r
    }\r
\r
duration-seconds =\r
    { $seconds ->\r
        [one] { $seconds } 秒\r
       *[other] { $seconds } 秒\r
    }\r
\r
## Client mode\r
\r
client-no-account = 没有选择账户\r
\r
client-no-account-body = 在这里选择或创建一个帐户来查看您的字符。\r
\r
client-open-accounts = 打开账户管理器\r
\r
client-skin-title = 交换皮肤PNG\r
\r
client-cape-title = 交换帽子PNG\r
\r
client-reset-title = 返回默认外观\r
\r
client-skin = 皮肤…\r
\r
client-cape = Cape…\r
\r
client-reset = Reset\r
\r
client-quick-launch = 快速启动\r
\r
client-no-instances = 尚无实例\r
\r
client-console-title = 打开控制台抽屉栏\r
\r
client-console = 控制台\r
\r
client-launch = LAUNCH游戏\r
\r
client-game-running = 游戏运行…\r
\r
client-no-instance = 没有选择实例\r
\r
client-my-servers = 我的服务器\r
\r
client-servers-note = 只有你决定生活在这里\r
\r
client-join = 加入\r
\r
client-join-title = 将 { $address } 与 { $instance } 合并\r
\r
client-remove-pin = 从我的服务器删除\r
\r
client-no-pins = 尚无固定服务器 — 在下方添加一个。\r
\r
client-pin-name = 名称\r
\r
client-pin-address = host.or.ip[:port]\r
\r
client-pin = 置顶\r
\r
client-pin-invalid = 地址必须是主机名(可选主机:端口)。\r
\r
accounts-overview = 概览\r
\r
accounts-add = 添加帐户\r
\r
accounts-saved = 已保存的账户\r
\r
accounts-sections-aria = 账户部分\r
\r
accounts-overview-title = 账户概览\r
\r
accounts-overview-desc = 包含帽子/外图层的字符触发使用\r
\r
accounts-preview-title = 预览 { $name }\r
\r
accounts-active-badge = 激活\r
\r
accounts-uuid = 配置文件 UUID\r
\r
accounts-skin-source = 皮肤源\r
\r
accounts-cape = 开普省\r
\r
accounts-renewable = 可再生令牌\r
\r
accounts-skin-default = 默认 (Steve/Alex)\r
\r
accounts-skin-custom = 自定义皮肤\r
\r
accounts-cape-custom = 自定义帽子\r
\r
accounts-none = 无\r
\r
accounts-token-yes = 是的 — — 静音刷新可用\r
\r
accounts-token-no = 否\r
\r
accounts-empty-title = 尚无账户\r
\r
accounts-empty-body = 添加离线配置文件，使用 Ely.by 或 Microsoft 登录，或在任何自定义 Ygdrasil 服务器上点数 — 一切都在添加账户部分。\r
\r
accounts-add-one = 添加帐户\r
\r
accounts-add-title = 添加帐户\r
\r
accounts-add-desc = 离线配置，Ely.by (rowser 或设备代码)，Microsoft and 自定义 Yggdrasil 服务器。\r
\r
accounts-saved-title = 已保存的账户\r
\r
accounts-saved-desc = 设置活动配置，静默更新令牌，编辑皮肤 - 或删除帐户。\r
\r
account-type-offline = 离线的\r
\r
account-type-microsoft = Microsoft\r
\r
account-type-elyby = Ely.by\r
\r
account-type-yggdrasil = Yggdrasil\r
\r
account-skin-cape-title = 皮肤和帽子\r
\r
account-refresh-title = 静默续订此账户的令牌\r
\r
account-refreshing = 刷新…\r
\r
account-refresh = 刷新令牌\r
\r
account-set-active = 设置已激活\r
\r
account-remove = 删除\r
\r
accounts-remove-confirm-title = 删除 { $name }？\r
\r
accounts-remove-confirm = 此帐户及其保存的皮肤数据将从启动器中删除。您可以稍后再添加它。\r
\r
accounts-removed = 已移除帐户\r
\r
account-no-accounts = 尚无帐户 — — 添加一个。\r
\r
account-skin-label = 皮肤：\r
\r
account-cape-label = 上限：\r
\r
account-editor-save = 保存\r
\r
account-editor-clear = 清空\r
\r
choose-skin = 选择一个皮肤PNG\r
\r
choose-cape = 选择一个帽子PNG\r
\r
filter-png-textures = PNG textures\r
\r
## Sign in\r
\r
signin-tab-offline = 离线的\r
\r
signin-tab-elyby = Ely.by\r
\r
signin-tab-microsoft = Microsoft\r
\r
signin-tab-custom = 自定义\r
\r
signin-offline-placeholder = 离线用户名 (3-16个字母, 数字, _)\r
\r
signin-offline-uuid = JVM UUID v3 预览：\r
\r
signin-offline-note = 没有密码，没有验证 — 游戏正以此用户名运行，离线使用 UUID。\r
\r
signin-add = 添加\r
\r
signin-ms = 使用 Microsoft 登录\r
\r
signin-ms-note = 设备代码在microsoft.com/link打开登录 — — 没有密码进入启动器。\r
\r
signin-requesting = 正在请求设备代码…\r
\r
signin-enter-code = 输入此代码\r
\r
signin-device-code = 设备代码\r
\r
signin-copied = 已复制\r
\r
signin-copy-code = 复制代码\r
\r
signin-restart = 重新启动\r
\r
signin-waiting = 正在等待您在… 中完成签名\r
\r
signin-signed-in = 登录-帐户已保存。\r
\r
signin-ely-done = 已登录-Ely.by帐户已保存并激活。\r
\r
signin-another = 登录另一个帐户\r
\r
signin-ely-title = 用 Ely.by 登录\r
\r
signin-ely-browser = 使用浏览器登录(推荐)\r
\r
signin-ely-waiting = 等待浏览器…\r
\r
signin-ely-browser-note = 在您的浏览器中打开帐户.ely.by并自动返回 — — 没有密码进入启动器。\r
\r
signin-ely-device = 使用设备代码\r
\r
signin-ely-open = 打开页面\r
\r
signin-ely-classic = 经典登录(fallback) — — 用户名和密码\r
\r
signin-ely-classic-note = 您的皮肤、cape 和 UUID 直接从 Ely.by。启动SHA-256 验证的 authlib-injector 代理，目标是authserver.ely.by - 没有要配置的 URL。\r
\r
signin-username-email = Ely.by 用户名或电子邮件\r
\r
signin-password = 密码\r
\r
signin-signing-in = 正在登录…\r
\r
signin-sign-in = 登录\r
\r
signin-custom-url = 服务器 URL (authlib-injector)\r
\r
signin-custom-username = 用户名 (3-16个字母, 数字, _)\r
\r
signin-skin-png = Skin PNG:\r
\r
signin-cape-png = 开普省：\r
\r
signin-add-custom = 添加自定义账户\r
\r
signin-custom-note = 启动器自动将已验证的 SHA 256 认证的 authlib-injector 代理到 <shared>/libraries/ 下次启动此帐户。\r
\r
## Settings\r
\r
settings-sections-aria = 设置部分\r
\r
settings-back-title = 返回实例库\r
\r
settings-appearance = 外观\r
\r
settings-java = Java & 内存\r
\r
settings-horizon = 地平引擎\r
\r
settings-storage = 文件夹\r
\r
settings-api = 服务\r
\r
settings-accessibility = 无障碍环境\r
\r
settings-about = 关于 & 更新\r
\r
settings-accounts-title = 打开专用账户页面\r
\r
settings-appearance-title = 外观\r
\r
settings-appearance-desc = 主题模式和重置整个启动器的重音。\r
\r
settings-theme = 主题\r
\r
settings-theme-ground-title = { $name }: { $ground }\r
\r
settings-dark-ground = 暗地板\r
\r
settings-light-ground = 浅地\r
\r
settings-accent = 首选颜色\r
\r
settings-icon-pack = 图标包\r
\r
settings-icon-pack-desc = 跨越启动器使用的玻璃集。Fluent (Auto)跟随主题。\r
\r
pack-hint-fluent-auto = Freesm Fluent · 跟随主题\r
\r
pack-hint-fluent = Freesm Fluent · 灯光链接\r
\r
pack-hint-fluent_dark = Freesm Fluent · 白色墨水\r
\r
pack-hint-breeze_dark = 棱子 · KDE 微风暗色\r
\r
pack-hint-breeze_light = 棱晶·KDE 微风光\r
\r
pack-hint-pe_colored = 棱镜 · 全色PE\r
\r
pack-hint-twemoji = 表情胶片 · 经典外观\r
\r
theme-preset-twilight-dark = 双极暗色\r
\r
theme-preset-twilight-light = 双色光\r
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
theme-preset-gruvbox-dark = Gruvbox 暗色\r
\r
theme-preset-gruvbox-light = Gruvbox 灯光\r
\r
theme-preset-high-contrast = 高对比度\r
\r
icon-pack-fluent-auto = Fluent (Auto)\r
\r
icon-pack-fluent = 流光灯\r
\r
icon-pack-fluent_dark = Fluent Dark\r
\r
icon-pack-breeze_dark = 微风暗色\r
\r
icon-pack-breeze_light = 微风光\r
\r
icon-pack-pe_colored = 棱镜PE 着色\r
\r
icon-pack-twemoji = Twemoji\r
\r
settings-custom-theme = 创建一个自定义主题\r
\r
settings-custom-theme-desc = 建立您自己的调色板；它生活在这个浏览器中，并加入上面的网格。\r
\r
settings-theme-name = 主题名称\r
\r
settings-ground-type = 地面类型\r
\r
settings-dark = 深色\r
\r
settings-light = 亮色的\r
\r
settings-token-bg1 = 画布\r
\r
settings-token-bg2 = 表面\r
\r
settings-token-bg3 = 微调\r
\r
settings-token-border1 = Border\r
\r
settings-token-fg1 = 文本\r
\r
settings-token-fg2 = 静音文本\r
\r
settings-token-accent1 = 刻度\r
\r
settings-token-accent2 = 星重力\r
\r
settings-token-color-label = { $label } 颜色\r
\r
settings-token-hex-label = { $label } 十六进制\r
\r
settings-clone-theme = 克隆活动主题\r
\r
settings-save-theme = 保存主题\r
\r
settings-import-export = 导入/导出\r
\r
settings-theme-json = 在此粘贴导出的主题 JSON\r
\r
settings-export-draft = 导出草稿\r
\r
settings-import-json = 从 JSON 导入\r
\r
settings-clone-title = 将活动主题的颜色复制到生成器\r
\r
settings-export-title = 将生成器草稿写入字段\r
\r
settings-import-title = 在字段保存JSON作为自定义主题并使用\r
\r
settings-custom-loaded = 加载活动主题的令牌 — 微弱并保存。\r
\r
settings-theme-saved = 已保存“{ $name }”。\r
\r
settings-theme-deleted = 主题已删除。\r
\r
settings-theme-exported = 主题 JSON 在下面写入 — 复制以共享。\r
\r
settings-theme-expected = 期望一个主题对象。\r
\r
settings-theme-imported = 已导入“{ $name }”。\r
\r
settings-theme-import-failed = 导入失败：{ $error }\r
\r
settings-delete-theme = 删除 { $name }\r
\r
settings-language = 语言\r
\r
settings-language-desc = 选择启动器语言，立即应用更改。\r
\r
language-en-US = 英语(美国)\r
\r
language-vi-VN = Tieed-Ng Vieited(正在进行)\r
\r
settings-language-translations-title = 帮助翻译 TwilightMC\r
\r
settings-language-fluent-desc = 所有字符串都是 locales/<lang>/main.ftl项目的 Fluent .ftl 文件。翻译是在 Crowdin 上社区驱动的——缺少的语言可以回到英文。\r
\r
settings-crowdin = 在 Crowdin 上翻译\r
\r
settings-java-title = Java & 内存\r
\r
settings-java-desc = 哪个JVM运行游戏和它获得多少内存。\r
\r
settings-java-runtime = Java 运行时间\r
\r
settings-java-auto = 自动发现(推荐)\r
\r
settings-java-option = Java { $major } — { $home }\r
\r
settings-java-custom-option = 自定义 — { $path }\r
\r
settings-java-probing = 探究系统根源…\r
\r
settings-java-none = 没有检测到运行时间。\r
\r
settings-java-rescan = Rescan JREs\r
\r
settings-java-browse = 浏览/添加自定义 Java…\r
\r
settings-java-checking = 正在检查…\r
\r
settings-java-apply = 应用\r
\r
settings-java-active = 活动运行时间：\r
\r
settings-java-auto-lower = 自动发现\r
\r
settings-java-not-applied = (选择尚未应用)\r
\r
settings-java-added = 添加了 Java { $major } ({ $version })\r
\r
settings-java-applied = Applied. Launches will used this runtime\r
\r
settings-java-reverted = 恢复为自动发现。\r
\r
settings-java-active-badge = 已激活\r
\r
settings-memory-title = 内存分配\r
\r
settings-memory-hint = 0 = 启动器默认值。推荐：2048-4096。\r
\r
settings-save-java = 保存 Java 设置\r
\r
settings-gc-preset = 垃圾收集器预设\r
\r
settings-gc-default = 默认 (JVM 默认)\r
\r
settings-gc-auto = 自动(智能)\r
\r
settings-gc-zgc = 生成ZGC\r
\r
settings-gc-shenandoah = Shenandoah GC\r
\r
settings-gc-aikar = Aikar的G1GC\r
\r
settings-gc-custom = 自定义\r
\r
settings-gc-extra = Extra JVM arguments\r
\r
settings-gc-preview = 实时JVM标志预览\r
\r
settings-gc-badge-15plus = Java 15+\r
\r
settings-gc-badge-21to23 = Java 21-23\r
\r
settings-gc-badge-8to25 = Java 8-25\r
\r
settings-gc-badge-8u20 = Java 8u20+\r
\r
settings-choose-java = 选择一个 Java 可执行文件\r
\r
filter-java = Java\r
\r
settings-horizon-title = 地平引擎\r
\r
settings-horizon-desc = 本机Rust 引擎。 使用地平线加载器创建的实例运行没有JVM的原版世界； 启动器在每次启动前下载并验证Mojang的资产进入共享商店。 二进制文件永远不会被捆绑——将启动器指向您自己的构建。\r
\r
settings-horizon-store = horizon-resources/ + assets/objects/…\r
\r
settings-horizon-binary = 水平二进制文件\r
\r
settings-horizon-placeholder = C:\\Horizon\\水平.exe (空=未配置)\r
\r
settings-horizon-browse = 浏览…\r
\r
settings-horizon-save = 保存\r
\r
settings-horizon-configured = 已配置\r
\r
settings-horizon-not-configured = 未配置\r
\r
settings-horizon-missing = (找不到文件)\r
\r
settings-horizon-saved = 已保存。地平线实例将用这个二进制程序启动。\r
\r
settings-horizon-cleared = 清除。水平实例在二进制设置之前无法启动。\r
\r
settings-horizon-contract = 发射合同：\r
\r
settings-horizon-contract-note = 水平输出流进入控制台抽屉；阻止引擎使用与 Java 实例相同的进程树杀人。\r
\r
settings-horizon-contract-line = light-client --resources <dir> --game-dir <dir> --home <dir>\r
\r
settings-horizon-detect = 检测已安装\r
\r
settings-horizon-detected = 检测到的版本\r
\r
settings-horizon-none-detected = 未找到本地构建。\r
\r
settings-horizon-use = 使用\r
\r
settings-horizon-releases = 可用的版本\r
\r
settings-horizon-latest = 最新的稳定状态\r
\r
settings-horizon-install = 安装版本\r
\r
settings-horizon-installed = 已安装 { $tag }。现在这是活动的 Horizon 二进制文件。\r
\r
settings-horizon-no-platform = 此平台没有发布的构建。\r
\r
dev-mode-unlocked = 开发者模式解锁。\r
\r
settings-dev-title = 开发者\r
\r
settings-dev-desc = 高级启动器和模组开发者的诊断和调试工具。这里的更改影响每次的 JVM 发射。\r
\r
settings-dev-hint = 双ightMC 版本\r
\r
settings-dev-mode = 开发者模式\r
\r
settings-dev-mode-desc = 显示开发者工具并启用 WebView 查看器快捷方式 (F12 / Ctrl+Shift+I)。\r
\r
settings-dev-open-devtools = Open Webview DevTools\r
\r
settings-dev-debugging = 调制和调试\r
\r
settings-dev-jdwp = JDWP 调试器 (JVM 启动)\r
\r
settings-dev-jdwp-port = JDWP 端口\r
\r
settings-dev-mixin = Mixin 调试导出 + 详细日志记录\r
\r
settings-dev-filesystem = 文件系统和 CAS 检测\r
\r
settings-dev-symlinks = 无权限符号链接\r
\r
settings-dev-symlinks-na = 不适用于此平台\r
\r
settings-dev-cas-root = CAS blob root\r
\r
settings-dev-link-strategy = 链接策略\r
\r
settings-dev-refresh = 刷新诊断信息\r
\r
settings-dev-storage = 存储和暂存中\r
\r
settings-dev-inspect-config = 查看 twilight_config.json\r
\r
settings-dev-config-title = 原始启动器配置\r
\r
settings-dev-close = 关闭\r
\r
dev-actions-title = 开发者动作\r
\r
dev-copy-command = 复制 Raw 启动命令\r
\r
dev-copy-id = 复制实例 ID / Slug\r
\r
dev-copy-path = 复制存储路径\r
\r
dev-copied-command = 原始启动命令已复制。\r
\r
dev-copied-id = 实例 ID 已复制。\r
\r
dev-copied-path = 已复制存储路径。\r
\r
settings-choose-horizon = 选择地平线引擎二进制文件\r
\r
filter-executable = 可执行文件\r
\r
settings-folders-title = 文件夹\r
\r
settings-folders-desc = 当事件发生时，库、模组和下载处于活动状态。空白输入保留应用数据文件夹下的默认值。\r
\r
cas-title = 全局CAS & 零复制链接\r
\r
cas-desc = 共享的 content-addressed 商店 (uv-style) 在不同实例之间避免复制Mod jars，而启动则继续工作 — mods 链接从 CAS 而不是重复。\r
\r
cas-enable = 使用 CAS 硬链接/符号链接/交叉点\r
\r
cas-stats-blobs = CAS blobs: { $count }\r
\r
cas-stats-size = CAS 尺寸：{ $size }\r
\r
cas-refresh = 刷新\r
\r
cas-optimize = 优化并复制实例\r
\r
cas-done-deduplicate = 已优化 { $files } 个文件 — 回收了 { $size }。\r
\r
cas-gc = 清理未使用的缓存 (GC)\r
\r
cas-done-gc = 已移除 { $count } 个未使用的 CAS 数据块（已回收 { $size } 个）。\r
\r
settings-app-data = 应用数据文件夹\r
\r
settings-open-app-data = 在文件浏览器中打开应用数据文件夹\r
\r
settings-folder-default = (默认)\r
\r
settings-folder-custom = (自定义)\r
\r
settings-folder-reset-title = 返回默认应用数据子目录\r
\r
settings-folder-pick = 选择一个目录\r
\r
settings-folder-open = 在文件浏览器中打开此文件夹\r
\r
settings-staging = 部署：{ $path }\r
\r
settings-purge = 清理待办事项\r
\r
settings-purge-title = 敦促中转区域\r
\r
settings-purge-running = 游戏运行时不可用\r
\r
settings-folder-instances = 实例\r
\r
settings-folder-instances-hint = 实例库；在存在时采用现有的棱镜或 FreesmLauncher 商店\r
\r
settings-folder-shared = 共享库和资源\r
\r
settings-folder-shared-hint = 文物库的启动来自\r
\r
settings-folder-versions = 版本\r
\r
settings-folder-versions-hint = 版本元数据和 jars\r
\r
settings-folder-mods = 模组\r
\r
settings-folder-mods-hint = 中央模组文件夹 / 缓存\r
\r
settings-folder-icons = 图标\r
\r
settings-folder-icons-hint = 自定义实例图标\r
\r
settings-folder-java = Java Runtimes\r
\r
settings-folder-java-hint = 自动下载Java\r
\r
settings-folder-skins = 皮肤\r
\r
settings-folder-skins-hint = 本地皮肤和免费胶囊商店\r
\r
settings-folder-downloads = 下载\r
\r
settings-folder-downloads-hint = 下载和临时staging\r
\r
settings-folder-servers = 服务器\r
\r
settings-folder-servers-hint = 服务器管理器根(每个服务器一个文件夹)\r
\r
settings-api-title = 服务\r
\r
settings-api-desc = 第三方API的可选密钥。启动器完全无法使用 — — 每个默认流都是密钥。\r
\r
settings-cf-key = CurseForge API 密钥\r
\r
settings-cf-configured = (配置)\r
\r
settings-cf-not-set = (未设置)\r
\r
settings-cf-desc = 可选：从CurseForge为Studios获取您自己的密钥，如果您愿意，请通过Freesm Launcher获取密钥。 用于应用内的CurseForge模组浏览器并从导入的CurseForge软件包自动下载模组；已在本地保存，不会被捆绑。\r
\r
settings-cf-enabled = 启用CurseForge集成\r
\r
settings-cf-enabled-hint = 关闭每个CurseForge API 调用。无钥匙导入和 Modrinth 下载保持正常工作。\r
\r
settings-cf-get-key = 在 console.curseforge.com 获取您的 CurseForge API 密钥\r
\r
settings-cf-placeholder-saved = •••\r
\r
settings-cf-placeholder = 粘贴您的 CurseForge API 密钥\r
\r
settings-cf-save-title = 保存 CurseForge API 密钥 (空白清除)\r
\r
settings-cf-saved = 已保存。导入的曲线Forge包将解决他们下载的模组问题。\r
\r
settings-cf-cleared = 已清除。零键流 (Modrinth 核心模组 + 手动导入) 仍然处于活动状态。\r
\r
settings-a11y-title = 无障碍环境\r
\r
settings-a11y-desc = 为屏幕阅读器和标题用户调整建议、安装和启动前设置的辅助配置文件。\r
\r
settings-blind-title = 盲人模式\r
\r
settings-blind-desc = 屏幕阅读器和音频导航。建议在Fabric上访问Minecraft和空间-音频模组；强烈建议在Vanilla 或地平线上使用Fabric 。\r
\r
settings-blind-aria = 盲模式(屏幕阅读器和音频导航)：建议在Fabric 上访问Minecraft，并建议在Vanilla 或地平线上使用Fabric\r
\r
settings-blind-toggle = 切换透明模式\r
\r
settings-deaf-title = Deaf 模式\r
\r
settings-deaf-desc = 关闭字幕和视觉音效。在每次发射前强制显示选项.txt中的字幕：true，并建议视觉声音Fabric mods。\r
\r
settings-deaf-aria = Deaf 模式 (闭合字幕和视觉音效)：在启动前强制执行显示字幕，并建议视觉声音Fabric 模组\r
\r
settings-deaf-toggle = 切换聋模式\r
\r
settings-a11y-status = “盲人模式”是 { $blind }。“聋人模式”是 { $deaf }。\r
\r
settings-about-title = 关于 & 更新\r
\r
settings-about-desc = 构建信息和项目链接。\r
\r
settings-about-version = TwilightMC { $version }\r
\r
settings-about-channel = 测试版\r
\r
settings-github = GitHub repository\r
\r
settings-releases = 发布(稳定构建)\r
\r
settings-report = 报告一个问题\r
\r
settings-kofi = 在 Ko-Fi 上支持\r
\r
settings-about-footer = 开放源码Minecraft启动器。Vanilla、Fabric 和 Quilt 今天；更多的加载器在以后的里程碑中降落。\r
\r
## Edit instance\r
\r
edit-sections-aria = 实例部分\r
\r
edit-back = 返回首页\r
\r
edit-components = 版本组件\r
\r
edit-mods = 模组\r
\r
edit-screenshots = 屏幕截图\r
\r
edit-logs = 日志\r
\r
edit-settings = 设置\r
\r
edit-components-title = 版本组件\r
\r
edit-components-desc = 版本堆栈此实例已启动。\r
\r
edit-components-mc = 《我的世界》 { $version }\r
\r
edit-components-loader = 加载器：{ $loader }\r
\r
edit-components-last = 最近一次播放：{ $date }\r
\r
edit-components-never = 从来没有\r
\r
edit-components-future = 在以后的里程碑中，版本组件切换(向上/降级和向上) 土地。\r
\r
edit-mods-desc = 此实例中的每一个 .jar 模组文件夹；切换重命名它。\r
\r
edit-mods-installed = 已安装 ({ $count })\r
\r
edit-filter-mods = 过滤已安装的模组…\r
\r
edit-get-more-mods-title = 直接从Modrint浏览并安装模组\r
\r
edit-get-more-mods = 获取更多模组\r
\r
edit-enable = 启用\r
\r
edit-disable = 禁用\r
\r
edit-delete-mod = 删除 { $name }\r
\r
edit-mods-loading = 正在加载模组…\r
\r
edit-mods-empty = 未安装模组 — — 使用 添加 Mod 来选择.jar 文件，或获取更多模组。\r
\r
edit-add-mod = Add Mod\r
\r
edit-open-mods = 打开Mods文件夹\r
\r
edit-open-mods-title = 打开实例模组文件夹\r
\r
edit-worlds = 世界\r
\r
edit-worlds-title = 世界\r
\r
edit-worlds-desc = 在Minecraft/saving中的单人游戏世界。备份是在实例备份文件夹中的 zip 归档。\r
\r
worlds-installed = Worlds ({ $count })\r
\r
worlds-launch = 播放\r
\r
worlds-launch-title = 直接启动游戏并进入 { $name }\r
\r
worlds-backup = 备份\r
\r
worlds-backup-title = 将 { $name } 压缩到备份文件夹中\r
\r
worlds-backup-done = 备份 { $name } → { $path }\r
\r
worlds-loading = 正在加载世界…\r
\r
worlds-empty = 还没有世界 — — 在游戏中创建一个，它会显示在这里。\r
\r
worlds-backups = 备份 ({ $count })\r
\r
worlds-backups-empty = 尚无备份 — 使用备份来压缩世界。\r
\r
worlds-open-backups = 打开备份文件夹\r
\r
worlds-open-backups-title = 打开实例备份文件夹\r
\r
worlds-restore-title = 将 { $name } 中的世界恢复到“saves”文件夹中\r
\r
worlds-restore-confirm-title = 还原此备份？\r
\r
worlds-restore-confirm = 恢复 { $name } 中的世界将覆盖当前同名的世界文件夹。此时游戏不应处于运行状态。\r
\r
worlds-restore-done = 从 { $name } 恢复了世界。\r
\r
edit-resourcepacks = 资源包\r
\r
edit-resourcepacks-title = 资源包\r
\r
edit-resourcepacks-desc = 首先是最新的Minecraft/Resourcepack存档。\r
\r
edit-shaderpacks = Shader 包\r
\r
edit-shaderpacks-title = Shader 包\r
\r
edit-shaderpacks-desc = Shader 归档在 minecraft/shaderpacks, 最新的。\r
\r
packs-installed = 已安装 ({ $count })\r
\r
packs-loading = 正在加载包…\r
\r
packs-empty = 还没有包 — — 从 Modrint下载一个 或 导入 .zip 。\r
\r
packs-browse-packs = 在Modrint上浏览资源包\r
\r
packs-browse-shaders = 在Modrint上浏览Shader 包\r
\r
packs-browse-title = 搜索符合此构建的软件包的 Modrints\r
\r
packs-add = 导入.zip…\r
\r
packs-add-title = 选择包归档以导入\r
\r
packs-open-packs = 打开资源包文件夹\r
\r
packs-open-packs-title = 打开资源信任文件夹\r
\r
packs-open-shaders = 打开Shader 包文件夹\r
\r
packs-open-shaders-title = 打开Shaderpacks 文件夹\r
\r
packs-download = 下载\r
\r
packs-download-title = 下载选中的包到包文件夹\r
\r
packs-downloaded = 已下载 { $name }。\r
\r
packs-delete-confirm-title = 删除这个包吗？\r
\r
packs-delete-confirm = 永久从 packs 文件夹中删除 { $name }。\r
\r
packs-fonts-confirm-title = 资源包包含字体\r
\r
packs-fonts-confirm =\r
    { $name } contains { $count } { $count ->\r
        [one] font file\r
       *[other] font files\r
    }: { $fonts }.\r
    \r
    \r
    \r
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.\r
\r
packs-fonts-confirm-action = 仍然导入\r
\r
packs-fonts-cancelled = 导入已取消：{ $name } 包含字体，因此未被复制。\r
\r
screenshots-copy-image = 复制图像\r
\r
screenshots-copy-path = 复制路径\r
\r
screenshots-copied-image = 图像已复制到剪贴板。\r
\r
screenshots-copied-path = 路径已复制到剪贴板。\r
\r
screenshots-open-folder = 打开文件夹\r
\r
screenshots-copy-image-error = 屏幕截图尚未加载。\r
\r
screenshots-preview-unavailable = 预览不可用\r
\r
logs-copy-log = 复制日志\r
\r
logs-copied-log = 日志已复制到剪贴板。\r
\r
logs-empty-content = (空日志文件)\r
\r
logs-select-hint = 选择日志或崩溃报告以查看其内容。\r
\r
screenshots-delete-confirm-title = 删除此屏幕截图？\r
\r
screenshots-delete-confirm = 永久删除截图文件夹中的 { $name }。\r
\r
screenshots-deleted = 屏幕截图已删除。\r
\r
edit-screenshots-title = 屏幕截图\r
\r
edit-screenshots-desc = 每个PNG在矿工/屏幕截图中，先更新一次。\r
\r
edit-screenshots-loading = 加载屏幕截图…\r
\r
edit-screenshots-empty = 还没有截图 — — 在游戏中按 F2 来抓取一个。\r
\r
edit-open-screenshots = 打开屏幕截图\r
\r
edit-open-screenshots-title = 打开截图文件夹\r
\r
edit-logs-title = 日志\r
\r
edit-logs-desc = 记录文件到最新的Minecraft/logs，先在控制台抽屉里显示在线游戏输出。\r
\r
edit-logs-loading = 加载日志…\r
\r
edit-logs-empty = 尚无日志文件 — 日志在第一次启动后出现。\r
\r
edit-open-log-title = 打开此日志文件\r
\r
edit-open-console = 打开控制台\r
\r
edit-open-logs = 打开日志文件夹\r
\r
edit-open-logs-title = 打开日志文件夹\r
\r
edit-open-crash-reports = 崩溃报告\r
\r
edit-open-crash-reports-title = 打开崩溃报告文件夹\r
\r
edit-settings-title = 实例设置\r
\r
edit-settings-desc = 此实例的磁盘布局。\r
\r
edit-name = 实例名称\r
\r
edit-name-desc = 横跨网格和上下文面板的显示名称；文件夹ID保持不变。\r
\r
edit-game-folder = 游戏文件夹：{ $path }\r
\r
edit-mods-folder = Mods 文件夹：{ $path }\r
\r
edit-icon-title = 实例图标\r
\r
edit-icon-desc = 选择一个捆绑的启动器图标，Twemoji或自定义图像。\r
\r
edit-change-icon = 更改图标…\r
\r
edit-export-title = 导出\r
\r
edit-export-desc = .zip 保存每个文件。A。 wpack 是一个7z 包的模组、配置、资源和Shader 包 — — 日志、崩溃报告和本地文件被跳过。\r
\r
edit-export-zip = 导出 .zip\r
\r
edit-export-twpack = Export .twpack\r
\r
edit-cleanroom-title = 警告 (高级用户)\r
\r
edit-cleanroom-body = CleanroomMC 在现代Java (21+)上运行1.1.2。 不要使用它，除非你理解它如何工作 — — 它容易崩溃，只有有限的 Forge Mods 支持它。\r
\r
edit-future = 重命名、加载器切换和每个实例的 java 会在稍后的里程碑中覆盖土地；使用上下文面板来处理群组和副本。\r
\r
edit-assist-missing =\r
    { $mods } { $count ->\r
        [one] 是\r
       *[other] 是\r
    } 尚未安装 — 建议安装以满足您的无障碍配置文件要求。必需的依赖项（例如 Fabric API）会自动安装。\r
\r
edit-assist-install = 安装推荐的无障碍模式\r
\r
edit-assist-installing = 正在安装…\r
\r
edit-assist-installed = 可访问模组已安装。\r
\r
## New instance wizard\r
\r
wizard-type-releases = 发布\r
\r
wizard-type-snapshots = 快照\r
\r
wizard-type-betas = Betas\r
\r
wizard-type-alphas = Alphas\r
\r
wizard-type-experiments = 实验\r
\r
wizard-loader-none = 无\r
\r
wizard-choose-icon = 选择实例图标\r
\r
wizard-change = 更改\r
\r
wizard-icon = 图标\r
\r
wizard-instance-name-version = 实例名称 ({ $version })\r
\r
wizard-instance-name = 实例名称\r
\r
wizard-group = 组别\r
\r
wizard-no-group = 没有组\r
\r
wizard-loading-versions = 正在加载版本列表…\r
\r
wizard-retry = 重试\r
\r
wizard-type-release = 发布\r
\r
wizard-type-snapshot = Snapshot\r
\r
wizard-type-beta = 测试版\r
\r
wizard-type-alpha = 阿尔法\r
\r
wizard-type-experiment = 测试\r
\r
wizard-version = 版本\r
\r
wizard-released = 已发布\r
\r
wizard-type = 类型\r
\r
wizard-latest = 最新的\r
\r
wizard-no-versions = 没有匹配此过滤器的版本。\r
\r
wizard-search = 搜索版本…\r
\r
wizard-shown = 显示 { $count }\r
\r
wizard-types = 类型\r
\r
wizard-mod-loader = Mod loader\r
\r
wizard-unsupported = 此模组加载器尚未被支持。\r
\r
wizard-no-loader = 没有选择模组加载器。\r
\r
wizard-horizon-note = 本机Rust 引擎：使用验证的资产商店启动没有Java 的原版世界。 在首次启动前在“设置 > 地平线引擎”中设置地平线路径。\r
\r
wizard-cleanroom-title = 警告 (高级用户)\r
\r
wizard-cleanroom-body = CleanroomMC 在现代Java (21+)上运行1.1.2。 不要使用它，除非你理解它如何工作 — — 它容易崩溃，只有有限的 Forge Mods 支持它。\r
\r
wizard-cleanroom-version = Cleanroom只运行 Minecraft 1.12.2 — — 选择该版本以继续。\r
\r
wizard-legacy-warning = Legacy Fabric 适用于《我的世界》{ $version } 及更早版本；较新版本应使用常规版 Fabric。\r
\r
wizard-legacy-recommended = 《我的世界》{ $version } 早于现代 Fabric 出现——因此推荐使用 Legacy Fabric 作为其加载器。\r
\r
wizard-blind-notice = 盲模式通知：原版Minecraft内置的 Narrator 缺少3D 世界导航和屏蔽检查。我们强烈建议选择 Fabric 或 Quilt 与 Minecraft 访问权限。\r
\r
wizard-a11y-mods = 辅助模组\r
\r
wizard-a11y-installed = 在实例创建后立即安装。\r
\r
wizard-a11y-qfapi = 通过 QFAPI 解决依赖关系。\r
\r
wizard-loader-version = 加载器版本\r
\r
wizard-loading-builds = 正在加载版本…\r
\r
wizard-build-placeholder = 版本(空=最新状态)\r
\r
wizard-build-unavailable = 构建列表不可用 — 请输入版本。\r
\r
wizard-latest-stable = 最新的稳定状态\r
\r
wizard-unstable = (不稳定)\r
\r
wizard-help = 帮助\r
\r
wizard-help-title = 打开项目 README\r
\r
wizard-selected = 精选《我的世界》 { $version }\r
\r
wizard-pick = 选择一个版本以继续\r
\r
wizard-create-title = 创建实例\r
\r
wizard-creating = 正在创建…\r
\r
wizard-warning-icon = 实例已创建，但无法应用图标：{ $error }\r
\r
wizard-warning-group = 实例已创建，但无法设置组：{ $error }\r
\r
wizard-warning-group-append = 无法设置该组：{ $error }\r
\r
wizard-warning-mod = 实例已创建，但无法安装 { $mod }：{ $error }\r
\r
wizard-warning-mod-append = { $mod } 无法安装：{ $error }\r
\r
wizard-platforms-aria = 实例来源\r
\r
wizard-custom = 自定义\r
\r
wizard-import = 导入\r
\r
wizard-import-title = 导入实例存档\r
\r
wizard-import-filter = 实例档案\r
\r
wizard-import-note = 查看 Prism/MultiMC 或 CurseForge .zip, 或 .mrpack / .twpack, 然后选择实例名称和组。\r
\r
wizard-import-url = 存档路径或 URL\r
\r
wizard-import-inspect = 检查\r
\r
wizard-import-inspecting = 正在检查…\r
\r
wizard-import-browse = 浏览…\r
\r
wizard-import-source-required = 请先选择存档或粘贴URL。\r
\r
wizard-import-preview-hint = 检查归档以预览其格式，Minecraft版本和模组加载器。\r
\r
wizard-import-format-prism = 棱镜/多星云\r
\r
wizard-import-format-curseforge = 曲线Forge\r
\r
wizard-import-format-modrinth = 多明斯\r
\r
wizard-import-format-twpack = TwilightPack\r
\r
wizard-import-loader-none = Vanilla\r
\r
wizard-import-loader-fabric = 法布文\r
\r
wizard-import-loader-quilt = 基尔特\r
\r
wizard-import-loader-forge = Forge\r
\r
wizard-import-loader-neoforge = NeoForge\r
\r
wizard-import-loader-legacyfabric = 古代法布文\r
\r
wizard-import-loader-cleanroom = 清理室\r
\r
wizard-import-loader-horizon = 地平线\r
\r
wizard-import-entries = { $count } 文件\r
\r
wizard-import-overrides = { $count } 覆盖\r
\r
wizard-import-missing-title = 需要手动下载的模组\r
\r
wizard-import-missing-hint = 没有配置 CurseForge API 密钥，或作者阻止第三方下载。 在您的浏览器中打开每个项目，并将jar放置在实例的模组文件夹中。\r
\r
wizard-import-open-mod = 打开项目 { $id }\r
\r
wizard-import-required = 必填\r
\r
wizard-import-success = 已导入“{ $name }”。\r
\r
wizard-import-missing-status = { $count } 这些模组仍需手动下载。\r
\r
wizard-import-finish = 完成\r
\r
wizard-import-install = 导入实例\r
\r
wizard-import-installing = 导入…\r
\r
wizard-coming-soon = 即将开始\r
\r
wizard-soon = 很快的\r
\r
wizard-refresh = 刷新\r
\r
wizard-refresh-versions-title = 重新加载Minecraft版本列表\r
\r
wizard-refresh-loaders-title = 重新加载模组加载器版本\r
\r
wizard-loader-none-label = 无\r
\r
wizard-loader-neoforge = NeoForge\r
\r
wizard-loader-horizon = 地平线(Rust)\r
\r
wizard-unsupported-short = 不支持\r
\r
assist-minecraft-access-hint = 核心：屏幕阅读器和3D 空间导航\r
\r
assist-sound-physics-hint = 可选：空间声学和定向回声\r
\r
assist-echosight-hint = 定向声音雷达和优先级字幕\r
\r
assist-subtitles-hint = 世界范围内定向字幕标记\r
\r
assist-visible-sound-hint = 世界区块/实体声音高亮\r
\r
assist-soundsight-hint = 视觉威胁环和强化字幕\r
\r
## Modrinth browser\r
\r
modrinth-title = 浏览并下载模组\r
\r
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }\r
\r
modrinth-categories = 类别管理\r
\r
modrinth-sort = 排序\r
\r
modrinth-sort-relevance = 关联性\r
\r
modrinth-sort-downloads = 下载次数最多的\r
\r
modrinth-sort-updated = 最近更新\r
\r
modrinth-sort-newest = 最新的\r
\r
modrinth-search = 搜索 Modrint模组…\r
\r
browser-search-modrinth-mod = 搜索 Modrint模组…\r
\r
browser-search-modrinth-resourcepack = 搜索 Modrinth 资源包…\r
\r
browser-search-modrinth-shader = 搜索 ModrintShaders…\r
\r
browser-search-curseforge-mod = 搜索曲线Forge模组…\r
\r
browser-search-curseforge-resourcepack = 搜索曲线Forge 资源包…\r
\r
browser-search-curseforge-shader = 搜索 CurseForge Shaders…\r
\r
modrinth-searching = 搜索 Modrinth…\r
\r
modrinth-type-to-search = 输入搜索。\r
\r
modrinth-no-results = MC 的模组 { $version }{ $loader } 均不匹配 “{ $query }”。\r
\r
modrinth-installed = 已安装\r
\r
modrinth-queued = 队列中\r
\r
modrinth-by = 作者：{ $author } · 下载量：{ $downloads }\r
\r
modrinth-by-author = 作者：{ $author }\r
\r
modrinth-download-count = { $downloads } 次下载\r
\r
modrinth-unknown-author = 未知\r
\r
modrinth-select = 选择要检查的模组。\r
\r
modrinth-version = 版本\r
\r
modrinth-loading-versions = 正在加载版本…\r
\r
modrinth-latest = 最新 ({ $version })\r
\r
modrinth-latest-compatible = 最新兼容\r
\r
modrinth-no-mods = 未选择模组\r
\r
modrinth-selected =\r
    { $count } { $count ->\r
        [one] mod\r
       *[other] mods\r
    } 已选中\r
\r
modrinth-clear = 清空\r
\r
modrinth-review = 审查并确认…\r
\r
modrinth-review-title = 每个队列中的模组及其所需的依赖项以确认\r
\r
modrinth-filters = 筛选器\r
\r
modrinth-selected-version = 选择的版本\r
\r
modrinth-select-for-download = 选择下载\r
\r
modrinth-remove-from-queue = 从队列删除\r
\r
curseforge-key-required = CurseForge搜索需要您的个人API密钥。\r
\r
curseforge-key-hint = 在“设置 -> API 密钥”中添加它，或者手动安装模组：在您的浏览器中下载.jar，然后在模组选项卡中使用“添加”。\r
\r
curseforge-install = 安装\r
\r
curseforge-installed = 已安装 { $name }。\r
\r
curseforge-imported = 将 { $name } 导入到 mods 文件夹中。\r
\r
curseforge-blocked = 已阻止下载\r
\r
curseforge-fallback-title = 需要手动下载\r
\r
curseforge-fallback-desc = { $name } 被禁止直接分发，因此启动器无法下载该文件。请在浏览器中打开该链接进行下载，然后导入下载的 .jar 文件。\r
\r
curseforge-open-browser = 在浏览器中打开\r
\r
curseforge-import-jar = 导入下载的 .jar…\r
\r
modrinth-category-optimization = 优化\r
\r
modrinth-category-utility = 工具\r
\r
modrinth-category-library = 书库\r
\r
modrinth-category-worldgen = 世界生成\r
\r
modrinth-category-accessibility = 无障碍环境\r
\r
modrinth-category-technology = 技术\r
\r
modrinth-category-adventure = 冒险模式\r
\r
modrinth-category-decoration = 装饰\r
\r
modrinth-category-mobs = 莫布斯\r
\r
modrinth-category-equipment = 设备\r
\r
modrinth-category-food = Food\r
\r
modrinth-category-storage = 存储\r
\r
modrinth-category-transportation = 运输\r
\r
modrinth-category-game-mechanics = 游戏技工\r
\r
## Mod download review\r
\r
review-title = 确认下载\r
\r
review-desc = 您将要下载下列模组 — — 只会下载带有检查的行。\r
\r
review-resolving = 正在解析模组及其依赖关系…\r
\r
review-mod = Mod\r
\r
review-version = 版本\r
\r
review-file = 文件\r
\r
review-source = 来源\r
\r
review-size = 大小\r
\r
review-required-by = 由 { $mods } 要求\r
\r
review-already-installed = 已安装\r
\r
review-selection = 您的选择\r
\r
review-advisory = 已跳过：{ $note }\r
\r
review-empty = 队列是空的。\r
\r
review-downloading =\r
    Downloading { $count } { $count ->\r
        [one] file\r
       *[other] files\r
    }…\r
\r
review-will-download = 将下载 { $selected } 行中的 { $total } 行\r
\r
review-back = 后退\r
\r
review-confirm = 确认并下载\r
\r
review-confirm-button = 正在下载…\r
\r
review-confirm-title = 下载每个选中的文件 (SHA-1 验证) 到此实例的 mods 文件夹\r
\r
review-downloaded =\r
    Downloaded { $count } { $count ->\r
        [one] mod file\r
       *[other] mod files\r
    }.\r
\r
review-download-failed = 下载失败：{ $error }\r
\r
## Pack install modals\r
\r
install-title = Install Modpack\r
\r
install-reading = 阅读资料包…\r
\r
install-instance-name = 实例名称\r
\r
install-busy = 正在安装…\r
\r
install-confirm = Install Modpack\r
\r
install-title-attr = 将包的下载阶段和覆盖到一个新实例\r
\r
install-files = { $count } 文件\r
\r
install-downloaded-title = 已下载 { $downloads }，已提取 { $overrides } 的覆盖文件\r
\r
install-vanilla = Vanilla\r
\r
install-latest-stable = (最新统计)\r
\r
twpack-title = Import .twpack\r
\r
twpack-reading = 阅读资料包…\r
\r
twpack-desc = 包船模式、配置、资源包和Shader包 — 从来没有日志、崩溃报告或本地。每个存档路径在提取前都经过验证。\r
\r
twpack-import-busy = 导入…\r
\r
twpack-import = Import .twpack\r
\r
twpack-import-title = 验证每个存档路径，然后提取到一个新实例\r
\r
twpack-entries = { $count } 条目\r
\r
## Icon picker\r
\r
icons-title = 实例图标\r
\r
icons-close = 关闭\r
\r
icons-close-aria = 关闭图标选择器\r
\r
icons-sources-aria = 图标来源\r
\r
icons-tab-prism = 棱镜/Freesm\r
\r
icons-tab-legacy = 经典(Freesm 32x32)\r
\r
icons-tab-twemoji = Twemoji\r
\r
icons-tab-custom = 自定义图片…\r
\r
icons-choose-aria = 选择实例图标\r
\r
icons-custom-desc = 从磁盘中选择一个 PNG、JPG、SVG、WEBP 或 ICO 。该文件已复制到实例目录，因此实例保持自联。\r
\r
icons-copying = 正在复制…\r
\r
icons-choose-file = 选择文件…\r
\r
## Accent picker\r
\r
accent-builtin = 内置的\r
\r
accent-preset-title = { $name } 重音\r
\r
accent-preset-aria = { $name } 强调色\r
\r
accent-custom = 自定义加音颜色\r
\r
accent-hex = 重量十六进制值\r
\r
accent-invalid = 十六进制无效\r
\r
accent-live = 实时预览\r
\r
## 3D skin viewer\r
\r
skin-3d-unavailable = 3D 预览不可用\r
\r
skin-outer-toggle = 切换帽子/外观图层\r
\r
skin-outer = 外层：{ $state }\r
\r
## Servers\r
\r
servers-title = 服务器 & P2P\r
\r
servers-new = 新建服务器\r
\r
servers-scanning = 正在扫描服务器…\r
\r
servers-empty-title = 尚无本地服务器\r
\r
servers-empty-body = 使用向导——Vanilla、Paper、Purpur、Fabric或Rust-norigin PumpkinMC创建一个向导。\r
\r
server-state-running = 正在运行\r
\r
server-state-starting = 正在启动\r
\r
server-state-stopping = 正在停止\r
\r
server-state-stopped = 已停止\r
\r
server-connect = Minekube 连接\r
\r
server-tunnel-active = 隧道已激活\r
\r
server-waiting-endpoint = 等待终点…\r
\r
server-offline = 离线的\r
\r
server-copy-share = 复制共享链接\r
\r
server-start-tunnel = 开始激活隧道...\r
\r
server-reinstall-connect = (重新)安装连接插件\r
\r
server-offline-notice = 离线服务器通知：使用在线模式=false，任何人都可以使用任何用户名或管理员UUID进行连接。\r
\r
server-install-authme = 安装 AuthMeReloaded (推荐给离线服务器)\r
\r
server-graceful-stop = 平滑停止\r
\r
server-start = 开始\r
\r
server-restart = 重新启动\r
\r
server-open-folder = 打开文件夹\r
\r
server-edit-properties = 编辑属性\r
\r
server-delete = 删除\r
\r
server-no-output = 尚无输出 — 启动服务器。\r
\r
server-console-running = 控制台命令…\r
\r
server-console-stopped = 先启动服务器\r
\r
server-props-aria = 编辑服务器属性\r
\r
server-props-title = server.properties — { $id }\r
\r
server-props-saved = 保存的属性 — — 重新启动服务器以应用。\r
\r
server-action-failed = 服务器操作失败\r
\r
server-save-failed = 保存失败\r
\r
server-authme-installed = 已安装到插件中\r
\r
server-connect-installed = Minekube Connect 插件安装到插件中。\r
\r
server-share-copied = 共享地址已复制 — 发送给您的朋友！\r
\r
server-share-copy-failed = 复制失败 — 手动选择地址。\r
\r
server-delete-title = 删除服务器？\r
\r
server-delete-message = 这将删除服务器目录和其中的每个文件。\r
\r
server-created = 服务器 { $name } 已创建。\r
\r
server-orphaned-badge = 无主(正在)\r
\r
server-kill-orphaned = 杀死孤儿进程\r
\r
server-connect-status-disabled = 已禁用\r
\r
server-connect-instructions = 当服务器运行时，好友通过共享地址通过互联网加入 — — 无端端口转发。地址看起来像你的名字。connect.minekube.net。\r
\r
server-connect-enable = 启用连接\r
\r
server-connect-disable = 禁用连接\r
\r
server-connect-install = 安装插件\r
\r
server-connect-remove = 删除连接\r
\r
server-connect-enabled-toast = Minekube Connect 已启用 — — 插件在下次服务器启动时安装。\r
\r
server-connect-disabled-toast = Minekube Connect 已禁用。\r
\r
server-connect-removed = Minekube Connect 插件已删除。\r
# server control panel\r
\r
servers-manage = 管理\r
\r
server-tab-console = 控制台\r
\r
server-tab-files = 文件\r
\r
server-tab-properties = 属性\r
\r
server-tab-startup = Startup\r
\r
server-tab-backups = 备份\r
\r
server-tab-network = 网络\r
\r
server-metric-cpu = CPU\r
\r
server-metric-memory = 内存\r
\r
server-metric-disk = 磁盘\r
\r
server-metric-uptime = 运行时间\r
\r
server-metric-state = 状态\r
\r
server-metric-disk-hint = 服务器文件夹的总大小。\r
\r
server-address-label = 服务器地址\r
\r
server-address-copied = 服务器地址已复制。\r
\r
server-copy-address = 复制服务器地址\r
\r
server-props-native-hint = 本地服务器将他们的端口保留在 Pumpkin.toml - 这里只应用服务器端口。\r
\r
server-startup-preview = 启动命令\r
\r
server-startup-memory-min = 最小内存 (Mib)\r
\r
server-startup-memory-max = 最大内存 (MiB)\r
\r
server-startup-port = 端口\r
\r
server-startup-jvm-flags = 自定义 JVM 标志\r
\r
server-startup-jvm-hint = 空格分隔；插入在内存标志之前。\r
\r
server-startup-java = Java 运行时间\r
\r
server-startup-java-hint = 空白选择服务器版本的最佳自动检测运行时间。\r
\r
server-startup-eula = 自动接受 EULA\r
\r
server-startup-eula-hint = 启动时注销eula=true；关闭保留等待接受，直到您编辑eula.txt。\r
\r
server-startup-running-block = 在编辑启动前停止服务器。\r
\r
server-startup-saved = 启动已保存 - 在下次启动时应用。\r
\r
server-files-name = 名称\r
\r
server-files-size = 大小\r
\r
server-files-modified = 已修改\r
\r
server-files-new-folder = 新建文件夹\r
\r
server-files-folder-name = 文件夹名称\r
\r
server-files-folder-created = 文件夹已创建。\r
\r
server-files-upload = 上传文件\r
\r
server-files-uploaded = { $count } 个文件已上传。\r
\r
server-files-archive = 存档已选择\r
\r
server-files-archived = 已存档至 { $name }\r
\r
server-files-delete-selected = 删除选中的\r
\r
server-files-delete-confirm = 删除 { $count } 选中的条目？\r
\r
server-files-deleted = { $count } 已删除项。\r
\r
server-files-not-editable = 只有文本配置可以在这里编辑 — — 为其他文件使用打开文件夹。\r
\r
server-files-empty = 此文件夹为空。\r
\r
server-files-editor-title = 文本编辑器\r
\r
server-files-unsaved = 未保存的更改\r
\r
server-files-discard = 放弃...\r
\r
server-files-saved = 文件已保存。\r
\r
server-backups-desc = 备份zip世界和身份配置到服务器的备份文件夹。\r
\r
server-backups-create = 创建备份\r
\r
server-backups-created = 已创建\r
\r
server-backups-created-toast = 已创建备份。\r
\r
server-backups-empty = 尚无备份。\r
\r
server-backups-restore = 还原备份？\r
\r
server-backups-restore-confirm = 是否将 { $name } 恢复到当前服务器文件中？\r
\r
server-backups-restored = 备份已恢复 — 重新启动服务器以应用。\r
\r
server-backups-delete-confirm = 删除 { $name }？\r
\r
server-network-connect-desc = Minekube Connect 给此服务器一个公共共享地址。请在创建向导中启用它。\r
\r
## New server wizard\r
\r
newserver-title = 新建服务器\r
\r
newserver-aria = 新建服务器\r
\r
newserver-step1 = 选择服务器软件。\r
\r
newserver-checking = 正在检查可用版本…\r
\r
newserver-cpu = 主机 CPU 目标：{ $target } — 原生构建将与之匹配（{ $label }）。\r
\r
newserver-step2 = 请选择 { $software } 的版本。\r
\r
newserver-fetching = 正在获取版本…\r
\r
newserver-step3 = 名称、端口和内存。\r
\r
newserver-name = 服务器名称\r
\r
newserver-name-placeholder = 我的服务器\r
\r
newserver-port = 端口\r
\r
newserver-memory = 内存：{ $min }-{ $max } MiB\r
\r
newserver-max-below-min = 最大内存在最小值 — — 旗帜被跳过。\r
\r
newserver-step4 = 谁可以到达服务器？\r
\r
newserver-local = 仅本地的\r
\r
newserver-local-desc = 局域网和本地主机 — — 没有隧道。\r
\r
newserver-connect = 启用 Minekube Connect Tunnel\r
\r
newserver-connect-desc = 好友通过互联网加入无端口转发(connect.minekube.com)。\r
\r
newserver-offline = 离线模式 (在线模式=false)\r
\r
newserver-offline-desc = 允许打乱/第三方客户端。TwilightMC 建议为这些服务器重新载入Authree MeRead。\r
\r
newserver-offline-warning = 离线服务器通知：通过在线模式=false，任何人都可以使用任何用户名或管理员用户名或地址UUID连接。之后您可以单击从服务器卡上安装AuthMeReloaded。\r
\r
newserver-create = 创建服务器\r
\r
newserver-creating = 正在创建…\r
\r
newserver-next-networking = 下一步：网络\r
\r
newserver-next = 下一个\r
\r
newserver-back = 后退\r
\r
software-paper-note = 高性能的 Bukkit 服务器\r
\r
software-purpur-note = 纸张叉，最大配置\r
\r
software-vanilla-note = 官方Mojang服务器\r
\r
software-fabric-note = 轻量模组加载器\r
\r
software-pumpkin-note = 多线程本地服务器\r
\r
software-velocity-note = 现代代理 (无世界)\r
\r
software-forge-note = Mod loader — 自动安装程序\r
\r
software-neoforge-note = Mod loader, 自动安装程序\r
\r
software-steel-note = 本机服务器，自动下载\r
\r
## BareBones gate\r
\r
barebones-title = 必须填写BareBones模板\r
\r
barebones-aria = 必须填写BareBones模板\r
\r
barebones-message = CleanroomMC 需要 BareBones 模板 (Cleroom) 模组 (Fugue, MixinBooter, Configure, Anytime, Scalar Legacy) 安全启动1.1.2。\r
\r
barebones-install = 从Modrint安装核心模组 — — 不需要密钥\r
\r
barebones-install-note = 变量, MixinBooter, 配置, 任何时间为 1.12.2 (忘记)\r
\r
barebones-import = 导入已下载.zip…\r
\r
barebones-import-note = CurseForge pack zip (manifest.json + overrides/)\r
\r
barebones-open = 在曲线Forge上打开BareBone模板\r
\r
barebones-open-note = 下载Zip，然后在上方导入\r
\r
barebones-scalar = Scalar Legacy is only CurseForge: the 1-click install call cover other three and the gate passes without it.\r
\r
barebones-close = 关闭\r
\r
barebones-launch = 发射1.12.2\r
\r
barebones-installed =\r
    Installed { $count } { $count ->\r
        [one] core mod\r
       *[other] core mods\r
    }: Fugue, MixinBooter, ConfigAnytime.\r
\r
barebones-scalar-note = Scalar Legacy is only CurseForge-and shipped — — 门没有它是满意的。如果你也想要，导入完整的BareBones zip。\r
\r
barebones-imported =\r
    已导入 { $name } { $version }: { $count } { $count ->\r
        [one] 覆盖文件\r
       *[other] 覆盖文件\r
    }。\r
\r
barebones-skipped =\r
    { $count } { $count ->\r
        [one] listed mod file was\r
       *[other] listed mod files were\r
    } not downloaded — add a CurseForge API key in Settings > API Keys to fetch them automatically.\r
\r
barebones-import-filter = 曲线Forge mod包\r
\r
barebones-import-title = 导入曲线Forge modpack zip\r
\r
## Install prompts\r
\r
install-modpack-title = Install Modpack\r
\r
install-modpack-drop = 拖放.mrpack 或 .twpack 到这里\r
\r
install-modpack-or-paste = 或粘贴下面的路径 / URL\r
\r
install-modpack-placeholder = C:\\downloads\\pack.mrpack|https://modrinth.com/…\r
\r
install-modpack-installing = 正在安装…\r
\r
install-modpack-install = 安装 .mrpack\r
\r
delete-title = 删除实例\r
\r
delete-body = 删除 { $name } 及其所有游戏文件吗？\r
\r
delete-move-trash = 移动到回收站\r
\r
delete-move-trash-title = 将文件夹移动到实例根旁边的 .twilight-回收站\r
\r
delete-permanently = 永久删除\r
\r
delete-permanently-title = 永久删除此实例目录\r
\r
prompt-rename-title = 重命名实例\r
\r
prompt-rename-message = 为 { $name } 选择一个新的显示名称。\r
\r
prompt-rename-placeholder = 实例名称\r
\r
prompt-rename-confirm = 重命名：\r
\r
dialog-export-instance = 导出实例\r
\r
dialog-export-twpack = 导出实例为 .twpack\r
\r
dialog-export-zip = 导出实例为 .zip\r
\r
filter-zip-archive = Zip 存档\r
\r
filter-twilight-pack = 双手包\r
\r
filter-images = 图像\r
\r
filter-mods = 模组\r
\r
edit-add-mods-title = 添加模组\r
\r
dev-warning-banner = 不支持的 / 开发者模式：未签名的开发者、HORIZON_LAUNCHER_DevelopER_OFFLINE=1，和--开发者-单人玩家不支持，可能会破坏世界或破坏储蓄。\r
\r
dev-copy-command-unredacted = 复制未编辑的启动命令 (包含令牌)\r
\r
dev-copied-command-unredacted = 未编辑的启动命令已复制 — — 保持隐私。\r
\r
dev-unredacted-warning = 此命令包含实时会话令牌。复制它只用于本地调试，永远不会共享它。\r
\r
dev-provenance = 出处：\r
\r
settings-dev-horizon = 地平线开发者标志\r
\r
settings-dev-horizon-desc = 这些标志仅影响地平线(Native Rust)启动，仅在开发者模式启用时注入。\r
\r
settings-dev-horizon-offline = 设置 HORIZON_LAUNCHER_DEVER_OFFLINE=1 (构建从源/未签名)\r
\r
settings-dev-horizon-single-player = 通过--开发者-单播放器\r
\r
settings-dev-horizon-allow-unsigned = 允许无符号或本地从源地水平线进化\r
\r
settings-dev-rss = 启动器进程 RSS\r
\r
settings-dev-cas-blobs = CAS blobs\r
\r
settings-dev-cas-size = CAS size\r
\r
settings-dev-last-launch = 上次启动阶段\r
\r
settings-dev-phase-preflight = 预览\r
\r
settings-dev-phase-assets = 资产\r
\r
settings-dev-phase-natives = 原生项目\r
\r
settings-dev-phase-spawn = 生成\r
\r
settings-dev-phase-total = 总计\r
\r
settings-dev-ms = { $value } ms简体中文（大陆）\r
\r
settings-dev-no-launch = 尚未测量发射。\r
\r
settings-dev-history = 开发者启动历史\r
\r
settings-dev-history-desc = 在开发者模式下进行的发射的架起源日志。\r
\r
settings-dev-history-clear = 清除历史记录\r
\r
settings-dev-history-clear-confirm = 清除所有记录的开发者启动？\r
\r
settings-dev-history-cleared = 开发者启动历史已清除。\r
\r
settings-dev-history-empty = 没有记录的开发者启动记录。\r
\r
settings-dev-history-flags = 标记\r
\r
settings-dev-config-redacted = 敏感密钥和令牌是自动编辑的。\r
\r
dev-mode-tap-hint = 多次轻点 { $remaining } 以启用开发者模式。\r
\r
dev-mode-disabled = 开发者模式已禁用。\r
\r
dev-mode-active = 开发者模式\r
\r
dev-mode-badge = 开发者\r
\r
settings-dev-master = 启用应用程序开发者模式\r
\r
settings-dev-master-desc = 主开关用于诊断、调试标志和地平线开发者出处。关闭后立即隐藏每个开发者工具。\r
\r
about-brand-title = TwilightMC { $channel } v{ $version }\r
\r
about-workspace = 工作区 v{ $version }\r
\r
about-host = 主机 { $os } / { $arch }\r
\r
about-updates-title = 更新\r
\r
about-updates-desc = 更新始终是您的选择：TwilightMC 从不在后台调查服务器，也不在您的点击情况下安装任何东西。\r
\r
about-updates-deferred = 一个手册，通道意识"检查更新"按钮在 Beta 前路径图上。然后使用发布页面来检查标签和校验和。\r
\r
about-update-channel = 更新频道\r
\r
about-update-check = 检查更新\r
\r
about-update-checking = Checking GitHub Releases…\r
\r
about-update-current = 当前版本：{ $version }\r
\r
about-update-latest = { $channel } 的最新动态：{ $tag }\r
\r
about-update-newer = 有更新版本可用。\r
\r
about-update-current-ok = 您在这个频道上是最新的。\r
\r
about-update-open = 打开发布页面\r
\r
about-update-notes = 发布笔记\r
\r
about-update-error = 更新检查失败：{ $error }\r
\r
about-update-checksums = 在运行任何已下载版本之前验证checksums.sha256。\r
\r
about-channels-title = 频道概述\r
\r
about-channel-stable = 稳定的\r
\r
about-channel-stable-desc = 完全支持的发布；错误修复仅在最新的稳定的小范围内进行。\r
\r
about-channel-star = 星星(测试版)\r
\r
about-channel-star-desc = 来自beta分支的精彩完全冻结；只有错误修复和给那里的土地打磨。\r
\r
about-channel-bolide = Bolide (Alpha)\r
\r
about-channel-bolide-desc = 快速移动预览构建；格式和标志可能会在不同版本之间改变。\r
\r
about-channel-snapshot = Snapshot\r
\r
about-channel-snapshot-desc = 从主建滚动，每个推力都被替换；永远不会修整。\r
\r
about-ecosystem-title = 生态系统与支助\r
\r
about-link-issues = 报告错误\r
\r
about-link-crowdin = Crowdin 翻译\r
\r
about-link-cas = crates.io上的 twilight-cas\r
\r
about-link-discord = Discord 社区\r
\r
about-support-title = 自愿支助\r
\r
about-support-desc = 双ightMC 是免费的，无广告和无遥测：化妆品从未出售。Ko-Fi捐款是自愿的，并用于未来代码签署费用。\r
\r
about-security-title = 安全与许可证\r
\r
about-security-desc = Binaries未签名。请验证checksums.sha256的下载内容，并在运行前从公共GitHub 操作流程中复制它们。\r
\r
about-license-desc = 多级许可：实用箱（包括双手箱）为Apache-2.0；发射器和应用箱为AGPL-3.0或更晚。\r
\r
about-credits-desc = 点数：棱镜发射器、FreesmLauncher、Modrinth、Horizon、Catppuccin和Twitter Temoji(CC-BY 4.0)；感谢chery_on_top 和 mimoji盲/聋可访问灵感。\r
\r
about-credits-discord = 萨巴坦克Discord\r
\r
## Java auto-download\r
\r
settings-java-autodownload-title = 自动下载 Java\r
\r
settings-java-autodownload-desc = 从官方供应商下载已验证的 JDK/JRE 到已配置的 Java Runtimes 文件夹。在提取之前将验证已发布的校验和。\r
\r
java-download-major = Java 版本\r
\r
java-download-action = 下载并安装\r
\r
java-download-working = 下载 Java { $major }。\r
\r
java-download-done = 已安装的 Java { $major }：{ $path }\r
\r
java-download-error = 下载失败：{ $error }\r
\r
## Launcher Home\r
\r
settings-crash-title = 匿名崩溃报告\r
\r
settings-crash-desc = 默认关闭。没有在后台收集或发送任何信息。 崩溃会打开编辑报告的预览，您决定是复制、打开问题还是发送。\r
\r
settings-crash-enabled = 启用崩溃报告预览\r
\r
settings-crash-prompt = 发送崩溃报告前询问\r
\r
settings-crash-endpoint = 报告终点\r
\r
settings-crash-endpoint-hint = 可选的 HTTPS 端点用于发送按钮。\r
\r
settings-crash-saved = 崩溃报告设置已保存。\r
\r
crash-title = 崩溃报告(匿名)\r
\r
crash-warning = 查看下面的每一行。除非您点击发送，否则没有发送任何信息。\r
\r
crash-no-endpoint = 未配置端点 — — 复制报告或打开一个问题。\r
\r
crash-disable = 不再询问\r
\r
crash-copy = 复制报表\r
\r
crash-copied = 已复制到剪贴板。\r
\r
crash-issues = 打开问题跟踪器\r
\r
crash-send = 发送报告\r
\r
## Developer debug protocol\r
\r
crash-sending = 发送…\r
\r
crash-sent = 报告已发送。\r
\r
crash-error = 发送失败：{ $error }\r
\r
crash-close = 关闭\r
\r
header-back-home = 返回首页\r
\r
nav-back-home-title = 返回首页\r
\r
client-oneclient-attribution = 由Polyfrost • 通过Modrint获取的社区mod包\r
\r
client-oneclient-attribution-polyfrost = 从多冰冻CDN获取的社区模式包\r
\r
client-oneclient-mc-version = Minecraft版本\r
\r
client-oneclient-fetching = 获取 OneClient 版本…\r
\r
client-oneclient-fetching-detail = 从Modrint读取已签署的目录\r
\r
client-oneclient-refresh = 刷新一个客户端目录\r
\r
client-oneclient-empty = 现在没有可用的 OneClient 版本。\r
\r
client-oneclient-install = 安装并启动\r
\r
client-oneclient-installing = 正在安装…\r
\r
client-oneclient-update = 更新并启动\r
\r
client-oneclient-installed = 已安装 { $name }\r
\r
client-twilightmc-client-title = TwilightM客户端模块包\r
\r
client-twilightmc-client-desc = 官方的 vanilla + 优化和 HUD 套装\r
\r
client-twilightmc-client-coming-soon = 即将到来的\r
\r
## Accounts\r
\r
settings-wallpaper = 壁纸\r
\r
settings-wallpaper-desc = 在启动器后面显示背景：选择捆绑的场景或使用您自己的图像。\r
\r
settings-wallpaper-none = 无壁纸\r
\r
settings-wallpaper-custom = 自定义图像\r
\r
settings-wallpaper-choose-image = 选择图像\r
\r
settings-wallpaper-remove = 移除壁纸\r
\r
settings-wallpaper-dim = 叠加强度\r
\r
settings-wallpaper-blur = Blur\r
\r
settings-wallpaper-preset-aurora = Aurora\r
\r
settings-wallpaper-preset-dusk = 杜斯克\r
\r
settings-wallpaper-preset-ocean = 1. Ocean\r
\r
settings-wallpaper-preset-forest = 森林\r
\r
settings-emoji-pack = 表情包\r
\r
settings-emoji-pack-desc = 整个启动器中用于表情的艺术作品。缺少的玻璃回到Twemoji。\r
\r
emoji-pack-twemoji = Twemoji\r
\r
emoji-pack-hint-twemoji = Twitter 美工 · 默认值\r
\r
emoji-pack-noto = Noto Color Emoji\r
\r
emoji-pack-hint-noto = 谷歌艺术品 · 平坦颜色\r
\r
emoji-pack-fluent-3d = 流体3D\r
\r
emoji-pack-hint-fluent-3d = 微软美工 · 光滑3D\r
\r
emoji-pack-fluent-color = 流体颜色\r
\r
emoji-pack-hint-fluent-color = 微软美工 · 平坦颜色\r
\r
emoji-pack-fluent-flat = 液化扁平板\r
\r
emoji-pack-hint-fluent-flat = Microsoft artword · 最小平坦模式\r
\r
emoji-pack-fluent-high-contrast = 流利高对比度\r
\r
emoji-pack-hint-fluent-high-contrast = Microsoft artword · 粗体对比度\r
\r
cas-stats-reflinks = 相关链接：{ $count }\r
\r
cas-stats-hardlinks = 硬链接：{ $count }\r
\r
cas-stats-junctions = 连接点：{ $count }\r
\r
cas-stats-symlinks = 符号链接：{ $count }\r
\r
cas-stats-copies = 副本：{ $count }\r
\r
server-tab-overview = 概览\r
\r
server-tab-analytics = 分析\r
\r
server-tab-filesystem = 文件系统\r
\r
server-tab-snapshots = 快照\r
\r
server-tab-schedules = 日程表\r
\r
server-tab-resources = 资源\r
\r
server-tab-settings = 设置\r
\r
server-tab-activity = 活动\r
\r
server-overview-loader = 加载器\r
\r
server-overview-software = 软件\r
\r
server-overview-version = 版本\r
\r
server-overview-java = Java 运行时间\r
\r
server-overview-java-auto = 自动检测\r
\r
server-overview-port = 端口\r
\r
server-overview-disk-of = 来自 { $total }\r
\r
server-overview-recent = 最新活动\r
\r
server-overview-no-activity = 尚未记录任何活动。\r
\r
server-analytics-desc = 当服务器运行时实时采样；此会话的历史记录被保存。\r
\r
server-analytics-cpu = CPU\r
\r
server-analytics-memory = 内存 (MiB)\r
\r
server-analytics-disk = 磁盘\r
\r
server-analytics-uptime = 运行时间\r
\r
server-analytics-samples = { $count } 示例\r
\r
server-analytics-avg = 八克\r
\r
server-analytics-peak = 峰值\r
\r
server-analytics-session = 目 录\r
\r
server-analytics-empty-title = 尚无示例\r
\r
server-analytics-empty = 启动服务器以收集实时CPU、内存、磁盘和时序样本。\r
\r
server-snapshots-desc = 轻量的 \`snapshots/\` 即时点(版本，大小，时间戳，注释，差异)，不同于\`backups/\`。\r
\r
server-snapshots-create = 创建快照\r
\r
server-snapshots-created-toast = 快照已创建。\r
\r
server-snapshots-empty = 暂无快照。\r
\r
server-snapshots-restore = Restore snapshot?\r
\r
server-snapshots-restore-confirm = 是否要将 { $name } 恢复到当前服务器文件上？\r
\r
server-snapshots-restored = 快照已恢复 — 重新启动服务器以应用。\r
\r
server-snapshots-delete-confirm = 删除 { $name }？\r
\r
server-schedules-desc = 服务器运行时运行的重复任务。\r
\r
server-schedules-add = 添加计划\r
\r
server-schedules-empty = 暂无计划表。\r
\r
server-schedules-action = 行 动\r
\r
server-schedules-command = 发送控制台命令\r
\r
server-schedules-snapshot = 创建快照\r
\r
server-schedules-restart = 重新启动服务器\r
\r
server-schedules-command-label = 控制台命令\r
\r
server-schedules-interval = 每 (秒)\r
\r
server-schedules-interval-hint = 最少10秒。\r
\r
server-schedules-enabled = 已启用\r
\r
server-schedules-run-now = 立即运行\r
\r
server-schedules-executed = 计划已执行。\r
\r
server-schedules-created = 计划已添加。\r
\r
server-schedules-deleted = 计划已删除。\r
\r
server-schedules-needs-command = 输入要发送的控制台命令。\r
\r
server-schedules-never = 从不使用\r
\r
server-schedules-on = 开启\r
\r
server-schedules-off = 关闭\r
\r
server-schedules-toggle = 切换此时间表\r
\r
server-schedules-delete-confirm = 删除 { $action } 计划？\r
\r
server-schedules-col-action = 行 动\r
\r
server-schedules-col-interval = 间隔\r
\r
server-schedules-col-last = 上次运行\r
\r
server-schedules-col-state = 状态\r
\r
server-schedules-interval-value = { $secs }s\r
\r
server-schedules-running-only = 仅在服务器运行时计划火灾。\r
\r
server-resources-desc = 视觉服务器配置和已安装的插件/模组。\r
\r
server-resources-config = 服务器配置\r
\r
server-resources-port = 端口\r
\r
server-resources-max-players = 最大玩家数\r
\r
server-resources-motd = MOTD\r
\r
server-resources-difficulty = 困难\r
\r
server-resources-gamemode = 游戏模式\r
\r
server-resources-online-mode = 在线模式\r
\r
server-resources-online-hint = 在线模式拒绝未经认证的客户端。关闭它需要AuthMerreaded。\r
\r
server-resources-saved = 配置已保存 - 重启服务器以应用。\r
\r
server-resources-content = 插件和模组\r
\r
server-resources-content-empty = 尚未安装 .jar 文件。\r
\r
server-resources-content-hint = 切换一个jar以启用或禁用它；导入真实jar以添加内容。\r
\r
server-resources-import = 导入 .jar\r
\r
server-resources-imported = 已导入 { $count } 个 JAR 文件。\r
\r
server-resources-enabled = 已启用\r
\r
server-resources-disabled = 已禁用\r
\r
server-resources-folder = 文件夹\r
\r
server-settings-identity = 服务器身份\r
\r
server-settings-name = 服务器名称\r
\r
server-settings-name-hint = 重命名移动服务器文件夹 — — 请先停止服务器。\r
\r
server-settings-rename = 重命名：\r
\r
server-settings-renamed = 服务器已重命名。\r
\r
server-settings-maintenance = 维护费\r
\r
server-settings-auto-eula = 自动接受 EULA\r
\r
server-settings-auto-eula-hint = 每次开始都写入eula=true。\r
\r
server-settings-orphan-none = 没有孤儿过程。\r
\r
server-settings-orphan-clean = 清理孤立无援的\r
\r
server-settings-danger = 危险区域\r
\r
server-settings-delete-hint = 删除服务器目录和其中的每个文件。\r
\r
server-activity-desc = 此服务器启动器动作的持续审计日志 (最后200个条目)。\r
\r
server-activity-empty = 尚未记录任何活动。\r
\r
server-activity-col-time = 时间\r
\r
server-activity-col-event = 事件\r
\r
server-activity-col-detail = 细节\r
\r
server-activity-refresh = 刷新\r
\r
server-activity-started = 服务器已启动\r
\r
server-activity-stopped = 服务器停止\r
\r
server-activity-killed = 服务器已终止\r
\r
server-activity-orphan_cleaned = 已清理孤立的\r
\r
server-activity-command = 命令已发送\r
\r
server-activity-snapshot_created = 快照已创建\r
\r
server-activity-snapshot_restored = 快照已恢复\r
\r
server-activity-file_modified = 文件已修改\r
\r
server-activity-file_uploaded = 文件已上传\r
\r
server-activity-schedule_executed = 计划已执行\r
\r
server-activity-schedule_failed = 计划失败\r
\r
server-activity-renamed = 服务器已重命名\r
\r
server-activity-eula = EULA 设置已更改\r
\r
about-link-tangled = Tangled 镜像 (只读)\r
\r
about-credits-emoji = Emoji艺术：Google Noto Emoji（Apache-2.0），微软流体表情(MIT)和Twitter Temoji(CC-BY 4.0)。\r
\r
settings-java-autodownload-open = 自动下载JavaScript...\r
\r
java-download-vendor = 供应商\r
\r
java-download-image-type = 包类型\r
\r
nav-home = 首页\r
\r
page-home-title = 首页\r
\r
page-home-subtitle = 您的故事书库\r
\r
home-eyebrow = TwilightMC 启动器\r
\r
home-welcome = 欢迎回来，{ $name }\r
\r
home-welcome-guest = 欢迎使用 TwilightMC\r
\r
home-resume-hint = 您的上次会话：{ $name }\r
\r
home-resume-empty = 选择一个实例开始播放\r
\r
home-resume-title = 启动最近播放的实例\r
\r
home-resume = 恢复上次播放\r
\r
home-recent = 返回后退\r
\r
home-open-library = 打开库\r
\r
home-play = 播放\r
\r
home-open = 打开\r
\r
home-open-title = 打开实例文件夹\r
\r
home-never-played = 从未播放\r
\r
home-playtime-minutes = { $count } 播放时长\r
\r
home-playtime-hours = { $count } h 播放\r
\r
home-no-recent = 还没有最近播放过的实例。从知识库中添加一个实例以开始游戏。\r
\r
home-discover = 在 Modrint上发现\r
\r
home-discover-desc = 热门社区项目，按需求获取。没有广告，没有赞助者。\r
\r
home-filter-mods = 模组\r
\r
home-filter-modpacks = Modpacks\r
\r
home-discover-loading = 加载项目…\r
\r
home-discover-offline = 离线-无法到达Modrint。\r
\r
home-discover-empty = 现在没有任何热门话题。\r
\r
home-retry = 重试\r
\r
home-install = 安装\r
\r
home-installed = 已安装 { $name }\r
\r
home-need-instance = 首先创建一个实例，然后从Home安装模组。\r
\r
home-view-project = 查看\r
\r
home-system = 系统快照\r
\r
home-servers-card = 服务器 & P2P\r
\r
home-servers-card-desc = 管理您的服务器和对等连接\r
\r
home-cas-card = CAS 空间已保存\r
\r
home-cas-card-desc = 共享链接库中的 { $size }\r
\r
## Crash report (opt-in, anonymized)\r
\r
settings-dev-debug-protocol = Debug protocol\r
\r
settings-dev-debug-protocol-warning = 仅开发者模式。这些端点暴露了本地启动器状态 — — 将它们绑定到本地主机并需要API密钥才能在任何地方暴露它们。\r
\r
settings-dev-debug-http-plain-warning = 普通HTTP：流量未加密。\r
\r
settings-dev-debug-no-auth-warning = 未设置 API 密钥：每个本地调用者都是可信的。\r
\r
settings-dev-debug-http-enabled = 启用 HTTP 调试端点\r
\r
settings-dev-debug-protocol-port = 端口\r
\r
settings-dev-debug-http-tls = 使用 TLS\r
\r
settings-dev-debug-http-bind = 默认值为 127.0.0.1\r
\r
settings-dev-debug-mcp-enabled = 启用 MCP 端点\r
\r
settings-dev-debug-mcp-port = MCP 端口\r
\r
settings-dev-debug-mcp-bind = 默认值为 127.0.0.1\r
\r
settings-dev-debug-require-key = 需要 API 密钥\r
\r
settings-dev-debug-no-key = 未生成密钥\r
\r
settings-dev-debug-generate-key = 生成密钥\r
\r
settings-dev-debug-clear-key = 清空\r
\r
settings-dev-debug-copy-key = 复制\r
\r
settings-dev-debug-cert = 证书\r
\r
settings-dev-debug-cert-pending = 尚未生成\r
\r
settings-dev-debug-copy-cert = 复制路径\r
\r
settings-dev-debug-scopes = 读取范围\r
\r
settings-dev-debug-copy-mcp = 复制 MCP 配置\r
\r
settings-dev-debug-protocol-refresh = 刷新\r
\r
settings-dev-debug-protocol-export = 导出轨迹\r
\r
settings-dev-debug-skill-path = Debug skill\r
\r
settings-dev-debug-protocol-empty = 尚未抓取任何调试事件。\r
\r
settings-dev-debug-key-generated = API 密钥已生成。\r
\r
settings-dev-debug-copied = 已复制到剪贴板。\r
\r
## Packs\r
\r
packs-delete-title = 删除 { $name }\r
\r
wizard-modrinth-packs = Modrint模块\r
\r
wizard-modrinth-search = 搜索 Modrints modpacks…\r
\r
wizard-technic-packs = 技术模块\r
\r
wizard-technic-search = 搜索技术编解包…\r
\r
wizard-atlauncher-packs = ATLauncher 模块\r
\r
wizard-atlauncher-search = 搜索ATLauncher modpacks…\r
\r
wizard-atlauncher-loading = 正在加载 ATLauncher modpacks…\r
\r
wizard-atlauncher-empty = 没有匹配此搜索的 ATLauncher modpacks 。\r
\r
wizard-atlauncher-mc = 《我的世界》 { $version }\r
\r
wizard-ftb-title = 饲料野兽。\r
\r
wizard-ftb-import-only = FTB 包是只导入。使用 FTB 应用程序下载包，或从进纸下载包。 om, 然后在此导入归档。TwilightMC 不使用 FTB API 密钥。\r
\r
wizard-ftb-import-action = 导入 FTB 包\r
\r
wizard-pack-version = 版本\r
\r
wizard-pack-install = 安装\r
\r
wizard-pack-installing = 正在安装…\r
\r
settings-services-pastebin = Pastebin 服务\r
\r
settings-services-pastebin-desc = 可选日志/崩溃上传和共享。类型、基础URL和令牌持续存在；空白的基础URL使用服务默认值。\r
\r
settings-pastebin-type = 粘贴服务类型\r
\r
settings-pastebin-base-url = 基本网址\r
\r
settings-pastebin-token = API token\r
\r
settings-pastebin-token-placeholder = 可选的\r
\r
settings-services-servers = 服务服务器\r
\r
settings-metadata-server = 元数据服务器\r
\r
settings-metadata-server-desc = 自定义 Meta v1 基础URL；空白 = 默认 Mojang/Prism/Freesm 故障覆盖链。\r
\r
settings-assets-server = 资源服务器\r
\r
settings-fml-libraries-server = 旧的 FML库服务器\r
\r
settings-fml-libraries-server-desc = 自定义旧的 Forge/FML 库URL (Minecraft 1.5.2 及之前)；空白 = 默认值。\r
\r
settings-user-agent = 用户代理\r
\r
settings-use-default = 使用默认\r
\r
settings-services-api-keys = API 密钥\r
\r
settings-msa-client-id = Microsoft 身份验证 (MSA 客户端 ID)\r
\r
settings-msa-client-id-desc = 自定义覆盖；空白 = 内置默认值。\r
\r
settings-modrinth-token = Modrint(Modrinth 令牌)\r
\r
settings-modrinth-token-placeholder = 可选的个人令牌\r
\r
settings-modrinth-token-desc = 配置时通过授权附加的可选个人令牌；空白 = 键值。保存后不再显示。\r
\r
settings-technic-key = 技术(Technic API / 平台键)\r
\r
settings-technic-api-base = Technic API 基础 URL\r
\r
settings-polyplus = PolyPlus\r
\r
settings-polyplus-url = PolyPlus URL\r
\r
settings-services-saved = 服务已保存。\r
\r
wizard-curseforge-packs = 曲线Forge Modpacks\r
\r
wizard-curseforge-search = 搜索曲线Forge modpacks…\r
\r
wizard-curseforge-keyless = CurseForge 需要一个 API 密钥并启用集成。在“设置 -> 服务 -> API 密钥-> CurseForge”中配置它。\r
\r
wizard-curseforge-manual-fallback = 在浏览器中打开以手动下载\r
\r
worlds-browse-curseforge = 浏览曲线锻造世界\r
\r
worlds-curseforge-title = 曲线Forge世界\r
\r
worlds-curseforge-notice = CurseForge 世界需要启用 CurseForge + 一个 API 密钥。如果一个世界被阻止分发，请在您的浏览器中打开并手动导入。\r
\r
worlds-curseforge-install = 安装\r
\r
worlds-curseforge-blocked = 已阻止发布\r
\r
worlds-curseforge-installed = CurseForge世界已安装。\r
\r
settings-pastebin-type-custom = 自定义\r
\r
platform-custom = 自定义\r
\r
platform-import = 导入\r
\r
platform-atlauncher = ATLauncher\r
\r
platform-curseforge = 曲线Forge\r
\r
platform-ftb = FTB\r
\r
platform-modrinth = 多明斯\r
\r
platform-technic = 野车\r
\r
loader-none = 无\r
\r
loader-neoforge = NeoForge\r
\r
loader-forge = Forge\r
\r
loader-fabric = 法布文\r
\r
loader-quilt = 基尔特\r
\r
loader-ornithe = Ornithe\r
\r
loader-liteloader = LiteLoader\r
\r
loader-cleanroom = 清理室\r
\r
loader-legacy-fabric = 古代法布文\r
\r
loader-horizon = 地平线(Rust)\r
\r
browse-search-worlds-curseforge = 搜索曲线Forge世界。\r
\r
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }\r
\r
browse-worlds-filter = 仅可下载\r
\r
browse-worlds-no-downloadable = 没有可下载的世界与此过滤器匹配。\r
\r
browse-worlds-searching = 搜索曲线Forge。\r
\r
browse-worlds-files-loading = 正在载入世界文件。\r
\r
browse-worlds-select = 选择一个世界来查看它。\r
\r
browse-worlds-files-empty = 这个世界没有列出任何文件。\r
\r
browse-worlds-file-version = 世界文件\r
\r
browse-worlds-download-install = 下载并安装世界\r
\r
browse-worlds-installing = 正在安装世界。\r
\r
browse-worlds-blocked-fallback = 这个世界被阻止分发。在您的浏览器中打开它的CurseForge页面手动下载它。\r
\r
browse-worlds-open-page = 打开 CurseForge 页面\r
\r
browse-worlds-file-meta = MC { $versions } - { $date }\r
\r
browse-worlds-blocked-file = 已阻止发布\r
\r
download-stage-downloading = 正在下载\r
\r
download-stage-installing = 正在安装\r
\r
download-stage-resolving = 正在解决\r
\r
download-stage-extracting = 提取中\r
\r
edit-components-loader-version = 加载器版本：{ $version }\r
\r
edit-components-loader-latest = 最近稳定的\r
\r
edit-loader-title = 更改模组加载器\r
\r
edit-loader-desc = 更新此实例的元数据。启动时下载加载器件；现在没有复制文件。\r
\r
edit-loader-horizon-note = 地平线是原生的Rust引擎，不能从这里切换。\r
\r
edit-select-loader = Mod loader\r
\r
edit-loader-version = 加载器版本 (空白 = 最新稳定)\r
\r
edit-loader-save = 应用加载器\r
\r
edit-loader-saving = 应用中。\r
\r
edit-loader-saved = Mod加载器已更新。\r
\r
edit-vanilla-title = 没有安装模组加载器\r
\r
edit-vanilla-desc = Vanilla 和 Horizon 实例无法运行模式。安装Fabric, Quilt, Forge, NeoForge 或另一个支持的版本组件加载器，然后返回添加模组。\r
\r
edit-vanilla-install = Install a mod loader\r
\r
edit-download-mods-vanilla = 下载模块前安装模组加载器。\r
\r
edit-show-incompatible = 显示不兼容\r
\r
edit-sort-enabled = 已启用\r
\r
edit-sort-name = 名称\r
\r
edit-sort-version = 版本\r
\r
edit-sort-size = 大小\r
\r
edit-sort-modified = 已修改\r
\r
edit-mods-no-match = 没有安装的模组与此过滤器匹配。\r
\r
edit-mod-actions = 行动\r
\r
edit-mod-details = Mod details\r
\r
edit-mod-enabled = 已启用\r
\r
edit-mod-disabled = 已禁用\r
\r
edit-mod-description-empty = 这个模组的元数据没有带有描述。\r
\r
edit-mod-mc-version = Minecraft\r
\r
edit-mod-filename = 文件\r
\r
edit-mod-incompatible-badge = 不兼容\r
\r
edit-mod-incompatible-version = 此模组并非为《我的世界》{ $version } 制作。\r
\r
edit-select-mod-hint = 选择要检查其元数据并启用、禁用或删除它的模组。\r
\r
edit-view-configs = 查看配置\r
\r
edit-view-configs-title = 打开实例配置文件夹\r
\r
mod-show-incompatible = 显示不兼容\r
\r
mod-incompatible = 不兼容\r
\r
mod-incompatible-title = 不兼容的版本\r
\r
mod-incompatible-confirm = 此版本与实例的 Minecraft 版本或加载器不匹配。仍然要安装它吗？\r
\r
mod-install-anyway = 仍然安装\r
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)\r
\r
curse-blocked-title = 一些模组无法自动下载\r
\r
curse-blocked-explain = 这些CurseForge模组被阻止进行第三方分发或无法解决。请在您的浏览器中下载，然后TwilightMC 会自动安装匹配jars到minecraft/mods。\r
\r
curse-blocked-mod-name = Mod\r
\r
curse-blocked-open = 打开\r
\r
curse-blocked-open-all = 全部打开\r
\r
curse-blocked-downloads-watcher = 正在监视您的下载文件夹以匹配.jar文件\r
\r
curse-blocked-watching = 正在监视下载\r
\r
curse-blocked-installed = 已安装\r
\r
curse-blocked-still-missing = 仍然丢失\r
\r
curse-blocked-exact-url = 准确下载 URL\r
# Modgrade security & malware checking (https://modgrade.com/api)\r
\r
modgrade-attribution = 按Modgrade分类的安全数据\r
\r
modgrade-view-page = 在Modgrade上查看\r
\r
modgrade-confirmed-malware = 已确认恶意软件\r
\r
modgrade-warning = 安全警告\r
\r
modgrade-blocked-download = 下载已屏蔽：此平台上确认的恶意软件\r
\r
modgrade-not-checked = 未检查\r
\r
modgrade-offline = 离线：使用缓存的安全数据\r
\r
modgrade-feed-enabled = Modgrade 恶意软件源(离线, 零遥测)\r
\r
modgrade-live-lookup-enabled = Modgrade 实时项目查找(可选)\r
\r
modgrade-settings-section = Modgrade 安全\r
\r
settings-instances-source = 实例目录源\r
\r
settings-instances-source-twilightmc = TwilightMC 目录\r
\r
settings-instances-source-prism = 棱镜/ MultiMC 目录\r
\r
settings-instances-source-freesm = Freesm 目录\r
\r
settings-instances-source-auto = 自动(首选棱镜/Freesm)\r
\r
dialog-export-mrpack = 导出 Modrints 包\r
\r
filter-mrpack = Modrint包 (.mrpack)\r
\r
edit-export-mrpack = 导出 .mrpack\r
\r
settings-unlocked-secrets = 已解锁的密钥\r
\r
settings-unlocked-secrets-desc = 您发现的秘密主题。\r
\r
settings-secret-theme = 秘密主题\r
\r
easter-egg-unlocked = 解锁了隐藏主题：{ $name }\r
\r
badapple-title = 坏的小程序！\r
\r
badapple-play = 播放\r
\r
badapple-pause = 暂停\r
\r
badapple-reset = Reset\r
\r
badapple-close = 关闭\r
\r
badapple-canvas-label = Apple silhouette坏动画\r
\r
badapple-note = 一种单色的silhouette 悼念。没有音频捆绑在一起。\r
\r
theme-preset-christmas-dark = 圣诞黑色\r
\r
theme-preset-christmas-light = 圣诞灯\r
\r
settings-seasonal-theme = 季节性主题 (12月份自动圣诞节)\r
\r
settings-seasonal-theme-desc = 在12月期间自动切换到圣诞黑暗或亮光。\r
\r
settings-seasonal-enabled = 季节性主题已启用。\r
\r
settings-seasonal-disabled = 季节性主题已禁用。\r
\r
settings-december-banner = 是12月——试试圣诞黑暗/亮吗？\r
\r
settings-december-apply = 应用圣诞主题\r
\r
settings-december-dismiss = 关闭\r
# Version Components (Prism-style component stack)\r
\r
vc-loading = 正在加载组件。\r
\r
vc-filter-placeholder = 筛选组件。\r
\r
vc-col-name = 名称\r
\r
vc-col-version = 版本\r
\r
vc-col-type = 类型\r
\r
vc-kind-minecraft = Minecraft\r
\r
vc-kind-loader = Mod Loader\r
\r
vc-kind-intermediary = 中间映射\r
\r
vc-kind-lwjgl = LWJGL\r
\r
vc-kind-jarmod = Jar Mod\r
\r
vc-kind-custom = 自定义\r
\r
vc-badge-custom = 自定义\r
\r
vc-badge-disabled = 已禁用\r
\r
vc-toggle-enabled = 切换已启用\r
\r
vc-saved = 组件已保存。\r
\r
vc-removed = 组件已删除。\r
\r
vc-customized = 组件自定义为本地补丁。\r
\r
vc-reverted = 本地补丁还原。\r
\r
vc-version-changed = 版本已设置为 { $version }。\r
\r
vc-patch-saved = 补丁已保存。\r
\r
vc-added = 组件已添加。\r
\r
vc-jarmod-added = Jar 模组已添加。\r
\r
vc-install-loader = 安装加载器...\r
\r
vc-change-version = 更改版本...\r
\r
vc-move-up = 上移\r
\r
vc-move-down = 向下移动\r
\r
vc-remove = 删除\r
\r
vc-customize = 自定义\r
\r
vc-revert = 恢复\r
\r
vc-edit-json = 编辑 JSON ...\r
\r
vc-add-empty = 添加空...\r
\r
vc-add-jarmod = 添加到 Minecraft.jar...\r
\r
vc-download-all = 下载全部\r
\r
vc-reload = Reload\r
\r
vc-apply = 应用\r
\r
vc-add = 添加\r
\r
vc-loader-installed = 已安装加载器。\r
\r
vc-loader-note = 匹配中间映射和 LWJGL 将在需要时自动添加。\r
\r
vc-mapping-version = 中间版本 (空白 = 匹配Minecraft)\r
\r
vc-mapping-version-hint = 匹配 Minecraft\r
\r
vc-change-version-title = 更改版本：{ $name }\r
\r
vc-version-search = 搜索版本。\r
\r
vc-version-manual = 或者手动输入版本。\r
\r
vc-no-versions = 未找到版本。\r
\r
vc-type-release = 发布\r
\r
vc-type-snapshot = Snapshot\r
\r
vc-type-old-beta = 老测试版\r
\r
vc-type-old-alpha = 旧Alpha\r
\r
vc-recommended = 推荐的\r
\r
vc-detail-kind = 类型\r
\r
vc-detail-local-patch = 本地补丁\r
\r
vc-detail-requires = 需要\r
\r
vc-edit-json-hint = 编辑本地补丁/<uid>.json 覆盖。UID 无法更改。\r
\r
vc-empty-name = 组件名称\r
\r
vc-download-all-done = 已获取 { $count } 个组件。\r
\r
vc-detail-provenance = 出处：\r
\r
vc-provenance-upstream = 上游元件\r
\r
vc-detail-conflicts = 冲突\r
\r
common-copied = 已复制\r
\r
server-copy-failed = 无法复制\r
\r
server-state-crashed = 已损坏\r
\r
server-section-minecraft = Minecraft\r
\r
server-tab-software = 软件\r
\r
server-tab-plugins = 插件\r
\r
server-address = 服务器地址\r
\r
server-backups-open = 打开\r
\r
server-snapshots-note = 说明\r
\r
server-snapshots-meta = 版本 / 文件\r
\r
server-snapshots-created = 快照已创建。\r
\r
server-software-desc = 切换、升级、降级或重新安装服务器软件和《我的世界》版本。\`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, 和 \`eula.txt\`都被保存。\r
\r
server-software-current = 当前的\r
\r
server-software-label = 服务器软件\r
\r
server-software-version = Minecraft版本\r
\r
server-software-loader-version = 加载器版本(可选)\r
\r
server-software-preserve = \`world/\`, \`server.properties\`, \`pumpkin.toml\`, \`plugins/\`, \`mods/\`, \`eula.txt\` 被保存；陈旧的艺术品被重新解决。\r
\r
server-software-blocked-running = 在更改软件之前停止服务器。\r
\r
server-software-applying = 应用中。\r
\r
server-software-apply = 应用软件\r
\r
server-software-updated = 服务器软件已更新。\r
\r
server-plugins-desc = 在 \`plugins/\` (Paper/Purpur/Velocity) 或 \`mods/\` (Fabric/Forge/NeoForge); 启用/禁用 (\`.jar.disabled\`), 上传, 删除, 并从 Modrinth中单击安装. Modgrade 安全检查.\r
\r
server-plugins-add-local = 上传 .jar\r
\r
server-plugins-empty = 未安装插件/模组。\r
\r
server-plugins-added = 插件已添加\r
\r
server-plugins-installed = 插件已安装。\r
\r
server-plugins-delete-confirm = 删除 { $name }？\r
\r
server-plugins-enable = 启用\r
\r
server-plugins-disable = 禁用\r
\r
server-plugins-search-placeholder = 搜索 Modrint插件 / 模组...\r
\r
server-plugins-no-results = 没有结果。\r
\r
server-plugins-install = 安装\r
\r
server-stop = 停止\r
\r
security-passed = 安全/通过\r
\r
security-warning = 警告\r
\r
security-confirmed-malware = 已确认恶意软件\r
\r
security-unverified = 未验证 / Purged\r
\r
security-not-checked = 未检查\r
\r
security-scan-safety = 扫描安全\r
\r
security-scan-plugins-safety = 扫描插件安全\r
\r
security-scanning = 扫描。\r
\r
security-scanned = 安全扫描完成。\r
\r
security-scan-failed = 扫描失败。\r
\r
security-attribution = Modgrade的安全数据。\r
\r
security-section = 安全和恶意软件扫描\r
\r
security-offline-note = 离线malware.json feed使用每个模组零的遥测值；在触发时仅实时查找公共的 Modrinth/CurseForge IDs 或选定的文件哈希。\r
\r
security-modgrade-link = https://modgrade.com\r
\r
modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)\r
\r
modrinth-hash-check-enabled = Modrint校验(version_file SHA-1)\r
\r
security-block-malware = 已确认的恶意软件无法下载。\r
# Per-instance settings (Prism-style overrides)\r
\r
inst-settings-tab-java = Java & 内存\r
\r
inst-settings-tab-window = 窗口和控制台\r
\r
inst-settings-tab-env = 环境与命令\r
\r
inst-settings-tab-notes = 注\r
\r
inst-settings-override = 覆盖全局设置\r
\r
inst-settings-reset = 重置为全局默认值\r
\r
inst-settings-save = 保存设置\r
\r
inst-settings-saved = 实例设置已保存。\r
\r
inst-settings-reset-done = 实例覆盖重置为全局默认值。\r
\r
inst-settings-loading = 正在加载实例设置...\r
\r
inst-settings-save-failed = 无法保存实例设置。\r
\r
inst-settings-using-global = 使用全局启动器设置。\r
\r
inst-settings-java-title = Java 安装\r
\r
inst-settings-java-select = 发现 Java Runtime\r
\r
inst-settings-java-auto = 自动检测 / 全局默认\r
\r
inst-settings-java-path = 自定义 Java 可执行文件\r
\r
inst-settings-java-path-placeholder = javaw / java 可执行文件路径\r
\r
inst-settings-java-browse = 浏览...\r
\r
inst-settings-java-skip-compat = 跳过 Java 兼容性检查\r
\r
inst-settings-memory-title = 内存和垃圾收集器\r
\r
inst-settings-memory-min = 最小内存 (Mib)\r
\r
inst-settings-memory-max = 最大内存 (MiB)\r
\r
inst-settings-gc-preset = GC Preset\r
\r
inst-settings-gc-default = 默认设置\r
\r
inst-settings-gc-auto = 自动操作\r
\r
inst-settings-gc-zgc = 生成ZGC\r
\r
inst-settings-gc-shenandoah = Shenandoah\r
\r
inst-settings-gc-aikar = Aikar的G1GC\r
\r
inst-settings-gc-custom = 自定义\r
\r
inst-settings-jvm-args-title = Extra JVM Arguments\r
\r
inst-settings-jvm-mode = 参数应用程序\r
\r
inst-settings-jvm-mode-replace = 替换全局的 JVM 参数\r
\r
inst-settings-jvm-mode-append = 附加到全局的 JVM 参数\r
\r
inst-settings-jvm-args-placeholder = 例如：-XX：+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true\r
\r
inst-settings-window-title = 游戏窗口\r
\r
inst-settings-window-maximized = 开始最大化/全屏\r
\r
inst-settings-window-width = 窗口宽度 (px)\r
\r
inst-settings-window-height = 窗口高度 (px)\r
\r
inst-settings-console-title = 控制台和帐户\r
\r
inst-settings-console-inherit = 继承全局范围\r
\r
inst-settings-console-yes = 否\r
\r
inst-settings-console-no = 否\r
\r
inst-settings-show-console = 运行时显示控制台\r
\r
inst-settings-auto-close-console = 游戏清理退出时自动关闭控制台\r
\r
inst-settings-account-label = 首选账户\r
\r
inst-settings-account-global = 使用活跃的全局账户\r
\r
inst-settings-env-title = 环境变量\r
\r
inst-settings-env-desc = 自定义环境变量传递到 Minecraft 子流程。\r
\r
inst-settings-env-key = 变量名称\r
\r
inst-settings-env-value = 值\r
\r
inst-settings-env-add = 添加变量\r
\r
inst-settings-env-empty = 没有定义每个实例的环境变量。\r
\r
inst-settings-commands-title = 启动命令和钩子\r
\r
inst-settings-commands-warning = 安全说明：包装、启动前和退出后的命令直接使用您的本地用户权限执行。只能输入您信任的命令。\r
\r
inst-settings-wrapper-cmd = 包装器命令\r
\r
inst-settings-wrapper-placeholder = 例如：gamemoderun 或 mangohud --dlsym\r
\r
inst-settings-prelaunch-cmd = 预启动命令\r
\r
inst-settings-prelaunch-placeholder = 在 Minecraft 启动前运行(非零退出中止启动)\r
\r
inst-settings-postexit-cmd = 退出后命令\r
\r
inst-settings-postexit-placeholder = Minecraft退出后运行\r
\r
inst-settings-commands-vars-hint = 可用变量： $INST_NAME、 $INST_ID、 $INST_DIR、 $INST_MC_DIR、 $INST_JAVA\r
\r
inst-settings-notes-title = 实例注释\r
\r
inst-settings-notes-desc = 此实例的个人笔记、modpack提醒或服务器地址。\r
\r
inst-settings-notes-placeholder = 为此实例写入备注...\r
# Automatic CAS deduplication & on-demand Modgrade project lookup\r
\r
cas-auto-deduplicate-label = 安装后自动优化和反复制\r
\r
cas-auto-deduplicate-desc = 每当启用零复制链接时，运行非屏蔽的背景去掉模组/, 资源信任节/, 以及Shaderpacks/进入全球CAS商店。\r
\r
security-partly-checked = 部分检查\r
\r
security-modgrade-lookup = Modgrade 查询\r
\r
security-modgrade-lookup-title = 运行 Modgrade 工程查询 API 检查\r
\r
security-modgrade-looking-up = 正在查找...\r
\r
security-modgrade-lookup-done = Modgrade 查询完成（已检查 { $count } 项）。\r
\r
security-modgrade-lookup-failed = Modgrade 查找失败。\r
\r
security-modgrade-view-page = 在Modgrade上查看\r
`;export{r as default};
