import 'package:flutter_test/flutter_test.dart';
import 'package:nefes/core/hesaplamalar.dart';

void main() {
  group('gecenSureyiHesapla', () {
    test('3 gün önce bırakan için 3 gün döner', () {
      final birakma = DateTime.utc(2026, 12, 1, 12, 0);
      final simdi = DateTime.utc(2026, 12, 4, 12, 0);

      final sonuc = Hesaplamalar.gecenSureyiHesapla(birakma, simdi);

      expect(sonuc, const Duration(days: 3));
    });

    test('bırakma tarihi gelecekteyse sıfır döner', () {
      final birakma = DateTime.utc(2026, 12, 5);
      final simdi = DateTime.utc(2026, 12, 1);

      final sonuc = Hesaplamalar.gecenSureyiHesapla(birakma, simdi);

      expect(sonuc, Duration.zero);
    });
  });

  group('gecenGunuHesapla', () {
    test('2 saat 59 dakika küsuratıyla hesaplanır', () {
      const sure = Duration(hours: 2, minutes: 59);

      final sonuc = Hesaplamalar.gecenGunuHesapla(sure);

      expect(sonuc, closeTo(0.1243, 0.001));
    });

    test('36 saat 1.5 gündür', () {
      const sure = Duration(hours: 36);

      final sonuc = Hesaplamalar.gecenGunuHesapla(sure);

      expect(sonuc, closeTo(1.5, 0.001));
    });
  });

  group('icilmeyenSigaraHesapla', () {
    test('tam sayı çıkan durum', () {
      final sonuc = Hesaplamalar.icilmeyenSigaraHesapla(2.5, 10);
      expect(sonuc, 25);
    });

    test('kesirli sonuç durumu', () {
      final sonuc = Hesaplamalar.icilmeyenSigaraHesapla(1.24, 10);
      expect(sonuc, 12.4);
    });
  });

  group('sigaraBasinaFiyatHesapla', () {
    test('normal paket', () {
      final sonuc = Hesaplamalar.sigaraBasinaFiyatHesapla(100.0, 20);
      expect(sonuc, closeTo(5.0, 0.01));
    });

    test('paket adedi 0 ise 0 döner', () {
      final sonuc = Hesaplamalar.sigaraBasinaFiyatHesapla(100.0, 0);
      expect(sonuc, 0.0);
    });
  });

  group('birikenParaHesapla', () {
    test('normal hesap', () {
      final sonuc = Hesaplamalar.birikenParaHesapla(25, 5.0);
      expect(sonuc, closeTo(125.0, 0.01));
    });
  });

  group('harcanmayanZamanHesapla', () {
    test('12 sigara 60 dakikadır', () {
      final sonuc = Hesaplamalar.harcanmayanZamanHesapla(12);
      expect(sonuc, const Duration(minutes: 60));
    });
  });
}