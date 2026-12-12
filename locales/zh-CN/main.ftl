# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = 取消

common-save = 保存

common-close = 关闭

common-open = 打开

common-reset = Reset

common-restore = 恢复

common-delete = 删除

common-clear = 清空

common-copy = 复制

common-rename = 重命名：

common-back = 后退

common-next = 下一个

common-add = 添加

common-retry = 重试

common-refresh = 刷新

common-loading = 正在加载…

common-unknown = 未知

common-none = 无

common-on = 在

common-off = 关闭

common-active = 已启用

common-default = 默认

common-custom = 自定义

common-ok = 好的

backend-unavailable = Tauri后端在此预览中不可用。

app-document-title = 双ightMC

## Alerts and toasts

alert-title = 警告

alert-cancel = 取消

alert-ok = 好的

toast-dismiss = 单击以关闭

toast-region-label = 通知

toast-logs-copied = 日志已复制到剪贴板。

toast-copy-failed = 复制失败：{ $error }

toast-launch-failed = 启动失败：{ $error }

toast-renamed = 已重命名为 { $name }。

toast-rename-failed = 重命名失败：{ $error }

toast-exported-twpack = 已将 { $name } 导出为 .twpack 文件。

toast-export-failed = 导出失败：{ $error }

toast-shortcut-created = 已创建快捷方式：{ $path }

toast-shortcut-failed = 快捷方式失败：{ $error }

## Application shell

app-name = 双ightMC

app-channel = 测试版

app-version = TwilightMC { $version }

nav-instances = 实例

nav-servers = 服务器 & P2P

nav-downloads = 下载

nav-settings = 设置

nav-accounts = 账户

nav-add-instance = 添加实例

nav-manage-accounts = 管理账户

nav-manage-signin = 管理并登录

nav-expand-sidebar = Expand sidebar

nav-collapse-sidebar = 折叠侧边栏

nav-back-instances-title = 返回实例库

mode-launcher = 启动器

mode-client = 客户端：

status-ready = 准备好

status-launching = 运行 { $name }…

status-launching-server = 运行 { $name } → { $server }…

status-launching-world = 运行 { $name } → world "{ $world }"…

status-launch-failed = 启动失败

status-modpack-installed = 已安装模块包。

status-instance-trash = 实例移动到回收站。

status-instance-deleted = 实例已删除。

status-moved-group = 已将 { $name } 移至 { $group }。

status-ungrouped = { $name } 已取消分组。

status-copied = 转载自 { $name }。

status-copy-failed = 复制失败：{ $error }

status-renamed = 将 { $name } 重命名为 { $newName }。

status-exported = 已导出至 { $path }。

status-packing = 用7z… 打包

status-shortcut-created = 已创建快捷方式：{ $path }

status-instance-created = 已创建实例 { $name }。

status-twpack-imported = .twpack imported.

status-file-picker-unavailable = 在此构建中不可用文件选择器。

status-java-saved = Java 设置已保存。

status-folders-updated = 文件夹已更新。

status-staging-cleaned = 清理待办事项。

page-instances-title = 实例

page-instances-subtitle = 您的库 — — 打开向导或丢弃一个包。

page-servers-title = 服务器 & P2P

page-servers-subtitle = 使用 Minekube Connect 隧道创建和运行本地服务器。

page-downloads-title = 下载

page-downloads-subtitle = 在稍后的里程碑里直接下载土地。

header-back-instances = 返回实例

action-add-instance = 添加实例

action-instance-folder = 实例文件夹

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = 设置

filter-instances = 过滤实例…

console-title = 控制台抽屉(实时记录)

console-running = 正在运行

console-clear = 清空

console-copy = 复制

console-kill = 击杀数

console-hide = 隐藏

console-collapse = 折叠控制台

console-expand = 展开控制台

console-collapse-short = 收起

console-kill-title = 结束游戏进程

console-empty = 一旦启动，游戏输出就会显示在这里。

console-kill-requested = 击杀请求

console-exit-code = 启动器发现该进程已终止，退出代码为 { $code } 或 0x{ $hex }。

## Instance grid and card

grid-aria = 实例

grid-no-match = 没有实例与“{ $query }”匹配。

grid-empty-title = 尚无实例

grid-empty-body = 从版本列表中创建一个，或将.mrpack/ .twpack 拖放到向导。

grid-add = 添加实例

instance-never-played = 从未播放

instance-menu = 菜单

instance-play = 播放

instance-edit = 编辑实例

instance-open-folder = 打开文件夹

instance-view-logs = 查看日志

instance-delete = 删除

instance-meta-never = 《我的世界》 { $version }

instance-meta-played = 《我的世界》{ $version }，最后一次游玩时间为 { $date }，总游玩时长为 { $duration }

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } 已安装

instance-name = 实例名称

## Instance context panel

ctx-aria = 所选实例详细信息

ctx-close-title = 关闭面板(Esc)

ctx-close-aria = 清除选区并关闭实例面板

ctx-change-icon-title = 更改实例图标

ctx-change-icon-aria = 更改此实例的图标

ctx-rename-title = 重命名实例

ctx-rename-aria = 重命名实例

ctx-group = 组别

ctx-launch-title = 启动 { $name }

ctx-launch-running = 游戏已经在运行

ctx-kill-title = 停止正在运行的游戏

ctx-change-group-title = 移动此实例到另一个组

ctx-group-none = 没有组

ctx-new-group = 新建组…

ctx-add-group = 添加

ctx-folder-title = 打开实例文件夹

ctx-folder-unknown = 存储未知

ctx-export-zip-title = 将此实例导出为 .zip

ctx-export-twpack-title = 将此实例导出为压缩的 .twpack (7z)

ctx-copy-title = 克隆此实例

ctx-shortcut-title = 创建启动此实例的桌面快捷方式

action-launch = 启动

action-kill = 击杀数

action-edit = 编辑

action-change-group = 更改组

action-folder = 文件夹

action-export = 导出

action-export-twpack = Export .twpack

action-copy = 复制

action-delete = 删除

action-shortcut = 创建快捷方式

action-rename = 重命名：

## Durations (Fluent plural selectors)

duration-hours =
    { $hours ->
        [one] { $hours } 小时
       *[other] { $hours } 小时
    }

duration-minutes =
    { $minutes ->
        [one] { $minutes } 分钟
       *[other] { $minutes } 分钟
    }

duration-seconds =
    { $seconds ->
        [one] { $seconds } 秒
       *[other] { $seconds } 秒
    }

## Client mode

client-no-account = 没有选择账户

client-no-account-body = 在这里选择或创建一个帐户来查看您的字符。

client-open-accounts = 打开账户管理器

client-skin-title = 交换皮肤PNG

client-cape-title = 交换帽子PNG

client-reset-title = 返回默认外观

client-skin = 皮肤…

client-cape = Cape…

client-reset = Reset

client-quick-launch = 快速启动

client-no-instances = 尚无实例

client-console-title = 打开控制台抽屉栏

client-console = 控制台

client-launch = LAUNCH游戏

client-game-running = 游戏运行…

client-no-instance = 没有选择实例

client-my-servers = 我的服务器

client-servers-note = 只有你决定生活在这里

client-join = 加入

client-join-title = 将 { $address } 与 { $instance } 合并

client-remove-pin = 从我的服务器删除

client-no-pins = 尚无固定服务器 — 在下方添加一个。

client-pin-name = 名称

client-pin-address = host.or.ip[:port]

client-pin = 置顶

client-pin-invalid = 地址必须是主机名(可选主机:端口)。

accounts-overview = 概览

accounts-add = 添加帐户

accounts-saved = 已保存的账户

accounts-sections-aria = 账户部分

accounts-overview-title = 账户概览

accounts-overview-desc = 包含帽子/外图层的字符触发使用

accounts-preview-title = 预览 { $name }

accounts-active-badge = 激活

accounts-uuid = 配置文件 UUID

accounts-skin-source = 皮肤源

accounts-cape = 开普省

accounts-renewable = 可再生令牌

accounts-skin-default = 默认 (Steve/Alex)

accounts-skin-custom = 自定义皮肤

accounts-cape-custom = 自定义帽子

accounts-none = 无

accounts-token-yes = 是的 — — 静音刷新可用

accounts-token-no = 否

accounts-empty-title = 尚无账户

accounts-empty-body = 添加离线配置文件，使用 Ely.by 或 Microsoft 登录，或在任何自定义 Ygdrasil 服务器上点数 — 一切都在添加账户部分。

accounts-add-one = 添加帐户

accounts-add-title = 添加帐户

accounts-add-desc = 离线配置，Ely.by (rowser 或设备代码)，Microsoft and 自定义 Yggdrasil 服务器。

accounts-saved-title = 已保存的账户

accounts-saved-desc = 设置活动配置，静默更新令牌，编辑皮肤 - 或删除帐户。

account-type-offline = 离线的

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = 皮肤和帽子

account-refresh-title = 静默续订此账户的令牌

account-refreshing = 刷新…

account-refresh = 刷新令牌

account-set-active = 设置已激活

account-remove = 删除

accounts-remove-confirm-title = 删除 { $name }？

accounts-remove-confirm = 此帐户及其保存的皮肤数据将从启动器中删除。您可以稍后再添加它。

accounts-removed = 已移除帐户

account-no-accounts = 尚无帐户 — — 添加一个。

account-skin-label = 皮肤：

account-cape-label = 上限：

account-editor-save = 保存

account-editor-clear = 清空

choose-skin = 选择一个皮肤PNG

choose-cape = 选择一个帽子PNG

filter-png-textures = PNG textures

## Sign in

signin-tab-offline = 离线的

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = 自定义

signin-offline-placeholder = 离线用户名 (3-16个字母, 数字, _)

signin-offline-uuid = JVM UUID v3 预览：

signin-offline-note = 没有密码，没有验证 — 游戏正以此用户名运行，离线使用 UUID。

signin-add = 添加

signin-ms = 使用 Microsoft 登录

signin-ms-note = 设备代码在microsoft.com/link打开登录 — — 没有密码进入启动器。

signin-requesting = 正在请求设备代码…

signin-enter-code = 输入此代码

signin-device-code = 设备代码

signin-copied = 已复制

signin-copy-code = 复制代码

signin-restart = 重新启动

signin-waiting = 正在等待您在… 中完成签名

signin-signed-in = 登录-帐户已保存。

signin-ely-done = 已登录-Ely.by帐户已保存并激活。

signin-another = 登录另一个帐户

signin-ely-title = 用 Ely.by 登录

signin-ely-browser = 使用浏览器登录(推荐)

signin-ely-waiting = 等待浏览器…

signin-ely-browser-note = 在您的浏览器中打开帐户.ely.by并自动返回 — — 没有密码进入启动器。

signin-ely-device = 使用设备代码

signin-ely-open = 打开页面

signin-ely-classic = 经典登录(fallback) — — 用户名和密码

signin-ely-classic-note = 您的皮肤、cape 和 UUID 直接从 Ely.by。启动SHA-256 验证的 authlib-injector 代理，目标是authserver.ely.by - 没有要配置的 URL。

signin-username-email = Ely.by 用户名或电子邮件

signin-password = 密码

signin-signing-in = 正在登录…

signin-sign-in = 登录

signin-custom-url = 服务器 URL (authlib-injector)

signin-custom-username = 用户名 (3-16个字母, 数字, _)

