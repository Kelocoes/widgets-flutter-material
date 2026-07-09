import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_design/features/catalog/widget_catalog.dart';
import 'package:flutter_design/features/image_docs/bloc/image_bloc.dart';
import 'package:flutter_design/features/checkbox_docs/bloc/checkbox_bloc.dart';
import 'package:flutter_design/features/checkbox_docs/bloc/checkbox_event.dart';
import 'package:flutter_design/features/checkbox_docs/bloc/checkbox_state.dart';

void main() {
  group('Smoke and Integration', () {
    testWidgets('Verify widgetCatalog is loaded', (WidgetTester tester) async {
      expect(widgetCatalog, isNotEmpty);
      expect(widgetCatalog.any((e) => e.routeName == 'container'), isTrue);
      expect(widgetCatalog.any((e) => e.routeName == 'image'), isTrue);
      expect(widgetCatalog.any((e) => e.routeName == 'checkbox'), isTrue);
    });

    test('ImageConfigBloc default state and copyWith', () {
      final bloc = ImageConfigBloc();
      expect(bloc.state.width, 250.0);
      expect(bloc.state.height, 250.0);

      final updatedState = bloc.state.copyWith(width: 300.0);
      expect(updatedState.width, 300.0);
      expect(updatedState.height, 250.0);
    });

    test('CheckboxConfigBloc state updates', () async {
      final bloc = CheckboxConfigBloc();
      expect(bloc.state, const CheckboxConfigState());

      bloc.add(const UpdateValue(true));
      await Future.delayed(Duration.zero);
      expect(bloc.state.value, true);

      bloc.add(const UpdateValue(null));
      await Future.delayed(Duration.zero);
      expect(bloc.state.value, false); // tristate is false by default, so null becomes false

      bloc.add(const UpdateTristate(true));
      await Future.delayed(Duration.zero);
      bloc.add(const UpdateValue(null));
      await Future.delayed(Duration.zero);
      expect(bloc.state.value, null); // now tristate is true, so null is allowed

      bloc.add(const ResetCheckboxConfig());
      await Future.delayed(Duration.zero);
      expect(bloc.state, const CheckboxConfigState());
    });
  });
}
