# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = キャンセル
common-save = 保存
common-close = 閉じる
common-open = 開く
common-reset = Reset
common-restore = 復元
common-delete = 削除
common-clear = クリア
common-copy = コピー
common-rename = 名前の変更
common-back = 戻る
common-next = 次へ
common-add = 追加
common-retry = 再試行する
common-refresh = 更新
common-loading = … を読み込み中
common-unknown = 不明
common-none = なし
common-on = オン
common-off = オフ
common-active = アクティブ
common-default = デフォルト
common-custom = カスタム
common-ok = OK
backend-unavailable = このプレビューでは牡牛座のバックエンドは利用できません。
app-document-title = TwilightMC (プレリリースUI)

## Alerts and toasts

alert-title = アラート
alert-cancel = キャンセル
alert-ok = OK
toast-dismiss = クリックして閉じる
toast-region-label = 通知
toast-logs-copied = ログをクリップボードにコピーしました。
toast-copy-failed = コピーに失敗しました: { $error}
toast-launch-failed = 起動に失敗しました: { $error}
toast-renamed = Renamed to { $name}.
toast-rename-failed = 名前の変更に失敗しました: { $error}
toast-exported-twpack = Exported { $name } as .twpack.
toast-export-failed = エクスポートに失敗しました: { $error}
toast-shortcut-created = ショートカットを作成しました: { $path}
toast-shortcut-failed = ショートカットに失敗しました: { $error}

## Application shell

app-name = TwilightMC
app-channel = プレリリースUI
app-version = TwilightMC Bolide (alpha-v{ $version})
nav-instances = インスタンス
nav-servers = サーバー & P2P
nav-downloads = ダウンロード
nav-settings = 設定
nav-accounts = アカウント
nav-add-instance = インスタンスを追加
nav-manage-accounts = アカウントを管理
nav-manage-signin = 管理＆サインイン
nav-expand-sidebar = Expand sidebar
nav-collapse-sidebar = サイドバーを閉じる
nav-back-instances-title = インスタンスライブラリに戻る
mode-launcher = ランチャー
mode-client = クライアント
status-ready = 準備完了
status-launching = Running { $name }…
status-launching-server = Running { $name } → { $server }…
status-launching-world = Running { $name } → 世界 "{ $world }"…
status-launch-failed = 起動に失敗しました
status-modpack-installed = Modパックをインストールしました。
status-instance-trash = インスタンスはゴミ箱に移動しました。
status-instance-deleted = インスタンスを削除しました。
status-moved-group = Moved { $name } to { $group}.
status-ungrouped = { $name } はグループ化されていません。
status-copied = Copyed { $name}.
status-copy-failed = コピーに失敗しました: { $error}
status-renamed = Renamed { $name } to { $newName}.
status-exported = { $path }にエクスポートされました。
status-packing = 7z を使った圧縮…
status-shortcut-created = ショートカットを作成しました: { $path}
status-instance-created = Instance { $name } が作成されました。
status-twpack-imported = .twpack imported.
status-file-picker-unavailable = このビルドではファイルピッカーは使用できません。
status-java-saved = Java設定が保存されました。
status-folders-updated = フォルダを更新しました。
status-staging-cleaned = ステージングをクリーンアップしました。
page-instances-title = インスタンス
page-instances-subtitle = ライブラリ — ウィザードを開くか、パックをドロップします。
page-servers-title = サーバー & P2P
page-servers-subtitle = Minekube Connectトンネルを使用してローカルサーバーを作成し、実行する。
page-downloads-title = ダウンロード
page-downloads-subtitle = 後のマイルストーンで直接ダウンロードします。
header-back-instances = インスタンスに戻る
header-back-home = ホームに戻る
nav-back-home-title = ホームに戻る
action-add-instance = インスタンスを追加
action-instance-folder = インスタンスフォルダ
action-settings = 設定
filter-instances = … のインスタンスをフィルタリングする
console-title = コンソールドロワー (リアルタイムログ)
console-running = 実行中
console-clear = クリア
console-copy = コピー
console-kill = キル数
console-hide = 非表示
console-collapse = コンソールを閉じる
console-expand = コンソールを展開
console-collapse-short = 折りたたむ
console-kill-title = ゲームプロセスを終了する
console-empty = ゲームの出力は起動後に表示されます。
console-kill-requested = kill requested
console-exit-code = ランチャーが終了コードを報告 { $code}

## Instance grid and card

grid-aria = インスタンス
grid-no-match = "{ $query }" に一致するインスタンスはありません。
grid-empty-title = まだインスタンスはありません
grid-empty-body = バージョンリストから作成するか、.mrpack / .twpackをウィザードにドロップします。
grid-add = インスタンスを追加
instance-never-played = 一度もプレイしない
instance-menu = メニュー
instance-play = 再生
instance-edit = インスタンスを編集
instance-open-folder = フォルダを開く
instance-view-logs = ログを表示
instance-delete = 削除
instance-meta-never = Minecraft { $version}
instance-meta-played = Minecraft { $version }, last played on { $date }, total played for { $duration}
instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } installed
instance-name = インスタンス名

## Instance context panel

ctx-aria = 選択したインスタンスの詳細
ctx-close-title = パネルを閉じる (Esc)
ctx-close-aria = 選択をクリアし、インスタンスパネルを閉じる
ctx-change-icon-title = インスタンスのアイコンを変更
ctx-change-icon-aria = このインスタンスのアイコンを変更する
ctx-rename-title = インスタンスの名前を変更
ctx-rename-aria = インスタンスの名前を変更
ctx-group = グループ
ctx-launch-title = Launch { $name}
ctx-launch-running = ゲームは既に実行されています
ctx-kill-title = 実行中のゲームを停止
ctx-change-group-title = このインスタンスを別のグループに移動します
ctx-group-none = グループなし
ctx-new-group = 新しいグループ…
ctx-add-group = 追加
ctx-folder-title = インスタンスフォルダーを開きます
ctx-folder-unknown = ストレージが不明です
ctx-export-zip-title = このインスタンスを.zip形式でエクスポート
ctx-export-twpack-title = このインスタンスを圧縮した .twpack (7z) としてエクスポート
ctx-copy-title = このインスタンスを複製
ctx-shortcut-title = このインスタンスを起動するデスクトップショートカットを作成します
action-launch = 起動
action-kill = キル数
action-edit = 編集
action-change-group = グループの変更
action-folder = フォルダ
action-export = エクスポート
action-export-twpack = Export .twpack
action-copy = コピー
action-delete = 削除
action-shortcut = ショートカットを作成
action-rename = 名前の変更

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

client-no-account = アカウントが選択されていません
client-no-account-body = ここにあなたのキャラクターを表示するアカウントを選択または作成します。
client-open-accounts = アカウントマネージャーを開く
client-skin-title = スキンPNGを入れ替え
client-cape-title = マントPNGを入れ替え
client-reset-title = デフォルトの外見に戻る
client-skin = スキン…
client-cape = ケープ…
client-reset = Reset
client-quick-launch = クイック起動
client-no-instances = まだインスタンスはありません
client-console-title = コンソールドロワーを開く
client-console = コンソール
client-launch = ローンチゲーム
client-game-running = ゲームランニング…
client-no-instance = インスタンスが選択されていません
client-my-servers = 私のサーバー
client-servers-note = 何がここに住んでるか決めるのはお前だけだ
client-join = 参加する
client-join-title = Join { $address } with { $instance}
client-remove-pin = 自分のサーバーから削除
client-no-pins = ピン留めされたサーバーはまだありません — 以下に追加してください。
client-pin-name = 名前
client-pin-address = host.or.ip[:port]
client-pin = ピン留めする
client-pin-invalid = アドレスはホスト名でなければなりません(オプションでホスト:ポート)。
client-oneclient-attribution = Polyfrost によるコミュニティmodpack • Modrinth経由で取得
client-oneclient-attribution-polyfrost = Polyfrost によるコミュニティmodpack • Polyfrost CDNからの取得
client-oneclient-mc-version = Minecraft バージョン
client-oneclient-fetching = OneClientのバージョンを取得する…
client-oneclient-fetching-detail = Modrinth から署名されたカタログを読み込み中
client-oneclient-refresh = OneClientカタログを更新
client-oneclient-empty = 現在利用可能なOneClientバージョンはありません。
client-oneclient-install = インストールと起動
client-oneclient-installing = … のインストール
client-oneclient-update = アップデートと起動
client-oneclient-installed = インストール済み{ $name}
client-twilightmc-client-title = TwilightMCクライアントModpack
client-twilightmc-client-desc = 公式バニラ+最適化とHUDスイート
client-twilightmc-client-coming-soon = 近日公開

## Accounts

accounts-overview = 概要
accounts-add = アカウントを追加
accounts-saved = 保存されたアカウント
accounts-sections-aria = アカウントセクション
accounts-overview-title = アカウントの概要
accounts-overview-desc = キャラクターが起動し、帽子/ジャケットの外側の層が含まれています。
accounts-preview-title = プレビュー { $name}
accounts-active-badge = アクティブにする
accounts-uuid = プロファイル UUID
accounts-skin-source = スキンソース
accounts-cape = Cape
accounts-renewable = 更新可能なトークン
accounts-skin-default = デフォルト (Steve/Alex)
accounts-skin-custom = カスタムスキン
accounts-cape-custom = カスタムケープ
accounts-none = なし
accounts-token-yes = はい-サイレントリフレッシュが利用可能です
accounts-token-no = いいえ
accounts-empty-title = まだアカウントがありません
accounts-empty-body = オフラインのプロファイルを追加したり、Ely.by または Microsoft でサインインしたり、カスタム Yggdrasil サーバーを指定したりします。すべてが format@@0 セクションにあります。
accounts-add-one = アカウントを追加
accounts-add-title = アカウントを追加
accounts-add-desc = オフラインプロファイル, Ely.by (ブラウザまたはデバイスコード), マイクロソフトとカスタム Yggdrasil サーバ.
accounts-saved-title = 保存されたアカウント
accounts-saved-desc = アクティブプロファイルの設定、トークンの更新、スキンの編集 — アカウントの削除。
account-type-offline = オフライン
account-type-microsoft = Microsoft
account-type-elyby = Ely.by
account-type-yggdrasil = Yggdrasil
account-skin-cape-title = スキン & マントformat@@0
account-refresh-title = アカウントのトークンを更新します。
account-refreshing = … を更新
account-refresh = トークンを更新
account-set-active = アクティブに設定
account-remove = 削除
accounts-remove-confirm-title = Remove { $name}?
accounts-remove-confirm = このアカウントと保存されたスキンデータはランチャーから削除されます。後でもう一度追加できます。
accounts-removed = アカウントを削除しました
account-no-accounts = まだアカウントがありません — 上記のアカウントを追加してください。
account-skin-label = スキン:
account-cape-label = ケープ：
account-editor-save = 保存
account-editor-clear = クリア
choose-skin = スキンPNGを選択
choose-cape = マントPNGを選択
filter-png-textures = PNG textures

