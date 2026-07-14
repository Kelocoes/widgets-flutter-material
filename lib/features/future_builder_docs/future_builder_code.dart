import 'bloc/future_builder_state.dart';

class FutureBuilderCodeGenerator {
  static String generate(FutureBuilderConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('// Simulates an asynchronous API network request');
    buffer.writeln('Future<String> _fetchRemoteData() async {');
    buffer.writeln('  await Future.delayed(const Duration(seconds: ${state.delaySeconds}));');
    if (state.shouldFail) {
      buffer.writeln('  throw Exception(\'Failed to retrieve data from service.\');');
    } else {
      buffer.writeln('  return \'Connection successful. Server data loaded.\';');
    }
    buffer.writeln('}');
    buffer.writeln('');
    buffer.writeln('// In build method:');
    buffer.writeln('FutureBuilder<String>(');
    buffer.writeln('  future: _fetchRemoteData(),');
    if (state.useInitialData) {
      buffer.writeln('  initialData: \'Placeholder Initial Data\',');
    }
    buffer.writeln('  builder: (BuildContext context, AsyncSnapshot<String> snapshot) {');
    buffer.writeln('    if (snapshot.connectionState == ConnectionState.waiting) {');
    buffer.writeln('      return const CircularProgressIndicator();');
    buffer.writeln('    } else if (snapshot.hasError) {');
    buffer.writeln('      return Text(\'Error: \${snapshot.error}\');');
    buffer.writeln('    } else if (snapshot.hasData) {');
    buffer.writeln('      return Text(\'Data: \${snapshot.data}\');');
    buffer.writeln('    }');
    buffer.writeln('    return const Text(\'No future execution started yet.\');');
    buffer.writeln('  },');
    buffer.writeln(')');
    return buffer.toString();
  }
}
