import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/alert_dialog_bloc.dart';
import 'bloc/alert_dialog_state.dart';

class AlertDialogPreview extends StatelessWidget {
  const AlertDialogPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AlertDialogConfigBloc, AlertDialogConfigState>(
      builder: (context, state) {
        final currentTheme = Theme.of(context);

        Widget buildDialogContent(BuildContext dialogContext, AlertDialogConfigState s) {
          return AlertDialog(
            title: s.title.isNotEmpty ? Text(s.title) : null,
            content: s.content.isNotEmpty ? Text(s.content) : null,
            backgroundColor: s.backgroundColor,
            elevation: s.elevation,
            scrollable: s.scrollable,
            icon: s.showIcon
                ? Icon(
                    Icons.info,
                    color: s.iconColor ?? currentTheme.colorScheme.primary,
                  )
                : null,
            actions: [
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('Cancel'),
              ),
              TextButton(
                onPressed: () => Navigator.of(dialogContext).pop(),
                child: const Text('OK'),
              ),
            ],
          );
        }

        return Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Show AlertDialog'),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (dialogContext) {
                            return BlocProvider.value(
                              value: BlocProvider.of<AlertDialogConfigBloc>(context),
                              child: BlocBuilder<AlertDialogConfigBloc, AlertDialogConfigState>(
                                builder: (ctx, s) => buildDialogContent(ctx, s),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Click to open the dialog as a modal route',
                      style: currentTheme.textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            // Static simulated preview at bottom
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.grey[100],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
                    child: Text(
                      'REAL-TIME STATIC MOCKUP',
                      style: currentTheme.textTheme.labelMedium?.copyWith(
                        color: Colors.grey[600],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: Container(
                        color: state.backgroundColor ?? (currentTheme.dialogTheme.backgroundColor ?? currentTheme.colorScheme.surface),
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (state.showIcon) ...[
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.only(bottom: 16.0),
                                  child: Icon(
                                    Icons.info,
                                    color: state.iconColor ?? currentTheme.colorScheme.primary,
                                    size: 24,
                                  ),
                                ),
                              ),
                            ],
                            if (state.title.isNotEmpty) ...[
                              Align(
                                alignment: state.showIcon ? Alignment.center : Alignment.centerLeft,
                                child: Text(
                                  state.title,
                                  style: currentTheme.textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                            ],
                            if (state.content.isNotEmpty) ...[
                              Text(
                                state.content,
                                style: currentTheme.textTheme.bodyMedium?.copyWith(
                                  color: currentTheme.textTheme.bodyMedium?.color?.withValues(alpha: 0.8),
                                ),
                              ),
                              const SizedBox(height: 24),
                            ],
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                TextButton(
                                  onPressed: () {},
                                  child: const Text('Cancel'),
                                ),
                                const SizedBox(width: 8),
                                TextButton(
                                  onPressed: () {},
                                  child: const Text('OK'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
