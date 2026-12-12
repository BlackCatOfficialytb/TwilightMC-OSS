# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = 取消

common-save = 儲存

common-close = 關閉

common-open = 開啟

common-reset = 重設

common-restore = 還原

common-delete = 刪除

common-clear = 清除

common-copy = 複製

common-rename = 重新命名

common-back = 返回

common-next = 下一頁

common-add = 新增

common-retry = 重試

common-refresh = 重新整理

common-loading = 載入…

common-unknown = 未知

common-none = 無

common-on = 於

common-off = 關閉

common-active = 有效

common-default = 預設

common-custom = 自訂

common-ok = 好

backend-unavailable = 此預覽版本中無法使用 Tauri 後端。

app-document-title = TwilightMC

## Alerts and toasts

alert-title = 警示

alert-cancel = 取消

alert-ok = 好

toast-dismiss = 點擊關閉

toast-region-label = 通知

toast-logs-copied = 日誌已複製到剪貼簿。

toast-copy-failed = 複製失敗：{ $error }

toast-launch-failed = 啟動失敗：{ $error }

toast-renamed = 已重新命名為 { $name }。

toast-rename-failed = 重新命名失敗：{ $error }

toast-exported-twpack = 已將 { $name } 匯出為 .twpack 檔案。

toast-export-failed = 匯出失敗：{ $error }

toast-shortcut-created = 已建立捷徑：{ $path }

toast-shortcut-failed = 捷徑執行失敗：{ $error }

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version }

nav-instances = 實例

nav-servers = 伺服器與 P2P

nav-downloads = 下載

nav-settings = 設定

nav-accounts = 帳戶

nav-add-instance = 新增實例

nav-manage-accounts = 管理帳戶

nav-manage-signin = 管理與登入

nav-expand-sidebar = 展開側邊欄

nav-collapse-sidebar = 收起側邊欄

nav-back-instances-title = 返回實例庫

mode-launcher = 啟動器

mode-client = 客戶

status-ready = 準備好了

status-launching = 執行 { $name }…

status-launching-server = 執行 { $name } → { $server }…

status-launching-world = 執行 { $name } → world "{ $world }"…

status-launch-failed = 發射失敗

status-modpack-installed = 模組包已安裝。

status-instance-trash = 該實例已移至垃圾桶。

status-instance-deleted = 實例已刪除。

status-moved-group = 已將 { $name } 移至 { $group }。

status-ungrouped = { $name } 尚未解群。

status-copied = 轉載自 { $name }。

status-copy-failed = 複製失敗：{ $error }

status-renamed = 將 { $name } 重新命名為 { $newName }。

status-exported = 已匯出至 { $path }。

status-packing = 使用 7z 壓縮檔案…

status-shortcut-created = 已建立捷徑：{ $path }

status-instance-created = 已建立實例 { $name }。

status-twpack-imported = 已匯入 .twpack。

status-file-picker-unavailable = 此版本中無法使用檔案選擇器。

status-java-saved = Java 設定已儲存。

status-folders-updated = 資料夾已更新。

status-staging-cleaned = 舞台已清理完畢。

page-instances-title = 實例

page-instances-subtitle = 您的圖書庫 — 開啟精靈或釋放一包卡牌。

page-servers-title = 伺服器與 P2P

page-servers-subtitle = 使用 Minekube Connect 隧道建立並執行本地伺服器。

page-downloads-title = 下載

page-downloads-subtitle = 直接下載功能將在後續的里程碑版本中推出。

header-back-instances = 返回「實例」頁面

action-add-instance = 新增實例

action-instance-folder = 實例資料夾

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = 設定

filter-instances = 篩選實例…

console-title = 主控台抽屜（即時日誌）

console-running = 跑步

console-clear = 清除

console-copy = 複製

console-kill = 殺死

console-hide = 隱藏

console-collapse = 收起控制台

console-expand = 展開控制台

console-collapse-short = 收起

console-kill-title = 終止遊戲程序

console-empty = 啟動遊戲後，遊戲畫面會顯示在此處。

console-kill-requested = 要求終止

console-exit-code = 啟動程式偵測到該程序已終止，其退出代碼為 { $code }，或 0x{ $hex }。

## Instance grid and card

grid-aria = 實例

grid-no-match = 沒有任何實例符合「{ $query }」。

grid-empty-title = 目前尚無實例

grid-empty-body = 從版本清單中建立一個，或將 .mrpack / .twpack 檔案拖放至精靈中。

grid-add = 新增實例

instance-never-played = 從未玩過

instance-menu = 選單

instance-play = 播放

instance-edit = 編輯實例

instance-open-folder = 開啟資料夾

instance-view-logs = 檢視日誌

instance-delete = 刪除

instance-meta-never = 《Minecraft》 { $version }

instance-meta-played = 《Minecraft》{ $version }，最後一次遊玩時間為 { $date }，總遊玩時間為 { $duration }

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } 已安裝

instance-name = 實例名稱

## Instance context panel

ctx-aria = 選取的實例詳細資訊

ctx-close-title = 關閉面板 (Esc)

ctx-close-aria = 清除選取項目並關閉實例面板

ctx-change-icon-title = 變更實例圖示

ctx-change-icon-aria = 變更此實例的圖示

ctx-rename-title = 重新命名執行個體

ctx-rename-aria = 重新命名執行個體

ctx-group = 群組

ctx-launch-title = 啟動 { $name }

ctx-launch-running = 遊戲已經正在執行中

ctx-kill-title = 遏止地面進攻

ctx-change-group-title = 將此實例移至另一個群組

ctx-group-none = 無群組

ctx-new-group = 新群組…

ctx-add-group = 新增

ctx-folder-title = 開啟實例資料夾

ctx-folder-unknown = 儲存位置不詳

ctx-export-zip-title = 將此實例匯出為 .zip 檔案

ctx-export-twpack-title = 將此實例匯出為壓縮的 .twpack (7z) 檔案

ctx-copy-title = 複製此實例

ctx-shortcut-title = 建立一個可啟動此執行個體的桌面捷徑

action-launch = 啟動

action-kill = 殺死

action-edit = 編輯

action-change-group = 變更群組

action-folder = 資料夾

action-export = 匯出

action-export-twpack = 匯出 .twpack

action-copy = 複製

action-delete = 刪除

action-shortcut = 建立捷徑

action-rename = 重新命名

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

client-no-account = 尚未選取任何帳戶

client-no-account-body = 請選擇或建立一個帳號，即可在此查看您的角色。

client-open-accounts = 帳戶經理

client-skin-title = 替換皮膚的 PNG 圖檔

client-cape-title = 替換斗篷的 PNG 圖檔

client-reset-title = 恢復預設外觀

client-skin = Skin…

client-cape = … 半島

client-reset = 重設

client-quick-launch = 快速啟動

client-no-instances = 目前尚無實例

client-console-title = 拉出控制台抽屜

client-console = 主機

client-launch = 啟動遊戲

client-game-running = 遊戲運行…

client-no-instance = 未選取任何實例

client-my-servers = 我的伺服器

client-servers-note = 只有你才能決定這裡住著什麼

client-join = 加入

client-join-title = 將 { $address } 與 { $instance } 結合

client-remove-pin = 從我的伺服器中移除

client-no-pins = 目前尚無釘選的伺服器 — 請在下方新增一個。

client-pin-name = 姓名

client-pin-address = 主機.或.IP[:埠號]

client-pin = 釘選

client-pin-invalid = 地址必須是主機名稱（可選格式為主機名稱:埠號）。

accounts-overview = 概覽

accounts-add = 新增帳戶

accounts-saved = 已儲存的帳戶

accounts-sections-aria = 帳戶部分

accounts-overview-title = 帳戶概覽

accounts-overview-desc = 角色推出時，已包含帽子／夾克等外層服飾。

accounts-preview-title = 預覽 { $name }

accounts-active-badge = ACTIVE

accounts-uuid = 個人資料 UUID

accounts-skin-source = 皮膚來源

accounts-cape = 海角

accounts-renewable = 可再生代幣

accounts-skin-default = 預設 (史蒂夫／亞歷克斯)

accounts-skin-custom = 自訂外觀

accounts-cape-custom = 客製化斗篷

accounts-none = 無

accounts-token-yes = 是 — 支援靜默刷新

accounts-token-no = 不

accounts-empty-title = 目前尚無帳戶

accounts-empty-body = 新增離線帳戶、透過 Ely.by 或 Microsoft 登入，或是指向任何自訂的 Yggdrasil 伺服器——所有設定皆位於「新增帳戶」區段中。

accounts-add-one = 新增帳戶

accounts-add-title = 新增帳戶

accounts-add-desc = 離線檔案、Ely.by（瀏覽器或裝置代碼）、Microsoft 以及自訂的 Yggdrasil 伺服器。

accounts-saved-title = 已儲存的帳戶

accounts-saved-desc = 設定目前使用的設定檔、在後台自動更新存取憑證、編輯外觀——或刪除帳戶。

account-type-offline = 離線

account-type-microsoft = 微軟

account-type-elyby = Ely.by

account-type-yggdrasil = 伊格德拉西爾

account-skin-cape-title = 皮革與斗篷

account-refresh-title = 在後台自動更新此帳戶的憑證

account-refreshing = 重新整理…

account-refresh = 刷新憑證

account-set-active = 設為活躍

account-remove = 移除

accounts-remove-confirm-title = 移除 { $name }？

accounts-remove-confirm = 此帳號及其儲存的皮膚資料將從啟動器中移除。您稍後可以再次新增它。

accounts-removed = 帳號已刪除

account-no-accounts = 目前尚無帳戶 — 請在上方新增一個。

account-skin-label = 皮膚：

account-cape-label = Cape：

account-editor-save = 儲存

account-editor-clear = 清除

choose-skin = 選擇一個皮膚 PNG 檔

choose-cape = 選擇一件斗篷的 PNG 圖檔

filter-png-textures = PNG 紋理

## Sign in

signin-tab-offline = 離線

signin-tab-elyby = Ely.by

signin-tab-microsoft = 微軟

signin-tab-custom = 自訂

signin-offline-placeholder = 離線使用者名稱（3 至 16 個字母、數字、_）

signin-offline-uuid = JVM UUID v3 預覽版：

signin-offline-note = 無密碼、無驗證——遊戲將以該使用者名稱搭配一個確定性的離線 UUID 來執行。

signin-add = 新增

signin-ms = 使用 Microsoft 登入

signin-ms-note = 裝置代碼會開啟 microsoft.com/link 上的登入頁面——密碼絕不會傳入啟動程式。

signin-requesting = 請求裝置代碼…

signin-enter-code = 請在以下位置輸入此代碼：

signin-device-code = 裝置代碼

signin-copied = 已複製

signin-copy-code = 複製程式碼

signin-restart = 重新啟動

signin-waiting = 正在等待您完成登入…

signin-signed-in = 已登入 — 帳號已儲存。

signin-ely-done = 已登入——Ely.by 帳戶已儲存且處於活躍狀態。

signin-another = 登入另一個帳戶

signin-ely-title = 使用 Ely.by 登入

signin-ely-browser = 使用瀏覽器登入（建議）

signin-ely-waiting = 等待瀏覽器…

signin-ely-browser-note = 在您的瀏覽器中開啟 account.ely.by，並自動返回 — 密碼絕不會傳入啟動程式。

signin-ely-device = 請改用裝置代碼

signin-ely-open = 開啟頁面

signin-ely-classic = 經典登入（備用）— 使用者名稱與密碼

signin-ely-classic-note = 您的皮膚、披風和 UUID 直接來自 Ely.by。啟動時會注入經過 SHA-256 驗證的 authlib-injector 代理程式，該代理程式會連線至 authserver.ely.by —— 無需配置任何 URL。

signin-username-email = Ely.by 用戶名稱或電子郵件

signin-password = 密碼

signin-signing-in = 在… 登入

signin-sign-in = 登入

signin-custom-url = 伺服器 URL（authlib-injector）

signin-custom-username = 使用者名稱（3 至 16 個字母、數字、_）

signin-skin-png = 皮膚 PNG：

signin-cape-png = Cape PNG：

signin-add-custom = 新增自訂帳戶

signin-custom-note = 當此帳戶下次啟動時，啟動程式會自動將經過 SHA-256 驗證的 authlib-injector 代理程式載入至<shared>/libraries/ 目錄中。

## Settings

