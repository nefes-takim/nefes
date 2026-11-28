# ✅ Görev Listesi

Bu listedeki her satırı GitHub'da **ayrı bir Issue** olarak açın. Issue'yu ilgili kişiye atayın ve Projects board'una ekleyin.
Boyut: **S** = 1 puan (2-3 saat), **M** = 2 puan (5-6 saat), **L** = 3 puan (9-10 saat)

"Bekler" sütunu, o görevin başlaması için önce hangi görevin bitmesi gerektiğini gösterir.

---

## Hafta 0: Hazırlık (herkes)

| ID | Görev | Kim | Boyut |
|----|-------|-----|-------|
| H1 | Repo, branch kilidi (main için PR zorunlu, 1 onay), Projects board, etiketler (`çift-1`, `çift-2`, `çift-3`, `hata`, `2. sürüm`) | Burak | S |
| H2 | Flutter + Android Studio kurulumu, `flutter doctor` tamamen ✓ | Herkes | M |
| H3 | 🎯 **Deneme PR'ı:** `docs/<isim>-takim` branch'i aç, README'deki takım tablosuna kendi satırını yaz, PR aç, başkasının PR'ını onayla | Herkes | S |
| H4 | H3'te çıkacak merge conflict'leri birlikte çözün (bilerek çıkacak 😄) | Herkes | S |
| H5 | Toplantı: uygulamanın adı, renkleri, toplantı günü | Herkes | S |

---

## Çift 1: Hesap & Altyapı (Burak + 1 kişi), 19 puan

| ID | Görev | Boyut | Hafta | Bekler |
|----|-------|-------|-------|--------|
| A1 | Firebase projesini aç, Flutter'a bağla (`flutterfire configure`), Authentication (e-posta) ve Firestore'u aç. Herkesi konsola ekle | M | 1 | — |
| A2 | README'deki klasör yapısını kur, paketleri ekle, `provider` ayarını yap | S | 1 | — |
| A3 | Navigasyon iskeleti: alt menü (Ana Sayfa / Sağlık / Rozetler / Profil), şimdilik boş ekranlarla | M | 1 | A2 |
| A4 | `auth_service.dart`: kayıt, giriş, çıkış, şifre sıfırlama | M | 2 | A1 |
| A5 | Giriş, Kayıt ve Şifremi Unuttum ekranları + hata mesajları ("şifre yanlış" gibi) | M | 2 | A4, B1 |
| A6 | `models/kullanici.dart` + `kullanici_service.dart`: kullanıcı bilgisini Firestore'dan okuma ve yazma (bkz. `VERI_MODELI.md`) | M | 3 | A1 |
| A7 | Onboarding: 3 adımlı soru ekranı (tarih seçici, sayı girişi, fiyat girişi) → Firestore'a kaydet. İlk girişte göster, sonra gösterme | L | 3-4 | A6 |
| A8 | Profil & ayarlar: bilgileri düzenle, bildirim saati, çıkış yap | M | 6 | A6 |
| A9 | Firestore güvenlik kuralları: herkes sadece kendi verisini görebilsin (bkz. `VERI_MODELI.md`) | S | 6 | A6 |
| A10 | Kayma kaydı: "Sigara içtim" butonu → kaç adet, not → kaydet. "Sayacı sıfırla" seçeneği. Suçlayıcı olmayan, destekleyici metinler kullan | M | 7 | A6 |

## Çift 2: Ana Sayfa & İstatistik (2 kişi), 18 puan

