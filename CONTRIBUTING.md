# 🤝 Takım Kuralları

Bu kurallar hepimizin işini kolaylaştırmak için var. Az ama net kural olsun diye kısa tuttuk.

---

## 1. Altın kurallar

1. **`main`'e asla doğrudan push yok.** Her şey Pull Request ile girer (repo ayarlarında zaten kilitli).
2. **İşe başlamadan önce her zaman `git pull`.** Merge conflict'lerin büyük kısmı bunun unutulmasından çıkar.
3. **Bir Issue = bir branch = bir PR.** Üzerinde Issue olmayan iş yapılmaz. Yoksa önce Issue aç.
4. **Şifre, API key, `.env` asla repoya girmez.**
5. **Takıldıysan 30 dakikadan fazla tek başına uğraşma.** Gruba yaz, sormak ayıp değil.

---

## 2. Branch isimleri

```
feature/kisa-aciklama     → yeni özellik     (feature/giris-ekrani)
fix/kisa-aciklama         → hata düzeltme    (fix/kayit-butonu-calismiyor)
docs/kisa-aciklama        → doküman          (docs/readme-guncelleme)
```

Küçük harf, Türkçe karakter yok, kelimeler arası tire.

---

## 3. Commit mesajları

Format: `tür: ne yapıldı`

```
feat: giriş ekranına şifre göster/gizle butonu eklendi
fix: kayıt formunda boş e-posta kabul ediliyordu, düzeltildi
style: ana sayfa renkleri temaya bağlandı
refactor: kullanıcı servisi ayrı dosyaya taşındı
docs: README kurulum adımları güncellendi
```

❌ `düzeltme`, `asdf`, `son hali`, `son hali 2`, `bu sefer gerçekten son`

**Küçük ve sık commit at.** Her mantıklı adımda bir commit.

---

## 4. Pull Request kuralları

- PR açarken şablonu doldur, açıklamaya `Closes #12` yaz (12 = Issue numarası). Merge olunca Issue otomatik kapanır.
- **PR başlığını commit formatında yaz** (`feat: giriş ekranı eklendi`). Repoda sadece *Squash and merge* açık. Branch'teki bütün commit'ler main'e tek commit olarak girer ve o commit'in mesajı PR başlığı olur.
- **Küçük tut.** İdeal PR 300 satırın altındadır. Büyüyorsa böl.
- Arayüz değişikliği varsa **ekran görüntüsü ekle**.
- **Review'i farklı çiftten biri yapar.** Böylece herkes projenin her yerini az çok tanır.
- Review'de yorum gelirse aynı branch'e yeni commit atıp push et, PR kendiliğinden güncellenir.
- Onay alan PR'ı **açan kişi** merge eder, sonra branch'i siler.

### Review yaparken
- Kodu indirip çalıştırmayı dene (`git checkout <branch>` → `flutter run`).
- Kibar ol, kişiyi değil kodu eleştir: "Bu kısım şöyle daha okunur olabilir mi?"
- Review isteği gelirse **24 saat içinde** bak. PR'lar bekledikçe conflict çıkar.

---

## 5. Merge conflict çıkarsa

Panik yok, normal bir şey.

1. Kendi branch'indeyken `main`'i çek: GitKraken'de main'e sağ tık → *Merge main into feature/...*
2. GitKraken çakışan dosyaları gösterir. Her çakışma için hangi satırların kalacağını seç.
3. Emin değilsen o kodu yazan kişiye sor.
4. Kaydet → commit → push.

**Önlem:** Aynı dosyada iki kişi aynı anda çalışmasın. Görev dağıtırken bunu göz önüne alın.

---

## 6. Flutter'a özel

- Yeni paket (`pubspec.yaml`) ekleyeceksen **önce gruba haber ver**. Bu dosya en çok çakışan dosya.
- `pubspec.lock` dosyası repoya **girer**, silme.
- Push etmeden önce:
  ```bash
  flutter analyze      # uyarı/hata var mı
  dart format lib/     # kodu standart biçime sok
  ```
- Renk, yazı boyutu gibi şeyleri ekrana elle yazma, `core/` altındaki temadan al.
- **Material için `package:material_ui/material_ui.dart` kullan.** `package:flutter/material.dart` Flutter 3.50'de kullanımdan kaldırıldı (deprecated). Eski bir örnek kodu kopyaladıysan importu değiştir.
- Boş klasörler Git'e girmez. Klasörün repoda görünmesi gerekiyorsa içine boş bir `.gitkeep` dosyası koy.

---

## 7. İletişim

- **Haftada 1 kez 15 dakikalık toplantı:** Herkes 3 soruyu cevaplar: *Ne yaptım? Ne yapacağım? Takıldığım bir şey var mı?*
- Teknik tartışmalar ilgili Issue/PR'ın altında yapılsın, WhatsApp'ta kaybolmasın.
