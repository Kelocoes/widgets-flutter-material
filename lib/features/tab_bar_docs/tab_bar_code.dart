import 'package:flutter/material.dart';
import 'bloc/tab_bar_state.dart';
import '../../shared/utils/code_gen_utils.dart';

class TabBarCodeGenerator {
  static String generate(TabBarConfigState state) {
    final buffer = StringBuffer();
    buffer.writeln('TabBar(');

    if (state.isScrollable) {
      buffer.writeln('  isScrollable: true,');
    }
    if (state.indicatorWeight != 2.0) {
      buffer.writeln('  indicatorWeight: ${state.indicatorWeight.toStringAsFixed(1)},');
    }
    if (state.indicatorSize != TabBarIndicatorSize.tab) {
      buffer.writeln('  indicatorSize: TabBarIndicatorSize.${state.indicatorSize.name},');
    }
    if (state.indicatorColor != null) {
      buffer.writeln('  indicatorColor: ${CodeGenUtils.colorToString(state.indicatorColor!)},');
    }
    if (state.labelColor != null) {
      buffer.writeln('  labelColor: ${CodeGenUtils.colorToString(state.labelColor!)},');
    }
    if (state.unselectedLabelColor != null) {
      buffer.writeln('  unselectedLabelColor: ${CodeGenUtils.colorToString(state.unselectedLabelColor!)},');
    }
    if (state.dividerColor != null) {
      buffer.writeln('  dividerColor: ${CodeGenUtils.colorToString(state.dividerColor!)},');
    }
    if (state.dividerHeight != null) {
      buffer.writeln('  dividerHeight: ${state.dividerHeight!.toStringAsFixed(1)},');
    }
    if (state.tabAlignment != null) {
      buffer.writeln('  tabAlignment: TabAlignment.${state.tabAlignment!.name},');
    }

    buffer.writeln('  tabs: const [');
    buffer.writeln('    Tab(text: \'Home\', icon: Icon(Icons.home)),');
    buffer.writeln('    Tab(text: \'Explore\', icon: Icon(Icons.explore)),');
    buffer.writeln('    Tab(text: \'Profile\', icon: Icon(Icons.person)),');
    buffer.writeln('  ],');

    buffer.write(')');
    return buffer.toString();
  }
}
