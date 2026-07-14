import 'package:flutter/material.dart';
import '../../../core/constants/widget_categories.dart';
import '../../../core/models/widget_entry.dart';
import '../catalog_helper.dart';

import '../../drawer_docs/bloc/drawer_bloc.dart';
import '../../drawer_docs/drawer_preview.dart';
import '../../drawer_docs/drawer_properties.dart';
import '../../drawer_docs/drawer_code.dart';

import '../../navigation_bar_docs/bloc/navigation_bar_bloc.dart';
import '../../navigation_bar_docs/navigation_bar_preview.dart';
import '../../navigation_bar_docs/navigation_bar_properties.dart';
import '../../navigation_bar_docs/navigation_bar_code.dart';

import '../../navigation_rail_docs/bloc/navigation_rail_bloc.dart';
import '../../navigation_rail_docs/navigation_rail_preview.dart';
import '../../navigation_rail_docs/navigation_rail_properties.dart';
import '../../navigation_rail_docs/navigation_rail_code.dart';

import '../../tab_bar_docs/bloc/tab_bar_bloc.dart';
import '../../tab_bar_docs/tab_bar_preview.dart';
import '../../tab_bar_docs/tab_bar_properties.dart';
import '../../tab_bar_docs/tab_bar_code.dart';

import '../../app_bar_docs/bloc/app_bar_bloc.dart';
import '../../app_bar_docs/app_bar_preview.dart';
import '../../app_bar_docs/app_bar_properties.dart';
import '../../app_bar_docs/app_bar_code.dart';

import '../../popup_menu_button_docs/bloc/popup_menu_button_bloc.dart';
import '../../popup_menu_button_docs/popup_menu_button_preview.dart';
import '../../popup_menu_button_docs/popup_menu_button_properties.dart';
import '../../popup_menu_button_docs/popup_menu_button_code.dart';

import '../../bottom_app_bar_docs/bloc/bottom_app_bar_bloc.dart';
import '../../bottom_app_bar_docs/bottom_app_bar_preview.dart';
import '../../bottom_app_bar_docs/bottom_app_bar_properties.dart';
import '../../bottom_app_bar_docs/bottom_app_bar_code.dart';

import '../../navigation_drawer_docs/bloc/navigation_drawer_bloc.dart';
import '../../navigation_drawer_docs/navigation_drawer_preview.dart';
import '../../navigation_drawer_docs/navigation_drawer_properties.dart';
import '../../navigation_drawer_docs/navigation_drawer_code.dart';

