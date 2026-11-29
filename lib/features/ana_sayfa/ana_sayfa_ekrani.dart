import 'package:material_ui/material_ui.dart';

import '../../core/tema.dart';

/// Ana sayfa: canlı sayaç (B4), istatistik kartları ve Kriz butonu (B5).
/// Şimdilik boş. Çift 2 dolduracak.
class AnaSayfaEkrani extends StatelessWidget {
  const AnaSayfaEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ana Sayfa')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(Bosluk.m),
          child: Text(
            'Sayaç ve istatistikler burada olacak (B4, B5)',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ),
    );
  }
}
