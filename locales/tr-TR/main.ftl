# TwilightMC launcher — English (US), canonical source and fallback.
# Keep icon glyphs out of this file: render them from LauncherIcon/Twemoji.


## Common

common-cancel = İptal et

common-save = Kaydet

common-close = Kapat

common-open = Aç

common-reset = Sıfırla

common-restore = Geri Yükle

common-delete = Sil

common-clear = Temizle

common-copy = Kopyala

common-rename = Adını değiştir

common-back = Geri

common-next = Sonraki

common-add = Ekle

common-retry = Tekrar dene

common-refresh = Yenile

common-loading = … dosyası yükleniyor

common-unknown = bilinmiyor

common-none = yok

common-on = üzerinde

common-off = kapalı

common-active = Etkin

common-default = varsayılan

common-custom = özel

common-ok = Tamam

backend-unavailable = Bu önizleme sürümünde Tauri arka ucu kullanılamıyor.

app-document-title = TwilightMC

## Alerts and toasts

alert-title = Uyarı

alert-cancel = İptal et

alert-ok = Tamam

toast-dismiss = Kapatmak için tıklayın

toast-region-label = Bildirimler

toast-logs-copied = Günlükler panoya kopyalandı.

toast-copy-failed = Kopyalama başarısız: { $error }

toast-launch-failed = Başlatma başarısız: { $error }

toast-renamed = Adı { $name } olarak değiştirildi.

toast-rename-failed = Yeniden adlandırma işlemi başarısız oldu: { $error }

toast-exported-twpack = { $name } dosyasını .twpack olarak dışa aktarıldı.

toast-export-failed = Dışa aktarma başarısız: { $error }

toast-shortcut-created = Kısayol oluşturuldu: { $path }

toast-shortcut-failed = Kısayol başarısız: { $error }

## Application shell

app-name = TwilightMC

app-channel = Beta

app-version = TwilightMC { $version }

nav-instances = Örnekler

nav-servers = Sunucular ve P2P

nav-downloads = İndirmeler

nav-settings = Ayarlar

nav-accounts = Hesaplar

nav-add-instance = Örnek Ekle

nav-manage-accounts = Hesapları yönet

nav-manage-signin = yönet ve oturum aç

nav-expand-sidebar = Kenar çubuğunu genişlet

nav-collapse-sidebar = Kenar çubuğunu daralt

nav-back-instances-title = Örnek kütüphanesine geri dön

mode-launcher = Başlatıcı

mode-client = Müşteri

status-ready = Hazır

status-launching = { $name } komutunu çalıştırma…

status-launching-server = { $name } → { $server } komutunu çalıştırma…

status-launching-world = { $name } komutunu çalıştırma → "{ $world }" dünyası…

status-launch-failed = Başlatma başarısız oldu

status-modpack-installed = Mod paketi yüklendi.

status-instance-trash = Örnek çöp kutusuna taşındı.

status-instance-deleted = Örnek silindi.

status-moved-group = { $name } adresini { $group } adresine taşıdım.

status-ungrouped = { $name } grubu kaldırılmıştır.

status-copied = { $name } adresinden kopyalandı.

status-copy-failed = Kopyalama başarısız: { $error }

status-renamed = { $name } adresinin adı { $newName } olarak değiştirildi.

status-exported = { $path } adresine aktarıldı.

status-packing = 7z ile sıkıştırma…

status-shortcut-created = Kısayol oluşturuldu: { $path }

status-instance-created = { $name } örneği oluşturuldu.

status-twpack-imported = .twpack dosyası içe aktarıldı.

status-file-picker-unavailable = Bu sürümde dosya seçici kullanılamıyor.

status-java-saved = Java ayarları kaydedildi.

status-folders-updated = Klasörler güncellendi.

status-staging-cleaned = Sahne temizlendi.

page-instances-title = Örnekler

page-instances-subtitle = Kütüphaneniz — sihirbazı açın ya da bir paket ekleyin.

page-servers-title = Sunucular ve P2P

page-servers-subtitle = Minekube Connect tüneli ile yerel sunucular oluşturun ve çalıştırın.

page-downloads-title = İndirmeler

page-downloads-subtitle = Doğrudan indirmeler daha sonraki bir aşamada eklenecek.

header-back-instances = Örneklere Geri Dön

action-add-instance = Örnek Ekle

action-instance-folder = Örnek Klasörü

action-install-mrpack = Install .mrpack

action-install-mrpack-title = Install a Modrinth .mrpack into a new instance

action-settings = Ayarlar

filter-instances = … öğelerini filtrele

console-title = Konsol Çekmecesi (Gerçek zamanlı günlükler)

console-running = koşma

console-clear = Temizle

console-copy = Kopyala

console-kill = Öldür

console-hide = Gizle

console-collapse = Konsolu daralt

console-expand = Konsolu genişlet

console-collapse-short = Daralt

console-kill-title = Oyun sürecini sonlandır

console-empty = Oyunu başlattığınızda oyun ekranı burada görünür.

console-kill-requested = öldürme talebi

console-exit-code = Launcher, işlemin { $code } çıkış koduyla veya 0x{ $hex } değeriyle sonlandırıldığını tespit etti.

## Instance grid and card

grid-aria = Örnekler

grid-no-match = "{ $query }" ifadesiyle eşleşen hiçbir örnek bulunamadı.

grid-empty-title = Henüz örnek yok

grid-empty-body = Bir sürüm listesinden oluşturun ya da bir .mrpack / .twpack dosyasını sihirbaza sürükleyip bırakın.

grid-add = Örnek Ekle

instance-never-played = Hiç oynamadım

instance-menu = Menü

instance-play = Oyna

instance-edit = Örneği Düzenle

instance-open-folder = Klasörü Aç

instance-view-logs = Günlükleri Görüntüle

instance-delete = Sil

instance-meta-never = Minecraft { $version }

instance-meta-played = Minecraft { $version }, en son { $date } tarihinde oynandı, toplam oynama süresi { $duration }

instance-mods-count =
    { $count } { $count ->
        [one] mod
       *[other] modlar
    } yüklü

instance-name = Örnek adı

## Instance context panel

ctx-aria = Seçilen örneğin ayrıntıları

ctx-close-title = Paneli kapat (Esc)

ctx-close-aria = Seçimi temizle ve örnek panelini kapat

ctx-change-icon-title = Örnek simgesini değiştir

ctx-change-icon-aria = Bu örneğin simgesini değiştir

ctx-rename-title = Örneği yeniden adlandır

ctx-rename-aria = Örneği yeniden adlandır

ctx-group = Grup

ctx-launch-title = { $name } adresini aç

ctx-launch-running = Bir oyun halihazırda çalışıyor

ctx-kill-title = Koşu oyununu durdurun

ctx-change-group-title = Bu örneği başka bir gruba taşı

ctx-group-none = Hiçbir grup yok

ctx-new-group = Yeni grup…

ctx-add-group = Ekle

ctx-folder-title = Örnek klasörünü açar

ctx-folder-unknown = Depolama yeri bilinmiyor

ctx-export-zip-title = Bu örneği .zip dosyası olarak dışa aktar

ctx-export-twpack-title = Bu örneği sıkıştırılmış bir .twpack (7z) dosyası olarak dışa aktar

ctx-copy-title = Bu örneği kopyala

ctx-shortcut-title = Bu örneği çalıştıran bir masaüstü kısayolu oluşturun

action-launch = Başlat

action-kill = Öldür

action-edit = Düzenle

action-change-group = Grubu Değiştir

action-folder = Klasör

action-export = Dışa Aktar

action-export-twpack = .twpack dosyasını dışa aktar

action-copy = Kopyala

action-delete = Sil

action-shortcut = Kısayol Oluştur

action-rename = Adını değiştir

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

client-no-account = Seçili bir hesap yok

client-no-account-body = Karakterinizi burada görmek için bir hesap seçin veya oluşturun.

client-open-accounts = Hesap yöneticisi aç

client-skin-title = PNG arka planını değiştir

client-cape-title = PELERİN PNG DOSYASINI DEĞİŞTİR

client-reset-title = Varsayılan görünüme geri dön

client-skin = Skin…

client-cape = … Burnu

client-reset = Sıfırla

client-quick-launch = Hızlı başlatma

client-no-instances = Henüz örnek yok

client-console-title = Konsol çekmecesini açın

client-console = Konsol

client-launch = OYUNU BAŞLAT

client-game-running = … 'DA OYUN ÇALIŞTIRMA

client-no-instance = hiçbir örnek seçilmedi

client-my-servers = Sunucularım

client-servers-note = burada neyin yaşayacağına sadece sen karar verirsin

client-join = Katılın

client-join-title = { $address } ile { $instance } adreslerini birleştirin

client-remove-pin = Sunucularımdan kaldır

client-no-pins = Henüz sabitlenmiş sunucu yok — aşağıdan bir tane ekleyin.

client-pin-name = Ad

client-pin-address = sunucu.veya.ip[:bağlantı noktası]

client-pin = İğne

client-pin-invalid = Adres, bir ana bilgisayar adı (isteğe bağlı olarak ana bilgisayar:bağlantı noktası) olmalıdır.

accounts-overview = Genel Bakış

accounts-add = Hesap Ekle

accounts-saved = Kaydedilmiş Hesaplar

accounts-sections-aria = Hesap bölümleri

accounts-overview-title = Hesap özeti

accounts-overview-desc = Karakter, şapka ve ceket gibi dış giysiler de dahil olmak üzere kullanıma sunulur.

accounts-preview-title = Önizleme { $name }

accounts-active-badge = AKTİF

accounts-uuid = Profil UUID'si

accounts-skin-source = Cilt kaynağı

accounts-cape = Burun

accounts-renewable = Yenilenebilir token

accounts-skin-default = varsayılan (Steve/Alex)

accounts-skin-custom = özel görünüm

accounts-cape-custom = özel pelerin

accounts-none = yok

accounts-token-yes = evet — sessiz yenileme özelliği mevcuttur

accounts-token-no = hayır

accounts-empty-title = Henüz hesap yok

accounts-empty-body = Çevrimdışı bir profil ekleyin, Ely.by veya Microsoft ile oturum açın ya da herhangi bir özel Yggdrasil sunucusunu seçin — tüm bu işlemler “Hesap Ekle” bölümünde gerçekleştirilir.

accounts-add-one = Hesap ekle

accounts-add-title = Hesap ekle

accounts-add-desc = Çevrimdışı profiller, Ely.by (tarayıcı veya cihaz kodu), Microsoft ve özel Yggdrasil sunucuları.

accounts-saved-title = Kaydedilmiş hesaplar

accounts-saved-desc = Etkin profili ayarlayın, jetonları arka planda yenileyin, görünümleri düzenleyin — ya da hesapları silin.

account-type-offline = Çevrimdışı

account-type-microsoft = Microsoft

account-type-elyby = Ely.by

account-type-yggdrasil = Yggdrasil

account-skin-cape-title = Derisi ve pelerini

account-refresh-title = Bu hesabın jetonunu arka planda yenile

account-refreshing = … 'i yenileme

account-refresh = Güncelleme jetonu

account-set-active = Etkinleştir

account-remove = Kaldır

accounts-remove-confirm-title = { $name }'yi kaldırmalı mıyım?

accounts-remove-confirm = Bu hesap ve kaydedilmiş görünüm verileri, başlatıcıdan silinecektir. Daha sonra tekrar ekleyebilirsiniz.

accounts-removed = Hesap silindi

account-no-accounts = Henüz hesap yok — yukarıdan bir tane ekleyin.

account-skin-label = Cilt:

account-cape-label = Burun:

account-editor-save = Kaydet

account-editor-clear = Temizle

choose-skin = Bir PNG teması seçin

choose-cape = Bir pelerin PNG'si seçin

filter-png-textures = PNG dokuları

## Sign in

signin-tab-offline = Çevrimdışı

signin-tab-elyby = Ely.by

signin-tab-microsoft = Microsoft

signin-tab-custom = Özel

signin-offline-placeholder = Çevrimdışı kullanıcı adı (3-16 harf, rakam, _)

signin-offline-uuid = JVM UUID v3 önizlemesi:

signin-offline-note = Şifre yok, doğrulama yok — oyun, bu kullanıcı adıyla ve deterministik bir çevrimdışı UUID ile çalışır.

signin-add = Ekle

signin-ms = Microsoft ile oturum aç

signin-ms-note = Bir cihaz kodu, microsoft.com/link adresinde oturum açma sayfasını açar — şifre hiçbir zaman başlatıcıya girilmez.

signin-requesting = … adresinden cihaz kodu talebi

signin-enter-code = Bu kodu şu adrese girin:

signin-device-code = Cihaz kodu

signin-copied = Kopyalandı

signin-copy-code = Kodu kopyala

signin-restart = Yeniden başlat

signin-waiting = … adresinde oturum açma işleminizin tamamlanmasını bekliyoruz

signin-signed-in = Giriş yapıldı - hesap kaydedildi.

signin-ely-done = Giriş yapıldı – Ely.by hesabı kaydedildi ve aktif durumda.

signin-another = Başka bir hesapla oturum aç

signin-ely-title = Ely.by ile giriş yap

signin-ely-browser = Tarayıcıyla oturum aç (önerilir)

signin-ely-waiting = … tarayıcısının yüklenmesini bekliyorum

signin-ely-browser-note = Tarayıcınızda account.ely.by adresini açar ve otomatik olarak geri döner — başlatıcıya hiçbir zaman şifre girilmez.

signin-ely-device = Bunun yerine bir cihaz kodu kullanın

signin-ely-open = Sayfayı aç

signin-ely-classic = Klasik oturum açma (yedek yöntem) — kullanıcı adı ve şifre

signin-ely-classic-note = Cildiniz, pelerininiz ve UUID’niz doğrudan Ely.by’den geliyor. Başlatma işlemleri, authserver.ely.by’ye yönlendirilmiş, SHA-256 ile doğrulanmış authlib-injector ajanı yükler — yapılandırılması gereken bir URL yoktur.

signin-username-email = Ely.by kullanıcı adı veya e-posta adresi

signin-password = Şifre

signin-signing-in = … ’da oturum açma

signin-sign-in = Giriş yap

signin-custom-url = Sunucu URL'si (authlib-injector)

signin-custom-username = Kullanıcı adı (3-16 harf, rakam, _)

signin-skin-png = Cilt PNG:

signin-cape-png = Cape PNG:

signin-add-custom = Özel hesap ekle

signin-custom-note = Başlatıcı, bu hesabın bir sonraki başlatılışında SHA-256 ile doğrulanmış authlib-injector ajanı <shared>/libraries/ dizinine otomatik olarak indirir.

## Settings

settings-sections-aria = Ayarlar bölümleri

settings-back-title = Örnek kütüphanesine geri dön

settings-appearance = Görünüm

settings-java = Java ve Bellek