signin-skin-png = Skin PNG:

signin-cape-png = 开普省：

signin-add-custom = 添加自定义账户

signin-custom-note = 启动器自动将已验证的 SHA 256 认证的 authlib-injector 代理到 <shared>/libraries/ 下次启动此帐户。

## Settings

settings-sections-aria = 设置部分

settings-back-title = 返回实例库

settings-appearance = 外观

settings-java = Java & 内存

settings-horizon = 地平引擎

settings-storage = 文件夹

settings-api = 服务

settings-accessibility = 无障碍环境

settings-about = 关于 & 更新

settings-accounts-title = 打开专用账户页面

settings-appearance-title = 外观

settings-appearance-desc = 主题模式和重置整个启动器的重音。

settings-theme = 主题

settings-theme-ground-title = { $name }: { $ground }

settings-dark-ground = 暗地板

settings-light-ground = 浅地

settings-accent = 首选颜色

settings-icon-pack = 图标包

settings-icon-pack-desc = 跨越启动器使用的玻璃集。Fluent (Auto)跟随主题。

pack-hint-fluent-auto = Freesm Fluent · 跟随主题

pack-hint-fluent = Freesm Fluent · 灯光链接

pack-hint-fluent_dark = Freesm Fluent · 白色墨水

pack-hint-breeze_dark = 棱子 · KDE 微风暗色

pack-hint-breeze_light = 棱晶·KDE 微风光

pack-hint-pe_colored = 棱镜 · 全色PE

pack-hint-twemoji = 表情胶片 · 经典外观

theme-preset-twilight-dark = 双极暗色

theme-preset-twilight-light = 双色光

theme-preset-catppuccin-latte = Catppuccin Latte

theme-preset-catppuccin-frappe = Catppuccin Frappé

theme-preset-catppuccin-macchiato = Catppuccin Macchiato

theme-preset-catppuccin-mocha = Catppuccin Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Night

theme-preset-gruvbox-dark = Gruvbox 暗色

theme-preset-gruvbox-light = Gruvbox 灯光

theme-preset-high-contrast = 高对比度

icon-pack-fluent-auto = Fluent (Auto)

icon-pack-fluent = 流光灯

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = 微风暗色

icon-pack-breeze_light = 微风光

icon-pack-pe_colored = 棱镜PE 着色

icon-pack-twemoji = Twemoji

settings-custom-theme = 创建一个自定义主题

settings-custom-theme-desc = 建立您自己的调色板；它生活在这个浏览器中，并加入上面的网格。

settings-theme-name = 主题名称

settings-ground-type = 地面类型

settings-dark = 深色

settings-light = 亮色的

settings-token-bg1 = 画布

settings-token-bg2 = 表面

settings-token-bg3 = 微调

settings-token-border1 = Border

settings-token-fg1 = 文本

settings-token-fg2 = 静音文本

settings-token-accent1 = 刻度

settings-token-accent2 = 星重力

settings-token-color-label = { $label } 颜色

settings-token-hex-label = { $label } 十六进制

settings-clone-theme = 克隆活动主题

settings-save-theme = 保存主题

settings-import-export = 导入/导出

settings-theme-json = 在此粘贴导出的主题 JSON

settings-export-draft = 导出草稿

settings-import-json = 从 JSON 导入

settings-clone-title = 将活动主题的颜色复制到生成器

settings-export-title = 将生成器草稿写入字段

settings-import-title = 在字段保存JSON作为自定义主题并使用

settings-custom-loaded = 加载活动主题的令牌 — 微弱并保存。

settings-theme-saved = 已保存“{ $name }”。

settings-theme-deleted = 主题已删除。

settings-theme-exported = 主题 JSON 在下面写入 — 复制以共享。

settings-theme-expected = 期望一个主题对象。

settings-theme-imported = 已导入“{ $name }”。

settings-theme-import-failed = 导入失败：{ $error }

settings-delete-theme = 删除 { $name }

settings-language = 语言

settings-language-desc = 选择启动器语言，立即应用更改。

language-en-US = 英语(美国)

language-vi-VN = Tieed-Ng Vieited(正在进行)

settings-language-translations-title = 帮助翻译 TwilightMC

settings-language-fluent-desc = 所有字符串都是 locales/<lang>/main.ftl项目的 Fluent .ftl 文件。翻译是在 Crowdin 上社区驱动的——缺少的语言可以回到英文。

settings-crowdin = 在 Crowdin 上翻译

settings-java-title = Java & 内存

settings-java-desc = 哪个JVM运行游戏和它获得多少内存。

settings-java-runtime = Java 运行时间

settings-java-auto = 自动发现(推荐)

settings-java-option = Java { $major } — { $home }

settings-java-custom-option = 自定义 — { $path }

settings-java-probing = 探究系统根源…

settings-java-none = 没有检测到运行时间。

settings-java-rescan = Rescan JREs

settings-java-browse = 浏览/添加自定义 Java…

settings-java-checking = 正在检查…

settings-java-apply = 应用

settings-java-active = 活动运行时间：

settings-java-auto-lower = 自动发现

settings-java-not-applied = (选择尚未应用)

settings-java-added = 添加了 Java { $major } ({ $version })

settings-java-applied = Applied. Launches will used this runtime

settings-java-reverted = 恢复为自动发现。

settings-java-active-badge = 已激活

settings-memory-title = 内存分配

settings-memory-hint = 0 = 启动器默认值。推荐：2048-4096。

settings-save-java = 保存 Java 设置

settings-gc-preset = 垃圾收集器预设

settings-gc-default = 默认 (JVM 默认)

settings-gc-auto = 自动(智能)

settings-gc-zgc = 生成ZGC

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikar的G1GC

settings-gc-custom = 自定义

settings-gc-extra = Extra JVM arguments

settings-gc-preview = 实时JVM标志预览

settings-gc-badge-15plus = Java 15+

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20+

settings-choose-java = 选择一个 Java 可执行文件

filter-java = Java

settings-horizon-title = 地平引擎

settings-horizon-desc = 本机Rust 引擎。 使用地平线加载器创建的实例运行没有JVM的原版世界； 启动器在每次启动前下载并验证Mojang的资产进入共享商店。 二进制文件永远不会被捆绑——将启动器指向您自己的构建。

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = 水平二进制文件

settings-horizon-placeholder = C:\Horizon\水平.exe (空=未配置)

settings-horizon-browse = 浏览…

settings-horizon-save = 保存

settings-horizon-configured = 已配置

settings-horizon-not-configured = 未配置

settings-horizon-missing = (找不到文件)

settings-horizon-saved = 已保存。地平线实例将用这个二进制程序启动。

settings-horizon-cleared = 清除。水平实例在二进制设置之前无法启动。

settings-horizon-contract = 发射合同：

settings-horizon-contract-note = 水平输出流进入控制台抽屉；阻止引擎使用与 Java 实例相同的进程树杀人。

settings-horizon-contract-line = light-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = 检测已安装

settings-horizon-detected = 检测到的版本

settings-horizon-none-detected = 未找到本地构建。

settings-horizon-use = 使用

settings-horizon-releases = 可用的版本

settings-horizon-latest = 最新的稳定状态

settings-horizon-install = 安装版本

settings-horizon-installed = 已安装 { $tag }。现在这是活动的 Horizon 二进制文件。

settings-horizon-no-platform = 此平台没有发布的构建。

dev-mode-unlocked = 开发者模式解锁。

settings-dev-title = 开发者

settings-dev-desc = 高级启动器和模组开发者的诊断和调试工具。这里的更改影响每次的 JVM 发射。

settings-dev-hint = 双ightMC 版本

settings-dev-mode = 开发者模式

settings-dev-mode-desc = 显示开发者工具并启用 WebView 查看器快捷方式 (F12 / Ctrl+Shift+I)。

settings-dev-open-devtools = Open Webview DevTools

settings-dev-debugging = 调制和调试

settings-dev-jdwp = JDWP 调试器 (JVM 启动)

settings-dev-jdwp-port = JDWP 端口

settings-dev-mixin = Mixin 调试导出 + 详细日志记录

settings-dev-filesystem = 文件系统和 CAS 检测

settings-dev-symlinks = 无权限符号链接

settings-dev-symlinks-na = 不适用于此平台

settings-dev-cas-root = CAS blob root

settings-dev-link-strategy = 链接策略

settings-dev-refresh = 刷新诊断信息

settings-dev-storage = 存储和暂存中

settings-dev-inspect-config = 查看 twilight_config.json

settings-dev-config-title = 原始启动器配置

settings-dev-close = 关闭

dev-actions-title = 开发者动作

dev-copy-command = 复制 Raw 启动命令

dev-copy-id = 复制实例 ID / Slug

dev-copy-path = 复制存储路径

dev-copied-command = 原始启动命令已复制。

dev-copied-id = 实例 ID 已复制。

dev-copied-path = 已复制存储路径。

settings-choose-horizon = 选择地平线引擎二进制文件

filter-executable = 可执行文件

settings-folders-title = 文件夹

settings-folders-desc = 当事件发生时，库、模组和下载处于活动状态。空白输入保留应用数据文件夹下的默认值。

cas-title = 全局CAS & 零复制链接

cas-desc = 共享的 content-addressed 商店 (uv-style) 在不同实例之间避免复制Mod jars，而启动则继续工作 — mods 链接从 CAS 而不是重复。

cas-enable = 使用 CAS 硬链接/符号链接/交叉点

cas-stats-blobs = CAS blobs: { $count }

cas-stats-size = CAS 尺寸：{ $size }

cas-refresh = 刷新

cas-optimize = 优化并复制实例

cas-done-deduplicate = 已优化 { $files } 个文件 — 回收了 { $size }。

cas-gc = 清理未使用的缓存 (GC)

cas-done-gc = 已移除 { $count } 个未使用的 CAS 数据块（已回收 { $size } 个）。

settings-app-data = 应用数据文件夹

settings-open-app-data = 在文件浏览器中打开应用数据文件夹

settings-folder-default = (默认)

settings-folder-custom = (自定义)

settings-folder-reset-title = 返回默认应用数据子目录

settings-folder-pick = 选择一个目录

settings-folder-open = 在文件浏览器中打开此文件夹

settings-staging = 部署：{ $path }

settings-purge = 清理待办事项

settings-purge-title = 敦促中转区域

settings-purge-running = 游戏运行时不可用

settings-folder-instances = 实例

settings-folder-instances-hint = 实例库；在存在时采用现有的棱镜或 FreesmLauncher 商店

settings-folder-shared = 共享库和资源

settings-folder-shared-hint = 文物库的启动来自

settings-folder-versions = 版本

settings-folder-versions-hint = 版本元数据和 jars

settings-folder-mods = 模组

settings-folder-mods-hint = 中央模组文件夹 / 缓存

settings-folder-icons = 图标

settings-folder-icons-hint = 自定义实例图标

settings-folder-java = Java Runtimes

settings-folder-java-hint = 自动下载Java

settings-folder-skins = 皮肤

settings-folder-skins-hint = 本地皮肤和免费胶囊商店

settings-folder-downloads = 下载

settings-folder-downloads-hint = 下载和临时staging

settings-folder-servers = 服务器

settings-folder-servers-hint = 服务器管理器根(每个服务器一个文件夹)

settings-api-title = 服务

