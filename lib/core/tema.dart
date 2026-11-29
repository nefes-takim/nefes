// lib/core/tema.dart
//
// Nefes uygulamasının stil rehberi (Figma'daki "Nefes – Stil Rehberi" ile birebir aynı).
// KURAL: Ekranlarda asla doğrudan renk/sayı yazma (Color(0xFF...), 16, 12 vs.).
// Her zaman buradan al:  Renkler.birincil, Bosluk.m, Koseler.orta, Theme.of(context).textTheme...
// Figma'da bir değer değişirse önce burada değiştir, sonra PR aç.

import 'package:material_ui/material_ui.dart';

/// Renk paleti. İsimler Figma'daki renk değişkenleriyle aynı.
abstract final class Renkler {
  // Ana renk: "temiz nefes" yeşili
  static const birincil = Color(
    0xFF1E7F73,
  ); // butonlar, ilerleme çubukları, vurgular
  static const birincilKoyu = Color(
    0xFF1A7268,
  ); // basılı buton, açık zemin üstündeki yazı
  static const birincilAcik = Color(
    0xFFDDF1ED,
  ); // kart arka planı, seçili öğe zemini

  // Para / tasarruf vurgusu
  static const para = Color(
    0xFFF4C95D,
  ); // "biriken para" kartı, tasarruf hedefi
  static const paraUstuMetin = Color(
    0xFF3D2E00,
  ); // para renginin üstündeki yazı

  // Durum renkleri
  static const kriz = Color(
    0xFFD62839,
  ); // SADECE 🆘 Kriz butonu ve hata mesajları
  static const basari = Color(0xFF2E9E6A); // tamamlanan sağlık aşamaları ✓

  // Zemin ve yüzeyler
  static const arkaPlan = Color(0xFFF6F9F8); // ekran arka planı
  static const yuzey = Color(0xFFFFFFFF); // kartlar, metin kutuları
  static const cizgi = Color(0xFFE1E8E6); // kart kenarlığı, ayırıcı çizgi

  // Metin
  static const metin = Color(0xFF1D2B2A); // ana metin
  static const metinIkincil = Color(0xFF5B6B69); // açıklama, alt başlık
  static const beyaz = Color(0xFFFFFFFF); // koyu zemin üstündeki metin
}

/// Boşluk ölçüleri (4'ün katları). Padding, SizedBox, Gap için.
abstract final class Bosluk {
  static const double xs = 4;
  static const double s = 8;
  static const double m = 16; // ekran kenar boşluğu, kart içi boşluk
  static const double l = 24; // bölümler arası
  static const double xl = 32;
  static const double xxl = 48;
}

/// Köşe yuvarlaklıkları.
abstract final class Koseler {
  static const double kucuk = 8; // metin kutusu, küçük etiket
  static const double orta = 12; // butonlar
  static const double buyuk = 20; // kartlar
  static const double tam = 999; // hap şeklinde (rozet, ilerleme çubuğu)
}

abstract final class Tema {
  static const _yaziTipi = 'Nunito';

