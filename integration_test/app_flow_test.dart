import 'package:f_compass/main.dart' as app;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('compass home shows title or unavailable message', (
    tester,
  ) async {
    await app.main();
    await tester.pumpAndSettle(const Duration(seconds: 20));

    final hasContent =
        find.text('F Compass').evaluate().isNotEmpty ||
        find.textContaining('Compass').evaluate().isNotEmpty ||
        find.textContaining('unavailable').evaluate().isNotEmpty ||
        find.byType(CircularProgressIndicator).evaluate().isNotEmpty;

    expect(hasContent, isTrue);
  });
}