settings-api-desc = 第三方API的可选密钥。启动器完全无法使用 — — 每个默认流都是密钥。

settings-cf-key = CurseForge API 密钥

settings-cf-configured = (配置)

settings-cf-not-set = (未设置)

settings-cf-desc = 可选：从CurseForge为Studios获取您自己的密钥，如果您愿意，请通过Freesm Launcher获取密钥。 用于应用内的CurseForge模组浏览器并从导入的CurseForge软件包自动下载模组；已在本地保存，不会被捆绑。

settings-cf-enabled = 启用CurseForge集成

settings-cf-enabled-hint = 关闭每个CurseForge API 调用。无钥匙导入和 Modrinth 下载保持正常工作。

settings-cf-get-key = 在 console.curseforge.com 获取您的 CurseForge API 密钥

settings-cf-placeholder-saved = •••

settings-cf-placeholder = 粘贴您的 CurseForge API 密钥

settings-cf-save-title = 保存 CurseForge API 密钥 (空白清除)

settings-cf-saved = 已保存。导入的曲线Forge包将解决他们下载的模组问题。

settings-cf-cleared = 已清除。零键流 (Modrinth 核心模组 + 手动导入) 仍然处于活动状态。

settings-a11y-title = 无障碍环境

settings-a11y-desc = 为屏幕阅读器和标题用户调整建议、安装和启动前设置的辅助配置文件。

settings-blind-title = 盲人模式

settings-blind-desc = 屏幕阅读器和音频导航。建议在Fabric上访问Minecraft和空间-音频模组；强烈建议在Vanilla 或地平线上使用Fabric 。

settings-blind-aria = 盲模式(屏幕阅读器和音频导航)：建议在Fabric 上访问Minecraft，并建议在Vanilla 或地平线上使用Fabric

settings-blind-toggle = 切换透明模式

settings-deaf-title = Deaf 模式

settings-deaf-desc = 关闭字幕和视觉音效。在每次发射前强制显示选项.txt中的字幕：true，并建议视觉声音Fabric mods。

settings-deaf-aria = Deaf 模式 (闭合字幕和视觉音效)：在启动前强制执行显示字幕，并建议视觉声音Fabric 模组

settings-deaf-toggle = 切换聋模式

settings-a11y-status = “盲人模式”是 { $blind }。“聋人模式”是 { $deaf }。

settings-about-title = 关于 & 更新

settings-about-desc = 构建信息和项目链接。

settings-about-version = TwilightMC { $version }

settings-about-channel = 测试版

settings-github = GitHub repository

settings-releases = 发布(稳定构建)

settings-report = 报告一个问题

settings-kofi = 在 Ko-Fi 上支持

settings-about-footer = 开放源码Minecraft启动器。Vanilla、Fabric 和 Quilt 今天；更多的加载器在以后的里程碑中降落。

## Edit instance

edit-sections-aria = 实例部分

edit-back = 返回首页

edit-components = 版本组件

edit-mods = 模组

edit-screenshots = 屏幕截图

edit-logs = 日志

edit-settings = 设置

edit-components-title = 版本组件

edit-components-desc = 版本堆栈此实例已启动。

edit-components-mc = 《我的世界》 { $version }

edit-components-loader = 加载器：{ $loader }

edit-components-last = 最近一次播放：{ $date }

edit-components-never = 从来没有

edit-components-future = 在以后的里程碑中，版本组件切换(向上/降级和向上) 土地。

edit-mods-desc = 此实例中的每一个 .jar 模组文件夹；切换重命名它。

edit-mods-installed = 已安装 ({ $count })

edit-filter-mods = 过滤已安装的模组…

edit-get-more-mods-title = 直接从Modrint浏览并安装模组

edit-get-more-mods = 获取更多模组

edit-enable = 启用

edit-disable = 禁用

edit-delete-mod = 删除 { $name }

edit-mods-loading = 正在加载模组…

edit-mods-empty = 未安装模组 — — 使用 添加 Mod 来选择.jar 文件，或获取更多模组。

edit-add-mod = Add Mod

edit-open-mods = 打开Mods文件夹

edit-open-mods-title = 打开实例模组文件夹

edit-worlds = 世界

edit-worlds-title = 世界

edit-worlds-desc = 在Minecraft/saving中的单人游戏世界。备份是在实例备份文件夹中的 zip 归档。

worlds-installed = Worlds ({ $count })

worlds-launch = 播放

worlds-launch-title = 直接启动游戏并进入 { $name }

worlds-backup = 备份

worlds-backup-title = 将 { $name } 压缩到备份文件夹中

worlds-backup-done = 备份 { $name } → { $path }

worlds-loading = 正在加载世界…

worlds-empty = 还没有世界 — — 在游戏中创建一个，它会显示在这里。

worlds-backups = 备份 ({ $count })

worlds-backups-empty = 尚无备份 — 使用备份来压缩世界。

worlds-open-backups = 打开备份文件夹

worlds-open-backups-title = 打开实例备份文件夹

worlds-restore-title = 将 { $name } 中的世界恢复到“saves”文件夹中

worlds-restore-confirm-title = 还原此备份？

worlds-restore-confirm = 恢复 { $name } 中的世界将覆盖当前同名的世界文件夹。此时游戏不应处于运行状态。

worlds-restore-done = 从 { $name } 恢复了世界。

edit-resourcepacks = 资源包

edit-resourcepacks-title = 资源包

edit-resourcepacks-desc = 首先是最新的Minecraft/Resourcepack存档。

edit-shaderpacks = Shader 包

edit-shaderpacks-title = Shader 包

edit-shaderpacks-desc = Shader 归档在 minecraft/shaderpacks, 最新的。

packs-installed = 已安装 ({ $count })

packs-loading = 正在加载包…

packs-empty = 还没有包 — — 从 Modrint下载一个 或 导入 .zip 。

packs-browse-packs = 在Modrint上浏览资源包

packs-browse-shaders = 在Modrint上浏览Shader 包

packs-browse-title = 搜索符合此构建的软件包的 Modrints

packs-add = 导入.zip…

packs-add-title = 选择包归档以导入

packs-open-packs = 打开资源包文件夹

packs-open-packs-title = 打开资源信任文件夹

packs-open-shaders = 打开Shader 包文件夹

packs-open-shaders-title = 打开Shaderpacks 文件夹

packs-download = 下载

packs-download-title = 下载选中的包到包文件夹

packs-downloaded = 已下载 { $name }。

packs-delete-confirm-title = 删除这个包吗？

packs-delete-confirm = 永久从 packs 文件夹中删除 { $name }。

packs-fonts-confirm-title = 资源包包含字体

packs-fonts-confirm =
    { $name } contains { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.

packs-fonts-confirm-action = 仍然导入

packs-fonts-cancelled = 导入已取消：{ $name } 包含字体，因此未被复制。

screenshots-copy-image = 复制图像

screenshots-copy-path = 复制路径

screenshots-copied-image = 图像已复制到剪贴板。

screenshots-copied-path = 路径已复制到剪贴板。

screenshots-open-folder = 打开文件夹

screenshots-copy-image-error = 屏幕截图尚未加载。

screenshots-preview-unavailable = 预览不可用

logs-copy-log = 复制日志

logs-copied-log = 日志已复制到剪贴板。

logs-empty-content = (空日志文件)

logs-select-hint = 选择日志或崩溃报告以查看其内容。

screenshots-delete-confirm-title = 删除此屏幕截图？

screenshots-delete-confirm = 永久删除截图文件夹中的 { $name }。

screenshots-deleted = 屏幕截图已删除。

edit-screenshots-title = 屏幕截图

edit-screenshots-desc = 每个PNG在矿工/屏幕截图中，先更新一次。

edit-screenshots-loading = 加载屏幕截图…

edit-screenshots-empty = 还没有截图 — — 在游戏中按 F2 来抓取一个。

edit-open-screenshots = 打开屏幕截图

edit-open-screenshots-title = 打开截图文件夹

edit-logs-title = 日志

edit-logs-desc = 记录文件到最新的Minecraft/logs，先在控制台抽屉里显示在线游戏输出。

edit-logs-loading = 加载日志…

edit-logs-empty = 尚无日志文件 — 日志在第一次启动后出现。

edit-open-log-title = 打开此日志文件

edit-open-console = 打开控制台

edit-open-logs = 打开日志文件夹

edit-open-logs-title = 打开日志文件夹

edit-open-crash-reports = 崩溃报告

edit-open-crash-reports-title = 打开崩溃报告文件夹

edit-settings-title = 实例设置

edit-settings-desc = 此实例的磁盘布局。

edit-name = 实例名称

edit-name-desc = 横跨网格和上下文面板的显示名称；文件夹ID保持不变。

edit-game-folder = 游戏文件夹：{ $path }

edit-mods-folder = Mods 文件夹：{ $path }

edit-icon-title = 实例图标

edit-icon-desc = 选择一个捆绑的启动器图标，Twemoji或自定义图像。

edit-change-icon = 更改图标…

edit-export-title = 导出

edit-export-desc = .zip 保存每个文件。A。 wpack 是一个7z 包的模组、配置、资源和Shader 包 — — 日志、崩溃报告和本地文件被跳过。

edit-export-zip = 导出 .zip

edit-export-twpack = Export .twpack

edit-cleanroom-title = 警告 (高级用户)

edit-cleanroom-body = CleanroomMC 在现代Java (21+)上运行1.1.2。 不要使用它，除非你理解它如何工作 — — 它容易崩溃，只有有限的 Forge Mods 支持它。

edit-future = 重命名、加载器切换和每个实例的 java 会在稍后的里程碑中覆盖土地；使用上下文面板来处理群组和副本。

edit-assist-missing =
    { $mods } { $count ->
        [one] 是
       *[other] 是
    } 尚未安装 — 建议安装以满足您的无障碍配置文件要求。必需的依赖项（例如 Fabric API）会自动安装。

edit-assist-install = 安装推荐的无障碍模式

edit-assist-installing = 正在安装…

edit-assist-installed = 可访问模组已安装。

## New instance wizard

wizard-type-releases = 发布

wizard-type-snapshots = 快照

wizard-type-betas = Betas

wizard-type-alphas = Alphas

wizard-type-experiments = 实验

wizard-loader-none = 无

wizard-choose-icon = 选择实例图标

wizard-change = 更改

wizard-icon = 图标

wizard-instance-name-version = 实例名称 ({ $version })

wizard-instance-name = 实例名称

wizard-group = 组别

wizard-no-group = 没有组

wizard-loading-versions = 正在加载版本列表…

wizard-retry = 重试

wizard-type-release = 发布

wizard-type-snapshot = Snapshot

wizard-type-beta = 测试版

wizard-type-alpha = 阿尔法

wizard-type-experiment = 测试

wizard-version = 版本

wizard-released = 已发布

wizard-type = 类型

wizard-latest = 最新的

wizard-no-versions = 没有匹配此过滤器的版本。

wizard-search = 搜索版本…

wizard-shown = 显示 { $count }

wizard-types = 类型

wizard-mod-loader = Mod loader

wizard-unsupported = 此模组加载器尚未被支持。

wizard-no-loader = 没有选择模组加载器。

wizard-horizon-note = 本机Rust 引擎：使用验证的资产商店启动没有Java 的原版世界。 在首次启动前在“设置 > 地平线引擎”中设置地平线路径。

wizard-cleanroom-title = 警告 (高级用户)

wizard-cleanroom-body = CleanroomMC 在现代Java (21+)上运行1.1.2。 不要使用它，除非你理解它如何工作 — — 它容易崩溃，只有有限的 Forge Mods 支持它。

wizard-cleanroom-version = Cleanroom只运行 Minecraft 1.12.2 — — 选择该版本以继续。

wizard-legacy-warning = Legacy Fabric 适用于《我的世界》{ $version } 及更早版本；较新版本应使用常规版 Fabric。

wizard-legacy-recommended = 《我的世界》{ $version } 早于现代 Fabric 出现——因此推荐使用 Legacy Fabric 作为其加载器。

wizard-blind-notice = 盲模式通知：原版Minecraft内置的 Narrator 缺少3D 世界导航和屏蔽检查。我们强烈建议选择 Fabric 或 Quilt 与 Minecraft 访问权限。

wizard-a11y-mods = 辅助模组

wizard-a11y-installed = 在实例创建后立即安装。

wizard-a11y-qfapi = 通过 QFAPI 解决依赖关系。

wizard-loader-version = 加载器版本

wizard-loading-builds = 正在加载版本…

wizard-build-placeholder = 版本(空=最新状态)

wizard-build-unavailable = 构建列表不可用 — 请输入版本。

wizard-latest-stable = 最新的稳定状态

wizard-unstable = (不稳定)

wizard-help = 帮助

wizard-help-title = 打开项目 README

wizard-selected = 精选《我的世界》 { $version }

wizard-pick = 选择一个版本以继续

wizard-create-title = 创建实例

wizard-creating = 正在创建…

wizard-warning-icon = 实例已创建，但无法应用图标：{ $error }

wizard-warning-group = 实例已创建，但无法设置组：{ $error }

wizard-warning-group-append = 无法设置该组：{ $error }

wizard-warning-mod = 实例已创建，但无法安装 { $mod }：{ $error }

wizard-warning-mod-append = { $mod } 无法安装：{ $error }

wizard-platforms-aria = 实例来源

wizard-custom = 自定义

wizard-import = 导入

wizard-import-title = 导入实例存档

wizard-import-filter = 实例档案

wizard-import-note = 查看 Prism/MultiMC 或 CurseForge .zip, 或 .mrpack / .twpack, 然后选择实例名称和组。

wizard-import-url = 存档路径或 URL

wizard-import-inspect = 检查

wizard-import-inspecting = 正在检查…

wizard-import-browse = 浏览…

wizard-import-source-required = 请先选择存档或粘贴URL。

wizard-import-preview-hint = 检查归档以预览其格式，Minecraft版本和模组加载器。

wizard-import-format-prism = 棱镜/多星云

wizard-import-format-curseforge = 曲线Forge

wizard-import-format-modrinth = 多明斯

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilla

wizard-import-loader-fabric = 法布文

wizard-import-loader-quilt = 基尔特

wizard-import-loader-forge = Forge

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = 古代法布文

wizard-import-loader-cleanroom = 清理室

wizard-import-loader-horizon = 地平线

wizard-import-entries = { $count } 文件

wizard-import-overrides = { $count } 覆盖

wizard-import-missing-title = 需要手动下载的模组

wizard-import-missing-hint = 没有配置 CurseForge API 密钥，或作者阻止第三方下载。 在您的浏览器中打开每个项目，并将jar放置在实例的模组文件夹中。

wizard-import-open-mod = 打开项目 { $id }

wizard-import-required = 必填

wizard-import-success = 已导入“{ $name }”。

wizard-import-missing-status = { $count } 这些模组仍需手动下载。

wizard-import-finish = 完成

wizard-import-install = 导入实例

wizard-import-installing = 导入…

wizard-coming-soon = 即将开始

wizard-soon = 很快的

wizard-refresh = 刷新

wizard-refresh-versions-title = 重新加载Minecraft版本列表

wizard-refresh-loaders-title = 重新加载模组加载器版本

wizard-loader-none-label = 无

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = 地平线(Rust)

wizard-unsupported-short = 不支持

assist-minecraft-access-hint = 核心：屏幕阅读器和3D 空间导航

assist-sound-physics-hint = 可选：空间声学和定向回声

assist-echosight-hint = 定向声音雷达和优先级字幕

assist-subtitles-hint = 世界范围内定向字幕标记

assist-visible-sound-hint = 世界区块/实体声音高亮

assist-soundsight-hint = 视觉威胁环和强化字幕

## Modrinth browser

modrinth-title = 浏览并下载模组

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }

