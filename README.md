# WinSS 0.7.4

Umay Hub için Rust ile yazılmış Windows x64 ekran görüntüsü aracı. Alan seçince altta çizim araçları, yanda yeniden seçme, kopyalama, kaydetme ve iptal düğmeleri görünür. Seçimin köşelerini sürükleyerek ölçüyü değiştirebilirsin.

Kalem, ok, çizgi, dikdörtgen, elips, metin, fosforlu kalem, mozaik, numaralandırma, silgi ve renk seçici doğrudan görüntüde çalışır.

Metin aracını seç, görüntüde yazmak istediğin yere tıkla ve doğrudan oraya yaz. Enter metni uygular, Esc taslağı iptal eder. Ekran modu imlecin bulunduğu monitörü editörde açar. Alan modu monitörler arasında seçim yapabilir ve kenardaki küçük taşmaları monitör sınırına oturtur.

Arka planda yalnızca kısayol ve komut süreci çalışır. Grafik düzenleyici yakalama veya ayarlar açıldığında başlar ve pencere kapandığında kapanır.

## Umay Hub ve ISO entegrasyonu

| Hub eylemi | Komut |
| --- | --- |
| Yeni Yakalama | `WinSS.exe --capture area` |
| Pencere yakala | `WinSS.exe --capture window` |
| Ekran yakala | `WinSS.exe --capture monitor` |
| Tüm ekranları yakala | `WinSS.exe --capture desktop` |
| Ayarları aç | `WinSS.exe --settings` |
| Kullanıcı oturumunda gizli başlat | `WinSS.exe --background` |
| Arka plan sürecini kapat | `WinSS.exe --quit` |

`WinSS.exe` dosyasını Hub'ın uygulama paketine ekleyin ve komutları kurulu dosyanın tam yolu ile çağırın. Oturum başlangıcında çalışması isteniyorsa `--background` çağrısını ISO'nun kullanıcı oturumu başlatma akışına bağlayın. Yakalama kullanıcı oturumunda çalışır ve yönetici izni gerektirmez. Aynı oturumdaki ek çağrılar çalışan örneğe iletilir.

WinSS çift tıklanınca Ayarlar penceresini açar. Oturum başlangıcına eklenen `--background` komutu pencere açmadan çalışır. Sistem tepsisi ve görev çubuğunda simge göstermez. Yeni kurulumda alan için `PrtSc`, tüm ekranlar için `Ctrl+Shift+S` denenir. Tuş kayıt edilemezse sırasıyla `Ctrl+Alt+A` ve `Ctrl+Alt+D` denenir. Etkin tuşlar ayarlarda görünür. Windows'un ekran alıntısı `PrtSc` ile açılıyorsa **Ayarlar > Erişilebilirlik > Klavye** bölümündeki Print Screen seçeneğini kontrol edin. [Windows klavye ayarları](https://support.microsoft.com/en-gb/accessibility/windows/keyboard-shortcuts-in-windows)

Önceki ayarlar `%APPDATA%\win_ss_gui\config.json` üzerinden okunur. Oturumda başlatma seçeneği yeni kurulumda kapalıdır. Varsayılan PNG dizini **Resimler > EkranGoruntuleri**.

## Ayarları açma

Yakalama kısayoluna bas, seçim çubuğundaki dişli **Ayarlar** düğmesine tıkla. **Kısayollar** sekmesinde iki yakalama tuşunu değiştirebilir, **Kayıt ve başlangıç** sekmesinde kayıt klasörünü ve oturumda başlatmayı ayarlayabilirsin. **Ayarları Kaydet** ile değişiklikler uygulanır. Ayarlar Hub üzerinden veya `WinSS.exe --settings` komutuyla da açılır.

Print Screen tuşunu tek başına kullanmak için **Kısayollar** sekmesinde istediğin yakalama modundaki **Tek tuş PrtSc** düğmesine ve ardından **Ayarları Kaydet** düğmesine tıkla.

Kısayol kutusunda **Win + Shift** seçildiğinde ana tuş **S** olarak seçilir. Bu tercihi kaydettiğinde, WinSS arka planda çalıştığı sürece Win + Shift + S seçtiğin WinSS yakalama modunu açar. Başka bir tuş grubu seçtiğinde Windows kendi kısayolunu yeniden alır.

Pencereli uygulama öndeyken WinSS önce Windows Graphics Capture ile ilgili monitörü yakalar. Tam ekran uygulamada önce DXGI kullanılır. GPU yöntemleri kullanılabilir bir görüntü vermezse WinSS masaüstü yakalamaya döner. Tam ekran pencere seçim katmanına odak vermiyorsa, kare alındıktan sonra geçici olarak küçültülebilir. Yakalama kapandığında WinSS küçülttüğü pencereyi geri getirir. [DXGI Desktop Duplication](https://learn.microsoft.com/en-ie/windows-hardware/drivers/display/desktop-duplication-api)

## Kısayollar

- `Ctrl+C` görüntüyü panoya kopyalar.
- `Enter` veya `Ctrl+S` PNG kaydeder.
- `Ctrl+Z` son çizimi geri alır.
- `Ctrl+Y` veya `Ctrl+Shift+Z` geri alınan çizimi yine yapar.
- `Esc` mevcut yakalamayı kapatır.

## Derleme

```powershell
cargo build --release --locked
```

Çıktı `target\release\win_ss_gui.exe`. Dağıtımda `WinSS.exe` olarak adlandırılabilir.

## Bağımsız kurulum (Umay Market)

WinSS, Umay Dock olmadan da kullanılabilir. [GitHub Releases](https://github.com/uurcanfdn1/umay-ekran-alinti-araci/releases) üzerinden Windows x64 için iki seçenek yayımlanır:

- `Umay-WinSS-v<surum>-Setup.exe`: Kullanıcı hesabına `%LOCALAPPDATA%\Programs\WinSS` klasörüne kurar; Başlat menüsüne kısayol ve Windows Yüklü Uygulamalar bölümüne WinSS kaldırma kaydı ekler. Umay Market bu Setup.exe paketini kullanır.
- `WinSS.exe`: Bağımsız/taşınabilir çalıştırılabilir dosya; Windows kurulum kaydı oluşturmaz.

Ayrıca `SHA256SUMS.txt` her iki EXE'nin SHA-256 özetini içerir. Umay Market indirmeden önce GitHub Release dosyasının SHA-256 bilgisini ve indirme sonrasında dosyanın SHA-256 özetini doğrular. Ayarlar `%APPDATA%\win_ss_gui\config.json` içinde kalır.

Umay Dock yüklüyse WinSS zaten Dock içinde kullanılabilir; ayrı kurulum zorunlu değildir. Dock yoksa Market doğrudan bağımsız WinSS sürümünü yükleyebilir.

GitHub Actions `.github/workflows/archive-windows-exe.yml` her yeni sürüm için Windows test ve Release derlemesini çalıştırır, Inno Setup kurulumunu oluşturur ve aynı sürümün üzerine yanlışlıkla yeniden yayın yapmadan sürüm etiketini oluşturur.
