import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/bottom_app_bar_bloc.dart';
import 'bloc/bottom_app_bar_state.dart';

class BottomAppBarPreview extends StatelessWidget {
  const BottomAppBarPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BottomAppBarConfigBloc, BottomAppBarConfigState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('BottomAppBar Preview'),
          ),
          body: const Center(
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'This preview demonstrates the BottomAppBar integration at the bottom of the screen.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
          floatingActionButton: state.showFab
              ? FloatingActionButton(
                  onPressed: () {},
                  child: const Icon(Icons.add),
                )
              : null,
          floatingActionButtonLocation: state.showFab
              ? (state.hasNotch
                  ? FloatingActionButtonLocation.centerDocked
                  : FloatingActionButtonLocation.endFloat)
              : null,
          bottomNavigationBar: BottomAppBar(
            color: state.color,
            elevation: state.elevation,
            height: state.height,
            clipBehavior: state.clipBehavior,
            shape: state.hasNotch ? const CircularNotchedRectangle() : null,
            notchMargin: state.notchMargin,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.menu),
                  onPressed: () {},
                ),
                if (!state.hasNotch || !state.showFab) const SizedBox(width: 48),
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
