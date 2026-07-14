import 'package:flutter/material.dart';
import '../../../core/constants/widget_categories.dart';
import '../../../core/models/widget_entry.dart';
import '../catalog_helper.dart';

import '../../snack_bar_docs/bloc/snack_bar_bloc.dart';
import '../../snack_bar_docs/snack_bar_preview.dart';
import '../../snack_bar_docs/snack_bar_properties.dart';
import '../../snack_bar_docs/snack_bar_code.dart';

import '../../alert_dialog_docs/bloc/alert_dialog_bloc.dart';
import '../../alert_dialog_docs/alert_dialog_preview.dart';
import '../../alert_dialog_docs/alert_dialog_properties.dart';
import '../../alert_dialog_docs/alert_dialog_code.dart';

import '../../tooltip_docs/bloc/tooltip_bloc.dart';
import '../../tooltip_docs/tooltip_preview.dart';
import '../../tooltip_docs/tooltip_properties.dart';
import '../../tooltip_docs/tooltip_code.dart';

import '../../circular_progress_indicator_docs/bloc/circular_progress_indicator_bloc.dart';
import '../../circular_progress_indicator_docs/circular_progress_indicator_preview.dart';
import '../../circular_progress_indicator_docs/circular_progress_indicator_properties.dart';
import '../../circular_progress_indicator_docs/circular_progress_indicator_code.dart';

import '../../linear_progress_indicator_docs/bloc/linear_progress_indicator_bloc.dart';
import '../../linear_progress_indicator_docs/linear_progress_indicator_preview.dart';
import '../../linear_progress_indicator_docs/linear_progress_indicator_properties.dart';
import '../../linear_progress_indicator_docs/linear_progress_indicator_code.dart';

import '../../bottom_sheet_docs/bloc/bottom_sheet_bloc.dart';
import '../../bottom_sheet_docs/bottom_sheet_preview.dart';
import '../../bottom_sheet_docs/bottom_sheet_properties.dart';
import '../../bottom_sheet_docs/bottom_sheet_code.dart';

import '../../stepper_docs/bloc/stepper_bloc.dart';
import '../../stepper_docs/stepper_preview.dart';
import '../../stepper_docs/stepper_properties.dart';
import '../../stepper_docs/stepper_code.dart';

import '../../simple_dialog_docs/bloc/simple_dialog_bloc.dart';
import '../../simple_dialog_docs/simple_dialog_preview.dart';
import '../../simple_dialog_docs/simple_dialog_properties.dart';
import '../../simple_dialog_docs/simple_dialog_code.dart';

import '../../refresh_indicator_docs/bloc/refresh_indicator_bloc.dart';
import '../../refresh_indicator_docs/refresh_indicator_preview.dart';
import '../../refresh_indicator_docs/refresh_indicator_properties.dart';
import '../../refresh_indicator_docs/refresh_indicator_code.dart';

import '../../draggable_docs/bloc/draggable_bloc.dart';
import '../../draggable_docs/draggable_preview.dart';
import '../../draggable_docs/draggable_properties.dart';
import '../../draggable_docs/draggable_code.dart';

import '../../future_builder_docs/bloc/future_builder_bloc.dart';
import '../../future_builder_docs/future_builder_preview.dart';
import '../../future_builder_docs/future_builder_properties.dart';
import '../../future_builder_docs/future_builder_code.dart';

