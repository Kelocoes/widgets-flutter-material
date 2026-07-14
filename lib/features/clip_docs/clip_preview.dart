import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/clip_bloc.dart';
import 'bloc/clip_state.dart';

class ClipPreview extends StatelessWidget {
  const ClipPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ClipConfigBloc, ClipConfigState>(
      builder: (context, state) {
        final widgetChild = Container(
          width: 200,
          height: 200,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blue.shade400, Colors.purple.shade400],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Icon(
              Icons.star,
              size: 64,
              color: Colors.white,
            ),
          ),
        );

        return Center(
          child: state.clipType == ClipType.rrect
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(state.borderRadius),
                  clipBehavior: state.clipBehavior,
                  child: widgetChild,
                )
              : ClipOval(
                  clipBehavior: state.clipBehavior,
                  child: widgetChild,
                ),
        );
      },
    );
  }
}
