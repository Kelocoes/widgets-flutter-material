import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/data_table_bloc.dart';
import 'bloc/data_table_event.dart';
import 'bloc/data_table_state.dart';
import '../../shared/widgets/property_controls/toggle_property.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class DataTableProperties extends StatelessWidget {
  const DataTableProperties({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DataTableConfigBloc, DataTableConfigState>(
      builder: (context, state) {
        final bloc = context.read<DataTableConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Sorting'),
            DropdownProperty<int?>(
              label: 'Sort Column Index',
              value: state.sortColumnIndex,
              items: const {
                'None': null,
                'Column 0 (Name)': 0,
                'Column 1 (Age)': 1,
                'Column 2 (Role)': 2,
              },
              onChanged: (v) => bloc.add(UpdateSortColumnIndex(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Sort Ascending',
              value: state.sortAscending,
              onChanged: (v) => bloc.add(UpdateSortAscending(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Dimensions'),
            SliderProperty(
              label: 'Column Spacing',
              value: state.columnSpacing,
              min: 10,
              max: 100,
              onChanged: (v) => bloc.add(UpdateColumnSpacing(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Data Row Height',
              value: state.dataRowHeight,
              min: 30,
              max: 80,
              onChanged: (v) => bloc.add(UpdateDataRowHeight(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Heading Row Height',
              value: state.headingRowHeight,
              min: 30,
              max: 80,
              onChanged: (v) => bloc.add(UpdateHeadingRowHeight(v)),
            ),
            const SizedBox(height: 8),
            SliderProperty(
              label: 'Horizontal Margin',
              value: state.horizontalMargin,
              min: 8,
              max: 48,
              onChanged: (v) => bloc.add(UpdateHorizontalMargin(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Rows & Borders'),
            ToggleProperty(
              label: 'Show Checkbox Column',
              value: state.showCheckboxColumn,
              onChanged: (v) => bloc.add(UpdateShowCheckboxColumn(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Show Bottom Border',
              value: state.showBottomBorder,
              onChanged: (v) => bloc.add(UpdateShowBottomBorder(v)),
            ),
            const SizedBox(height: 8),
            ToggleProperty(
              label: 'Show Grid Borders (TableBorder.all)',
              value: state.showBorder,
              onChanged: (v) => bloc.add(UpdateShowBorder(v)),
            ),
            const SizedBox(height: 16),

            const PropertySectionHeader('Colors'),
            ToggleProperty(
              label: 'Custom Heading Row Color',
              value: state.headingRowColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateHeadingRowColor(enabled ? Colors.blue.withValues(alpha: 0.2) : null));
              },
            ),
            if (state.headingRowColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Heading Row Color',
                value: state.headingRowColor!,
                onChanged: (color) => bloc.add(UpdateHeadingRowColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            ToggleProperty(
              label: 'Custom Data Row Color',
              value: state.dataRowColor != null,
              onChanged: (enabled) {
                bloc.add(UpdateDataRowColor(enabled ? Colors.grey.withValues(alpha: 0.1) : null));
              },
            ),
            if (state.dataRowColor != null) ...[
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Data Row Color',
                value: state.dataRowColor!,
                onChanged: (color) => bloc.add(UpdateDataRowColor(color)),
              ),
            ],

            ResetButton(onReset: () => bloc.add(const ResetDataTableConfig())),
          ],
        );
      },
    );
  }
}
