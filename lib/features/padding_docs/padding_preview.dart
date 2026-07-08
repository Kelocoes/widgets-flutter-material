import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/padding_bloc.dart';
import 'bloc/padding_state.dart';

class PaddingPreview extends StatelessWidget {
  const PaddingPreview({super.key});

  EdgeInsets _getEffectivePadding(PaddingConfigState state) {
    switch (state.paddingType) {
      case 'symmetric':
        return EdgeInsets.symmetric(
          horizontal: state.paddingHorizontal,
          vertical: state.paddingVertical,
        );
      case 'only':
        return EdgeInsets.only(
          left: state.paddingLeft,
          top: state.paddingTop,
          right: state.paddingRight,
          bottom: state.paddingBottom,
        );
      case 'all':
      default:
        return EdgeInsets.all(state.paddingAll);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaddingConfigBloc, PaddingConfigState>(
      builder: (context, state) {
        final padding = _getEffectivePadding(state);

        Widget childWidget = Container(
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(8),
            border: state.showDebugBorders
                ? Border.all(color: Colors.greenAccent, width: 2)
                : null,
          ),
          child: const Center(
            child: Text(
              'Child Widget',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );

        Widget paddingWidget = AnimatedPadding(
          duration: const Duration(milliseconds: 200),
          padding: padding,
          child: childWidget,
        );

        return Center(
          child: Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              color: state.showDebugBorders
                  ? Colors.amber.withValues(alpha: 0.2) // Highlights the padding area
                  : Theme.of(context).colorScheme.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: state.showDebugBorders
                    ? Colors.redAccent
                    : Theme.of(context).colorScheme.outlineVariant,
                width: state.showDebugBorders ? 2 : 1,
              ),
            ),
            child: paddingWidget,
          ),
        );
      },
    );
  }
}
