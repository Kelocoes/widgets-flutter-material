import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/icon_bloc.dart';
import 'bloc/icon_state.dart';

class IconPreview extends StatelessWidget {
  const IconPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IconConfigBloc, IconConfigState>(
      builder: (context, state) {
        return Center(
          child: Icon(
            state.selectedIcon,
            size: state.size,
            color: state.color,
          ),
        );
      },
    );
  }
}
