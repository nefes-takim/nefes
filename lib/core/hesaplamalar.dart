import 'package:nefes/core/sabitler.dart';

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
  static int icilmeyenSigaraHesapla(double gun, int gunlukSigara) {
    return (gun * gunlukSigara).floor();
  }

  // Sigara başına fiyat hesapla
  static double sigaraBasinaFiyatHesapla(double paketFiyati, int paketAdedi) {
    if (paketAdedi <= 0) {
      return 0.0;
    }
    return paketFiyati / paketAdedi;
  }

  // Biriken para hesapla
  static double birikenParaHesapla(
    int icilmeyenSigara,
    double sigaraBasinaFiyat,
  ) {
    return icilmeyenSigara * sigaraBasinaFiyat;
  }

  // Harcanmayan zaman hesapla (Her sigara için ortalama süre varsayımı)
  static Duration harcanmayanZamanHesapla(int icilmeyenSigara) {
    return Duration(minutes: icilmeyenSigara * sigaraBasinaDakika);
  }
}
