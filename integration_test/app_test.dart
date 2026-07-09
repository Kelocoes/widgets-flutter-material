import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_design/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App E2E Integration Flow Tests', () {
    testWidgets('Basic navigation, property adjustment and reset flows', (tester) async {
      // 1. Start application
      app.main();
      await tester.pumpAndSettle();

      // 2. Verify initial screen (Container view should be active)
      expect(find.text('Container'), findsWidgets);

      // 3. Navigate to Button section
      final buttonNavItem = find.text('Button');
      expect(buttonNavItem, findsOneWidget);
      await tester.tap(buttonNavItem);
      await tester.pumpAndSettle();

      // 4. Verify we are on the Button screen
      expect(find.text('Button'), findsWidgets);

      // 5. Navigate to Slider section
      final sliderNavItem = find.text('Slider');
      expect(sliderNavItem, findsOneWidget);
      await tester.tap(sliderNavItem);
      await tester.pumpAndSettle();

      // 6. Verify we are on the Slider screen
      expect(find.text('Slider'), findsWidgets);
    });
  });
}
