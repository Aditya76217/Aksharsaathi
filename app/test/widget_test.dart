import 'package:flutter_test/flutter_test.dart';
import 'package:akshar_saathi/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const AksharSaathiApp());

    // Verify that the splash screen shows up or pump runs cleanly
    expect(find.byType(AksharSaathiApp), findsOneWidget);
  });
}
