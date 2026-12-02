import 'package:material_ui/material_ui.dart';

import '../../core/tema.dart';

/// Ana sayfadaki istatistik kartı (içilmeyen sigara, biriken para, geçen süre).
///
/// Kullanım:
/// IstatistikKarti(baslik: 'İçilmeyen sigara', deger: '120', emoji: '🚭')
///
/// Renkli kart (ör. para kartı) için:
/// IstatistikKarti(
///   baslik: 'Biriken para',
///   deger: '1.234,50 ₺',
///   arkaPlan: Renkler.para,
///   yaziRengi: Renkler.paraUstuMetin,
/// )
class IstatistikKarti extends StatelessWidget {
  const IstatistikKarti({
    super.key,
    required this.baslik,
    required this.deger,
    this.emoji,
    this.arkaPlan = Renkler.yuzey,
    this.yaziRengi = Renkler.metin,
  });

  final String baslik;
  final String deger;
  final String? emoji;
  final Color arkaPlan;
  final Color yaziRengi;

  @override
  Widget build(BuildContext context) {
    final yazilar = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(Bosluk.m),
      decoration: BoxDecoration(
        color: arkaPlan,
        borderRadius: BorderRadius.circular(Koseler.orta),
        border: Border.all(color: Renkler.cizgi),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (emoji != null) ...[
            Text(emoji!, style: yazilar.headlineMedium),
            const SizedBox(height: Bosluk.s),
          ],
          Text(baslik, style: yazilar.bodySmall?.copyWith(color: yaziRengi)),
          const SizedBox(height: Bosluk.xs),
          Text(
            deger,
            style: yazilar.headlineMedium?.copyWith(color: yaziRengi),
          ),
        ],
      ),
    );
  }
}
