# 📋 Proje Planı

## 1. Uygulama ne yapacak?

Sigarayı bırakan kişinin elinde **her gün açıp baktığı bir motivasyon aracı** olacak. İlk sürümde (MVP) **sadece aşağıdaki özellikler** var. Her şeyi bir anda yapmaya çalışmayın, önce bunlar çalışsın.

### ✅ İlk sürümde OLACAKLAR

| # | Özellik | Açıklama |
|---|---------|----------|
| 1 | **Giriş / Kayıt** | E-posta ve şifreyle hesap açma, giriş yapma, çıkış yapma, şifre sıfırlama |
| 2 | **İlk kurulum (onboarding)** | 3 soru: ne zaman bıraktın, günde kaç sigara içiyordun, paket fiyatı ve paketteki adet |
| 3 | **Ana sayfa sayacı** | Bıraktığından beri geçen süre (gün, saat, dakika, saniye) canlı olarak akar |
| 4 | **İstatistik kartları** | İçilmeyen sigara sayısı, biriken para (₺), sigaraya harcanmayan zaman |
| 5 | **Sağlık ilerlemesi** | Dünya Sağlık Örgütü'nün iyileşme aşamaları ve her biri için ilerleme çubuğu |
| 6 | **Kriz anı butonu** | Canı çektiğinde: nefes egzersizi animasyonu, ipuçları, 15 dakikalık geri sayım, "ALO 171'i ara" butonu |
| 7 | **Kriz kaydı ve geçmişi** | Krizin ne kadar şiddetli olduğu, neyin tetiklediği, atlatılıp atlatılmadığı kaydedilir ve listelenir |
| 8 | **Rozetler** | 1 gün, 1 hafta, 1 ay... ve 500 ₺ biriktirdin gibi başarılar |
| 9 | **Günlük bildirim** | Her gün seçilen saatte motivasyon mesajı |
| 10 | **Kayma kaydı** | "Sigara içtim" butonu. Kullanıcıyı suçlamadan kaydeder, istenirse sayaç sıfırlanır |
| 11 | **Profil & ayarlar** | Bilgileri düzenleme, bildirim saatini değiştirme, çıkış |
| 12 | **Tasarruf hedefi** | "Biriken parayla şunu alacağım" hedefi ve hedefe yüzde kaç yaklaşıldığı |

### ❌ İlk sürümde OLMAYACAKLAR (vakit kalırsa 2. sürüm)

- Arkadaş ekleme, topluluk, sohbet
- Google / Apple ile giriş
- Detaylı grafikler ve raporlar
- Karanlık tema, çoklu dil
- Uygulama mağazasına yükleme

> Proje sırasında "şunu da ekleyelim" fikirleri gelecek. Hepsini GitHub'da `2. sürüm` etiketiyle Issue olarak yazın ve ilk sürüm bitene kadar dokunmayın. Takım projelerini en çok bu "bir şey daha ekleyelim" alışkanlığı batırıyor.

---

## 2. Ekranlar (toplam 11)

```
Giriş ─┬─> Kayıt
       └─> Şifremi unuttum
          │
          ▼ (ilk girişte)
   Onboarding (3 adım)
          │
          ▼
┌────────────── Alt menü ──────────────┐
│ Ana Sayfa │ Sağlık │ Rozetler │ Profil │
└──────────────────────────────────────┘
   │
   ├─> 🆘 Kriz Anı (büyük buton) ─> Kriz kaydı
   ├─> Kriz geçmişi
   └─> "Sigara içtim" (kayma kaydı)
```

---

## 3. Proje ne kadar büyük?

Görevleri büyüklüğüne göre puanladım:

| Boyut | Puan | Yaklaşık süre (yeni başlayan için) |
|-------|------|-----------------------------------|
| S (küçük) | 1 | 2-3 saat |
| M (orta) | 2 | 5-6 saat |
| L (büyük) | 3 | 9-10 saat |

| | Puan | Tahmini süre |
|---|---|---|
| Çift 1: Hesap & Altyapı | 19 | ~65 saat |
| Çift 2: Ana Sayfa & İstatistik | 18 | ~60 saat |
| Çift 3: Motivasyon & Kriz | 18 | ~60 saat |
| Ortak: test, hata düzeltme, sunum | — | ~50 saat |
| **Toplam** | **55** | **~235 saat** |

**Kişi başı:** ~40 saat. Projeyi **10 haftaya** yayarsanız haftada **4-5 saat** ediyor. Okulla birlikte götürülebilir bir yük.

