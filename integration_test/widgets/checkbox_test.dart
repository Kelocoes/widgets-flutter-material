import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_design/main.dart' as app;
import 'package:flutter_design/features/checkbox_docs/checkbox_preview.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Checkbox Integration Test', () {
    testWidgets('verify redirection, canvas rendering, and generated code',
        (WidgetTester tester) async {
      // 1. Start application
      app.main();
      await tester.pumpAndSettle();

      // 2. Click sidebar tile for Checkbox
      // Search for the Checkbox list tile or button in catalog sidebar
      final checkboxTile = find.text('Checkbox');
      expect(checkboxTile, findsAtLeastNWidgets(1));
      await tester.tap(checkboxTile.first);
      await tester.pumpAndSettle();

      // 3. Verify Canvas rendering: CheckboxPreview is displayed
      expect(find.byType(CheckboxPreview), findsOneWidget);

      // Verify the actual Checkbox is rendered on screen
      expect(find.byType(Checkbox), findsOneWidget);

      // 4. Verify Generated Code is displayed with Checkbox constructor name
      expect(find.textContaining('Checkbox('), findsAtLeastNWidgets(1));
    });
  });
}
