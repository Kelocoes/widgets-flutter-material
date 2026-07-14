import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/selectable_text_bloc.dart';
import 'bloc/selectable_text_state.dart';

class SelectableTextPreview extends StatelessWidget {
  const SelectableTextPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectableTextConfigBloc, SelectableTextConfigState>(
      builder: (context, state) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: SelectionArea(
              child: SelectableText(
                state.text,
                showCursor: state.showCursor,
                cursorWidth: state.cursorWidth,
                cursorHeight: state.cursorHeight,
                cursorColor: state.cursorColor,
                textAlign: state.textAlign,
                maxLines: state.maxLines,
                style: TextStyle(
                  fontSize: state.fontSize,
                  fontWeight: state.fontWeight,
                  fontStyle: state.fontStyle,
                  color: state.textColor,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