settings-sections-aria = 「設定」區段

settings-back-title = 返回實例庫

settings-appearance = 外觀

settings-java = Java 與記憶體

settings-horizon = Horizon Engine

settings-storage = 資料夾

settings-api = 服務

settings-accessibility = 無障礙功能

settings-about = 關於我們與最新消息

settings-accounts-title = 開啟專用的「帳戶」頁面

settings-appearance-title = 外觀

settings-appearance-desc = 主題模式，以及能將整個啟動器重新上色的強調色。

settings-theme = 主題

settings-theme-ground-title = { $name }: { $ground }

settings-dark-ground = 黑暗的地面

settings-light-ground = 輕質土壤

settings-accent = 點綴色

settings-icon-pack = 圖示包

settings-icon-pack-desc = 啟動器中使用的字形集。「Fluent (Auto)」會依照主題進行調整。

pack-hint-fluent-auto = Freesm Fluent · 符合主題

pack-hint-fluent = Freesm Fluent · 淺色墨水

pack-hint-fluent_dark = Freesm Fluent · 白色墨水

pack-hint-breeze_dark = Prism · KDE Breeze 深色版

pack-hint-breeze_light = Prism · KDE Breeze 輕量版

pack-hint-pe_colored = Prism · 全彩 PE

pack-hint-twemoji = 表情符號圖形 · 經典風格

theme-preset-twilight-dark = 《暮光之暗》

theme-preset-twilight-light = 暮光

theme-preset-catppuccin-latte = 卡布奇諾拿鐵

theme-preset-catppuccin-frappe = 卡布奇諾冰沙

theme-preset-catppuccin-macchiato = 卡布奇諾瑪奇朵

theme-preset-catppuccin-mocha = 卡布奇諾 摩卡

theme-preset-nord = Nord

theme-preset-tokyo-night = 東京之夜

theme-preset-gruvbox-dark = Gruvbox Dark

theme-preset-gruvbox-light = Gruvbox Light

theme-preset-high-contrast = 高對比度

icon-pack-fluent-auto = 流利（自動）

icon-pack-fluent = Fluent Light

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = 布里茲·達克

icon-pack-breeze_light = 微風之光

icon-pack-pe_colored = 棱鏡 PE 彩色款

icon-pack-twemoji = Twemoji

settings-custom-theme = 建立自訂主題

settings-custom-theme-desc = 建立您專屬的色盤；它會儲存於此瀏覽器中，並顯示在上方網格中。

settings-theme-name = 佈景名稱

settings-ground-type = 地面類型

settings-dark = 黑暗

settings-light = 光

settings-token-bg1 = Canvas

settings-token-bg2 = Surface

settings-token-bg3 = 微妙

settings-token-border1 = 邊界

settings-token-fg1 = 文字

settings-token-fg2 = 淡色文字

settings-token-accent1 = 重音

settings-token-accent2 = 星號標記

settings-token-color-label = { $label } 顏色

settings-token-hex-label = { $label } 十六進位

settings-clone-theme = 複製當前主題

settings-save-theme = 儲存佈景主題

settings-import-export = 進口／出口

settings-theme-json = 請將匯出的佈景主題 JSON 貼在此處

settings-export-draft = 匯出草稿

settings-import-json = 從 JSON 匯入

settings-clone-title = 將當前主題的顏色複製到建構器中

settings-export-title = 將建構器草稿寫入字段中

settings-import-title = 將該欄位中的 JSON 儲存為自訂主題，並套用該主題

settings-custom-loaded = 已載入目前啟用的主題代碼片段 — 進行調整並儲存。

settings-theme-saved = 已儲存「{ $name }」。

settings-theme-deleted = 主題已刪除。

settings-theme-exported = 以下是主題的 JSON 檔案 — 請複製以分享。

settings-theme-expected = 預期為一個主題物件。

settings-theme-imported = 已匯入「{ $name }」。

settings-theme-import-failed = 匯入失敗：{ $error }

settings-delete-theme = 刪除 { $name }

settings-language = 語言

settings-language-desc = 選擇啟動器的語言。變更將立即生效。

language-en-US = 英語（美國）

language-vi-VN = 越南語（進行中）

settings-language-translations-title = 協助翻譯《TwilightMC》

settings-language-fluent-desc = 所有字串皆為位於 locales/ 目錄下的 Project Fluent .ftl 檔案，例如<lang>/main.ftl。翻譯工作由社群在 Crowdin 上主導——若缺少某種語言的翻譯，則會回退至英文。

settings-crowdin = 在 Crowdin 上進行翻譯

settings-java-title = Java 與記憶體

settings-java-desc = 是哪個 JVM 在執行這款遊戲，以及它被分配了多少記憶體。

settings-java-runtime = Java 執行環境

settings-java-auto = 自動偵測（建議）

settings-java-option = Java { $major } — { $home }

settings-java-custom-option = 自訂 — { $path }

settings-java-probing = 探究系統根源…

settings-java-none = 未偵測到任何執行環境。

settings-java-rescan = 重新掃描 JRE

settings-java-browse = 瀏覽／新增自訂 Java…

settings-java-checking = 查閱…

settings-java-apply = 申請

settings-java-active = 有效執行時間：

settings-java-auto-lower = 自動偵測

settings-java-not-applied = （尚未套用選取範圍）

settings-java-added = 新增了 Java { $major } ({ $version })

settings-java-applied = 已套用。後續發布版本將使用此執行環境。

settings-java-reverted = 已還原為自動偵測模式。

settings-java-active-badge = 有效

settings-memory-title = 記憶體分配

settings-memory-hint = 0 = 啟動器的預設值。建議值：2048–4096。

settings-save-java = 儲存 Java 設定

settings-gc-preset = 垃圾回收器預設值

settings-gc-default = 預設值（JVM 預設值）

settings-gc-auto = 自動（智慧型）

settings-gc-zgc = Z世代GC

settings-gc-shenandoah = 謝南多厄高爾夫俱樂部

settings-gc-aikar = Aikar 的 G1GC

settings-gc-custom = 自訂

settings-gc-extra = 額外的 JVM 參數

settings-gc-preview = 即時 JVM 參數預覽

settings-gc-badge-15plus = Java 15 及以上版本

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20 及以上版本

settings-choose-java = 選擇一個 Java 可執行檔

filter-java = Java

settings-horizon-title = Horizon Engine

settings-horizon-desc = 原生 Rust 引擎。透過 Horizon 載入器建立的實例可在無需 JVM 的情況下運行原版世界；啟動器會在每次啟動前，將 Mojang 的資源下載並驗證至共用儲存庫中。二進位檔絕不會被捆綁 — 請將啟動器指向您自己的建置檔。

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Horizon 二進位檔

settings-horizon-placeholder = C:\Horizon\horizon.exe（若為空，表示未設定）

settings-horizon-browse = 瀏覽…

settings-horizon-save = 儲存

settings-horizon-configured = 已設定

settings-horizon-not-configured = 未設定

settings-horizon-missing = (檔案未找到)

settings-horizon-saved = 已儲存。Horizon 執行個體將使用此二進位檔啟動。

settings-horizon-cleared = 已解決。在設定二進位檔之前，Horizon 實例無法啟動。

settings-horizon-contract = 發射合約：

settings-horizon-contract-note = Horizon 的輸出會傳送至主控台抽屜；停止引擎時，會採用與 Java 執行個體相同的程序樹終止機制。

settings-horizon-contract-line = horizon-client --resources<dir> --game-dir<dir> --home<dir>

settings-horizon-detect = 偵測已安裝

settings-horizon-detected = 偵測到的建置

settings-horizon-none-detected = 未找到本地建置檔。

settings-horizon-use = 用途

settings-horizon-releases = 現有版本

settings-horizon-latest = 最新穩定版

settings-horizon-install = 安裝此版本

settings-horizon-installed = 已安裝 { $tag }。現在這是正在運作的 Horizon 二進位檔。

settings-horizon-no-platform = 目前尚無針對此平台的已發布版本。

dev-mode-unlocked = 開發者模式已解鎖。

settings-dev-title = 開發者

settings-dev-desc = 專為啟動器與模組開發者設計的高階診斷與除錯工具。此處的變更將影響每次 JVM 的啟動。

settings-dev-hint = TwilightMC 版本

settings-dev-mode = 開發者模式

settings-dev-mode-desc = 顯示開發者工具，並啟用 WebView 檢視器的快捷鍵（F12 / Ctrl+Shift+I）。

settings-dev-open-devtools = 開啟 WebView 開發者工具

settings-dev-debugging = 模組修改與除錯

settings-dev-jdwp = JDWP 除錯器（JVM 啟動）

settings-dev-jdwp-port = JDWP 埠

settings-dev-mixin = 混合模組的除錯輸出與詳盡記錄

settings-dev-filesystem = 檔案系統與 CAS 診斷

settings-dev-symlinks = 無特權的符號連結

settings-dev-symlinks-na = 此平台不適用

settings-dev-cas-root = CAS 塊根

settings-dev-link-strategy = 連結策略

settings-dev-refresh = 重新執行診斷

settings-dev-storage = 儲存與暫存

settings-dev-inspect-config = 檢查 twilight_config.json 檔案

settings-dev-config-title = Raw 啟動器的設定

settings-dev-close = 關閉

dev-actions-title = 開發者操作

dev-copy-command = 複製原始啟動指令

dev-copy-id = 複製實例 ID / Slug

dev-copy-path = 複製儲存路徑

dev-copied-command = 已複製原始啟動指令。

dev-copied-id = 已複製實例 ID。

dev-copied-path = 已複製儲存路徑。

settings-choose-horizon = 選擇 Horizon 引擎二進位檔

filter-executable = 可執行檔

settings-folders-title = 資料夾

settings-folders-desc = 此處存放實例、函式庫、模組及下載內容。若未填寫，系統將預設儲存於「AppData」資料夾下。

cas-title = 全域 CAS 與零拷貝連結

cas-desc = 透過共用內容導向儲存庫（UV 風格），可在各執行個體間對模組 JAR 檔案進行去重，同時確保遊戲仍能正常運作——模組會從 CAS 連結載入，而非重複建立副本。

cas-enable = 使用 CAS 硬連結／符號連結／接點

cas-stats-blobs = CAS 物件：{ $count }

cas-stats-size = CAS 編號：{ $size }

cas-refresh = 重新整理

cas-optimize = 優化與去重實例

cas-done-deduplicate = 已優化 { $files } 個檔案 — 釋放出 { $size }。

cas-gc = 清除未使用的快取 (GC)

cas-done-gc = 已移除 { $count } 個未使用的 CAS blob（已回收 { $size } 個）。

settings-app-data = 應用程式資料夾

settings-open-app-data = 在檔案總管中開啟應用程式資料夾

settings-folder-default = (預設)

settings-folder-custom = (自訂)

settings-folder-reset-title = 返回預設的 app-data 子目錄

settings-folder-pick = 選擇一個目錄

settings-folder-open = 在檔案總管中開啟此資料夾

settings-staging = 佈景：{ $path }

settings-purge = 清除暫存區

settings-purge-title = 清除暫存區

settings-purge-running = 遊戲執行期間無法使用

settings-folder-instances = 實例

settings-folder-instances-hint = 實例函式庫；若已存在，則採用現有的 Prism 或 FreesmLauncher 儲存庫

settings-folder-shared = 共用函式庫與資源

settings-folder-shared-hint = artefact 函式庫的啟動是基於

settings-folder-versions = 版本

settings-folder-versions-hint = 版本元資料與 JAR 檔案

settings-folder-mods = 模組

settings-folder-mods-hint = 中央模組資料夾 / 快取

settings-folder-icons = 圖示

settings-folder-icons-hint = 自訂實例圖示

settings-folder-java = Java 執行環境

settings-folder-java-hint = 自動下載的 Java

settings-folder-skins = 皮膚

settings-folder-skins-hint = 本地皮膚與免費披風商店

settings-folder-downloads = 下載

settings-folder-downloads-hint = 下載與臨時儲存

settings-folder-servers = 伺服器

settings-folder-servers-hint = 伺服器管理員根目錄（每個伺服器一個資料夾）

settings-api-title = 服務

settings-api-desc = 第三方 API 的選用金鑰。即使沒有這些金鑰，啟動器仍能完全正常運作——每個預設流程皆無需金鑰。

settings-cf-key = CurseForge API 金鑰