> Tahminler, ilk defa Flutter yazan biri için öğrenme süresi de eklenerek yapıldı. İlk haftalar yavaş gidecek, sonra hızlanacaksınız.
> Sınav haftalarında iş yapılmayacağını varsayın ve takvimi ona göre kaydırın. Bir teslim tarihiniz varsa takvimi ona göre sıkıştırırız.

---

## 4. Takvim

| Hafta | Aşama | Hafta sonunda elinizde ne olacak? |
|-------|-------|-----------------------------------|
| **0** | Hazırlık | Herkesin bilgisayarı hazır, herkes en az 1 PR açmış ve merge etmiş |
| **1-2** | İskelet | Firebase bağlı, tema hazır, alt menüyle boş ekranlar arasında geçiş çalışıyor, giriş/kayıt çalışıyor |
| **3-4** | Çekirdek | Onboarding verileri kaydediyor, ana sayfada sayaç akıyor, nefes egzersizi çalışıyor |
| **5-6** | Özellikler | İstatistikler, sağlık ekranı, kriz kaydı, rozet hesapları |
| **7-8** | Tamamlama | Bildirimler, rozet ekranı, profil, kayma kaydı, tasarruf hedefi |
| **9** | Test haftası | Herkes **başka çiftin** özelliklerini telefonda test eder, bulduğu hataları Issue olarak açar |
| **10** | Cila & sunum | Hatalar düzeltilmiş, ikon ve açılış ekranı hazır, sunum videosu çekilmiş |

**Kilometre taşları** (bunlar olmadan sonraki aşamaya geçmeyin):
- 🏁 **Hafta 2 sonu:** Giriş yapıp boş ana sayfayı görebiliyorum.
- 🏁 **Hafta 4 sonu:** Bilgilerimi girdim, sayacım akıyor.
- 🏁 **Hafta 8 sonu:** Bütün özellikler var, hatalı da olsa çalışıyor.

---

## 5. Takım Düzeni

### Neden çift çift?
Her çift **bir özelliği baştan sona** (ekranı + mantığı + veritabanı kısmı) kendisi yapar. Böylece:
- Herkes Flutter'ın her parçasını öğrenir, kimse sadece "buton çizen" olarak kalmaz.
- Her çift farklı klasörde çalıştığı için merge conflict azalır.
- Biri hastalanınca ya da sınavı olunca çift arkadaşı işi devam ettirir.

### Çiftler

**Çift 1: Hesap & Altyapı** (Burak + 1 kişi)
Firebase kurulumu, giriş/kayıt, onboarding, kullanıcı verisi, profil, kayma kaydı, güvenlik kuralları.
*Diğer iki çift bu çiftin servislerini kullanacak, o yüzden ilk 2 hafta en kritik iş burada.*

**Çift 2: Ana Sayfa & İstatistik** (2 kişi)
Tema ve ortak widget'lar, hesaplamalar, sayaç, istatistik kartları, sağlık ekranı, tasarruf hedefi, ikon.

**Çift 3: Motivasyon & Kriz** (2 kişi)
Nefes egzersizi, kriz ekranı, kriz kaydı ve geçmişi, rozetler, bildirimler, yasal uyarı.

### Ek sorumluluklar (kişi başı bir tane)

| Sorumluluk | Ne yapar? |
|------------|-----------|
| **Proje lideri (Burak)** | Haftalık toplantıyı yönetir, Issue'ları dağıtır, repo ayarlarına bakar, takılan birini fark eder |
| **Firebase sorumlusu** | Firebase konsolunda yetkileri yönetir, güvenlik kurallarını tutar |
| **Tasarım sorumlusu** | Figma'da stil rehberi (renk, yazı, boşluk) hazırlar, ekranların birbirine benzemesini sağlar |
| **Test sorumlusu** | Test listesini tutar, 9. hafta test sürecini yönetir |
| **İçerik sorumlusu** | Uygulamadaki metinleri (ipuçları, bildirim mesajları) yazar, sağlık bilgilerini kaynaktan kontrol eder |
| **Doküman & sunum** | README'yi güncel tutar, final sunumunu ve demo videosunu hazırlar |

### Review kuralı
PR'ı **başka çiftten** biri onaylar. Önerilen döngü: Çift 1'in PR'ına Çift 2, Çift 2'ninkine Çift 3, Çift 3'ünkine Çift 1 bakar.

---

## 6. Haftalık Toplantı (15 dakika, sabit bir gün ve saatte)

Herkes sırayla 3 soruyu cevaplar:
1. Geçen hafta ne yaptım?
2. Bu hafta ne yapacağım?
3. Takıldığım bir şey var mı?

Sonra Burak board'a bakar: "Yapılıyor" sütununda 1 haftadan uzun bekleyen kart var mı? Varsa birlikte çözülür.
