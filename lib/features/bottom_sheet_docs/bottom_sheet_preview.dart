import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/bottom_sheet_bloc.dart';
import 'bloc/bottom_sheet_state.dart';

class BottomSheetPreview extends StatelessWidget {
  const BottomSheetPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomSheetConfigBloc, BottomSheetConfigState>(
      builder: (context, state) {
        final theme = Theme.of(context);
        
        final defaultBgColor = theme.colorScheme.surfaceContainerLow;
        final sheetBgColor = state.backgroundColor ?? defaultBgColor;

        return Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.open_in_new),
                      label: const Text('Show Bottom Sheet'),
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          enableDrag: state.enableDrag,
                          isDismissible: state.isDismissible,
                          showDragHandle: state.showDragHandle,
                          useSafeArea: state.useSafeArea,
                          backgroundColor: state.backgroundColor,
                          elevation: state.elevation,
                          builder: (context) {
                            return SafeArea(
                              top: false,
                              bottom: state.useSafeArea,
                              child: Container(
                                padding: const EdgeInsets.all(24),
                                width: double.infinity,
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Modal Bottom Sheet',
                                      style: theme.textTheme.titleMedium,
                                    ),
                                    const SizedBox(height: 8),
                                    const Text(
                                      'This is an interactive modal bottom sheet configured by the controls on the right.',
                                    ),
                                    const SizedBox(height: 16),
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: FilledButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('Dismiss'),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Click to trigger the modal BottomSheet',
                      style: theme.textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            // Static simulated preview at bottom
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              color: theme.colorScheme.surfaceContainerLowest,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0, left: 4.0),
                    child: Text(
                      'REAL-TIME STATIC MOCKUP',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: Colors.grey[500],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Material(
                    elevation: state.elevation,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                    color: sheetBgColor,
                    clipBehavior: Clip.antiAlias,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (state.showDragHandle) ...[
                            Container(
                              width: 32,
                              height: 4,
                              margin: const EdgeInsets.only(bottom: 16),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ] else ...[
                            const SizedBox(height: 8),
                          ],
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'Static Bottom Sheet Preview',
                              style: theme.textTheme.titleMedium,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              'A static representation displaying live style changes.',
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                        ],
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
