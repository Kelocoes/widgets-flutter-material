import 'bloc/padding_state.dart';

class PaddingCodeGenerator {
  static String generate(PaddingConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('Padding(');

    if (state.paddingType == 'all') {
      buffer.writeln('  padding: const EdgeInsets.all(${state.paddingAll.toStringAsFixed(0)}),');
    } else if (state.paddingType == 'symmetric') {
      final horizontalVal = state.paddingHorizontal.toStringAsFixed(0);
      final verticalVal = state.paddingVertical.toStringAsFixed(0);
      if (state.paddingHorizontal != 0 && state.paddingVertical != 0) {
        buffer.writeln('  padding: const EdgeInsets.symmetric(');
        buffer.writeln('    horizontal: $horizontalVal,');
        buffer.writeln('    vertical: $verticalVal,');
        buffer.writeln('  ),');
      } else if (state.paddingHorizontal != 0) {
        buffer.writeln('  padding: const EdgeInsets.symmetric(horizontal: $horizontalVal),');
      } else if (state.paddingVertical != 0) {
        buffer.writeln('  padding: const EdgeInsets.symmetric(vertical: $verticalVal),');
      } else {
        buffer.writeln('  padding: EdgeInsets.zero,');
      }
    } else if (state.paddingType == 'only') {
      final parts = <String>[];
      if (state.paddingLeft != 0) parts.add('left: ${state.paddingLeft.toStringAsFixed(0)}');
      if (state.paddingTop != 0) parts.add('top: ${state.paddingTop.toStringAsFixed(0)}');
      if (state.paddingRight != 0) parts.add('right: ${state.paddingRight.toStringAsFixed(0)}');
      if (state.paddingBottom != 0) parts.add('bottom: ${state.paddingBottom.toStringAsFixed(0)}');

      if (parts.isEmpty) {
        buffer.writeln('  padding: EdgeInsets.zero,');
      } else {
        buffer.writeln('  padding: const EdgeInsets.only(');
        for (final part in parts) {
          buffer.writeln('    $part,');
        }
        buffer.writeln('  ),');
      }
    }

    buffer.writeln('  child: const Placeholder(), // Replace with your child widget');
    buffer.write(')');
    return buffer.toString();
  }
}
