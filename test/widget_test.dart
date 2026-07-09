import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_design/features/catalog/widget_catalog.dart';
import 'package:flutter_design/features/image_docs/bloc/image_bloc.dart';

void main() {
  group('Smoke and Integration', () {
    testWidgets('Verify widgetCatalog is loaded', (WidgetTester tester) async {
      expect(widgetCatalog, isNotEmpty);
      expect(widgetCatalog.any((e) => e.routeName == 'container'), isTrue);
      expect(widgetCatalog.any((e) => e.routeName == 'image'), isTrue);
    });

    test('ImageConfigBloc default state and copyWith', () {
      final bloc = ImageConfigBloc();
      expect(bloc.state.width, 250.0);
      expect(bloc.state.height, 250.0);

      final updatedState = bloc.state.copyWith(width: 300.0);
      expect(updatedState.width, 300.0);
      expect(updatedState.height, 250.0);
    });
  });
}