settings-horizon = Horizon Motor

settings-storage = Klasörler

settings-api = Hizmetler

settings-accessibility = Erişilebilirlik

settings-about = Hakkımızda ve Güncellemeler

settings-accounts-title = Hesaplar sayfasını açın

settings-appearance-title = Görünüm

settings-appearance-desc = Tema modu ve başlatıcının tamamını yeniden renklendiren vurgu rengi.

settings-theme = Tema

settings-theme-ground-title = { $name }: { $ground }

settings-dark-ground = Karanlık zemin

settings-light-ground = Hafif zemin

settings-accent = Vurgu rengi

settings-icon-pack = Simge paketi

settings-icon-pack-desc = Başlatıcıda kullanılan glif kümesi. “Fluent (Otomatik)” seçeneği temaya uyum sağlar.

pack-hint-fluent-auto = Freesm Fluent · temaya uygun

pack-hint-fluent = Freesm Fluent · açık renkli mürekkep

pack-hint-fluent_dark = Freesm Fluent · beyaz mürekkep

pack-hint-breeze_dark = Prism · KDE Breeze koyu

pack-hint-breeze_light = Prism · KDE Breeze light

pack-hint-pe_colored = Prism · tam renkli PE

pack-hint-twemoji = Emoji simgeleri · klasik görünüm

theme-preset-twilight-dark = Alacakaranlık Karanlık

theme-preset-twilight-light = Alacakaranlık Işığı

theme-preset-catppuccin-latte = Cappuccino Latte

theme-preset-catppuccin-frappe = Kapuçino Frappé

theme-preset-catppuccin-macchiato = Cappuccino Macchiato

theme-preset-catppuccin-mocha = Cappuccino Mocha

theme-preset-nord = Nord

theme-preset-tokyo-night = Tokyo Gecesi

theme-preset-gruvbox-dark = Gruvbox Dark

theme-preset-gruvbox-light = Gruvbox Light

theme-preset-high-contrast = Yüksek Kontrast

icon-pack-fluent-auto = Akıcı (Otomatik)

icon-pack-fluent = Fluent Light

icon-pack-fluent_dark = Fluent Dark

icon-pack-breeze_dark = Breeze Dark

icon-pack-breeze_light = Breeze Light

icon-pack-pe_colored = Prism PE Renkli

icon-pack-twemoji = Twemoji

settings-custom-theme = Özel bir tema oluşturun

settings-custom-theme-desc = Kendi paletinizi oluşturun; bu palet bu tarayıcıda saklanır ve yukarıdaki ızgaraya eklenir.

settings-theme-name = Tema adı

settings-ground-type = Zemin türü

settings-dark = Karanlık

settings-light = Işık

settings-token-bg1 = Tuval

settings-token-bg2 = Yüzey

settings-token-bg3 = İnce

settings-token-border1 = Sınır

settings-token-fg1 = Metin

settings-token-fg2 = Sessiz metin

settings-token-accent1 = Vurgu

settings-token-accent2 = Yıldız işareti

settings-token-color-label = { $label } renk

settings-token-hex-label = { $label } onaltılık

settings-clone-theme = Etkin temayı kopyala

settings-save-theme = Temayı kaydet

settings-import-export = İthalat / ihracat

settings-theme-json = Dışa aktarılmış tema JSON dosyasını buraya yapıştırın

settings-export-draft = Taslağı dışa aktar

settings-import-json = JSON'dan içe aktarma

settings-clone-title = Etkin temanın renklerini oluşturucuya kopyala

settings-export-title = Oluşturucunun taslağını alana yazar

settings-import-title = Alandaki JSON'u özel bir tema olarak kaydeder ve uygular

settings-custom-loaded = Etkin temanın belirteçleri yüklendi — ayarlayın ve kaydedin.

settings-theme-saved = “{ $name }” kaydedildi.

settings-theme-deleted = Tema silindi.

settings-theme-exported = Aşağıda yazan tema JSON’u — paylaşmak için kopyalayın.

settings-theme-expected = Bir tema nesnesi bekleniyordu.

settings-theme-imported = “{ $name }” dosyası içe aktarıldı.

settings-theme-import-failed = İçe aktarma başarısız: { $error }

settings-delete-theme = { $name } sil

settings-language = Dil

settings-language-desc = Başlatıcının dilini seçin. Değişiklikler hemen geçerli olur.

language-en-US = İngilizce (ABD)

language-vi-VN = Vietnamca (Hazırlık aşamasında)

settings-language-translations-title = TwilightMC’nin çevirisine katkıda bulunun

settings-language-fluent-desc = Tüm metin dizeleri, locales/<lang>/main.ftl dizininde bulunan Project Fluent .ftl dosyalarıdır. Çeviriler, Crowdin üzerinden topluluk tarafından gerçekleştirilmektedir — çevirisi bulunmayan dillerde varsayılan olarak İngilizce kullanılır.

settings-crowdin = Crowdin'de çevir

settings-java-title = Java ve Bellek

settings-java-desc = Oyunu hangi JVM çalıştırıyor ve ne kadar bellek ayrılıyor?

settings-java-runtime = Java çalışma zamanı ortamı

settings-java-auto = Otomatik algılama (önerilir)

settings-java-option = Java { $major } — { $home }

settings-java-custom-option = Özel — { $path }

settings-java-probing = … sistem köklerini inceleme

settings-java-none = Herhangi bir çalışma zamanı dosyası tespit edilmedi.

settings-java-rescan = JRE’leri yeniden tarayın

settings-java-browse = Göz at / Özel Java Ekle…

settings-java-checking = … adresini kontrol etme

settings-java-apply = Başvur

settings-java-active = Etkin çalışma süresi:

settings-java-auto-lower = otomatik keşif

settings-java-not-applied = (seçim henüz uygulanmadı)

settings-java-added = Java eklendi { $major } ({ $version })

settings-java-applied = Uygulandı. Yeni sürümler bu çalışma zamanını kullanacaktır.

settings-java-reverted = Otomatik algılama ayarına geri döndürüldü.

settings-java-active-badge = aktif

settings-memory-title = Bellek tahsisi

settings-memory-hint = 0 = Başlatıcının varsayılan ayarı. Önerilen: 2048–4096.

settings-save-java = Java ayarlarını kaydet

settings-gc-preset = Çöp Toplayıcı Ön Ayarı

settings-gc-default = Varsayılan (JVM varsayılanı)

settings-gc-auto = Otomatik (akıllı)

settings-gc-zgc = ZGC Kuşağı

settings-gc-shenandoah = Shenandoah GC

settings-gc-aikar = Aikar'ın G1GC'si

settings-gc-custom = Özel

settings-gc-extra = Ek JVM argümanları

settings-gc-preview = Canlı JVM bayrakları önizlemesi

settings-gc-badge-15plus = Java 15 ve üzeri

settings-gc-badge-21to23 = Java 21-23

settings-gc-badge-8to25 = Java 8-25

settings-gc-badge-8u20 = Java 8u20 ve üzeri

settings-choose-java = Bir Java çalıştırılabilir dosyası seçin

filter-java = Java

settings-horizon-title = Horizon Motor

settings-horizon-desc = Rust’un yerel motoru. Horizon yükleyicisiyle oluşturulan örnekler, JVM olmadan standart dünyaları çalıştırır; başlatıcı, her başlatma işleminden önce Mojang’ın varlıklarını indirip paylaşılan depoya aktardıktan sonra doğrular. İkili dosya hiçbir zaman pakete dahil edilmez — başlatıcıyı kendi derlemenize yönlendirin.

settings-horizon-store = horizon-resources/ + assets/objects/…

settings-horizon-binary = Horizon ikili dosyası

settings-horizon-placeholder = C:\Horizon\horizon.exe (boş = yapılandırılmamış)

settings-horizon-browse = … sitesini inceleyin

settings-horizon-save = Kaydet

settings-horizon-configured = Yapılandırıldı

settings-horizon-not-configured = Yapılandırılmamış

settings-horizon-missing = (dosya bulunamadı)

settings-horizon-saved = Kaydedildi. Horizon örnekleri bu ikili dosya ile başlatılacaktır.

settings-horizon-cleared = Onaylandı. Bir ikili dosya ayarlanana kadar Horizon örnekleri başlatılamaz.

settings-horizon-contract = Fırlatma sözleşmesi:

settings-horizon-contract-note = Horizon çıktısı konsol bölmesine aktarılır; motoru durdurmak için Java örneklerinde olduğu gibi işlem ağacını sonlandırma yöntemi kullanılır.

settings-horizon-contract-line = horizon-client --resources <dir> --game-dir <dir> --home <dir>

settings-horizon-detect = Yüklü olanları algıla

settings-horizon-detected = Tespit edilen derlemeler

settings-horizon-none-detected = Yerel bir derleme bulunamadı.

settings-horizon-use = Kullanım

settings-horizon-releases = Mevcut sürümler

settings-horizon-latest = En son kararlı sürüm

settings-horizon-install = Sürümü yükle

settings-horizon-installed = { $tag } dosyası yüklendi. Artık bu, etkin Horizon ikili dosyasıdır.

settings-horizon-no-platform = Bu platform için yayınlanmış bir derleme bulunmamaktadır.

dev-mode-unlocked = Geliştirici Modu etkinleştirildi.

settings-dev-title = Geliştirici

settings-dev-desc = Başlatıcı ve mod geliştiricileri için gelişmiş tanılama ve hata ayıklama araçları. Buradaki değişiklikler her JVM başlatma işlemini etkiler.

settings-dev-hint = TwilightMC sürümü

settings-dev-mode = Geliştirici Modu

settings-dev-mode-desc = Geliştirici araçlarını gösterir ve WebView denetleyicisi kısayolunu (F12 / Ctrl+Shift+I) etkinleştirir.

settings-dev-open-devtools = WebView Geliştirici Araçlarını Aç

settings-dev-debugging = Modlama ve Hata Giderme

settings-dev-jdwp = JDWP hata ayıklayıcısı (JVM başlatmaları)

settings-dev-jdwp-port = JDWP bağlantı noktası

settings-dev-mixin = Mixin hata ayıklama dışa aktarımı + ayrıntılı günlük kaydı

settings-dev-filesystem = Dosya Sistemi ve CAS Teşhisi

settings-dev-symlinks = Ayrıcalıksız sembolik bağlantılar

settings-dev-symlinks-na = Bu platformda geçerli değildir

settings-dev-cas-root = CAS blob kökü

settings-dev-link-strategy = Bağlantı stratejisi

settings-dev-refresh = Teşhis işlemlerini yenile

settings-dev-storage = Depolama ve hazırlama

settings-dev-inspect-config = twilight_config.json dosyasını inceleyin

settings-dev-config-title = Raw başlatıcı yapılandırması

settings-dev-close = Kapat

dev-actions-title = Geliştirici işlemleri

dev-copy-command = Ham Başlatma Komutunu Kopyala

dev-copy-id = Örnek Kimliğini / Slug'ı Kopyala

dev-copy-path = Depolama Yolunu Kopyala

dev-copied-command = Ham başlatma komutu kopyalandı.

dev-copied-id = Örnek kimliği kopyalandı.

dev-copied-path = Depolama yolu kopyalandı.

settings-choose-horizon = Horizon motorunun ikili dosyasını seçin

filter-executable = Çalıştırılabilir dosya

settings-folders-title = Klasörler

settings-folders-desc = Uygulama örnekleri, kütüphaneler, modlar ve indirilen dosyaların bulunduğu yer. Boş bırakıldığında, varsayılan ayar uygulama verileri klasörü altında korunur.

cas-title = Global CAS ve Sıfır Kopyalama Bağlantıları

cas-desc = Paylaşımlı içerik tabanlı depo (uv-style), başlatma işlemi devam ederken örnekler arasında mod jar dosyalarının tekilleştirilmesini sağlar — modlar, kopyalanmak yerine CAS’tan bağlanır.

cas-enable = CAS sabit bağlantıları/sembolik bağlantıları/birleşim noktalarını kullanın

cas-stats-blobs = CAS blobları: { $count }

cas-stats-size = CAS boyutu: { $size }

cas-refresh = Yenile

cas-optimize = Örnekleri Optimize Etme ve Tekrarlardan Arındırma

cas-done-deduplicate = Optimize edilen { $files } dosya(lar) — geri kazanılan { $size }.

cas-gc = Kullanılmayan Önbelleği Temizle (GC)

cas-done-gc = Kullanılmayan { $count } CAS blob'u kaldırıldı ({ $size } geri kazanıldı).

settings-app-data = Uygulama veri klasörü

settings-open-app-data = Dosya gezgininde uygulama verileri klasörünü açın

settings-folder-default = (varsayılan)

settings-folder-custom = (özel)

settings-folder-reset-title = Varsayılan app-data alt dizinine geri dön

settings-folder-pick = Bir dizin seçin

settings-folder-open = Bu klasörü Dosya Gezgini'nde açın

settings-staging = Sahneleme: { $path }

settings-purge = Hazırlık aşamasını temizle

settings-purge-title = Geçici depolama alanını temizler

settings-purge-running = Oyun devam ederken kullanılamaz

settings-folder-instances = Örnekler

settings-folder-instances-hint = Örnek kütüphanesi; varsa mevcut bir Prism veya FreesmLauncher deposunu kullanır

settings-folder-shared = Paylaşılan Kütüphaneler ve Varlıklar

settings-folder-shared-hint = Eser kütüphanesinin lansmanları şunlardan yararlanmaktadır:

settings-folder-versions = Sürümler

settings-folder-versions-hint = Sürüm meta verileri ve JAR dosyaları

settings-folder-mods = Modlar

settings-folder-mods-hint = Merkezi mod klasörü / önbellek

settings-folder-icons = Simgeler

settings-folder-icons-hint = Özel örnek simgeleri

settings-folder-java = Java Çalışma Ortamları

settings-folder-java-hint = Otomatik olarak indirilen Java

settings-folder-skins = Kaplamalar

settings-folder-skins-hint = Yerel görünümler ve ücretsiz pelerin mağazası

settings-folder-downloads = İndirmeler

settings-folder-downloads-hint = İndirmeler ve geçici depolama

settings-folder-servers = Sunucular

settings-folder-servers-hint = Sunucu yöneticisi kök dizini (her sunucu için bir klasör)

settings-api-title = Hizmetler

settings-api-desc = Üçüncü taraf API’ler için isteğe bağlı anahtarlar. Başlatıcı, bunlar olmadan da tam olarak çalışır — tüm varsayılan akışlar anahtarsızdır.

settings-cf-key = CurseForge API anahtarı

settings-cf-configured = (yapılandırılmış)

settings-cf-not-set = (belirtilmemiş)

