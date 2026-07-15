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
| 14 | Theme Playground (Base) | `lib/features/theme_playground/*` | Implement ThemeConfigBloc, 3-panel layout, mock pages preview app, and Dart code tabs |
| 15 | Layout Builder (Future) | - | Future Phase: Visual nested widget layout builder |
| 16 | Live-Sandbox (Future) | - | Future Phase: Edit-in-browser interactive sandbox |
| 17 | Theme Playground - Presets (Future) | - | Future Phase: Brand and layout color presets (e.g. Nordic, Sunset, Dracula) |
| 18 | Theme Playground - Test Bench (Future) | - | Future Phase: All-in-one widget components preview view |
| 19 | Theme Playground - WCAG Checker (Future) | - | Future Phase: AA/AAA relative luminance text contrast checker |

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
- [x] Step 14: Theme Playground (Base)
- [ ] Step 15: Layout Builder (Future)
- [ ] Step 16: Live-Sandbox (Future)
- [ ] Step 17: Theme Playground - Presets (Future)
- [ ] Step 18: Theme Playground - Test Bench (Future)
- [ ] Step 19: Theme Playground - WCAG Checker (Future)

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

## Roadmap de Futuro (Fases 15 a 19)

### Paso 15: Layout Builder (Lienzo de Composición)
- **Objetivo**: Diseñar una interfaz de anidamiento visual para estructurar widgets jerárquicamente y exportar su código conjunto.
- **Implementación**: Crear un árbol de configuración dinámico en el estado y un panel de visualización jerárquico (tree-view) para arrastrar y soltar elementos.

### Paso 16: Live-Sandbox Code Editor (Editor Interactivo)
- **Objetivo**: Habilitar la edición de código fuente Dart en vivo con compilación bidireccional inmediata en el simulador.
- **Implementación**: Integrar un editor interactivo y un motor de evaluación/compilación rápida de widgets.

### Paso 17: Theme Playground - Presets (Paletas Predefinidas)
- **Objetivo**: Proporcionar botones de acción rápidos en el panel de propiedades para aplicar paletas coordinadas listas para usar (ej: Nordic, Sunset, Dracula, Forest, Light Classic).
- **Implementación**: Añadir el evento `ApplyPreset(presetName)` al BLoC para actualizar simultáneamente los 9 colores del estado.

### Paso 18: Theme Playground - Widget Test Bench (Banco de Componentes)
- **Objetivo**: Ofrecer una pestaña en el simulador de previsualización que concentre todos los componentes comunes de Material Design en un solo lugar.
- **Implementación**: Agregar la página `activePage: 'components'` que cargue una grilla con tarjetas, botones, sliders, textfields y checkboxes para comprobar el impacto del tema en todos los componentes unificados.

### Paso 19: Theme Playground - WCAG Checker (Validador de Accesibilidad)
- **Objetivo**: Evaluar y certificar el ratio de contraste de color de texto sobre colores de fondo y superficie en tiempo real bajo los estándares AA y AAA de la WCAG.
- **Implementación**: Incorporar fórmulas matemáticas de contraste en el panel de propiedades para evaluar e informar los ratios dinámicamente:
  `Contraste = (L1 + 0.05) / (L2 + 0.05)` en base a la luminancia relativa de cada color.
