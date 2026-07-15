import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/models/widget_entry.dart';
import '../../core/localization/app_localizations.dart';
import 'panel_section.dart';
import 'code_viewer.dart';

/// Displays the right-side panel containing the Properties and Generated Code
/// sections, rebuilt whenever the active [Bloc] emits a new state.
class RightPanel extends StatelessWidget {
  final WidgetEntry entry;
  final Bloc activeBloc;

  const RightPanel({
    super.key,
    required this.entry,
    required this.activeBloc,
  });

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: activeBloc.stream,
      builder: (context, snapshot) {
        return Column(
          children: [
            PanelSection(
              title: 'Properties'.tr(context),
              child: entry.buildProperties(),
            ),
            const Divider(height: 1),
            PanelSection(
              title: 'Generated Code'.tr(context),
              child: CodeViewer(code: entry.generateCode(activeBloc)),
            ),
          ],
        );
      },
    );
  }
}
