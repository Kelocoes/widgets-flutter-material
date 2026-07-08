import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_design/app/app.dart';
import 'package:flutter_design/features/catalog/widget_catalog.dart';
import 'package:flutter_design/shared/widgets/sidebar/navigation_panel.dart';
import 'package:flutter_design/features/container_docs/bloc/container_bloc.dart';
import 'package:flutter_design/features/container_docs/bloc/container_state.dart';
import 'package:flutter_design/features/container_docs/bloc/container_event.dart';
import 'package:flutter_design/features/button_docs/bloc/button_bloc.dart';
import 'package:flutter_design/features/button_docs/bloc/button_state.dart';
import 'package:flutter_design/features/button_docs/bloc/button_event.dart';

void main() {
  group('Smoke and Structural Integration Tests', () {
    testWidgets('App layout verification', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterDesignApp());
      await tester.pumpAndSettle();

      // Verify the app title and branding is loaded in navigation panel
      expect(find.text('Flutter Design'), findsWidgets);
      expect(find.text('Material Widget Explorer'), findsWidgets);

      // Verify layout categories are rendered
      expect(find.byType(NavigationPanel), findsOneWidget);
    });

    testWidgets('Sidebar lists catalog widgets', (WidgetTester tester) async {
      await tester.pumpWidget(const FlutterDesignApp());
      await tester.pumpAndSettle();

      // Verify that major core catalog widget options are displayed in sidebar
      expect(find.text('Container'), findsWidgets);
      expect(find.text('Button'), findsWidgets);
    });
  });

  group('BLoC State Management Tests', () {
    testWidgets('ContainerConfigBloc updates state correctly', (WidgetTester tester) async {
      final bloc = ContainerConfigBloc();
      expect(bloc.state.width, equals(200.0));
      expect(bloc.state.height, equals(200.0));
      expect(bloc.state.color, equals(Colors.blue));

      bloc.add(const UpdateWidth(350.0));
      await tester.pump(Duration.zero);
      expect(bloc.state.width, equals(350.0));

      bloc.add(const UpdateColor(Colors.red));
      await tester.pump(Duration.zero);
      expect(bloc.state.color, equals(Colors.red));

      bloc.add(const ResetContainerConfig());
      await tester.pump(Duration.zero);
      expect(bloc.state.width, equals(200.0));
      expect(bloc.state.color, equals(Colors.blue));
    });

    testWidgets('ButtonConfigBloc updates state correctly', (WidgetTester tester) async {
      final bloc = ButtonConfigBloc();
      expect(bloc.state.buttonType, equals(ButtonType.elevated));
      expect(bloc.state.labelText, equals('Button'));
      expect(bloc.state.isEnabled, isTrue);

      bloc.add(const UpdateButtonType(ButtonType.outlined));
      await tester.pump(Duration.zero);
      expect(bloc.state.buttonType, equals(ButtonType.outlined));

      bloc.add(const UpdateLabelText('Submit'));
      await tester.pump(Duration.zero);
      expect(bloc.state.labelText, equals('Submit'));

      bloc.add(const ToggleEnabled());
      await tester.pump(Duration.zero);
      expect(bloc.state.isEnabled, isFalse);

      bloc.add(const ResetButtonConfig());
      await tester.pump(Duration.zero);
      expect(bloc.state.buttonType, equals(ButtonType.elevated));
      expect(bloc.state.isEnabled, isTrue);
    });
  });
}
