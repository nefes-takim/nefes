class Hesaplamalar {
  // Gecen süreyi hesapla (Duration döndürür)
  static Duration gecenSureyiHesapla(DateTime birakma, DateTime simdi) {
    if (birakma.isAfter(simdi)) {
      return Duration.zero;
    }
    return simdi.difference(birakma);
  }

  // Gecen günü hesapla (Ondalıklı gün olarak double döndürür)
  static double gecenGunuHesapla(Duration sure) {
    return sure.inMinutes / (24 * 60);
  }

  // İçilmeyen sigara adedini hesapla
  static double icilmeyenSigaraHesapla(double gun, double gunlukSigara) {
    return gun * gunlukSigara;
  }

  // Sigara başına fiyat hesapla
  static double sigaraBasinaFiyatHesapla(double paketFiyati, double paketAdedi) {
    if (paketAdedi <= 0) {
      return 0.0;
    }
    return paketFiyati / paketAdedi;
  }

  // Biriken para hesapla
  static double birikenParaHesapla(double icilmeyenSigara, double sigaraBasinaFiyat) {
    return icilmeyenSigara * sigaraBasinaFiyat;
  }

  // Harcanmayan zaman hesapla (Her sigara için ortalama süre varsayımı)
  static Duration harcanmayanZamanHesapla(double icilmeyenSigara) {
    // Her sigara için 5 dakika varsayalım (örnek kalıp)
    return Duration(minutes: (icilmeyenSigara * 5).round());
  }
}