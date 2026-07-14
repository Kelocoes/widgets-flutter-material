import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/draggable_bloc.dart';
import 'bloc/draggable_state.dart';

class DraggablePreview extends StatefulWidget {
  const DraggablePreview({super.key});

  @override
  State<DraggablePreview> createState() => _DraggablePreviewState();
}

class _DraggablePreviewState extends State<DraggablePreview> {
  int _score = 0;
  bool _isHovering = false;

  void _resetScore() {
    setState(() {
      _score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DraggableConfigBloc, DraggableConfigState>(
      builder: (context, state) {
        final dragAnchor = state.dragAnchorStrategy == DragAnchorStrategyType.child
            ? childDragAnchorStrategy
            : pointerDragAnchorStrategy;

        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Column(
              children: [
                Text(
                  'Score: $_score',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: _resetScore,
                  child: const Text('Reset Score'),
                ),
              ],
            ),

            // Draggable Widget
            Center(
              child: Draggable<int>(
                data: 10,
                axis: state.axis,
                maxSimultaneousDrags: state.maxSimultaneousDrags,
                dragAnchorStrategy: dragAnchor,
                feedback: Opacity(
                  opacity: state.feedbackOpacity,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: Colors.blueAccent,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Material(
                        type: MaterialType.transparency,
                        child: Text(
                          'Dragging...',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                childWhenDragging: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.grey.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey),
                  ),
                  child: const Center(
                    child: Text(
                      'Dragging',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'Drag Me',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // DragTarget Widget
            DragTarget<int>(
              onWillAcceptWithDetails: (details) {
                setState(() {
                  _isHovering = true;
                });
                return true;
              },
              onLeave: (data) {
                setState(() {
                  _isHovering = false;
                });
              },
              onAcceptWithDetails: (details) {
                setState(() {
                  _score += details.data;
                  _isHovering = false;
                });
              },
              builder: (context, candidateData, rejectedData) {
                return Container(
                  width: 160,
                  height: 120,
                  decoration: BoxDecoration(
                    color: _isHovering
                        ? Colors.green.withValues(alpha: 0.2)
                        : Colors.orange.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _isHovering ? Colors.green : Colors.orange,
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.file_download,
                          color: _isHovering ? Colors.green : Colors.orange,
                          size: 32,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _isHovering ? 'Drop here' : 'Target area',
                          style: TextStyle(
                            color: _isHovering ? Colors.green : Colors.orange,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