## Sign in

signin-tab-offline = オフライン
signin-tab-elyby = Ely.by
signin-tab-microsoft = Microsoft
signin-tab-custom = カスタム
signin-offline-placeholder = オフラインユーザー名 (3-16文字、数字、_)
signin-offline-uuid = JVM UUID v3 プレビュー:
signin-offline-note = パスワードなし、検証なし — ゲームは確定的なオフラインUUIDを使用して、このユーザー名として実行されます。
signin-add = 追加
signin-ms = Microsoftでサインイン
signin-ms-note = デバイス コードは microsoft.com/link でサインインを開きます。ランチャーにパスワードは入力されません。
signin-requesting = デバイスコードの取得依頼…
signin-enter-code = このコードを入力してください
signin-device-code = デバイス コード
signin-copied = コピーしました
signin-copy-code = コードをコピー
signin-restart = 再起動
signin-waiting = … でのログインが完了するのを待っています
signin-signed-in = サインインしました - アカウントが保存されました。
signin-ely-done = サインイン済み - Ely.by アカウントが保存されアクティブになります。
signin-another = 別のアカウントにサインインする
signin-ely-title = Ely.by でサインイン
signin-ely-browser = ブラウザでサインイン (推奨)
signin-ely-waiting = ブラウザの応答を待っています…
signin-ely-browser-note = ブラウザで account.elly.by を開き、自動的に戻ります。パスワードがランチャーに入力されることはありません。
signin-ely-device = 代わりにデバイスコードを使用する
signin-ely-open = ページを開く
signin-ely-classic = Classic login (fallback) — username & password
signin-ely-classic-note = スキン、マント、UUIDはEly.byから直接取得します。authserver.ely.byを目的としたSHA-256検証済みのauthlib-injectorエージェントを注入します — 設定するURLはありません。
signin-username-email = Ely.by username or email
signin-password = パスワード
signin-signing-in = … へのサインイン
signin-sign-in = サインイン
signin-custom-url = サーバー URL (authlib-injector)
signin-custom-username = ユーザー名 (3-16文字、数字、_)
signin-skin-png = Skin PNG:
signin-cape-png = ケープPNG:
signin-add-custom = カスタムアカウントを追加
signin-custom-note = ランチャーは SHA-256 検証されたauthlib-injector エージェントを <shared>/libraries/ に自動的にフェッチします。

## Settings

