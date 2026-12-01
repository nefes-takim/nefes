class Hesaplamalar {
  /// Bırakma tarihinden bu yana geçen süre
  static Duration gecenSureyiHesapla(DateTime birakmaTarihi, DateTime simdikiZaman) {
    return simdikiZaman.difference(birakmaTarihi);
  }

  /// Geçen süreyi küsuratlı gün cinsinden verir (örn: 3.5 gün)
  static double gecenGunuHesapla(Duration gecenSure) {
    return gecenSure.inHours / 24.0;
  }

  /// İçilmeyen toplam sigara sayısı (aşağı yuvarlanır)
  static int icilmeyenSigaraHesapla(double gecenGun, int gunlukSigara) {
    return (gecenGun * gunlukSigara).floor();
  }

  /// Tek bir sigaranın maliyeti
  static double sigaraBasinaFiyatHesapla(double paketFiyati, int paketAdedi) {
    if (paketAdedi <= 0) return 0.0;
    return paketFiyati / paketAdedi;
  }

  /// Toplam biriken para
  static double birikenParaHesapla(int icilmeyenSigara, double sigaraBasinaFiyat) {
    return icilmeyenSigara * sigaraBasinaFiyat;
  }

  /// Sigara içmeyerek kazanılan/harcanmayan zaman (1 sigara ≈ 5 dakika)
  static Duration harcanmayanZamanHesapla(int icilmeyenSigara) {
    return Duration(minutes: icilmeyenSigara * 5);
  }
}