import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/snack_bar_bloc.dart';
import 'bloc/snack_bar_state.dart';

class SnackBarPreview extends StatelessWidget {
  const SnackBarPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SnackBarConfigBloc, SnackBarConfigState>(
      builder: (context, state) {
        final currentTheme = Theme.of(context);
        
        // Define standard snackbar style to replicate in static preview
        final double elevation = state.behavior == SnackBarBehavior.floating ? 6.0 : 0.0;
        final double marginVal = state.behavior == SnackBarBehavior.floating ? 16.0 : 0.0;
        final double borderRad = state.behavior == SnackBarBehavior.floating ? 4.0 : 0.0;
        
        final defaultBgColor = currentTheme.brightness == Brightness.dark
            ? Colors.white
            : const Color(0xFF323232);
            
        final defaultTextColor = currentTheme.brightness == Brightness.dark
            ? Colors.black87
            : Colors.white;

        final defaultActionColor = currentTheme.brightness == Brightness.dark
            ? Colors.blue
            : Colors.lightBlueAccent;

        final snackBarColor = state.backgroundColor ?? defaultBgColor;

        return Column(
          children: [
            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Show SnackBar'),
                      onPressed: () {
                        ScaffoldMessenger.of(context).clearSnackBars();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(state.message),
                            backgroundColor: state.backgroundColor,
                            behavior: state.behavior,
                            duration: Duration(
                              milliseconds: (state.durationSeconds * 1000).toInt(),
                            ),
                            showCloseIcon: state.showCloseIcon,
                            closeIconColor: state.closeIconColor,
                            action: state.actionLabel.isNotEmpty
                                ? SnackBarAction(
                                    label: state.actionLabel,
                                    textColor: state.backgroundColor != null ? null : defaultActionColor,
                                    onPressed: () {},
                                  )
                                : null,
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Click to trigger the active SnackBar',
                      style: currentTheme.textTheme.bodySmall?.copyWith(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            const Divider(height: 1),
            // Static simulated preview at bottom
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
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
                  Material(
                    elevation: elevation,
                    borderRadius: BorderRadius.circular(borderRad),
                    color: snackBarColor,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: state.showCloseIcon ? 8 : 14,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              state.message,
                              style: TextStyle(
                                color: defaultTextColor,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          if (state.actionLabel.isNotEmpty) ...[
                            const SizedBox(width: 8),
                            TextButton(
                              onPressed: () {},
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: Text(
                                state.actionLabel,
                                style: TextStyle(
                                  color: defaultActionColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                          if (state.showCloseIcon) ...[
                            const SizedBox(width: 8),
                            IconButton(
                              icon: const Icon(Icons.close, size: 18),
                              color: state.closeIconColor ?? defaultTextColor,
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(),
                              onPressed: () {},
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: marginVal),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