settings-cf-desc = İsteğe bağlı: Studios için CurseForge'dan kendi anahtarınızı alın ya da isterseniz Freesm Launcher aracılığıyla bir anahtar edinin. Uygulama içi CurseForge mod tarayıcısı tarafından ve içe aktarılan CurseForge paketlerinden modları otomatik olarak indirmek için kullanılır; yerel olarak kaydedilir ve hiçbir zaman pakete dahil edilmez.

settings-cf-enabled = CurseForge entegrasyonunu etkinleştir

settings-cf-enabled-hint = Tüm CurseForge API çağrılarını devre dışı bırakır. Anahtarsız içe aktarmalar ve Modrinth indirmeleri çalışmaya devam eder.

settings-cf-get-key = console.curseforge.com adresinden CurseForge API anahtarınızı alın

settings-cf-placeholder-saved = •••••••••••• (kaydedildi — yerine geçecek yeni bir anahtar yapıştırın)

settings-cf-placeholder = CurseForge API anahtarınızı yapıştırın

settings-cf-save-title = CurseForge API anahtarını kaydet (boş bırakıldığında silinir)

settings-cf-saved = Kaydedildi. CurseForge'dan içe aktarılan paketler, mod indirmelerini kendileri halledecektir.

settings-cf-cleared = Tamam. Sıfır anahtarlı akış (Modrinth çekirdek modları + manuel içe aktarma) etkin kalır.

settings-a11y-title = Erişilebilirlik

settings-a11y-desc = Ekran okuyucu ve altyazı kullanıcıları için önerileri, yüklemeleri ve kullanıma başlamadan önceki ayarları uyarlayan yardımcı profiller.

settings-blind-title = Kör Modu

settings-blind-desc = Ekran okuyucu ve sesli gezinme. Fabric üzerinde Minecraft Access ve uzamsal ses modlarını önerir; Vanilla veya Horizon yerine Fabric’in kullanılması şiddetle tavsiye edilir.

settings-blind-aria = Kör Modu (ekran okuyucu ve sesli gezinme): Fabric üzerinde Minecraft Access uygulamasını önerir ve Vanilla ya da Horizon yerine Fabric’i tavsiye eder

settings-blind-toggle = Gizleme Modunu Aç/Kapat

settings-deaf-title = Sağır Modu

settings-deaf-desc = Altyazılar ve görsel-sesli ipuçları. Her başlatma öncesinde options.txt dosyasında showSubtitles:true ayarını zorunlu kılar ve visual-sound Fabric modlarını önerir.

settings-deaf-aria = Sağır Modu (altyazılar ve görsel ses ipuçları): Başlatma öncesinde options.txt dosyasında showSubtitles değerini true olarak ayarlar ve görsel-ses Fabric modlarını önerir

settings-deaf-toggle = Sessiz Modu Aç/Kapat

settings-a11y-status = Kör Modu { $blind } şeklindedir. Sağır Modu { $deaf } şeklindedir.

settings-about-title = Hakkımızda ve Güncellemeler

settings-about-desc = Derleme bilgileri ve proje bağlantıları.

settings-about-version = TwilightMC { $version }

settings-about-channel = Beta

settings-github = GitHub deposu

settings-releases = Sürümler (kararlı sürümler)

settings-report = Bir sorunu bildir

settings-kofi = Ko-fi üzerinden destek

settings-about-footer = Açık kaynaklı bir Minecraft başlatıcısı. Şu anda Vanilla, Fabric ve Quilt destekleniyor; sonraki aşamalarda daha fazla yükleyici eklenecek.

## Edit instance

edit-sections-aria = Örnek bölümler

edit-back = Ana Sayfaya Dön

edit-components = Sürüm Bileşenleri

edit-mods = Modlar

edit-screenshots = Ekran görüntüleri

edit-logs = Günlükler

edit-settings = Ayarlar

edit-components-title = Sürüm Bileşenleri

edit-components-desc = Bu örneğin başlatıldığı sürüm yığını.

edit-components-mc = Minecraft { $version }

edit-components-loader = Yükleyici: { $loader }

edit-components-last = En son oynanan: { $date }

edit-components-never = asla

edit-components-future = Sürüm bileşeninin değiştirilmesi (ilerlemeyle birlikte sürüm yükseltme/düşürme) daha sonraki bir aşamada devreye girecek.

edit-mods-desc = Bu örnekteki mods klasöründeki her .jar dosyası; bu seçeneği etkinleştirmek veya devre dışı bırakmak, dosyayı olduğu yerde yeniden adlandırır.

edit-mods-installed = Yüklendi ({ $count })

edit-filter-mods = … 'da yüklü modları filtrele

edit-get-more-mods-title = Modrinth'ten doğrudan modlara göz atın ve yükleyin

edit-get-more-mods = Daha Fazla Mod Alın

edit-enable = Etkinleştir

edit-disable = Devre dışı bırak

edit-delete-mod = { $name } öğesini sil

edit-mods-loading = … modları yükleniyor

edit-mods-empty = Yüklü mod yok — .jar dosyalarını seçmek için “Mod Ekle” seçeneğini kullanın veya “Daha Fazla Mod Al” seçeneğine tıklayın.

edit-add-mod = Mod Ekle

edit-open-mods = Modlar Klasörünü Aç

edit-open-mods-title = Modlar klasörünü açar

edit-worlds = Dünyalar

edit-worlds-title = Dünyalar

edit-worlds-desc = Minecraft'taki tek oyunculu dünyalar/kaydedilmiş oyunlar. Yedekler, “instance backups” klasöründe bulunan zip arşivleridir.

worlds-installed = Dünyalar ({ $count })

worlds-launch = Oyna

worlds-launch-title = Oyunu doğrudan { $name } adresinden başlatır

worlds-backup = Yedekleme

worlds-backup-title = Zips { $name } dosyasını yedekler klasörüne ekler

worlds-backup-done = Yedeklendi { $name } → { $path }

worlds-loading = Dünyalar yükleniyor…

worlds-empty = Henüz dünya yok — oyunda bir dünya oluşturduğunuzda burada görünür.

worlds-backups = Yedeklemeler ({ $count })

worlds-backups-empty = Henüz yedekleme yapılmadı — bir dünyayı zip dosyasına sıkıştırmak için Yedekle seçeneğini kullanın.

worlds-open-backups = Yedeklemeler Klasörünü Aç

worlds-open-backups-title = Örnek yedekleme klasörünü açar

worlds-restore-title = { $name } içindeki dünyayı “saves” klasörüne geri yükler

worlds-restore-confirm-title = Bu yedeği geri yüklemek ister misiniz?

worlds-restore-confirm = { $name } içindeki dünyayı geri yüklemek, aynı isimdeki mevcut dünya klasörünün yerine geçer. Oyun çalışır durumda olmamalıdır.

worlds-restore-done = { $name } adresinden dünyayı geri yükledim.

edit-resourcepacks = Kaynak Paketleri

edit-resourcepacks-title = Kaynak Paketleri

edit-resourcepacks-desc = Arşivleri minecraft/resourcepacks klasörüne, en yenisi en başta olacak şekilde yerleştirin.

edit-shaderpacks = Gölgelendirici Paketleri

edit-shaderpacks-title = Gölgelendirici Paketleri

edit-shaderpacks-desc = minecraft/shaderpacks dizinindeki gölgelendirici arşivleri, en yenisi en üstte.

packs-installed = Yüklendi ({ $count })

packs-loading = … paketleri yükleniyor

packs-empty = Henüz paket yok — Modrinth’ten bir paket indirin ya da bir .zip dosyasını içe aktarın.

packs-browse-packs = Modrinth'te Kaynak Paketlerine Göz Atın

packs-browse-shaders = Modrinth'te Shader Paketlerine Göz Atın

packs-browse-title = Modrinth'te bu yapılandırmayla uyumlu paketleri arar

packs-add = .zip dosyasını içe aktar…

packs-add-title = İçe aktarılacak paket arşivlerini seçin

packs-open-packs = Kaynak Paketleri Klasörünü Aç

packs-open-packs-title = resourcepacks klasörünü açar

packs-open-shaders = Shader Paketleri Klasörünü Aç

packs-open-shaders-title = shaderpacks klasörünü açar

packs-download = İndir

packs-download-title = Seçilen paketi “packs” klasörüne indirir

packs-downloaded = { $name } adresinden indirildi.

packs-delete-confirm-title = Bu paketi silmek ister misiniz?

packs-delete-confirm = "packs" klasöründen { $name } dosyasını kalıcı olarak siler.

packs-fonts-confirm-title = Kaynak paketi yazı tiplerini içerir

packs-fonts-confirm =
    { $name } contains { $count } { $count ->
        [one] font file
       *[other] font files
    }: { $fonts }.
    
    
    
    Minecraft 1.20.5 and newer can execute code from a malicious .ttf font in a resource pack (Minecraft2Shell). Only import packs you trust.

packs-fonts-confirm-action = Yine de içe aktar

packs-fonts-cancelled = İçe aktarma iptal edildi: { $name } yazı tipleri içeriyordu ve kopyalanmadı.

screenshots-copy-image = Resmi Kopyala

screenshots-copy-path = Yolu Kopyala

screenshots-copied-image = Görsel panoya kopyalandı.

screenshots-copied-path = Yol, panoya kopyalandı.

screenshots-open-folder = Klasörü Aç

screenshots-copy-image-error = Ekran görüntüsü henüz yüklenmedi.

screenshots-preview-unavailable = Önizleme mevcut değil

logs-copy-log = Kopyalama Günlüğü

logs-copied-log = Günlük, panoya kopyalandı.

logs-empty-content = (boş günlük dosyası)

logs-select-hint = İçeriğini görüntülemek için bir günlük dosyasını veya hata raporunu seçin.

screenshots-delete-confirm-title = Bu ekran görüntüsünü silmek ister misiniz?

screenshots-delete-confirm = Removes { $name } from the screenshots folder for good.

screenshots-deleted = Ekran görüntüsü silindi.

edit-screenshots-title = Ekran görüntüleri

edit-screenshots-desc = minecraft/screenshots dizinindeki tüm PNG dosyaları, en yenisi önce.

edit-screenshots-loading = … 'dan ekran görüntüleri yükleniyor

edit-screenshots-empty = Henüz ekran görüntüsü yok — oyun içinde F2 tuşuna basarak bir ekran görüntüsü alabilirsiniz.

edit-open-screenshots = Ekran Görüntüleri Klasörünü Aç

edit-open-screenshots-title = Ekran görüntüsü klasörünü açar

edit-logs-title = Günlükler

edit-logs-desc = minecraft/logs dizinindeki günlük dosyaları; en yenisi en üstte. Canlı oyun çıktısı konsol penceresinde görüntülenir.

edit-logs-loading = … dosyasındaki günlükler yükleniyor

edit-logs-empty = Henüz günlük dosyası yok — günlükler ilk çalıştırmadan sonra görünür.

edit-open-log-title = Bu günlük dosyasını açar

edit-open-console = Konsolu aç

edit-open-logs = Günlükler Klasörünü Aç

edit-open-logs-title = Günlükler klasörünü açar

edit-open-crash-reports = Kaza Raporları

edit-open-crash-reports-title = "crash-reports" klasörünü açar

edit-settings-title = Örnek Ayarları

edit-settings-desc = Bu örneğin disk üzerindeki yerleşimi.

edit-name = Örnek adı

edit-name-desc = Tablo ve bağlam panelinde görünen ad; klasör kimliği değişmez.

edit-game-folder = Oyun klasörü: { $path }

edit-mods-folder = Mods klasörü: { $path }

edit-icon-title = Örnek simgesi

edit-icon-desc = Paket halinde sunulan bir başlatıcı simgesi, bir Twemoji veya özel bir resim seçin.

edit-change-icon = Simgeyi değiştir…

edit-export-title = Dışa Aktar

edit-export-desc = Bir .zip dosyası tüm dosyaları aynen korur. Bir .twpack dosyası ise modlar, yapılandırma dosyaları, kaynak ve gölgelendirici paketlerinden oluşan bir 7z paketidir — günlükler, çökme raporları ve yerel dosyalar hariç tutulur.

edit-export-zip = .zip dosyasını dışa aktar

edit-export-twpack = .twpack dosyasını dışa aktar

edit-cleanroom-title = Uyarı (İleri Düzey Kullanıcılar)

edit-cleanroom-body = CleanroomMC, modern Java (21+) üzerinde 1.12.2 sürümünü çalıştırır. Nasıl çalıştığını anlamadığınız sürece bunu KULLANMAYIN — sık sık çökme eğilimindedir ve Forge modlarının yalnızca sınırlı bir kısmı bunu desteklemektedir.

edit-future = Ad değiştirme, yükleyici değiştirme ve örnek başına Java geçersiz kılma özellikleri sonraki bir kilometre taşında eklenecek; gruplar ve kopyalar için bağlam panelini kullanın.

edit-assist-missing =
    { $mods } { $count ->
        [one] is
       *[other] are
    } not installed yet — recommended for your accessibility profile. Required dependencies (e.g. Fabric API) install automatically.

edit-assist-install = Önerilen Erişilebilirlik Modlarını Yükleyin

edit-assist-installing = … 'ın Kurulumu

edit-assist-installed = Erişilebilirlik modları yüklendi.

## New instance wizard

wizard-type-releases = Yayınlar

wizard-type-snapshots = Anlık görüntüler

wizard-type-betas = Beta sürümleri

wizard-type-alphas = Alfa'lar

wizard-type-experiments = Deneyler

wizard-loader-none = Yok

wizard-choose-icon = Bir örnek simgesi seçin

wizard-change = Değişiklik

wizard-icon = Simge

wizard-instance-name-version = Örnek adı ({ $version })

wizard-instance-name = Örnek adı

wizard-group = Grup

wizard-no-group = Hiçbir grup yok

wizard-loading-versions = … sürüm listesi yükleniyor

wizard-retry = Tekrar dene

wizard-type-release = Yayın

wizard-type-snapshot = Anlık görüntü

wizard-type-beta = Beta

wizard-type-alpha = Alfa

wizard-type-experiment = Deney

wizard-version = Sürüm

wizard-released = Yayınlandı

wizard-type = Tür

wizard-latest = en son

wizard-no-versions = Bu filtreye uyan sürüm bulunamadı.

wizard-search = … sürümlerini ara

wizard-shown = { $count } gösterildi

wizard-types = Türler

wizard-mod-loader = Mod yükleyici

wizard-unsupported = Bu mod yükleyici henüz desteklenmemektedir.

wizard-no-loader = Hiçbir mod yükleyici seçilmemiştir.

wizard-horizon-note = Yerel Rust motoru: Doğrulanmış varlık mağazasını kullanarak, Java olmadan standart dünyaları başlatır. İlk başlatmadan önce Ayarlar > Horizon Motor bölümünden Horizon ikili dosyasının yolunu ayarlayın.

wizard-cleanroom-title = Uyarı (İleri Düzey Kullanıcılar)

