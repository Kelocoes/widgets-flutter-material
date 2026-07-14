import 'bloc/animated_list_state.dart';
import 'package:flutter/material.dart';

class AnimatedListCodeGenerator {
  static String generate(AnimatedListConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('// Example showcasing AnimatedList insertions and removals');
    buffer.writeln('final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();');
    buffer.writeln('final List<String> _items = [\'Item 1\', \'Item 2\', \'Item 3\'];');
    buffer.writeln('');
    buffer.writeln('AnimatedList(');
    buffer.writeln('  key: _listKey,');
    buffer.writeln('  initialItemCount: _items.length,');
    if (state.scrollDirection != Axis.vertical) {
      buffer.writeln('  scrollDirection: Axis.${state.scrollDirection.name},');
    }
    if (state.reverse) {
      buffer.writeln('  reverse: true,');
    }
    buffer.writeln('  itemBuilder: (context, index, animation) {');
    buffer.writeln('    return SizeTransition(');
    buffer.writeln('      sizeFactor: animation,');
    buffer.writeln('      child: Card(');
    buffer.writeln('        margin: const EdgeInsets.all(8),');
    buffer.writeln('        child: ListTile(');
    buffer.writeln('          title: Text(_items[index]),');
    buffer.writeln('          trailing: IconButton(');
    buffer.writeln('            icon: const Icon(Icons.delete),');
    buffer.writeln('            onPressed: () {');
    buffer.writeln('              final removedItem = _items.removeAt(index);');
    buffer.writeln('              _listKey.currentState?.removeItem(');
    buffer.writeln('                index,');
    buffer.writeln('                (context, animation) => SizeTransition(');
    buffer.writeln('                  sizeFactor: animation,');
    buffer.writeln('                  child: Card(');
    buffer.writeln('                    margin: const EdgeInsets.all(8),');
    buffer.writeln('                    child: ListTile(title: Text(removedItem)),');
    buffer.writeln('                  ),');
    buffer.writeln('                ),');
    buffer.writeln('                duration: const Duration(milliseconds: ${state.animationDurationMs}),');
    buffer.writeln('              );');
    buffer.writeln('            },');
    buffer.writeln('          ),');
    buffer.writeln('        ),');
    buffer.writeln('      ),');
    buffer.writeln('    );');
    buffer.writeln('  },');
    buffer.writeln(')');
    return buffer.toString();
  }
}
