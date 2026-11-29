import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:nefes/app.dart';

void main() {
  testWidgets('Alt menüde 4 sekme var', (tester) async {
    await tester.pumpWidget(const NefesApp());

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(4));
  });

  testWidgets('Sekmeye basınca o sekme seçiliyor', (tester) async {
    await tester.pumpWidget(const NefesApp());

    int seciliSekme() =>
        tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;

    expect(seciliSekme(), 0);

    // Sadece alt menüdeki "Sağlık" yazısına bas (ekran başlığına değil)
    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Sağlık'),
      ),
    );
    await tester.pumpAndSettle();
    expect(seciliSekme(), 1);

    await tester.tap(
      find.descendant(
        of: find.byType(NavigationBar),
        matching: find.text('Profil'),
      ),
    );
    await tester.pumpAndSettle();
    expect(seciliSekme(), 3);
  });
}
