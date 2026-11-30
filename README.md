# Ekran Alıntı Aracı

**v0.7.6:** Windows'ta görünen uygulama adı **Ekran Alıntı Aracı** olarak güncellendi. Dock entegrasyonunun bozulmaması için çalıştırılabilir dosya ve komut satırı adı `WinSS.exe`, ayar dizini ve uygulama kimliği korunur.

Umay Hub iÃ§in Rust ile yazÄ±lmÄ±ÅŸ Windows x64 ekran gÃ¶rÃ¼ntÃ¼sÃ¼ aracÄ±. Alan seÃ§ince altta Ã§izim araÃ§larÄ±, yanda yeniden seÃ§me, kopyalama, kaydetme ve iptal dÃ¼ÄŸmeleri gÃ¶rÃ¼nÃ¼r. SeÃ§imin kÃ¶ÅŸelerini sÃ¼rÃ¼kleyerek Ã¶lÃ§Ã¼yÃ¼ deÄŸiÅŸtirebilirsin.

Kalem, ok, Ã§izgi, dikdÃ¶rtgen, elips, metin, fosforlu kalem, mozaik, numaralandÄ±rma, silgi ve renk seÃ§ici doÄŸrudan gÃ¶rÃ¼ntÃ¼de Ã§alÄ±ÅŸÄ±r.

Metin aracÄ±nÄ± seÃ§, gÃ¶rÃ¼ntÃ¼de yazmak istediÄŸin yere tÄ±kla ve doÄŸrudan oraya yaz. Enter metni uygular, Esc taslaÄŸÄ± iptal eder. Ekran modu imlecin bulunduÄŸu monitÃ¶rÃ¼ editÃ¶rde aÃ§ar. Alan modu monitÃ¶rler arasÄ±nda seÃ§im yapabilir ve kenardaki kÃ¼Ã§Ã¼k taÅŸmalarÄ± monitÃ¶r sÄ±nÄ±rÄ±na oturtur.

Arka planda yalnÄ±zca kÄ±sayol ve komut sÃ¼reci Ã§alÄ±ÅŸÄ±r. Grafik dÃ¼zenleyici yakalama veya ayarlar aÃ§Ä±ldÄ±ÄŸÄ±nda baÅŸlar ve pencere kapandÄ±ÄŸÄ±nda kapanÄ±r.

## Umay Hub ve ISO entegrasyonu

| Hub eylemi | Komut |
| --- | --- |
| Yeni Yakalama | `WinSS.exe --capture area` |
| Pencere yakala | `WinSS.exe --capture window` |
| Ekran yakala | `WinSS.exe --capture monitor` |
| TÃ¼m ekranlarÄ± yakala | `WinSS.exe --capture desktop` |
| AyarlarÄ± aÃ§ | `WinSS.exe --settings` |
| KullanÄ±cÄ± oturumunda gizli baÅŸlat | `WinSS.exe --background` |
| Arka plan sÃ¼recini kapat | `WinSS.exe --quit` |

`WinSS.exe` dosyasÄ±nÄ± Hub'Ä±n uygulama paketine ekleyin ve komutlarÄ± kurulu dosyanÄ±n tam yolu ile Ã§aÄŸÄ±rÄ±n. Oturum baÅŸlangÄ±cÄ±nda Ã§alÄ±ÅŸmasÄ± isteniyorsa `--background` Ã§aÄŸrÄ±sÄ±nÄ± ISO'nun kullanÄ±cÄ± oturumu baÅŸlatma akÄ±ÅŸÄ±na baÄŸlayÄ±n. Yakalama kullanÄ±cÄ± oturumunda Ã§alÄ±ÅŸÄ±r ve yÃ¶netici izni gerektirmez. AynÄ± oturumdaki ek Ã§aÄŸrÄ±lar Ã§alÄ±ÅŸan Ã¶rneÄŸe iletilir.

