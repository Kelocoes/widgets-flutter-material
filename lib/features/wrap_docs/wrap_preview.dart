import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/wrap_bloc.dart';
import 'bloc/wrap_state.dart';

class WrapPreview extends StatelessWidget {
  const WrapPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WrapConfigBloc, WrapConfigState>(
      builder: (context, state) {
        final widths = [60.0, 80.0, 50.0, 90.0, 70.0, 100.0, 55.0, 75.0, 85.0, 65.0];

        return Center(
          child: Container(
            padding: const EdgeInsets.all(8),
            width: double.infinity,
            height: double.infinity,
            alignment: Alignment.center,
            child: Wrap(
              direction: state.direction,
              alignment: state.alignment,
              spacing: state.spacing,
              runAlignment: state.runAlignment,
              runSpacing: state.runSpacing,
              crossAxisAlignment: state.crossAxisAlignment,
              children: List.generate(state.childCount, (index) {
                final width = widths[index % widths.length];
                return Container(
                  width: state.direction == Axis.horizontal ? width : 60,
                  height: state.direction == Axis.horizontal ? 40 : width,
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withValues(alpha: 0.2 + (index % 5) * 0.15),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blueAccent),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    '',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                );
              }),
            ),
          ),
        );
      },
    );
  }
}