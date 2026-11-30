# 🚭 Nefes: Sigara Bırakma Uygulaması

> "Nefes" bir isim önerisi. Takım olarak başka bir isim seçerseniz burayı değiştirin.

Sigarayı bırakmak isteyenlere yardımcı olan bir mobil uygulama. Uygulamada şunlar var:
- Bıraktığın andan beri geçen süreyi canlı sayaçla gösterir.
- İçmediğin sigara sayısını ve biriktirdiğin parayı hesaplar.
- Vücudundaki iyileşmeyi aşama aşama gösterir (Dünya Sağlık Örgütü verileri).
- Canın çektiğinde (kriz anında) nefes egzersizi ve ipuçlarıyla yardım eder.
- Başarıların için rozet verir, her gün motivasyon bildirimi gönderir.

Flutter ile yazılıyor (Android ve iOS), veriler Firebase'de tutuluyor.

---

## 👥 Takım

| İsim | Çift | Ek sorumluluk | GitHub |
|------|------|---------------|--------|
| Burak | Çift 1: Hesap & Altyapı | Proje lideri, repo yöneticisi | @Buraks06-prog |
|  | Çift 1: Hesap & Altyapı | Firebase sorumlusu | @... |
| Cansu | Çift 2: Ana Sayfa & İstatistik | Tasarım sorumlusu | @cansudorduncu |
|  | Çift 2: Ana Sayfa & İstatistik | Test sorumlusu | @... |
|  | Çift 3: Motivasyon & Kriz | İçerik sorumlusu | @... |
|  | Çift 3: Motivasyon & Kriz | Doküman & sunum sorumlusu | @... |

> **İlk görev:** Herkes bu tabloya kendi satırını **kendi branch'inden PR açarak** eklesin (bkz. `GOREVLER.md` → Hafta 0).

Planın tamamı için [`PROJE_PLANI.md`](PROJE_PLANI.md), görev listesi için [`GOREVLER.md`](GOREVLER.md).

---

## 🛠️ Kurulum (herkes bir kere yapacak)

1. **Git** kur → https://git-scm.com/downloads/win
2. **VS Code** kur ve **Flutter** eklentisini yükle.
3. VS Code'da `Ctrl + Shift + P` → **Flutter: New Project** → **Download SDK**.
   Klasör olarak `C:\dev` seç. Türkçe karakterli klasörlerden, masaüstünden ve OneDrive'dan uzak dur.
4. **Android Studio** kur. İlk açılışta "Standard" kurulumu seç.
   Sonra **SDK Manager → SDK Tools** sekmesinde **Android SDK Command-line Tools** kutusunu işaretle.
5. Terminale `flutter doctor --android-licenses` yaz, her soruya `y` cevabını ver.
6. `flutter doctor` çalıştır. **Flutter** ve **Android toolchain** satırlarında ✓ olmalı.
7. **GitKraken** kur, **File → Preferences → Integrations** kısmından GitHub hesabını bağla.
8. Repoyu `C:\dev\projeler` içine klonla, VS Code'da aç ve şunları çalıştır:
   ```bash
   flutter pub get
   flutter run
   ```

⚠️ **Flutter sürümü:** Burak'ta `3.50.1` kurulu. Herkes 3.50 veya üstünü kullansın. Hafta 0 toplantısında herkes `flutter --version` çıktısını kontrol etsin.

---

## 📁 Klasör Yapısı

```
lib/
├── main.dart
├── core/
│   ├── tema.dart            # Renkler, yazı tipleri
│   ├── sabitler.dart        # Sabit değerler
│   └── hesaplamalar.dart    # Para, sigara, süre hesapları
├── models/                  # Kullanici, Kriz, Kayma, Rozet sınıfları
├── services/                # Firebase ile konuşan kod
│   ├── auth_service.dart
│   ├── kullanici_service.dart
│   ├── kriz_service.dart
│   └── bildirim_service.dart
├── shared/widgets/          # Ortak buton, kart vs.
└── features/
    ├── auth/                # Giriş / kayıt          → Çift 1
    ├── onboarding/          # İlk kurulum soruları   → Çift 1
    ├── profil/              # Profil & ayarlar       → Çift 1
    ├── ana_sayfa/           # Sayaç & istatistikler  → Çift 2
    ├── saglik/              # İyileşme aşamaları     → Çift 2
    ├── kriz/                # Kriz anı & nefes       → Çift 3
    └── rozetler/            # Başarılar              → Çift 3
```

**Kural:** Her çift kendi `features/` klasöründe çalışır. Ortak dosyalara (`core/`, `models/`, `pubspec.yaml`) dokunmadan önce gruba haber verin.

---

## 📦 Kullanılan Paketler

| Paket | Ne işe yarıyor |
|-------|----------------|
| `firebase_core`, `firebase_auth`, `cloud_firestore` | Giriş/kayıt ve veritabanı |
| `provider` | Ekranlar arasında veri paylaşımı |
| `intl` | Tarih ve para birimi biçimlendirme (₺) |
| `flutter_local_notifications` | Motivasyon bildirimleri |
| `url_launcher` | "ALO 171'i ara" butonu |

Paket eklerken `flutter pub add paket_adi` kullanın, sürüm numarasını elle yazmayın.

---

## 🔁 Çalışma Akışı

```
1. GitKraken: main'e geç → Pull
2. GitKraken: Branch aç       → feature/kriz-ekrani
3. VS Code:   Kodla, F5 ile dene
4. GitKraken: Stage → not yaz → Commit (arada sık sık)
5. GitKraken: Push
6. GitHub:    Compare & pull request → PR aç (şablonu doldur, "Closes #12" yaz)
7. GitHub:    Başka çiftten biri onaylar → Merge → branch'i sil
```

Detaylı kurallar: [`CONTRIBUTING.md`](CONTRIBUTING.md)

---

## ⚠️ Yasal Not

Bu uygulama bir öğrenci projesidir ve tıbbi tavsiye vermez. Sağlık bilgileri Dünya Sağlık Örgütü kaynaklarından alınmıştır (bkz. `ICERIK.md`). Profesyonel destek için: **ALO 171 Sigara Bırakma Danışma Hattı**.