modrinth-categories = 类别管理

modrinth-sort = 排序

modrinth-sort-relevance = 关联性

modrinth-sort-downloads = 下载次数最多的

modrinth-sort-updated = 最近更新

modrinth-sort-newest = 最新的

modrinth-search = 搜索 Modrint模组…

browser-search-modrinth-mod = 搜索 Modrint模组…

browser-search-modrinth-resourcepack = 搜索 Modrinth 资源包…

browser-search-modrinth-shader = 搜索 ModrintShaders…

browser-search-curseforge-mod = 搜索曲线Forge模组…

browser-search-curseforge-resourcepack = 搜索曲线Forge 资源包…

browser-search-curseforge-shader = 搜索 CurseForge Shaders…

modrinth-searching = 搜索 Modrinth…

modrinth-type-to-search = 输入搜索。

modrinth-no-results = MC 的模组 { $version }{ $loader } 均不匹配 “{ $query }”。

modrinth-installed = 已安装

modrinth-queued = 队列中

modrinth-by = 作者：{ $author } · 下载量：{ $downloads }

modrinth-by-author = 作者：{ $author }

modrinth-download-count = { $downloads } 次下载

modrinth-unknown-author = 未知

modrinth-select = 选择要检查的模组。

modrinth-version = 版本

modrinth-loading-versions = 正在加载版本…

modrinth-latest = 最新 ({ $version })

modrinth-latest-compatible = 最新兼容

modrinth-no-mods = 未选择模组

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } 已选中

modrinth-clear = 清空

modrinth-review = 审查并确认…

modrinth-review-title = 每个队列中的模组及其所需的依赖项以确认

modrinth-filters = 筛选器

modrinth-selected-version = 选择的版本

modrinth-select-for-download = 选择下载

modrinth-remove-from-queue = 从队列删除

curseforge-key-required = CurseForge搜索需要您的个人API密钥。

curseforge-key-hint = 在“设置 -> API 密钥”中添加它，或者手动安装模组：在您的浏览器中下载.jar，然后在模组选项卡中使用“添加”。

curseforge-install = 安装

curseforge-installed = 已安装 { $name }。

curseforge-imported = 将 { $name } 导入到 mods 文件夹中。

curseforge-blocked = 已阻止下载

curseforge-fallback-title = 需要手动下载

curseforge-fallback-desc = { $name } 被禁止直接分发，因此启动器无法下载该文件。请在浏览器中打开该链接进行下载，然后导入下载的 .jar 文件。

curseforge-open-browser = 在浏览器中打开

curseforge-import-jar = 导入下载的 .jar…

modrinth-category-optimization = 优化

modrinth-category-utility = 工具

modrinth-category-library = 书库

modrinth-category-worldgen = 世界生成

modrinth-category-accessibility = 无障碍环境

modrinth-category-technology = 技术

modrinth-category-adventure = 冒险模式

modrinth-category-decoration = 装饰

modrinth-category-mobs = 莫布斯

modrinth-category-equipment = 设备

modrinth-category-food = Food

modrinth-category-storage = 存储

modrinth-category-transportation = 运输

modrinth-category-game-mechanics = 游戏技工

## Mod download review

review-title = 确认下载

review-desc = 您将要下载下列模组 — — 只会下载带有检查的行。

review-resolving = 正在解析模组及其依赖关系…

review-mod = Mod

review-version = 版本

review-file = 文件

review-source = 来源

review-size = 大小

review-required-by = 由 { $mods } 要求

review-already-installed = 已安装

review-selection = 您的选择

review-advisory = 已跳过：{ $note }

review-empty = 队列是空的。

review-downloading =
    Downloading { $count } { $count ->
        [one] file
       *[other] files
    }…

review-will-download = 将下载 { $selected } 行中的 { $total } 行

review-back = 后退

review-confirm = 确认并下载

review-confirm-button = 正在下载…

review-confirm-title = 下载每个选中的文件 (SHA-1 验证) 到此实例的 mods 文件夹

