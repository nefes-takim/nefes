import 'package:material_ui/material_ui.dart';

import '../../core/tema.dart';

/// Profil ve ayarlar (A8), yasal uyarı (C9).
/// Şimdilik boş. Çift 1 dolduracak.
class ProfilEkrani extends StatelessWidget {
  const ProfilEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(Bosluk.m),
          child: Text(
            'Profil ve ayarlar burada olacak (A8)',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ),
    );
  }
}
