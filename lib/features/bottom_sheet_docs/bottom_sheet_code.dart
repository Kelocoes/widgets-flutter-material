import '../../shared/utils/code_gen_utils.dart';
import 'bloc/bottom_sheet_state.dart';

class BottomSheetCodeGenerator {
  static String generate(BottomSheetConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('showModalBottomSheet(');
    buffer.writeln('  context: context,');
    
    if (!state.enableDrag) {
      buffer.writeln('  enableDrag: false,');
    }
    if (!state.isDismissible) {
      buffer.writeln('  isDismissible: false,');
    }
    if (!state.showDragHandle) {
      buffer.writeln('  showDragHandle: false,');
    }
    if (state.useSafeArea) {
      buffer.writeln('  useSafeArea: true,');
    }
    if (state.backgroundColor != null) {
      buffer.writeln('  backgroundColor: ${CodeGenUtils.colorToString(state.backgroundColor!)},');
    }
    if (state.elevation != 1.0) {
      buffer.writeln('  elevation: ${state.elevation.toStringAsFixed(1)},');
    }
    
    buffer.writeln('  builder: (BuildContext context) {');
    buffer.writeln('    return SizedBox(');
    buffer.writeln('      height: 200,');
    buffer.writeln('      child: Center(');
    buffer.writeln('        child: Column(');
    buffer.writeln('          mainAxisAlignment: MainAxisAlignment.center,');
    buffer.writeln('          mainAxisSize: MainAxisSize.min,');
    buffer.writeln('          children: <Widget>[');
    buffer.writeln('            const Text(\'Modal Bottom Sheet\'),');
    buffer.writeln('            ElevatedButton(');
    buffer.writeln('              child: const Text(\'Close Bottom Sheet\'),');
    buffer.writeln('              onPressed: () => Navigator.pop(context),');
    buffer.writeln('            ),');
    buffer.writeln('          ],');
    buffer.writeln('        ),');
    buffer.writeln('      ),');
    buffer.writeln('    );');
    buffer.writeln('  },');
    buffer.writeln(');');
    return buffer.toString();
  }
}
