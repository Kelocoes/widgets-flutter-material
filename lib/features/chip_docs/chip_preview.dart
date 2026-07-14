import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/chip_bloc.dart';
import 'bloc/chip_state.dart';

class ChipPreview extends StatelessWidget {
  const ChipPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChipConfigBloc, ChipConfigState>(
      builder: (context, state) {
        return Center(
          child: Chip(
            avatar: state.showAvatar
                ? CircleAvatar(
                    backgroundColor: state.avatarColor,
                    child: Text(
                      state.label.isNotEmpty ? state.label[0].toUpperCase() : 'C',
                      style: const TextStyle(fontSize: 10, color: Colors.white),
                    ),
                  )
                : null,
            label: Text(
              state.label,
              style: TextStyle(
                fontSize: state.fontSize,
                color: state.fontColor,
              ),
            ),
            backgroundColor: state.backgroundColor,
            elevation: state.elevation,
            shadowColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(state.borderRadius),
              side: BorderSide(
                color: state.borderColor,
                width: state.borderWidth,
              ),
            ),
            onDeleted: state.showDeleteIcon ? () {} : null,
            deleteIconColor: state.showDeleteIcon ? state.deleteIconColor : null,
          ),
        );
      },
    );
  }
}
