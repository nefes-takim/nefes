import 'package:flutter_test/flutter_test.dart';

import 'package:nefes/services/auth_service.dart';

void main() {
  group('AuthHatasi mesajları', () {
    test('yanlış şifre ve olmayan kullanıcı aynı mesajı verir', () {
      const beklenen = 'E-posta ya da şifre yanlış.';
      expect(AuthHatasi('invalid-credential').mesaj, beklenen);
      expect(AuthHatasi('wrong-password').mesaj, beklenen);
      expect(AuthHatasi('user-not-found').mesaj, beklenen);
    });

    test('kayıtlı e-posta', () {
      expect(
        AuthHatasi('email-already-in-use').mesaj,
        'Bu e-posta ile zaten bir hesap var. Giriş yapmayı dene.',
      );
    });

    test('zayıf şifre', () {
      expect(AuthHatasi('weak-password').mesaj, contains('En az 6 karakter'));
    });

    test('bilinmeyen kod çökmez, kodu mesajda gösterir', () {
      final hata = AuthHatasi('yeni-bir-kod');
      expect(hata.mesaj, contains('yeni-bir-kod'));
      expect(hata.kod, 'yeni-bir-kod');
    });

    test('toString mesajı döndürür', () {
      expect(AuthHatasi('invalid-email').toString(), hata('invalid-email'));
    });
  });
}

String hata(String kod) => AuthHatasi.mesajOlustur(kod);
