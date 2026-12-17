# DeutschUz (macOS & iOS Universal SwiftUI App)

`app.deutschuz.com` platformasidan ilhomlanib, **macOS 14+** va **iOS 17+** uchun yaratilgan universal **SwiftUI** ilovasi.

## Afzalliklari (app.deutschuz.com dan ustun tomonlari)
- **Native macOS va iOS interfeysi**: macOS’da `NavigationSplitView` yon paneli, iOS’da esa 5 ta asosiy bo‘limli `TabView`.
- **100% Offline talaffuz**: `AVSpeechSynthesizer` (`de-DE`) yordamida internetga ulanmasdan nemischa talaffuz (oddiy va sekin `0.7x` rejimlar).
- **To‘liq ochiq kontent**: Barcha A1–C1 grammatika darslari, matnlar, mavzular va o‘yinlar cheklovsiz ochiq.
- **SM-2 Spaced Repetition (SRS)**: So‘zlarni ilmiy asoslangan takrorlash algoritmi (*Qayta / Qiyin / Yaxshi / Oson*) va 3D kartochka animatsiyasi.
- **Lotin / Кирилл alifbo almashinuvi**: Ilova interfeysi va tarjimalarni bir tugma bilan Lotin yoki Kirill o‘zbekchasiga o‘tkazish.
- **Artikl ranglari**: `der` (ko‘k), `die` (pushti/qizil), `das` (yashil) rangli belgilari barcha bo‘limlarda.

## Xcode’da ishga tushirish
1. `DeutschUz` papkasini Mac kompyuteringizga ko‘chiring.
2. **XcodeGen** orqali `.xcodeproj` yaratish:
   ```bash
   brew install xcodegen
   xcodegen generate
   open DeutschUz.xcodeproj
   ```
   Yoki `Package.swift` faylini to‘g‘ridan-to‘g‘ri Xcode’da oching.
3. Target sifatida **My Mac** yoki **iPhone Simulator** tanlab `⌘R` tugmasini bosing.
