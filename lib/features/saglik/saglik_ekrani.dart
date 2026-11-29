import 'package:material_ui/material_ui.dart';

import '../../core/tema.dart';

/// Sağlık ekranı: iyileşme aşamaları ve ilerleme çubukları (B6).
/// Şimdilik boş. Çift 2 dolduracak.
class SaglikEkrani extends StatelessWidget {
  const SaglikEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sağlık')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(Bosluk.m),
          child: Text(
            'İyileşme aşamaları burada olacak (B6)',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
      ),
    );
  }
}