wizard-cleanroom-body = CleanroomMC, modern Java (21 ve üzeri) üzerinde 1.12.2 sürümünü çalıştırır. Nasıl çalıştığını anlamadığınız sürece bunu KULLANMAYIN — sık sık çökme eğilimindedir ve Forge modlarının yalnızca sınırlı bir kısmı bunu desteklemektedir.

wizard-cleanroom-version = Cleanroom’da yalnızca Minecraft 1.12.2 sürümü çalışır — devam etmek için bu sürümü seçin.

wizard-legacy-warning = Legacy Fabric, Minecraft { $version } ve daha eski sürümleri hedeflemektedir; daha yeni sürümlerde normal Fabric kullanılmalıdır.

wizard-legacy-recommended = Minecraft { $version } modern Fabric’ten daha eskiye dayanır — bu oyun için Legacy Fabric yükleyicisi önerilir.

wizard-blind-notice = Kör Modu Uyarısı: Vanilla Minecraft’ın yerleşik Narrator özelliğinde 3D dünya gezintisi ve blok inceleme işlevleri bulunmamaktadır. Minecraft Access ile birlikte Fabric veya Quilt’i seçmenizi şiddetle tavsiye ederiz.

wizard-a11y-mods = Erişilebilirlik modları

wizard-a11y-installed = Örnek oluşturulduktan hemen sonra kurulur.

wizard-a11y-qfapi = Bağımlılıklar QFAPI aracılığıyla çözümlenir.

wizard-loader-version = Yükleyici sürümü

wizard-loading-builds = … derlemeleri yükleniyor

wizard-build-placeholder = sürüm (boş = en son kararlı sürüm)

wizard-build-unavailable = Derleme listesi mevcut değil — bir sürüm girin.

wizard-latest-stable = En son kararlı sürüm

wizard-unstable = (kararsız)

wizard-help = Yardım

wizard-help-title = Projenin README dosyasını açar

wizard-selected = Seçilmiş Minecraft { $version }

wizard-pick = Devam etmek için bir sürüm seçin

wizard-create-title = Örneği oluştur

wizard-creating = … 'ın Oluşturulması

wizard-warning-icon = Örnek oluşturuldu, ancak simge uygulanamadı: { $error }

wizard-warning-group = Örnek oluşturuldu, ancak grup ayarlanamadı: { $error }

wizard-warning-group-append = Grup ayarlanamadı: { $error }

wizard-warning-mod = Örnek oluşturuldu, ancak { $mod } yüklenemedi: { $error }

wizard-warning-mod-append = { $mod } yüklenemedi: { $error }

wizard-platforms-aria = Örnek kaynaklar

wizard-custom = Özel

wizard-import = İthalat

wizard-import-title = Bir örnek arşivini içe aktar

wizard-import-filter = Örnek arşivleri

wizard-import-note = Bir Prism/MultiMC veya CurseForge .zip dosyasını ya da bir .mrpack / .twpack dosyasını inceleyin, ardından örnek adını ve grubu seçin.

wizard-import-url = Arşiv yolu veya URL

wizard-import-inspect = İncelemek

wizard-import-inspecting = … ’ın İncelenmesi

wizard-import-browse = … sitesini inceleyin

wizard-import-source-required = Önce bir arşiv seçin veya bir URL yapıştırın.

wizard-import-preview-hint = Bir arşivi inceleyerek formatını, Minecraft sürümünü ve mod yükleyicisini önizleyin.

wizard-import-format-prism = Prism / MultiMC

wizard-import-format-curseforge = CurseForge

wizard-import-format-modrinth = Modrinth

wizard-import-format-twpack = TwilightPack

wizard-import-loader-none = Vanilya

wizard-import-loader-fabric = Kumaş

wizard-import-loader-quilt = Yorgan

wizard-import-loader-forge = Demirci

wizard-import-loader-neoforge = NeoForge

wizard-import-loader-legacyfabric = Eski Kumaş

wizard-import-loader-cleanroom = Temiz Oda

wizard-import-loader-horizon = Ufuk

wizard-import-entries = { $count } dosyaları

wizard-import-overrides = { $count } geçersiz kılar

wizard-import-missing-title = Manuel olarak indirilmesi gereken modlar

wizard-import-missing-hint = CurseForge API anahtarı yapılandırılmamış ya da yazar, üçüncü taraf indirmelerini engelliyor. Her bir projeyi tarayıcınızda açın ve jar dosyalarını sunucunun mods klasörüne yerleştirin.

wizard-import-open-mod = Projeyi aç { $id }

wizard-import-required = zorunlu

wizard-import-success = “{ $name }” dosyası içe aktarıldı.

wizard-import-missing-status = { $count } mod(ları) hâlâ manuel olarak indirilmelidir.

wizard-import-finish = Bitir

wizard-import-install = Örneği içe aktar

wizard-import-installing = … dosyasını içe aktarma

wizard-coming-soon = Yakında

wizard-soon = Yakında

wizard-refresh = Yenile

wizard-refresh-versions-title = Minecraft sürüm listesini yeniden yükle

wizard-refresh-loaders-title = Mod yükleyicisi derlemelerini yeniden yükle

wizard-loader-none-label = Yok

wizard-loader-neoforge = NeoForge

wizard-loader-horizon = Horizon (Rust)

wizard-unsupported-short = desteklenmiyor

assist-minecraft-access-hint = Temel: ekran okuyucu ve 3B uzamsal gezinme

assist-sound-physics-hint = İsteğe bağlı: uzamsal akustik ve yönlü yankılar

assist-echosight-hint = Yönlü ses radarı ve öncelikli altyazılar

assist-subtitles-hint = Oyun içi yönlü altyazı işaretçileri

assist-visible-sound-hint = Oyun içi blok/varlık seslerinin öne çıkan özellikleri

assist-soundsight-hint = Görsel uyarı halkası ve geliştirilmiş altyazılar

## Modrinth browser

modrinth-title = Modlara Göz At ve İndir

modrinth-subtitle = Modrinth · { $instance } · MC { $version }{ $loader }

modrinth-categories = Kategoriler

modrinth-sort = Sırala

modrinth-sort-relevance = Alaka düzeyi

modrinth-sort-downloads = En çok indirilenler

modrinth-sort-updated = Son zamanlarda güncellendi

modrinth-sort-newest = En yeni

modrinth-search = Modrinth modlarını ara…

browser-search-modrinth-mod = Modrinth modlarını ara…

browser-search-modrinth-resourcepack = Modrinth kaynak paketlerini ara…

browser-search-modrinth-shader = Modrinth gölgelendiricilerini ara…

browser-search-curseforge-mod = CurseForge'da "… " modlarını ara

browser-search-curseforge-resourcepack = CurseForge kaynak paketlerini ara…

browser-search-curseforge-shader = CurseForge'da “… ” adlı gölgelendiricileri ara

modrinth-searching = Modrinth'te arama…

modrinth-type-to-search = Arama yapmak için yazın.

modrinth-no-results = MC için { $version }{ $loader } ile “{ $query }” eşleşen mod bulunmamaktadır.

modrinth-installed = yüklü

modrinth-queued = sıraya alınmış

modrinth-by = { $author } tarafından · { $downloads } kez indirildi

modrinth-by-author = Yazan: { $author }

modrinth-download-count = { $downloads } indirme

modrinth-unknown-author = bilinmiyor

modrinth-select = Bir modu incelemek için seçin.

modrinth-version = Sürüm

modrinth-loading-versions = … sürümleri yükleniyor

modrinth-latest = En son ({ $version })

modrinth-latest-compatible = En son uyumlu

modrinth-no-mods = Seçili mod yok

modrinth-selected =
    { $count } { $count ->
        [one] mod
       *[other] mods
    } seçildi

modrinth-clear = Temizle

modrinth-review = … 'i İnceleyin ve Onaylayın

modrinth-review-title = Onay için kuyruğa alınmış her modülasyonu ve gerekli bağımlılıklarını aşamalandırır

modrinth-filters = Filtreler

modrinth-selected-version = Seçilen sürüm

modrinth-select-for-download = İndirmek için seçin

modrinth-remove-from-queue = Kuyruktan Çıkar

curseforge-key-required = CurseForge araması için kişisel API anahtarınız gereklidir.

curseforge-key-hint = Bunu Ayarlar → API Anahtarları bölümüne ekleyin ya da modları manuel olarak yükleyin: tarayıcınızda .jar dosyasını indirin, ardından Modlar sekmesinden “Ekle” seçeneğini kullanın.

curseforge-install = Yükle

curseforge-installed = { $name } kuruldu.

curseforge-imported = { $name } dosyasını mods klasörüne aktardım.

curseforge-blocked = İndirme engellendi

curseforge-fallback-title = Kılavuzun indirilmesi gerekiyor

curseforge-fallback-desc = { $name } adresi doğrudan dağıtım için engellenmiştir; bu nedenle başlatıcı dosyayı indirememektedir. İndirmek için dosyayı tarayıcınızda açın, ardından indirilen .jar dosyasını içe aktarın.

curseforge-open-browser = Tarayıcıda Aç

curseforge-import-jar = İndirilen .jar dosyasını içe aktar…

modrinth-category-optimization = Optimizasyon

modrinth-category-utility = Yardımcı Program

modrinth-category-library = Kütüphane

modrinth-category-worldgen = Dünya oluşturma

modrinth-category-accessibility = Erişilebilirlik

modrinth-category-technology = Teknoloji

modrinth-category-adventure = Macera

modrinth-category-decoration = Dekorasyon

modrinth-category-mobs = Çeteler

modrinth-category-equipment = Ekipman

modrinth-category-food = Yiyecek

modrinth-category-storage = Depolama

modrinth-category-transportation = Ulaşım

modrinth-category-game-mechanics = Oyun mekanikleri

## Mod download review

review-title = İndirmeyi onayla

review-desc = Aşağıdaki modları indirmek üzeresin — yalnızca işaretli satırlar indirilecektir.

review-resolving = Modların ve bağımlılıklarının çözümlenmesi…

review-mod = Mod

review-version = Sürüm

review-file = Dosya

review-source = Kaynak

review-size = Boyut

review-required-by = { $mods } tarafından zorunlu kılınan

review-already-installed = zaten kurulmuş

review-selection = seçiminiz

review-advisory = Atlandı: { $note }

review-empty = Kuyruk boş.

review-downloading =
    Downloading { $count } { $count ->
        [one] file
       *[other] files
    }…

review-will-download = { $selected } satırlık { $total } dosyası indirilecektir

review-back = Geri

review-confirm = Onayla ve İndir

review-confirm-button = … 'ı indirme

review-confirm-title = İşaretlenen tüm dosyaları (SHA-1 ile doğrulanmış) bu örneğin mods klasörüne indirir

review-downloaded =
    Downloaded { $count } { $count ->
        [one] mod file
       *[other] mod files
    }.

review-download-failed = İndirme başarısız: { $error }

## Pack install modals

install-title = Modpaketi Yükle

install-reading = Okuma paketi…

install-instance-name = Örnek adı

install-busy = … 'ın Kurulumu

install-confirm = Modpaketi Yükle

install-title-attr = Paketin indirmelerini ve üzerine yazma işlemlerini yeni bir örneğe aktarır

install-files = { $count } dosyaları

install-downloaded-title = { $downloads } indirildi, { $overrides } dosyalarının üzerine yazma işlemleri gerçekleştirildi

install-vanilla = Vanilya

install-latest-stable = (en son kararlı sürüm)

twpack-title = .twpack dosyasını içe aktar

twpack-reading = Okuma paketi…

twpack-desc = Bu paket, modlar, yapılandırma dosyaları, kaynak paketleri ve gölgelendirici paketleri içerir — asla günlük dosyaları, hata raporları veya yerel dosyalar içermez. Her arşiv yolu, açılmadan önce doğrulanır.

twpack-import-busy = … dosyasını içe aktarma

twpack-import = .twpack dosyasını içe aktar

twpack-import-title = Her arşiv yolunu doğrular, ardından yeni bir örneğe çıkarır

twpack-entries = { $count } kayıt

## Icon picker

icons-title = Örnek simgesi

icons-close = Kapat

icons-close-aria = Simge seçiciyi kapat

icons-sources-aria = Simge kaynakları

icons-tab-prism = Prism / Freesm

icons-tab-legacy = Klasik (Freesm 32×32)

icons-tab-twemoji = Twemoji

icons-tab-custom = Özel resim…

icons-choose-aria = Bir örnek simgesi seçin

icons-custom-desc = Diskten bir PNG, JPG, SVG, WEBP veya ICO dosyası seçin. Dosya, örnek dizinine kopyalanır; böylece örnek bağımsız kalır.

icons-copying = … dosyasını kopyalama

icons-choose-file = … dosyasını seçin

## Accent picker

accent-builtin = yerleşik

accent-preset-title = { $name } vurgu

accent-preset-aria = { $name } vurgu rengi

accent-custom = Özel vurgu rengi

accent-hex = Vurgu onaltılık değeri

accent-invalid = geçersiz onaltılık değer

accent-live = canlı önizleme

## 3D skin viewer

skin-3d-unavailable = 3D önizleme mevcut değil

skin-outer-toggle = Şapka/ceket dış katmanını aç/kapat

skin-outer = Dış katman: { $state }

## Servers

servers-title = Sunucular ve P2P

servers-new = Yeni Sunucu

servers-scanning = … adresindeki sunucular taranıyor

servers-empty-title = Henüz yerel sunucu yok

servers-empty-body = Sihirbaz yardımıyla bir tane oluşturun — Vanilla, Paper, Purpur, Fabric veya Rust’a özgü PumpkinMC.

server-state-running = Koşma

server-state-starting = Başlangıç

server-state-stopping = Durma

server-state-stopped = Durdu

server-connect = Minekube Connect

server-tunnel-active = Tünel faaliyette

server-waiting-endpoint = … uç noktasını bekliyor

server-offline = Çevrimdışı

server-copy-share = Bağlantıyı Kopyala ve Paylaş

server-start-tunnel = Tüneli devreye almaya başla

server-reinstall-connect = Connect eklentisini (yeniden) yükleyin

server-offline-notice = Çevrimdışı Sunucu Uyarısı: online-mode=false ayarıyla, herkes herhangi bir kullanıcı adıyla bağlanabilir veya yönetici UUID’lerini taklit edebilir.

server-install-authme = AuthMeReloaded’ı yükleyin (Çevrimdışı sunucular için önerilir)

server-graceful-stop = Yavaş ve Kontrolü Olan Durma

server-start = Başla

server-restart = Yeniden başlat

server-open-folder = Klasörü Aç

server-edit-properties = Özellikleri Düzenle

server-delete = Sil

server-no-output = Henüz çıktı yok — sunucuyu başlatın.

server-console-running = konsol komutu…

server-console-stopped = önce sunucuyu başlatın

server-props-aria = Sunucu özelliklerini düzenle

server-props-title = server.properties — { $id }

