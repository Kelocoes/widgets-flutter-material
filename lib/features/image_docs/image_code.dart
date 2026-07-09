import 'package:flutter/material.dart';
import 'bloc/image_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class ImageCodeGenerator {
  static String generate(ImageConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Image.network(');
    buffer.writeln("  '${state.imageUrl}',");

    if (state.width != 250.0) {
      buffer.writeln('  width: ${state.width.toStringAsFixed(1)},');
    }
    if (state.height != 250.0) {
      buffer.writeln('  height: ${state.height.toStringAsFixed(1)},');
    }
    if (state.fit != BoxFit.cover) {
      buffer.writeln('  fit: BoxFit.${state.fit.name},');
    }
    if (state.alignment != Alignment.center) {
      buffer.writeln('  alignment: ${CodeGenUtils.alignmentToString(state.alignment)},');
    }
    if (state.repeat != ImageRepeat.noRepeat) {
      buffer.writeln('  repeat: ImageRepeat.${state.repeat.name},');
    }

    buffer.write(')');
    return buffer.toString();
  }
}
