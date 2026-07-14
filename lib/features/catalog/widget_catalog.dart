import '../../core/models/widget_entry.dart';
import 'categories/layout_widgets.dart';
import 'categories/input_widgets.dart';
import 'categories/display_widgets.dart';
import 'categories/navigation_widgets.dart';
import 'categories/feedback_widgets.dart';

/// The unified widget catalog.
/// Contains all interactive widgets grouped and modularized by category.
final List<WidgetEntry> widgetCatalog = [
  ...layoutWidgets,
  ...inputWidgets,
  ...displayWidgets,
  ...navigationWidgets,
  ...feedbackWidgets,
];
