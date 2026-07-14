import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/dropdown_button_bloc.dart';
import 'bloc/dropdown_button_state.dart';
import 'bloc/dropdown_button_event.dart';

class DropdownButtonPreview extends StatelessWidget {
  const DropdownButtonPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DropdownButtonConfigBloc, DropdownButtonConfigState>(
      builder: (context, state) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: DropdownButton<String>(
              value: state.value,
              isExpanded: state.isExpanded,
              isDense: state.isDense,
              elevation: state.elevation,
              iconSize: state.iconSize,
              iconEnabledColor: state.iconColor,
              iconDisabledColor: state.iconColor?.withValues(alpha: 0.5),
              dropdownColor: state.dropdownColor,
              borderRadius: state.borderRadius != null ? BorderRadius.circular(state.borderRadius!) : null,
              items: const [
                DropdownMenuItem(value: 'One', child: Text('Option One')),
                DropdownMenuItem(value: 'Two', child: Text('Option Two')),
                DropdownMenuItem(value: 'Three', child: Text('Option Three')),
              ],
              onChanged: state.isEnabled
                  ? (newValue) {
                      if (newValue != null) {
                        context.read<DropdownButtonConfigBloc>().add(UpdateValue(newValue));
                      }
                    }
                  : null,
            ),
          ),
        );
      },
    );
  }
}
