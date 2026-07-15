import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/layout_config_bloc.dart';
import '../bloc/layout_config_event.dart';
import 'canvas_renderer.dart';
import 'layout_tree_view.dart';
import '../../../core/localization/app_localizations.dart';

class LayoutCanvas extends StatelessWidget {
  const LayoutCanvas({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bloc = context.watch<LayoutConfigBloc>();
    final rootNode = bloc.state.rootNode;

    const renderer = CanvasRenderer();

    return Column(
      children: [
        // Live Widget Canvas (Top 60%)
        Expanded(
          flex: 6,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              // Deselect if clicking on blank canvas area
              bloc.add(const SelectNode(null));
            },
            child: Container(
              color: theme.scaffoldBackgroundColor.withAlpha(120),
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Text(
                      'canvas'.tr(context),
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Container(
                        constraints: const BoxConstraints(
                          maxWidth: 500,
                          maxHeight: 400,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(20),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: Theme(
                          // Ensure widgets rendered on white canvas have a light theme text style/colors
                          data: ThemeData.light(),
                          child: Center(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.all(16.0),
                              child: renderer.buildWidget(rootNode),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const Divider(height: 1),
        // Collapsible/Scrollable Tree View (Bottom 40%)
        const Expanded(
          flex: 4,
          child: LayoutTreeView(),
        ),
      ],
    );
  }
}