settings-cf-configured = (已設定)

settings-cf-not-set = (未設定)

settings-cf-desc = 可選：您可從 CurseForge for Studios 取得專屬金鑰，或若您偏好，亦可透過 Freesm Launcher 取得。此金鑰用於應用程式內的 CurseForge 模組瀏覽器，以及從匯入的 CurseForge 模組包中自動下載模組；金鑰會儲存於本地端，且絕不會與程式捆綁。

settings-cf-enabled = 啟用 CurseForge 整合功能

settings-cf-enabled-hint = 停用所有 CurseForge API 呼叫。無密鑰匯入與 Modrinth 下載功能仍可正常運作。

settings-cf-get-key = 請至 console.curseforge.com 取得您的 CurseForge API 金鑰

settings-cf-placeholder-saved = ••••••••••••（已儲存 — 請貼上新金鑰以取代）

settings-cf-placeholder = 貼上您的 CurseForge API 金鑰

settings-cf-save-title = 儲存 CurseForge API 金鑰（留空即清除）

settings-cf-saved = 已儲存。已匯入的 CurseForge 套件將自動處理其模組下載事宜。

settings-cf-cleared = 已確認。零金鑰流程（Modrinth 核心模組 + 手動匯入）仍保持啟用狀態。

settings-a11y-title = 無障礙功能

settings-a11y-desc = 輔助設定檔，可針對螢幕閱讀器及字幕使用者，調整建議內容、安裝程序及啟動前的設定。

settings-blind-title = 盲模式

settings-blind-desc = 螢幕閱讀器與音訊導航。建議在 Fabric 上使用《Minecraft Access》及空間音效模組；相較於原版（Vanilla）或 Horizon，強烈建議使用 Fabric。

settings-blind-aria = 盲人模式（螢幕閱讀器與語音導航）：建議使用 Fabric 上的《Minecraft Access》，並推薦使用 Fabric 而非 Vanilla 或 Horizon

settings-blind-toggle = 切換隱身模式

settings-deaf-title = 聾人模式

settings-deaf-desc = 隱藏式字幕與視覺聲音提示。在每次啟動前強制執行 options.txt 中的 showSubtitles:true 設定，並建議安裝 visual-sound Fabric 模組。

settings-deaf-aria = 聾人模式（隱藏式字幕與視覺聲音提示）：在啟動前於 options.txt 檔案中強制設定 showSubtitles 為 true，並建議安裝 visual-sound Fabric 模組

settings-deaf-toggle = 切換聾人模式

settings-a11y-status = 「盲人模式」是 { $blind }。「聾人模式」是 { $deaf }。

settings-about-title = 關於我們與最新消息

settings-about-desc = 建置資訊與專案連結。

settings-about-version = TwilightMC { $version }

settings-about-channel = Beta

settings-github = GitHub 儲存庫

settings-releases = 發行版本（穩定版）

settings-report = 回報問題

settings-kofi = 在 Ko-fi 上支持我們

settings-about-footer = 一款開源的《Minecraft》啟動器。目前支援 Vanilla、Fabric 和 Quilt；後續版本將加入更多載入器。

## Edit instance

edit-sections-aria = 實例章節

edit-back = 返回首頁

edit-components = 版本組成部分

edit-mods = 模組

edit-screenshots = 螢幕截圖

edit-logs = 日誌

edit-settings = 設定

edit-components-title = 版本組成部分

edit-components-desc = 此執行個體啟動時所使用的版本堆疊。

edit-components-mc = 《Minecraft》 { $version }

edit-components-loader = 載入器：{ $loader }

edit-components-last = 最近一次遊玩：{ $date }

edit-components-never = 從未

edit-components-future = 版本元件切換（隨進度進行升級／降級）將於後續的里程碑中實作。

edit-mods-desc = 此實例中 mods 資料夾內的每個 .jar 檔案；切換時會直接在原處重新命名該檔案。

edit-mods-installed = 已安裝 ({ $count })

edit-filter-mods = 篩選已安裝的模組…

edit-get-more-mods-title = 直接從 Modrinth 瀏覽並安裝模組

edit-get-more-mods = 取得更多模組

edit-enable = 啟用

edit-disable = 停用

edit-delete-mod = 刪除 { $name }

edit-mods-loading = 載入模組…

edit-mods-empty = 尚未安裝任何模組 — 請使用「新增模組」來選擇 .jar 檔案，或點選「取得更多模組」。

edit-add-mod = 新增模組

edit-open-mods = 開啟「Mods」資料夾

edit-open-mods-title = 開啟實例的 mods 資料夾

edit-worlds = 世界

edit-worlds-title = 世界

edit-worlds-desc = 《Minecraft》中的單人遊戲世界／存檔。備份檔案以 ZIP 壓縮檔形式存放於「instance backups」資料夾中。

worlds-installed = Worlds ({ $count })

worlds-launch = 播放

worlds-launch-title = 直接啟動遊戲並進入 { $name }

worlds-backup = 備份

worlds-backup-title = 將 { $name } 壓縮並存入備份資料夾

worlds-backup-done = 備份 { $name } → { $path }

worlds-loading = 載入世界…

worlds-empty = 目前尚無世界 — 請在遊戲中建立一個，它就會出現在這裡。

worlds-backups = 備份 ({ $count })

worlds-backups-empty = 目前尚未建立備份 — 請使用「備份」功能將世界壓縮為 ZIP 檔。

worlds-open-backups = 開啟「備份」資料夾

worlds-open-backups-title = 開啟實例備份資料夾

worlds-restore-title = 將 { $name } 內的遊戲世界還原至「saves」資料夾中

worlds-restore-confirm-title = 要還原此備份嗎？

worlds-restore-confirm = 還原 { $name } 內的遊戲世界，將取代當前同名的遊戲世界資料夾。此時遊戲不應處於運行狀態。

worlds-restore-done = 已從 { $name } 還原世界。

edit-resourcepacks = 資源包

edit-resourcepacks-title = 資源包

edit-resourcepacks-desc = 將資源包壓縮檔存放於 minecraft/resourcepacks 目錄中，並按最新至最舊的順序排列。

edit-shaderpacks = 著色器包

edit-shaderpacks-title = 著色器包

edit-shaderpacks-desc = 位於 minecraft/shaderpacks 目錄中的著色器檔案，按最新到最舊的順序排列。

packs-installed = 已安裝 ({ $count })

packs-loading = 正在載入資料包…

packs-empty = 目前尚無套件 — 請從 Modrinth 下載一個，或匯入 .zip 檔案。

packs-browse-packs = 在 Modrinth 上瀏覽資源包

packs-browse-shaders = 在 Modrinth 上瀏覽著色器套件

packs-browse-title = 在 Modrinth 中搜尋與此組裝相容的背包

packs-add = 匯入 .zip 檔案…

packs-add-title = 選擇要匯入的封裝檔案

packs-open-packs = 開啟資源包資料夾

packs-open-packs-title = 開啟 resourcepacks 資料夾

packs-open-shaders = 開啟「Shader Packs」資料夾

packs-open-shaders-title = 開啟 shaderpacks 資料夾

packs-download = 下載

packs-download-title = 將選定的套件下載至「packs」資料夾中

packs-downloaded = 已下載 { $name }。

packs-delete-confirm-title = 要刪除此套件嗎？

packs-delete-confirm = 永久從 packs 資料夾中移除 { $name }。

packs-fonts-confirm-title = 資源包中包含字型

packs-fonts-confirm =
    { $name } contains { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.

packs-fonts-confirm-action = 仍要匯入

packs-fonts-cancelled = 匯入已取消：{ $name } 包含字型，因此未被複製。

screenshots-copy-image = 複製圖片

screenshots-copy-path = 複製路徑

screenshots-copied-image = 圖片已複製到剪貼簿。

screenshots-copied-path = 路徑已複製到剪貼簿。

screenshots-open-folder = 開啟資料夾

screenshots-copy-image-error = 螢幕截圖尚未載入。

screenshots-preview-unavailable = 無法預覽

logs-copy-log = 複製日誌

logs-copied-log = 日誌已複製到剪貼簿。

logs-empty-content = (日誌檔案為空)

logs-select-hint = 選取一個日誌或當機報告，以檢視其內容。

screenshots-delete-confirm-title = 要刪除這張螢幕截圖嗎？

screenshots-delete-confirm = 永久從「screenshots」資料夾中移除 { $name }。

screenshots-deleted = 截圖已刪除。

edit-screenshots-title = 螢幕截圖

edit-screenshots-desc = minecraft/screenshots 目錄中的所有 PNG 檔案，按最新到最舊的順序排列。

edit-screenshots-loading = 正在載入螢幕截圖…

edit-screenshots-empty = 目前尚無螢幕截圖 — 請在遊戲中按下 F2 鍵來擷取螢幕截圖。

edit-open-screenshots = 開啟「螢幕截圖」資料夾

edit-open-screenshots-title = 開啟「螢幕截圖」資料夾

edit-logs-title = 日誌

edit-logs-desc = 位於 minecraft/logs 目錄中的日誌檔案，以最新者為先。即時遊戲輸出會顯示在控制台抽屜中。

edit-logs-loading = 載入日誌…

edit-logs-empty = 目前尚無日誌檔案 — 日誌會在首次啟動後出現。

edit-open-log-title = 開啟此日誌檔案

edit-open-console = 開啟控制台

edit-open-logs = 開啟「Log」資料夾

edit-open-logs-title = 開啟日誌資料夾

edit-open-crash-reports = 事故報告

edit-open-crash-reports-title = 開啟 crash-reports 資料夾

edit-settings-title = 實例設定

edit-settings-desc = 此執行個體的磁碟佈局。

edit-name = 實例名稱

edit-name-desc = 網格和上下文面板中顯示的名稱；資料夾 ID 則保持不變。

edit-game-folder = 遊戲資料夾：{ $path }

edit-mods-folder = Mods 資料夾：{ $path }

edit-icon-title = 實例圖示

edit-icon-desc = 選擇一個套裝啟動器圖示、Twemoji 或自訂圖片。

edit-change-icon = 變更圖示…

edit-export-title = 匯出

edit-export-desc = .zip 檔案會原封不動地保留所有檔案。而 .twpack 則是一個包含模組、設定檔、資源包及著色器包的 7z 壓縮檔——日誌、當機報告及原生檔案則不會被包含在內。

edit-export-zip = 匯出 .zip 檔案

edit-export-twpack = 匯出 .twpack

edit-cleanroom-title = 警告（進階使用者）

edit-cleanroom-body = CleanroomMC 運行於 1.12.2 版本，並需搭配現代版 Java（21 以上）。除非您了解其運作原理，否則請勿使用——該版本容易發生當機，且僅有部分 Forge 模組支援此版本。

edit-future = 重新命名、載入器切換以及按實例覆寫 Java 程式碼的功能將於後續的里程碑版本中推出；請使用上下文面板來管理群組與副本。

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.

edit-assist-install = 安裝推薦的無障礙模組

edit-assist-installing = 安裝…

edit-assist-installed = 已安裝無障礙模組。

## New instance wizard

wizard-type-releases = 新聞稿

wizard-type-snapshots = 快照

wizard-type-betas = Betas

wizard-type-alphas = 阿爾法族

wizard-type-experiments = 實驗

wizard-loader-none = 無

wizard-choose-icon = 選擇一個實例圖示

wizard-change = 變更

wizard-icon = 圖示

wizard-instance-name-version = 實例名稱 ({ $version })

wizard-instance-name = 實例名稱

wizard-group = 群組

wizard-no-group = 無群組

wizard-loading-versions = 正在載入版本清單…

wizard-retry = 重試

wizard-type-release = 發布

wizard-type-snapshot = 快照

wizard-type-beta = Beta

wizard-type-alpha = Alpha

wizard-type-experiment = 實驗

wizard-version = 版本

wizard-released = 已發行

wizard-type = 類型

wizard-latest = 最新

wizard-no-versions = 沒有任何版本符合此篩選條件。

wizard-search = 搜尋版本…

wizard-shown = 顯示 { $count }

wizard-types = 類型

wizard-mod-loader = 模組載入器

wizard-unsupported = 此模組載入器目前尚未受支援。

wizard-no-loader = 尚未選取任何模組載入器。

wizard-horizon-note = 原生 Rust 引擎：無需 Java 即可啟動原版世界，並使用經過驗證的資源商店。首次啟動前，請先在「設定」>「Horizon 引擎」中設定 Horizon 二進位檔路徑。

wizard-cleanroom-title = 警告（進階使用者）

wizard-cleanroom-body = CleanroomMC 運行於 1.12.2 版本，並需搭配現代版 Java（21 以上）。除非您了解其運作原理，否則請勿使用——該版本容易發生當機，且僅有部分 Forge 模組支援此版本。

wizard-cleanroom-version = Cleanroom 僅支援《Minecraft》1.12.2 版本 — 請選擇該版本以繼續。

wizard-legacy-warning = Legacy Fabric 適用於《Minecraft》{ $version } 及更早版本；較新版本應使用標準版 Fabric。

wizard-legacy-recommended = 《Minecraft》{ $version } 的問世時間早於現代版 Fabric — 建議為其使用「Legacy Fabric」作為載入器。

wizard-blind-notice = 「盲人模式」注意事項：原版《Minecraft》內建的「敘述者」（Narrator）功能缺乏 3D 世界導航與方塊檢視功能。我們強烈建議您選用搭載「Minecraft Access」功能的 Fabric 或 Quilt。

wizard-a11y-mods = 輔助功能模組

wizard-a11y-installed = 在實例建立完成後立即安裝。

wizard-a11y-qfapi = 依賴項是透過 QFAPI 來解析的。

wizard-loader-version = 載入器版本

wizard-loading-builds = 正在載入建置…

wizard-build-placeholder = 版本（若為空，則表示最新穩定版）

wizard-build-unavailable = 無法取得建置清單 — 請輸入版本號。

wizard-latest-stable = 最新穩定版

wizard-unstable = (不穩定)

wizard-help = 幫助

wizard-help-title = 開啟專案的 README 檔案

wizard-selected = 精選《Minecraft》 { $version }

wizard-pick = 請選擇一個版本以繼續

wizard-create-title = 建立實例

wizard-creating = 建立…

wizard-warning-icon = 已建立實例，但無法套用圖示：{ $error }

wizard-warning-group = 已建立實例，但無法設定群組：{ $error }

wizard-warning-group-append = 無法建立該群組：{ $error }

wizard-warning-mod = 已建立實例，但無法安裝 { $mod }：{ $error }

wizard-warning-mod-append = { $mod } 無法安裝：{ $error }

wizard-platforms-aria = 實例來源

wizard-custom = 自訂

wizard-import = 匯入

wizard-import-title = 匯入實例存檔

wizard-import-filter = 實例存檔

wizard-import-note = 檢視 Prism/MultiMC 或 CurseForge 的 .zip 檔案，或是 .mrpack / .twpack 檔案，然後選擇實例名稱和群組。

wizard-import-url = 存檔路徑或網址

wizard-import-inspect = 檢查

wizard-import-inspecting = 檢視…

wizard-import-browse = 瀏覽…

wizard-import-source-required = 請先選擇一個檔案庫，或貼上一個網址。

wizard-import-preview-hint = 檢視檔案以預覽其格式、《Minecraft》版本及模組載入器。

wizard-import-format-prism = Prism / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = 莫德林特

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = 香草

wizard-import-loader-fabric = 布料

wizard-import-loader-quilt = 拼布被

wizard-import-loader-forge = Forge

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = 傳統布料

wizard-import-loader-cleanroom = 無塵室

wizard-import-loader-horizon = 地平線

wizard-import-entries = { $count } 檔案

wizard-import-overrides = { $count } 覆寫

wizard-import-missing-title = 需要手動下載的模組

wizard-import-missing-hint = 尚未設定 CurseForge API 金鑰，或是作者封鎖了第三方下載。請在瀏覽器中開啟每個專案，並將 JAR 檔案放置於實例的 mods 資料夾中。

wizard-import-open-mod = 開啟專案 { $id }

wizard-import-required = 必填

wizard-import-success = 已匯入「{ $name }」。

wizard-import-missing-status = { $count } 模組仍需手動下載。

wizard-import-finish = 完成

wizard-import-install = 匯入實例

wizard-import-installing = 導入…

wizard-coming-soon = 即將推出

wizard-soon = 很快

wizard-refresh = 重新整理

wizard-refresh-versions-title = 重新載入《Minecraft》版本清單

wizard-refresh-loaders-title = 重新載入模組載入器的建置檔

wizard-loader-none-label = 無

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horizon（Rust）

wizard-unsupported-short = 不支援

assist-minecraft-access-hint = 核心：螢幕閱讀器與 3D 空間導航

assist-sound-physics-hint = 可選：空間聲學與定向回聲

assist-echosight-hint = 定向聲源雷達與優先顯示字幕

assist-subtitles-hint = 遊戲內方向性字幕標記

assist-visible-sound-hint = 遊戲內方塊／實體音效亮點

assist-soundsight-hint = 視覺威脅圈與強化字幕

## Modrinth browser

modrinth-title = 瀏覽與下載模組

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }

