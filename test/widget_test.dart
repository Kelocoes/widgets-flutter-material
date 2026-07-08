import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_design/app/app.dart';

void main() {
  testWidgets('App structural smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const FlutterDesignApp());

    // Verify Catalog title is displayed in the sidebar
    expect(find.text('Flutter Design'), findsOneWidget);
  });
}
