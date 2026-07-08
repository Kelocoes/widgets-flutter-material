import 'bloc/slider_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class SliderCodeGenerator {
  static String generate(SliderConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Slider(');
    buffer.writeln('  value: ${state.value.toStringAsFixed(1)},');
    
    if (state.min != 0.0) {
      buffer.writeln('  min: ${state.min.toStringAsFixed(1)},');
    }
    if (state.max != 100.0) {
      buffer.writeln('  max: ${state.max.toStringAsFixed(1)},');
    }
    if (state.divisions != null) {
      buffer.writeln('  divisions: ${state.divisions},');
    }
    if (state.activeColor != null) {
      buffer.writeln('  activeColor: ${CodeGenUtils.colorToString(state.activeColor!)},');
    }
    if (state.inactiveColor != null) {
      buffer.writeln('  inactiveColor: ${CodeGenUtils.colorToString(state.inactiveColor!)},');
    }
    if (state.label != null) {
      final resolvedLabel = state.label!.replaceAll('{value}', state.value.toStringAsFixed(state.divisions != null ? 0 : 1));
      buffer.writeln('  label: \'$resolvedLabel\',');
    }
    
    if (state.isEnabled) {
      buffer.writeln('  onChanged: (double newValue) {');
      buffer.writeln('    // Handle state update');
      buffer.writeln('  },');
    } else {
      buffer.writeln('  onChanged: null,');
    }
    
    buffer.write(')');
    return buffer.toString();
  }

}