modrinth-categories = 分類

modrinth-sort = 排序

modrinth-sort-relevance = 相關性

modrinth-sort-downloads = 下載次數最多

modrinth-sort-updated = 最近更新

modrinth-sort-newest = 最新

modrinth-search = 搜尋 Modrinth 模組…

browser-search-modrinth-mod = 搜尋 Modrinth 模組…

browser-search-modrinth-resourcepack = 搜尋 Modrinth 資源包…

browser-search-modrinth-shader = 搜尋 Modrinth 著色器…

browser-search-curseforge-mod = 在 CurseForge 上搜尋模組…

browser-search-curseforge-resourcepack = 搜尋 CurseForge 資源包…

browser-search-curseforge-shader = 搜尋 CurseForge 著色器…

modrinth-searching = 搜尋 Modrinth…

modrinth-type-to-search = 輸入文字進行搜尋。

modrinth-no-results = MC 的模組 { $version }{ $loader } 均與 “{ $query }” 不匹配。

modrinth-installed = 已安裝

modrinth-queued = 已排入佇列

modrinth-by = 作者：{ $author } · 下載次數：{ $downloads }

modrinth-by-author = 作者：{ $author }

modrinth-download-count = { $downloads } 次下載

modrinth-unknown-author = 未知

modrinth-select = 選擇一個模組以檢視其內容。

modrinth-version = 版本

modrinth-loading-versions = 正在載入版本…

modrinth-latest = 最新 ({ $version })

modrinth-latest-compatible = 最新相容版本

modrinth-no-mods = 未選取任何模組

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } 已選取

modrinth-clear = 清除

modrinth-review = 檢視並確認…

modrinth-review-title = 將所有排入佇列的模組及其所需的依賴項分階段處理，以供確認

modrinth-filters = 篩選器

modrinth-selected-version = 精選版本

modrinth-select-for-download = 點選以下載

modrinth-remove-from-queue = 從佇列中移除

curseforge-key-required = CurseForge 搜尋功能需要您的個人 API 金鑰。

curseforge-key-hint = 請在「設定」→「API 金鑰」中新增，或手動安裝模組：在瀏覽器中下載 .jar 檔案，然後在「模組」分頁中點選「新增」。

curseforge-install = 安裝

curseforge-installed = 已安裝 { $name }。

curseforge-imported = 將 { $name } 導入 mods 資料夾中。

curseforge-blocked = 下載受阻

curseforge-fallback-title = 需手動下載

curseforge-fallback-desc = { $name } 因被禁止直接分發，因此啟動程式無法下載該檔案。請在瀏覽器中開啟該連結進行下載，然後匯入下載的 .jar 檔案。

curseforge-open-browser = 在瀏覽器中開啟

curseforge-import-jar = 匯入已下載的 .jar 檔案…

modrinth-category-optimization = 優化

modrinth-category-utility = 實用性

modrinth-category-library = 圖書館

modrinth-category-worldgen = 世界生成

modrinth-category-accessibility = 無障礙功能

modrinth-category-technology = 科技

modrinth-category-adventure = 冒險

modrinth-category-decoration = 裝飾

modrinth-category-mobs = 怪物

modrinth-category-equipment = 設備

modrinth-category-food = 食物

modrinth-category-storage = 儲存

modrinth-category-transportation = 交通

modrinth-category-game-mechanics = 遊戲機制

## Mod download review

review-title = 確認下載

review-desc = 您即將下載以下模組——僅會下載標有勾選符號的列。

review-resolving = 解析模組及其依賴關係…

review-mod = Mod

review-version = 版本

review-file = 檔案

review-source = 來源

review-size = 尺寸

review-required-by = 由 { $mods } 規定

review-already-installed = 已安裝

review-selection = 您的選擇

review-advisory = 已跳過：{ $note }

review-empty = 佇列為空。

review-downloading =
    Downloading { $count } { $count ->
        [one] file
       *[other] files
    }…

review-will-download = 將下載 { $selected } 筆資料，共計 { $total } 筆

review-back = 返回

review-confirm = 確認並下載

review-confirm-button = 下載《… 》

review-confirm-title = 將所有已勾選的檔案（經 SHA-1 驗證）下載至此實例的 mods 資料夾中

