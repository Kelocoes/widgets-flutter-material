import 'bloc/draggable_state.dart';

class DraggableCodeGenerator {
  static String generate(DraggableConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('// Example combining Draggable and DragTarget');
    buffer.writeln('Column(');
    buffer.writeln('  mainAxisAlignment: MainAxisAlignment.spaceEvenly,');
    buffer.writeln('  children: [');
    buffer.writeln('    Draggable<int>(');
    buffer.writeln('      data: 10,');
    if (state.axis != null) {
      buffer.writeln('      axis: Axis.${state.axis!.name},');
    }
    if (state.maxSimultaneousDrags != 1) {
      buffer.writeln('      maxSimultaneousDrags: ${state.maxSimultaneousDrags},');
    }
    if (state.dragAnchorStrategy == DragAnchorStrategyType.pointer) {
      buffer.writeln('      dragAnchorStrategy: pointerDragAnchorStrategy,');
    }
    buffer.writeln('      feedback: Opacity(');
    buffer.writeln('        opacity: ${state.feedbackOpacity.toStringAsFixed(1)},');
    buffer.writeln('        child: Container(');
    buffer.writeln('          width: 100,');
    buffer.writeln('          height: 100,');
    buffer.writeln('          decoration: BoxDecoration(');
    buffer.writeln('            color: Colors.blueAccent,');
    buffer.writeln('            borderRadius: BorderRadius.circular(12),');
    buffer.writeln('          ),');
    buffer.writeln('          child: Center(');
    buffer.writeln('            child: Text(\'Dragging...\', style: TextStyle(color: Colors.white)),');
    buffer.writeln('          ),');
    buffer.writeln('        ),');
    buffer.writeln('      ),');
    buffer.writeln('      childWhenDragging: Container(');
    buffer.writeln('        width: 100,');
    buffer.writeln('        height: 100,');
    buffer.writeln('        decoration: BoxDecoration(');
    buffer.writeln('          color: Colors.grey.withOpacity(0.3),');
    buffer.writeln('          borderRadius: BorderRadius.circular(12),');
    buffer.writeln('        ),');
    buffer.writeln('      ),');
    buffer.writeln('      child: Container(');
    buffer.writeln('        width: 100,');
    buffer.writeln('        height: 100,');
    buffer.writeln('        decoration: BoxDecoration(');
    buffer.writeln('          color: Colors.blue,');
    buffer.writeln('          borderRadius: BorderRadius.circular(12),');
    buffer.writeln('        ),');
    buffer.writeln('        child: Center(');
    buffer.writeln('          child: Text(\'Drag Me\', style: TextStyle(color: Colors.white)),');
    buffer.writeln('        ),');
    buffer.writeln('      ),');
    buffer.writeln('    ),');
    buffer.writeln('    DragTarget<int>(');
    buffer.writeln('      onAcceptWithDetails: (details) {');
    buffer.writeln('        // Handle accepted data: details.data');
    buffer.writeln('      },');
    buffer.writeln('      builder: (context, candidateData, rejectedData) {');
    buffer.writeln('        final isHovering = candidateData.isNotEmpty;');
    buffer.writeln('        return Container(');
    buffer.writeln('          width: 160,');
    buffer.writeln('          height: 120,');
    buffer.writeln('          decoration: BoxDecoration(');
    buffer.writeln('            color: isHovering ? Colors.green.withOpacity(0.2) : Colors.orange.withOpacity(0.1),');
    buffer.writeln('            borderRadius: BorderRadius.circular(16),');
    buffer.writeln('            border: Border.all(');
    buffer.writeln('              color: isHovering ? Colors.green : Colors.orange,');
    buffer.writeln('              width: 2,');
    buffer.writeln('            ),');
    buffer.writeln('          ),');
    buffer.writeln('          child: Center(');
    buffer.writeln('            child: Text(isHovering ? \'Drop here\' : \'Target area\'),');
    buffer.writeln('          ),');
    buffer.writeln('        );');
    buffer.writeln('      },');
    buffer.writeln('    ),');
    buffer.writeln('  ],');
    buffer.writeln(')');
    return buffer.toString();
  }
}