settings-sections-aria = 設定セクション
settings-back-title = インスタンスライブラリに戻る
settings-appearance = 外観
settings-java = Java & メモリ
settings-horizon = ホライゾンエンジン
settings-storage = フォルダ
settings-api = サービス
settings-accessibility = アクセシビリティ
settings-about = アップデート情報
settings-accounts-title = 専用のアカウントページを開く
settings-appearance-title = 外観
settings-appearance-desc = テーマモードとランチャー全体を再カラー化するアクセント。
settings-theme = テーマ
settings-theme-ground-title = { $name }: { $ground}
settings-dark-ground = ダークグラウンドformat@@0
settings-light-ground = 明るい地
settings-accent = アクセントカラー
settings-icon-pack = アイコンパック
settings-icon-pack-desc = ランチャー全体で使用されるグリフセット。Fluent (Auto) はテーマに従います。
pack-hint-fluent-auto = Freesm Fluent · following the theme
pack-hint-fluent = Freesm Fluent · ライトインク
pack-hint-fluent_dark = フリーズム流暢・白インクformat@@0
pack-hint-breeze_dark = Prism · KDE Breeze dark
pack-hint-breeze_light = Prism · KDE Breeze light
pack-hint-pe_colored = プリズム・フルカラーPE
pack-hint-twemoji = 絵文字のグリフ・古典的な外観
theme-preset-twilight-dark = トワイライトダーク
theme-preset-twilight-light = トワイライト
theme-preset-catppuccin-latte = Catpuccin Latte
theme-preset-catppuccin-frappe = Catppuccin Frappé
theme-preset-catppuccin-macchiato = Catppuccin Macchiato
theme-preset-catppuccin-mocha = Catppuccin Mocha
theme-preset-nord = Nord
theme-preset-tokyo-night = Tokyo Night
theme-preset-gruvbox-dark = Gruvbox ダーク
theme-preset-gruvbox-light = Gruvbox Light
theme-preset-high-contrast = ハイコントラスト（ハイコントラスト）
icon-pack-fluent-auto = Fluent (Auto)
icon-pack-fluent = Fluent Light
icon-pack-fluent_dark = Fluent Dark
icon-pack-breeze_dark = Breeze ダーク
icon-pack-breeze_light = Breeze Light
icon-pack-pe_colored = プリズムPEカラー
icon-pack-twemoji = Twemoji
settings-custom-theme = カスタムテーマを作成
settings-custom-theme-desc = あなた自身のパレットを構築します; それはこのブラウザに住んでいて、上記のグリッドを結合します。
settings-theme-name = テーマ名
settings-ground-type = グラウンドタイプ
settings-dark = ダーク
settings-light = ライト
settings-token-bg1 = Canvas
settings-token-bg2 = Surface
settings-token-bg3 = Subtle
settings-token-border1 = Border
settings-token-fg1 = テキスト
settings-token-fg2 = ミュートされたテキスト
settings-token-accent1 = アクセント：
settings-token-accent2 = スターアクセント
settings-token-color-label = { $label } color
settings-token-hex-label = { $label } hex
settings-clone-theme = アクティブなテーマを複製
settings-save-theme = テーマを保存
settings-import-export = インポート / エクスポート
settings-theme-json = ここにエクスポートされたテーマJSONを貼り付けます
settings-export-draft = 下書きをエクスポート
settings-import-json = JSON からインポート
settings-clone-title = アクティブなテーマの色をビルダーにコピーします
settings-export-title = ビルダーの下書きをフィールドに書き込みます。
settings-import-title = フィールド内の JSON をカスタムテーマとして保存し、適用します。
settings-custom-loaded = アクティブなテーマのトークンをロードしました — 微調整して保存します。
settings-theme-saved = 保存された「{ $name}」。
settings-theme-deleted = テーマを削除しました。
settings-theme-exported = 以下に書かれたテーマ JSON — コピーして共有します。
settings-theme-expected = テーマオブジェクトを想定しています。
settings-theme-imported = インポートされた “{ $name}”。
settings-theme-import-failed = インポートに失敗しました: { $error}
settings-delete-theme = Delete { $name}
settings-language = 言語
settings-language-desc = ランチャーの言語を選択してください。変更は直ちに適用されます。
language-en-US = 英語 (米国)
language-vi-VN = Tie<unk> ́ng Vie<unk> <unk> t (進行中)
settings-language-translations-title = TwilightMCの翻訳に協力する
settings-language-fluent-desc = すべての文字列は Project Fluent .ftl のロケール/<lang>/main.ftl ファイルです。翻訳は Crowdin でコミュニティ主導で行われています — 不足している言語は英語に戻ります。
settings-crowdin = Crowdin で翻訳
settings-java-title = Java & メモリ
settings-java-desc = どのJVMがゲームを実行し、どのくらいのメモリを取得しますか。
settings-java-runtime = Java ランタイム:
settings-java-auto = 自動検出 (推奨)
settings-java-option = Java { $major } — { $home}
settings-java-custom-option = Custom — { $path}
settings-java-probing = プロービングシステムのルーツ…
settings-java-none = ランタイムが検出されません。
settings-java-rescan = Rescan JREs
settings-java-browse = 閲覧／カスタムJavaの追加…
settings-java-checking = … の確認
settings-java-apply = 適用
settings-java-active = アクティブランタイム:
settings-java-auto-lower = 自動検出
settings-java-not-applied = （まだ選択されていません）
settings-java-added = 追加 Java { $major } ({ $version})
settings-java-applied = Applyed. Launchesはこのランタイムを使用します。
settings-java-reverted = 自動発見に戻しました。
settings-java-active-badge = アクティブ
settings-memory-title = メモリ割り当て
settings-memory-hint = 0 = ランチャーのデフォルト。推奨: 2048–4096
settings-save-java = Java 設定を保存
settings-gc-preset = ガベージコレクタープリセット
settings-gc-default = デフォルト (JVMデフォルト)
settings-gc-auto = 自動 (スマート)
settings-gc-zgc = 生成ZGC
settings-gc-shenandoah = Shenandoah GC
settings-gc-aikar = AikarのG1GC
settings-gc-custom = カスタム
settings-gc-extra = Extra JVM arguments
settings-gc-preview = ライブJVMフラグのプレビュー
settings-gc-badge-15plus = Java 15+
settings-gc-badge-21to23 = Java 21-23
settings-gc-badge-8to25 = Java 8-25
settings-gc-badge-8u20 = Java 8u20+
settings-choose-java = Java実行可能ファイルの選択
filter-java = Java
settings-horizon-title = ホライゾンエンジン
settings-horizon-desc = ネイティブの Rust エンジン。 Horizonローダーで作成されたインスタンスは、JVMなしでバニラワールドを実行します。 ランチャーは、Mojangの資産を共有ストアにダウンロードして検証します。 バイナリはバンドルされることはありません — ランチャーを自分のビルドに向けます。
settings-horizon-store = horizon-resources/ + assets/objects/…
settings-horizon-binary = ホライゾンバイナリ
settings-horizon-placeholder = C:\Horizon\horizon.exe (空 = 設定されていません)
settings-horizon-browse = … を閲覧する
settings-horizon-save = 保存
settings-horizon-configured = 設定済み
settings-horizon-not-configured = 設定されていません
settings-horizon-missing = (ファイルが見つかりません)
settings-horizon-saved = 保存しました。Horizonインスタンスはこのバイナリで起動します。
settings-horizon-cleared = クリアしました。バイナリが設定されるまでホライゾンインスタンスを起動できません。
settings-horizon-contract = コントラクトを起動:
settings-horizon-contract-note = Horizonはコンソール引き出しにストリームを出力します。エンジンを停止するには、Javaインスタンスと同じプロセスツリーkillを使用します。
settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>
settings-horizon-detect = インストール済みを検出
settings-horizon-detected = 検出されたビルド
settings-horizon-none-detected = ローカルビルドが見つかりません。
settings-horizon-use = 使用
settings-horizon-releases = 利用可能なリリース
settings-horizon-latest = 最新の安定版
settings-horizon-install = リリースをインストール
settings-horizon-installed = Installed { $tag }. これがアクティブなHorizonバイナリになりました。
settings-horizon-no-platform = このプラットフォームに公開されたビルドが存在しません。
dev-mode-unlocked = Developer Mode unlocked.
settings-dev-title = 開発者
settings-dev-desc = ランチャーおよびMod開発者向けの高度な診断およびデバッグツール。ここでの変更は、JVMの起動毎に影響を与えます。
settings-dev-hint = TwilightMCバージョン
settings-dev-mode = 開発者モード
settings-dev-mode-desc = 開発ツールを表示し、WebView インスペクターショートカット (F12 / Ctrl+Shift+I) を有効にします。
settings-dev-open-devtools = Open Webview DevTools
settings-dev-debugging = Modding & Debugging
settings-dev-jdwp = JDWPデバッグ (JVM起動)
settings-dev-jdwp-port = JDWPポート
settings-dev-mixin = Mixinデバッグエクスポート + 詳細なログ
settings-dev-filesystem = ファイルシステムとCAS診断
settings-dev-symlinks = 非特権シンボリックリンク
settings-dev-symlinks-na = このプラットフォームには適用されません
settings-dev-cas-root = CAS blob root
settings-dev-link-strategy = リンクストラテジー
settings-dev-refresh = 診断を更新
settings-dev-storage = ストレージとステージ
settings-dev-inspect-config = twilight_config.json を調査する
settings-dev-config-title = Rawランチャーの設定
settings-dev-close = 閉じる
dev-actions-title = 開発者のアクション
dev-copy-command = 未加工の起動コマンドをコピー
dev-copy-id = インスタンスID/スラグをコピー
dev-copy-path = ストレージパスをコピー
dev-copied-command = RAW起動コマンドをコピーしました。
dev-copied-id = インスタンス ID をコピーしました。
dev-copied-path = ストレージパスがコピーされました。
settings-choose-horizon = ホライゾンエンジンのバイナリを選択
filter-executable = 実行可能
settings-folders-title = フォルダ
settings-folders-desc = インスタンス、ライブラリ、Mod、およびダウンロードが動作する場合、空白の入力はアプリのデータフォルダの下にデフォルトを維持します。
cas-title = グローバルCASとゼロコピーリンク
cas-desc = 共有コンテンツアドレスストア(uv-style)は、起動中にインスタンス全体にわたってModjarsを重複排除します。MODは重複するのではなくCASからリンクされます。
cas-enable = CASハードリンク/シンボリックリンク/ジャンクションを使用
cas-stats-blobs = CAS blobs: { $count }
cas-stats-size = CASサイズ: { $size}
cas-stats-hardlinks = Hardlinks: { $count}
cas-stats-junctions = ジャンクション: { $count}
cas-stats-symlinks = Symlinks: { $count}
cas-stats-copies = コピー: { $count}
cas-refresh = 更新
cas-optimize = 最適化と重複インスタンス化
cas-done-deduplicate = Optimized { $files } file(s) — reclaimed { $size}.
cas-gc = 未使用キャッシュを削除 (GC)
cas-done-gc = Removed { $count } unused CAS blob(s) ({ $size } reclaimed).
settings-app-data = アプリデータフォルダ
settings-open-app-data = アプリデータフォルダをファイルエクスプローラで開く
settings-folder-default = (既定)
settings-folder-custom = (カスタム)
settings-folder-reset-title = デフォルトの app-data サブディレクトリに戻る
settings-folder-pick = ディレクトリを選択
settings-folder-open = ファイルエクスプローラでこのフォルダを開く
settings-staging = ステージング: { $path}
settings-purge = ステージングを削除
settings-purge-title = ステージングエリアを削除
settings-purge-running = ゲームの実行中は利用できません
settings-folder-instances = インスタンス
settings-folder-instances-hint = インスタンスライブラリ; 既存のPrismまたはFreesmLauncherストアが存在する場合に採用されます
settings-folder-shared = 共有ライブラリとアセット
settings-folder-shared-hint = アーティファクトライブラリの起動元
settings-folder-versions = バージョン
settings-folder-versions-hint = バージョンメタデータ & jar ファイル
settings-folder-mods = Mods
settings-folder-mods-hint = Central mods folder / cache
settings-folder-icons = アイコン
settings-folder-icons-hint = カスタムインスタンスアイコン
settings-folder-java = Java Runtime
settings-folder-java-hint = 自動ダウンロード Java
settings-folder-skins = スキン
settings-folder-skins-hint = ローカルスキン&フリーマントストア
settings-folder-downloads = ダウンロード
settings-folder-downloads-hint = ダウンロードと一時的なステージ
settings-folder-servers = サーバー
settings-folder-servers-hint = サーバーマネージャールート (サーバーごとに1つのフォルダ)
settings-api-title = サービス
settings-api-desc = サードパーティAPI用のオプションキー。ランチャーはそれらなしで完全に動作します。デフォルトのフローはすべてキーレスです。
settings-cf-key = CurseForge API キー
settings-cf-configured = (設定済み)
settings-cf-not-set = (未設定)
settings-cf-desc = 必要に応じて、CurseForge for Studiosからキーを取得するか、Freesm Launcherでキーを取得してください。 CurseForge の mod ブラウザとインポートされた CurseForge パックから自動的に Mod をダウンロードするために使用されます。ローカルに保存され、バンドルされることはありません。
settings-cf-enabled = CurseForge の統合を有効にする
settings-cf-enabled-hint = CurseForge の API 呼び出しをすべて無効にします。キーレスインポートとModrinth のダウンロードは引き続き機能します。
settings-cf-get-key = Console.cursseforge.com で CurseForge API キーを取得する
settings-cf-placeholder-saved = •••••••••••••••••(保存された — 置換に新しいキーを貼り付けます)
settings-cf-placeholder = CurseForge API キーを貼り付け
settings-cf-save-title = CurseForge API キーを保存します (空白の場合はクリアします)
settings-cf-saved = 保存しました。インポートされた CurseForge パックは mod ダウンロードを解決します。
settings-cf-cleared = クリアしました。ゼロキーフロー(モッドリンスコアモッド+手動インポート)はアクティブなままです。
settings-a11y-title = アクセシビリティ
settings-a11y-desc = 画面リーダーやキャプションユーザーに提案、インストール、事前起動セットアップを適応させる支援プロファイル。
settings-blind-title = ブラインドモード
settings-blind-desc = スクリーンリーダーとオーディオナビゲーション。FabricでMinecraftのアクセスと空間オーディオのMODを提案します。FabricはVanillaやHorizonよりも強く推奨されます。
settings-blind-aria = ブラインドモード（スクリーンリーダーとオーディオナビゲーション）：Minecraft アクセスをファブリックで提案し、バニラまたはホライゾンより生地を推奨します
settings-blind-toggle = ブラインドモードの切り替え
settings-deaf-title = ろうモード
settings-deaf-desc = クローズドキャプションと視覚的なサウンドキュー。 showSubtitles:trueを毎回起動する前にoptions.txtでエンフォースし、ビジュアルサウンドファブリックモッドを提案します。
settings-deaf-aria = ろうモード (クローズドキャプションと視覚的なサウンドキュー): 起動前にoptions.txtで字幕をtrueに表示し、ビジュアルサウンドファブリックMODを提案する
settings-deaf-toggle = 聴覚障害モードの切り替え
settings-a11y-status = ブラインドモードは { $blind }. ろうモードは { $deaf}.
settings-about-title = アップデート情報
settings-about-desc = 情報とプロジェクトのリンクをビルドします。
settings-about-version = TwilightMC Bolide (alpha-v{ $version})
settings-about-channel = プレリリースUI・ボライドチャンネル (アルファビルド、クラッシュし、フォーマットを書き換えることがあります)
settings-github = GitHub repository
settings-releases = リリース (安定したビルド)
settings-report = 問題を報告
settings-kofi = Ko-Fiのサポート
settings-about-footer = オープンソースの Minecraft ランチャー。バニラ、ファブリック、キルト。より多くのローダーが後のマイルストーンに着陸します。

## Edit instance

