# Lost & Found

İtirilmiş və tapılmış əşyalar üçün sadə iOS tətbiqi. İstifadəçi elan yerləşdirir, siyahıya baxır və əşya qaytarılanda elanı "Resolved" edir.

## Ekranlar

| Siyahı | Əlavə etmək | Detail |
|---|---|---|
| <img src="Screenshots/home.png" width="240"> | <img src="Screenshots/add.png" width="240"> | <img src="Screenshots/detail.png" width="240"> |

## Funksiyalar

**Əsas**
- Əşya əlavə etmək (ad və açıqlama məcburidir, boş qalanda xəbərdarlıq çıxır)
- "Lost" və ya "Found" seçmək
- Əşyaların siyahısı
- "Resolved" kimi işarələmək və geri qaytarmaq
- Əşyanı silmək (təsdiq soruşulur)

**Əlavə**
- Ad, yer və açıqlama üzrə axtarış
- All / Lost / Found filtri
- Detail səhifəsi
- Qalereyadan şəkil əlavə etmək
- Lokal yaddaş: tətbiq bağlanandan sonra da məlumat qalır
- Boş siyahı və tapılmayan axtarış üçün ayrıca görünüş
- Dark Mode

## "Resolved" qərarı

**Qərar:** Resolved elan gizlədilmir. Siyahının sonuna düşür, solğunlaşır və üzərində "RESOLVED" nişanı görünür.

**Niyə belə:**
- **Gizlətmək olmaz:** elan birdən yox olsa, istifadəçi onun silindiyini düşünə bilər. Səhvən basıbsa, geri qaytarmaq da çətin olar.
- **Yerində saxlamaq kifayət deyil:** həll olunmuş elanlar yuxarıda qalsa, hələ axtarılan əşyaları görməyə mane olar.
- **Sona salmaq + nişan:** aktiv elanlar həmişə öndədir, tarixçə isə itmir. Vəziyyət yalnız rənglə yox, sözlə də göstərilir.

Səhv basılıbsa, "Mark as active" ilə elan yenidən aktiv olur. Tamam lazımsız elan isə "Delete" ilə silinir.

## Texnologiyalar

- Swift, SwiftUI
- MVVM, `@Observable`
- SwiftData (SQLite əsaslı lokal yaddaş)
- PhotosPicker
- Xarici kitabxana və backend yoxdur

## Quruluş

```
LostFound/
├── App/          Giriş nöqtəsi, SwiftData konteyneri
├── Screens/
│   ├── Home/     HomeView, HomeViewModel
│   ├── AddItem/  AddItemView, AddItemViewModel
│   └── Detail/   DetailView, DetailViewModel
├── Models/       Item, ItemType, ItemFilter
├── Components/   ItemRow, SearchBar, FilterChip, FormField və s.
├── Modifiers/    Təkrar istifadə olunan modifier və button style-lar
├── Services/     ItemStore (bazaya yazma), PhotoCompressor, PreviewData
├── Theme/        Rənglər
└── Resources/    Assets
```

- **View** yalnız görünüşdür, **ViewModel** axtarış, filter, sıralama və yoxlamanı edir.
- Bazaya yalnız `ItemStore` yazır. Yadda saxlamaq alınmasa, dəyişiklik geri qaytarılır və xəta göstərilir.
- Şəkillər saxlanmazdan əvvəl kiçildilir (uzun tərəf ən çox 1200 px).

## Quraşdırma

Tələblər: Xcode 27 və ya daha yeni, iOS 17+

```bash
git clone https://github.com/asgarlinahid09/LostFound.git
cd LostFound
open LostFound.xcodeproj
```

Simulyator seçib `Cmd + R` basın. Real cihaz üçün **Signing & Capabilities** bölməsində öz Team-inizi seçin.
