import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/navigation_bar_bloc.dart';
import 'bloc/navigation_bar_state.dart';
import 'bloc/navigation_bar_event.dart';

class NavigationBarPreview extends StatelessWidget {
  const NavigationBarPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationBarConfigBloc, NavigationBarConfigState>(
      builder: (context, state) {
        final bloc = context.read<NavigationBarConfigBloc>();

        return Scaffold(
          backgroundColor: Colors.grey[50],
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  state.selectedIndex == 0
                      ? Icons.home_rounded
                      : state.selectedIndex == 1
                          ? Icons.search_rounded
                          : Icons.person_rounded,
                  size: 64,
                  color: state.indicatorColor ?? Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  state.selectedIndex == 0
                      ? 'Home Screen'
                      : state.selectedIndex == 1
                          ? 'Search Screen'
                          : 'Profile Screen',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: state.selectedIndex,
            labelBehavior: state.labelBehavior,
            height: state.height,
            elevation: state.elevation,
            backgroundColor: state.backgroundColor,
            indicatorColor: state.indicatorColor,
            onDestinationSelected: (index) {
              bloc.add(UpdateSelectedIndex(index));
            },
            destinations: const [
              NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_rounded),
                label: 'Home',
              ),
              NavigationDestination(
                icon: Icon(Icons.search_outlined),
                selectedIcon: Icon(Icons.search_rounded),
                label: 'Search',
              ),
              NavigationDestination(
                icon: Icon(Icons.person_outlined),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profile',
              ),
            ],
          ),
        );
      },
    );
  }
}