server-props-saved = Ayarlar kaydedildi — değişikliklerin geçerli olması için sunucuyu yeniden başlatın.

server-action-failed = Sunucu işlemi başarısız oldu

server-save-failed = Kaydetme işlemi başarısız oldu

server-authme-installed = AuthMeReloaded, plugins/ dizinine kuruldu.

server-connect-installed = Minekube Connect eklentisi, plugins/ dizinine kuruldu.

server-share-copied = Adres kopyalandı — arkadaşlarınıza gönderin!

server-share-copy-failed = Kopyalama işlemi başarısız oldu — adresi manuel olarak seçin.

server-delete-title = Sunucuyu silmek mi?

server-delete-message = Bu komut, sunucu dizinini ve içindeki tüm dosyaları siler.

server-created = Sunucu { $name } oluşturuldu.

server-orphaned-badge = Yetim (Devam Ediyor)

server-kill-orphaned = Yetim Kalmış İşlemi Sonlandır

server-connect-status-disabled = Engelli

server-connect-instructions = Sunucu çalışırken arkadaşlar, paylaşım adresi aracılığıyla internet üzerinden bağlanabilir — bağlantı noktası yönlendirmesi gerekmez. Adres, yourname.connect.minekube.net şeklinde görünür.

server-connect-enable = Bağlantıyı Etkinleştir

server-connect-disable = Bağlantıyı Devre Dışı Bırak

server-connect-install = Eklentiyi Yükle

server-connect-remove = Bağlantıyı Kaldır

server-connect-enabled-toast = Minekube Connect etkinleştirildi — eklenti, sunucunun bir sonraki başlatılışında yüklenecektir.

server-connect-disabled-toast = Minekube Connect devre dışı bırakıldı.

server-connect-removed = Minekube Connect eklentisi kaldırıldı.
# server control panel

servers-manage = Yönet

server-tab-console = Konsol

server-tab-files = Dosyalar

server-tab-properties = Özellikler

server-tab-startup = Girişim

server-tab-backups = Yedeklemeler

server-tab-network = Ağ

server-metric-cpu = CPU

server-metric-memory = Bellek

server-metric-disk = Disk

server-metric-uptime = Çalışma Süresi

server-metric-state = Eyalet

server-metric-disk-hint = Sunucu klasörünün toplam boyutu.

server-address-label = Sunucu Adresi

server-address-copied = Sunucu adresi kopyalandı.

server-copy-address = Sunucu adresini kopyala

server-props-native-hint = Yerel sunucular, bağlantı noktalarını Pumpkin.toml dosyasında saklar — burada yalnızca sunucu bağlantı noktası kullanılır.

server-startup-preview = Başlatma komutu

server-startup-memory-min = Minimum bellek (MiB)

server-startup-memory-max = Maksimum bellek (MiB)

server-startup-port = Liman

server-startup-jvm-flags = Özel JVM bayrakları

server-startup-jvm-hint = Boşlukla ayrılmış; bellek bayraklarının önüne eklenir.

server-startup-java = Java çalışma zamanı ortamı

server-startup-java-hint = Blank, sunucu sürümü için otomatik olarak algılanan en uygun çalışma zamanını seçer.

server-startup-eula = Kullanım Lisans Sözleşmesini otomatik olarak kabul et

server-startup-eula-hint = Başlangıçta eula=true yazılır; off seçeneği, eula.txt dosyasını düzenleyene kadar kabul işlemini askıya alır.

server-startup-running-block = Başlangıç ayarlarını düzenlemeden önce sunucuyu durdurun.

server-startup-saved = Başlatma ayarı kaydedildi — bir sonraki başlatmada uygulanacak.

server-files-name = Ad

server-files-size = Boyut

server-files-modified = Değiştirildi

server-files-new-folder = Yeni Klasör

server-files-folder-name = Klasör adı

server-files-folder-created = Klasör oluşturuldu.

server-files-upload = Dosyaları Yükle

server-files-uploaded = { $count } dosya yüklendi.

server-files-archive = Arşiv Seçildi

server-files-archived = { $name } adresine arşivlendi

server-files-delete-selected = Seçilenleri Sil

server-files-delete-confirm = { $count } seçili girdileri silmek istiyor musunuz?

server-files-deleted = { $count } öğe silindi.

server-files-not-editable = Burada yalnızca metin yapılandırmaları düzenlenebilir — diğer dosyalar için “Klasörü Aç” seçeneğini kullanın.

server-files-empty = Bu klasör boş.

server-files-editor-title = Metin düzenleyici

server-files-unsaved = Kaydedilmemiş değişiklikler

server-files-discard = Sil

server-files-saved = Dosya kaydedildi.

server-backups-desc = Yedeklemeler, dünya ve kimlik yapılandırmalarını sunucunun yedekleme klasörüne ZIP dosyası olarak kaydeder.

server-backups-create = Yedek Oluştur

server-backups-created = Oluşturuldu

server-backups-created-toast = Yedekleme oluşturuldu.

server-backups-empty = Henüz yedekleme yapılmadı.

server-backups-restore = Yedeklemeyi geri yüklemek mi?

server-backups-restore-confirm = { $name } dosyasını mevcut sunucu dosyalarının üzerine yazarak geri yüklemek ister misiniz?

server-backups-restored = Yedekleme geri yüklendi — değişikliklerin geçerli olması için sunucuyu yeniden başlatın.

server-backups-delete-confirm = { $name } silmek ister misiniz?

server-network-connect-desc = Minekube Connect, bu sunucuya genel bir paylaşım adresi atar. Oluşturma sihirbazında bu özelliği etkinleştirin.

## New server wizard

newserver-title = Yeni Sunucu

newserver-aria = Yeni sunucu

newserver-step1 = Sunucu yazılımını seçin.

newserver-checking = … 'da mevcut sürümleri kontrol etme

newserver-cpu = Ana bilgisayar CPU hedefi: { $target } — yerel derlemeler bununla eşleştirilir ({ $label }).

newserver-step2 = { $software } için sürümü seçin.

newserver-fetching = … sürümlerini getiriliyor

newserver-step3 = Ad, bağlantı noktası ve bellek.

newserver-name = Sunucu adı

newserver-name-placeholder = Sunucum

newserver-port = Liman

newserver-memory = Bellek: { $min }-{ $max } MiB

newserver-max-below-min = Maksimum bellek, minimum değerin altında — bayrak atlanır.

newserver-step4 = Sunucuya kimler erişebilir?

newserver-local = Yalnızca Yerel

newserver-local-desc = LAN ve localhost — tünel yok.

newserver-connect = Minekube Connect Tünelini Etkinleştir

newserver-connect-desc = Arkadaşlar, bağlantı noktası yönlendirme yapmadan internet üzerinden bağlanıyor (connect.minekube.com).

newserver-offline = Çevrimdışı Mod (online-mode=false)

newserver-offline-desc = Korsan / üçüncü taraf istemcilere izin verir. TwilightMC, bu sunucular için AuthMeReloaded’ı önerir.

newserver-offline-warning = Çevrimdışı Sunucu Uyarısı: online-mode=false ayarıyla, herkes herhangi bir kullanıcı adıyla bağlanabilir veya yönetici UUID’lerini taklit edebilir. Daha sonra sunucu kartından AuthMeReloaded’ı tek tıklamayla yükleyebilirsiniz.

newserver-create = Sunucu Oluştur

newserver-creating = … 'ın Oluşturulması

newserver-next-networking = Sonraki: Ağ Oluşturma

newserver-next = Sonraki

newserver-back = Geri

software-paper-note = Yüksek performanslı Bukkit sunucusu

software-purpur-note = Kağıt çatal, maksimum özelleştirilebilirlik

software-vanilla-note = Resmi Mojang sunucusu

software-fabric-note = Hafif mod yükleyici

software-pumpkin-note = Çok iş parçacıklı yerel sunucu

software-velocity-note = Modern vekil (dünya yok)

software-forge-note = Mod yükleyici — otomatik yükleyici

software-neoforge-note = Mod yükleyici, otomatik yükleyici

software-steel-note = Yerel sunucu, otomatik indirme

## BareBones gate

barebones-title = BareBones şablonu gereklidir

barebones-aria = BareBones şablonu gereklidir

barebones-message = CleanroomMC'nin 1.12.2 sürümünü güvenli bir şekilde başlatabilmesi için BareBones Template (Cleanroom) modlarına (Fugue, MixinBooter, ConfigAnytime, Scalar Legacy) ihtiyaç duyar.

barebones-install = Modrinth'ten temel modları yükleyin — anahtar gerekmez

barebones-install-note = Fugue, MixinBooter, ConfigAnytime – 1.12.2 sürümü için (Forge)

barebones-import = İndirilen .zip dosyasını içe aktar…

barebones-import-note = CurseForge paketi zip dosyası (manifest.json + overrides/)

barebones-open = CurseForge'da BareBones Şablonunu Aç

barebones-open-note = Oradan zip dosyasını indirin, ardından yukarıya aktarın

barebones-scalar = Scalar Legacy yalnızca CurseForge’da mevcuttur: Tek tıklamayla yükleme işlemi diğer üç platformu da kapsar ve bu olmadan da geçiş yapılabilir.

barebones-close = Kapat

barebones-launch = 1.12.2 Sürümünü Yayınla

barebones-installed =
    Installed { $count } { $count ->
        [one] core mod
       *[other] core mods
    }: Fugue, MixinBooter, ConfigAnytime.

barebones-scalar-note = Scalar Legacy yalnızca CurseForge’da mevcut ve atlandı — bu mod olmadan da koşullar karşılanıyor. İsterseniz BareBones’un tam zip dosyasını da içe aktarın.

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

barebones-import-filter = CurseForge mod paketi

barebones-import-title = CurseForge mod paketi zip dosyasını içe aktar

## Install prompts

install-modpack-title = Modpaketi Yükle

install-modpack-drop = Buraya bir .mrpack veya .twpack dosyası bırakın

install-modpack-or-paste = veya yolunu / URL’sini aşağıya yapıştırın

install-modpack-placeholder = C:\downloads\pack.mrpack  |  https://modrinth.com/…

install-modpack-installing = … 'ın Kurulumu

install-modpack-install = .mrpack dosyasını yükleyin

delete-title = Örneği sil

delete-body = { $name } adresini ve tüm oyun dosyalarını silmek mi?

delete-move-trash = Çöp Kutusuna Taşı

delete-move-trash-title = Klasörü, instance kök dizininin yanındaki .twilight-trash klasörüne taşır

delete-permanently = Kalıcı Olarak Sil

delete-permanently-title = Bu örnek dizini kalıcı olarak siler

prompt-rename-title = Örneği yeniden adlandır

prompt-rename-message = { $name } için yeni bir görüntü adı seçin.

prompt-rename-placeholder = Örnek adı

prompt-rename-confirm = Adını değiştir

dialog-export-instance = Örneği dışa aktar

dialog-export-twpack = Örneği .twpack olarak dışa aktar

dialog-export-zip = Örneği .zip olarak dışa aktar

filter-zip-archive = ZIP arşivi

filter-twilight-pack = Alacakaranlık paketi

filter-images = Görseller

filter-mods = Modlar

edit-add-mods-title = Mod ekle

dev-warning-banner = Desteklenmiyor / Geliştirici Modu: İmzasız geliştirici sürümleri, HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 ayarı ve --developer-single-player seçeneği desteklenmemektedir ve bu durum dünyaların bozulmasına veya kayıt dosyalarının zarar görmesine neden olabilir.

dev-copy-command-unredacted = Sansürsüz Fırlatma Komutunu Kopyala (belirteçler içerir)

dev-copied-command-unredacted = Sansürsüz fırlatma komutu kopyalandı — gizli tutun.

dev-unredacted-warning = Bu komut, canlı oturum belirteçlerini içerir. Yalnızca yerel hata ayıklama amacıyla kopyalayın ve asla başkalarıyla paylaşmayın.

dev-provenance = Menşe

settings-dev-horizon = Horizon geliştiricisi bayrakları

settings-dev-horizon-desc = Bu bayraklar yalnızca Horizon (yerel Rust) başlatmalarını etkiler ve yalnızca Geliştirici Modu etkinken eklenir.

settings-dev-horizon-offline = HORIZON_LAUNCHER_DEVELOPER_OFFLINE=1 ayarını yapın (kaynaktan derleme / imzalanmamış)

settings-dev-horizon-single-player = --developer-single-player parametresini ekle

settings-dev-horizon-allow-unsigned = İmzasız veya yerel kaynak koddan derlenmiş Horizon ikili dosyalarına izin ver

settings-dev-rss = Başlatıcı işlemi RSS

settings-dev-cas-blobs = CAS blobları

settings-dev-cas-size = CAS boyutu

settings-dev-last-launch = Son fırlatma aşamaları

settings-dev-phase-preflight = Yayın Öncesi Kontrol

settings-dev-phase-assets = Varlıklar

settings-dev-phase-natives = Yerliler

settings-dev-phase-spawn = Spawn

settings-dev-phase-total = Toplam

settings-dev-ms = { $value } ms

settings-dev-no-launch = Henüz herhangi bir fırlatma ölçülmemiştir.

settings-dev-history = Geliştiricinin sürüm yayınlama geçmişi

settings-dev-history-desc = Geliştirici Modunda gerçekleştirilen başlatmalar için sınırlı kaynak geçmişi günlüğü.

settings-dev-history-clear = Geçmişi temizle

settings-dev-history-clear-confirm = Kaydedilmiş tüm geliştirici başlatmalarını silmek ister misiniz?

settings-dev-history-cleared = Geliştirici yayın geçmişi silindi.

settings-dev-history-empty = Kayıtlı herhangi bir geliştirici lansmanı bulunmamaktadır.

settings-dev-history-flags = Bayraklar

settings-dev-config-redacted = Hassas anahtarlar ve jetonlar otomatik olarak gizlenir.

dev-mode-tap-hint = Geliştirici Modu’nun kilidini açmak için { $remaining } seçeneğine birkaç kez daha dokunun.

dev-mode-disabled = Geliştirici Modu devre dışı bırakıldı.

dev-mode-active = Geliştirici Modu

dev-mode-badge = Geliştirici

settings-dev-master = Uygulama Geliştirici Modunu Etkinleştir

settings-dev-master-desc = Teşhis, hata ayıklama işaretçileri ve Horizon geliştirici kaynak bilgisi için ana anahtar. Bu anahtar kapatıldığında tüm geliştirici araçları anında gizlenir.

about-brand-title = TwilightMC { $channel } v{ $version }

about-workspace = Çalışma Alanı v{ $version }

about-host = Sunucu { $os } / { $arch }

about-updates-title = Güncellemeler

about-updates-desc = Güncellemeler her zaman sizin tercihinizdir: TwilightMC, arka planda hiçbir zaman sunucuyu kontrol etmez veya siz tıklamadan hiçbir şey yüklemez.

