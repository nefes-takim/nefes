import 'package:material_ui/material_ui.dart';

import '../../core/tema.dart';

/// Rozetler ekranı: kazanılan ve kilitli rozetler (C7).
/// Şimdilik boş. Çift 3 dolduracak.
class RozetlerEkrani extends StatelessWidget {
  const RozetlerEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rozetler')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(Bosluk.m),
          child: Text(
            'Rozetler burada olacak (C7)',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ),
    );
  }
}