review-downloaded =
    Downloaded { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = 下载失败：{ $error }

## Pack install modals

install-title = Install Modpack

install-reading = 阅读资料包…

install-instance-name = 实例名称

install-busy = 正在安装…

install-confirm = Install Modpack

install-title-attr = 将包的下载阶段和覆盖到一个新实例

install-files = { $count } 文件

install-downloaded-title = 已下载 { $downloads }，已提取 { $overrides } 的覆盖文件

install-vanilla = Vanilla

install-latest-stable = (最新统计)

twpack-title = Import .twpack

twpack-reading = 阅读资料包…

twpack-desc = 包船模式、配置、资源包和Shader包 — 从来没有日志、崩溃报告或本地。每个存档路径在提取前都经过验证。

twpack-import-busy = 导入…

twpack-import = Import .twpack

twpack-import-title = 验证每个存档路径，然后提取到一个新实例

twpack-entries = { $count } 条目

## Icon picker

icons-title = 实例图标

icons-close = 关闭

icons-close-aria = 关闭图标选择器

icons-sources-aria = 图标来源

icons-tab-prism = 棱镜/Freesm

icons-tab-legacy = 经典(Freesm 32x32)

icons-tab-twemoji = Twemoji

icons-tab-custom = 自定义图片…

icons-choose-aria = 选择实例图标

icons-custom-desc = 从磁盘中选择一个 PNG、JPG、SVG、WEBP 或 ICO 。该文件已复制到实例目录，因此实例保持自联。

icons-copying = 正在复制…

icons-choose-file = 选择文件…

## Accent picker

accent-builtin = 内置的

accent-preset-title = { $name } 重音

accent-preset-aria = { $name } 强调色

accent-custom = 自定义加音颜色

accent-hex = 重量十六进制值

accent-invalid = 十六进制无效

accent-live = 实时预览

## 3D skin viewer

skin-3d-unavailable = 3D 预览不可用

skin-outer-toggle = 切换帽子/外观图层

skin-outer = 外层：{ $state }

## Servers

servers-title = 服务器 & P2P

servers-new = 新建服务器

servers-scanning = 正在扫描服务器…

servers-empty-title = 尚无本地服务器

servers-empty-body = 使用向导——Vanilla、Paper、Purpur、Fabric或Rust-norigin PumpkinMC创建一个向导。

server-state-running = 正在运行

server-state-starting = 正在启动

server-state-stopping = 正在停止

server-state-stopped = 已停止

server-connect = Minekube 连接

server-tunnel-active = 隧道已激活

server-waiting-endpoint = 等待终点…

server-offline = 离线的

server-copy-share = 复制共享链接

server-start-tunnel = 开始激活隧道...

server-reinstall-connect = (重新)安装连接插件

server-offline-notice = 离线服务器通知：使用在线模式=false，任何人都可以使用任何用户名或管理员UUID进行连接。

server-install-authme = 安装 AuthMeReloaded (推荐给离线服务器)

server-graceful-stop = 平滑停止

server-start = 开始

server-restart = 重新启动

server-open-folder = 打开文件夹

server-edit-properties = 编辑属性

server-delete = 删除

server-no-output = 尚无输出 — 启动服务器。

server-console-running = 控制台命令…

server-console-stopped = 先启动服务器

server-props-aria = 编辑服务器属性

server-props-title = server.properties — { $id }

server-props-saved = 保存的属性 — — 重新启动服务器以应用。

server-action-failed = 服务器操作失败

server-save-failed = 保存失败

server-authme-installed = 已安装到插件中

server-connect-installed = Minekube Connect 插件安装到插件中。

server-share-copied = 共享地址已复制 — 发送给您的朋友！

server-share-copy-failed = 复制失败 — 手动选择地址。

server-delete-title = 删除服务器？

server-delete-message = 这将删除服务器目录和其中的每个文件。

server-created = 服务器 { $name } 已创建。

server-orphaned-badge = 无主(正在)

server-kill-orphaned = 杀死孤儿进程

server-connect-status-disabled = 已禁用

server-connect-instructions = 当服务器运行时，好友通过共享地址通过互联网加入 — — 无端端口转发。地址看起来像你的名字。connect.minekube.net。

server-connect-enable = 启用连接

server-connect-disable = 禁用连接

server-connect-install = 安装插件

server-connect-remove = 删除连接

server-connect-enabled-toast = Minekube Connect 已启用 — — 插件在下次服务器启动时安装。

server-connect-disabled-toast = Minekube Connect 已禁用。

server-connect-removed = Minekube Connect 插件已删除。
# server control panel

servers-manage = 管理

server-tab-console = 控制台

server-tab-files = 文件

server-tab-properties = 属性

server-tab-startup = Startup

server-tab-backups = 备份

server-tab-network = 网络

server-metric-cpu = CPU

server-metric-memory = 内存

server-metric-disk = 磁盘

server-metric-uptime = 运行时间

server-metric-state = 状态

server-metric-disk-hint = 服务器文件夹的总大小。

server-address-label = 服务器地址

server-address-copied = 服务器地址已复制。

server-copy-address = 复制服务器地址

server-props-native-hint = 本地服务器将他们的端口保留在 Pumpkin.toml - 这里只应用服务器端口。

server-startup-preview = 启动命令

server-startup-memory-min = 最小内存 (Mib)

server-startup-memory-max = 最大内存 (MiB)

server-startup-port = 端口

server-startup-jvm-flags = 自定义 JVM 标志

server-startup-jvm-hint = 空格分隔；插入在内存标志之前。

server-startup-java = Java 运行时间

server-startup-java-hint = 空白选择服务器版本的最佳自动检测运行时间。

server-startup-eula = 自动接受 EULA

server-startup-eula-hint = 启动时注销eula=true；关闭保留等待接受，直到您编辑eula.txt。

server-startup-running-block = 在编辑启动前停止服务器。

server-startup-saved = 启动已保存 - 在下次启动时应用。

server-files-name = 名称

server-files-size = 大小

server-files-modified = 已修改

server-files-new-folder = 新建文件夹

server-files-folder-name = 文件夹名称

server-files-folder-created = 文件夹已创建。

server-files-upload = 上传文件

server-files-uploaded = { $count } 个文件已上传。

server-files-archive = 存档已选择

server-files-archived = 已存档至 { $name }

server-files-delete-selected = 删除选中的

server-files-delete-confirm = 删除 { $count } 选中的条目？

server-files-deleted = { $count } 已删除项。

server-files-not-editable = 只有文本配置可以在这里编辑 — — 为其他文件使用打开文件夹。

server-files-empty = 此文件夹为空。

server-files-editor-title = 文本编辑器

server-files-unsaved = 未保存的更改

server-files-discard = 放弃...

server-files-saved = 文件已保存。

server-backups-desc = 备份zip世界和身份配置到服务器的备份文件夹。

server-backups-create = 创建备份

server-backups-created = 已创建

server-backups-created-toast = 已创建备份。

server-backups-empty = 尚无备份。

server-backups-restore = 还原备份？

server-backups-restore-confirm = 是否将 { $name } 恢复到当前服务器文件中？

server-backups-restored = 备份已恢复 — 重新启动服务器以应用。

server-backups-delete-confirm = 删除 { $name }？

server-network-connect-desc = Minekube Connect 给此服务器一个公共共享地址。请在创建向导中启用它。

## New server wizard

newserver-title = 新建服务器

newserver-aria = 新建服务器

newserver-step1 = 选择服务器软件。

newserver-checking = 正在检查可用版本…

newserver-cpu = 主机 CPU 目标：{ $target } — 原生构建将与之匹配（{ $label }）。

newserver-step2 = 请选择 { $software } 的版本。

newserver-fetching = 正在获取版本…

newserver-step3 = 名称、端口和内存。

newserver-name = 服务器名称

newserver-name-placeholder = 我的服务器

newserver-port = 端口

newserver-memory = 内存：{ $min }-{ $max } MiB

newserver-max-below-min = 最大内存在最小值 — — 旗帜被跳过。

newserver-step4 = 谁可以到达服务器？

newserver-local = 仅本地的

newserver-local-desc = 局域网和本地主机 — — 没有隧道。

newserver-connect = 启用 Minekube Connect Tunnel

newserver-connect-desc = 好友通过互联网加入无端口转发(connect.minekube.com)。

newserver-offline = 离线模式 (在线模式=false)

newserver-offline-desc = 允许打乱/第三方客户端。TwilightMC 建议为这些服务器重新载入Authree MeRead。

newserver-offline-warning = 离线服务器通知：通过在线模式=false，任何人都可以使用任何用户名或管理员用户名或地址UUID连接。之后您可以单击从服务器卡上安装AuthMeReloaded。

newserver-create = 创建服务器

newserver-creating = 正在创建…

newserver-next-networking = 下一步：网络

newserver-next = 下一个

newserver-back = 后退

software-paper-note = 高性能的 Bukkit 服务器

software-purpur-note = 纸张叉，最大配置

software-vanilla-note = 官方Mojang服务器

software-fabric-note = 轻量模组加载器

software-pumpkin-note = 多线程本地服务器

software-velocity-note = 现代代理 (无世界)

software-forge-note = Mod loader — 自动安装程序

software-neoforge-note = Mod loader, 自动安装程序

software-steel-note = 本机服务器，自动下载

## BareBones gate

barebones-title = 必须填写BareBones模板

barebones-aria = 必须填写BareBones模板

barebones-message = CleanroomMC 需要 BareBones 模板 (Cleroom) 模组 (Fugue, MixinBooter, Configure, Anytime, Scalar Legacy) 安全启动1.1.2。

barebones-install = 从Modrint安装核心模组 — — 不需要密钥

barebones-install-note = 变量, MixinBooter, 配置, 任何时间为 1.12.2 (忘记)

barebones-import = 导入已下载.zip…

barebones-import-note = CurseForge pack zip (manifest.json + overrides/)

barebones-open = 在曲线Forge上打开BareBone模板

barebones-open-note = 下载Zip，然后在上方导入

barebones-scalar = Scalar Legacy is only CurseForge: the 1-click install call cover other three and the gate passes without it.

barebones-close = 关闭

barebones-launch = 发射1.12.2

barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy is only CurseForge-and shipped — — 门没有它是满意的。如果你也想要，导入完整的BareBones zip。

barebones-imported =
    已导入 { $name } { $version }: { $count } { $count ->
        [one] 覆盖文件
       *[other] 覆盖文件
    }。

barebones-skipped =
    { $count } { $count ->
        [one] listed mod file was
       *[other] listed mod files were
    } not downloaded — add a CurseForge API key in Settings > API Keys to fetch them automatically.

barebones-import-filter = 曲线Forge mod包

barebones-import-title = 导入曲线Forge modpack zip

## Install prompts

install-modpack-title = Install Modpack

install-modpack-drop = 拖放.mrpack 或 .twpack 到这里

install-modpack-or-paste = 或粘贴下面的路径 / URL

install-modpack-placeholder = C:\downloads\pack.mrpack|https://modrinth.com/…

install-modpack-installing = 正在安装…

install-modpack-install = 安装 .mrpack

delete-title = 删除实例

delete-body = 删除 { $name } 及其所有游戏文件吗？

delete-move-trash = 移动到回收站

delete-move-trash-title = 将文件夹移动到实例根旁边的 .twilight-回收站

delete-permanently = 永久删除

delete-permanently-title = 永久删除此实例目录

prompt-rename-title = 重命名实例

prompt-rename-message = 为 { $name } 选择一个新的显示名称。

prompt-rename-placeholder = 实例名称

prompt-rename-confirm = 重命名：

dialog-export-instance = 导出实例

dialog-export-twpack = 导出实例为 .twpack

dialog-export-zip = 导出实例为 .zip

filter-zip-archive = Zip 存档

filter-twilight-pack = 双手包

filter-images = 图像

filter-mods = 模组

edit-add-mods-title = 添加模组

dev-warning-banner = 不支持的 / 开发者模式：未签名的开发者、HORIZON_LAUNCHER_DevelopER_OFFLINE=1，和--开发者-单人玩家不支持，可能会破坏世界或破坏储蓄。

dev-copy-command-unredacted = 复制未编辑的启动命令 (包含令牌)

dev-copied-command-unredacted = 未编辑的启动命令已复制 — — 保持隐私。

dev-unredacted-warning = 此命令包含实时会话令牌。复制它只用于本地调试，永远不会共享它。

dev-provenance = 出处：

settings-dev-horizon = 地平线开发者标志

settings-dev-horizon-desc = 这些标志仅影响地平线(Native Rust)启动，仅在开发者模式启用时注入。

settings-dev-horizon-offline = 设置 HORIZON_LAUNCHER_DEVER_OFFLINE=1 (构建从源/未签名)

settings-dev-horizon-single-player = 通过--开发者-单播放器

settings-dev-horizon-allow-unsigned = 允许无符号或本地从源地水平线进化

settings-dev-rss = 启动器进程 RSS

settings-dev-cas-blobs = CAS blobs

settings-dev-cas-size = CAS size

settings-dev-last-launch = 上次启动阶段

settings-dev-phase-preflight = 预览

settings-dev-phase-assets = 资产

settings-dev-phase-natives = 原生项目

settings-dev-phase-spawn = 生成

settings-dev-phase-total = 总计

settings-dev-ms = { $value } ms简体中文（大陆）

settings-dev-no-launch = 尚未测量发射。

settings-dev-history = 开发者启动历史

settings-dev-history-desc = 在开发者模式下进行的发射的架起源日志。

settings-dev-history-clear = 清除历史记录

settings-dev-history-clear-confirm = 清除所有记录的开发者启动？

settings-dev-history-cleared = 开发者启动历史已清除。

settings-dev-history-empty = 没有记录的开发者启动记录。

settings-dev-history-flags = 标记

settings-dev-config-redacted = 敏感密钥和令牌是自动编辑的。

dev-mode-tap-hint = 多次轻点 { $remaining } 以启用开发者模式。

dev-mode-disabled = 开发者模式已禁用。

dev-mode-active = 开发者模式

dev-mode-badge = 开发者

settings-dev-master = 启用应用程序开发者模式

settings-dev-master-desc = 主开关用于诊断、调试标志和地平线开发者出处。关闭后立即隐藏每个开发者工具。

about-brand-title = TwilightMC { $channel } v{ $version }

about-workspace = 工作区 v{ $version }

about-host = 主机 { $os } / { $arch }

about-updates-title = 更新

about-updates-desc = 更新始终是您的选择：TwilightMC 从不在后台调查服务器，也不在您的点击情况下安装任何东西。

about-updates-deferred = 一个手册，通道意识"检查更新"按钮在 Beta 前路径图上。然后使用发布页面来检查标签和校验和。

about-update-channel = 更新频道

about-update-check = 检查更新

about-update-checking = Checking GitHub Releases…

about-update-current = 当前版本：{ $version }

about-update-latest = { $channel } 的最新动态：{ $tag }

about-update-newer = 有更新版本可用。

about-update-current-ok = 您在这个频道上是最新的。

about-update-open = 打开发布页面

about-update-notes = 发布笔记

about-update-error = 更新检查失败：{ $error }

about-update-checksums = 在运行任何已下载版本之前验证checksums.sha256。

about-channels-title = 频道概述

about-channel-stable = 稳定的

about-channel-stable-desc = 完全支持的发布；错误修复仅在最新的稳定的小范围内进行。

about-channel-star = 星星(测试版)

about-channel-star-desc = 来自beta分支的精彩完全冻结；只有错误修复和给那里的土地打磨。

about-channel-bolide = Bolide (Alpha)

about-channel-bolide-desc = 快速移动预览构建；格式和标志可能会在不同版本之间改变。

about-channel-snapshot = Snapshot

about-channel-snapshot-desc = 从主建滚动，每个推力都被替换；永远不会修整。

about-ecosystem-title = 生态系统与支助

about-link-issues = 报告错误

about-link-crowdin = Crowdin 翻译

about-link-cas = crates.io上的 twilight-cas

about-link-discord = Discord 社区

about-support-title = 自愿支助

about-support-desc = 双ightMC 是免费的，无广告和无遥测：化妆品从未出售。Ko-Fi捐款是自愿的，并用于未来代码签署费用。

about-security-title = 安全与许可证

about-security-desc = Binaries未签名。请验证checksums.sha256的下载内容，并在运行前从公共GitHub 操作流程中复制它们。

about-license-desc = 多级许可：实用箱（包括双手箱）为Apache-2.0；发射器和应用箱为AGPL-3.0或更晚。

about-credits-desc = 点数：棱镜发射器、FreesmLauncher、Modrinth、Horizon、Catppuccin和Twitter Temoji(CC-BY 4.0)；感谢chery_on_top 和 mimoji盲/聋可访问灵感。

about-credits-discord = 萨巴坦克Discord

## Java auto-download

settings-java-autodownload-title = 自动下载 Java

settings-java-autodownload-desc = 从官方供应商下载已验证的 JDK/JRE 到已配置的 Java Runtimes 文件夹。在提取之前将验证已发布的校验和。

java-download-major = Java 版本

java-download-action = 下载并安装

java-download-working = 下载 Java { $major }。

java-download-done = 已安装的 Java { $major }：{ $path }

java-download-error = 下载失败：{ $error }

## Launcher Home

settings-crash-title = 匿名崩溃报告

settings-crash-desc = 默认关闭。没有在后台收集或发送任何信息。 崩溃会打开编辑报告的预览，您决定是复制、打开问题还是发送。

settings-crash-enabled = 启用崩溃报告预览

settings-crash-prompt = 发送崩溃报告前询问

settings-crash-endpoint = 报告终点

settings-crash-endpoint-hint = 可选的 HTTPS 端点用于发送按钮。

settings-crash-saved = 崩溃报告设置已保存。

crash-title = 崩溃报告(匿名)

crash-warning = 查看下面的每一行。除非您点击发送，否则没有发送任何信息。

crash-no-endpoint = 未配置端点 — — 复制报告或打开一个问题。

crash-disable = 不再询问

crash-copy = 复制报表

crash-copied = 已复制到剪贴板。

crash-issues = 打开问题跟踪器

crash-send = 发送报告

## Developer debug protocol

crash-sending = 发送…

crash-sent = 报告已发送。

crash-error = 发送失败：{ $error }

crash-close = 关闭

header-back-home = 返回首页

nav-back-home-title = 返回首页

client-oneclient-attribution = 由Polyfrost • 通过Modrint获取的社区mod包

client-oneclient-attribution-polyfrost = 从多冰冻CDN获取的社区模式包

client-oneclient-mc-version = Minecraft版本

client-oneclient-fetching = 获取 OneClient 版本…

client-oneclient-fetching-detail = 从Modrint读取已签署的目录

client-oneclient-refresh = 刷新一个客户端目录

client-oneclient-empty = 现在没有可用的 OneClient 版本。

client-oneclient-install = 安装并启动

client-oneclient-installing = 正在安装…

client-oneclient-update = 更新并启动

client-oneclient-installed = 已安装 { $name }

client-twilightmc-client-title = TwilightM客户端模块包

client-twilightmc-client-desc = 官方的 vanilla + 优化和 HUD 套装

client-twilightmc-client-coming-soon = 即将到来的

## Accounts

settings-wallpaper = 壁纸

settings-wallpaper-desc = 在启动器后面显示背景：选择捆绑的场景或使用您自己的图像。

settings-wallpaper-none = 无壁纸

settings-wallpaper-custom = 自定义图像

settings-wallpaper-choose-image = 选择图像

settings-wallpaper-remove = 移除壁纸

settings-wallpaper-dim = 叠加强度

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = 杜斯克

settings-wallpaper-preset-ocean = 1. Ocean

settings-wallpaper-preset-forest = 森林

settings-emoji-pack = 表情包

settings-emoji-pack-desc = 整个启动器中用于表情的艺术作品。缺少的玻璃回到Twemoji。

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter 美工 · 默认值

emoji-pack-noto = Noto Color Emoji

emoji-pack-hint-noto = 谷歌艺术品 · 平坦颜色

emoji-pack-fluent-3d = 流体3D

emoji-pack-hint-fluent-3d = 微软美工 · 光滑3D

emoji-pack-fluent-color = 流体颜色

emoji-pack-hint-fluent-color = 微软美工 · 平坦颜色

emoji-pack-fluent-flat = 液化扁平板

emoji-pack-hint-fluent-flat = Microsoft artword · 最小平坦模式

emoji-pack-fluent-high-contrast = 流利高对比度

emoji-pack-hint-fluent-high-contrast = Microsoft artword · 粗体对比度

cas-stats-reflinks = 相关链接：{ $count }

cas-stats-hardlinks = 硬链接：{ $count }

cas-stats-junctions = 连接点：{ $count }

cas-stats-symlinks = 符号链接：{ $count }

cas-stats-copies = 副本：{ $count }

server-tab-overview = 概览

server-tab-analytics = 分析

server-tab-filesystem = 文件系统

server-tab-snapshots = 快照

server-tab-schedules = 日程表

server-tab-resources = 资源

server-tab-settings = 设置

server-tab-activity = 活动

server-overview-loader = 加载器

server-overview-software = 软件

server-overview-version = 版本

server-overview-java = Java 运行时间

server-overview-java-auto = 自动检测

server-overview-port = 端口

server-overview-disk-of = 来自 { $total }

server-overview-recent = 最新活动

server-overview-no-activity = 尚未记录任何活动。

server-analytics-desc = 当服务器运行时实时采样；此会话的历史记录被保存。

server-analytics-cpu = CPU

server-analytics-memory = 内存 (MiB)

server-analytics-disk = 磁盘

server-analytics-uptime = 运行时间

server-analytics-samples = { $count } 示例

server-analytics-avg = 八克

server-analytics-peak = 峰值

server-analytics-session = 目 录

server-analytics-empty-title = 尚无示例

server-analytics-empty = 启动服务器以收集实时CPU、内存、磁盘和时序样本。

server-snapshots-desc = 轻量的 `snapshots/` 即时点(版本，大小，时间戳，注释，差异)，不同于`backups/`。

server-snapshots-create = 创建快照

server-snapshots-created-toast = 快照已创建。

server-snapshots-empty = 暂无快照。

server-snapshots-restore = Restore snapshot?

server-snapshots-restore-confirm = 是否要将 { $name } 恢复到当前服务器文件上？

server-snapshots-restored = 快照已恢复 — 重新启动服务器以应用。

server-snapshots-delete-confirm = 删除 { $name }？

server-schedules-desc = 服务器运行时运行的重复任务。

server-schedules-add = 添加计划

server-schedules-empty = 暂无计划表。

server-schedules-action = 行 动

server-schedules-command = 发送控制台命令

server-schedules-snapshot = 创建快照

server-schedules-restart = 重新启动服务器

server-schedules-command-label = 控制台命令

server-schedules-interval = 每 (秒)

server-schedules-interval-hint = 最少10秒。

server-schedules-enabled = 已启用

server-schedules-run-now = 立即运行

server-schedules-executed = 计划已执行。

server-schedules-created = 计划已添加。

server-schedules-deleted = 计划已删除。

server-schedules-needs-command = 输入要发送的控制台命令。

server-schedules-never = 从不使用

server-schedules-on = 开启

server-schedules-off = 关闭

server-schedules-toggle = 切换此时间表

server-schedules-delete-confirm = 删除 { $action } 计划？

server-schedules-col-action = 行 动

server-schedules-col-interval = 间隔

server-schedules-col-last = 上次运行

server-schedules-col-state = 状态

server-schedules-interval-value = { $secs }s

server-schedules-running-only = 仅在服务器运行时计划火灾。

server-resources-desc = 视觉服务器配置和已安装的插件/模组。

server-resources-config = 服务器配置

server-resources-port = 端口

server-resources-max-players = 最大玩家数

server-resources-motd = MOTD

server-resources-difficulty = 困难

server-resources-gamemode = 游戏模式

server-resources-online-mode = 在线模式

server-resources-online-hint = 在线模式拒绝未经认证的客户端。关闭它需要AuthMerreaded。

server-resources-saved = 配置已保存 - 重启服务器以应用。

server-resources-content = 插件和模组

server-resources-content-empty = 尚未安装 .jar 文件。

server-resources-content-hint = 切换一个jar以启用或禁用它；导入真实jar以添加内容。

server-resources-import = 导入 .jar

server-resources-imported = 已导入 { $count } 个 JAR 文件。

server-resources-enabled = 已启用

server-resources-disabled = 已禁用

server-resources-folder = 文件夹

server-settings-identity = 服务器身份

server-settings-name = 服务器名称

server-settings-name-hint = 重命名移动服务器文件夹 — — 请先停止服务器。

server-settings-rename = 重命名：

server-settings-renamed = 服务器已重命名。

server-settings-maintenance = 维护费

server-settings-auto-eula = 自动接受 EULA

server-settings-auto-eula-hint = 每次开始都写入eula=true。

server-settings-orphan-none = 没有孤儿过程。

server-settings-orphan-clean = 清理孤立无援的

server-settings-danger = 危险区域

server-settings-delete-hint = 删除服务器目录和其中的每个文件。

server-activity-desc = 此服务器启动器动作的持续审计日志 (最后200个条目)。

server-activity-empty = 尚未记录任何活动。

server-activity-col-time = 时间

server-activity-col-event = 事件

server-activity-col-detail = 细节

server-activity-refresh = 刷新

server-activity-started = 服务器已启动

server-activity-stopped = 服务器停止

server-activity-killed = 服务器已终止

server-activity-orphan_cleaned = 已清理孤立的

server-activity-command = 命令已发送

server-activity-snapshot_created = 快照已创建

server-activity-snapshot_restored = 快照已恢复

server-activity-file_modified = 文件已修改

server-activity-file_uploaded = 文件已上传

server-activity-schedule_executed = 计划已执行

server-activity-schedule_failed = 计划失败

server-activity-renamed = 服务器已重命名

server-activity-eula = EULA 设置已更改

about-link-tangled = Tangled 镜像 (只读)

about-credits-emoji = Emoji艺术：Google Noto Emoji（Apache-2.0），微软流体表情(MIT)和Twitter Temoji(CC-BY 4.0)。

settings-java-autodownload-open = 自动下载JavaScript...

java-download-vendor = 供应商

java-download-image-type = 包类型

nav-home = 首页

page-home-title = 首页

page-home-subtitle = 您的故事书库

home-eyebrow = TwilightMC 启动器

home-welcome = 欢迎回来，{ $name }

home-welcome-guest = 欢迎使用 TwilightMC

home-resume-hint = 您的上次会话：{ $name }

home-resume-empty = 选择一个实例开始播放

home-resume-title = 启动最近播放的实例

home-resume = 恢复上次播放

home-recent = 返回后退

home-open-library = 打开库

home-play = 播放

home-open = 打开

home-open-title = 打开实例文件夹

home-never-played = 从未播放

home-playtime-minutes = { $count } 播放时长

home-playtime-hours = { $count } h 播放

home-no-recent = 还没有最近播放过的实例。从知识库中添加一个实例以开始游戏。

home-discover = 在 Modrint上发现

home-discover-desc = 热门社区项目，按需求获取。没有广告，没有赞助者。

home-filter-mods = 模组

home-filter-modpacks = Modpacks

home-discover-loading = 加载项目…

home-discover-offline = 离线-无法到达Modrint。

home-discover-empty = 现在没有任何热门话题。

home-retry = 重试

home-install = 安装

home-installed = 已安装 { $name }

home-need-instance = 首先创建一个实例，然后从Home安装模组。

home-view-project = 查看

home-system = 系统快照

home-servers-card = 服务器 & P2P

home-servers-card-desc = 管理您的服务器和对等连接

home-cas-card = CAS 空间已保存

home-cas-card-desc = 共享链接库中的 { $size }

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Debug protocol

settings-dev-debug-protocol-warning = 仅开发者模式。这些端点暴露了本地启动器状态 — — 将它们绑定到本地主机并需要API密钥才能在任何地方暴露它们。

settings-dev-debug-http-plain-warning = 普通HTTP：流量未加密。

settings-dev-debug-no-auth-warning = 未设置 API 密钥：每个本地调用者都是可信的。

settings-dev-debug-http-enabled = 启用 HTTP 调试端点

settings-dev-debug-protocol-port = 端口

settings-dev-debug-http-tls = 使用 TLS

settings-dev-debug-http-bind = 默认值为 127.0.0.1

settings-dev-debug-mcp-enabled = 启用 MCP 端点

settings-dev-debug-mcp-port = MCP 端口

settings-dev-debug-mcp-bind = 默认值为 127.0.0.1

settings-dev-debug-require-key = 需要 API 密钥

settings-dev-debug-no-key = 未生成密钥

settings-dev-debug-generate-key = 生成密钥

settings-dev-debug-clear-key = 清空

settings-dev-debug-copy-key = 复制

settings-dev-debug-cert = 证书

settings-dev-debug-cert-pending = 尚未生成

settings-dev-debug-copy-cert = 复制路径

settings-dev-debug-scopes = 读取范围

settings-dev-debug-copy-mcp = 复制 MCP 配置

settings-dev-debug-protocol-refresh = 刷新

settings-dev-debug-protocol-export = 导出轨迹

settings-dev-debug-skill-path = Debug skill

settings-dev-debug-protocol-empty = 尚未抓取任何调试事件。

settings-dev-debug-key-generated = API 密钥已生成。

settings-dev-debug-copied = 已复制到剪贴板。

## Packs

packs-delete-title = 删除 { $name }

wizard-modrinth-packs = Modrint模块

wizard-modrinth-search = 搜索 Modrints modpacks…

wizard-technic-packs = 技术模块

wizard-technic-search = 搜索技术编解包…

wizard-atlauncher-packs = ATLauncher 模块

wizard-atlauncher-search = 搜索ATLauncher modpacks…

wizard-atlauncher-loading = 正在加载 ATLauncher modpacks…

wizard-atlauncher-empty = 没有匹配此搜索的 ATLauncher modpacks 。

wizard-atlauncher-mc = 《我的世界》 { $version }

wizard-ftb-title = 饲料野兽。

wizard-ftb-import-only = FTB 包是只导入。使用 FTB 应用程序下载包，或从进纸下载包。 om, 然后在此导入归档。TwilightMC 不使用 FTB API 密钥。

wizard-ftb-import-action = 导入 FTB 包

wizard-pack-version = 版本

wizard-pack-install = 安装

wizard-pack-installing = 正在安装…

settings-services-pastebin = Pastebin 服务

settings-services-pastebin-desc = 可选日志/崩溃上传和共享。类型、基础URL和令牌持续存在；空白的基础URL使用服务默认值。

settings-pastebin-type = 粘贴服务类型

settings-pastebin-base-url = 基本网址

settings-pastebin-token = API token

settings-pastebin-token-placeholder = 可选的

settings-services-servers = 服务服务器

settings-metadata-server = 元数据服务器

settings-metadata-server-desc = 自定义 Meta v1 基础URL；空白 = 默认 Mojang/Prism/Freesm 故障覆盖链。

settings-assets-server = 资源服务器

settings-fml-libraries-server = 旧的 FML库服务器

settings-fml-libraries-server-desc = 自定义旧的 Forge/FML 库URL (Minecraft 1.5.2 及之前)；空白 = 默认值。

settings-user-agent = 用户代理

settings-use-default = 使用默认

settings-services-api-keys = API 密钥

settings-msa-client-id = Microsoft 身份验证 (MSA 客户端 ID)

settings-msa-client-id-desc = 自定义覆盖；空白 = 内置默认值。

settings-modrinth-token = Modrint(Modrinth 令牌)

settings-modrinth-token-placeholder = 可选的个人令牌

settings-modrinth-token-desc = 配置时通过授权附加的可选个人令牌；空白 = 键值。保存后不再显示。

settings-technic-key = 技术(Technic API / 平台键)

settings-technic-api-base = Technic API 基础 URL

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL

settings-services-saved = 服务已保存。

wizard-curseforge-packs = 曲线Forge Modpacks

wizard-curseforge-search = 搜索曲线Forge modpacks…

wizard-curseforge-keyless = CurseForge 需要一个 API 密钥并启用集成。在“设置 -> 服务 -> API 密钥-> CurseForge”中配置它。

wizard-curseforge-manual-fallback = 在浏览器中打开以手动下载

worlds-browse-curseforge = 浏览曲线锻造世界

worlds-curseforge-title = 曲线Forge世界

worlds-curseforge-notice = CurseForge 世界需要启用 CurseForge + 一个 API 密钥。如果一个世界被阻止分发，请在您的浏览器中打开并手动导入。

worlds-curseforge-install = 安装

worlds-curseforge-blocked = 已阻止发布

worlds-curseforge-installed = CurseForge世界已安装。

settings-pastebin-type-custom = 自定义

platform-custom = 自定义

platform-import = 导入

platform-atlauncher = ATLauncher

platform-curseforge = 曲线Forge

platform-ftb = FTB

platform-modrinth = 多明斯

platform-technic = 野车

loader-none = 无

loader-neoforge = NeoForge

loader-forge = Forge

loader-fabric = 法布文

loader-quilt = 基尔特

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = 清理室

loader-legacy-fabric = 古代法布文

loader-horizon = 地平线(Rust)

browse-search-worlds-curseforge = 搜索曲线Forge世界。

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }

