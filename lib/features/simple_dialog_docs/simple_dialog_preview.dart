import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/simple_dialog_bloc.dart';
import 'bloc/simple_dialog_event.dart';
import 'bloc/simple_dialog_state.dart';

class SimpleDialogPreview extends StatelessWidget {
  const SimpleDialogPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimpleDialogConfigBloc, SimpleDialogConfigState>(
      builder: (context, state) {
        final bloc = context.read<SimpleDialogConfigBloc>();

        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (state.selectedOption.isNotEmpty) ...[
                Text(
                  'Selected account:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  state.selectedOption,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Theme.of(context).colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 32),
              ],
              ElevatedButton.icon(
                icon: const Icon(Icons.open_in_new),
                label: const Text('Show SimpleDialog'),
                onPressed: () async {
                  final String? result = await showDialog<String>(
                    context: context,
                    barrierDismissible: state.barrierDismissible,
                    builder: (BuildContext context) {
                      return SimpleDialog(
                        title: Text(state.title),
                        elevation: state.elevation,
                        backgroundColor: state.backgroundColor,
                        shadowColor: state.shadowColor,
                        surfaceTintColor: state.surfaceTintColor,
                        clipBehavior: state.clipBehavior,
                        children: <Widget>[
                          SimpleDialogOption(
                            onPressed: () {
                              Navigator.pop(context, 'user1@gmail.com');
                            },
                            child: const Row(
                              children: [
                                Icon(Icons.account_circle, size: 36),
                                SizedBox(width: 12),
                                Text('user1@gmail.com'),
                              ],
                            ),
                          ),
                          SimpleDialogOption(
                            onPressed: () {
                              Navigator.pop(context, 'user2@gmail.com');
                            },
                            child: const Row(
                              children: [
                                Icon(Icons.account_circle, size: 36),
                                SizedBox(width: 12),
                                Text('user2@gmail.com'),
                              ],
                            ),
                          ),
                          SimpleDialogOption(
                            onPressed: () {
                              Navigator.pop(context, 'Add Account');
                            },
                            child: const Row(
                              children: [
                                Icon(Icons.add, size: 36),
                                SizedBox(width: 12),
                                Text('Add Account'),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  );
                  if (result != null) {
                    bloc.add(UpdateSelectedOption(result));
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
