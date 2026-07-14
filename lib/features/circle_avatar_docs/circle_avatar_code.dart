import 'package:flutter/material.dart';
import 'bloc/circle_avatar_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class CircleAvatarCodeGenerator {
  static String generate(CircleAvatarConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('CircleAvatar(');

    if (state.radius != 60.0) {
      buffer.writeln('  radius: ${state.radius.toStringAsFixed(1)},');
    }
    if (state.backgroundColor != Colors.blue) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor)},');
    }
    if (state.foregroundColor != Colors.white) {
      buffer.writeln('  foregroundColor: ${CodeGenUtils.colorToString(state.foregroundColor)},');
    }
    if (state.useImage && state.imageUrl.isNotEmpty) {
      buffer.writeln('  backgroundImage: const NetworkImage(\'${state.imageUrl}\'),');
    }

    if (state.childType == 'Text' && state.childText.isNotEmpty) {
      buffer.writeln('  child: const Text(\'${state.childText}\'),');
    } else if (state.childType == 'Icon') {
      String iconName = 'Icons.person';
      if (state.childIcon == Icons.star) iconName = 'Icons.star';
      if (state.childIcon == Icons.home) iconName = 'Icons.home';
      if (state.childIcon == Icons.favorite) iconName = 'Icons.favorite';
      if (state.childIcon == Icons.settings) iconName = 'Icons.settings';
      buffer.writeln('  child: const Icon($iconName),');
    }

    buffer.write(')');
    return buffer.toString();
  }
}
