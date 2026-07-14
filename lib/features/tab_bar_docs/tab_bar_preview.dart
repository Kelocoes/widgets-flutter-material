import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/tab_bar_bloc.dart';
import 'bloc/tab_bar_state.dart';

class TabBarPreview extends StatelessWidget {
  const TabBarPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TabBarConfigBloc, TabBarConfigState>(
      builder: (context, state) {
        final int tabCount = state.isScrollable ? 6 : 3;

        final tabsList = state.isScrollable
            ? const [
                Tab(text: 'Home', icon: Icon(Icons.home)),
                Tab(text: 'Explore', icon: Icon(Icons.explore)),
                Tab(text: 'Trending', icon: Icon(Icons.trending_up)),
                Tab(text: 'Favorites', icon: Icon(Icons.favorite)),
                Tab(text: 'Settings', icon: Icon(Icons.settings)),
                Tab(text: 'Profile', icon: Icon(Icons.person)),
              ]
            : const [
                Tab(text: 'Home', icon: Icon(Icons.home)),
                Tab(text: 'Explore', icon: Icon(Icons.explore)),
                Tab(text: 'Profile', icon: Icon(Icons.person)),
              ];

        return DefaultTabController(
          key: ValueKey('tab_controller_${state.isScrollable}'),
          length: tabCount,
          child: Scaffold(
            appBar: AppBar(
              title: const Text('Tab Preview'),
              bottom: TabBar(
                isScrollable: state.isScrollable,
                indicatorWeight: state.indicatorWeight,
                indicatorSize: state.indicatorSize,
                indicatorColor: state.indicatorColor,
                labelColor: state.labelColor,
                unselectedLabelColor: state.unselectedLabelColor,
                dividerColor: state.dividerColor,
                dividerHeight: state.dividerHeight,
                tabAlignment: state.tabAlignment,
                tabs: tabsList,
              ),
            ),
            body: TabBarView(
              children: List.generate(
                tabCount,
                (index) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        tabsList[index].icon is Icon ? (tabsList[index].icon as Icon).icon : Icons.star,
                        size: 64,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Content for Tab: ${tabsList[index].text}',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
