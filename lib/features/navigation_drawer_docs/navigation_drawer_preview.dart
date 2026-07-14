import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/navigation_drawer_bloc.dart';
import 'bloc/navigation_drawer_event.dart';
import 'bloc/navigation_drawer_state.dart';

class NavigationDrawerPreview extends StatelessWidget {
  const NavigationDrawerPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationDrawerConfigBloc, NavigationDrawerConfigState>(
      builder: (context, state) {
        final bloc = context.read<NavigationDrawerConfigBloc>();

        return Scaffold(
          appBar: AppBar(
            title: const Text('NavigationDrawer Preview'),
            leading: IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => bloc.add(const ToggleShowDrawer()),
            ),
          ),
          body: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'App Screen Content',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.showDrawer
                          ? 'Tap the menu icon to hide the NavigationDrawer.'
                          : 'Tap the menu icon to show the NavigationDrawer.',
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Selected Destination Index: ${state.selectedIndex}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              if (state.showDrawer)
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: 300,
                    child: NavigationDrawer(
                      selectedIndex: state.selectedIndex,
                      onDestinationSelected: (idx) => bloc.add(UpdateSelectedIndex(idx)),
                      elevation: state.elevation,
                      backgroundColor: state.backgroundColor,
                      shadowColor: state.shadowColor,
                      surfaceTintColor: state.surfaceTintColor,
                      
                      children: const [
                        Padding(
                          padding: EdgeInsets.fromLTRB(28, 16, 16, 10),
                          child: Text('Header Title'),
                        ),
                        NavigationDrawerDestination(
                          icon: Icon(Icons.inbox_outlined),
                          selectedIcon: Icon(Icons.inbox),
                          label: Text('Inbox'),
                        ),
                        NavigationDrawerDestination(
                          icon: Icon(Icons.send_outlined),
                          selectedIcon: Icon(Icons.send),
                          label: Text('Outbox'),
                        ),
                        Divider(indent: 28, endIndent: 28),
                        NavigationDrawerDestination(
                          icon: Icon(Icons.archive_outlined),
                          selectedIcon: Icon(Icons.archive),
                          label: Text('Archive'),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
