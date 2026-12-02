import 'package:material_ui/material_ui.dart';

/// Uygulamanın metin kutusu. Renk ve köşeleri temadan alır
/// (Tema.acik içindeki inputDecorationTheme).
///
/// Kullanım:
/// MetinKutusu(etiket: 'Günlük sigara sayısı', ipucu: 'Örn: 20')
///
/// Sayı girişi için:
/// MetinKutusu(etiket: 'Paket fiyatı', klavyeTipi: TextInputType.number)
///
/// Şifre için:
/// MetinKutusu(etiket: 'Şifre', gizli: true)
class MetinKutusu extends StatelessWidget {
  const MetinKutusu({
    super.key,
    required this.etiket,
    this.ipucu,
    this.controller,
    this.onChanged,
    this.klavyeTipi,
    this.gizli = false,
  });

  final String etiket;
  final String? ipucu;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final TextInputType? klavyeTipi;
  final bool gizli;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      keyboardType: klavyeTipi,
      obscureText: gizli,
      decoration: InputDecoration(labelText: etiket, hintText: ipucu),
    );
  }
}
