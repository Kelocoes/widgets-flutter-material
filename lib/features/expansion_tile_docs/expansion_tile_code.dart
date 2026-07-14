import 'bloc/expansion_tile_state.dart';
import '../../shared/utils/code_gen_utils.dart';
import 'package:flutter/material.dart';

class ExpansionTileCodeGenerator {
  static String generate(ExpansionTileConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('ExpansionTile(');

    buffer.writeln('  title: Text(\'${state.title}\'),');
    if (state.subtitle.isNotEmpty) {
      buffer.writeln('  subtitle: Text(\'${state.subtitle}\'),');
    }
    if (state.initiallyExpanded) {
      buffer.writeln('  initiallyExpanded: true,');
    }
    if (state.tilePadding != 16.0) {
      buffer.writeln('  tilePadding: EdgeInsets.all(${state.tilePadding.toStringAsFixed(1)}),');
    }
    if (state.childrenPadding != 16.0) {
      buffer.writeln('  childrenPadding: EdgeInsets.all(${state.childrenPadding.toStringAsFixed(1)}),');
    }
    if (state.controlAffinity != ListTileControlAffinity.trailing) {
      buffer.writeln('  controlAffinity: ${state.controlAffinity},');
    }
    if (state.backgroundColor != Colors.transparent) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor)},');
    }
    if (state.collapsedBackgroundColor != Colors.transparent) {
      buffer.writeln('  collapsedBackgroundColor: ${CodeGenUtils.colorToString(state.collapsedBackgroundColor)},');
    }
    if (state.textColor != Colors.blue) {
      buffer.writeln('  textColor: ${CodeGenUtils.colorToString(state.textColor)},');
    }
    if (state.collapsedTextColor != Colors.white) {
      buffer.writeln('  collapsedTextColor: ${CodeGenUtils.colorToString(state.collapsedTextColor)},');
    }
    if (state.iconColor != Colors.blue) {
      buffer.writeln('  iconColor: ${CodeGenUtils.colorToString(state.iconColor)},');
    }
    if (state.collapsedIconColor != Colors.white) {
      buffer.writeln('  collapsedIconColor: ${CodeGenUtils.colorToString(state.collapsedIconColor)},');
    }

    buffer.writeln('  children: const [');
    buffer.writeln('    ListTile(title: Text(\'Expanded content item 1\')),');
    buffer.writeln('    ListTile(title: Text(\'Expanded content item 2\')),');
    buffer.writeln('  ],');

    buffer.write(')');
    return buffer.toString();
  }
}