import 'package:firebase_auth/firebase_auth.dart';

/// Giriş, kayıt, çıkış ve şifre sıfırlama.
/// Görev: A4 (Çift 1)
///
/// Ekranlardan kullanım:
/// ```dart
/// final auth = context.read<AuthService>();
/// try {
///   await auth.girisYap(email: email, sifre: sifre);
/// } on AuthHatasi catch (e) {
///   // e.mesaj kullanıcıya gösterilecek Türkçe metin
/// }
/// ```
class AuthService {
  AuthService({FirebaseAuth? auth}) : _verilenAuth = auth;

  final FirebaseAuth? _verilenAuth;

  // FirebaseAuth'a ilk kullanıldığı anda ulaşılır. Böylece AuthService
  // oluşturulduğu an Firebase'e dokunmaz ve Firebase'siz çalışan widget
  // testleri bozulmaz.
  FirebaseAuth get _auth => _verilenAuth ?? FirebaseAuth.instance;

  /// Giriş yapmış kullanıcı, yoksa null.
  User? get mevcutKullanici => _auth.currentUser;

  /// Giriş ve çıkışlarda yeni değer verir (A5'te hangi ekranın açılacağına
  /// karar vermek için: null → giriş ekranı, dolu → ana iskelet).
  Stream<User?> get kullaniciDegisimi => _auth.authStateChanges();

  Future<User> kayitOl({required String email, required String sifre}) async {
    try {
      final sonuc = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: sifre,
      );
      return sonuc.user!;
    } on FirebaseAuthException catch (e) {
      throw AuthHatasi(e.code);
    }
  }

  Future<User> girisYap({required String email, required String sifre}) async {
    try {
      final sonuc = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: sifre,
      );
      return sonuc.user!;
    } on FirebaseAuthException catch (e) {
      throw AuthHatasi(e.code);
    }
  }

  Future<void> cikisYap() => _auth.signOut();

  /// Şifre sıfırlama e-postası gönderir. E-posta Türkçe gider.
  Future<void> sifreSifirla({required String email}) async {
    try {
      await _auth.setLanguageCode('tr');
      await _auth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (e) {
      throw AuthHatasi(e.code);
    }
  }
}

/// Ekranda gösterilebilecek Türkçe hata. [kod] Firebase'in hata kodudur.
class AuthHatasi implements Exception {
  AuthHatasi(this.kod) : mesaj = mesajOlustur(kod);

  final String kod;
  final String mesaj;

  /// Firebase hata kodunu kullanıcının anlayacağı Türkçe metne çevirir.
  static String mesajOlustur(String kod) {
    switch (kod) {
      case 'invalid-email':
        return 'E-posta adresi geçerli değil.';
      // Firebase artık güvenlik için "kullanıcı yok" ile "şifre yanlış"ı
      // çoğunlukla ayırmıyor ve ikisi için de invalid-credential dönüyor.
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'E-posta ya da şifre yanlış.';
      case 'user-disabled':
        return 'Bu hesap devre dışı bırakılmış.';
      case 'email-already-in-use':
        return 'Bu e-posta ile zaten bir hesap var. Giriş yapmayı dene.';
      case 'weak-password':
        return 'Şifre çok zayıf. En az 6 karakter kullan.';
      case 'missing-email':
      case 'missing-password':
      case 'channel-error':
        return 'E-posta ve şifre boş bırakılamaz.';
      case 'too-many-requests':
        return 'Çok fazla deneme yapıldı. Biraz bekleyip tekrar dene.';
      case 'network-request-failed':
        return 'İnternet bağlantısı yok gibi görünüyor.';
      case 'operation-not-allowed':
        return 'E-posta ile giriş şu an kapalı.';
      default:
        return 'Bir hata oluştu, tekrar dene. ($kod)';
    }
  }

  @override
  String toString() => mesaj;
}
