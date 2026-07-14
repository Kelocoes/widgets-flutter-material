import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/animated_list_bloc.dart';
import 'bloc/animated_list_state.dart';

class AnimatedListPreview extends StatefulWidget {
  const AnimatedListPreview({super.key});

  @override
  State<AnimatedListPreview> createState() => _AnimatedListPreviewState();
}

class _AnimatedListPreviewState extends State<AnimatedListPreview> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> _items = ['Item 1', 'Item 2', 'Item 3'];
  int _counter = 4;

  void _addItem() {
    final index = _items.length;
    _items.add('Item $_counter');
    _counter++;
    _listKey.currentState?.insertItem(index);
  }

  void _removeItem(int index, int durationMs) {
    if (index < 0 || index >= _items.length) return;
    final removedItem = _items.removeAt(index);
    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildItem(removedItem, animation, index, durationMs),
      duration: Duration(milliseconds: durationMs),
    );
  }

  Widget _buildItem(String item, Animation<double> animation, int index, int durationMs) {
    return SizeTransition(
      sizeFactor: animation,
      child: Card(
        margin: const EdgeInsets.all(8),
        color: Colors.blue.withValues(alpha: 0.15),
        child: ListTile(
          title: Text(item, style: const TextStyle(fontWeight: FontWeight.bold)),
          trailing: IconButton(
            icon: const Icon(Icons.delete, color: Colors.redAccent),
            onPressed: () => _removeItem(_items.indexOf(item), durationMs),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnimatedListConfigBloc, AnimatedListConfigState>(
      builder: (context, state) {
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: _addItem,
                    icon: const Icon(Icons.add),
                    label: const Text('Add Item'),
                  ),
                  ElevatedButton.icon(
                    onPressed: _items.isNotEmpty
                        ? () => _removeItem(_items.length - 1, state.animationDurationMs)
                        : null,
                    icon: const Icon(Icons.remove),
                    label: const Text('Remove Last'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: AnimatedList(
                key: _listKey,
                initialItemCount: _items.length,
                scrollDirection: state.scrollDirection,
                reverse: state.reverse,
                itemBuilder: (context, index, animation) {
                  return _buildItem(_items[index], animation, index, state.animationDurationMs);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
