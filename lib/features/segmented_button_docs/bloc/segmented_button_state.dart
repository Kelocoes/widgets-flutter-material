import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SegmentedButtonConfigState extends Equatable {
  final Set<String> selected;
  final bool multiSelectionEnabled;
  final bool emptySelectionAllowed;
  final bool showSelectedIcon;
  final bool isEnabled;
  final bool hasIcons;
  final bool hasLabels;
  final Color selectedBackgroundColor;
  final Color selectedForegroundColor;

  const SegmentedButtonConfigState({
    this.selected = const {'day'},
    this.multiSelectionEnabled = false,
    this.emptySelectionAllowed = false,
    this.showSelectedIcon = true,
    this.isEnabled = true,
    this.hasIcons = true,
    this.hasLabels = true,
    this.selectedBackgroundColor = const Color(0xFFE8DEF8),
    this.selectedForegroundColor = const Color(0xFF21005D),
  });

  SegmentedButtonConfigState copyWith({
    Set<String>? selected,
    bool? multiSelectionEnabled,
    bool? emptySelectionAllowed,
    bool? showSelectedIcon,
    bool? isEnabled,
    bool? hasIcons,
    bool? hasLabels,
    Color? selectedBackgroundColor,
    Color? selectedForegroundColor,
  }) {
    return SegmentedButtonConfigState(
      selected: selected ?? this.selected,
      multiSelectionEnabled: multiSelectionEnabled ?? this.multiSelectionEnabled,
      emptySelectionAllowed: emptySelectionAllowed ?? this.emptySelectionAllowed,
      showSelectedIcon: showSelectedIcon ?? this.showSelectedIcon,
      isEnabled: isEnabled ?? this.isEnabled,
      hasIcons: hasIcons ?? this.hasIcons,
      hasLabels: hasLabels ?? this.hasLabels,
      selectedBackgroundColor: selectedBackgroundColor ?? this.selectedBackgroundColor,
      selectedForegroundColor: selectedForegroundColor ?? this.selectedForegroundColor,
    );
  }

  @override
  List<Object?> get props => [
        selected,
        multiSelectionEnabled,
        emptySelectionAllowed,
        showSelectedIcon,
        isEnabled,
        hasIcons,
        hasLabels,
        selectedBackgroundColor,
        selectedForegroundColor,
      ];
}
