import 'package:material_ui/material_ui.dart';

import 'features/ana_sayfa/ana_sayfa_ekrani.dart';
import 'features/profil/profil_ekrani.dart';
import 'features/rozetler/rozetler_ekrani.dart';
import 'features/saglik/saglik_ekrani.dart';

/// Giriş yapıldıktan sonra görünen ana iskelet: altta 4 sekmeli menü.
///
/// Her sekmenin ekranı kendi `features/` klasöründe durur. Bir çift kendi
/// ekranını değiştirirken bu dosyaya dokunmasına gerek yoktur.
class AnaIskelet extends StatefulWidget {
  const AnaIskelet({super.key});

  @override
  State<AnaIskelet> createState() => _AnaIskeletState();
}

class _AnaIskeletState extends State<AnaIskelet> {
  int _seciliSekme = 0;

  // Sıra, aşağıdaki menü öğelerinin sırasıyla aynı olmalı.
  static const _ekranlar = <Widget>[
    AnaSayfaEkrani(),
    SaglikEkrani(),
    RozetlerEkrani(),
    ProfilEkrani(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack: sekmeler arasında geçince ekranlar sıfırlanmaz.
      // Örneğin ana sayfadaki sayaç, Sağlık'a gidip dönünce baştan kurulmaz.
      body: IndexedStack(index: _seciliSekme, children: _ekranlar),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _seciliSekme,
        onDestinationSelected: (i) => setState(() => _seciliSekme = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Ana Sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Sağlık',
          ),
          NavigationDestination(
            icon: Icon(Icons.emoji_events_outlined),
            selectedIcon: Icon(Icons.emoji_events),
            label: 'Rozetler',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
