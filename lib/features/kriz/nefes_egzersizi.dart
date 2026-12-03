import 'package:material_ui/material_ui.dart';

import '../../core/tema.dart';

/// Nefes egzersizi (Figma: "02 · 4-7-8 nefes" ekranındaki halka).
///
/// Döngü: 4 sn nefes al, 4 sn tut, 4 sn ver, 4 sn bekle. Döngü kesintisiz
/// tekrar eder. Halka o aşamanın ilerlemesini gösterir, ortada kalan saniye
/// ve talimat yazar. Ekrandan çıkınca animasyon durdurulur.
///
/// Kullanım:
/// NefesEgzersizi()
class NefesEgzersizi extends StatefulWidget {
  const NefesEgzersizi({super.key});

  @override
  State<NefesEgzersizi> createState() => _NefesEgzersiziState();
}

/// Egzersizin bir aşaması: ekranda yazan talimat ve kaç saniye sürdüğü.
class _Asama {
  const _Asama(this.yazi, this.saniye);

  final String yazi;
  final int saniye;
}

class _NefesEgzersiziState extends State<NefesEgzersizi>
    with SingleTickerProviderStateMixin {
  // Süreleri değiştirmek için sadece bu listeyi düzenle.
  static const _asamalar = [
    _Asama('Nefes Al', 4),
    _Asama('Tut', 4),
    _Asama('Ver', 4),
    _Asama('Bekle', 4),
  ];

  static const _halkaCapi = Bosluk.xxl * 4;

  late final AnimationController _controller;
  late final int _toplamSaniye;

  @override
  void initState() {
    super.initState();
    _toplamSaniye = _asamalar.fold<int>(0, (toplam, a) => toplam + a.saniye);
    // repeat() döngüyü sonsuza kadar tekrarlar.
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: _toplamSaniye),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final yazilar = Theme.of(context).textTheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        // Döngünün başından beri geçen süre (saniye).
        var gecen = (_controller.value * _toplamSaniye) % _toplamSaniye;

        // Hangi aşamadayız? Önceki aşamaların sürelerini çıkara çıkara bul.
        var asama = _asamalar.first;
        for (final a in _asamalar) {
          asama = a;
          if (gecen < a.saniye) break;
          gecen -= a.saniye;
        }

        final ilerleme = gecen / asama.saniye;
        final kalan = (asama.saniye - gecen).ceil();

        return SizedBox(
          width: _halkaCapi,
          height: _halkaCapi,
          child: Stack(
            children: [
              Positioned.fill(
                child: CircularProgressIndicator(
                  value: ilerleme,
                  strokeWidth: Bosluk.s,
                  backgroundColor: Renkler.cizgi,
                  color: Renkler.birincil,
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('$kalan', style: yazilar.displayLarge),
                    Text(
                      asama.yazi,
                      style: yazilar.bodyMedium?.copyWith(
                        color: Renkler.metinIkincil,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
