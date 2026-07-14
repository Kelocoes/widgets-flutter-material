import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/popup_menu_button_bloc.dart';
import 'bloc/popup_menu_button_state.dart';

class PopupMenuButtonPreview extends StatefulWidget {
  const PopupMenuButtonPreview({super.key});

  @override
  State<PopupMenuButtonPreview> createState() => _PopupMenuButtonPreviewState();
}

class _PopupMenuButtonPreviewState extends State<PopupMenuButtonPreview> {
  String _selectedValue = 'None';

  Icon? _getIcon(String iconType) {
    switch (iconType) {
      case 'settings':
        return const Icon(Icons.settings);
      case 'info':
        return const Icon(Icons.info);
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PopupMenuButtonConfigBloc, PopupMenuButtonConfigState>(
      builder: (context, state) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PopupMenuButton<String>(
                enabled: state.enabled,
                tooltip: state.tooltip.isEmpty ? null : state.tooltip,
                elevation: state.elevation,
                position: state.position,
                color: state.color,
                icon: _getIcon(state.iconType),
                onSelected: (String value) {
                  setState(() {
                    _selectedValue = value;
                  });
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  const PopupMenuItem<String>(
                    value: 'Option 1',
                    child: Text('Option 1'),
                  ),
                  const PopupMenuItem<String>(
                    value: 'Option 2',
                    child: Text('Option 2'),
                  ),
                  const PopupMenuItem<String>(
                    value: 'Option 3',
                    child: Text('Option 3'),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Selected: $_selectedValue',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        );
      },
    );
  }
}