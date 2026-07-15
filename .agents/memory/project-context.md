# Project Context - Flutter Design

## What Is This Project?
An interactive Flutter Web application that documents Material Design widgets.
Users can:
- Browse widgets grouped by category in a left sidebar (collapsible)
- See the widget rendered live inside a phone mockup (center panel) with an expandable Markdown documentation footer panel below
- Modify widget properties using controls in the right panel and see generated Dart code concurrently in a split view
- View and copy the generated Dart source code styled in Monokai Sublime dark palette

## Technology Stack
| Technology | Package | Version | Purpose |
|---|---|---|---|
| Framework | Flutter Web | stable channel | Core framework |
| State Management | `flutter_bloc` | ^9.1.1 | BLoC pattern per widget |
| State Equality | `equatable` | ^2.0.7 | Immutable state comparison |
| Routing | `go_router` | ^15.1.2 | URL-based navigation |
| Localizations | `flutter_localizations` | sdk | Flutter's standard translation delegates |
| Syntax Highlighting | `flutter_highlight` | ^0.7.0 | Code display (Monokai Sublime) |
| Color Picker | `flex_color_picker` | ^3.6.2 | Custom Hue/Saturation color wheel dragging canvas |
| Typography | `google_fonts` | ^6.2.1 | Inter (UI) + Roboto Mono (code) |
| Markdown | `flutter_markdown` | ^0.7.3+1 | Renders widget docs footers |

## Architecture Decisions
| Decision | Choice | Rationale |
|---|---|---|
| State management | BLoC (flutter_bloc) | Explicit events/states, scalable, testable |
| Phone mockup | Custom widget | Full visual control, no external dependency |
| Code highlighting | flutter_highlight | Read-only display using Monokai Sublime theme |
| Routing | go_router | URL-based deep-linking |
| Theme | Material 3 Dark | Professional, modern aesthetic |
| Color picker | flex_color_picker | Custom color wheel dragging selector canvas |
| UI Language | English & Spanish | Dynamic translation support using AppLocalizations and LanguageBloc |
| Folder structure | Feature-first | Each widget is self-contained, easy to add new ones |

## Layout Architecture
Three-panel layout (Sidebar is collapsible via Appbar leading button):
```
+------------------+---------------------------+---------------------+
|    Sidebar       |      Center Panel         |    Right Panel      |
|    (280px)       |      (flex: 3)            |    (flex: 2)        |
|    (Collapsible) |                           |                     |
|                  |    Phone Mockup           |  Properties Panel   |
|  Widget list     |    with live preview      |  (Top Half Row)     |
|  grouped by      |    + Layout Align Helper  |                     |
|  category        |  +---------------------+  +---------------------+
|                  |  |  Doc Footer (MD)    |  |  Code Viewer        |
|                  |  |  (Bottom Half Row)  |  |  (Bottom Half Row)  |
+------------------+---------------------------+---------------------+
```

## Project Directory Structure
flutter-design/
├── .agents/                          # Agent configuration
│   ├── AGENTS.md                     # Index file (read first)
│   ├── memory/                       # Persistent knowledge base
│   │   ├── project-context.md        # THIS FILE
│   │   ├── conventions.md            # Code conventions and patterns
│   │   ├── widget-registry.md        # Implemented widgets list
│   │   └── implementation-plan.md    # Full implementation plan
│   └── skills/
│       └── new-widget/
│           └── SKILL.md              # Skill for adding new widgets
├── docs/                             # Human-readable project docs
│   ├── architecture.md
│   └── adding-widgets.md
├── test/
│   └── e2e/                          # Playwright E2E test suite
│       ├── package.json              # @playwright/test dependency
│       ├── playwright.config.js      # Chromium, localhost:8080, screenshots
│       ├── helpers.js                # Shared test utilities
│       ├── navigation.spec.js        # App shell & routing tests
│       ├── container.spec.js         # Container widget tests
│       ├── button.spec.js            # Button widget tests
│       ├── text.spec.js              # Text widget tests
│       ├── icon.spec.js              # Icon widget tests
│       ├── card.spec.js              # Card widget tests
│       ├── switch.spec.js            # Switch widget tests
│       ├── slider.spec.js            # Slider widget tests
│       ├── padding.spec.js           # Padding widget tests
│       ├── row.spec.js               # Row widget tests
│       └── README.md                 # Setup and run instructions
├── web/
│   └── index.html
├── lib/
│   ├── main.dart
│   ├── app/
│   │   ├── app.dart                  # MaterialApp.router
│   │   ├── router.dart               # GoRouter config
│   │   └── theme.dart                # Material 3 dark theme
│   ├── core/
│   │   ├── constants/
│   │   │   └── widget_categories.dart
│   │   └── models/
│   │       └── widget_entry.dart
│   ├── features/
│   │   ├── catalog/
│   │   │   ├── widget_catalog.dart   # Central registry; uses _provider<B>() helper
│   │   │   └── catalog_shell.dart    # Shell (~105 lines); delegates to shared widgets
│   │   └── <widget_name>_docs/       # One per widget
│   │       ├── bloc/
│   │       │   ├── <widget_name>_bloc.dart
│   │       │   ├── <widget_name>_event.dart
│   │       │   └── <widget_name>_state.dart
│   │       ├── <widget_name>_preview.dart
│   │       ├── <widget_name>_properties.dart
│   │       └── <widget_name>_code.dart
│   └── shared/
│       ├── utils/
│       │   └── code_gen_utils.dart   # colorToString, alignmentToString, etc.
│       └── widgets/
│           ├── three_panel_layout.dart
│           ├── phone_mockup.dart
│           ├── code_viewer.dart
│           ├── panel_section.dart    # Titled header + Divider + Expanded child
│           ├── right_panel.dart      # Properties + Generated Code sections
│           ├── docs_drawer.dart      # Documentation side drawer (markdown)
│           ├── widget_not_found.dart # Error page for unknown widget routes
│           ├── sidebar/
│           │   └── navigation_panel.dart
│           └── property_controls/
│               ├── color_picker_property.dart
│               ├── slider_property.dart
│               ├── dropdown_property.dart
│               ├── toggle_property.dart
│               ├── text_field_property.dart
│               ├── property_section_header.dart  # Section label widget
│               └── reset_button.dart             # Divider + reset OutlinedButton
├── TASK.md                           # Refactoring & testing plan (multi-agent prompt)
├── pubspec.yaml
└── analysis_options.yaml
```

## Widget Categories
| Category | Enum Value | Icon | Example Widgets |
|---|---|---|---|
| Layout | `layout` | `Icons.grid_view` | Container, Row, Column, Stack, Padding |
| Input | `input` | `Icons.touch_app` | ElevatedButton, TextField, Checkbox, Switch |
| Display | `display` | `Icons.text_fields` | Text, Icon, Image, Card, ListTile |
| Navigation | `navigation` | `Icons.menu` | AppBar, BottomNavigationBar, Drawer |
| Feedback | `feedback` | `Icons.notifications` | SnackBar, Dialog, ProgressIndicator |

## Git Workflow Policy
All agent sessions must manage the local git repository workflow guidelines:
- After implementing user requirements or changes, always run `git add .` and `git commit -m "<brief message>"`.
- **CRITICAL**: Never run `git push`. Keep commits strictly local to this workspace configuration.
- Persist modifications in `.agents/memory/` documents.

