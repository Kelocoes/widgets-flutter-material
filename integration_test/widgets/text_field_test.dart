import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_design/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('TextField Integration Test', () {
    testWidgets('Verify redirection, canvas rendering, and generated code', (WidgetTester tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Find and click on the TextField sidebar tile
      final sidebarTile = find.widgetWithText(ListTile, 'TextField');
      expect(sidebarTile, findsOneWidget);
      await tester.tap(sidebarTile);
      await tester.pumpAndSettle();

      // Verify redirection via canvas rendering (look for TextField inside preview)
      final textFieldPreview = find.byKey(const Key('text_field_preview_widget'));
      expect(textFieldPreview, findsOneWidget);

      // Verify generated code contains TextField class name
      final codeViewer = find.textContaining('TextField(');
      expect(codeViewer, findsOneWidget);
    });
  });
}