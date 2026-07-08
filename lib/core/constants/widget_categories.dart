import 'package:flutter/material.dart';

enum WidgetCategory {
  layout(label: 'Layout', icon: Icons.grid_view),
  input(label: 'Input', icon: Icons.touch_app),
  display(label: 'Display', icon: Icons.text_fields),
  navigation(label: 'Navigation', icon: Icons.menu),
  feedback(label: 'Feedback', icon: Icons.notifications);

  final String label;
  final IconData icon;
  const WidgetCategory({required this.label, required this.icon});
}