  /// Yazı stilleri. Kullanım: Theme.of(context).textTheme.titleLarge
  static const _yazilar = TextTheme(
    // Ana sayfadaki canlı sayaç (B4). Rakamlar eşit genişlikte, saniye değişince titremez.
    displayLarge: TextStyle(
      fontSize: 48,
      fontWeight: FontWeight.w800,
      height: 1.1,
      color: Renkler.metin,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    // İstatistik kartındaki büyük sayı ("127 sigara", "1.905 ₺")
    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 1.2,
      color: Renkler.metin,
      fontFeatures: [FontFeature.tabularFigures()],
    ),
    // Ekran başlığı
    titleLarge: TextStyle(
      fontSize: 22,
      fontWeight: FontWeight.w700,
      height: 1.3,
      color: Renkler.metin,
    ),
    // Kart başlığı, bölüm başlığı
    titleMedium: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      height: 1.3,
      color: Renkler.metin,
    ),
    // Normal metin
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: Renkler.metin,
    ),
    // Açıklama metni
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      height: 1.5,
      color: Renkler.metinIkincil,
    ),
    // Küçük not, tarih
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      height: 1.4,
      color: Renkler.metinIkincil,
    ),
    // Buton yazısı
    labelLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      height: 1.2,
    ),
  );

  /// Uygulamanın açık teması. main.dart'ta: MaterialApp(theme: Tema.acik, ...)
  static ThemeData get acik {
    final renkSemasi = ColorScheme.fromSeed(
      seedColor: Renkler.birincil,
      primary: Renkler.birincil,
      onPrimary: Renkler.beyaz,
      primaryContainer: Renkler.birincilAcik,
      onPrimaryContainer: Renkler.birincilKoyu,
      secondary: Renkler.para,
      onSecondary: Renkler.paraUstuMetin,
      error: Renkler.kriz,
      onError: Renkler.beyaz,
      surface: Renkler.yuzey,
      onSurface: Renkler.metin,
      outline: Renkler.cizgi,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: renkSemasi,
      scaffoldBackgroundColor: Renkler.arkaPlan,
      fontFamily: _yaziTipi,
      textTheme: _yazilar,

      appBarTheme: AppBarTheme(
        backgroundColor: Renkler.arkaPlan,
        foregroundColor: Renkler.metin,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: _yazilar.titleLarge?.copyWith(fontFamily: _yaziTipi),
      ),

      cardTheme: CardThemeData(
        color: Renkler.yuzey,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Koseler.buyuk),
          side: const BorderSide(color: Renkler.cizgi),
        ),
      ),

      // Ana buton (B2'deki AnaButon bunu kullanacak)
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: Renkler.birincil,
          foregroundColor: Renkler.beyaz,
          minimumSize: const Size.fromHeight(52),
          padding: const EdgeInsets.symmetric(horizontal: Bosluk.l),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Koseler.orta),
          ),
          textStyle: _yazilar.labelLarge?.copyWith(fontFamily: _yaziTipi),
        ),
      ),

      // İkincil buton (çerçeveli)
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Renkler.birincilKoyu,
          minimumSize: const Size.fromHeight(52),
          side: const BorderSide(color: Renkler.birincil, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Koseler.orta),
          ),
          textStyle: _yazilar.labelLarge?.copyWith(fontFamily: _yaziTipi),
        ),
      ),

      // Metin kutusu
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Renkler.yuzey,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: Bosluk.m,
          vertical: 14,
        ),
        hintStyle: _yazilar.bodyLarge?.copyWith(color: Renkler.metinIkincil),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Koseler.kucuk),
          borderSide: const BorderSide(color: Renkler.cizgi),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Koseler.kucuk),
          borderSide: const BorderSide(color: Renkler.cizgi),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Koseler.kucuk),
          borderSide: const BorderSide(color: Renkler.birincil, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(Koseler.kucuk),
          borderSide: const BorderSide(color: Renkler.kriz),
        ),
      ),

      // İlerleme çubuğu (B6 sağlık aşamaları, B7 tasarruf hedefi) ve yükleniyor göstergesi
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: Renkler.birincil,
        linearTrackColor: Renkler.birincilAcik,
      ),

      dividerTheme: const DividerThemeData(
        color: Renkler.cizgi,
        thickness: 1,
        space: 1,
      ),
    );
  }

  /// 🆘 Kriz butonu için özel stil (B5). Kullanım:
  /// FilledButton(style: Tema.krizButonu, onPressed: ..., child: Text('🆘 Kriz'))
  static final ButtonStyle krizButonu = FilledButton.styleFrom(
    backgroundColor: Renkler.kriz,
    foregroundColor: Renkler.beyaz,
    minimumSize: const Size.fromHeight(64),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(Koseler.buyuk),
    ),
    textStyle: const TextStyle(
      fontFamily: _yaziTipi,
      fontSize: 20,
      fontWeight: FontWeight.w800,
    ),
  );
}
