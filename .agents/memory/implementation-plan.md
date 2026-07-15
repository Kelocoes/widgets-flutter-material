# Implementation Plan - Flutter Design

## Goal
Build a Flutter Web interactive documentation app for Material Design widgets.
First iteration: Container, ElevatedButton, Text + full agent infrastructure.

## Implementation Order

| Step | Component | Files | Description |
|---|---|---|---|
| 1 | Project scaffold | `pubspec.yaml`, `main.dart`, `app.dart`, `theme.dart`, `analysis_options.yaml`, `web/index.html` | Create Flutter project, install dependencies |
| 2 | Agents & Memory | `.agents/AGENTS.md`, `.agents/memory/*`, `.agents/skills/new-widget/SKILL.md`, `docs/*` | DONE - Agent config, memory system, skill |
| 3 | Core models | `widget_categories.dart`, `widget_entry.dart` | Data models and category definitions |
| 4 | Shared widgets | `phone_mockup.dart`, `code_viewer.dart`, `three_panel_layout.dart` | Reusable layout components |
| 5 | Property controls | 5 files in `property_controls/` | Reusable input widgets for properties panel |
| 6 | Sidebar | `navigation_panel.dart` | Left panel with categorized widget list |
| 7 | Catalog & Router | `widget_catalog.dart`, `catalog_shell.dart`, `router.dart` | Central registry, shell layout, routing |
| 8 | Container docs | `bloc/` (3 files) + preview + properties + code | First widget implementation |
| 9 | Button docs | `bloc/` (3 files) + preview + properties + code | Second widget implementation |
| 10 | Text docs | `bloc/` (3 files) + preview + properties + code | Third widget implementation |
| 11 | Verification | `flutter analyze`, `flutter run -d chrome` | Compile check, visual verification |
| 12 | Internationalization & Search | `lib/core/localization/*`, `lib/core/bloc/language/*`, `assets/docs/en/*`, `assets/docs/es/*`, `translation_checklist.md` | English & Spanish support, quick component search bar, property translations, tooltip hovers, and doc assets categorization |
| 13 | Navigation Rail & Roadmap | `lib/shared/widgets/three_panel_layout.dart`, `lib/features/catalog/views/tool_placeholder_page.dart`, `lib/features/catalog/catalog_shell.dart` | Implement vertical NavigationRail and placeholder pages for roadmap tools |
| 14 | Theme Playground (Future) | - | Future Phase: Seed-color theme customizer |
| 15 | Layout Builder (Future) | - | Future Phase: Visual nested widget layout builder |
| 16 | Live-Sandbox (Future) | - | Future Phase: Edit-in-browser interactive sandbox |

## Status
- [x] Step 2: Agents & Memory (created .agents/ structure)
- [x] Step 1: Project scaffold
- [x] Step 3: Core models
- [x] Step 4: Shared widgets
- [x] Step 5: Property controls
- [x] Step 6: Sidebar
- [x] Step 7: Catalog & Router
- [x] Step 8: Container docs
- [x] Step 9: Button docs
- [x] Step 10: Text docs
- [x] Step 11: Verification
- [x] Step 12: Internationalization & Search
- [x] Step 13: Navigation Rail & Roadmap
- [ ] Step 14: Theme Playground (Future)
- [ ] Step 15: Layout Builder (Future)
- [ ] Step 16: Live-Sandbox (Future)

---

## Detailed Specifications

### pubspec.yaml Dependencies
```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_bloc: ^9.1.1
  equatable: ^2.0.7
  go_router: ^15.1.2
  flutter_highlight: ^0.7.0
  flex_color_picker: ^3.6.2
  google_fonts: ^6.2.1
  flutter_svg: ^2.0.10+1
```

### Theme (lib/app/theme.dart)
- Material 3 with `useMaterial3: true`
- Dark theme: `Brightness.dark`
- Seed color: `Color(0xFF6750A4)` (Material 3 purple)
- UI font: Google Fonts Inter
- Code font: Google Fonts Roboto Mono (13px, 1.5 line height)
- Scaffold background: `Color(0xFF121212)`

---

## Roadmap de Futuro (Fases 14 a 16)

### Paso 14: Theme Playground (Personalizador de Temas)
- **Objetivo**: Integrar controles globales para modificar el color semilla M3 y las tipografías del catálogo.
- **Implementación**: Crear un BLoC de tema global, propagarlo a la app y a los MaterialApps anidados de vista previa.

### Paso 15: Layout Builder (Lienzo de Composición)
- **Objetivo**: Diseñar una interfaz de anidamiento visual para estructurar widgets jerárquicamente y exportar su código conjunto.
- **Implementación**: Crear un árbol de configuración dinámico en el estado y un panel de visualización jerárquico (tree-view) para arrastrar y soltar elementos.

### Paso 16: Live-Sandbox Code Editor (Editor Interactivo)
- **Objetivo**: Habilitar la edición de código fuente Dart en vivo con compilación bidireccional inmediata en el simulador.
- **Implementación**: Integrar un editor interactivo y un motor de evaluación/compilación rápida de widgets.
