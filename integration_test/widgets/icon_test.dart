import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_design/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Icon Widget Integration Tests', () {
    testWidgets('Verify navigation, code display, and rendering', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Navigation
      final navItem = find.text('Icon');
      expect(navItem, findsOneWidget);
      await tester.tap(navItem);
      await tester.pumpAndSettle();

      // Redirection verification
      expect(find.text('Icon'), findsWidgets);

      // Rendering on canvas verification
      expect(find.byType(Icon), findsWidgets);

      // Generated Code verification
      expect(find.textContaining('Icon('), findsOneWidget);
    });
  });
}