browse-worlds-filter = 仅可下载

browse-worlds-no-downloadable = 没有可下载的世界与此过滤器匹配。

browse-worlds-searching = 搜索曲线Forge。

browse-worlds-files-loading = 正在载入世界文件。

browse-worlds-select = 选择一个世界来查看它。

browse-worlds-files-empty = 这个世界没有列出任何文件。

browse-worlds-file-version = 世界文件

browse-worlds-download-install = 下载并安装世界

browse-worlds-installing = 正在安装世界。

browse-worlds-blocked-fallback = 这个世界被阻止分发。在您的浏览器中打开它的CurseForge页面手动下载它。

browse-worlds-open-page = 打开 CurseForge 页面

browse-worlds-file-meta = MC { $versions } - { $date }

browse-worlds-blocked-file = 已阻止发布

download-stage-downloading = 正在下载

download-stage-installing = 正在安装

download-stage-resolving = 正在解决

download-stage-extracting = 提取中

edit-components-loader-version = 加载器版本：{ $version }

edit-components-loader-latest = 最近稳定的

edit-loader-title = 更改模组加载器

edit-loader-desc = 更新此实例的元数据。启动时下载加载器件；现在没有复制文件。

edit-loader-horizon-note = 地平线是原生的Rust引擎，不能从这里切换。