final List<WidgetEntry> navigationWidgets = [
  WidgetEntry(
    name: 'Drawer',
    description: 'A Material Design panel that slides in horizontally from the edge of a Scaffold to show navigation links.',
    category: WidgetCategory.navigation,
    routeName: 'drawer',
    icon: Icons.menu,
    createBloc: () => DrawerConfigBloc(),
    buildPreview: () => const DrawerPreview(),
    buildProperties: () => const DrawerProperties(),
    generateCode: (bloc) => DrawerCodeGenerator.generate(
      (bloc as DrawerConfigBloc).state,
    ),
    documentation: 'assets/docs/drawer.md',
    buildProvider: provider<DrawerConfigBloc>((b) => b as DrawerConfigBloc),
  ),
  WidgetEntry(
    name: 'NavigationBar',
    description: 'A Material Design 3 bottom navigation bar for switching between primary destinations.',
    category: WidgetCategory.navigation,
    routeName: 'navigation-bar',
    icon: Icons.space_bar,
    createBloc: () => NavigationBarConfigBloc(),
    buildPreview: () => const NavigationBarPreview(),
    buildProperties: () => const NavigationBarProperties(),
    generateCode: (bloc) => NavigationBarCodeGenerator.generate(
      (bloc as NavigationBarConfigBloc).state,
    ),
    documentation: 'assets/docs/navigation_bar.md',
    buildProvider: provider<NavigationBarConfigBloc>((b) => b as NavigationBarConfigBloc),
  ),
  WidgetEntry(
    name: 'NavigationRail',
    description: 'A Material Design widget displayed on the side of an app for navigation.',
    category: WidgetCategory.navigation,
    routeName: 'navigation-rail',
    icon: Icons.menu_open,
    createBloc: () => NavigationRailConfigBloc(),
    buildPreview: () => const NavigationRailPreview(),
    buildProperties: () => const NavigationRailProperties(),
    generateCode: (bloc) => NavigationRailCodeGenerator.generate(
      (bloc as NavigationRailConfigBloc).state,
    ),
    documentation: 'assets/docs/navigation_rail.md',
    buildProvider: provider<NavigationRailConfigBloc>((b) => b as NavigationRailConfigBloc),
  ),
  WidgetEntry(
    name: 'TabBar',
    description: 'A Material Design tab bar that displays a horizontal row of tabs.',
    category: WidgetCategory.navigation,
    routeName: 'tab-bar',
    icon: Icons.tab,
    createBloc: () => TabBarConfigBloc(),
    buildPreview: () => const TabBarPreview(),
    buildProperties: () => const TabBarProperties(),
    generateCode: (bloc) => TabBarCodeGenerator.generate(
      (bloc as TabBarConfigBloc).state,
    ),
    documentation: 'assets/docs/tab_bar.md',
    buildProvider: provider<TabBarConfigBloc>((b) => b as TabBarConfigBloc),
  ),
  WidgetEntry(
    name: 'AppBar',
    description: 'A Material Design app bar that consists of a toolbar and potentially other widgets.',
    category: WidgetCategory.navigation,
    routeName: 'app-bar',
    icon: Icons.menu_open,
    createBloc: () => AppBarConfigBloc(),
    buildPreview: () => const AppBarPreview(),
    buildProperties: () => const AppBarProperties(),
    generateCode: (bloc) => AppBarCodeGenerator.generate(
      (bloc as AppBarConfigBloc).state,
    ),
    documentation: 'assets/docs/app_bar.md',
    buildProvider: provider<AppBarConfigBloc>((b) => b as AppBarConfigBloc),
  ),
  WidgetEntry(
    name: 'PopupMenuButton',
    description: 'Displays a menu when pressed and calls select when the menu is dismissed because an item was selected.',
    category: WidgetCategory.navigation,
    routeName: 'popup-menu-button',
    icon: Icons.more_vert,
    createBloc: () => PopupMenuButtonConfigBloc(),
    buildPreview: () => const PopupMenuButtonPreview(),
    buildProperties: () => const PopupMenuButtonProperties(),
    generateCode: (bloc) => PopupMenuButtonCodeGenerator.generate(
      (bloc as PopupMenuButtonConfigBloc).state,
    ),
    documentation: 'assets/docs/popup_menu_button.md',
    buildProvider: provider<PopupMenuButtonConfigBloc>((b) => b as PopupMenuButtonConfigBloc),
  ),
  WidgetEntry(
    name: 'BottomAppBar',
    description: 'A container that is typically positioned at the bottom of a Scaffold.',
    category: WidgetCategory.navigation,
    routeName: 'bottom-app-bar',
    icon: Icons.border_bottom,
    createBloc: () => BottomAppBarConfigBloc(),
    buildPreview: () => const BottomAppBarPreview(),
    buildProperties: () => const BottomAppBarProperties(),
    generateCode: (bloc) => BottomAppBarCodeGenerator.generate(
      (bloc as BottomAppBarConfigBloc).state,
    ),
    documentation: 'assets/docs/bottom_app_bar.md',
    buildProvider: provider<BottomAppBarConfigBloc>((b) => b as BottomAppBarConfigBloc),
  ),
  WidgetEntry(
    name: 'NavigationDrawer',
    description: 'A Material Design navigation drawer widget.',
    category: WidgetCategory.navigation,
    routeName: 'navigation-drawer',
    icon: Icons.view_sidebar_rounded,
    createBloc: () => NavigationDrawerConfigBloc(),
    buildPreview: () => const NavigationDrawerPreview(),
    buildProperties: () => const NavigationDrawerProperties(),
    generateCode: (bloc) => NavigationDrawerCodeGenerator.generate(
      (bloc as NavigationDrawerConfigBloc).state,
    ),
    documentation: 'assets/docs/navigation_drawer.md',
    buildProvider: provider<NavigationDrawerConfigBloc>((b) => b as NavigationDrawerConfigBloc),
  ),
];
