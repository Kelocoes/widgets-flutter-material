import 'bloc/text_field_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class TextFieldCodeGenerator {
  static String generate(TextFieldConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('TextField(');

    if (!state.enabled) {
      buffer.writeln('  enabled: false,');
    }
    if (state.obscureText) {
      buffer.writeln('  obscureText: true,');
    }
    if (state.keyboardType != 'text') {
      final kType = state.keyboardType == 'emailAddress' ? 'emailAddress' : 'number';
      buffer.writeln('  keyboardType: TextInputType.' + kType + ',');
    }
    if (state.maxLines != 1) {
      buffer.writeln('  maxLines: ' + state.maxLines.toString() + ',');
    }

    final hasDecoration = state.labelText != 'Label' ||
        state.helperText.isNotEmpty ||
        state.hintText.isNotEmpty ||
        state.filled ||
        state.fillColor != null ||
        state.borderType != 'UnderlineInputBorder';

    if (hasDecoration) {
      buffer.writeln('  decoration: InputDecoration(');
      if (state.labelText != 'Label') {
        if (state.labelText.isEmpty) {
          buffer.writeln('    labelText: null,');
        } else {
          buffer.writeln('    labelText: \'' + state.labelText + '\',');
        }
      }
      if (state.helperText.isNotEmpty) {
        buffer.writeln('    helperText: \'' + state.helperText + '\',');
      }
      if (state.hintText.isNotEmpty) {
        buffer.writeln('    hintText: \'' + state.hintText + '\',');
      }
      if (state.filled) {
        buffer.writeln('    filled: true,');
      }
      if (state.fillColor != null) {
        final colorStr = CodeGenUtils.colorToString(state.fillColor!);
        buffer.writeln('    fillColor: ' + colorStr + ',');
      }
      if (state.borderType != 'UnderlineInputBorder') {
        buffer.writeln('    border: const OutlineInputBorder(),');
      }
      buffer.writeln('  ),');
    }

    buffer.write(')');
    return buffer.toString();
  }
}