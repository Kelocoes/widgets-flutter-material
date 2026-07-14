import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/segmented_button_bloc.dart';
import 'bloc/segmented_button_event.dart';
import 'bloc/segmented_button_state.dart';

class SegmentedButtonPreview extends StatelessWidget {
  const SegmentedButtonPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SegmentedButtonConfigBloc, SegmentedButtonConfigState>(
      builder: (context, state) {
        final bloc = context.read<SegmentedButtonConfigBloc>();

        final segments = <ButtonSegment<String>>[
          ButtonSegment<String>(
            value: 'day',
            label: state.hasLabels ? const Text('Day') : null,
            icon: state.hasIcons ? const Icon(Icons.calendar_view_day) : null,
          ),
          ButtonSegment<String>(
            value: 'week',
            label: state.hasLabels ? const Text('Week') : null,
            icon: state.hasIcons ? const Icon(Icons.calendar_view_week) : null,
          ),
          ButtonSegment<String>(
            value: 'month',
            label: state.hasLabels ? const Text('Month') : null,
            icon: state.hasIcons ? const Icon(Icons.calendar_view_month) : null,
          ),
        ];

        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SegmentedButton<String>(
              segments: segments,
              selected: state.selected,
              onSelectionChanged: state.isEnabled
                  ? (newSelection) => bloc.add(UpdateSelection(newSelection))
                  : null,
              multiSelectionEnabled: state.multiSelectionEnabled,
              emptySelectionAllowed: state.emptySelectionAllowed,
              showSelectedIcon: state.showSelectedIcon,
              style: SegmentedButton.styleFrom(
                selectedBackgroundColor: state.selectedBackgroundColor,
                selectedForegroundColor: state.selectedForegroundColor,
              ),
            ),
          ),
        );
      },
    );
  }
}
