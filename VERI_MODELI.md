# 🗄️ Veri Modeli (Firestore)

Firestore'da veriler **koleksiyon → doküman → alan** şeklinde tutulur. Klasör → dosya → dosyanın içindeki satırlar gibi düşünebilirsiniz.

## Yapı

```
users/                         ← koleksiyon
  {uid}/                       ← her kullanıcı için bir doküman (uid = Firebase'in verdiği kimlik)
    ├── alanlar (aşağıda)
    ├── krizler/               ← alt koleksiyon
    │     {otomatik-id}/
    └── kaymalar/              ← alt koleksiyon
          {otomatik-id}/
```

## `users/{uid}` (kullanıcının ana bilgileri)

| Alan | Tür | Örnek | Açıklama |
|------|-----|-------|----------|
| `ad` | string | "Burak" | Görünen ad |
| `email` | string | "burak@ornek.com" | |
| `birakmaTarihi` | timestamp | 2026-12-01 09:00 | Sayaç buradan başlar |
| `gunlukSigara` | number | 20 | Bırakmadan önce günde kaç sigara içiyordu |
| `paketFiyati` | number | 100.0 | ₺ |
| `paketAdedi` | number | 20 | Bir paketteki sigara sayısı |
| `hedefAdi` | string? | "Kulaklık" | Tasarruf hedefi (boş olabilir) |
| `hedefFiyati` | number? | 3000.0 | ₺ (boş olabilir) |
| `bildirimAktif` | bool | true | |
| `bildirimSaati` | string | "09:00" | |
| `onboardingTamam` | bool | true | false ise onboarding gösterilir |
| `olusturmaTarihi` | timestamp | | |

## `users/{uid}/krizler/{id}`

| Alan | Tür | Örnek |
|------|-----|-------|
| `tarih` | timestamp | |
| `siddet` | number | 1-5 arası |
| `tetikleyici` | string | `stres`, `kahve`, `alkol`, `yemek_sonrasi`, `sosyal`, `sikilma`, `diger` |
| `atlatildi` | bool | true |
| `not` | string? | "Sınav öncesiydi" |

## `users/{uid}/kaymalar/{id}`

| Alan | Tür | Örnek |
|------|-----|-------|
| `tarih` | timestamp | |
| `adet` | number | 2 |
| `sayacSifirlandi` | bool | false |
| `not` | string? | |

## Rozetler veritabanında tutulmuyor
Rozetler `birakmaTarihi`'nden, biriken paradan ve kriz sayısından **hesaplanıyor** (`models/rozet.dart`). Hesaplanabilen bir şeyi ayrıca kaydetmeye gerek yok, böylece veriler birbiriyle çelişmez.

---

## Hesaplama formülleri (`core/hesaplamalar.dart`)

```
gecenSure          = şimdi − birakmaTarihi
gecenGun           = gecenSure (saat cinsinden) / 24        ← küsuratlı, örn. 3.5 gün
icilmeyenSigara    = gecenGun × gunlukSigara                ← aşağı yuvarla
sigaraBasinaFiyat  = paketFiyati / paketAdedi
birikenPara        = icilmeyenSigara × sigaraBasinaFiyat
harcanmayanZaman   = icilmeyenSigara × 5 dakika             ← "bir sigara ≈ 5 dk" varsayımı, sabitler.dart'ta tutulsun
```

> "Kazanılan ömür" gibi tıbbi bir hesap **kullanmıyoruz**, çünkü kaynakları tartışmalı. "Sigaraya harcanmayan zaman" daha güvenli ve anlaşılır.

---

## Güvenlik kuralları (A9)

Firebase konsolu → Firestore → **Rules** sekmesine yapıştırın:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Herkes sadece kendi verisini okuyup yazabilir
    match /users/{uid}/{document=**} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
  }
}
```

⚠️ **Firestore'u açarken "test mode" SEÇMEYİN, "production mode" seçin ve yukarıdaki kuralları hemen (A1 sırasında) yapıştırın.**
Repomuz public. `flutterfire configure` komutunun ürettiği `firebase_options.dart` ve `google-services.json` dosyaları da repoya girecek. Bu dosyalardaki anahtarlar şifre değildir, sadece projenin hangisi olduğunu söyler. Veriyi koruyan şey bu kurallardır. Test modunda bu dosyaları gören herkes 30 gün boyunca veritabanını okuyup yazabilir.
A9 görevi bu durumda kuralları **test etmek** olur: Rules Playground'da başka bir kullanıcının verisini okumayı deneyin ve isteğin reddedildiğini görün.
Firebase **service account** JSON dosyası (`...-firebase-adminsdk-....json`) ise gerçek bir şifredir ve asla repoya girmez.
