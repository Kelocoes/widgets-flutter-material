import 'bloc/dropdown_button_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class DropdownButtonCodeGenerator {
  static String generate(DropdownButtonConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('DropdownButton<String>(');
    buffer.writeln('  value: \'${state.value}\',');
    
    buffer.writeln('  items: const [');
    buffer.writeln('    DropdownMenuItem(value: \'One\', child: Text(\'Option One\')),');
    buffer.writeln('    DropdownMenuItem(value: \'Two\', child: Text(\'Option Two\')),');
    buffer.writeln('    DropdownMenuItem(value: \'Three\', child: Text(\'Option Three\')),');
    buffer.writeln('  ],');
    
    if (state.isEnabled) {
      buffer.writeln('  onChanged: (String? newValue) {');
      buffer.writeln('    // Handle selection change');
      buffer.writeln('  },');
    } else {
      buffer.writeln('  onChanged: null,');
    }

    if (state.isExpanded) {
      buffer.writeln('  isExpanded: true,');
    }
    if (state.isDense) {
      buffer.writeln('  isDense: true,');
    }
    if (state.elevation != 8) {
      buffer.writeln('  elevation: ${state.elevation},');
    }
    if (state.iconSize != 24.0) {
      buffer.writeln('  iconSize: ${state.iconSize.toStringAsFixed(1)},');
    }
    if (state.iconColor != null) {
      buffer.writeln('  iconEnabledColor: ${CodeGenUtils.colorToString(state.iconColor!)},');
    }
    if (state.dropdownColor != null) {
      buffer.writeln('  dropdownColor: ${CodeGenUtils.colorToString(state.dropdownColor!)},');
    }
    if (state.borderRadius != null) {
      buffer.writeln('  borderRadius: BorderRadius.circular(${state.borderRadius!.toStringAsFixed(1)}),');
    }

    buffer.write(')');
    return buffer.toString();
  }
}
