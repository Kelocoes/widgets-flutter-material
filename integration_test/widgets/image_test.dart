import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_design/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Image Widget Integration Test', () {
    testWidgets('Verify redirect, canvas rendering, and generated code', (tester) async {
      app.main();
      await tester.pumpAndSettle();

      // Find the sidebar tile for "Image" and tap it.
      final sidebarImageTile = find.widgetWithText(ListTile, 'Image');
      expect(sidebarImageTile, findsOneWidget);
      await tester.tap(sidebarImageTile);
      await tester.pumpAndSettle();

      // Check canvas rendering: Image widget should be rendered.
      final imageWidgetFinder = find.byType(Image);
      expect(imageWidgetFinder, findsOneWidget);

      // Verify the default URL pattern or Image.network widget is active.
      final Image image = tester.widget(imageWidgetFinder);
      expect(image.image, isA<NetworkImage>());
      final networkImage = image.image as NetworkImage;
      expect(networkImage.url.contains('unsplash.com'), isTrue);

      // Verify the generated code contains "Image.network"
      final codeViewerFinder = find.byType(SelectableText);
      expect(codeViewerFinder, findsWidgets);
      bool containsCode = false;
      for (final widget in tester.widgetList<SelectableText>(codeViewerFinder)) {
        if (widget.data != null && widget.data!.contains('Image.network')) {
          containsCode = true;
          break;
        }
      }
      expect(containsCode, isTrue);
    });
  });
}
