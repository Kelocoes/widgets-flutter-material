import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/tab_bar_bloc.dart';
import 'bloc/tab_bar_event.dart';
import 'bloc/tab_bar_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class TabBarProperties extends StatelessWidget {
  const TabBarProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabBarConfigBloc, TabBarConfigState>(
      builder: (context, state) {
        final bloc = context.read<TabBarConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Layout & Behavior'),
            ToggleProperty(
              label: 'Scrollable Tabs',
              value: state.isScrollable,
              onChanged: (v) => bloc.add(UpdateIsScrollable(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Use Custom Tab Alignment',
              value: state.tabAlignment != null,
              onChanged: (enabled) {
                if (enabled) {
                  bloc.add(UpdateTabAlignment(
                    state.isScrollable ? TabAlignment.start : TabAlignment.fill,
                  ));
                } else {
                  bloc.add(const UpdateTabAlignment(null));
                }
              },
            ),
            if (state.tabAlignment != null) ...[
              const SizedBox(height: 8),
              DropdownProperty<TabAlignment>(
                label: 'Tab Alignment',
                value: state.tabAlignment!,
                items: state.isScrollable
                    ? const {
                        'Start': TabAlignment.start,
                        'Start Offset': TabAlignment.startOffset,
                        'Center': TabAlignment.center,
                      }
                    : const {
                        'Fill': TabAlignment.fill,
                        'Center': TabAlignment.center,
                      },
                onChanged: (v) => bloc.add(UpdateTabAlignment(v)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Indicator Styling'),
            DropdownProperty<TabBarIndicatorSize>(
              label: 'Indicator Size',
              value: state.indicatorSize,
              items: const {
                'Tab': TabBarIndicatorSize.tab,
                'Label': TabBarIndicatorSize.label,
              },
              onChanged: (v) => bloc.add(UpdateIndicatorSize(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Indicator Weight',
              value: state.indicatorWeight,
              min: 1.0,
              max: 10.0,
              onChanged: (v) => bloc.add(UpdateIndicatorWeight(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Customize Indicator Color',
              value: state.indicatorColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateIndicatorColor(enabled ? Colors.blue : null));
              },
            ),
            if (state.indicatorColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Indicator Color',
                value: state.indicatorColor!,
                onChanged: (color) => bloc.add(UpdateIndicatorColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Label Styling'),
            ToggleProperty(
              label: 'Customize Label Color',
              value: state.labelColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateLabelColor(enabled ? Colors.blue : null));
              },
            ),
            if (state.labelColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Label Color',
                value: state.labelColor!,
                onChanged: (color) => bloc.add(UpdateLabelColor(color)),
              ),
            ],
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Customize Unselected Color',
              value: state.unselectedLabelColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateUnselectedLabelColor(enabled ? Colors.grey : null));
              },
            ),
            if (state.unselectedLabelColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Unselected Label Color',
                value: state.unselectedLabelColor!,
                onChanged: (color) => bloc.add(UpdateUnselectedLabelColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Divider Styling'),
            ToggleProperty(
              label: 'Customize Divider Height',
              value: state.dividerHeight != null,
              onChanged: (enabled) {
                bloc.add(UpdateDividerHeight(enabled ? 1.0 : null));
              },
            ),
            if (state.dividerHeight != null) ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Divider Height',
                value: state.dividerHeight!,
                min: 0.0,
                max: 10.0,
                onChanged: (v) => bloc.add(UpdateDividerHeight(v)),
              ),
            ],
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Customize Divider Color',
              value: state.dividerColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateDividerColor(enabled ? Colors.grey[300] : null));
              },
            ),
            if (state.dividerColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Divider Color',
                value: state.dividerColor!,
                onChanged: (color) => bloc.add(UpdateDividerColor(color)),
              ),
            ],

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetTabBarConfig()),
            ),
          ],
        );
      },
    );
  }
}
