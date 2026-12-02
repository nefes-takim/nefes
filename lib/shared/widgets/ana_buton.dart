import 'package:material_ui/material_ui.dart';

import '../../core/tema.dart';

/// Uygulamanın ana butonu (Figma: yeşil "Devam et" butonu).
///
/// Kullanım:
/// AnaButon(yazi: 'Devam et', onPressed: () {})
///
/// [onPressed] null verilirse buton pasif görünür.
class AnaButon extends StatelessWidget {
  const AnaButon({super.key, required this.yazi, required this.onPressed});

  final String yazi;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: Renkler.birincil,
          foregroundColor: Renkler.beyaz,
          padding: const EdgeInsets.symmetric(vertical: Bosluk.m),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Koseler.orta),
          ),
        ),
        child: Text(yazi),
      ),
    );
  }
}
