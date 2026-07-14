import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/app_bar_bloc.dart';
import 'bloc/app_bar_state.dart';

class AppBarPreview extends StatelessWidget {
  const AppBarPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppBarConfigBloc, AppBarConfigState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text(state.title),
            centerTitle: state.centerTitle,
            elevation: state.elevation,
            toolbarHeight: state.toolbarHeight,
            titleSpacing: state.titleSpacing,
            backgroundColor: state.backgroundColor,
            foregroundColor: state.foregroundColor,
            shadowColor: state.shadowColor,
            leading: state.showLeading ? const Icon(Icons.menu) : null,
            actions: state.showActions
                ? const [
                    IconButton(
                      icon: Icon(Icons.search),
                      onPressed: null,
                    ),
                    IconButton(
                      icon: Icon(Icons.more_vert),
                      onPressed: null,
                    ),
                  ]
                : null,
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.web_asset,
                    size: 64,
                    color: Theme.of(context).colorScheme.primary.withAlpha(128),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'AppBar Preview Area',
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'The AppBar is displayed at the top of the preview screen.',
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}