import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/list_tile_bloc.dart';
import 'bloc/list_tile_state.dart';

class ListTilePreview extends StatelessWidget {
  const ListTilePreview({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ListTileConfigBloc, ListTileConfigState>(
      builder: (context, state) {
        Widget buildDebugBorder({required Widget child, required Color color}) {
          if (!state.showDebugBorders) return child;
          return Container(
            decoration: BoxDecoration(
              border: Border.all(color: color, width: 1.5),
            ),
            child: child,
          );
        }

        final leadingWidget = buildDebugBorder(
          color: Colors.redAccent,
          child: const Icon(Icons.person),
        );

        final titleWidget = buildDebugBorder(
          color: Colors.blueAccent,
          child: const Text('Jane Doe'),
        );

        final subtitleWidget = buildDebugBorder(
          color: Colors.greenAccent,
          child: Text(
            state.isThreeLine
                ? 'Senior Software Engineer\nDepartment of Mobile Platform'
                : 'Senior Software Engineer',
          ),
        );

        final trailingWidget = buildDebugBorder(
          color: Colors.orangeAccent,
          child: const Icon(Icons.arrow_forward_ios, size: 16),
        );

        Widget listTileWidget = ListTile(
          leading: leadingWidget,
          title: titleWidget,
          subtitle: subtitleWidget,
          trailing: trailingWidget,
          isThreeLine: state.isThreeLine,
          dense: state.dense,
          enabled: state.enabled,
          selected: state.selected,
          tileColor: state.tileColor == Colors.transparent ? null : state.tileColor,
          selectedTileColor: state.selectedTileColor == Colors.transparent ? null : state.selectedTileColor,
          iconColor: state.iconColor,
          textColor: state.textColor,
          selectedColor: state.selectedColor,
          horizontalTitleGap: state.horizontalTitleGap,
          minVerticalPadding: state.minVerticalPadding,
          minLeadingWidth: state.minLeadingWidth,
          titleAlignment: state.titleAlignment,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(state.borderRadius),
          ),
          onTap: () {},
        );

        if (state.showDebugBorders) {
          listTileWidget = Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.purpleAccent, width: 2),
            ),
            child: listTileWidget,
          );
        }

        return Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Card(
              elevation: 2,
              child: listTileWidget,
            ),
          ),
        );
      },
    );
  }
}
