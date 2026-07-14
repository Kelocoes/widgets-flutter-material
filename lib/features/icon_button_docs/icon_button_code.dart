import 'bloc/icon_button_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class IconButtonCodeGenerator {
  static String generate(IconButtonConfigState state) {
    final buffer = StringBuffer();
    final constructorStr = _getConstructor(state.buttonType);
    
    buffer.writeln('$constructorStr(');
    buffer.writeln('  icon: const Icon(Icons.${state.selectedIcon}),');
    if (state.iconSize != 24.0) {
      buffer.writeln('  iconSize: ${state.iconSize.toStringAsFixed(1)},');
    }
    if (state.hasCustomColor) {
      buffer.writeln('  color: ${CodeGenUtils.colorToString(state.iconColor)},');
    }
    if (state.tooltip.isNotEmpty) {
      buffer.writeln('  tooltip: \'${state.tooltip}\',');
    }
    
    if (state.isEnabled) {
      buffer.writeln('  onPressed: () {');
      buffer.writeln('    // Handle action');
      buffer.writeln('  },');
    } else {
      buffer.writeln('  onPressed: null,');
    }
    
    buffer.write(')');
    return buffer.toString();
  }

  static String _getConstructor(String type) {
    switch (type) {
      case 'Filled':
        return 'IconButton.filled';
      case 'Filled Tonal':
        return 'IconButton.filledTonal';
      case 'Outlined':
        return 'IconButton.outlined';
      case 'Standard':
      default:
        return 'IconButton';
    }
  }
}
