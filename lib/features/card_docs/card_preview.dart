import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/card_bloc.dart';
import 'bloc/card_state.dart';

class CardPreview extends StatelessWidget {
  const CardPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CardConfigBloc, CardConfigState>(
      builder: (context, state) {
        final contentColor = ThemeData.estimateBrightnessForColor(state.color) == Brightness.dark
            ? Colors.white
            : Colors.black87;

        final subtitleColor = contentColor.withValues(alpha: 0.7);

        return Center(
          child: Padding(
            padding: EdgeInsets.all(state.marginAll),
            child: Card(
              elevation: state.elevation,
              shadowColor: state.shadowColor,
              color: state.color,
              clipBehavior: state.clipBehavior,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(state.borderRadius),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.album,
                          size: 40,
                          color: contentColor,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Card Title',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: contentColor,
                                ),
                              ),
                              Text(
                                'Card Subtitle',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: subtitleColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'This is a sample placeholder child column inside the Material Card widget. You can adjust the card properties in the panel.',
                      style: TextStyle(
                        fontSize: 14,
                        color: contentColor,
                      ),
                    ),
                    if (state.showActions) ...[
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {},
                            child: Text(state.action1Label.toUpperCase()),
                          ),
                          const SizedBox(width: 8),
                          TextButton(
                            onPressed: () {},
                            child: Text(state.action2Label.toUpperCase()),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
