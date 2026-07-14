import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/icon_button_bloc.dart';
import 'bloc/icon_button_state.dart';

class IconButtonPreview extends StatelessWidget {
  const IconButtonPreview({super.key});

  IconData _getIconData(String name) {
    switch (name) {
      case 'share':
        return Icons.share;
      case 'settings':
        return Icons.settings;
      case 'add':
        return Icons.add;
      case 'favorite':
      default:
        return Icons.favorite;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IconButtonConfigBloc, IconButtonConfigState>(
      builder: (context, state) {
        final iconData = _getIconData(state.selectedIcon);
        final VoidCallback? onPressed = state.isEnabled ? () {} : null;
        final color = state.hasCustomColor ? state.iconColor : null;
        final tooltip = state.tooltip.isEmpty ? null : state.tooltip;

        Widget button;

        switch (state.buttonType) {
          case 'Filled':
            button = IconButton.filled(
              icon: Icon(iconData),
              iconSize: state.iconSize,
              color: color,
              onPressed: onPressed,
              tooltip: tooltip,
            );
            break;
          case 'Filled Tonal':
            button = IconButton.filledTonal(
              icon: Icon(iconData),
              iconSize: state.iconSize,
              color: color,
              onPressed: onPressed,
              tooltip: tooltip,
            );
            break;
          case 'Outlined':
            button = IconButton.outlined(
              icon: Icon(iconData),
              iconSize: state.iconSize,
              color: color,
              onPressed: onPressed,
              tooltip: tooltip,
            );
            break;
          case 'Standard':
          default:
            button = IconButton(
              icon: Icon(iconData),
              iconSize: state.iconSize,
              color: color,
              onPressed: onPressed,
              tooltip: tooltip,
            );
            break;
        }

        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              button,
              const SizedBox(height: 16),
              Text(
                state.isEnabled ? 'Enabled' : 'Disabled',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: state.isEnabled
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        );
      },
    );
  }
}
