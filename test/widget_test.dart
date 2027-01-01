import 'package:flutter_test/flutter_test.dart';

import 'package:galeri_foto/main.dart';

void main() {
  testWidgets('PesanApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const PesanApp('Konfigurasi belum lengkap'));

    // Verify that message is displayed.
    expect(find.text('Konfigurasi belum lengkap'), findsOneWidget);
  });
}
