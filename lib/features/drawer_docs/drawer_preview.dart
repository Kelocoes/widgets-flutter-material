import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/drawer_bloc.dart';
import 'bloc/drawer_event.dart';
import 'bloc/drawer_state.dart';

class DrawerPreview extends StatelessWidget {
  const DrawerPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DrawerConfigBloc, DrawerConfigState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Drawer Preview'),
            leading: IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () => context.read<DrawerConfigBloc>().add(const ToggleDrawerOpen()),
            ),
          ),
          body: Stack(
            children: [
              // Background content simulating a screen
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'App Main Content',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.showDrawer
                          ? 'Tap the menu icon to close the drawer.'
                          : 'Tap the menu icon to open the drawer.',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
              // The Drawer rendered inline and anchored to the left
              if (state.showDrawer)
                Align(
                  alignment: Alignment.centerLeft,
                  child: SizedBox(
                    width: state.width,
                    child: Drawer(
                      elevation: state.elevation,
                      backgroundColor: state.backgroundColor,
                      shadowColor: state.shadowColor,
                      surfaceTintColor: state.surfaceTintColor,
                      clipBehavior: state.clipBehavior,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.horizontal(
                          right: Radius.circular(state.borderRadius),
                        ),
                      ),
                      child: ListView(
                        padding: EdgeInsets.zero,
                        children: [
                          UserAccountsDrawerHeader(
                            currentAccountPicture: const CircleAvatar(
                              backgroundColor: Colors.white24,
                              child: Icon(Icons.person, color: Colors.white),
                            ),
                            accountName: const Text('Flutter User'),
                            accountEmail: const Text('user@flutter.dev'),
                            decoration: BoxDecoration(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.home),
                            title: const Text('Home'),
                            onTap: () {},
                          ),
                          ListTile(
                            leading: const Icon(Icons.settings),
                            title: const Text('Settings'),
                            onTap: () {},
                          ),
                          ListTile(
                            leading: const Icon(Icons.info),
                            title: const Text('About'),
                            onTap: () {},
                          ),
                        ],
                      ),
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
