import 'package:material_ui/material_ui.dart';

import '../../core/tema.dart';

/// Yükleniyor göstergesi. Rengini temadan alır
/// (Tema.acik içindeki progressIndicatorTheme).
///
/// Kullanım:
/// YukleniyorGostergesi()
///
/// Mesajlı kullanım:
/// YukleniyorGostergesi(mesaj: 'Veriler yükleniyor...')
class YukleniyorGostergesi extends StatelessWidget {
  const YukleniyorGostergesi({super.key, this.mesaj});

  final String? mesaj;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const CircularProgressIndicator(),
          if (mesaj != null) ...[
            const SizedBox(height: Bosluk.m),
            Text(
              mesaj!,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: Renkler.metinIkincil),
            ),
          ],
        ],
      ),
    );
  }
}