WinSS Ã§ift tÄ±klanÄ±nca Ayarlar penceresini aÃ§ar. Oturum baÅŸlangÄ±cÄ±na eklenen `--background` komutu pencere aÃ§madan Ã§alÄ±ÅŸÄ±r. Sistem tepsisi ve gÃ¶rev Ã§ubuÄŸunda simge gÃ¶stermez. Yeni kurulumda alan iÃ§in `PrtSc`, tÃ¼m ekranlar iÃ§in `Ctrl+Shift+S` denenir. TuÅŸ kayÄ±t edilemezse sÄ±rasÄ±yla `Ctrl+Alt+A` ve `Ctrl+Alt+D` denenir. Etkin tuÅŸlar ayarlarda gÃ¶rÃ¼nÃ¼r. Windows'un ekran alÄ±ntÄ±sÄ± `PrtSc` ile aÃ§Ä±lÄ±yorsa **Ayarlar > EriÅŸilebilirlik > Klavye** bÃ¶lÃ¼mÃ¼ndeki Print Screen seÃ§eneÄŸini kontrol edin. [Windows klavye ayarlarÄ±](https://support.microsoft.com/en-gb/accessibility/windows/keyboard-shortcuts-in-windows)

Ã–nceki ayarlar `%APPDATA%\win_ss_gui\config.json` Ã¼zerinden okunur. Oturumda baÅŸlatma seÃ§eneÄŸi yeni kurulumda kapalÄ±dÄ±r. VarsayÄ±lan PNG dizini **Resimler > EkranGoruntuleri**.

## AyarlarÄ± aÃ§ma

Yakalama kÄ±sayoluna bas, seÃ§im Ã§ubuÄŸundaki diÅŸli **Ayarlar** dÃ¼ÄŸmesine tÄ±kla. **KÄ±sayollar** sekmesinde iki yakalama tuÅŸunu deÄŸiÅŸtirebilir, **KayÄ±t ve baÅŸlangÄ±Ã§** sekmesinde kayÄ±t klasÃ¶rÃ¼nÃ¼ ve oturumda baÅŸlatmayÄ± ayarlayabilirsin. **AyarlarÄ± Kaydet** ile deÄŸiÅŸiklikler uygulanÄ±r. Ayarlar Hub Ã¼zerinden veya `WinSS.exe --settings` komutuyla da aÃ§Ä±lÄ±r.

Print Screen tuÅŸunu tek baÅŸÄ±na kullanmak iÃ§in **KÄ±sayollar** sekmesinde istediÄŸin yakalama modundaki **Tek tuÅŸ PrtSc** dÃ¼ÄŸmesine ve ardÄ±ndan **AyarlarÄ± Kaydet** dÃ¼ÄŸmesine tÄ±kla.

KÄ±sayol kutusunda **Win + Shift** seÃ§ildiÄŸinde ana tuÅŸ **S** olarak seÃ§ilir. Bu tercihi kaydettiÄŸinde, WinSS arka planda Ã§alÄ±ÅŸtÄ±ÄŸÄ± sÃ¼rece Win + Shift + S seÃ§tiÄŸin WinSS yakalama modunu aÃ§ar. BaÅŸka bir tuÅŸ grubu seÃ§tiÄŸinde Windows kendi kÄ±sayolunu yeniden alÄ±r.

