import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/table_bloc.dart';
import 'bloc/table_event.dart';
import 'bloc/table_state.dart';
import '../../shared/widgets/property_controls/slider_property.dart';
import '../../shared/widgets/property_controls/color_picker_property.dart';
import '../../shared/widgets/property_controls/dropdown_property.dart';
import '../../shared/widgets/property_controls/property_section_header.dart';
import '../../shared/widgets/property_controls/reset_button.dart';

class TableProperties extends StatelessWidget {
  const TableProperties({super.key});

  static const Map<String, String> _borderOptions = {
    'All Borders': 'all',
    'Outer Borders Only': 'outer',
    'Symmetric (Inner thinner)': 'symmetric',
    'No Borders': 'none',
  };

  static const Map<String, TableCellVerticalAlignment> _alignmentOptions = {
    'Top': TableCellVerticalAlignment.top,
    'Middle': TableCellVerticalAlignment.middle,
    'Bottom': TableCellVerticalAlignment.bottom,
    'Baseline': TableCellVerticalAlignment.baseline,
    'Fill': TableCellVerticalAlignment.fill,
  };

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TableConfigBloc, TableConfigState>(
      builder: (context, state) {
        final bloc = context.read<TableConfigBloc>();

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const PropertySectionHeader('Borders'),
            DropdownProperty<String>(
              label: 'Border Style',
              value: state.borderType,
              items: _borderOptions,
              onChanged: (v) => bloc.add(UpdateBorderType(v)),
            ),
            if (state.borderType != 'none') ...[
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Border Width',
                value: state.borderWidth,
                min: 0.5,
                max: 10.0,
                onChanged: (v) => bloc.add(UpdateBorderWidth(v)),
              ),
              const SizedBox(height: 8),
              SliderProperty(
                label: 'Border Radius',
                value: state.borderRadius,
                min: 0.0,
                max: 20.0,
                onChanged: (v) => bloc.add(UpdateBorderRadius(v)),
              ),
              const SizedBox(height: 8),
              ColorPickerProperty(
                label: 'Border Color',
                value: state.borderColor,
                onChanged: (color) => bloc.add(UpdateBorderColor(color)),
              ),
            ],
            const SizedBox(height: 16),

            const PropertySectionHeader('Layout'),
            DropdownProperty<TableCellVerticalAlignment>(
              label: 'Vertical Alignment',
              value: state.defaultVerticalAlignment,
              items: _alignmentOptions,
              onChanged: (v) => bloc.add(UpdateDefaultVerticalAlignment(v)),
            ),

            const SizedBox(height: 16),
            ResetButton(
              onReset: () => bloc.add(const ResetTableConfig()),
            ),
          ],
        );
      },
    );
  }
}