final List<WidgetEntry> feedbackWidgets = [
  WidgetEntry(
    name: 'SnackBar',
    description: 'A temporary message that snackbars at the bottom of the screen.',
    category: WidgetCategory.feedback,
    routeName: 'snack-bar',
    icon: Icons.info_outline,
    createBloc: () => SnackBarConfigBloc(),
    buildPreview: () => const SnackBarPreview(),
    buildProperties: () => const SnackBarProperties(),
    generateCode: (bloc) => SnackBarCodeGenerator.generate(
      (bloc as SnackBarConfigBloc).state,
    ),
    documentation: 'assets/docs/snack_bar.md',
    buildProvider: provider<SnackBarConfigBloc>((b) => b as SnackBarConfigBloc),
  ),
  WidgetEntry(
    name: 'AlertDialog',
    description: 'A dialog that alerts the user with an urgent message and actions.',
    category: WidgetCategory.feedback,
    routeName: 'alert-dialog',
    icon: Icons.warning_amber_outlined,
    createBloc: () => AlertDialogConfigBloc(),
    buildPreview: () => const AlertDialogPreview(),
    buildProperties: () => const AlertDialogProperties(),
    generateCode: (bloc) => AlertDialogCodeGenerator.generate(
      (bloc as AlertDialogConfigBloc).state,
    ),
    documentation: 'assets/docs/alert_dialog.md',
    buildProvider: provider<AlertDialogConfigBloc>((b) => b as AlertDialogConfigBloc),
  ),
  WidgetEntry(
    name: 'Tooltip',
    description: 'A Material Design tooltip widget that displays informational text on hover, long-press, or tap.',
    category: WidgetCategory.feedback,
    routeName: 'tooltip',
    icon: Icons.info,
    createBloc: () => TooltipConfigBloc(),
    buildPreview: () => const TooltipPreview(),
    buildProperties: () => const TooltipProperties(),
    generateCode: (bloc) => TooltipCodeGenerator.generate(
      (bloc as TooltipConfigBloc).state,
    ),
    documentation: 'assets/docs/tooltip.md',
    buildProvider: provider<TooltipConfigBloc>((b) => b as TooltipConfigBloc),
  ),
  WidgetEntry(
    name: 'CircularProgressIndicator',
    description: 'A Material Design circular progress indicator, which spins to indicate that the application is busy.',
    category: WidgetCategory.feedback,
    routeName: 'circular-progress-indicator',
    icon: Icons.refresh,
    createBloc: () => CircularProgressIndicatorConfigBloc(),
    buildPreview: () => const CircularProgressIndicatorPreview(),
    buildProperties: () => const CircularProgressIndicatorProperties(),
    generateCode: (bloc) => CircularProgressIndicatorCodeGenerator.generate(
      (bloc as CircularProgressIndicatorConfigBloc).state,
    ),
    documentation: 'assets/docs/circular_progress_indicator.md',
    buildProvider: provider<CircularProgressIndicatorConfigBloc>((b) => b as CircularProgressIndicatorConfigBloc),
  ),
  WidgetEntry(
    name: 'LinearProgressIndicator',
    description: 'A Material Design linear progress indicator, also known as a progress bar.',
    category: WidgetCategory.feedback,
    routeName: 'linear-progress-indicator',
    icon: Icons.horizontal_rule,
    createBloc: () => LinearProgressIndicatorConfigBloc(),
    buildPreview: () => const LinearProgressIndicatorPreview(),
    buildProperties: () => const LinearProgressIndicatorProperties(),
    generateCode: (bloc) => LinearProgressIndicatorCodeGenerator.generate(
      (bloc as LinearProgressIndicatorConfigBloc).state,
    ),
    documentation: 'assets/docs/linear_progress_indicator.md',
    buildProvider: provider<LinearProgressIndicatorConfigBloc>((b) => b as LinearProgressIndicatorConfigBloc),
  ),
  WidgetEntry(
    name: 'BottomSheet',
    description: 'A Material Design bottom sheet that slides up from the bottom of the screen.',
    category: WidgetCategory.feedback,
    routeName: 'bottom-sheet',
    icon: Icons.call_to_action,
    createBloc: () => BottomSheetConfigBloc(),
    buildPreview: () => const BottomSheetPreview(),
    buildProperties: () => const BottomSheetProperties(),
    generateCode: (bloc) => BottomSheetCodeGenerator.generate(
      (bloc as BottomSheetConfigBloc).state,
    ),
    documentation: 'assets/docs/bottom_sheet.md',
    buildProvider: provider<BottomSheetConfigBloc>((b) => b as BottomSheetConfigBloc),
  ),
  WidgetEntry(
    name: 'Stepper',
    description: 'A Material Design stepper widget that displays progress through a sequence of steps.',
    category: WidgetCategory.feedback,
    routeName: 'stepper',
    icon: Icons.format_list_numbered,
    createBloc: () => StepperConfigBloc(),
    buildPreview: () => const StepperPreview(),
    buildProperties: () => const StepperProperties(),
    generateCode: (bloc) => StepperCodeGenerator.generate(
      (bloc as StepperConfigBloc).state,
    ),
    documentation: 'assets/docs/stepper.md',
    buildProvider: provider<StepperConfigBloc>((b) => b as StepperConfigBloc),
  ),
  WidgetEntry(
    name: 'SimpleDialog',
    description: 'A simple Material Design dialog.',
    category: WidgetCategory.feedback,
    routeName: 'simple-dialog',
    icon: Icons.picture_in_picture_alt,
    createBloc: () => SimpleDialogConfigBloc(),
    buildPreview: () => const SimpleDialogPreview(),
    buildProperties: () => const SimpleDialogProperties(),
    generateCode: (bloc) => SimpleDialogCodeGenerator.generate(
      (bloc as SimpleDialogConfigBloc).state,
    ),
    documentation: 'assets/docs/simple_dialog.md',
    buildProvider: provider<SimpleDialogConfigBloc>((b) => b as SimpleDialogConfigBloc),
  ),
  WidgetEntry(
    name: 'RefreshIndicator',
    description: 'A Material Design widget that supports "pull-to-refresh" interactions.',
    category: WidgetCategory.feedback,
    routeName: 'refresh-indicator',
    icon: Icons.refresh_sharp,
    createBloc: () => RefreshIndicatorConfigBloc(),
    buildPreview: () => const RefreshIndicatorPreview(),
    buildProperties: () => const RefreshIndicatorProperties(),
    generateCode: (bloc) => RefreshIndicatorCodeGenerator.generate(
      (bloc as RefreshIndicatorConfigBloc).state,
    ),
    documentation: 'assets/docs/refresh_indicator.md',
    buildProvider: provider<RefreshIndicatorConfigBloc>((b) => b as RefreshIndicatorConfigBloc),
  ),
  WidgetEntry(
    name: 'Draggable',
    description: 'A widget that can be dragged from its original position.',
    category: WidgetCategory.feedback,
    routeName: 'draggable',
    icon: Icons.back_hand_sharp,
    createBloc: () => DraggableConfigBloc(),
    buildPreview: () => const DraggablePreview(),
    buildProperties: () => const DraggableProperties(),
    generateCode: (bloc) => DraggableCodeGenerator.generate(
      (bloc as DraggableConfigBloc).state,
    ),
    documentation: 'assets/docs/draggable.md',
    buildProvider: provider<DraggableConfigBloc>((b) => b as DraggableConfigBloc),
  ),
  WidgetEntry(
    name: 'FutureBuilder',
    description: 'A widget that builds itself based on the latest snapshot of interaction with a Future.',
    category: WidgetCategory.feedback,
    routeName: 'future-builder',
    icon: Icons.hourglass_empty_sharp,
    createBloc: () => FutureBuilderConfigBloc(),
    buildPreview: () => const FutureBuilderPreview(),
    buildProperties: () => const FutureBuilderProperties(),
    generateCode: (bloc) => FutureBuilderCodeGenerator.generate(
      (bloc as FutureBuilderConfigBloc).state,
    ),
    documentation: 'assets/docs/future_builder.md',
    buildProvider: provider<FutureBuilderConfigBloc>((b) => b as FutureBuilderConfigBloc),
  ),
];
