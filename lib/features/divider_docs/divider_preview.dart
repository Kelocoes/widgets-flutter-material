import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/divider_bloc.dart';
import 'bloc/divider_state.dart';

class DividerPreview extends StatelessWidget {
  const DividerPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DividerConfigBloc, DividerConfigState>(
      builder: (context, state) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Top Content Block',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
                Divider(
                  height: state.height,
                  thickness: state.thickness,
                  indent: state.indent,
                  endIndent: state.endIndent,
                  color: state.color,
                ),
                const Text(
                  'Bottom Content Block',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
