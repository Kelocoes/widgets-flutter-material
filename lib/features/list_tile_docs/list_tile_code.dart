import 'package:flutter/material.dart';
import 'bloc/list_tile_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class ListTileCodeGenerator {
  static String generate(ListTileConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('ListTile(');

    buffer.writeln('  leading: const Icon(Icons.person),');
    buffer.writeln('  title: const Text(\'Jane Doe\'),');
    if (state.isThreeLine) {
      buffer.writeln('  subtitle: const Text(\'Senior Software Engineer\\nDepartment of Mobile Platform\'),');
    } else {
      buffer.writeln('  subtitle: const Text(\'Senior Software Engineer\'),');
    }
    buffer.writeln('  trailing: const Icon(Icons.arrow_forward_ios, size: 16),');

    if (state.isThreeLine) {
      buffer.writeln('  isThreeLine: true,');
    }
    if (state.dense) {
      buffer.writeln('  dense: true,');
    }
    if (!state.enabled) {
      buffer.writeln('  enabled: false,');
    }
    if (state.selected) {
      buffer.writeln('  selected: true,');
    }
    if (state.tileColor != Colors.transparent) {
      buffer.writeln('  tileColor: ${CodeGenUtils.colorToString(state.tileColor)},');
    }
    if (state.selectedTileColor != Colors.transparent) {
      buffer.writeln('  selectedTileColor: ${CodeGenUtils.colorToString(state.selectedTileColor)},');
    }
    if (state.textColor != const Color(0xDD000000) && state.textColor != Colors.black87) {
      buffer.writeln('  textColor: ${CodeGenUtils.colorToString(state.textColor)},');
    }
    if (state.iconColor != Colors.grey) {
      buffer.writeln('  iconColor: ${CodeGenUtils.colorToString(state.iconColor)},');
    }
    if (state.selectedColor != Colors.blue) {
      buffer.writeln('  selectedColor: ${CodeGenUtils.colorToString(state.selectedColor)},');
    }
    if (state.horizontalTitleGap != 16.0) {
      buffer.writeln('  horizontalTitleGap: ${state.horizontalTitleGap.toStringAsFixed(1)},');
    }
    if (state.minVerticalPadding != 4.0) {
      buffer.writeln('  minVerticalPadding: ${state.minVerticalPadding.toStringAsFixed(1)},');
    }
    if (state.minLeadingWidth != 40.0) {
      buffer.writeln('  minLeadingWidth: ${state.minLeadingWidth.toStringAsFixed(1)},');
    }
    if (state.titleAlignment != ListTileTitleAlignment.threeLine) {
      buffer.writeln('  titleAlignment: ${state.titleAlignment},');
    }
    if (state.borderRadius != 0.0) {
      buffer.writeln('  shape: RoundedRectangleBorder(');
      buffer.writeln('    borderRadius: BorderRadius.circular(${state.borderRadius.toStringAsFixed(0)}),');
      buffer.writeln('  ),');
    }
    buffer.writeln('  onTap: () {},');

    buffer.write(')');
    return buffer.toString();
  }
}