edit-select-loader = Mod loader

edit-loader-version = 加载器版本 (空白 = 最新稳定)

edit-loader-save = 应用加载器

edit-loader-saving = 应用中。

edit-loader-saved = Mod加载器已更新。

edit-vanilla-title = 没有安装模组加载器

edit-vanilla-desc = Vanilla 和 Horizon 实例无法运行模式。安装Fabric, Quilt, Forge, NeoForge 或另一个支持的版本组件加载器，然后返回添加模组。

edit-vanilla-install = Install a mod loader

edit-download-mods-vanilla = 下载模块前安装模组加载器。

edit-show-incompatible = 显示不兼容

edit-sort-enabled = 已启用

edit-sort-name = 名称

edit-sort-version = 版本

edit-sort-size = 大小

edit-sort-modified = 已修改

edit-mods-no-match = 没有安装的模组与此过滤器匹配。

edit-mod-actions = 行动

edit-mod-details = Mod details

edit-mod-enabled = 已启用

edit-mod-disabled = 已禁用

edit-mod-description-empty = 这个模组的元数据没有带有描述。

edit-mod-mc-version = Minecraft

edit-mod-filename = 文件

edit-mod-incompatible-badge = 不兼容

edit-mod-incompatible-version = 此模组并非为《我的世界》{ $version } 制作。

edit-select-mod-hint = 选择要检查其元数据并启用、禁用或删除它的模组。

edit-view-configs = 查看配置

edit-view-configs-title = 打开实例配置文件夹

mod-show-incompatible = 显示不兼容

mod-incompatible = 不兼容

mod-incompatible-title = 不兼容的版本

mod-incompatible-confirm = 此版本与实例的 Minecraft 版本或加载器不匹配。仍然要安装它吗？

mod-install-anyway = 仍然安装
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = 一些模组无法自动下载

curse-blocked-explain = 这些CurseForge模组被阻止进行第三方分发或无法解决。请在您的浏览器中下载，然后TwilightMC 会自动安装匹配jars到minecraft/mods。

