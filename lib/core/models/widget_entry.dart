import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../constants/widget_categories.dart';

class WidgetEntry {
  final String name;
  final String description;
  final WidgetCategory category;
  final String routeName;
  final IconData icon;
  final Bloc Function() createBloc;
  final Widget Function() buildPreview;
  final Widget Function() buildProperties;
  final String Function(Bloc bloc) generateCode;
  final String documentation;
  final Widget Function(Bloc bloc, Widget child) buildProvider;

  const WidgetEntry({
    required this.name,
    required this.description,
    required this.category,
    required this.routeName,
    required this.icon,
    required this.createBloc,
    required this.buildPreview,
    required this.buildProperties,
    required this.generateCode,
    required this.documentation,
    required this.buildProvider,
  });
}
