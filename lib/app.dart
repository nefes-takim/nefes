import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'services/auth_service.dart';
import 'services/bildirim_service.dart';
import 'services/kriz_service.dart';
import 'services/kullanici_service.dart';

/// Uygulamanın kökü.
///
/// Servisler burada bir kere oluşturulur. Herhangi bir ekrandan şöyle ulaşılır:
/// ```dart
/// final auth = context.read<AuthService>();
/// ```
///
/// Bir servis değiştiğinde ekranın da kendini yenilemesi gerekirse
/// o servis `ChangeNotifier` yapılır ve burada `ChangeNotifierProvider`'a çevrilir.
class NefesApp extends StatelessWidget {
  const NefesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthService>(create: (_) => AuthService()),
        Provider<KullaniciService>(create: (_) => KullaniciService()),
        Provider<KrizService>(create: (_) => KrizService()),
        Provider<BildirimService>(create: (_) => BildirimService()),
      ],
      child: MaterialApp(
        title: 'Nefes',
        debugShowCheckedModeBanner: false,
        // B1: tema core/tema.dart'tan gelecek.
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        ),
        // A3: alt menülü ana iskelet buraya gelecek.
        home: const Scaffold(
          body: Center(child: Text('Nefes')),
        ),
      ),
    );
  }
}