curse-blocked-mod-name = Mod

curse-blocked-open = 打开

curse-blocked-open-all = 全部打开

curse-blocked-downloads-watcher = 正在监视您的下载文件夹以匹配.jar文件

curse-blocked-watching = 正在监视下载

curse-blocked-installed = 已安装

curse-blocked-still-missing = 仍然丢失

curse-blocked-exact-url = 准确下载 URL
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = 按Modgrade分类的安全数据

modgrade-view-page = 在Modgrade上查看

modgrade-confirmed-malware = 已确认恶意软件

modgrade-warning = 安全警告

modgrade-blocked-download = 下载已屏蔽：此平台上确认的恶意软件

modgrade-not-checked = 未检查

modgrade-offline = 离线：使用缓存的安全数据

modgrade-feed-enabled = Modgrade 恶意软件源(离线, 零遥测)

modgrade-live-lookup-enabled = Modgrade 实时项目查找(可选)

modgrade-settings-section = Modgrade 安全

settings-instances-source = 实例目录源

settings-instances-source-twilightmc = TwilightMC 目录

settings-instances-source-prism = 棱镜/ MultiMC 目录

settings-instances-source-freesm = Freesm 目录

settings-instances-source-auto = 自动(首选棱镜/Freesm)

dialog-export-mrpack = 导出 Modrints 包

filter-mrpack = Modrint包 (.mrpack)

edit-export-mrpack = 导出 .mrpack

settings-unlocked-secrets = 已解锁的密钥

settings-unlocked-secrets-desc = 您发现的秘密主题。

settings-secret-theme = 秘密主题

easter-egg-unlocked = 解锁了隐藏主题：{ $name }

badapple-title = 坏的小程序！

badapple-play = 播放

badapple-pause = 暂停

badapple-reset = Reset

badapple-close = 关闭

badapple-canvas-label = Apple silhouette坏动画

badapple-note = 一种单色的silhouette 悼念。没有音频捆绑在一起。

theme-preset-christmas-dark = 圣诞黑色

theme-preset-christmas-light = 圣诞灯

settings-seasonal-theme = 季节性主题 (12月份自动圣诞节)

settings-seasonal-theme-desc = 在12月期间自动切换到圣诞黑暗或亮光。

settings-seasonal-enabled = 季节性主题已启用。

settings-seasonal-disabled = 季节性主题已禁用。

settings-december-banner = 是12月——试试圣诞黑暗/亮吗？

settings-december-apply = 应用圣诞主题

settings-december-dismiss = 关闭
# Version Components (Prism-style component stack)

vc-loading = 正在加载组件。

vc-filter-placeholder = 筛选组件。

vc-col-name = 名称

vc-col-version = 版本

vc-col-type = 类型

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Loader

vc-kind-intermediary = 中间映射

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = 自定义

vc-badge-custom = 自定义

vc-badge-disabled = 已禁用

vc-toggle-enabled = 切换已启用

vc-saved = 组件已保存。

vc-removed = 组件已删除。

vc-customized = 组件自定义为本地补丁。

vc-reverted = 本地补丁还原。

vc-version-changed = 版本已设置为 { $version }。

vc-patch-saved = 补丁已保存。

vc-added = 组件已添加。

vc-jarmod-added = Jar 模组已添加。

vc-install-loader = 安装加载器...

vc-change-version = 更改版本...

vc-move-up = 上移

vc-move-down = 向下移动

vc-remove = 删除

vc-customize = 自定义

vc-revert = 恢复

vc-edit-json = 编辑 JSON ...

vc-add-empty = 添加空...

vc-add-jarmod = 添加到 Minecraft.jar...

vc-download-all = 下载全部

vc-reload = Reload

vc-apply = 应用

vc-add = 添加

vc-loader-installed = 已安装加载器。

vc-loader-note = 匹配中间映射和 LWJGL 将在需要时自动添加。

vc-mapping-version = 中间版本 (空白 = 匹配Minecraft)

vc-mapping-version-hint = 匹配 Minecraft

vc-change-version-title = 更改版本：{ $name }

vc-version-search = 搜索版本。

vc-version-manual = 或者手动输入版本。

vc-no-versions = 未找到版本。

vc-type-release = 发布

vc-type-snapshot = Snapshot

vc-type-old-beta = 老测试版

vc-type-old-alpha = 旧Alpha

vc-recommended = 推荐的

vc-detail-kind = 类型

vc-detail-local-patch = 本地补丁

vc-detail-requires = 需要

vc-edit-json-hint = 编辑本地补丁/<uid>.json 覆盖。UID 无法更改。

vc-empty-name = 组件名称

vc-download-all-done = 已获取 { $count } 个组件。

vc-detail-provenance = 出处：

vc-provenance-upstream = 上游元件

vc-detail-conflicts = 冲突

common-copied = 已复制

server-copy-failed = 无法复制

server-state-crashed = 已损坏

server-section-minecraft = Minecraft

server-tab-software = 软件

server-tab-plugins = 插件

server-address = 服务器地址

server-backups-open = 打开

server-snapshots-note = 说明

server-snapshots-meta = 版本 / 文件

server-snapshots-created = 快照已创建。

server-software-desc = 切换、升级、降级或重新安装服务器软件和《我的世界》版本。`world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, 和 `eula.txt`都被保存。

server-software-current = 当前的

server-software-label = 服务器软件

server-software-version = Minecraft版本

server-software-loader-version = 加载器版本(可选)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` 被保存；陈旧的艺术品被重新解决。

server-software-blocked-running = 在更改软件之前停止服务器。

server-software-applying = 应用中。

server-software-apply = 应用软件

server-software-updated = 服务器软件已更新。

server-plugins-desc = 在 `plugins/` (Paper/Purpur/Velocity) 或 `mods/` (Fabric/Forge/NeoForge); 启用/禁用 (`.jar.disabled`), 上传, 删除, 并从 Modrinth中单击安装. Modgrade 安全检查.

server-plugins-add-local = 上传 .jar

server-plugins-empty = 未安装插件/模组。

server-plugins-added = 插件已添加

server-plugins-installed = 插件已安装。

server-plugins-delete-confirm = 删除 { $name }？

server-plugins-enable = 启用

server-plugins-disable = 禁用

server-plugins-search-placeholder = 搜索 Modrint插件 / 模组...

server-plugins-no-results = 没有结果。

server-plugins-install = 安装

server-stop = 停止

security-passed = 安全/通过

security-warning = 警告

security-confirmed-malware = 已确认恶意软件

security-unverified = 未验证 / Purged

security-not-checked = 未检查

security-scan-safety = 扫描安全

security-scan-plugins-safety = 扫描插件安全

security-scanning = 扫描。

security-scanned = 安全扫描完成。

security-scan-failed = 扫描失败。

security-attribution = Modgrade的安全数据。

security-section = 安全和恶意软件扫描

security-offline-note = 离线malware.json feed使用每个模组零的遥测值；在触发时仅实时查找公共的 Modrinth/CurseForge IDs 或选定的文件哈希。

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Offline malware feed (malware.json, ETag)

modrinth-hash-check-enabled = Modrint校验(version_file SHA-1)

security-block-malware = 已确认的恶意软件无法下载。
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java & 内存

inst-settings-tab-window = 窗口和控制台

inst-settings-tab-env = 环境与命令

inst-settings-tab-notes = 注

inst-settings-override = 覆盖全局设置

inst-settings-reset = 重置为全局默认值

inst-settings-save = 保存设置

inst-settings-saved = 实例设置已保存。

inst-settings-reset-done = 实例覆盖重置为全局默认值。

inst-settings-loading = 正在加载实例设置...

inst-settings-save-failed = 无法保存实例设置。

inst-settings-using-global = 使用全局启动器设置。

inst-settings-java-title = Java 安装

inst-settings-java-select = 发现 Java Runtime

inst-settings-java-auto = 自动检测 / 全局默认

inst-settings-java-path = 自定义 Java 可执行文件

inst-settings-java-path-placeholder = javaw / java 可执行文件路径

inst-settings-java-browse = 浏览...

inst-settings-java-skip-compat = 跳过 Java 兼容性检查

inst-settings-memory-title = 内存和垃圾收集器

inst-settings-memory-min = 最小内存 (Mib)

inst-settings-memory-max = 最大内存 (MiB)

inst-settings-gc-preset = GC Preset

inst-settings-gc-default = 默认设置

inst-settings-gc-auto = 自动操作

inst-settings-gc-zgc = 生成ZGC

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikar的G1GC

inst-settings-gc-custom = 自定义

inst-settings-jvm-args-title = Extra JVM Arguments

inst-settings-jvm-mode = 参数应用程序

inst-settings-jvm-mode-replace = 替换全局的 JVM 参数

inst-settings-jvm-mode-append = 附加到全局的 JVM 参数

inst-settings-jvm-args-placeholder = 例如：-XX：+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = 游戏窗口

inst-settings-window-maximized = 开始最大化/全屏

inst-settings-window-width = 窗口宽度 (px)

inst-settings-window-height = 窗口高度 (px)

inst-settings-console-title = 控制台和帐户

inst-settings-console-inherit = 继承全局范围

inst-settings-console-yes = 否

inst-settings-console-no = 否

inst-settings-show-console = 运行时显示控制台

inst-settings-auto-close-console = 游戏清理退出时自动关闭控制台

inst-settings-account-label = 首选账户

inst-settings-account-global = 使用活跃的全局账户

inst-settings-env-title = 环境变量

inst-settings-env-desc = 自定义环境变量传递到 Minecraft 子流程。

inst-settings-env-key = 变量名称

inst-settings-env-value = 值

inst-settings-env-add = 添加变量

inst-settings-env-empty = 没有定义每个实例的环境变量。

inst-settings-commands-title = 启动命令和钩子

inst-settings-commands-warning = 安全说明：包装、启动前和退出后的命令直接使用您的本地用户权限执行。只能输入您信任的命令。

inst-settings-wrapper-cmd = 包装器命令

inst-settings-wrapper-placeholder = 例如：gamemoderun 或 mangohud --dlsym

inst-settings-prelaunch-cmd = 预启动命令

inst-settings-prelaunch-placeholder = 在 Minecraft 启动前运行(非零退出中止启动)

inst-settings-postexit-cmd = 退出后命令

inst-settings-postexit-placeholder = Minecraft退出后运行

inst-settings-commands-vars-hint = 可用变量： $INST_NAME、 $INST_ID、 $INST_DIR、 $INST_MC_DIR、 $INST_JAVA

inst-settings-notes-title = 实例注释

inst-settings-notes-desc = 此实例的个人笔记、modpack提醒或服务器地址。

inst-settings-notes-placeholder = 为此实例写入备注...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = 安装后自动优化和反复制

cas-auto-deduplicate-desc = 每当启用零复制链接时，运行非屏蔽的背景去掉模组/, 资源信任节/, 以及Shaderpacks/进入全球CAS商店。

security-partly-checked = 部分检查

security-modgrade-lookup = Modgrade 查询

security-modgrade-lookup-title = 运行 Modgrade 工程查询 API 检查

security-modgrade-looking-up = 正在查找...

security-modgrade-lookup-done = Modgrade 查询完成（已检查 { $count } 项）。

security-modgrade-lookup-failed = Modgrade 查找失败。

security-modgrade-view-page = 在Modgrade上查看
