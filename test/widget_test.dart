import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_design/features/catalog/widget_catalog.dart';

void main() {
  group('Smoke and Integration', () {
    testWidgets('Verify widgetCatalog is loaded', (WidgetTester tester) async {
      expect(widgetCatalog, isNotEmpty);
      expect(widgetCatalog.any((e) => e.routeName == 'container'), isTrue);
    });
  });
}