review-downloaded =
    Downloaded { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = 下載失敗：{ $error }

## Pack install modals

install-title = 安裝模組包

install-reading = 閱讀資料包…

install-instance-name = 實例名稱

install-busy = 安裝…

install-confirm = 安裝模組包

install-title-attr = 將套件的下載內容與覆寫內容分階段整合至一個新的實例中

install-files = { $count } 檔案

install-downloaded-title = 已下載 { $downloads }，已解壓縮 { $overrides } 中的覆寫檔案

install-vanilla = 香草

install-latest-stable = (最新穩定版)

twpack-title = 匯入 .twpack

twpack-reading = 閱讀資料包…

twpack-desc = 此套件包含模組、設定檔、資源包及著色器包——絕不包含日誌、當機報告或原生檔案。每個壓縮檔的路徑在解壓縮前都會經過驗證。

twpack-import-busy = 導入…

twpack-import = 匯入 .twpack

twpack-import-title = 驗證每個壓縮檔路徑，然後解壓縮至新實例中

twpack-entries = { $count } 筆記錄

## Icon picker

icons-title = 實例圖示

icons-close = 關閉

icons-close-aria = 關閉圖示選擇器

icons-sources-aria = 圖示來源

icons-tab-prism = Prism / Freesm

icons-tab-legacy = 經典 (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = 自訂圖片…

icons-choose-aria = 選擇一個實例圖示

icons-custom-desc = 從磁碟中選擇一個 PNG、JPG、SVG、WEBP 或 ICO 檔案。該檔案會被複製到實例目錄中，因此該實例仍能保持自包含的狀態。

icons-copying = 複製…

icons-choose-file = 選擇檔案…

## Accent picker

accent-builtin = 內建

accent-preset-title = { $name } 重音

accent-preset-aria = { $name } 強調色

accent-custom = 自訂點綴色

accent-hex = 裝飾色十六進位數值

accent-invalid = 無效的十六進位數

accent-live = 即時預覽

## 3D skin viewer

skin-3d-unavailable = 無法顯示 3D 預覽

skin-outer-toggle = 切換帽子／外套的外層

skin-outer = 外層：{ $state }

## Servers

servers-title = 伺服器與 P2P

servers-new = 新伺服器

servers-scanning = 正在掃描伺服器…

servers-empty-title = 目前尚無本地伺服器

servers-empty-body = 使用精靈建立一個——Vanilla、Paper、Purpur、Fabric 或 Rust 原生的 PumpkinMC。

server-state-running = 跑步

server-state-starting = 開始

server-state-stopping = 停止

server-state-stopped = 停止

server-connect = Minekube Connect

server-tunnel-active = 隧道已啟用

server-waiting-endpoint = 正在等待端點…

server-offline = 離線

server-copy-share = 複製並分享連結

server-start-tunnel = 開始啟動隧道

server-reinstall-connect = (重新)安裝 Connect 外掛程式

server-offline-notice = 離線伺服器公告：當 online-mode=false 時，任何人皆可使用任意使用者名稱連線，或偽造管理員 UUID。

server-install-authme = 安裝 AuthMeReloaded（建議用於離線伺服器）

server-graceful-stop = 優雅停機

server-start = 開始

server-restart = 重新啟動

server-open-folder = 開啟資料夾

server-edit-properties = 編輯屬性

server-delete = 刪除

server-no-output = 目前尚無輸出 — 請啟動伺服器。

server-console-running = 控制台指令…

server-console-stopped = 請先啟動伺服器

server-props-aria = 編輯伺服器屬性

server-props-title = server.properties — { $id }

server-props-saved = 已儲存設定 — 請重新啟動伺服器以套用設定。

server-action-failed = 伺服器操作失敗

server-save-failed = 儲存失敗

server-authme-installed = 已將 AuthMeReloaded 安裝至 plugins/ 目錄中。

server-connect-installed = 已將 Minekube Connect 外掛安裝至 plugins/ 目錄中。

server-share-copied = 已複製分享連結 — 快傳給你的朋友吧！

server-share-copy-failed = 複製失敗 — 請手動選取該地址。

server-delete-title = 刪除伺服器？

server-delete-message = 這會刪除伺服器目錄及其中的所有檔案。

server-created = 已建立伺服器 { $name }。

server-orphaned-badge = 《孤兒》（正在播出）

server-kill-orphaned = 終止孤立進程

server-connect-status-disabled = 已停用

server-connect-instructions = 當伺服器正在運行時，朋友可透過分享的網址透過網際網路加入——無需進行端口轉發。該網址的格式類似於 yourname.connect.minekube.net。

server-connect-enable = 啟用 Connect

server-connect-disable = 停用「Connect」

server-connect-install = 安裝外掛程式

server-connect-remove = 解除連線

server-connect-enabled-toast = 已啟用 Minekube Connect — 此外掛程式將於下次伺服器啟動時安裝。

server-connect-disabled-toast = Minekube Connect 已停用。

server-connect-removed = 已移除 Minekube Connect 外掛程式。
# server control panel

servers-manage = 管理

server-tab-console = 主機

server-tab-files = 檔案

server-tab-properties = 屬性

server-tab-startup = 新創公司

server-tab-backups = 備份

server-tab-network = 網路

server-metric-cpu = CPU

server-metric-memory = 記憶

server-metric-disk = 磁碟

server-metric-uptime = 正常運作時間

server-metric-state = 州

server-metric-disk-hint = 伺服器資料夾的總大小。

server-address-label = 伺服器位址

server-address-copied = 已複製伺服器地址。

server-copy-address = 複製伺服器地址

server-props-native-hint = 原生伺服器會將其連接埠儲存於 Pumpkin.toml 中——此處僅套用「server-port」設定。

server-startup-preview = 啟動指令

server-startup-memory-min = 最小記憶體 (MiB)

server-startup-memory-max = 最大記憶體 (MiB)

server-startup-port = 港口

server-startup-jvm-flags = 自訂 JVM 參數

server-startup-jvm-hint = 以空格分隔；插入於記憶體標誌之前。

server-startup-java = Java 執行環境

server-startup-java-hint = 若未指定，系統將為伺服器版本選擇最佳的自動偵測執行環境。

server-startup-eula = 自動接受最終使用者授權合約 (EULA)

server-startup-eula-hint = 啟動時會寫入 eula=true；若設為 off，則會將接受狀態維持為待處理，直到您編輯 eula.txt 檔案為止。

server-startup-running-block = 在編輯伺服器的啟動設定之前，請先停止伺服器。

server-startup-saved = 已儲存啟動設定 — 將於下次啟動時套用。

server-files-name = 姓名

server-files-size = 尺寸

server-files-modified = 已修改

server-files-new-folder = 新資料夾

server-files-folder-name = 資料夾名稱

server-files-folder-created = 資料夾已建立。

server-files-upload = 上傳檔案

server-files-uploaded = { $count } 已上傳檔案。

server-files-archive = 已選取的存檔

server-files-archived = 已歸檔至 { $name }

server-files-delete-selected = 刪除選取項目

server-files-delete-confirm = 刪除 { $count } 已選中的項目嗎？

server-files-deleted = { $count } 已刪除 1 項。

server-files-not-editable = 此處僅可編輯文字設定檔 — 若要處理其他檔案，請使用「開啟資料夾」。

server-files-empty = 此資料夾為空。

server-files-editor-title = 文字編輯器

server-files-unsaved = 未儲存的變更

server-files-discard = 刪除

server-files-saved = 檔案已儲存。

server-backups-desc = 備份會將「world」和「identity」的設定檔壓縮並存入伺服器的備份資料夾中。

server-backups-create = 建立備份

server-backups-created = 建立於

server-backups-created-toast = 備份已建立。

server-backups-empty = 目前尚未建立備份。

server-backups-restore = 還原備份？

server-backups-restore-confirm = 是否要將 { $name } 還原至當前伺服器檔案？

server-backups-restored = 備份已還原 — 請重新啟動伺服器以套用設定。

server-backups-delete-confirm = 刪除 { $name }？

server-network-connect-desc = Minekube Connect 會為此伺服器指派一個公開共享位址。請在建立精靈中啟用此功能。

## New server wizard

newserver-title = 新伺服器

newserver-aria = 新伺服器

newserver-step1 = 選擇伺服器軟體。

newserver-checking = 檢查可用版本…

newserver-cpu = 主機 CPU 目標：{ $target } — 原生建置會與其配對（{ $label }）。

newserver-step2 = 請選擇 { $software } 的版本。

newserver-fetching = 正在擷取版本…

newserver-step3 = 名稱、連接埠和記憶體。

newserver-name = 伺服器名稱

newserver-name-placeholder = 我的伺服器

newserver-port = 港口

newserver-memory = 記憶體：{ $min }-{ $max } MiB

newserver-max-below-min = 最大記憶體低於最小值 — 跳過該標記。

newserver-step4 = 誰可以連線到伺服器？

newserver-local = 僅限本地

newserver-local-desc = 區域網路 (LAN) 和 localhost — 無隧道。

newserver-connect = 啟用 Minekube Connect 隧道

newserver-connect-desc = 朋友們無需進行端口轉發，即可透過網際網路加入（connect.minekube.com）。

newserver-offline = 離線模式 (online-mode=false)

newserver-offline-desc = 允許使用破解版／第三方客戶端。TwilightMC 建議這些伺服器使用 AuthMeReloaded。

newserver-offline-warning = 離線伺服器注意事項：當 online-mode=false 時，任何人都能使用任意使用者名稱連線，或偽造管理員 UUID。之後您可以透過伺服器卡片，一鍵安裝 AuthMeReloaded。

newserver-create = 建立伺服器

newserver-creating = 建立…

newserver-next-networking = 下一節：網路連線

newserver-next = 下一頁

newserver-back = 返回

software-paper-note = 高效能 Bukkit 伺服器

software-purpur-note = 紙製叉子，具備最高程度的可配置性

software-vanilla-note = Mojang 官方伺服器

software-fabric-note = 輕量級模組載入器

software-pumpkin-note = 多執行緒原生伺服器

software-velocity-note = 現代代理（無世界）

software-forge-note = 模組載入器 — 自動安裝程式

software-neoforge-note = 模組載入器、自動安裝程式

software-steel-note = 原生伺服器、自動下載

## BareBones gate

barebones-title = 需要 BareBones 範本

barebones-aria = 需要 BareBones 範本

barebones-message = CleanroomMC 需要 BareBones Template (Cleanroom) 的模組（Fugue、MixinBooter、ConfigAnytime、Scalar Legacy），才能安全地啟動 1.12.2 版本。

barebones-install = 從 Modrinth 安裝核心模組 — 無需密鑰

barebones-install-note = Fugue、MixinBooter、ConfigAnytime 適用於 1.12.2（Forge 版）

barebones-import = 匯入已下載的 .zip 檔案…

barebones-import-note = CurseForge 套件 ZIP 檔（manifest.json + overrides/）

barebones-open = 在 CurseForge 上開啟 BareBones 範本

barebones-open-note = 請從該處下載 ZIP 檔案，然後將其匯入上方

barebones-scalar = 《Scalar Legacy》僅限於 CurseForge：一鍵安裝功能已涵蓋其餘三項，若未安裝該模組，仍可通過關卡。

barebones-close = 關閉

barebones-launch = 發布 1.12.2

barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = 《Scalar Legacy》僅限於 CurseForge 平台，因此被跳過——即使不包含它，也已滿足解鎖條件。若您也想要該模組，請導入完整的 BareBones zip 檔案。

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

barebones-import-filter = CurseForge 模組包

barebones-import-title = 匯入 CurseForge 模組包 ZIP 檔案

## Install prompts

install-modpack-title = 安裝模組包

install-modpack-drop = 請將 .mrpack 或 .twpack 檔案放至此處

install-modpack-or-paste = 或將其路徑／網址貼在下方

install-modpack-placeholder = C:\downloads\pack.mrpack  |  https://modrinth.com/…

install-modpack-installing = 安裝…

install-modpack-install = 安裝 .mrpack

delete-title = 刪除實例

delete-body = 刪除 { $name } 及其所有遊戲檔案嗎？

delete-move-trash = 移至垃圾桶

delete-move-trash-title = 將該資料夾移至實例根目錄旁的 .twilight-trash 目錄中

delete-permanently = 永久刪除

delete-permanently-title = 永久刪除此實例目錄

prompt-rename-title = 重新命名執行個體

prompt-rename-message = 為 { $name } 選擇一個新的顯示名稱。

prompt-rename-placeholder = 實例名稱

prompt-rename-confirm = 重新命名

dialog-export-instance = 匯出實例

dialog-export-twpack = 將實例匯出為 .twpack 檔案

dialog-export-zip = 將實例匯出為 .zip 檔案

filter-zip-archive = ZIP 壓縮檔

filter-twilight-pack = 《暮光之城》套裝

filter-images = 圖片

filter-mods = 模組

edit-add-mods-title = 新增模組

dev-warning-banner = 不支援 / 開發者模式：未簽名的開發者版本、HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 以及 --developer-single-player 均不被支援，可能會導致遊戲世界損毀或存檔損壞。

dev-copy-command-unredacted = 複製未經刪節的發射指令（包含標記）

dev-copied-command-unredacted = 已複製未經刪節的發射指令——請保密。

dev-unredacted-warning = 此指令包含即時連線憑證。請僅在進行本地端除錯時複製此指令，切勿與他人分享。

dev-provenance = 來源

settings-dev-horizon = Horizon 開發者標誌

settings-dev-horizon-desc = 這些參數僅影響 Horizon（原生 Rust）的啟動，且僅在啟用「開發者模式」時才會被注入。

settings-dev-horizon-offline = 將 HORIZON_LAUNCHER_DEVELOPER_OFFLINE 設為 1（從原始碼編譯／未簽名）

settings-dev-horizon-single-player = 傳入參數 --developer-single-player

settings-dev-horizon-allow-unsigned = 允許未簽名或從原始碼本地編譯的 Horizon 二進位檔

settings-dev-rss = 啟動程式 RSS

settings-dev-cas-blobs = CAS 斑點

settings-dev-cas-size = CAS 編號

settings-dev-last-launch = 最後的發射階段

settings-dev-phase-preflight = 印前檢查

settings-dev-phase-assets = 資產

settings-dev-phase-natives = 原住民

settings-dev-phase-spawn = Spawn

settings-dev-phase-total = 總計

settings-dev-ms = { $value } ms

settings-dev-no-launch = 目前尚未測量到任何發射。

settings-dev-history = 開發者發布歷史

settings-dev-history-desc = 在開發者模式下執行的啟動作業之有限來源記錄。

settings-dev-history-clear = 清除歷史紀錄

settings-dev-history-clear-confirm = 清除所有已記錄的開發者啟動紀錄嗎？

settings-dev-history-cleared = 開發者發行紀錄已清除。

settings-dev-history-empty = 未記錄任何開發者發佈。

settings-dev-history-flags = 國旗

settings-dev-config-redacted = 敏感的金鑰和憑證會自動被遮蔽。

dev-mode-tap-hint = 請再點擊 { $remaining } 數次，以開啟開發者模式。

dev-mode-disabled = 開發者模式已停用。

dev-mode-active = 開發者模式

dev-mode-badge = 開發者

settings-dev-master = 啟用應用程式開發者模式

settings-dev-master-desc = 用於診斷、除錯標記及 Horizon 開發者來源資訊的主開關。關閉此開關後，所有開發工具將立即隱藏。

about-brand-title = TwilightMC { $channel } v{ $version }

about-workspace = 工作區 v{ $version }

about-host = 主機 { $os } / { $arch }

about-updates-title = 最新消息

about-updates-desc = 是否更新完全由您決定：TwilightMC 絕不會在後台查詢伺服器狀態，也不會未經您點擊就安裝任何內容。

about-updates-deferred = 一個手動操作且能識別通道的「檢查更新」按鈕已列入 Beta 版之前的開發藍圖中。在此之前，請透過發行版本頁面查看標籤和校驗和。

about-update-channel = 更新頻道

about-update-check = 檢查是否有更新

about-update-checking = 查看 GitHub Releases…

about-update-current = 當前版本：{ $version }

about-update-latest = { $channel } 的最新消息：{ $tag }

about-update-newer = 已有較新版本可供下載。

about-update-current-ok = 您已收看本頻道的最新內容。

about-update-open = 開啟發布頁面

about-update-notes = 發行說明

about-update-error = 更新檢查失敗：{ $error }

about-update-checksums = 在執行任何已下載的建置檔之前，請先驗證 checksums.sha256 檔案。

about-channels-title = 頻道概覽

about-channel-stable = 穩定

about-channel-stable-desc = 獲得完整支援的版本；錯誤修正僅會套用至最新的穩定版次要版本。

about-channel-star = 星（貝塔）

about-channel-star-desc = 從 beta 分支開始凍結功能開發；此後僅會納入錯誤修正與細節優化。

about-channel-bolide = 博利德（Alpha）

about-channel-bolide-desc = 快速更新的預覽版本；各版本之間的格式和參數可能有所變更。

about-channel-snapshot = 快照

about-channel-snapshot-desc = 從主分支進行滾動建置，每次提交都會更新；從不進行修補。

about-ecosystem-title = 生態系統與支援

about-link-issues = 回報錯誤

about-link-crowdin = Crowdin 翻譯

about-link-cas = twilight-cas 在 crates.io 上

about-link-discord = Discord 社群

about-support-title = 自願性支援

about-support-desc = TwilightMC 完全免費、無廣告且不收集使用數據：絕不販售任何裝飾性道具。Ko-fi 捐款屬自願性質，所得將用於支付未來的程式碼簽章費用。

about-security-title = 安全性與授權

about-security-desc = 二進位檔為無符號型。執行前，請根據 checksums.sha256 驗證下載檔案，並透過公開的 GitHub Actions 工作流程重新建置這些檔案。

about-license-desc = 多層級授權：實用程式 Crate（包括 twilight-cas）採用 Apache-2.0 授權；啟動器與應用程式 Crate 則採用 AGPL-3.0 或更新版本授權。

about-credits-desc = 致謝：Prism Launcher、FreesmLauncher、Modrinth、Horizon、Catppuccin 以及 Twitter Twemoji（CC-BY 4.0）；感謝 cheryy_on_top 和 mimoji 提供關於視障／聽障無障礙功能的靈感。

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = 自動下載 Java

settings-java-autodownload-desc = 從官方供應商處下載經過驗證的 JDK/JRE，並將其存入已設定的 Java 執行環境資料夾中。解壓縮前會先驗證已公布的校驗和。

java-download-major = Java 版本

java-download-action = 下載與安裝

java-download-working = 下載 Java { $major }。

java-download-done = 已安裝 Java { $major }：{ $path }

java-download-error = 下載失敗：{ $error }

## Launcher Home

settings-crash-title = 匿名事故報告

settings-crash-desc = 預設為關閉狀態。系統不會在背景中收集或傳送任何資料。發生當機時，系統會開啟一份經過遮蔽處理的報告預覽，由您決定是要複製該報告、建立問題單，還是直接傳送出去。

settings-crash-enabled = 啟用當機報告預覽功能

settings-crash-prompt = 在傳送當機報告前請先詢問

settings-crash-endpoint = 回報終點

settings-crash-endpoint-hint = 「傳送」按鈕所使用的可選 HTTPS 端點。

settings-crash-saved = 已儲存當機報告設定。

crash-title = 當機報告（已匿名化）

crash-warning = 請仔細檢查以下每一行。除非您點擊「傳送」，否則任何內容都不会被發送出去。

crash-no-endpoint = 未設定終點 — 請複製報告或改為建立問題。

crash-disable = 別再問了

crash-copy = 複製報告

crash-copied = 已複製到剪貼簿。

crash-issues = 開啟問題追蹤系統

crash-send = 傳送報告

## Developer debug protocol

crash-sending = 發送…

crash-sent = 報告已發送。

crash-error = 傳送失敗：{ $error }

crash-close = 關閉

header-back-home = 返回首頁

nav-back-home-title = 返回首頁

client-oneclient-attribution = 由 Polyfrost 製作的社群模組包 • 透過 Modrinth 取得

client-oneclient-attribution-polyfrost = 由 Polyfrost 製作的社群模組包 • 取自 Polyfrost CDN

client-oneclient-mc-version = 《Minecraft》版本

client-oneclient-fetching = 擷取 OneClient 版本…

client-oneclient-fetching-detail = 閱讀 Modrinth 出版的簽名版目錄

client-oneclient-refresh = 重新整理 OneClient 目錄

client-oneclient-empty = 目前沒有任何 OneClient 版本可用。

client-oneclient-install = 安裝與啟動

client-oneclient-installing = 安裝…

client-oneclient-update = 更新與上線

client-oneclient-installed = 已安裝 { $name }

client-twilightmc-client-title = TwilightMC 客戶端模組包

client-twilightmc-client-desc = 官方 Vanilla+ 優化與 HUD 套件

client-twilightmc-client-coming-soon = 即將推出

## Accounts

settings-wallpaper = 壁紙

settings-wallpaper-desc = 在啟動器後方顯示背景：選擇內建場景或使用您自己的圖片。

settings-wallpaper-none = 沒有壁紙

settings-wallpaper-custom = 自訂圖片

settings-wallpaper-choose-image = 選擇圖片

settings-wallpaper-remove = 移除壁紙

settings-wallpaper-dim = 疊加強度

settings-wallpaper-blur = Blur

settings-wallpaper-preset-aurora = 奧羅拉

settings-wallpaper-preset-dusk = 黃昏

settings-wallpaper-preset-ocean = 海洋

settings-wallpaper-preset-forest = 森林

settings-emoji-pack = 表情符號包

settings-emoji-pack-desc = 啟動器中所有表情符號所使用的圖形素材。若缺少特定圖形，則會回退至 Twemoji。

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter 圖像 · 預設樣式

emoji-pack-noto = 能登色彩表情符號

emoji-pack-hint-noto = Google 藝術作品 · 平面色彩

emoji-pack-fluent-3d = 流暢 3D

emoji-pack-hint-fluent-3d = 微軟藝術作品 · 亮面 3D

emoji-pack-fluent-color = 流暢色彩

emoji-pack-hint-fluent-color = 微軟藝術作品 · 平面色彩

emoji-pack-fluent-flat = 流暢平房

emoji-pack-hint-fluent-flat = 微軟藝術作品 · 極簡平面風格

emoji-pack-fluent-high-contrast = 流暢高對比

emoji-pack-hint-fluent-high-contrast = 微軟藝術作品 · 強烈對比

cas-stats-reflinks = 相關連結：{ $count }

cas-stats-hardlinks = 硬連結：{ $count }

cas-stats-junctions = 節點：{ $count }

cas-stats-symlinks = 符號連結：{ $count }

cas-stats-copies = 副本：{ $count }

server-tab-overview = 概覽

server-tab-analytics = 分析

server-tab-filesystem = 檔案系統

server-tab-snapshots = 快照

server-tab-schedules = 時間表

server-tab-resources = 資源

server-tab-settings = 設定

server-tab-activity = 活動

server-overview-loader = 載入器

server-overview-software = 軟體

server-overview-version = 版本

server-overview-java = Java 執行環境

server-overview-java-auto = 自動偵測

server-overview-port = 港口

server-overview-disk-of = 來自 { $total }

server-overview-recent = 最新動態

server-overview-no-activity = 目前尚未記錄任何活動。

server-analytics-desc = 在伺服器運行期間提供即時範例；本工作階段的歷史紀錄將予以保留。

server-analytics-cpu = CPU

server-analytics-memory = 記憶體 (MiB)

server-analytics-disk = 磁碟

server-analytics-uptime = 正常運作時間

server-analytics-samples = { $count } 範例

server-analytics-avg = 平均值

server-analytics-peak = 高峰

server-analytics-session = 會話

server-analytics-empty-title = 目前尚無樣本

server-analytics-empty = 啟動伺服器，以收集 CPU、記憶體、磁碟及運行時間的即時樣本。

server-snapshots-desc = 輕量級的 `snapshots/` 特定時間點快照（版本、大小、時間戳記、備註、差異）；與 `backups/` 不同。

server-snapshots-create = 建立快照

server-snapshots-created-toast = 快照已建立。

server-snapshots-empty = 目前尚無快照。

server-snapshots-restore = 還原快照？

server-snapshots-restore-confirm = 是否要將 { $name } 還原至當前伺服器檔案？

server-snapshots-restored = 快照已還原 — 請重新啟動伺服器以套用設定。

server-snapshots-delete-confirm = 刪除 { $name }？

server-schedules-desc = 當伺服器正在運行時，啟動程式會執行的重複性任務。

server-schedules-add = 新增行程

server-schedules-empty = 目前尚無時間表。

server-schedules-action = 動作

server-schedules-command = 傳送主控台指令

server-schedules-snapshot = 建立快照

server-schedules-restart = 重新啟動伺服器

server-schedules-command-label = 主控台指令

server-schedules-interval = 每（秒）

server-schedules-interval-hint = 至少 10 秒。

server-schedules-enabled = 已啟用

server-schedules-run-now = 立即執行

server-schedules-executed = 行程已執行。

server-schedules-created = 已新增時程表。

server-schedules-deleted = 行程已刪除。

server-schedules-needs-command = 請輸入要傳送的控制台指令。

server-schedules-never = 絕不

server-schedules-on = 於

server-schedules-off = 關閉

server-schedules-toggle = 切換此排程

server-schedules-delete-confirm = 刪除 { $action } 排程？

server-schedules-col-action = 動作

server-schedules-col-interval = 間隔

server-schedules-col-last = 最後一跑

server-schedules-col-state = 州

server-schedules-interval-value = { $secs }s

server-schedules-running-only = 排程僅在伺服器運行時才會執行。

server-resources-desc = 視覺化伺服器設定以及已安裝的外掛程式／模組。

server-resources-config = 伺服器設定

server-resources-port = 港口

server-resources-max-players = 最多玩家數

server-resources-motd = 今日精選

server-resources-difficulty = 難度

server-resources-gamemode = 遊戲模式

server-resources-online-mode = 線上模式

server-resources-online-hint = 線上模式會拒絕未經認證的客戶端。若要關閉此功能，需使用 AuthMeReloaded。

server-resources-saved = 設定已儲存 — 請重新啟動伺服器以套用設定。

server-resources-content = 外掛與模組

server-resources-content-empty = 目前尚未安裝任何 .jar 檔案。

server-resources-content-hint = 切換 JAR 檔案以啟用或停用它；匯入實際的 JAR 檔案以新增內容。

server-resources-import = 匯入 .jar 檔案

server-resources-imported = 已匯入 { $count } 個 JAR 檔案。

server-resources-enabled = 已啟用

server-resources-disabled = 已停用

server-resources-folder = 資料夾

server-settings-identity = 伺服器身分

server-settings-name = 伺服器名稱

server-settings-name-hint = 重新命名會移動伺服器資料夾——請先停止伺服器。

server-settings-rename = 重新命名

server-settings-renamed = 伺服器已更名。

server-settings-maintenance = 維護

server-settings-auto-eula = 自動接受最終使用者授權合約 (EULA)

server-settings-auto-eula-hint = 每次啟動時都會寫入 eula=true。

server-settings-orphan-none = 沒有孤立的程序。

server-settings-orphan-clean = 清理孤立節點

server-settings-danger = 危險區域

server-settings-delete-hint = 刪除伺服器目錄及其內的所有檔案。

server-activity-desc = 此伺服器啟動器操作的持久化稽核日誌（最近 200 筆記錄）。

server-activity-empty = 目前尚未記錄任何活動。

server-activity-col-time = 時間

server-activity-col-event = 活動

server-activity-col-detail = 詳細資訊

server-activity-refresh = 重新整理

server-activity-started = 伺服器已啟動

server-activity-stopped = 伺服器已停止運作

server-activity-killed = 伺服器已關閉

server-activity-orphan_cleaned = 孤兒已清理

server-activity-command = 已傳送指令

server-activity-snapshot_created = 已建立快照

server-activity-snapshot_restored = 快照已還原

server-activity-file_modified = 檔案已修改

server-activity-file_uploaded = 檔案已上傳

server-activity-schedule_executed = 日程已執行

server-activity-schedule_failed = 排程失敗

server-activity-renamed = 伺服器已更名

server-activity-eula = EULA 設定已變更

about-link-tangled = 糾結的鏡子（唯讀）

about-credits-emoji = 表情符號圖像來源：Google Noto Emoji（Apache-2.0）、Microsoft Fluent Emoji（MIT）及 Twitter Twemoji（CC-BY 4.0）。

settings-java-autodownload-open = 自動下載 Java...

java-download-vendor = 供應商

java-download-image-type = 包裝類型

nav-home = 首頁

page-home-title = 首頁

page-home-subtitle = 您的圖書館一覽

home-eyebrow = TwilightMC 啟動器

home-welcome = 歡迎回來，{ $name }

home-welcome-guest = 歡迎來到 TwilightMC

home-resume-hint = 您的上次會話：{ $name }

home-resume-empty = 選擇一個實例開始遊玩

home-resume-title = 啟動最近一次執行的執行個體

home-resume = 恢復上次遊玩狀態

home-recent = 重新投入

home-open-library = 開放式圖書館

home-play = 播放

home-open = 開啟

home-open-title = 開啟實例資料夾

home-never-played = 從未玩過

home-playtime-minutes = { $count } 最低遊玩時間

home-playtime-hours = { $count } h 播放

home-no-recent = 目前尚無最近遊玩的實例。請從資料庫中新增一個以開始遊玩。

home-discover = 在 Modrinth 上探索

home-discover-desc = 熱門的社群專案，按需取得。無廣告，無贊助商。

home-filter-mods = 模組

home-filter-modpacks = 模組包

home-discover-loading = 載入專案…

home-discover-offline = 離線 — 無法聯繫到 Modrinth。

home-discover-empty = 目前沒有任何熱門話題。

home-retry = 重試

home-install = 安裝

home-installed = 已安裝 { $name }

home-need-instance = 請先建立一個實例，然後從「Home」安裝模組。

home-view-project = 檢視

home-system = 系統快照

home-servers-card = 伺服器與 P2P

home-servers-card-desc = 管理您的伺服器與對等連線

home-cas-card = 節省了 CAS 空間

home-cas-card-desc = 共享連結儲存庫中的 { $size }

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = 除錯協定

settings-dev-debug-protocol-warning = 僅限開發者模式。這些端點會公開本機啟動器的狀態——請將其綁定至 localhost，並在將其公開至任何地方之前，務必先取得 API 金鑰。

settings-dev-debug-http-plain-warning = 純 HTTP：流量未經加密。

settings-dev-debug-no-auth-warning = 未設定 API 金鑰：所有本地呼叫者均被視為可信。

settings-dev-debug-http-enabled = 啟用 HTTP 除錯端點

settings-dev-debug-protocol-port = 港口

settings-dev-debug-http-tls = 使用 TLS

settings-dev-debug-http-bind = 預設綁定至 127.0.0.1。

settings-dev-debug-mcp-enabled = 啟用 MCP 端點

settings-dev-debug-mcp-port = MCP 連接埠

settings-dev-debug-mcp-bind = 預設綁定至 127.0.0.1。

settings-dev-debug-require-key = 需要 API 金鑰

settings-dev-debug-no-key = 未產生金鑰

settings-dev-debug-generate-key = 產生金鑰

settings-dev-debug-clear-key = 清除

settings-dev-debug-copy-key = 複製

settings-dev-debug-cert = 證書

settings-dev-debug-cert-pending = 尚未產生

settings-dev-debug-copy-cert = 複製路徑

settings-dev-debug-scopes = 讀取範圍

settings-dev-debug-copy-mcp = 複製 MCP 設定

settings-dev-debug-protocol-refresh = 重新整理

settings-dev-debug-protocol-export = 匯出追蹤紀錄

settings-dev-debug-skill-path = 除錯技能

settings-dev-debug-protocol-empty = 目前尚未擷取任何除錯事件。

settings-dev-debug-key-generated = API 金鑰已產生。

settings-dev-debug-copied = 已複製到剪貼簿。

## Packs

packs-delete-title = 移除 { $name }

wizard-modrinth-packs = Modrinth 模組包

wizard-modrinth-search = 搜尋 Modrinth 模組包…

wizard-technic-packs = Technic 模組包

wizard-technic-search = 搜尋 Technic 模組包…

wizard-atlauncher-packs = ATLauncher 模組包

wizard-atlauncher-search = 搜尋 ATLauncher 模組包…

wizard-atlauncher-loading = 正在載入 ATLauncher 模組包…

wizard-atlauncher-empty = 沒有任何 ATLauncher 模組包符合此搜尋條件。

wizard-atlauncher-mc = 《Minecraft》 { $version }

wizard-ftb-title = 餵養野獸

wizard-ftb-import-only = FTB 模組包僅支援匯入。請透過 FTB App 或從 feed-the-beast.com 下載模組包，然後在此處匯入壓縮檔。TwilightMC 並未使用 FTB API 金鑰。

wizard-ftb-import-action = 匯入 FTB 套件

wizard-pack-version = 版本

wizard-pack-install = 安裝

wizard-pack-installing = 安裝…

settings-services-pastebin = Pastebin 服務

settings-services-pastebin-desc = 可選的日誌／當機報告上傳與分享功能。類型、基礎網址和憑證會被儲存；若基礎網址留空，則使用服務預設值。

settings-pastebin-type = 貼上服務類型

settings-pastebin-base-url = 基礎網址

settings-pastebin-token = API 憑證

settings-pastebin-token-placeholder = 可選

settings-services-servers = 服務伺服器

settings-metadata-server = 元資料伺服器

settings-metadata-server-desc = 自訂 Meta v1 基礎網址；留空即採用預設的 Mojang/Prism/Freesm 備援鏈。

settings-assets-server = 資產伺服器

settings-fml-libraries-server = 舊版 FML 函式庫伺服器

settings-fml-libraries-server-desc = 自訂 Legacy Forge/FML 函式庫的基礎網址（適用於 Minecraft 1.5.2 及更早版本）；留空即採用預設值。

settings-user-agent = 使用者代理程式

settings-use-default = 使用預設值

settings-services-api-keys = API 金鑰

settings-msa-client-id = Microsoft 驗證 (MSA 客戶端 ID)

settings-msa-client-id-desc = 自訂覆寫；留空即為內建預設值。

settings-modrinth-token = Modrinth（Modrinth 代幣）

settings-modrinth-token-placeholder = 可選的個人代幣

settings-modrinth-token-desc = 若已進行設定，則透過「授權」附加可選的個人憑證；若為空白，則表示無密鑰。儲存後將不再顯示。

settings-technic-key = Technic（Technic API／平台金鑰）

settings-technic-api-base = Technic API 基礎網址

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus 網址

settings-services-saved = 已儲存的服務。

wizard-curseforge-packs = CurseForge 模組包

wizard-curseforge-search = 在 CurseForge 上搜尋模組包…

wizard-curseforge-keyless = CurseForge 需要一個 API 金鑰，並需啟用整合功能。請至「設定」→「服務」→「API 金鑰」→「CurseForge」進行設定。

wizard-curseforge-manual-fallback = 在瀏覽器中開啟以手動下載

worlds-browse-curseforge = 瀏覽 CurseForge 世界

worlds-curseforge-title = CurseForge 世界

worlds-curseforge-notice = CurseForge 世界需要啟用 CurseForge 功能，並具備 API 金鑰。若某個世界被封鎖而無法分發，請在瀏覽器中開啟該世界，並手動匯入。

worlds-curseforge-install = 安裝

worlds-curseforge-blocked = 禁止發行

worlds-curseforge-installed = 已安裝 CurseForge World。

settings-pastebin-type-custom = 自訂

platform-custom = 自訂

platform-import = 匯入

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = 莫德林特

platform-technic = 技術

loader-none = 無

loader-neoforge = NeoForge

loader-forge = Forge

loader-fabric = 布料

loader-quilt = 拼布被

loader-ornithe = 奧爾尼特

loader-liteloader = LiteLoader

loader-cleanroom = 無塵室

loader-legacy-fabric = 傳統布料

loader-horizon = Horizon（Rust）

browse-search-worlds-curseforge = 搜尋 CurseForge 上的遊戲世界。

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }

browse-worlds-filter = 僅限下載

browse-worlds-no-downloadable = 沒有任何可下載的世界符合此篩選條件。

browse-worlds-searching = 正在搜尋 CurseForge。

browse-worlds-files-loading = 正在載入世界檔案。

browse-worlds-select = 選擇一個世界以進行檢視。

browse-worlds-files-empty = 此世界中未列出任何檔案。

browse-worlds-file-version = 世界檔案

browse-worlds-download-install = 下載並安裝《World》

browse-worlds-installing = 正在安裝 world。

browse-worlds-blocked-fallback = 此作品已禁止發行。請在瀏覽器中開啟其 CurseForge 頁面，以手動方式下載。

browse-worlds-open-page = 開啟 CurseForge 頁面

browse-worlds-file-meta = MC { $versions } - { $date }

browse-worlds-blocked-file = 禁止發行

download-stage-downloading = 正在下載

download-stage-installing = 安裝

download-stage-resolving = 解決

download-stage-extracting = 擷取

edit-components-loader-version = 載入器版本：{ $version }

edit-components-loader-latest = 最新穩定版

edit-loader-title = 變更模組載入器

edit-loader-desc = 更新此實例的元資料。載入器相關檔案會在啟動時下載；目前不會複製任何檔案。

edit-loader-horizon-note = Horizon 是一個原生 Rust 引擎，無法在此處切換。

edit-select-loader = 模組載入器

edit-loader-version = 載入器版本（留空即為最新穩定版）

edit-loader-save = 套用載入器

edit-loader-saving = 申請中。

edit-loader-saved = 模組載入器已更新。

edit-vanilla-title = 未安裝模組載入器

edit-vanilla-desc = Vanilla 和 Horizon 實例無法執行模組。請在「版本元件」中安裝 Fabric、Quilt、Forge、NeoForge 或其他受支援的載入器，然後返回此處新增模組。

edit-vanilla-install = 安裝模組載入器

edit-download-mods-vanilla = 在下載模組之前，請先安裝模組載入器。

edit-show-incompatible = 顯示不相容項目

edit-sort-enabled = 已啟用

edit-sort-name = 姓名

edit-sort-version = 版本

edit-sort-size = 尺寸

edit-sort-modified = 已修改

edit-mods-no-match = 沒有已安裝的模組符合此篩選條件。

edit-mod-actions = 動作

edit-mod-details = 模組詳情

edit-mod-enabled = 已啟用

edit-mod-disabled = 已停用

edit-mod-description-empty = 此模組的元資料中未包含任何描述。

edit-mod-mc-version = 《Minecraft》

edit-mod-filename = 檔案

edit-mod-incompatible-badge = 不相容

edit-mod-incompatible-version = 此模組並非為《Minecraft》{ $version } 所開發。

edit-select-mod-hint = 選取一個模組，以檢視其元資料，並啟用、停用或刪除該模組。

edit-view-configs = 檢視設定

edit-view-configs-title = 開啟實例設定資料夾

mod-show-incompatible = 顯示不相容的項目

mod-incompatible = 不相容

mod-incompatible-title = 版本不相容

mod-incompatible-confirm = 此版本與該實例的《Minecraft》版本或載入器不符。是否仍要安裝？

mod-install-anyway = 仍要安裝
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = 部分模組無法自動下載

curse-blocked-explain = 這些 CurseForge 模組因第三方分發受限或無法解析而被封鎖。請在瀏覽器中下載它們，隨後 TwilightMC 會自動將對應的 JAR 檔案安裝至 minecraft/mods 目錄中。

curse-blocked-mod-name = Mod

curse-blocked-open = 開啟

curse-blocked-open-all = 展開全部

curse-blocked-downloads-watcher = 監控您的「下載」資料夾，以查找符合條件的 .jar 檔案

curse-blocked-watching = 觀看下載狀況

curse-blocked-installed = 已安裝

curse-blocked-still-missing = 仍然下落不明

curse-blocked-exact-url = 確切的下載網址
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Modgrade 提供的安全數據

modgrade-view-page = 在 Modgrade 上查看

modgrade-confirmed-malware = 已確認的惡意軟體

modgrade-warning = 安全警告

modgrade-blocked-download = 下載遭阻擋：已確認此平台存在惡意軟體

modgrade-not-checked = 未勾選

modgrade-offline = 離線模式：使用快取的安全性資料

modgrade-feed-enabled = Modgrade 惡意軟體資料源（離線、零遙測）

modgrade-live-lookup-enabled = Modgrade 即時專案查詢（需主動訂閱）

modgrade-settings-section = Modgrade 安全

settings-instances-source = 實例目錄來源

settings-instances-source-twilightmc = TwilightMC 目錄

settings-instances-source-prism = Prism / MultiMC 目錄

settings-instances-source-freesm = Freesm 目錄

settings-instances-source-auto = 自動（優先使用 Prism/Freesm）

dialog-export-mrpack = 匯出 Modrinth 套件

filter-mrpack = Modrinth 套件 (.mrpack)

edit-export-mrpack = 匯出 .mrpack

settings-unlocked-secrets = 解鎖的秘密

settings-unlocked-secrets-desc = 你所發現的隱藏主題。

settings-secret-theme = 秘密主題

easter-egg-unlocked = 解鎖隱藏主題：{ $name }

badapple-title = 壞蘋果！！

badapple-play = 播放

badapple-pause = 暫停

badapple-reset = 重設

badapple-close = 關閉

badapple-canvas-label = 「壞蘋果」剪影動畫

badapple-note = 一幅向經典致敬的單色剪影作品。未附帶音訊。

theme-preset-christmas-dark = 《聖誕暗夜》

theme-preset-christmas-light = 聖誕燈飾

settings-seasonal-theme = 季節性主題（12 月自動切換為聖誕節）

settings-seasonal-theme-desc = 在十二月期間，會自動切換至「聖誕深色」或「聖誕淺色」模式。

settings-seasonal-enabled = 已啟用季節性主題。

settings-seasonal-disabled = 季節性主題已停用。

settings-december-banner = 現在是十二月——試試「聖誕深色／淺色」吧？

settings-december-apply = 套用聖誕節主題

settings-december-dismiss = 關閉
# Version Components (Prism-style component stack)

vc-loading = 正在載入元件。

vc-filter-placeholder = 篩選元件。

vc-col-name = 姓名

vc-col-version = 版本

vc-col-type = 類型

vc-kind-minecraft = 《Minecraft》

vc-kind-loader = 模組載入器

vc-kind-intermediary = 中介映射

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Jar Mod

vc-kind-custom = 自訂

vc-badge-custom = 自訂

vc-badge-disabled = 已停用

vc-toggle-enabled = 已啟用切換功能

vc-saved = 元件已儲存。

vc-removed = 已移除該元件。

vc-customized = 將元件客製化為本機修補程式。

vc-reverted = 已還原本地修補程式。

vc-version-changed = 版本已設定為 { $version }。

vc-patch-saved = 修補程式已儲存。

vc-added = 已新增元件。

vc-jarmod-added = 已新增 Jar 模組。

vc-install-loader = 安裝載入程式...

vc-change-version = 變更版本...

vc-move-up = 晉升

vc-move-down = 向下移動

vc-remove = 移除

vc-customize = 自訂

vc-revert = 還原

vc-edit-json = 編輯 JSON...

vc-add-empty = 新增空白...

vc-add-jarmod = 新增至 Minecraft.jar...

vc-download-all = 下載全部

vc-reload = 重新載入

vc-apply = 申請

vc-add = 新增

vc-loader-installed = 已安裝 Loader。

vc-loader-note = 在需要時，系統會自動新增對應的中介映射與 LWJGL。

vc-mapping-version = 中間版本（留空即表示與《Minecraft》一致）

vc-mapping-version-hint = 與《Minecraft》相符

vc-change-version-title = 變更版本：{ $name }

vc-version-search = 搜尋版本。

vc-version-manual = 或者手動輸入版本號。

vc-no-versions = 未找到任何版本。

vc-type-release = 發布

vc-type-snapshot = 快照

vc-type-old-beta = 舊版 Beta

vc-type-old-alpha = 舊版 Alpha

vc-recommended = 推薦

vc-detail-kind = 種類

vc-detail-local-patch = 本地修補程式

vc-detail-requires = 需要

vc-edit-json-hint = 編輯本機的 patches/<uid>.json 覆寫檔。UID 無法變更。

vc-empty-name = 元件名稱

vc-download-all-done = 已取得 { $count } 個元件。

vc-detail-provenance = 來源

vc-provenance-upstream = Upstream Meta

vc-detail-conflicts = 衝突

common-copied = 已複製

server-copy-failed = 無法複製

server-state-crashed = 墜毀

server-section-minecraft = 《Minecraft》

server-tab-software = 軟體

server-tab-plugins = 外掛程式

server-address = 伺服器位址

server-backups-open = 開啟

server-snapshots-note = 註

server-snapshots-meta = 版本／檔案

server-snapshots-created = 快照已建立。

server-software-desc = 在不影響現有設定的情況下，切換、升級、降級或重新安裝伺服器軟體及《Minecraft》版本。`world/`、`server.properties`、`pumpkin.toml`、`plugins/`、`mods/` 以及 `eula.txt` 將予以保留。

server-software-current = 當前

server-software-label = 伺服器軟體

server-software-version = 《Minecraft》版本

server-software-loader-version = 載入器版本（可選）

server-software-preserve = `world/`、`server.properties`、`pumpkin.toml`、`plugins/`、`mods/`、`eula.txt` 將被保留；過期的構建產出將重新解析。

server-software-blocked-running = 在變更軟體之前，請先停止伺服器。

server-software-applying = 申請中。

server-software-apply = 安裝軟體

server-software-updated = 伺服器軟體已更新。

server-plugins-desc = 管理位於 `plugins/`（Paper/Purpur/Velocity）或 `mods/`（Fabric/Forge/NeoForge）中的 `.jar` 檔案；啟用／停用（`.jar.disabled`）、上傳、刪除，以及從 Modrinth 進行一鍵安裝。 已通過 Modgrade 安全性檢查。

server-plugins-add-local = 上傳 .jar 檔案

server-plugins-empty = 未安裝任何外掛程式／模組。

server-plugins-added = 已新增外掛程式。

server-plugins-installed = 外掛程式已安裝。

server-plugins-delete-confirm = 刪除 { $name }？

server-plugins-enable = 啟用

server-plugins-disable = 停用

server-plugins-search-placeholder = 搜尋 Modrinth 外掛／模組……

server-plugins-no-results = 沒有搜尋結果。

server-plugins-install = 安裝

server-stop = 停止

security-passed = 安全／通過

security-warning = 警告

security-confirmed-malware = 已確認的惡意軟體

security-unverified = 未經核實／已刪除

security-not-checked = 未勾選

security-scan-safety = 掃描安全

security-scan-plugins-safety = 掃描外掛程式安全性

security-scanning = 正在掃描。

security-scanned = 安全掃描已完成。

security-scan-failed = 掃描失敗。

security-attribution = 由 Modgrade 提供的安全數據。

security-section = 安全性與惡意軟體掃描

security-offline-note = 離線版 malware.json 資料源不使用任何模組層級的遙測資料；即時查詢僅在觸發時，才會查詢公開的 Modrinth/CurseForge ID 或選定的檔案雜湊值。

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = 離線惡意軟體資料源（malware.json、ETag）

modrinth-hash-check-enabled = Modrinth 雜湊驗證（version_file 的 SHA-1）

security-block-malware = 已確認的惡意軟體無法下載。
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java 與記憶體

inst-settings-tab-window = 視窗與主控台

inst-settings-tab-env = 環境與指令

inst-settings-tab-notes = 註釋

inst-settings-override = 覆寫全域設定

inst-settings-reset = 重設為全球預設值

inst-settings-save = 儲存設定

inst-settings-saved = 已儲存實例設定。

inst-settings-reset-done = 實例覆寫設定將重設為全域預設值。

inst-settings-loading = 正在載入實例設定...

inst-settings-save-failed = 無法儲存實例設定。

inst-settings-using-global = 使用全域啟動器設定。

inst-settings-java-title = Java 安裝

inst-settings-java-select = 發現了 Java 執行環境

inst-settings-java-auto = 自動偵測 / 全球預設值

inst-settings-java-path = 自訂 Java 可執行檔

inst-settings-java-path-placeholder = 通往 javaw / java 可執行檔的路徑

inst-settings-java-browse = 瀏覽...

inst-settings-java-skip-compat = 跳過 Java 相容性檢查

inst-settings-memory-title = 記憶體與垃圾回收器

inst-settings-memory-min = 最低記憶體需求 (MiB)

inst-settings-memory-max = 最大記憶體 (MiB)

inst-settings-gc-preset = GC 預設值

inst-settings-gc-default = 預設

inst-settings-gc-auto = 自動

inst-settings-gc-zgc = Z世代GC

inst-settings-gc-shenandoah = 謝南多厄

inst-settings-gc-aikar = Aikar 的 G1GC

inst-settings-gc-custom = 自訂

inst-settings-jvm-args-title = 額外的 JVM 參數

inst-settings-jvm-mode = 論點應用

inst-settings-jvm-mode-replace = 覆寫全域 JVM 參數

inst-settings-jvm-mode-append = 追加至全域 JVM 參數

inst-settings-jvm-args-placeholder = 例如：-XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = 遊戲視窗

inst-settings-window-maximized = 以最大化／全螢幕模式啟動

inst-settings-window-width = 視窗寬度 (px)

inst-settings-window-height = 視窗高度 (px)

inst-settings-console-title = 主機與帳戶

inst-settings-console-inherit = 繼承全局變數

inst-settings-console-yes = 是的

inst-settings-console-no = 不

inst-settings-show-console = 執行時顯示控制台

inst-settings-auto-close-console = 當遊戲正常結束時，自動關閉控制台

inst-settings-account-label = 優先帳戶

inst-settings-account-global = 使用有效的全球帳戶

inst-settings-env-title = 環境變數

inst-settings-env-desc = 傳遞給《Minecraft》子程序的自訂環境變數。

inst-settings-env-key = 變數名稱

inst-settings-env-value = 價值

inst-settings-env-add = 新增變數

inst-settings-env-empty = 未定義任何按執行個體設定的環境變數。

inst-settings-commands-title = 啟動指令與掛鉤

inst-settings-commands-warning = 安全性注意事項：Wrapper、啟動前及退出後的指令會直接以您的本機使用者權限執行。請僅輸入您信任的指令。

inst-settings-wrapper-cmd = 封裝指令

inst-settings-wrapper-placeholder = 例如：gamemoderun 或 mangohud --dlsym

inst-settings-prelaunch-cmd = 發射前指令

inst-settings-prelaunch-placeholder = 在《Minecraft》啟動前執行（若程式以非零狀態結束，將中止啟動）

inst-settings-postexit-cmd = 退出後指令

inst-settings-postexit-placeholder = 在《Minecraft》關閉後仍會繼續執行

inst-settings-commands-vars-hint = 可用變數： $INST_NAME、 $INST_ID、 $INST_DIR、 $INST_MC_DIR、 $INST_JAVA

inst-settings-notes-title = 實例備註

inst-settings-notes-desc = 此實例的個人筆記、模組包提醒或伺服器位址。

inst-settings-notes-placeholder = 為此實例撰寫筆記……
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = 安裝完成後自動進行最佳化與去重

cas-auto-deduplicate-desc = 只要啟用零拷貝連結功能，便會對 mods/、resourcepacks/ 及 shaderpacks/ 目錄中的內容，執行非阻塞式的背景去重處理，並將結果寫入全域 CAS 儲存區。

security-partly-checked = 部分已核對

security-modgrade-lookup = Modgrade 查詢

security-modgrade-lookup-title = 執行 Modgrade 專案查詢 API 檢查

security-modgrade-looking-up = 抬頭望著……

security-modgrade-lookup-done = Modgrade 查詢完成（已檢查 { $count } 項）。

security-modgrade-lookup-failed = Modgrade 查詢失敗。

security-modgrade-view-page = 在 Modgrade 上查看
