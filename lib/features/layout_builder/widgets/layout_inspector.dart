import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../bloc/layout_config_bloc.dart';
import '../bloc/layout_config_event.dart';
import '../models/layout_node.dart';
import 'layout_code_generator.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../shared/widgets/property_controls/color_picker_property.dart';
import '../../../shared/widgets/property_controls/dropdown_property.dart';
import '../../../shared/widgets/property_controls/slider_property.dart';
import '../../../shared/widgets/property_controls/text_field_property.dart';

class LayoutInspector extends StatelessWidget {
  const LayoutInspector({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: Container(
        color: theme.cardColor,
        child: Column(
          children: [
            TabBar(
              labelColor: theme.colorScheme.primary,
              unselectedLabelColor: theme.hintColor,
              indicatorColor: theme.colorScheme.primary,
              tabs: [
                Tab(text: 'properties'.tr(context)),
                Tab(text: 'code'.tr(context)),
              ],
            ),
            const Divider(height: 1),
            const Expanded(
              child: TabBarView(
                children: [
                  _PropertiesTab(),
                  _CodeTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PropertiesTab extends StatelessWidget {
  const _PropertiesTab();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bloc = context.watch<LayoutConfigBloc>();
    final selectedNodeId = bloc.state.selectedNodeId;
    final selectedNode = selectedNodeId != null ? bloc.state.findNode(selectedNodeId) : null;

    if (selectedNode == null) {
      return Column(
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'select a node'.tr(context),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(color: theme.hintColor),
                ),
              ),
            ),
          ),
          _buildResetButton(context, bloc, theme),
        ],
      );
    }

    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16.0),
            children: [
              Text(
                '${selectedNode.type.name.toUpperCase()} ${'properties'.tr(context)}',
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              ..._buildControlsForNode(context, bloc, selectedNode),
            ],
          ),
        ),
        _buildResetButton(context, bloc, theme),
      ],
    );
  }

  Widget _buildResetButton(BuildContext context, LayoutConfigBloc bloc, ThemeData theme) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: () => bloc.add(const ResetLayout()),
          icon: const Icon(Icons.refresh, size: 18),
          label: Text('reset layout'.tr(context)),
          style: OutlinedButton.styleFrom(
            foregroundColor: theme.colorScheme.error,
            side: BorderSide(color: theme.colorScheme.error.withAlpha(100)),
          ),
        ),
      ),
    );
  }

  List<Widget> _buildControlsForNode(
    BuildContext context,
    LayoutConfigBloc bloc,
    LayoutNode node,
  ) {
    final List<Widget> controls = [];

    void update(LayoutNodeProperty prop, dynamic val) {
      bloc.add(UpdateNodeProperty(nodeId: node.id, property: prop, value: val));
    }

    switch (node.type) {
      case LayoutWidgetType.text:
        controls.addAll([
          TextFieldProperty(
            label: 'text content',
            value: node.textContent ?? 'Text',
            onChanged: (val) => update(LayoutNodeProperty.textContent, val),
          ),
          const SizedBox(height: 16),
          SliderProperty(
            label: 'font size',
            value: node.fontSize ?? 14.0,
            min: 10.0,
            max: 48.0,
            onChanged: (val) => update(LayoutNodeProperty.fontSize, val),
          ),
        ]);
        break;

      case LayoutWidgetType.container:
        controls.addAll([
          ColorPickerProperty(
            label: 'container color',
            value: node.containerColor ?? Colors.transparent,
            onChanged: (val) => update(LayoutNodeProperty.containerColor, val),
          ),
          const SizedBox(height: 16),
          SliderProperty(
            label: 'padding',
            value: node.padding ?? 0.0,
            min: 0.0,
            max: 48.0,
            onChanged: (val) => update(LayoutNodeProperty.padding, val),
          ),
          const SizedBox(height: 16),
          SliderProperty(
            label: 'border radius',
            value: node.borderRadius ?? 0.0,
            min: 0.0,
            max: 24.0,
            onChanged: (val) => update(LayoutNodeProperty.borderRadius, val),
          ),
          const SizedBox(height: 16),
          SliderProperty(
            label: 'width',
            value: node.width ?? 100.0,
            min: 50.0,
            max: 400.0,
            onChanged: (val) => update(LayoutNodeProperty.width, val),
          ),
          const SizedBox(height: 16),
          SliderProperty(
            label: 'height',
            value: node.height ?? 100.0,
            min: 50.0,
            max: 400.0,
            onChanged: (val) => update(LayoutNodeProperty.height, val),
          ),
        ]);
        break;

      case LayoutWidgetType.column:
      case LayoutWidgetType.row:
        controls.addAll([
          DropdownProperty<MainAxisAlignment>(
            label: 'main axis alignment',
            value: node.mainAxisAlignment ?? MainAxisAlignment.start,
            items: const {
              'Start': MainAxisAlignment.start,
              'Center': MainAxisAlignment.center,
              'End': MainAxisAlignment.end,
              'Space Between': MainAxisAlignment.spaceBetween,
              'Space Around': MainAxisAlignment.spaceAround,
              'Space Evenly': MainAxisAlignment.spaceEvenly,
            },
            onChanged: (val) => update(LayoutNodeProperty.mainAxisAlignment, val),
          ),
          const SizedBox(height: 16),
          DropdownProperty<CrossAxisAlignment>(
            label: 'cross axis alignment',
            value: node.crossAxisAlignment ?? CrossAxisAlignment.center,
            items: const {
              'Start': CrossAxisAlignment.start,
              'Center': CrossAxisAlignment.center,
              'End': CrossAxisAlignment.end,
              'Stretch': CrossAxisAlignment.stretch,
            },
            onChanged: (val) => update(LayoutNodeProperty.crossAxisAlignment, val),
          ),
          const SizedBox(height: 16),
          SliderProperty(
            label: 'spacing',
            value: node.spacing ?? 0.0,
            min: 0.0,
            max: 32.0,
            onChanged: (val) => update(LayoutNodeProperty.spacing, val),
          ),
        ]);
        break;

      case LayoutWidgetType.padding:
        controls.addAll([
          SliderProperty(
            label: 'padding',
            value: node.padding ?? 8.0,
            min: 0.0,
            max: 48.0,
            onChanged: (val) => update(LayoutNodeProperty.padding, val),
          ),
        ]);
        break;

      case LayoutWidgetType.sizedBox:
        controls.addAll([
          SliderProperty(
            label: 'width',
            value: node.width ?? 0.0,
            min: 0.0,
            max: 400.0,
            onChanged: (val) => update(LayoutNodeProperty.width, val),
          ),
          const SizedBox(height: 16),
          SliderProperty(
            label: 'height',
            value: node.height ?? 0.0,
            min: 0.0,
            max: 400.0,
            onChanged: (val) => update(LayoutNodeProperty.height, val),
          ),
        ]);
        break;

      case LayoutWidgetType.elevatedButton:
        controls.addAll([
          TextFieldProperty(
            label: 'text content',
            value: node.textContent ?? 'Button',
            onChanged: (val) => update(LayoutNodeProperty.textContent, val),
          ),
        ]);
        break;

      case LayoutWidgetType.icon:
        controls.addAll([
          DropdownProperty<IconData>(
            label: 'icon',
            value: node.iconData ?? Icons.favorite,
            items: const {
              'Favorite': Icons.favorite,
              'Star': Icons.star,
              'Home': Icons.home,
              'Settings': Icons.settings,
              'Person': Icons.person,
              'Bolt': Icons.bolt,
            },
            onChanged: (val) => update(LayoutNodeProperty.iconData, val),
          ),
          const SizedBox(height: 16),
          ColorPickerProperty(
            label: 'icon color',
            value: node.iconColor ?? Colors.red,
            onChanged: (val) => update(LayoutNodeProperty.iconColor, val),
          ),
          const SizedBox(height: 16),
          SliderProperty(
            label: 'size',
            value: node.fontSize ?? 24.0,
            min: 10.0,
            max: 100.0,
            onChanged: (val) => update(LayoutNodeProperty.fontSize, val),
          ),
        ]);
        break;

      case LayoutWidgetType.circleAvatar:
        controls.addAll([
          ColorPickerProperty(
            label: 'background color',
            value: node.containerColor ?? Colors.blue,
            onChanged: (val) => update(LayoutNodeProperty.containerColor, val),
          ),
          const SizedBox(height: 16),
          SliderProperty(
            label: 'radius',
            value: node.width ?? 40.0,
            min: 20.0,
            max: 200.0,
            onChanged: (val) => update(LayoutNodeProperty.width, val),
          ),
          const SizedBox(height: 16),
          TextFieldProperty(
            label: 'text content',
            value: node.textContent ?? '',
            onChanged: (val) => update(LayoutNodeProperty.textContent, val),
          ),
          const SizedBox(height: 16),
          DropdownProperty<IconData>(
            label: 'icon',
            value: node.iconData ?? Icons.favorite,
            items: const {
              'Favorite': Icons.favorite,
              'Star': Icons.star,
              'Home': Icons.home,
              'Settings': Icons.settings,
              'Person': Icons.person,
              'Bolt': Icons.bolt,
            },
            onChanged: (val) => update(LayoutNodeProperty.iconData, val),
          ),
          const SizedBox(height: 16),
          ColorPickerProperty(
            label: 'icon color',
            value: node.iconColor ?? Colors.white,
            onChanged: (val) => update(LayoutNodeProperty.iconColor, val),
          ),
        ]);
        break;

      default:
        break;
    }

    return controls;
  }
}

class _CodeTab extends StatelessWidget {
  const _CodeTab();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<LayoutConfigBloc>().state;
    final code = LayoutCodeGenerator.generate(state.rootNode);

    return Stack(
      children: [
        Positioned.fill(
          child: Container(
            color: const Color(0xFF1A1A2E),
            padding: const EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: SelectableText(
                code,
                style: GoogleFonts.jetBrainsMono(
                  color: const Color(0xFFE2E8F0),
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          top: 8,
          right: 8,
          child: ElevatedButton.icon(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: code));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('copy code'.tr(context)),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            icon: const Icon(Icons.copy, size: 14),
            label: Text('copy code'.tr(context)),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              textStyle: const TextStyle(fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}