edit-sections-aria = インスタンスセクション
edit-back = インスタンスに戻る
edit-components = バージョンコンポーネント
edit-mods = Mods
edit-screenshots = スクリーンショット
edit-logs = ログ
edit-settings = 設定
edit-components-title = バージョンコンポーネント
edit-components-desc = このインスタンスが起動するバージョンスタック。
edit-components-mc = Minecraft { $version}
edit-components-loader = Loader: { $loader}
edit-components-last = 最終プレイ日時: { $date}
edit-components-never = 決してない
edit-components-future = バージョンコンポーネントの切り替え(進捗時にアップ/ダウングレード) 後のマイルストーンでの土地。
edit-mods-desc = このインスタンスの Mod フォルダ内のすべての .jar は、名前を変更することができます。
edit-mods-installed = インストール済み ({ $count})
edit-filter-mods = インストール済みのMODをフィルタリング…
edit-get-more-mods-title = Modrinth から直接 Mod を参照してインストール
edit-get-more-mods = より多くのModを入手
edit-enable = 有効にする
edit-disable = 無効
edit-delete-mod = Delete { $name}
edit-mods-loading = MODの読み込み中…
edit-mods-empty = Mod がインストールされていません — 「Modを追加」を使用して .jar ファイルを選択するか、「Modを追加」を選択します。
edit-add-mod = Add Mod
edit-open-mods = Modフォルダを開く
edit-open-mods-title = インスタンスの Mod フォルダーを開きます
edit-worlds = 世界
edit-worlds-title = 世界
edit-worlds-desc = Minecraft/saveのシングルプレイヤーワールド。バックアップはインスタンスバックアップフォルダ内のzipアーカイブです。
worlds-installed = ワールド（{ $count}）
worlds-launch = 再生
worlds-launch-title = ゲームをまっすぐに起動する { $name}
worlds-backup = バックアップ
worlds-backup-title = Zips { $name } をバックアップフォルダに挿入
worlds-backup-done = Backed up { $name } → { $path}
worlds-loading = ワールドの読み込み中…
worlds-empty = まだワールドはありません - ゲームで作成すると、ここに表示されます。
worlds-backups = バックアップ ({ $count})
worlds-backups-empty = まだバックアップがありません — ワールドをzipするにはバックアップを使用してください。
worlds-open-backups = バックアップフォルダを開く
worlds-open-backups-title = インスタンスバックアップフォルダを開きます
worlds-restore-title = ワールドを保存フォルダに戻します { $name}
worlds-restore-confirm-title = バックアップを復元しますか？
worlds-restore-confirm = ワールドをリストアする { $name } は、同じ名前の現在のワールドフォルダを置き換えます。ゲームを実行しないでください。
worlds-restore-done = ワールドを{ $name }から復元しました。
edit-resourcepacks = リソース パック
edit-resourcepacks-title = リソース パック
edit-resourcepacks-desc = 最新の minecraft/resourcespack でアーカイブをパックします。
edit-shaderpacks = シェーダーパック
edit-shaderpacks-title = シェーダーパック
edit-shaderpacks-desc = minecraft/shaderpacks内のシェーダーアーカイブ、最新のものから始めてください。
packs-installed = インストール済み ({ $count})
packs-loading = … のパックを読み込み中
packs-empty = パックはまだありません — Modrinth からダウンロードするか、.zip をインポートします。
packs-browse-packs = Modrinth でリソースパックを閲覧する
packs-browse-shaders = Modrinth でシェーダーパックを閲覧する
packs-browse-title = このビルドと互換性のあるパックでModrinthを検索します
packs-add = .zip ファイルをインポートする…
packs-add-title = インポートするパックのアーカイブを選択
packs-open-packs = リソース パックのフォルダーを開く
packs-open-packs-title = リソースファイルフォルダを開きます
packs-open-shaders = シェーダーパックフォルダーを開く
packs-open-shaders-title = シェーダーパックフォルダーを開く
packs-download = ダウンロード
packs-download-title = 選択したパックをパックフォルダにダウンロード
packs-downloaded = Downloaded { $name}.
packs-delete-confirm-title = このパックを削除しますか？
packs-delete-confirm = パックフォルダから { $name } を削除します。
packs-fonts-confirm-title = リソースパックにはフォントが含まれています
packs-fonts-confirm =
    { $name } contains { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.
packs-fonts-confirm-action = とにかくインポート
packs-fonts-cancelled = インポートがキャンセルされました: { $name } にはフォントが含まれており、コピーされていません。
screenshots-copy-image = 画像をコピー
screenshots-copy-path = パスをコピー
screenshots-copied-image = 画像をクリップボードにコピーしました。
screenshots-copied-path = パスがクリップボードにコピーされました。
screenshots-open-folder = フォルダを開く
screenshots-copy-image-error = スクリーンショットはまだ読み込まれていません。
screenshots-preview-unavailable = プレビューできません
logs-copy-log = ログをコピー
logs-copied-log = ログをクリップボードにコピーしました。
logs-empty-content = (空のログファイル)
logs-select-hint = ログまたはクラッシュレポートを選択して、その内容を表示します。
screenshots-delete-confirm-title = このスクリーンショットを削除しますか？
screenshots-delete-confirm = スクリーンショットフォルダから { $name } を正常に削除します。
screenshots-deleted = スクリーンショットを削除しました。
edit-screenshots-title = スクリーンショット
edit-screenshots-desc = Minecraft/screenshot内のすべてのPNG、最新のものを最初に。
edit-screenshots-loading = スクリーンショットの読み込み中…
edit-screenshots-empty = スクリーンショットはまだありません。ゲーム中にF2を押してキャプチャします。
edit-open-screenshots = スクリーンショットフォルダを開く
edit-open-screenshots-title = スクリーンショットフォルダを開く
edit-logs-title = ログ
edit-logs-desc = 最新の minecraft/logs にファイルを記録します。ゲーム機の出力はコンソールドロワーに表示されます。
edit-logs-loading = ログを読み込み中…
edit-logs-empty = ログファイルはまだありません — 最初の起動後にログが表示されます。
edit-open-log-title = このログファイルを開きます
edit-open-console = コンソールを開く
edit-open-logs = ログフォルダを開く
edit-open-logs-title = ログフォルダを開く
edit-open-crash-reports = クラッシュレポート
edit-open-crash-reports-title = クラッシュレポートフォルダを開く
edit-settings-title = インスタンス設定
edit-settings-desc = このインスタンスのディスク上のレイアウト。
edit-name = インスタンス名
edit-name-desc = グリッドとコンテキスト パネルの表示名は、フォルダーの id のままです。
edit-game-folder = ゲームフォルダ: { $path}
edit-mods-folder = Modsフォルダ: { $path}
edit-icon-title = インスタンスのアイコン
edit-icon-desc = バンドルされたランチャーアイコン、Twemoji、またはカスタム画像を選択します。
edit-change-icon = アイコンを変更する…
edit-export-title = エクスポート
edit-export-desc = .zipは、すべてのファイルをそのまま保持します。 wpackは7zパックのMod、configs、リソース、シェーダーパックです。ログ、クラッシュレポート、原住民はスキップされます。
edit-export-zip = .zip形式でエクスポート
edit-export-twpack = Export .twpack
edit-cleanroom-title = 警告 (上級ユーザー)
edit-cleanroom-body = CleanroomMCはモダンJava(21+)で1.12.2を実行します。 動作を理解していない限り、使用しないでください — これはクラッシュしやすく、Forge Mod の一部だけがサポートしています。
edit-future = 名前の変更、ローダーの切り替え、インスタンス毎の Java は後のマイルストーンで上書きされます。グループやコピーにコンテキストパネルを使用します。
edit-assist-missing =
    { $mods } { $count ->
        [one] は
       *[other] は
    } はまだインストールされていません — アクセシビリティプロファイルには推奨されています。必要な依存関係（例：Fabric API）は自動的にインストールされます。
edit-assist-install = 推奨されるユーザー補助モッドをインストールする
edit-assist-installing = … のインストール
edit-assist-installed = ユーザー補助モッドがインストールされました。

## New instance wizard

wizard-type-releases = リリース
wizard-type-snapshots = スナップショット
wizard-type-betas = Betas
wizard-type-alphas = Alphas
wizard-type-experiments = 実験
wizard-loader-none = なし
wizard-choose-icon = インスタンスアイコンを選択
wizard-change = 変更
wizard-icon = アイコン
wizard-instance-name-version = インスタンス名 ({ $version})
wizard-instance-name = インスタンス名
wizard-group = グループ
wizard-no-group = グループなし
wizard-loading-versions = バージョン一覧を読み込み中…
wizard-retry = 再試行する
wizard-type-release = リリース
wizard-type-snapshot = Snapshot
wizard-type-beta = Beta
wizard-type-alpha = アルファ
wizard-type-experiment = 実験
wizard-version = バージョン
wizard-released = 解放済み
wizard-type = タイプ
wizard-latest = 最新
wizard-no-versions = このフィルタに一致するバージョンはありません。
wizard-search = … のバージョンを検索
wizard-shown = { $count } shown
wizard-types = タイプ
wizard-mod-loader = Mod loader
wizard-unsupported = このModローダーはまだサポートされていません。
wizard-no-loader = Modローダーが選択されていません。
wizard-horizon-note = Native Rustエンジン:検証済みアセットストアを使用して、Javaなしでバニラワールドを起動します。 最初の起動前に、設定 > ホライゾンエンジンでホライゾンバイナリパスを設定してください。
wizard-cleanroom-title = 警告 (上級ユーザー)
wizard-cleanroom-body = CleanroomMCはモダンJava(21+)で1.12.2を実行します。 動作を理解していない限り、使用しないでください — これはクラッシュしやすく、Forge Mod の一部だけがサポートしています。
wizard-cleanroom-version = Cleanroom は Minecraft 1.12.2 のみを実行します。続行するには、そのバージョンを選択します。
wizard-legacy-warning = Legacy Fabric targets Minecraft { $version } 以前のバージョンでは、新しいバージョンでは通常の Fabric を使用する必要があります。
wizard-legacy-recommended = Minecraft { $version } はモダンな Fabric — Legacy Fabric は推奨ローダーです。
wizard-blind-notice = Blind Mode Notice: Vanilla Minecraftの組み込みナレーターは3Dワールドナビゲーションとブロック検査を欠いています。Minecraftのアクセスでファブリックまたはキルトを選択することを強くお勧めします。
wizard-a11y-mods = アクセシビリティMod
wizard-a11y-installed = インスタンスの作成直後にインストールされます。
wizard-a11y-qfapi = 依存関係は QFAPI を介して解決されます。
wizard-loader-version = ローダーのバージョン
wizard-loading-builds = … のビルドを読み込み中
wizard-build-placeholder = version (empty = latest stable)
wizard-build-unavailable = ビルドリストが利用できません — バージョンを入力してください。
wizard-latest-stable = 最新の安定版
wizard-unstable = (不安定)
wizard-help = ヘルプ
wizard-help-title = README プロジェクトを開きます
wizard-selected = 選択された Minecraft { $version}
wizard-pick = 続行するバージョンを選択してください
wizard-create-title = インスタンスを作成
wizard-creating = … の作成
wizard-warning-icon = インスタンスが作成されましたが、アイコンを適用できませんでした: { $error}
wizard-warning-group = インスタンスを作成しましたが、グループを設定できませんでした: { $error}
wizard-warning-group-append = グループを設定できませんでした: { $error}
wizard-warning-mod = インスタンスを作成しましたが、{ $mod } をインストールできませんでした: { $error}
wizard-warning-mod-append = { $mod } をインストールできませんでした: { $error}
wizard-platforms-aria = インスタンス ソース
wizard-custom = カスタム
wizard-import = インポート
wizard-import-title = インスタンス アーカイブをインポート
wizard-import-filter = インスタンスアーカイブ
wizard-import-note = Prism/MultiMCまたはCurseForge .zip、または.mrpack / .twpackを調べて、インスタンス名とグループを選択します。
wizard-import-url = アーカイブパスまたは URL
wizard-import-inspect = 調査
wizard-import-inspecting = … の確認
wizard-import-browse = … を閲覧する
wizard-import-source-required = アーカイブを選択するか、先にURLを貼り付けます。
wizard-import-preview-hint = アーカイブを調べて、そのフォーマット、MinecraftのバージョンとModローダーをプレビューします。
wizard-import-format-prism = Prism / MultiMC
wizard-import-format-curseforge = CurseForge
wizard-import-format-modrinth = モドリンス
wizard-import-format-twpack = TwilightPack
wizard-import-loader-none = Vanilla
wizard-import-loader-fabric = 生地
wizard-import-loader-quilt = キルト（キルト）
wizard-import-loader-forge = 鍛造する
wizard-import-loader-neoforge = NeoForge
wizard-import-loader-legacyfabric = レガシーファブリック
wizard-import-loader-cleanroom = Cleanroom
wizard-import-loader-horizon = ホライゾン州
wizard-import-entries = { $count } files
wizard-import-overrides = { $count } overrides
wizard-import-missing-title = 手動でダウンロードする必要のあるMod
wizard-import-missing-hint = CurseForge API キーが設定されていないか、または作成者がサードパーティのダウンロードをブロックします。 各プロジェクトをブラウザで開き、jarファイルをインスタンスのmodsフォルダに配置します。
wizard-import-open-mod = Open project { $id}
wizard-import-required = 必須
wizard-import-success = インポートされた “{ $name}”。
wizard-import-missing-status = { $count } mod(s) はまだ手動でダウンロードする必要があります。
wizard-import-finish = 完了
wizard-import-install = インスタンスをインポート
wizard-import-installing = … のインポート
wizard-coming-soon = 近日公開
wizard-soon = まもなくです
wizard-refresh = 更新
wizard-refresh-versions-title = Minecraftのバージョンリストを再読み込み
wizard-refresh-loaders-title = Modローダーのビルドを再読み込みする
wizard-loader-none-label = なし
wizard-loader-neoforge = NeoForge
wizard-loader-horizon = Horizon (Rust)
wizard-unsupported-short = 未対応
assist-minecraft-access-hint = コア: スクリーンリーダー & 3D空間ナビゲーション
assist-sound-physics-hint = 必要に応じて空間音響と方向エコーがあります
assist-echosight-hint = 方向音レーダーと優先字幕を表示
assist-subtitles-hint = 世界中の方向字幕マーカー
assist-visible-sound-hint = ワールド内のブロック/エンティティのサウンドハイライト
assist-soundsight-hint = 視覚的脅威リングと強化された字幕

## Modrinth browser

modrinth-title = Modの閲覧とダウンロード
modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader}
modrinth-categories = カテゴリ
modrinth-sort = 並べ替え
modrinth-sort-relevance = 関連
modrinth-sort-downloads = 最もダウンロードされた
modrinth-sort-updated = 最近更新
modrinth-sort-newest = 最新
modrinth-search = ModrinthのMODを検索…
browser-search-modrinth-mod = ModrinthのMODを検索…
browser-search-modrinth-resourcepack = Modrinthのリソースパックを検索…
browser-search-modrinth-shader = Modrinthのシェーダーを検索…
browser-search-curseforge-mod = CurseForge Mod を検索…
browser-search-curseforge-resourcepack = CursForgeリソースパックを検索…
browser-search-curseforge-shader = CurseForgeでシェーダーを検索…
modrinth-searching = Modrinthの検索…
modrinth-type-to-search = 検索するには入力してください。
modrinth-no-results = MC の Mod はありません { $version }{ $loader } が “{ $query }”と一致します。
modrinth-installed = インストール済み
modrinth-queued = キューに入れられました
modrinth-by = by { $author } · { $downloads } ダウンロード
modrinth-by-author = by { $author}
modrinth-download-count = { $downloads } ダウンロード
modrinth-unknown-author = 不明
modrinth-select = 点検するModを選択します。
modrinth-version = バージョン
modrinth-loading-versions = バージョンを読み込み中…
modrinth-latest = 最新 ({ $version})
modrinth-latest-compatible = 最新の互換性
modrinth-no-mods = MODが選択されていません
modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } selected
modrinth-clear = クリア
modrinth-review = … の確認と承認
modrinth-review-title = キューに入れられたMODとその確認に必要な依存関係をステージングします
modrinth-filters = フィルタ
modrinth-selected-version = 選択したバージョン
modrinth-select-for-download = ダウンロード先を選択
modrinth-remove-from-queue = キューから削除
curseforge-key-required = CurseForge の検索には個人用 API キーが必要です。
curseforge-key-hint = format@@0 → format@@1 で追加するか、Mod を手動でインストールする: ブラウザで .jar をダウンロードし、format@@2 タブで追加を使用します。
curseforge-install = インストール
curseforge-installed = インストール済み{ $name}。
curseforge-imported = Imported { $name } を Mod フォルダに追加しました。
curseforge-blocked = ブロックされたダウンロード
curseforge-fallback-title = 手動ダウンロードが必要です
curseforge-fallback-desc = { $name } は直接配布のためブロックされているため、ランチャーはダウンロードできません。 ブラウザで開いてダウンロードし、ダウンロードした .jar をインポートします。
curseforge-open-browser = ブラウザで開く
curseforge-import-jar = ダウンロードした .jar… をインポート
modrinth-category-optimization = 最適化
modrinth-category-utility = ユーティリティ
modrinth-category-library = ライブラリ
modrinth-category-worldgen = ワールド生成
modrinth-category-accessibility = アクセシビリティ
modrinth-category-technology = テクノロジー
modrinth-category-adventure = Adventure
modrinth-category-decoration = 装飾
modrinth-category-mobs = Mob
modrinth-category-equipment = 装備
modrinth-category-food = Comida
modrinth-category-storage = ストレージ
modrinth-category-transportation = 交通
modrinth-category-game-mechanics = ゲームのメカニクス

