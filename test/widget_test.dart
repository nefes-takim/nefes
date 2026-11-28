import 'package:flutter_test/flutter_test.dart';

import 'package:nefes/app.dart';

void main() {
  testWidgets('Uygulama hatasız açılıyor', (tester) async {
    await tester.pumpWidget(const NefesApp());
    expect(find.text('Nefes'), findsOneWidget);
  });
}