| ID | Görev | Boyut | Hafta | Bekler |
|----|-------|-------|-------|--------|
| B1 | Figma'da stil rehberi (renkler, yazı tipleri, boşluklar) + `core/tema.dart` | M | 1 | — |
| B2 | Ortak widget'lar: ana buton, istatistik kartı, metin kutusu, yükleniyor göstergesi | M | 2 | B1 |
| B3 | `core/hesaplamalar.dart`: geçen süre, içilmeyen sigara, biriken para, harcanmayan zaman + **birim testleri** (`test/` klasörü) | M | 2-3 | — |
| B4 | Ana sayfa: saniye saniye akan canlı sayaç (gün / saat / dakika / saniye) | M | 3-4 | A6, B3 |
| B5 | Ana sayfa: 3 istatistik kartı (sigara, para ₺, zaman) + büyük 🆘 Kriz butonu (Çift 3'ün ekranına gider) | M | 4 | B4 |
| B6 | Sağlık ekranı: `ICERIK.md`'deki aşamalar, her aşama için ilerleme çubuğu, tamamlananlara ✓ | L | 5-6 | B3 |
| B7 | Tasarruf hedefi: hedef adı ve fiyatı gir → ana sayfada "%62 tamamlandı" göster | M | 7 | B5, A6 |
| B8 | Ana sayfaya "Bu hafta X krizi atlattın" özet kartı | M | 8 | C4 |
| B9 | Uygulama ikonu ve açılış ekranı (splash) | S | 9 | B1 |

## Çift 3: Motivasyon & Kriz (2 kişi), 18 puan

| ID | Görev | Boyut | Hafta | Bekler |
|----|-------|-------|-------|--------|
| C1 | Kriz akışının taslağı (Figma) + ipuçları ve motivasyon mesajlarını `ICERIK.md`'ye yaz | S | 1-2 | B1 |
| C2 | Nefes egzersizi: büyüyüp küçülen daire animasyonu (4 sn al, 4 sn tut, 4 sn ver, 4 sn bekle) + ekranda yazan talimat | L | 3-4 | — |
| C3 | Kriz ekranı: nefes egzersizi + rastgele ipucu + 15 dakikalık geri sayım + "ALO 171'i ara" butonu (`url_launcher`) | M | 4-5 | C2 |
| C4 | `models/kriz.dart` + `kriz_service.dart` + kriz bitince kayıt formu (şiddet 1-5, tetikleyici, atlattım/atlatamadım) | M | 5 | A6 |
| C5 | Kriz geçmişi ekranı: liste, tarih, tetikleyici ikonları | M | 6 | C4 |
| C6 | `models/rozet.dart`: rozet tanımları (`ICERIK.md`) + kazanılıp kazanılmadığının hesabı + **birim testleri** | M | 6 | B3 |
| C7 | Rozetler ekranı: kazanılanlar renkli, kilitliler gri, üstüne basınca açıklama | M | 7 | C6 |
| C8 | `bildirim_service.dart`: her gün seçilen saatte rastgele motivasyon mesajı. Android bildirim izni | L | 7-8 | A8 |
| C9 | Yasal uyarı: onboarding'de ve profilde "Bu uygulama tıbbi tavsiye vermez" metni | S | 8 | A7 |

---

## Hafta 9-10: Ortak

| ID | Görev | Kim |
|----|-------|-----|
| T1 | Test listesi hazırla (her özellik için "şunu yap → şu olmalı") | Test sorumlusu |
| T2 | Çapraz test: Çift 1 → Çift 2'nin, Çift 2 → Çift 3'ün, Çift 3 → Çift 1'in özelliklerini **gerçek telefonda** test eder, hataları Issue olarak açar | Herkes |
| T3 | Bulunan hataları düzelt | Her çift kendi hatalarını |
| T4 | README'yi son hâline getir, ekran görüntüleri ekle | Doküman & sunum |
| T5 | Sunum + 2 dakikalık demo videosu | Doküman & sunum + Burak |

---

## Bağımlılıklara dikkat ⚠️

En kritik görev **A6** (kullanıcı verisi). Çift 2 ve Çift 3'ün birçok görevi onu bekliyor.
- Çift 1 bunu **3. haftanın ortasına** kadar bitirmeye odaklansın.
- Diğerleri beklerken boş durmasın. Bekleme yapmadan başlanabilecek işler: B1, B2, B3, C1, C2. Bunlar Firebase'e ihtiyaç duymuyor.
- Gerekirse geçici olarak sahte veriyle çalışın, örneğin `birakmaTarihi = DateTime(2026, 12, 1)`. A6 bitince gerçeğine bağlarsınız.