## Mod download review

review-title = ダウンロードの確認
review-desc = 以下の Mod をダウンロードしようとしています。小切手のある行のみがダウンロードされます。
review-resolving = MODとその依存関係の解決…
review-mod = Mod
review-version = バージョン
review-file = ファイル
review-source = ソース
review-size = サイズ
review-required-by = required by { $mods}
review-already-installed = インストール済みです
review-selection = お前の選択だ
review-advisory = スキップしました: { $note}
review-empty = キューが空です。
review-downloading =
    ダウンロード { $count } { $count ->
        [one] file
       *[other] files
    }…
review-will-download = { $selected } of { $total } rows will download
review-back = 戻る
review-confirm = 確認してダウンロード
review-confirm-button = … のダウンロード
review-confirm-title = このインスタンスの Mod フォルダーにチェックされたすべてのファイル (SHA-1 検証済み) をダウンロードします
review-downloaded =
    Downloaded { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.
review-download-failed = ダウンロードに失敗しました: { $error}

## Pack install modals

install-title = Install Modpack
install-reading = リーディングパック…
install-instance-name = インスタンス名
install-busy = … のインストール
install-confirm = Install Modpack
install-title-attr = パックのダウンロードをステージングし、新しいインスタンスにオーバーライド
install-files = { $count } files
install-downloaded-title = { $downloads } downloaded, { $overrides } overrides extracted
install-vanilla = Vanilla
install-latest-stable = （最新の安定版）
twpack-title = Import .twpack
twpack-reading = リーディングパック…
twpack-desc = このパックには、mod、config、リソース パック、シェーダー パックが含まれています。ログ、クラッシュレポート、またはネイティブのすべてのアーカイブパスは、抽出の前に検証されます。
twpack-import-busy = … のインポート
twpack-import = Import .twpack
twpack-import-title = すべてのアーカイブパスを検証し、新しいインスタンスに抽出します。
twpack-entries = { $count } entries

## Icon picker

icons-title = インスタンスのアイコン
icons-close = 閉じる
icons-close-aria = アイコンピッカーを閉じる
icons-sources-aria = アイコンのソース
icons-tab-prism = プリズム/フリー
icons-tab-legacy = クラシック (フリーズム32×32)
icons-tab-twemoji = Twemoji
icons-tab-custom = カスタムイメージ…
icons-choose-aria = インスタンスアイコンを選択
icons-custom-desc = ディスクからPNG、JPG、SVG、WEBP、またはICOを選択します。ファイルはインスタンスディレクトリにコピーされるので、インスタンスは自己完結型のままです。
icons-copying = … のコピー
icons-choose-file = ファイルを選択してください…

## Accent picker

accent-builtin = ビルトイン
accent-preset-title = { $name } accent
accent-preset-aria = { $name } アクセントカラー
accent-custom = カスタムアクセントカラー
accent-hex = アクセントHEX値
accent-invalid = 不正な16進数
accent-live = ライブプレビュー

## 3D skin viewer

skin-3d-unavailable = 3Dプレビューが利用できません
skin-outer-toggle = 帽子/ジャケットの外側レイヤーを切り替える
skin-outer = Outer layer: { $state}

## Servers

servers-title = サーバー & P2P
servers-new = 新しいサーバー
servers-scanning = サーバーのスキャン…
servers-empty-title = ローカルサーバーはまだありません
servers-empty-body = ウィザードで作成する — バニラ、ペーパー、パープル、ファブリック、またはRustネイティブカボチャMC。
server-state-running = 実行中
server-state-starting = 開始
server-state-stopping = 停止中
server-state-stopped = 停止しました
server-connect = Minekube Connect
server-tunnel-active = トンネルが有効です
server-waiting-endpoint = エンドポイント… を待機中
server-offline = オフライン
server-copy-share = 共有リンクをコピー
server-start-tunnel = トンネルの有効化を開始
server-reinstall-connect = (再)Connect プラグインをインストール
server-offline-notice = Offline Server Notice: online-mode=falseを使用すると、ユーザー名や偽装管理者UUIDを使用して誰でも接続できます。
server-install-authme = AuthMeReloaded をインストール(オフラインサーバーに推奨)
server-graceful-stop = 優雅な停止
server-start = 開始
server-restart = 再起動
server-open-folder = フォルダを開く
server-edit-properties = プロパティを編集
server-delete = 削除
server-no-output = まだ出力がありません — サーバーを起動します。
server-console-running = コンソールコマンド…
server-console-stopped = 最初にサーバーを起動する
server-props-aria = サーバーのプロパティを編集
server-props-title = server.properties — { $id}
server-props-saved = プロパティが保存されました。サーバーを再起動して適用します。
server-action-failed = サーバーアクションに失敗しました
server-save-failed = 保存に失敗しました
server-authme-installed = AuthMeReloaded をプラグイン/にインストールしました。
server-connect-installed = Minekube プラグインを plugins/ にインストールした。
server-share-copied = 共有アドレスがコピーされました - 友達に送信します！
server-share-copy-failed = コピーに失敗しました — アドレスを手動で選択します。
server-delete-title = サーバーを削除しますか？
server-delete-message = これにより、サーバーディレクトリとその中のすべてのファイルが削除されます。
server-created = Server { $name } を作成しました。
server-orphaned-badge = 孤立した(ランニング)
server-kill-orphaned = 孤立したプロセスを殺してください
server-connect-status-disabled = 無効
server-connect-instructions = サーバーが実行されている間、友達は共有アドレスを介してインターネットに参加します - ポート転送なし. アドレスは、yourname.connect.minekube.netのように見えます.
server-connect-enable = 接続を有効化
server-connect-disable = 接続を無効にする
server-connect-install = プラグインをインストール
server-connect-remove = 接続を削除
server-connect-enabled-toast = Minekube Connectを有効にする — プラグインは次のサーバーの起動時にインストールされます。
server-connect-disabled-toast = Minekube Connectが無効になっています。
server-connect-removed = Minekube Connectプラグインを削除しました。
# server control panel
servers-manage = 管理
server-tab-console = コンソール
server-tab-files = ファイル
server-tab-properties = プロパティー
server-tab-startup = Startup
server-tab-backups = バックアップ
server-tab-network = ネットワーク
server-metric-cpu = CPU
server-metric-memory = メモリ
server-metric-disk = ディスク
server-metric-uptime = 稼働時間
server-metric-state = 都道府県：
server-metric-disk-hint = サーバーフォルダの合計サイズです。
server-address-label = サーバーアドレス
server-address-copied = サーバーアドレスがコピーされました。
server-copy-address = サーバーのアドレスをコピー
server-props-native-hint = ネイティブサーバーはPumpkin.tomlにポートを保持します — サーバーポートのみがここで適用されます。
server-startup-preview = 起動コマンド
server-startup-memory-min = 最小メモリ (MIB)
server-startup-memory-max = 最大メモリ (MiB)
server-startup-port = ポート
server-startup-jvm-flags = カスタム JVM フラグ
server-startup-jvm-hint = スペースで区切られた; メモリフラグの前に挿入されます。
server-startup-java = Java ランタイム:
server-startup-java-hint = Blankはサーバーバージョンに最適な自動検出ランタイムを選択します。
server-startup-eula = EULAの自動承認
server-startup-eula-hint = eula=true を書きます。offはeula.txtを編集するまで保留中です。
server-startup-running-block = 起動を編集する前にサーバーを停止します。
server-startup-saved = 起動が保存されました - 次の起動時に適用されます。
server-files-name = 名前
server-files-size = サイズ
server-files-modified = 修正されました
server-files-new-folder = 新規フォルダ
server-files-folder-name = フォルダ名
server-files-folder-created = フォルダが作成されました。
server-files-upload = ファイルをアップロード
server-files-uploaded = { $count } ファイルがアップロードされました。
server-files-archive = 選択されたアーカイブ
server-files-archived = Archived to { $name}
server-files-delete-selected = 選択したものを削除
server-files-delete-confirm = Delete { $count } selected entries?
server-files-deleted = { $count } item(s) deleted.
server-files-not-editable = ここではテキスト設定のみ編集できます — 他のファイルではフォルダを開くを使用します。
server-files-empty = このフォルダは空です。
server-files-editor-title = テキストエディター
server-files-unsaved = 保存されていない変更
server-files-discard = 破棄する
server-files-saved = ファイルを保存しました。
server-backups-desc = バックアップは、ワールドとIDをサーバーのバックアップフォルダに圧縮します。
server-backups-create = バックアップを作成
server-backups-created = 作成済み
server-backups-created-toast = バックアップが作成されました。
server-backups-empty = まだバックアップはありません。
server-backups-restore = バックアップを復元しますか？
server-backups-restore-confirm = Restore { $name } over the current server files?
server-backups-restored = バックアップが復元されました — 適用するサーバーを再起動します。
server-backups-delete-confirm = Delete { $name}?
server-network-connect-desc = Minekube Connectはこのサーバーにパブリック共有アドレスを与えます。作成ウィザードで有効にしてください。

## New server wizard

newserver-title = 新しいサーバー
newserver-aria = 新しいサーバー
newserver-step1 = サーバーソフトウェアを選択します。
newserver-checking = 利用可能なバージョンの確認…
newserver-cpu = Host CPU target: { $target } — ネイティブビルドがそれに一致します ({ $label})。
newserver-step2 = { $software }のバージョンを選択します。
newserver-fetching = バージョンの取得…
newserver-step3 = 名前、ポート、メモリ。
newserver-name = サーバー名
newserver-name-placeholder = 私のサーバー
newserver-port = ポート
newserver-memory = メモリ: { $min }-{ $max } MiB
newserver-max-below-min = メモリ容量が最小以下です — フラグはスキップされます。
newserver-step4 = 誰がサーバーにアクセスできますか？
newserver-local = ローカルのみ
newserver-local-desc = LAN と localhost — トンネルはありません。
newserver-connect = Minekube Connectトンネルを有効にする
newserver-connect-desc = 友達はポート転送なしでインターネット上で参加します (connect.minekube.com).
newserver-offline = オフライン モード (online-mode=false)
newserver-offline-desc = サードパーティクライアントのクラックを許可します。TwilightMCはこれらのサーバーにAuthMeReloadedを推奨します。
newserver-offline-warning = Offline Server Notice: online-mode=falseを使用すると、誰でもユーザー名またはスプーン管理者UUIDを使用して接続できます。その後、AuthMeReloaded をサーバーカードから1クリックでインストールできます。
newserver-create = サーバーを作成
newserver-creating = … の作成
newserver-next-networking = 次へ: ネットワーク
newserver-next = 次へ
newserver-back = 戻る
software-paper-note = 高性能Bukkitサーバー
software-purpur-note = ペーパーフォーク、設定可能最大値
software-vanilla-note = 公式Mojangサーバー
software-fabric-note = 軽量モジュールローダー
software-pumpkin-note = マルチスレッドのネイティブサーバー
software-velocity-note = 現代のプロキシ (ワールドなし)
software-forge-note = Mod loader — 自動インストーラ
software-neoforge-note = Mod ローダー、自動インストーラ
software-steel-note = ネイティブサーバー、自動ダウンロード

## BareBones gate

barebones-title = BareBonesテンプレートが必要です
barebones-aria = BareBonesテンプレートが必要です
barebones-message = CleanroomMCでは、1.12.2を安全に起動するには、BareBonesテンプレート(Cleanroom)Mod(Fugue、MixinBooter、ConfigAnytime、Scalar Legacy)が必要です。
barebones-install = Modrinth からコア Mod をインストールする — キーは必要ありません
barebones-install-note = Fugue, MixinBooter, ConfigAnytime for 1.12.2 (forge)
barebones-import = ダウンロードした .zip… をインポート
barebones-import-note = CurseForge パック ZIP (manifest.json + overrides/)
barebones-open = CurseBoneでBareBonesテンプレートを開く
barebones-open-note = zipファイルをダウンロードし、上にインポートしてください
barebones-scalar = Scalar LegacyはCurseForgeのみ:1クリックインストールは他の3つをカバーし、ゲートはそれなしで通過します。
barebones-close = 閉じる
barebones-launch = 1.12.2を起動
barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.
barebones-scalar-note = Scalar LegacyはCurseForgeのみで、スキップされました。ゲートがない場合は、完全なBareBonesジップをインポートします。
barebones-imported =
    Imported { $name } { $version }: { $count } { $count ->
        [one] オーバーライドファイル
       *[other] ファイル
    }。
barebones-skipped =
    { $count } { $count ->
        [one] listed mod file was
       *[other] listed mod files was
    } not downloaded — CurseForge API key in Settings > API Keys to fetch them automatically.
barebones-import-filter = CursForgeのmodpack
barebones-import-title = CurseForge の modpack zip をインポート

## Install prompts

install-modpack-title = Install Modpack
install-modpack-drop = ここに.mrpackまたは.twpackをドロップ
install-modpack-or-paste = またはパス/URLを以下に貼り付けてください
install-modpack-placeholder = C:\downloads\pack.mrpack | https://modrinth.com/…
install-modpack-installing = … のインストール
install-modpack-install = .mrpackをインストール
delete-title = インスタンスを削除
delete-body = Delete { $name } and all of its game files?
delete-move-trash = ゴミ箱に移動
delete-move-trash-title = フォルダをインスタンスルートの横にある .twilight-trash に移動します。
delete-permanently = 完全に削除
delete-permanently-title = このインスタンスディレクトリを永久に削除します。
prompt-rename-title = インスタンスの名前を変更
prompt-rename-message = { $name }の新しい表示名を選択します。
prompt-rename-placeholder = インスタンス名
prompt-rename-confirm = 名前の変更
dialog-export-instance = インスタンスをエクスポート
dialog-export-twpack = インスタンスを .twpack としてエクスポート
dialog-export-zip = インスタンスを .zip としてエクスポート
filter-zip-archive = Zipアーカイブ
filter-twilight-pack = トワイライトパック
filter-images = 画像
filter-mods = Mods
edit-add-mods-title = MODを追加
dev-warning-banner = Unsupported / Developer Mode: Unsigned developer builds, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1, --developer-single-playerはサポートされておらず、ワールドを破損したり、セーブを破損したりする可能性があります。
dev-copy-command-unredacted = 未編集の起動コマンドをコピー（トークンが含まれています）
dev-copied-command-unredacted = 未編集の起動コマンドがコピーされました。非公開にしてください。
dev-unredacted-warning = このコマンドにはライブセッショントークンが含まれています。ローカルデバッグ用にのみコピーして共有することはありません。
dev-provenance = Provenance
settings-dev-horizon = Horizon開発者フラグ
settings-dev-horizon-desc = これらのフラグは Horizon (ネイティブ Rust) 起動のみに影響を与え、Developer Mode が有効になっている間のみ注入されます。
settings-dev-horizon-offline = HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 (build-from-source / unsigned)
settings-dev-horizon-single-player = パス --developer-single-Player
settings-dev-horizon-allow-unsigned = 未署名またはローカルビルドからのソースのHorizonバイナリを許可する
settings-dev-rss = ランチャープロセスRSS
settings-dev-cas-blobs = CAS blobs
settings-dev-cas-size = CAS size
settings-dev-last-launch = 最終起動フェーズ
settings-dev-phase-preflight = プリフライト
settings-dev-phase-assets = アセット
settings-dev-phase-natives = <unk>
settings-dev-phase-spawn = スポーン
settings-dev-phase-total = 合計
settings-dev-ms = { $value } ms
settings-dev-no-launch = 打ち上げはまだ測定されていません。
settings-dev-history = 開発者の起動履歴
settings-dev-history-desc = 開発者モードで行われた起動のためのバウンド・プロベンス・ログ。
settings-dev-history-clear = 履歴を消去
settings-dev-history-clear-confirm = 記録された開発者向け起動をすべて終了しますか？
settings-dev-history-cleared = 開発者の起動履歴を消去しました。
settings-dev-history-empty = 開発者の起動が記録されていません。
settings-dev-history-flags = フラグ
settings-dev-config-redacted = 敏感なキーとトークンは自動的に編集されます。
dev-mode-tap-hint = 開発者モードのロックを解除するには、さらに { $remaining } をタップします。
dev-mode-disabled = 開発者モードが無効になりました。
dev-mode-active = 開発者モード
dev-mode-badge = 開発者
settings-dev-master = アプリ開発者モードを有効にする
settings-dev-master-desc = 診断、デバッグフラグ、Horizon開発者証明のためのマスタースイッチ。オフにすると、すべての開発者ツールがすぐに非表示になります。
about-brand-title = TwilightMC { $channel } v{ $version}
about-workspace = ワークスペース v{ $version}
about-host = Host { $os } / { $arch}
about-updates-title = 更新
about-updates-desc = 更新は常にあなたの選択です: TwilightMCは、バックグラウンドでサーバーをポーリングしたり、クリックせずに何もインストールしたりすることはありません。
about-updates-deferred = ベータ版前のロードマップには、チャネル対応の「アップデートの確認」ボタンがあります。それまでは、リリースページを使用してタグとチェックサムを確認してください。
about-update-channel = チャンネルを更新
about-update-check = アップデートの確認
about-update-checking = Checking GitHub Releases…
about-update-current = 現在のバージョン: { $version}
about-update-latest = Latest on { $channel }: { $tag}
about-update-newer = 新しいリリースが利用可能です。
about-update-current-ok = このチャンネルは最新です。
about-update-open = リリースページを開く
about-update-notes = リリースノート
about-update-error = 更新チェックに失敗しました: { $error}
about-update-checksums = ダウンロードしたビルドを実行する前に checksums.sha256 を確認します。
about-channels-title = チャンネルの概要
about-channel-stable = 安定版
about-channel-stable-desc = 完全にサポートされているリリース; バグ修正は最新の安定した未成年者にのみ適用されます。
about-channel-star = スター (ベータ版)
about-channel-star-desc = ベータブランチから機能が完全にフリーズします。そこにはバグ修正とポーランドしかありません。
about-channel-bolide = Bolide (Alpha)
about-channel-bolide-desc = 高速移動のプレビュービルド; バージョン間でフォーマットやフラグが変更される場合があります。
about-channel-snapshot = Snapshot
about-channel-snapshot-desc = メインからビルドをローリングし、プッシュごとに置き換えます。パッチを当てたことはありません。
about-ecosystem-title = エコシステムとサポート
about-link-issues = バグを報告
about-link-tangled = Tangled ミラー (read-only)
about-link-crowdin = Crowdin 翻訳
about-link-cas = crates.ioにトワイライト-カスが
about-link-discord = Discordコミュニティ
about-support-title = 自発的支援
about-support-desc = TwilightMCは無料、広告なし、テレメトリーなし:化粧品は販売されることはありません。 Kofiの貢献は自発的で、将来のコード署名コストに向かっています。
about-security-title = セキュリティとライセンス
about-security-desc = バイナリは未署名です。checksums.sha256 に対してダウンロードを確認し、実行する前にパブリックGitHubアクションワークフローからそれらを再現します。
about-license-desc = マルチティアライセンス: ユーティリティクレート(twilight-caseを含む)はApache-2.0、ランチャーとアプリクレートはAGPL-3.0以降です。
about-credits-desc = クレジット: Prism Launcher、FreesmLauncher、Modrinth、Horizon、Catppuccin、Twitter Tweji(CC-BY 4.0)は、cheryy_on_topとBlind/Deafのアクセシビリティのインスピレーションを与えてくれたmimojiのおかげです。
about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Java の自動ダウンロード
settings-java-autodownload-open = Javaを自動ダウンロード...
settings-java-autodownload-desc = 検証済みのJDK / JRE を公式ベンダーから構成された Java Runtime フォルダーにダウンロードします。公開済みのチェックサムは抽出前に検証されます。
java-download-vendor = 仕入先
java-download-major = Java バージョン
java-download-image-type = パッケージの種類
java-download-action = ダウンロードとインストール
java-download-working = Java { $major }のダウンロード。
java-download-done = インストール済みJava { $major }: { $path}
java-download-error = ダウンロードに失敗しました: { $error}

## Launcher Home

nav-home = ホーム
page-home-title = ホーム
page-home-subtitle = ライブラリを一目で確認できます
home-eyebrow = TwilightMCランチャー
home-welcome = おかえりなさい。{ $name}
home-welcome-guest = トワイライトMCへようこそ
home-resume-hint = あなたの最後のセッション：{ $name}
home-resume-empty = 再生を開始するインスタンスを選択
home-resume-title = 最後に再生されたインスタンスを起動
home-resume = 最後の再生を再開
home-recent = ジャンプイン
home-open-library = ライブラリを開く
home-play = 再生
home-open = 開く
home-open-title = インスタンスフォルダーを開く
home-never-played = 一度もプレイしない
home-playtime-minutes = { $count } min played
home-playtime-hours = { $count } h played
home-no-recent = 最近プレイしたインスタンスはまだありません。ライブラリから追加して開始してください。
home-discover = Modrinth で発見
home-discover-desc = 話題のコミュニティプロジェクトは、需要に応じて取り上げられます。広告もスポンサーもありません。
home-filter-mods = Mods
home-filter-modpacks = Modパック
home-discover-loading = プロジェクトを読み込み中…
home-discover-offline = オフライン — Modrinth に到達できませんでした。
home-discover-empty = 現在トレンドはありません。
home-retry = 再試行する
home-install = インストール
home-installed = インストール済み{ $name}
home-need-instance = 最初にインスタンスを作成し、次にHomeからModをインストールします。
home-view-project = 表示
home-system = システムスナップショット
home-servers-card = サーバー & P2P
home-servers-card-desc = サーバーとピア接続を管理します
home-cas-card = CASスペースを保存しました
home-cas-card-desc = 共有リンクストアで { $size}

## Crash report (opt-in, anonymized)

settings-crash-title = 匿名のクラッシュレポート
settings-crash-desc = デフォルトではオフになっています。何もバックグラウンドで収集または送信されません。 クラッシュが編集されたレポートのプレビューを開き、コピーするか、問題を開くか、送信するかを決定します。
settings-crash-enabled = クラッシュレポートのプレビューを有効にする
settings-crash-prompt = クラッシュレポートを送信する前に確認する
settings-crash-endpoint = レポートエンドポイント
settings-crash-endpoint-hint = format@@0 ボタンで使用される任意の HTTPS エンドポイント。
settings-crash-saved = クラッシュレポートの設定が保存されました。
crash-title = クラッシュレポート（匿名）
crash-warning = 以下のすべての行を確認してください。送信をクリックしない限り何も送信されません。
crash-close = 閉じる
crash-no-endpoint = エンドポイントが設定されていません — レポートをコピーするか、課題を開きます。
crash-error = 送信に失敗しました: { $error}
crash-sending = … を送信中
crash-sent = レポートを送信しました。
crash-copied = クリップボードにコピーしました。
crash-disable = 次回から表示しない
crash-copy = レポートをコピー
crash-issues = 課題トラッカーを開く
crash-send = レポートを送信

## Developer debug protocol

settings-dev-debug-protocol = Debug protocol
settings-dev-debug-protocol-warning = 開発者モードのみです。これらのエンドポイントはローカルランチャーの状態を表示します — それらをlocalhostにバインドし、どこにも公開する前にAPIキーを必要とします。
settings-dev-debug-http-plain-warning = Plain HTTP: トラフィックは暗号化されていません。
settings-dev-debug-no-auth-warning = API キーが設定されていません。すべてのローカル発信者が信頼されています。
settings-dev-debug-http-enabled = HTTP デバッグエンドポイントを有効にする
settings-dev-debug-protocol-port = ポート
settings-dev-debug-http-tls = TLS を使用
settings-dev-debug-http-bind = デフォルトで127.0.0.1にバインドされました。
settings-dev-debug-mcp-enabled = MCPエンドポイントを有効にする
settings-dev-debug-mcp-port = MCP ポート
settings-dev-debug-mcp-bind = デフォルトで127.0.0.1にバインドされました。
settings-dev-debug-require-key = APIキーが必要
settings-dev-debug-no-key = キーが生成されていません
settings-dev-debug-generate-key = キーを生成
settings-dev-debug-clear-key = クリア
settings-dev-debug-copy-key = コピー
settings-dev-debug-cert = 証明書
settings-dev-debug-cert-pending = まだ生成されていません
settings-dev-debug-copy-cert = パスをコピー
settings-dev-debug-scopes = スコープの読み取り
settings-dev-debug-copy-mcp = MCP 設定をコピー
settings-dev-debug-protocol-refresh = 更新
settings-dev-debug-protocol-export = トレースをエクスポート
settings-dev-debug-skill-path = Debug skill
settings-dev-debug-protocol-empty = デバッグイベントはまだ捕捉されていません。
settings-dev-debug-key-generated = API キーを生成しました。
settings-dev-debug-copied = クリップボードにコピーしました。

## Packs

packs-delete-title = Remove { $name}
wizard-modrinth-packs = Modrinth Modpacks
wizard-modrinth-search = Modrinthのmodパックを検索…
wizard-technic-packs = Technic Modpack
wizard-technic-search = 「Search Technic」のMODパックを検索…
wizard-atlauncher-packs = ATLauncher Modpack
wizard-atlauncher-search = ATLauncherのMODパックを検索…
wizard-atlauncher-loading = ATLauncherのMODパックを読み込み中…
wizard-atlauncher-empty = この検索に一致するATLauncher modpackはありません。
wizard-atlauncher-mc = Minecraft { $version}
wizard-ftb-title = 獣に餌を与える
wizard-ftb-import-only = FTBパックは輸入専用です。FTBアプリまたは飼料からパックをダウンロードしてください。 では、ここでアーカイブをインポートします。TwilightMC は FTB API キーを使用しません。
wizard-ftb-import-action = FTBパックをインポート
wizard-pack-version = バージョン
wizard-pack-install = インストール
wizard-pack-installing = … のインストール
settings-services-pastebin = Pastebin サービス
settings-services-pastebin-desc = オプションのログ / クラッシュのアップロードと共有。タイプ、ベース URL とトークンは継続されます。空白のベース URL はサービスのデフォルトを使用します。
settings-pastebin-type = サービスの種類を貼り付け
settings-pastebin-base-url = ベースURL
settings-pastebin-token = API token
settings-pastebin-token-placeholder = 省略可能
settings-services-servers = サービスサーバー
settings-metadata-server = メタデータサーバー
settings-metadata-server-desc = カスタム Meta v1 ベース URL; blank = デフォルト Mojang/Prism/Freesm フェイルオーバー チェーン。
settings-assets-server = 資産サーバー
settings-fml-libraries-server = 従来の FML ライブラリサーバー
settings-fml-libraries-server-desc = カスタムレガシーForge/FMLライブラリベースURL(Minecraft 1.5.2以前);blank = default。
settings-user-agent = ユーザーエージェント
settings-use-default = デフォルトを使用
settings-services-api-keys = API キー
settings-msa-client-id = Microsoft Authentication (MSA Client ID)
settings-msa-client-id-desc = カスタムオーバーライド; blank = built default.
settings-modrinth-token = モドリンス (モドリンス トークン)
settings-modrinth-token-placeholder = オプションの個人トークン
settings-modrinth-token-desc = オプションの personal token attached via Authorization when configured; blank = keyless . Never shown after saving.
settings-technic-key = Technic (Technic API / Platform Key)
settings-technic-api-base = テクニックAPIベースURL
settings-polyplus = PolyPlus
settings-polyplus-url = PolyPlus URL
settings-services-saved = サービスを保存しました。
wizard-curseforge-packs = CurseForge Modpacks
wizard-curseforge-search = CurseForge のmodpacksを検索…
wizard-curseforge-keyless = CurseForge には API キーが必要で、統合が有効になっています。設定 -> サービス -> API キー -> CurseForge で設定してください。
wizard-curseforge-manual-fallback = 手動でダウンロードするにはブラウザで開く
worlds-browse-curseforge = CurseForge の世界を閲覧する
worlds-curseforge-title = CurseForgeワールド
worlds-curseforge-notice = CursForgeワールドにはCurseForgeが有効になっている+APIキーが必要です。配布のためにワールドがブロックされている場合は、ブラウザで開いて手動でインポートしてください。
worlds-curseforge-install = インストール
worlds-curseforge-blocked = 配信のためブロックされました
worlds-curseforge-installed = CurseForge のワールドがインストールされました。
settings-pastebin-type-custom = カスタム
platform-custom = カスタム
platform-import = インポート
platform-atlauncher = ATLauncher
platform-curseforge = CurseForge
platform-ftb = FTB
platform-modrinth = モドリンス
platform-technic = Technic
loader-none = なし
loader-neoforge = NeoForge
loader-forge = 鍛造する
loader-fabric = 生地
loader-quilt = キルト（キルト）
loader-ornithe = Ornithe
loader-liteloader = LiteLoader
loader-cleanroom = Cleanroom
loader-legacy-fabric = レガシーファブリック
loader-horizon = Horizon (Rust)
browse-search-worlds-curseforge = CurseForge のワールドを検索します。
browse-worlds-subtitle = CurseForge - { $instance } - MC { $version}
browse-worlds-filter = ダウンロードのみ
browse-worlds-no-downloadable = このフィルタに一致するダウンロード可能なワールドはありません。
browse-worlds-searching = CurseForgeを検索中
browse-worlds-files-loading = ワールドファイルを読み込み中です。
browse-worlds-select = それを調べるワールドを選択します。
browse-worlds-files-empty = このワールドのファイルはありません。
browse-worlds-file-version = ワールドファイル
browse-worlds-download-install = ワールドのダウンロードとインストール
browse-worlds-installing = ワールドをインストールしています
browse-worlds-blocked-fallback = このワールドは配布のためにブロックされています。手動でダウンロードするには、CurseForge のページをブラウザで開いてください。
browse-worlds-open-page = CurseForge のページを開く
browse-worlds-file-meta = MC { $versions } - { $date}
browse-worlds-blocked-file = 配信のためブロックされました
download-stage-downloading = ダウンロード中
download-stage-installing = インストール中
download-stage-resolving = 解決中
download-stage-extracting = 抽出
edit-components-loader-version = ローダーバージョン: { $version}
edit-components-loader-latest = 最新の安定版
edit-loader-title = Modローダーの変更
edit-loader-desc = このインスタンスのメタデータを更新します。ローダーアーティファクトは起動時にダウンロードされます。現在、ファイルはコピーされません。
edit-loader-horizon-note = Horizon はネイティブの Rust エンジンであり、ここから切り替えることはできません。
edit-select-loader = Mod loader
edit-loader-version = ローダーのバージョン（空白の場合は最新の安定版）
edit-loader-save = ローダーを適用
edit-loader-saving = 申し込み中。
edit-loader-saved = Modローダーを更新しました。
edit-vanilla-title = Modローダーがインストールされていません
edit-vanilla-desc = VanillaとHorizonインスタンスはModを実行できません。バージョンコンポーネントにFabric、Quilt、Forge、NeoForge、または他のサポートされているローダーをインストールしてから、Modを追加してください。
edit-vanilla-install = Install a mod loader
edit-download-mods-vanilla = Modをダウンロードする前にModローダーをインストールしてください。
edit-show-incompatible = 互換性のないものを表示
edit-sort-enabled = 有効
edit-sort-name = 名前
edit-sort-version = バージョン
edit-sort-size = サイズ
edit-sort-modified = 修正されました
edit-mods-no-match = このフィルターと一致するMODはありません。
edit-mod-actions = アクション
edit-mod-details = Mod details
edit-mod-enabled = 有効
edit-mod-disabled = 無効
edit-mod-description-empty = このmodのメタデータには説明がありません。
edit-mod-mc-version = Minecraft
edit-mod-filename = ファイル
edit-mod-incompatible-badge = 互換性がありません
edit-mod-incompatible-version = このmodはMinecraft { $version }用に構築されていません。
edit-select-mod-hint = メタデータを調べるためにModを選択し、有効化、無効化、削除します。
edit-view-configs = 設定を見る
edit-view-configs-title = インスタンスの設定フォルダを開きます
mod-show-incompatible = 互換性のないものを表示
mod-incompatible = 互換性がありません
mod-incompatible-title = 互換性のないバージョン
mod-incompatible-confirm = このバージョンはインスタンスのバージョンやローダーと一致しません。インストールしますか？
mod-install-anyway = とにかくインストール
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)
curse-blocked-title = Some mods couldn't be downloaded automatically
curse-blocked-explain = These CurseForge mods are blocked for third-party distribution or couldn't be resolved. Download them in your browser, then TwilightMC installs matching jars into minecraft/mods automatically.
curse-blocked-mod-name = Mod
curse-blocked-open = Open
curse-blocked-open-all = Open All
curse-blocked-downloads-watcher = Watching your Downloads folder for matching .jar files
curse-blocked-watching = Watching Downloads
curse-blocked-installed = Installed
curse-blocked-still-missing = Still missing
curse-blocked-exact-url = Exact download URL
# Modgrade security & malware checking (https://modgrade.com/api)
modgrade-attribution = Security data by Modgrade
modgrade-view-page = View on Modgrade
modgrade-confirmed-malware = 確認されたマルウェア
modgrade-warning = セキュリティ警告
modgrade-blocked-download = ブロックされたダウンロード: このプラットフォームでマルウェアが確認されました
modgrade-not-checked = 未チェック
modgrade-offline = オフライン: キャッシュされたセキュリティデータの使用
modgrade-feed-enabled = Modgradeマルウェアフィード（オフライン、ゼロテレメトリ）
modgrade-live-lookup-enabled = ライブプロジェクトの検索をModgrade（オプトイン）
modgrade-settings-section = Modgradeのセキュリティ
