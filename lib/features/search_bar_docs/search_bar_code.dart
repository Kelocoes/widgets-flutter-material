import '../../shared/utils/code_gen_utils.dart';
import 'bloc/search_bar_state.dart';

class SearchBarCodeGenerator {
  static String generate(SearchBarConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('SearchBar(');
    
    if (state.hintText != 'Search...') {
      buffer.writeln('  hintText: const Text(\'${state.hintText}\'),');
    }
    if (state.elevation != 1.0) {
      buffer.writeln('  elevation: WidgetStateProperty.all(${state.elevation.toStringAsFixed(1)}),');
    }
    if (state.backgroundColor != null) {
      buffer.writeln('  backgroundColor: WidgetStateProperty.all(${CodeGenUtils.colorToString(state.backgroundColor!)}),');
    }
    if (state.paddingDouble != 16.0) {
      buffer.writeln('  padding: WidgetStateProperty.all(const EdgeInsets.symmetric(horizontal: ${state.paddingDouble})),');
    }
    if (!state.showLeading) {
      buffer.writeln('  leading: null,');
    } else {
      buffer.writeln('  leading: const Icon(Icons.search),');
    }
    if (!state.showTrailing) {
      buffer.writeln('  trailing: null,');
    } else {
      buffer.writeln('  trailing: const <Widget>[');
      buffer.writeln('    Icon(Icons.mic),');
      buffer.writeln('  ],');
    }
    
    buffer.writeln('  onChanged: (String value) {');
    buffer.writeln('    // Handle search query change');
    buffer.writeln('  },');
    buffer.writeln(');');
    return buffer.toString();
  }
}
