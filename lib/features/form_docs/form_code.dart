import 'bloc/form_state.dart';
import 'package:flutter/material.dart';

class FormCodeGenerator {
  static String generate(FormConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('// Example combining Form and TextFormField widgets');
    buffer.writeln('final GlobalKey<FormState> _formKey = GlobalKey<FormState>();');
    buffer.writeln('');
    buffer.writeln('Form(');
    buffer.writeln('  key: _formKey,');
    if (state.autovalidateMode != AutovalidateMode.disabled) {
      buffer.writeln('  autovalidateMode: AutovalidateMode.${state.autovalidateMode.name},');
    }
    buffer.writeln('  child: Column(');
    buffer.writeln('    crossAxisAlignment: CrossAxisAlignment.stretch,');
    buffer.writeln('    children: [');
    buffer.writeln('      TextFormField(');
    if (state.maxLength != null) {
      buffer.writeln('        maxLength: ${state.maxLength},');
    }
    buffer.writeln('        decoration: InputDecoration(');
    buffer.writeln('          labelText: \'Email Address\',');
    if (!state.filled) {
      buffer.writeln('          filled: false,');
    }
    if (!state.outlineBorder) {
      buffer.writeln('          border: UnderlineInputBorder(),');
    } else {
      buffer.writeln('          border: OutlineInputBorder(),');
    }
    buffer.writeln('        ),');
    buffer.writeln('        validator: (value) {');
    buffer.writeln('          if (value == null || value.isEmpty) return \'Please enter your email\';');
    buffer.writeln('          return null;');
    buffer.writeln('        },');
    buffer.writeln('      ),');
    buffer.writeln('      const SizedBox(height: 16),');
    buffer.writeln('      TextFormField(');
    if (state.obscureText) {
      buffer.writeln('        obscureText: true,');
    }
    if (state.maxLength != null) {
      buffer.writeln('        maxLength: ${state.maxLength},');
    }
    buffer.writeln('        decoration: InputDecoration(');
    buffer.writeln('          labelText: \'Password\',');
    if (!state.filled) {
      buffer.writeln('          filled: false,');
    }
    if (!state.outlineBorder) {
      buffer.writeln('          border: UnderlineInputBorder(),');
    } else {
      buffer.writeln('          border: OutlineInputBorder(),');
    }
    buffer.writeln('        ),');
    buffer.writeln('        validator: (value) {');
    buffer.writeln('          if (value == null || value.isEmpty) return \'Please enter your password\';');
    buffer.writeln('          return null;');
    buffer.writeln('        },');
    buffer.writeln('      ),');
    buffer.writeln('      const SizedBox(height: 24),');
    buffer.writeln('      ElevatedButton(');
    buffer.writeln('        onPressed: () {');
    buffer.writeln('          if (_formKey.currentState?.validate() ?? false) {');
    buffer.writeln('            // Process values');
    buffer.writeln('          }');
    buffer.writeln('        },');
    buffer.writeln('        child: const Text(\'Submit\'),');
    buffer.writeln('      ),');
    buffer.writeln('    ],');
    buffer.writeln('  ),');
    buffer.writeln(')');
    return buffer.toString();
  }
}