about-updates-deferred = Beta öncesi yol haritasında, manuel ve kanalı algılayan bir “Güncellemeleri Kontrol Et” düğmesi yer almaktadır. O zamana kadar, sürümler sayfasını kullanarak etiketleri ve sağlama toplamlarını inceleyebilirsiniz.

about-update-channel = Güncelleme kanalı

about-update-check = Güncellemeleri Kontrol Et

about-update-checking = GitHub Sürümlerini Kontrol Etme…

about-update-current = Güncel sürüm: { $version }

about-update-latest = { $channel } adresindeki en son haberler: { $tag }

about-update-newer = Daha yeni bir sürüm mevcuttur.

about-update-current-ok = Bu kanalda en son gelişmelerden haberdarsınız.

about-update-open = Yayın Sayfasını Aç

about-update-notes = Sürüm notları

about-update-error = Güncelleme kontrolü başarısız: { $error }

about-update-checksums = İndirdiğiniz herhangi bir derlemeyi çalıştırmadan önce checksums.sha256 dosyasını doğrulayın.

about-channels-title = Kanal genel bakış

about-channel-stable = Kararlı

about-channel-stable-desc = Tam destekli sürümler; hata düzeltmeleri yalnızca en son Kararlı alt sürüme eklenir.

about-channel-star = Yıldız (Beta)

about-channel-star-desc = Beta dalından özellik açısından tamamlanmış bir sürüm; bu dala yalnızca hata düzeltmeleri ve iyileştirmeler eklenir.

about-channel-bolide = Bolide (Alfa)

about-channel-bolide-desc = Hızla güncellenen önizleme sürümleri; sürümler arasında formatlar ve seçenekler değişebilir.

about-channel-snapshot = Anlık görüntü

about-channel-snapshot-desc = Main dalından alınan sürekli güncellenen sürüm; her push'ta yenilenir; hiçbir zaman yama uygulanmaz.

about-ecosystem-title = Ekosistem ve destek

about-link-issues = Bir hata bildir

about-link-crowdin = Crowdin çevirileri

about-link-cas = crates.io'daki twilight-cas

about-link-discord = Discord topluluğu

about-support-title = Gönüllü destek

about-support-desc = TwilightMC ücretsizdir, reklam içermez ve telemetri verisi toplamaz: kozmetik öğeler asla satılmaz. Ko-fi bağışları gönüllü olarak yapılır ve gelecekteki kod imzalama masraflarına aktarılır.

about-security-title = Güvenlik ve lisanslama

about-security-desc = İkili dosyalar işaretsizdir. İndirdiğiniz dosyaları checksums.sha256 dosyasına göre doğrulayın ve çalıştırmadan önce bunları GitHub Actions’ın herkese açık iş akışlarından yeniden oluşturun.

about-license-desc = Çok katmanlı lisanslama: yardımcı program kutuları (twilight-cas dahil) Apache-2.0 lisansına tabidir; başlatıcı ve uygulama kutuları ise AGPL-3.0 veya daha yeni bir sürüm lisansına tabidir.

about-credits-desc = Kaynaklar: Prism Launcher, FreesmLauncher, Modrinth, Horizon, Catppuccin ve Twitter Twemoji (CC-BY 4.0); görme engelli/işitme engelli erişilebilirlik konusunda ilham verdikleri için cheryy_on_top ve mimoji’ye teşekkürler.

about-credits-discord = Sabatank Discord

## Java auto-download

settings-java-autodownload-title = Java'yı Otomatik Olarak İndir

settings-java-autodownload-desc = Resmi satıcılardan doğrulanmış bir JDK/JRE dosyasını, yapılandırılmış Java Çalışma Ortamları klasörüne indirin. Yayınlanan sağlama toplamları, dosyanın açılmasından önce doğrulanır.

java-download-major = Java sürümü

java-download-action = İndir ve Kur

java-download-working = Java'yı indirme { $major }.

java-download-done = Yüklü Java { $major }: { $path }

java-download-error = İndirme başarısız: { $error }

## Launcher Home

settings-crash-title = Anonim kaza raporları

settings-crash-desc = Varsayılan olarak kapalıdır. Arka planda hiçbir veri toplanmaz veya gönderilmez. Bir çökme durumunda, redakte edilmiş raporun önizlemesi açılır ve siz bunu kopyalamak, bir sorun bildirimi açmak ya da göndermek arasında seçim yaparsınız.

settings-crash-enabled = Hata raporu önizlemelerini etkinleştir

settings-crash-prompt = Hata raporu göndermeden önce sorunuz

settings-crash-endpoint = Sonuç noktasını bildir

settings-crash-endpoint-hint = "Gönder" düğmesi tarafından kullanılan isteğe bağlı HTTPS uç noktası.

settings-crash-saved = Kaza raporu ayarları kaydedildi.

crash-title = Hata raporu (kimlik bilgileri gizlenmiş)

crash-warning = Aşağıdaki her satırı gözden geçirin. “Gönder” düğmesine tıklamadığınız sürece hiçbir şey gönderilmez.

crash-no-endpoint = Herhangi bir son nokta yapılandırılmamış — bunun yerine raporu kopyalayın veya bir sorun bildirimi açın.

crash-disable = Bir daha sorma

crash-copy = Raporu kopyala

crash-copied = Panoya kopyalandı.

crash-issues = Sorun izleme sistemini aç

crash-send = Rapor gönder

## Developer debug protocol

crash-sending = … dosyasını gönderme

crash-sent = Rapor gönderildi.

crash-error = Gönderme başarısız: { $error }

crash-close = Kapat

header-back-home = Ana Sayfaya Dön

nav-back-home-title = Ana sayfaya dön

client-oneclient-attribution = Polyfrost tarafından hazırlanan topluluk mod paketi • Modrinth üzerinden indirildi

client-oneclient-attribution-polyfrost = Polyfrost tarafından hazırlanan topluluk mod paketi • Polyfrost CDN'den yüklendi

client-oneclient-mc-version = Minecraft sürümü

client-oneclient-fetching = OneClient sürümlerini alma…

client-oneclient-fetching-detail = Modrinth’ten gelen imzalı kataloğu okumak

client-oneclient-refresh = OneClient kataloğunu yenile

client-oneclient-empty = Şu anda kullanılabilir hiçbir OneClient sürümü bulunmamaktadır.

client-oneclient-install = Yükle ve Çalıştır

client-oneclient-installing = … 'ın Kurulumu

client-oneclient-update = Güncelleme ve Lansman

client-oneclient-installed = { $name } kuruldu

client-twilightmc-client-title = TwilightMC İstemci Mod Paketi

client-twilightmc-client-desc = Resmi vanilla+ optimizasyon ve HUD paketi

client-twilightmc-client-coming-soon = Yakında

## Accounts

settings-wallpaper = Duvar kağıdı

settings-wallpaper-desc = Başlatıcının arka planını göster: pakete dahil bir sahne seçin veya kendi resminizi kullanın.

settings-wallpaper-none = Duvar kağıdı yok

settings-wallpaper-custom = Özel resim

settings-wallpaper-choose-image = Resim seçin

settings-wallpaper-remove = Duvar kağıdını sökün

settings-wallpaper-dim = Kaplama mukavemeti

settings-wallpaper-blur = Bulanıklık

settings-wallpaper-preset-aurora = Aurora

settings-wallpaper-preset-dusk = Alacakaranlık

settings-wallpaper-preset-ocean = Okyanus

settings-wallpaper-preset-forest = Orman

settings-emoji-pack = Emoji paketi

settings-emoji-pack-desc = Başlatıcı genelinde emoji olarak kullanılan görseller. Eksik simgeler için Twemoji kullanılır.

emoji-pack-twemoji = Twemoji

emoji-pack-hint-twemoji = Twitter görseli · varsayılan

emoji-pack-noto = Noto Renkli Emoji

emoji-pack-hint-noto = Google sanat eseri · düz renk

emoji-pack-fluent-3d = Fluent 3D

emoji-pack-hint-fluent-3d = Microsoft görseli · parlak 3D

emoji-pack-fluent-color = Canlı Renk

emoji-pack-hint-fluent-color = Microsoft görseli · düz renk

emoji-pack-fluent-flat = Fluent Flat

emoji-pack-hint-fluent-flat = Microsoft görseli · minimal düz tasarım

emoji-pack-fluent-high-contrast = Akıcı Yüksek Kontrast

emoji-pack-hint-fluent-high-contrast = Microsoft görseli · belirgin kontrast

cas-stats-reflinks = İlgili bağlantılar: { $count }

cas-stats-hardlinks = Sabit bağlantılar: { $count }

cas-stats-junctions = Kavşaklar: { $count }

cas-stats-symlinks = Sembolik bağlantılar: { $count }

cas-stats-copies = Kopyalar: { $count }

server-tab-overview = Genel Bakış

server-tab-analytics = Analitik

server-tab-filesystem = Dosya sistemi

server-tab-snapshots = Anlık görüntüler

server-tab-schedules = Programlar

server-tab-resources = Kaynaklar

server-tab-settings = Ayarlar

server-tab-activity = Etkinlik

server-overview-loader = Yükleyici

server-overview-software = Yazılım

server-overview-version = Sürüm

server-overview-java = Java çalışma zamanı ortamı

server-overview-java-auto = Otomatik olarak algılandı

server-overview-port = Liman

server-overview-disk-of = { $total }'den

server-overview-recent = En son etkinlik

server-overview-no-activity = Henüz kaydedilmiş bir etkinlik yok.

server-analytics-desc = Sunucu çalışırken canlı örnekler alınır; bu oturumun geçmişi saklanır.

server-analytics-cpu = CPU

server-analytics-memory = Bellek (MiB)

server-analytics-disk = Disk

server-analytics-uptime = Çalışma Süresi

server-analytics-samples = { $count } örnekleri

server-analytics-avg = ortalama

server-analytics-peak = zirve

server-analytics-session = oturum

server-analytics-empty-title = Henüz örnek yok

server-analytics-empty = Sunucuyu başlatarak CPU, bellek, disk ve çalışma süresi ile ilgili gerçek zamanlı verileri toplayın.

server-snapshots-desc = Hafif `snapshots/` zaman dilimi anlık görüntüleri (sürüm, boyut, zaman damgası, not, fark); `backups/` dizininden farklıdır.

server-snapshots-create = Anlık Görüntü Oluştur

server-snapshots-created-toast = Anlık görüntü oluşturuldu.

server-snapshots-empty = Henüz anlık görüntü yok.

server-snapshots-restore = Anlık görüntüyü geri yüklemek mi?

server-snapshots-restore-confirm = { $name } dosyasını mevcut sunucu dosyalarının üzerine yazarak geri yüklemek istiyor musunuz?

server-snapshots-restored = Anlık görüntü geri yüklendi — değişikliklerin geçerli olması için sunucuyu yeniden başlatın.

server-snapshots-delete-confirm = { $name } silmek ister misiniz?

server-schedules-desc = Sunucu çalışırken başlatıcının yürüttüğü tekrarlanan görevler.

server-schedules-add = Program Ekle

server-schedules-empty = Henüz bir program yok.

server-schedules-action = Eylem

server-schedules-command = Konsol komutunu gönder

server-schedules-snapshot = Anlık görüntü oluştur

server-schedules-restart = Sunucuyu yeniden başlat

server-schedules-command-label = Konsol komutu

server-schedules-interval = Her (saniye)

server-schedules-interval-hint = En az 10 saniye.

server-schedules-enabled = Etkinleştirildi

server-schedules-run-now = Şimdi Çalıştır

server-schedules-executed = Program uygulandı.

server-schedules-created = Program eklendi.

server-schedules-deleted = Program kaldırıldı.

server-schedules-needs-command = Gönderilecek konsol komutunu girin.

server-schedules-never = Asla

server-schedules-on = Tarih:

server-schedules-off = Kapalı

server-schedules-toggle = Bu programı aç/kapat

server-schedules-delete-confirm = { $action } zamanlamasını silmek mi?

server-schedules-col-action = Eylem

server-schedules-col-interval = Aralık

server-schedules-col-last = Son tur

server-schedules-col-state = Eyalet

server-schedules-interval-value = { $secs }s

server-schedules-running-only = Zamanlanmış işler yalnızca sunucu çalışırken yürütülür.

server-resources-desc = Sunucu yapılandırmasının görsel gösterimi ve yüklü eklentiler/modlar.

server-resources-config = Sunucu yapılandırması

server-resources-port = Liman

server-resources-max-players = En fazla oyuncu sayısı

server-resources-motd = Günün Fotoğrafı

server-resources-difficulty = Zorluk seviyesi

server-resources-gamemode = Oyun Modu

server-resources-online-mode = Çevrimiçi mod

server-resources-online-hint = Çevrimiçi mod, kimlik doğrulaması yapılmamış istemcileri reddeder. Bu özelliği devre dışı bırakmak için AuthMeReloaded gereklidir.

server-resources-saved = Yapılandırma kaydedildi — değişikliklerin geçerli olması için sunucuyu yeniden başlatın.

server-resources-content = Eklentiler ve modlar

server-resources-content-empty = Henüz hiçbir .jar dosyası yüklenmemiştir.

server-resources-content-hint = Bir jar dosyasını etkinleştirmek veya devre dışı bırakmak için düğmeyi değiştirin; içerik eklemek için gerçek jar dosyalarını içe aktarın.

server-resources-import = .jar dosyasını içe aktar

server-resources-imported = { $count } jar dosyası/dosyaları içe aktarıldı.

server-resources-enabled = Etkinleştirildi

server-resources-disabled = Engelli

server-resources-folder = Klasör

server-settings-identity = Sunucu kimliği

server-settings-name = Sunucu adı

server-settings-name-hint = Adı değiştirme işlemi sunucu klasörünü başka bir yere taşır — önce sunucuyu durdurun.

server-settings-rename = Adını değiştir

server-settings-renamed = Sunucunun adı değiştirildi.

server-settings-maintenance = Bakım

server-settings-auto-eula = Kullanım Lisans Sözleşmesini otomatik olarak kabul et

server-settings-auto-eula-hint = Her başlatıldığında eula=true yazılır.

server-settings-orphan-none = Yetim kalmış işlem yok.

server-settings-orphan-clean = Yetim öğeyi temizle

server-settings-danger = Tehlikeli bölge

server-settings-delete-hint = Sunucu dizinini ve içindeki tüm dosyaları siler.

server-activity-desc = Bu sunucuya ait başlatıcı işlemlerinin kalıcı denetim günlüğü (son 200 kayıt).

server-activity-empty = Henüz kaydedilmiş bir etkinlik yok.

server-activity-col-time = Zaman

server-activity-col-event = Etkinlik

server-activity-col-detail = Ayrıntılar

server-activity-refresh = Yenile

server-activity-started = Sunucu başlatıldı