Pencereli uygulama Ã¶ndeyken WinSS Ã¶nce Windows Graphics Capture ile ilgili monitÃ¶rÃ¼ yakalar. Tam ekran uygulamada Ã¶nce DXGI kullanÄ±lÄ±r. GPU yÃ¶ntemleri kullanÄ±labilir bir gÃ¶rÃ¼ntÃ¼ vermezse WinSS masaÃ¼stÃ¼ yakalamaya dÃ¶ner. Tam ekran pencere seÃ§im katmanÄ±na odak vermiyorsa, kare alÄ±ndÄ±ktan sonra geÃ§ici olarak kÃ¼Ã§Ã¼ltÃ¼lebilir. Yakalama kapandÄ±ÄŸÄ±nda WinSS kÃ¼Ã§Ã¼lttÃ¼ÄŸÃ¼ pencereyi geri getirir. [DXGI Desktop Duplication](https://learn.microsoft.com/en-ie/windows-hardware/drivers/display/desktop-duplication-api)

## KÄ±sayollar

- `Ctrl+C` gÃ¶rÃ¼ntÃ¼yÃ¼ panoya kopyalar.
- `Enter` veya `Ctrl+S` PNG kaydeder.
- `Ctrl+Z` son Ã§izimi geri alÄ±r.
- `Ctrl+Y` veya `Ctrl+Shift+Z` geri alÄ±nan Ã§izimi yine yapar.
- `Esc` mevcut yakalamayÄ± kapatÄ±r.

## Derleme

```powershell
cargo build --release --locked
```

Ã‡Ä±ktÄ± `target\release\win_ss_gui.exe`. DaÄŸÄ±tÄ±mda `WinSS.exe` olarak adlandÄ±rÄ±labilir.

## BaÄŸÄ±msÄ±z kurulum (Umay Market)

WinSS, Umay Dock olmadan da kullanÄ±labilir. [GitHub Releases](https://github.com/uurcanfdn1/umay-ekran-alinti-araci/releases) Ã¼zerinden Windows x64 iÃ§in iki seÃ§enek yayÄ±mlanÄ±r:

- `Ekran-Alinti-Araci-v<surum>-Setup.exe`: KullanÄ±cÄ± hesabÄ±na `%LOCALAPPDATA%\Programs\WinSS` klasÃ¶rÃ¼ne kurar; BaÅŸlat menÃ¼sÃ¼ne kÄ±sayol ve Windows YÃ¼klÃ¼ Uygulamalar bÃ¶lÃ¼mÃ¼ne WinSS kaldÄ±rma kaydÄ± ekler. Umay Market bu Setup.exe paketini kullanÄ±r.
- `WinSS.exe`: BaÄŸÄ±msÄ±z/taÅŸÄ±nabilir Ã§alÄ±ÅŸtÄ±rÄ±labilir dosya; Windows kurulum kaydÄ± oluÅŸturmaz.

AyrÄ±ca `SHA256SUMS.txt` her iki EXE'nin SHA-256 Ã¶zetini iÃ§erir. Umay Market indirmeden Ã¶nce GitHub Release dosyasÄ±nÄ±n SHA-256 bilgisini ve indirme sonrasÄ±nda dosyanÄ±n SHA-256 Ã¶zetini doÄŸrular. Ayarlar `%APPDATA%\win_ss_gui\config.json` iÃ§inde kalÄ±r.

Umay Dock yÃ¼klÃ¼yse WinSS zaten Dock iÃ§inde kullanÄ±labilir; ayrÄ± kurulum zorunlu deÄŸildir. Dock yoksa Market doÄŸrudan baÄŸÄ±msÄ±z WinSS sÃ¼rÃ¼mÃ¼nÃ¼ yÃ¼kleyebilir.

GitHub Actions `.github/workflows/archive-windows-exe.yml` her yeni sÃ¼rÃ¼m iÃ§in Windows test ve Release derlemesini Ã§alÄ±ÅŸtÄ±rÄ±r, Inno Setup kurulumunu oluÅŸturur ve aynÄ± sÃ¼rÃ¼mÃ¼n Ã¼zerine yanlÄ±ÅŸlÄ±kla yeniden yayÄ±n yapmadan sÃ¼rÃ¼m etiketini oluÅŸturur.

## Ekran Alıntı Aracı v0.7.6 simgesi

WinSS, kullanıcının seçtiği sade turkuaz ekran yakalama ikonunu kullanır. assets/winss-icon.png pencere simgesine, assets/winss.ico Windows EXE ve Setup dosyası simgelerine gömülür. Artı ve kesikli seçim çerçevesi tasarımı, Umay Dock simgesinden bağımsızdır.
