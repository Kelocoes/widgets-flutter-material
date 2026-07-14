import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/checkbox_list_tile_bloc.dart';
import 'bloc/checkbox_list_tile_state.dart';
import 'bloc/checkbox_list_tile_event.dart';

class CheckboxListTilePreview extends StatelessWidget {
  const CheckboxListTilePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CheckboxListTileConfigBloc, CheckboxListTileConfigState>(
      builder: (context, state) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Card(
              elevation: 2,
              child: CheckboxListTile(
                value: state.value,
                onChanged: state.enabled
                    ? (newValue) {
                        context.read<CheckboxListTileConfigBloc>().add(UpdateValue(newValue));
                      }
                    : null,
                tristate: state.tristate,
                title: Text(state.title),
                subtitle: state.subtitle.isNotEmpty ? Text(state.subtitle) : null,
                activeColor: state.activeColor,
                checkColor: state.checkColor,
                tileColor: state.tileColor,
                selectedTileColor: state.selectedTileColor,
                selected: state.selected,
                enabled: state.enabled,
                controlAffinity: state.controlAffinity,
                autofocus: state.autofocus,
              ),
            ),
          ),
        );
      },
    );
  }
}