server-activity-stopped = Sunucu durdu

server-activity-killed = Sunucu kapatıldı

server-activity-orphan_cleaned = Orphan temizlendi

server-activity-command = Komut gönderildi

server-activity-snapshot_created = Anlık görüntü oluşturuldu

server-activity-snapshot_restored = Anlık görüntü geri yüklendi

server-activity-file_modified = Dosya değiştirildi

server-activity-file_uploaded = Dosya yüklendi

server-activity-schedule_executed = Program uygulandı

server-activity-schedule_failed = Zamanlama başarısız oldu

server-activity-renamed = Sunucunun adı değiştirildi

server-activity-eula = EULA ayarı değiştirildi

about-link-tangled = Karışık ayna (salt okunur)

about-credits-emoji = Emoji görselleri: Google Noto Emoji (Apache-2.0), Microsoft Fluent Emoji (MIT) ve Twitter Twemoji (CC-BY 4.0).

settings-java-autodownload-open = Java'yı otomatik olarak indir...

java-download-vendor = Satıcı

java-download-image-type = Paket türü

nav-home = Ana Sayfa

page-home-title = Ana Sayfa

page-home-subtitle = Kütüphanenize genel bakış

home-eyebrow = TwilightMC Başlatıcı

home-welcome = Hoş geldin, { $name }

home-welcome-guest = TwilightMC’ye hoş geldiniz

home-resume-hint = Son oturumunuz: { $name }

home-resume-empty = Oynamaya başlamak için bir örnek seçin

home-resume-title = En son oynanan oturumu başlat

home-resume = En Son Oynanan Oyuna Geri Dön

home-recent = Tekrar Başla

home-open-library = Açık kütüphane

home-play = Oyna

home-open = Aç

home-open-title = Örnek klasörünü açın

home-never-played = Hiç oynamadım

home-playtime-minutes = { $count } en az oynanan

home-playtime-hours = { $count } h oynadı

home-no-recent = Henüz son zamanlarda oynanan örnek yok. Başlamak için kütüphaneden bir tane ekleyin.

home-discover = Modrinth'te keşfedin

home-discover-desc = Talep üzerine getirilen, gündemde olan topluluk projeleri. Reklam yok, sponsor yok.

home-filter-mods = Modlar

home-filter-modpacks = Mod paketleri

home-discover-loading = … 'daki projeler yükleniyor

home-discover-offline = Çevrimdışı — Modrinth’e ulaşılamadı.

home-discover-empty = Şu anda trend olan bir şey yok.

home-retry = Tekrar dene

home-install = Yükle

home-installed = { $name } kuruldu

home-need-instance = Önce bir örnek oluşturun, ardından Home'dan modları yükleyin.

home-view-project = Görüntüle

home-system = Sistem anlık görüntüsü

home-servers-card = Sunucular ve P2P

home-servers-card-desc = Sunucularınızı ve eş bağlantılarınızı yönetin

home-cas-card = CAS alanında tasarruf sağlandı

home-cas-card-desc = { $size } paylaşılan bağlantı deposunda

## Crash report (opt-in, anonymized)

settings-dev-debug-protocol = Hata ayıklama protokolü

settings-dev-debug-protocol-warning = Yalnızca Geliştirici Modu. Bu uç noktalar yerel başlatıcının durumunu gösterir — bunları localhost’a bağlayın ve herhangi bir yerde yayınlamadan önce bir API anahtarı gerektirin.

settings-dev-debug-http-plain-warning = Düz HTTP: Trafik şifrelenmez.

settings-dev-debug-no-auth-warning = API anahtarı ayarlanmamış: Her yerel çağrı yapan kullanıcı güvenilir kabul edilir.

settings-dev-debug-http-enabled = HTTP hata ayıklama uç noktasını etkinleştir

settings-dev-debug-protocol-port = Liman

settings-dev-debug-http-tls = TLS kullanın

settings-dev-debug-http-bind = Varsayılan olarak 127.0.0.1 adresine bağlıdır.

settings-dev-debug-mcp-enabled = MCP uç noktasını etkinleştir

settings-dev-debug-mcp-port = MCP bağlantı noktası

settings-dev-debug-mcp-bind = Varsayılan olarak 127.0.0.1 adresine bağlıdır.

settings-dev-debug-require-key = API anahtarı gereklidir

settings-dev-debug-no-key = Anahtar oluşturulmadı

settings-dev-debug-generate-key = Anahtar oluştur

settings-dev-debug-clear-key = Temizle

settings-dev-debug-copy-key = Kopyala

settings-dev-debug-cert = Sertifika

settings-dev-debug-cert-pending = henüz oluşturulmadı

settings-dev-debug-copy-cert = Yolu kopyala

settings-dev-debug-scopes = Kapsamları oku

settings-dev-debug-copy-mcp = MCP yapılandırmasını kopyala

settings-dev-debug-protocol-refresh = Yenile

settings-dev-debug-protocol-export = İhracat izleme

settings-dev-debug-skill-path = Hata ayıklama becerisi

settings-dev-debug-protocol-empty = Henüz herhangi bir hata ayıklama olayı kaydedilmedi.

settings-dev-debug-key-generated = API anahtarı oluşturuldu.

settings-dev-debug-copied = Panoya kopyalandı.

## Packs

packs-delete-title = { $name } kısmını kaldırın

wizard-modrinth-packs = Modrinth Mod Paketleri

wizard-modrinth-search = Modrinth mod paketlerini ara…

wizard-technic-packs = Technic Mod Paketleri

wizard-technic-search = Technic mod paketlerini ara…

wizard-atlauncher-packs = ATLauncher Mod Paketleri

wizard-atlauncher-search = ATLauncher mod paketlerini ara…

wizard-atlauncher-loading = ATLauncher mod paketleri yükleniyor…

wizard-atlauncher-empty = Bu aramayla eşleşen hiçbir ATLauncher mod paketi bulunamadı.

wizard-atlauncher-mc = Minecraft { $version }

wizard-ftb-title = Canavarı Besle

wizard-ftb-import-only = FTB paketleri yalnızca içe aktarılabilir. Paketi FTB Uygulaması ile veya feed-the-beast.com adresinden indirin, ardından arşivi buraya içe aktarın. TwilightMC, FTB API anahtarı kullanmaz.

wizard-ftb-import-action = Bir FTB paketini içe aktar

wizard-pack-version = Sürüm

wizard-pack-install = Yükle

wizard-pack-installing = … 'ın Kurulumu

settings-services-pastebin = Pastebin Hizmeti

settings-services-pastebin-desc = İsteğe bağlı günlük / hata dosyası yükleme ve paylaşma. Tür, temel URL ve jeton kalıcı olarak kaydedilir; temel URL boş bırakıldığında hizmetin varsayılan değeri kullanılır.

settings-pastebin-type = Hizmet türünü yapıştır

settings-pastebin-base-url = Ana URL

settings-pastebin-token = API jetonu

settings-pastebin-token-placeholder = isteğe bağlı

settings-services-servers = Hizmet sunucuları

settings-metadata-server = Meta Veri Sunucusu

settings-metadata-server-desc = Özel Meta v1 temel URL’si; boş bırakılırsa varsayılan Mojang/Prism/Freesm yedekleme zinciri kullanılır.

settings-assets-server = Varlık Sunucusu

settings-fml-libraries-server = Eski FML Kütüphaneleri Sunucusu

settings-fml-libraries-server-desc = Özel Legacy Forge/FML kütüphaneleri için temel URL (Minecraft 1.5.2 ve önceki sürümler); boş bırakılırsa varsayılan değer kullanılır.

settings-user-agent = Kullanıcı Aracısı

settings-use-default = Varsayılanı Kullan

settings-services-api-keys = API Anahtarları

settings-msa-client-id = Microsoft Kimlik Doğrulama (MSA İstemci Kimliği)

settings-msa-client-id-desc = Özel geçersiz kılma; boş bırakılırsa = yerleşik varsayılan değer.

settings-modrinth-token = Modrinth (Modrinth Token)

settings-modrinth-token-placeholder = isteğe bağlı kişisel kimlik bilgisi

settings-modrinth-token-desc = Yapılandırıldığında Yetkilendirme yoluyla eklenen isteğe bağlı kişisel belirteç; boş = anahtarsız. Kaydedildikten sonra bir daha asla gösterilmez.

settings-technic-key = Technic (Technic API / Platform Anahtarı)

settings-technic-api-base = Technic API temel URL'si

settings-polyplus = PolyPlus

settings-polyplus-url = PolyPlus URL'si

settings-services-saved = Hizmetler kaydedildi.

wizard-curseforge-packs = CurseForge Mod Paketleri

wizard-curseforge-search = CurseForge'da mod paketlerini ara…

wizard-curseforge-keyless = CurseForge için bir API anahtarı ve etkinleştirilmiş entegrasyon gereklidir. Bunu Ayarlar -> Hizmetler -> API Anahtarları -> CurseForge bölümünden yapılandırın.

wizard-curseforge-manual-fallback = Tarayıcıda açarak manuel olarak indirin

worlds-browse-curseforge = CurseForge Dünyalarına Göz Atın

worlds-curseforge-title = CurseForge Dünyaları

worlds-curseforge-notice = CurseForge dünyaları için CurseForge'un etkinleştirilmesi ve bir API anahtarı gereklidir. Bir dünyanın dağıtımı engellenmişse, onu tarayıcınızda açın ve manuel olarak içe aktarın.

worlds-curseforge-install = Yükle

worlds-curseforge-blocked = Dağıtım için engellendi

worlds-curseforge-installed = CurseForge World kuruldu.

settings-pastebin-type-custom = Özel

platform-custom = Özel

platform-import = İthalat

platform-atlauncher = ATLauncher

platform-curseforge = CurseForge

platform-ftb = FTB

platform-modrinth = Modrinth

platform-technic = Teknik

loader-none = Yok

loader-neoforge = NeoForge

loader-forge = Demirci

loader-fabric = Kumaş

loader-quilt = Yorgan

loader-ornithe = Ornithe

loader-liteloader = LiteLoader

loader-cleanroom = Temiz Oda

loader-legacy-fabric = Eski Kumaş

loader-horizon = Horizon (Rust)

browse-search-worlds-curseforge = CurseForge dünyalarında arama yap.

browse-worlds-subtitle = CurseForge - { $instance } - MC { $version }

browse-worlds-filter = Yalnızca indirilebilir

browse-worlds-no-downloadable = Bu filtreye uyan indirilebilir dünya bulunmamaktadır.

browse-worlds-searching = CurseForge'da arama yapılıyor.

browse-worlds-files-loading = Dünya dosyaları yükleniyor.

browse-worlds-select = İncelemek istediğiniz dünyayı seçin.

browse-worlds-files-empty = Bu dünya için listelenen dosya yok.

browse-worlds-file-version = Dünya dosyası

browse-worlds-download-install = World'ü İndir ve Kur

browse-worlds-installing = world dosyası yükleniyor.

browse-worlds-blocked-fallback = Bu dünyanın dağıtımı engellenmiştir. Elle indirmek için tarayıcınızda CurseForge sayfasını açın.

browse-worlds-open-page = CurseForge sayfasını aç

browse-worlds-file-meta = MC { $versions } - { $date }

browse-worlds-blocked-file = Dağıtım için engellendi

download-stage-downloading = İndirme

download-stage-installing = Yükleme

download-stage-resolving = Çözümleme

download-stage-extracting = Çıkarma

edit-components-loader-version = Yükleyici sürümü: { $version }

edit-components-loader-latest = en son kararlı sürüm

edit-loader-title = Mod yükleyicisini değiştir

edit-loader-desc = Bu örneğin meta verilerini günceller. Yükleyici öğeleri başlatma sırasında indirilir; şu anda hiçbir dosya kopyalanmaz.

edit-loader-horizon-note = Horizon, Rust dilinde yazılmış bir motor olup buradan değiştirilemez.

edit-select-loader = Mod yükleyici

edit-loader-version = Yükleyici sürümü (boş bırakılırsa = en son kararlı sürüm)

edit-loader-save = Yükleyiciyi uygulayın

edit-loader-saving = Başvuru.

edit-loader-saved = Mod yükleyici güncellendi.

edit-vanilla-title = Mod yükleyici yüklü değil

edit-vanilla-desc = Vanilla ve Horizon sürümlerinde modlar çalıştırılamaz. “Version Components” bölümünden Fabric, Quilt, Forge, NeoForge veya desteklenen başka bir yükleyiciyi kurun, ardından geri dönüp modları ekleyin.

edit-vanilla-install = Bir mod yükleyici kurun

edit-download-mods-vanilla = Modları indirmeden önce bir mod yükleyici kurun.

edit-show-incompatible = Uyumsuz olanları göster

edit-sort-enabled = Etkinleştirildi

edit-sort-name = Ad

edit-sort-version = Sürüm

edit-sort-size = Boyut

edit-sort-modified = Değiştirildi

edit-mods-no-match = Bu filtreye uyan hiçbir mod yüklü değil.

edit-mod-actions = Eylemler

edit-mod-details = Mod ayrıntıları

edit-mod-enabled = Etkinleştirildi

edit-mod-disabled = Engelli

edit-mod-description-empty = Bu modun meta verilerinde herhangi bir açıklama bulunmamaktadır.

edit-mod-mc-version = Minecraft

edit-mod-filename = Dosya

edit-mod-incompatible-badge = Uyumsuz

edit-mod-incompatible-version = Bu mod, Minecraft { $version } için geliştirilmemiştir.

edit-select-mod-hint = Bir mod seçerek meta verilerini inceleyin ve modu etkinleştirin, devre dışı bırakın veya silin.

edit-view-configs = Yapılandırmaları görüntüle

edit-view-configs-title = Örnek yapılandırma klasörünü açar

mod-show-incompatible = Uyumsuz olanları göster

mod-incompatible = Uyumsuz

mod-incompatible-title = Uyumsuz sürüm

mod-incompatible-confirm = Bu sürüm, sunucunun Minecraft sürümüyle veya yükleyicisiyle uyuşmuyor. Yine de yüklemek ister misiniz?

mod-install-anyway = Yine de yükle
# CurseForge blocked / missing-mods dialog + Downloads watcher (Task 4)

curse-blocked-title = Bazı modlar otomatik olarak indirilemedi

curse-blocked-explain = Bu CurseForge modları, üçüncü taraf dağıtımı nedeniyle engellenmiştir veya çözümlenememiştir. Bunları tarayıcınızda indirin; ardından TwilightMC, ilgili JAR dosyalarını minecraft/mods klasörüne otomatik olarak yükleyecektir.

curse-blocked-mod-name = Mod

curse-blocked-open = Aç

curse-blocked-open-all = Tümünü Aç

curse-blocked-downloads-watcher = İndirilenler klasörünüzü, uygun .jar dosyaları açısından kontrol etmek

