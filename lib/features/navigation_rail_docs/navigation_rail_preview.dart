import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/navigation_rail_bloc.dart';
import 'bloc/navigation_rail_state.dart';
import 'bloc/navigation_rail_event.dart';

class NavigationRailPreview extends StatelessWidget {
  const NavigationRailPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NavigationRailConfigBloc, NavigationRailConfigState>(
      builder: (context, state) {
        final bloc = context.read<NavigationRailConfigBloc>();

        Widget rail = NavigationRail(
          selectedIndex: state.selectedIndex,
          labelType: state.labelType,
          extended: state.extended,
          elevation: state.elevation,
          backgroundColor: state.backgroundColor,
          groupAlignment: state.groupAlignment,
          minWidth: state.minWidth,
          minExtendedWidth: state.minExtendedWidth,
          onDestinationSelected: (index) {
            bloc.add(UpdateSelectedIndex(index));
          },
          leading: state.extended
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: Text(
                    'APP LOGO',
                    style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
                  ),
                )
              : const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.0),
                  child: FlutterLogo(),
                ),
          destinations: const [
            NavigationRailDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: Text('Home'),
            ),
            NavigationRailDestination(
              icon: Icon(Icons.search_outlined),
              selectedIcon: Icon(Icons.search_rounded),
              label: Text('Search'),
            ),
            NavigationRailDestination(
              icon: Icon(Icons.person_outlined),
              selectedIcon: Icon(Icons.person_rounded),
              label: Text('Profile'),
            ),
          ],
        );

        if (state.indicatorColor != null) {
          rail = Theme(
            data: Theme.of(context).copyWith(
              navigationRailTheme: NavigationRailThemeData(
                indicatorColor: state.indicatorColor,
              ),
            ),
            child: rail,
          );
        }

        return Scaffold(
          backgroundColor: Colors.grey[50],
          body: Row(
            children: [
              rail,
              const VerticalDivider(width: 1, thickness: 1),
              Expanded(
                child: Center(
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
              ),
            ],
          ),
        );
      },
    );
  }
}
