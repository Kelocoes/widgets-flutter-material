import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_design/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Row Widget Integration Tests', () {
    testWidgets('Verify navigation, code display, and rendering', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Navigation
      final navItem = find.text('Row');
      expect(navItem, findsOneWidget);
      await tester.tap(navItem);
      await tester.pumpAndSettle();

      // Redirection verification
      expect(find.text('Row'), findsWidgets);

      // Rendering on canvas verification
      expect(find.byType(Row), findsWidgets);

      // Generated Code verification
      expect(find.textContaining('Row('), findsOneWidget);
    });
  });
}