curse-blocked-watching = İndirme İşlemlerini İzleme

curse-blocked-installed = Yüklü

curse-blocked-still-missing = Hâlâ kayıp

curse-blocked-exact-url = Tam indirme URL’si
# Modgrade security & malware checking (https://modgrade.com/api)

modgrade-attribution = Modgrade’den güvenlik verileri

modgrade-view-page = Modgrade'de görüntüle

modgrade-confirmed-malware = Doğrulanmış kötü amaçlı yazılım

modgrade-warning = Güvenlik uyarısı

modgrade-blocked-download = İndirme engellendi: Bu platformda kötü amaçlı yazılım tespit edildi

modgrade-not-checked = İşaretlenmemiş

modgrade-offline = Çevrimdışı: önbelleğe alınmış güvenlik verilerinin kullanılması

modgrade-feed-enabled = Modgrade kötü amaçlı yazılım beslemesi (çevrimdışı, telemetri yok)

modgrade-live-lookup-enabled = Modgrade canlı proje arama (isteğe bağlı)

modgrade-settings-section = Modgrade Güvenlik

settings-instances-source = Örnek dizin kaynağı

settings-instances-source-twilightmc = TwilightMC dizini

settings-instances-source-prism = Prism / MultiMC dizini

settings-instances-source-freesm = Freesm dizini

settings-instances-source-auto = Otomatik (tercihen Prism/Freesm)

dialog-export-mrpack = Modrinth paketini dışa aktar

filter-mrpack = Modrinth paketi (.mrpack)

edit-export-mrpack = .mrpack dosyasını dışa aktar

settings-unlocked-secrets = Açığa Çıkan Sırlar

settings-unlocked-secrets-desc = Keşfettiğin gizli temalar.

settings-secret-theme = Gizli tema

easter-egg-unlocked = Gizli tema açıldı: { $name }

badapple-title = Kötü Elma!!

badapple-play = Oyna

badapple-pause = Duraklat

badapple-reset = Sıfırla

badapple-close = Kapat

badapple-canvas-label = Bad Apple siluet animasyonu

badapple-note = Tek renkli bir silüetle yapılan bir saygı duruşu. Ses dosyası dahil değildir.

theme-preset-christmas-dark = Karanlık Noel

theme-preset-christmas-light = Noel Işıkları

settings-seasonal-theme = Mevsimsel Tema (Aralık ayında otomatik Noel teması)

settings-seasonal-theme-desc = Aralık ayı boyunca otomatik olarak “Christmas Dark” veya “Christmas Light” moduna geçin.

settings-seasonal-enabled = Mevsimsel tema etkinleştirildi.

settings-seasonal-disabled = Mevsimsel tema devre dışı bırakıldı.

settings-december-banner = Aralık ayındayız — Christmas Dark / Light’ı denesene?

settings-december-apply = Noel temasını uygula

settings-december-dismiss = Kapat
# Version Components (Prism-style component stack)

vc-loading = Bileşenler yükleniyor.

vc-filter-placeholder = Filtre bileşenleri.

vc-col-name = Ad

vc-col-version = Sürüm

vc-col-type = Tür

vc-kind-minecraft = Minecraft

vc-kind-loader = Mod Yükleyici

vc-kind-intermediary = Aracı Eşlemeler

vc-kind-lwjgl = LWJGL

vc-kind-jarmod = Kavanoz Modu

vc-kind-custom = Özel

vc-badge-custom = Özel

vc-badge-disabled = Engelli

vc-toggle-enabled = Etkinleştirme/devre dışı bırakma

vc-saved = Bileşen kaydedildi.

vc-removed = Bileşen kaldırıldı.

vc-customized = Bileşen, yerel bir yama olarak özelleştirilmiştir.

vc-reverted = Yerel yama geri alındı.

vc-version-changed = Sürüm { $version } olarak ayarlandı.

vc-patch-saved = Yama kaydedildi.

vc-added = Bileşen eklendi.

vc-jarmod-added = Jar modu eklendi.

vc-install-loader = Yükleyiciyi yükle...

vc-change-version = Sürümü Değiştir...

vc-move-up = Yukarı Git

vc-move-down = Aşağı Git

vc-remove = Kaldır

vc-customize = Kişiselleştir

vc-revert = Geri al

vc-edit-json = JSON'u düzenle...

vc-add-empty = Boş Ekle...

vc-add-jarmod = Minecraft.jar dosyasına ekle...

vc-download-all = Tümünü İndir

vc-reload = Yeniden Yükle

vc-apply = Başvur

vc-add = Ekle

vc-loader-installed = Yükleyici kuruldu.

vc-loader-note = Gerektiğinde, uygun ara eşlemeler ve LWJGL otomatik olarak eklenir.

vc-mapping-version = Ara sürüm (boş = Minecraft ile eşleşir)

vc-mapping-version-hint = Minecraft'a uygun

vc-change-version-title = Sürümü değiştir: { $name }

vc-version-search = Sürümleri ara.

vc-version-manual = Ya da sürümü manuel olarak girin.

vc-no-versions = Hiçbir sürüm bulunamadı.

vc-type-release = Yayın

vc-type-snapshot = Anlık görüntü

vc-type-old-beta = Eski Beta

vc-type-old-alpha = Eski Alfa

vc-recommended = önerilen

vc-detail-kind = Tür

vc-detail-local-patch = Yerel yama

vc-detail-requires = Gerekli olanlar

vc-edit-json-hint = Yerel yamaları düzenleme /<uid>.json dosyasında geçersiz kılma. UID değiştirilemez.

vc-empty-name = Bileşen adı

vc-download-all-done = { $count } bileşenleri alındı.

vc-detail-provenance = Menşe

vc-provenance-upstream = Upstream Meta

vc-detail-conflicts = Çatışmalar

common-copied = Kopyalandı

server-copy-failed = Kopyalanamadı

server-state-crashed = Kaza yaptı

server-section-minecraft = Minecraft

server-tab-software = Yazılım

server-tab-plugins = Eklentiler

server-address = Sunucu Adresi

server-backups-open = Aç

server-snapshots-note = Not

server-snapshots-meta = Sürüm / dosyalar

server-snapshots-created = Anlık görüntü oluşturuldu.

server-software-desc = Sunucu yazılımını ve Minecraft sürümünü mevcut konumda değiştirin, yükseltin, eski sürüme geçirin veya yeniden yükleyin. `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/` ve `eula.txt` dosyaları korunur.

server-software-current = Mevcut

server-software-label = Sunucu yazılımı

server-software-version = Minecraft sürümü

server-software-loader-version = Yükleyici sürümü (isteğe bağlı)

server-software-preserve = `world/`, `server.properties`, `pumpkin.toml`, `plugins/`, `mods/`, `eula.txt` dosyaları korunur; eski yapı yeniden çözümlenir.

server-software-blocked-running = Yazılımı değiştirmeden önce sunucuyu durdurun.

server-software-applying = Başvuru.

server-software-apply = Yazılımı yükleyin

server-software-updated = Sunucu yazılımı güncellendi.

server-plugins-desc = `plugins/` (Paper/Purpur/Velocity) veya `mods/` (Fabric/Forge/NeoForge) dizinlerindeki `.jar` dosyalarını yönetin; etkinleştirin/devre dışı bırakın (`.jar.disabled`), yükleyin, silin ve Modrinth'ten tek tıklamayla kurun. Modgrade güvenlik kontrolünden geçmiştir.

server-plugins-add-local = .jar dosyasını yükle

server-plugins-empty = Yüklü eklenti/mod yok.

server-plugins-added = Eklenti eklendi.

server-plugins-installed = Eklenti yüklendi.

server-plugins-delete-confirm = { $name } silmek ister misiniz?

server-plugins-enable = Etkinleştir

server-plugins-disable = Devre dışı bırak

server-plugins-search-placeholder = Modrinth eklentilerini / modlarını ara...

server-plugins-no-results = Sonuç bulunamadı.

server-plugins-install = Yükle

server-stop = Dur

security-passed = Uygun / Geçti

security-warning = Uyarı

security-confirmed-malware = Doğrulanmış Kötü Amaçlı Yazılım

security-unverified = Doğrulanmamış / Silinmiş

security-not-checked = İşaretlenmemiş

security-scan-safety = Tarama Güvenliği

security-scan-plugins-safety = Eklentileri Tarama Güvenliği

security-scanning = Taramada.

security-scanned = Güvenlik taraması tamamlandı.

security-scan-failed = Tarama başarısız oldu.

security-attribution = Modgrade tarafından sağlanan güvenlik verileri.

security-section = Güvenlik ve Kötü Amaçlı Yazılım Taraması

security-offline-note = Çevrimdışı malware.json beslemesi, mod başına telemetri verisini hiç kullanmaz; canlı arama, tetiklendiğinde yalnızca genel Modrinth/CurseForge kimliklerini veya seçilen dosya hash değerlerini sorgular.

security-modgrade-link = https://modgrade.com

modgrade-malware-feed-enabled = Çevrimdışı kötü amaçlı yazılım verisi akışı (malware.json, ETag)

modrinth-hash-check-enabled = Modrinth hash doğrulaması (version_file SHA-1)

security-block-malware = Doğrulanmış kötü amaçlı yazılımlar indirilemez.
# Per-instance settings (Prism-style overrides)

inst-settings-tab-java = Java ve Bellek

inst-settings-tab-window = Pencere ve Konsol

inst-settings-tab-env = Ortam ve Komutlar

inst-settings-tab-notes = Notlar

inst-settings-override = Genel Ayarları Geçersiz Kıl

inst-settings-reset = Genel Varsayılan Ayarlara Sıfırla

inst-settings-save = Ayarları Kaydet

inst-settings-saved = Örnek ayarları kaydedildi.

inst-settings-reset-done = Örnek geçersiz kılmaları, genel varsayılan değerlere sıfırlanır.

inst-settings-loading = Örnek ayarları yükleniyor...

inst-settings-save-failed = Örnek ayarları kaydedilemedi.

inst-settings-using-global = Genel başlatıcı ayarlarının kullanılması.

inst-settings-java-title = Java Kurulumu

inst-settings-java-select = Java Çalışma Ortamı Tespit Edildi

inst-settings-java-auto = Otomatik algılama / Genel varsayılan ayar

inst-settings-java-path = Özel Java Yürütülebilir Dosyası

inst-settings-java-path-placeholder = javaw / java çalıştırılabilir dosyasının yolu

inst-settings-java-browse = Göz at...

inst-settings-java-skip-compat = Java uyumluluk kontrolünü atla

inst-settings-memory-title = Bellek ve Çöp Toplayıcı

inst-settings-memory-min = Asgari Bellek (MiB)

inst-settings-memory-max = Maksimum Bellek (MiB)

inst-settings-gc-preset = GC Ön Ayarı

inst-settings-gc-default = Varsayılan

inst-settings-gc-auto = Otomobil

inst-settings-gc-zgc = ZGC Kuşağı

inst-settings-gc-shenandoah = Shenandoah

inst-settings-gc-aikar = Aikar'ın G1GC'si

inst-settings-gc-custom = Özel

inst-settings-jvm-args-title = Ek JVM Argümanları

inst-settings-jvm-mode = Argüman Uygulaması

inst-settings-jvm-mode-replace = Global JVM argümanlarını değiştir

inst-settings-jvm-mode-append = Küresel JVM argümanlarına ekle

inst-settings-jvm-args-placeholder = Örneğin: -XX:+UnlockExperimentalVMOptions -Dfml.ignoreInvalidMinecraftCertificates=true

inst-settings-window-title = Oyun Penceresi

inst-settings-window-maximized = Maksimize Edilmiş / Tam Ekran Olarak Başlat

inst-settings-window-width = Pencere Genişliği (px)

inst-settings-window-height = Pencere Yüksekliği (px)

inst-settings-console-title = Konsol ve Hesap

inst-settings-console-inherit = Global değişkeni devral

inst-settings-console-yes = Evet

inst-settings-console-no = Hayır

inst-settings-show-console = Çalıştırma sırasında konsolu göster

inst-settings-auto-close-console = Oyun düzgün bir şekilde kapatıldığında konsolun otomatik olarak kapanması

inst-settings-account-label = Tercih Edilen Hesap

inst-settings-account-global = Aktif global hesabı kullan

inst-settings-env-title = Ortam Değişkenleri

inst-settings-env-desc = Minecraft alt sürecine aktarılan özel ortam değişkenleri.

inst-settings-env-key = Değişken Adı

inst-settings-env-value = Değer

inst-settings-env-add = Değişken Ekle

inst-settings-env-empty = Örnek başına tanımlanmış ortam değişkeni bulunmamaktadır.

inst-settings-commands-title = Başlatma Komutları ve Kancalar

inst-settings-commands-warning = Güvenlik notu: Wrapper, başlatma öncesi ve çıkış sonrası komutlar, doğrudan yerel kullanıcı ayrıcalıklarınızla yürütülür. Yalnızca güvendiğiniz komutları girin.

inst-settings-wrapper-cmd = Wrapper Komutu

inst-settings-wrapper-placeholder = örn. gamemoderun veya mangohud --dlsym

inst-settings-prelaunch-cmd = Lansman Öncesi Komutu

inst-settings-prelaunch-placeholder = Minecraft başlamadan önce çalışır (sıfırdan farklı bir çıkış kodu, başlatma işlemini durdurur)

inst-settings-postexit-cmd = Çıkış Sonrası Komutu

inst-settings-postexit-placeholder = Minecraft kapatıldıktan sonra çalışır

inst-settings-commands-vars-hint = Kullanılabilir değişkenler: $INST_NAME, $INST_ID, $INST_DIR, $INST_MC_DIR, $INST_JAVA

inst-settings-notes-title = Örnek Notları

inst-settings-notes-desc = Bu örnek için kişisel notlar, mod paketi hatırlatmaları veya sunucu adresleri.

inst-settings-notes-placeholder = Bu örnek için notlar yazın...
# Automatic CAS deduplication & on-demand Modgrade project lookup

cas-auto-deduplicate-label = Yüklemelerden sonra otomatik olarak optimize et ve tekilleştir

cas-auto-deduplicate-desc = Sıfır kopyalamalı bağlama etkinleştirildiğinde, mods/, resourcepacks/ ve shaderpacks/ dizinlerindeki verilerin engellemesiz arka plan tekilleştirmesini küresel CAS deposuna gerçekleştirir.

security-partly-checked = Kısmen işaretlendi

security-modgrade-lookup = Modgrade Arama

security-modgrade-lookup-title = Modgrade Proje Arama API kontrolünü çalıştır

security-modgrade-looking-up = Yukarı bakarken...

security-modgrade-lookup-done = Modgrade araması tamamlandı ({ $count } öğe kontrol edildi).

security-modgrade-lookup-failed = Modgrade sorgusu başarısız oldu.

security-modgrade-view-page = Modgrade'de görüntüle
