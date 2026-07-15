# Developer Specification: Step 15 — Layout Builder

> Self-contained specification for a developer or lighter AI model.
> No additional conversation history is needed to implement this feature.

---

## Project Context

- **Project**: Flutter Web documentation app at `C:\Users\GlobE\Desktop\Maestria\Docencia Icesi\Flutter\flutter-design`
- **Navigation rail index**: `2` → routes to `/layout-builder`
- **Current state**: The route renders a `ToolPlaceholderPage(toolIndex: 2)` with a conceptual tree-node illustration (see `lib/features/catalog/views/tool_placeholder_page.dart` lines 175–225)
- **Integration point**: `lib/features/catalog/catalog_shell.dart` at line 58–76 — when `selectedIndex == 2`, it renders `ToolPlaceholderPage`. This must be replaced with the new `LayoutBuilderView`.
- **State pattern**: BLoC (`flutter_bloc: ^9.1.1`) — same pattern as `ThemeConfigBloc`.
- **Localization**: Custom `.tr(context)` extension in `lib/core/localization/app_localizations.dart`. Two maps: `'en': {...}` and `'es': {...}`. Keys are lowercase strings.

---

## Design Concept

The Layout Builder is a **3-panel interactive tool** that lets users:
1. **Left panel (Palette)**: Browse a list of insertable Flutter widgets organized by category (Layout, Input, Display, Feedback).
2. **Center panel (Canvas)**: See a live, rendered preview of the composed widget tree inside a clean white canvas.
3. **Right panel (Inspector)**: Configure the selected node's properties (padding, color, text, font size, etc.) via dynamic controls. Contains a **"Code" tab** for the exported Dart code of the entire composition.

The design is inspired by the conceptual illustration already in `tool_placeholder_page.dart`:
```
Margin (SizedBox)          ← root node, level 0
  Container (BoxDecoration)  ← child, level 1
    Padding                  ← child, level 2
      Text ("Hello World")   ← leaf, level 3
```
Each tree node is a colored, rounded chip with a drag handle icon (`Icons.drag_indicator`), color-coded by depth level.

---

## Architecture Overview

```mermaid
graph TD
  A[LayoutBuilderView] --> B[LayoutTreePanel - left]
  A --> C[LayoutCanvasPanel - center]
  A --> D[LayoutInspectorPanel - right]
  B --> E[LayoutConfigBloc]
  C --> E
  D --> E
  E --> F[LayoutConfigState]
  F --> G[List of LayoutNode]
  G --> H[CanvasRenderer]
```

---

## Data Model

### `LayoutNode`

Each node in the tree represents a Flutter widget in the composition.

```dart
// lib/features/layout_builder/models/layout_node.dart
import 'package:flutter/material.dart';

enum LayoutWidgetType {
  column, row, stack, container, padding, sizedBox, center,
  text, elevatedButton, card, icon, circleAvatar,
}

class LayoutNode {
  final String id;            // Unique UUID string
  final LayoutWidgetType type;
  final List<LayoutNode> children;

  // Per-node config properties (null = use default)
  final String? textContent;          // For Text, ElevatedButton
  final Color? containerColor;        // For Container
  final double? padding;              // For Padding, Container
  final double? width;                // For SizedBox, Container
  final double? height;               // For SizedBox, Container
  final double? borderRadius;         // For Container, Card
  final Color? iconColor;             // For Icon, CircleAvatar
  final IconData? iconData;           // For Icon
  final double? fontSize;             // For Text
  final double? spacing;              // For Column, Row (mainAxisSpacing)
  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;

  const LayoutNode({
    required this.id,
    required this.type,
    this.children = const [],
    this.textContent,
    this.containerColor,
    this.padding,
    this.width,
    this.height,
    this.borderRadius,
    this.iconColor,
    this.iconData,
    this.fontSize,
    this.spacing,
    this.mainAxisAlignment,
    this.crossAxisAlignment,
  });

  LayoutNode copyWith({ ... });  // standard copyWith
}
```

### Default tree (initial state)

```dart
// Initial widget tree shown on launch:
LayoutNode(
  id: 'root',
  type: LayoutWidgetType.column,
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    LayoutNode(
      id: 'container-1',
      type: LayoutWidgetType.container,
      containerColor: Color(0xFF1E293B),
      padding: 16.0,
      borderRadius: 12.0,
      children: [
        LayoutNode(
          id: 'text-1',
          type: LayoutWidgetType.text,
          textContent: 'Hello, Flutter!',
          fontSize: 20.0,
        ),
      ],
    ),
  ],
)
```

---

## BLoC Layer

### Events — `layout_config_event.dart`

```dart
abstract class LayoutConfigEvent { const LayoutConfigEvent(); }

/// Add a new node as a child of the node with [parentId].
class AddNode extends LayoutConfigEvent {
  final String parentId;
  final LayoutWidgetType type;
  const AddNode({required this.parentId, required this.type});
}

/// Delete the node with [nodeId] (and all its descendants).
class DeleteNode extends LayoutConfigEvent {
  final String nodeId;
  const DeleteNode(this.nodeId);
}

/// Select a node to inspect it in the right panel.
class SelectNode extends LayoutConfigEvent {
  final String? nodeId;  // null = deselect
  const SelectNode(this.nodeId);
}

/// Update a property on the selected node.
class UpdateNodeProperty extends LayoutConfigEvent {
  final String nodeId;
  final LayoutNodeProperty property;
  final dynamic value;
  const UpdateNodeProperty({required this.nodeId, required this.property, required this.value});
}

enum LayoutNodeProperty {
  textContent, containerColor, padding, width, height,
  borderRadius, iconColor, iconData, fontSize, spacing,
  mainAxisAlignment, crossAxisAlignment,
}

/// Move a node (reorder) by changing its parent or position.
class MoveNode extends LayoutConfigEvent {
  final String nodeId;
  final String newParentId;
  final int newIndex;
  const MoveNode({required this.nodeId, required this.newParentId, required this.newIndex});
}

/// Reset to the initial default tree.
class ResetLayout extends LayoutConfigEvent {
  const ResetLayout();
}
```

### State — `layout_config_state.dart`

```dart
class LayoutConfigState extends Equatable {
  final LayoutNode rootNode;
  final String? selectedNodeId;

  const LayoutConfigState({
    required this.rootNode,
    this.selectedNodeId,
  });

  factory LayoutConfigState.initial() => LayoutConfigState(
    rootNode: _buildInitialTree(),
    selectedNodeId: null,
  );

  LayoutConfigState copyWith({ LayoutNode? rootNode, String? selectedNodeId }) { ... }

  LayoutNode? findNode(String id) {
    // Recursive search through rootNode tree
  }

  @override
  List<Object?> get props => [rootNode, selectedNodeId];
}
```

### BLoC — `layout_config_bloc.dart`

```dart
class LayoutConfigBloc extends Bloc<LayoutConfigEvent, LayoutConfigState> {
  LayoutConfigBloc() : super(LayoutConfigState.initial()) {
    on<AddNode>(...);       // Immutably insert new child into tree
    on<DeleteNode>(...);    // Immutably remove node and descendants
    on<SelectNode>(...);    // Update selectedNodeId
    on<UpdateNodeProperty>(...);  // copyWith on target node
    on<MoveNode>(...);      // Reorder within same parent or reparent
    on<ResetLayout>(...);   // Restore initial tree
  }

  // Helper: recursively clone tree with mutation at targetId
  LayoutNode _applyToNode(LayoutNode node, String targetId, LayoutNode Function(LayoutNode) mutate) { ... }
  
  // Helper: remove a node from anywhere in the tree
  LayoutNode _removeNode(LayoutNode root, String targetId) { ... }
}
```

> **Implementation tip**: All tree mutations must be **immutable** (use `copyWith` and rebuild the entire tree from root). Never mutate `children` list in-place.

---

## Files to Create and Modify

### Directory structure (all new)

```
lib/features/layout_builder/
  bloc/
    layout_config_bloc.dart       [NEW]
    layout_config_event.dart      [NEW]
    layout_config_state.dart      [NEW]
  models/
    layout_node.dart              [NEW]
  views/
    layout_builder_view.dart      [NEW]   ← main 3-panel view
  widgets/
    layout_palette.dart           [NEW]   ← left panel (widget picker)
    layout_canvas.dart            [NEW]   ← center panel (preview)
    layout_tree_view.dart         [NEW]   ← visual tree of nodes
    layout_inspector.dart         [NEW]   ← right panel (props + code)
    layout_code_generator.dart    [NEW]   ← generates Dart source
    canvas_renderer.dart          [NEW]   ← builds Flutter widgets from tree
```

---

## Panel Specifications

### Left Panel: Widget Palette (`layout_palette.dart`)

A `ListView` of draggable category sections. Each section contains a `Wrap` of `Draggable<LayoutWidgetType>` chips:

**Categories and their widgets:**
| Category | Widgets |
|---|---|
| Layout | Column, Row, Stack, Container, Padding, SizedBox, Center |
| Display | Text, Card, Icon, CircleAvatar |
| Input | ElevatedButton |

Each palette item is a rounded chip:
```dart
Draggable<LayoutWidgetType>(
  data: LayoutWidgetType.container,
  feedback: Material(child: Chip(label: Text('Container'))),
  child: ActionChip(
    label: Text('Container'),
    avatar: Icon(Icons.crop_square_outlined, size: 16),
  ),
)
```

> When a palette chip is **tapped** (not dragged), it should add the widget as a child of the currently selected node (or as a child of root if nothing is selected).

---

### Center Panel: Canvas + Tree View (`layout_canvas.dart` + `layout_tree_view.dart`)

The center panel is split vertically into **two sections**:
1. **Top 60%**: Live widget canvas — renders the actual Flutter widgets from the tree using `canvas_renderer.dart`.
2. **Bottom 40%**: Collapsible tree view — shows the indented tree representation with colored nodes.

#### Canvas (`canvas_renderer.dart`)

Recursively builds real Flutter widgets from `LayoutNode`:

```dart
Widget buildWidget(LayoutNode node) {
  final children = node.children.map(buildWidget).toList();
  switch (node.type) {
    case LayoutWidgetType.column:
      return Column(
        mainAxisAlignment: node.mainAxisAlignment ?? MainAxisAlignment.start,
        children: children,
      );
    case LayoutWidgetType.container:
      return Container(
        color: node.containerColor,
        padding: EdgeInsets.all(node.padding ?? 0),
        child: children.isNotEmpty ? children.first : null,
      );
    case LayoutWidgetType.text:
      return Text(
        node.textContent ?? 'Text',
        style: TextStyle(fontSize: node.fontSize ?? 14),
      );
    // ... all other types
  }
}
```

The canvas wraps the root widget in a white `Container` with a subtle shadow to give it a floating "canvas" feel.

#### Tree View (`layout_tree_view.dart`)

Renders each `LayoutNode` recursively as an indented colored chip, inspired directly by the conceptual illustration in `tool_placeholder_page.dart`:

```dart
// Each node row:
Container(
  margin: EdgeInsets.only(left: depth * 20.0),  // Indentation
  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
  decoration: BoxDecoration(
    color: _depthColor(depth).withAlpha(20),
    borderRadius: BorderRadius.circular(8),
    border: Border.all(
      color: isSelected
          ? _depthColor(depth)
          : _depthColor(depth).withAlpha(80),
      width: isSelected ? 2 : 1.5,
    ),
  ),
  child: Row(
    children: [
      Icon(Icons.drag_indicator, size: 16, color: _depthColor(depth).withAlpha(150)),
      SizedBox(width: 8),
      Expanded(child: Text(_nodeLabel(node), style: ...)),
      // Delete button
      IconButton(
        icon: Icon(Icons.close, size: 14),
        onPressed: () => bloc.add(DeleteNode(node.id)),
      ),
      // Add child button (only for container-type nodes)
      if (_canHaveChildren(node.type))
        IconButton(
          icon: Icon(Icons.add, size: 14),
          onPressed: () => _showAddChildMenu(context, node.id),
        ),
    ],
  ),
)
```

**Depth color palette** (consistent with conceptual illustration):
```dart
Color _depthColor(int depth) {
  const colors = [
    Color(0xFF94A3B8),  // 0 - neutral gray
    Color(0xFF38BDF8),  // 1 - primary blue
    Color(0xFF818CF8),  // 2 - purple
    Color(0xFF4ADE80),  // 3 - green
    Color(0xFFFBBF24),  // 4 - yellow
    Color(0xFFF87171),  // 5 - red
  ];
  return colors[depth % colors.length];
}
```

**Node label** (display name in tree):
```dart
String _nodeLabel(LayoutNode node) {
  switch (node.type) {
    case LayoutWidgetType.text:
      return 'Text("${node.textContent ?? ''}")';
    case LayoutWidgetType.container:
      return 'Container';
    case LayoutWidgetType.column:
      return 'Column';
    // etc.
  }
}
```

When a tree node is tapped, dispatch `SelectNode(node.id)`.

---

### Right Panel: Inspector + Code (`layout_inspector.dart`)

Uses a `TabBar` with two tabs at the top:
- **Tab 1 — "Properties"**: Shows dynamic controls for the selected node.
- **Tab 2 — "Code"**: Shows the generated Dart code.

#### Properties Tab

When no node is selected, show a centered hint: _"Select a node in the tree to inspect its properties."_

When a node is selected, show relevant controls:

| Node Type | Controls Shown |
|---|---|
| **Text** | TextContent (text field), FontSize (slider 10–48) |
| **Container** | ContainerColor (color picker), Padding (slider 0–48), BorderRadius (slider 0–24), Width (slider 50–400), Height (slider 50–400) |
| **Column / Row** | MainAxisAlignment (dropdown), CrossAxisAlignment (dropdown), Spacing (slider 0–32) |
| **Padding** | Padding (slider 0–48) |
| **SizedBox** | Width (slider 0–400), Height (slider 0–400) |
| **ElevatedButton** | TextContent (text field) |
| **Icon** | IconData (dropdown: favorite, star, home, settings, person, bolt), IconColor (color picker) |

Reuse existing property controls from `lib/shared/widgets/property_controls/`:
- `color_picker_property.dart`
- `slider_property.dart`
- `dropdown_property.dart`
- `text_field_property.dart` (if it exists, else create a simple one)

At the bottom of the properties tab, always show:
```dart
OutlinedButton.icon(
  onPressed: () => bloc.add(const ResetLayout()),
  icon: Icon(Icons.refresh, size: 18),
  label: Text('Reset Layout'),
  style: OutlinedButton.styleFrom(foregroundColor: theme.colorScheme.error),
)
```

#### Code Tab (`layout_code_generator.dart`)

Generates a single `Dart` code string representing the entire widget tree as valid Flutter source code.

Output format:
```dart
// Generated by Flutter Design — Layout Builder
import 'package:flutter/material.dart';

class MyLayout extends StatelessWidget {
  const MyLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          color: Color(0xFF1E293B),
          padding: const EdgeInsets.all(16.0),
          child: Text(
            'Hello, Flutter!',
            style: TextStyle(fontSize: 20.0),
          ),
        ),
      ],
    );
  }
}
```

The code generator is a recursive function `String _generateCode(LayoutNode node, int indent)` that builds the formatted Dart string.

Show the code in a read-only `SingleChildScrollView` with `SelectableText` (so the user can copy-paste), styled with `GoogleFonts.jetBrainsMono(fontSize: 13)` on a dark `Color(0xFF1A1A2E)` background. Include a **"Copy"** button in the top-right corner using a `Stack`.

---

## Main View: `layout_builder_view.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/layout_config_bloc.dart';
import '../widgets/layout_palette.dart';
import '../widgets/layout_canvas.dart';
import '../widgets/layout_inspector.dart';

class LayoutBuilderView extends StatelessWidget {
  const LayoutBuilderView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LayoutConfigBloc(),
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          title: const Text('Layout Builder'),
          actions: [
            // language selector (reuse pattern from CatalogShell)
          ],
        ),
        body: Row(
          children: [
            // Left palette panel — fixed 220px width
            SizedBox(
              width: 220,
              child: const LayoutPalette(),
            ),
            const VerticalDivider(width: 1),
            // Center canvas — flexible
            const Expanded(child: LayoutCanvas()),
            const VerticalDivider(width: 1),
            // Right inspector panel — fixed 320px width
            SizedBox(
              width: 320,
              child: const LayoutInspector(),
            ),
          ],
        ),
      ),
    );
  }
}
```

---

## Integration: `catalog_shell.dart`

**Modify** `lib/features/catalog/catalog_shell.dart`:

```diff
+import '../layout_builder/views/layout_builder_view.dart';

 if (selectedIndex == 1) {
   return const ThemePlaygroundView();
 }
+if (selectedIndex == 2) {
+  return const LayoutBuilderView();
+}
```

> Remove the lines that build a `ToolPlaceholderPage(toolIndex: 2)` from the existing scaffold body for index 2. The Live Sandbox (index 3) continues to use `ToolPlaceholderPage(toolIndex: 3)`.

---

## Localization Keys

**Modify** `lib/core/localization/app_localizations.dart`:

```dart
// 'en' map — add only if not present:
'layout builder': 'Layout Builder',
'widget palette': 'Widget Palette',
'canvas': 'Canvas',
'inspector': 'Inspector',
'properties': 'Properties',
'select a node': 'Select a node in the tree to inspect its properties.',
'add child': 'Add Child',
'delete node': 'Delete Node',
'reset layout': 'Reset Layout',
'copy code': 'Copy Code',
'generated code': 'Generated Code',
'widget tree': 'Widget Tree',

// 'es' map — add only if not present:
'layout builder': 'Constructor de Layouts',
'widget palette': 'Paleta de Widgets',
'canvas': 'Lienzo',
'inspector': 'Inspector',
'properties': 'Propiedades',
'select a node': 'Selecciona un nodo en el árbol para inspeccionar sus propiedades.',
'add child': 'Agregar Hijo',
'delete node': 'Eliminar Nodo',
'reset layout': 'Reiniciar Layout',
'copy code': 'Copiar Código',
'generated code': 'Código Generado',
'widget tree': 'Árbol de Widgets',
```

---

## Verification Steps

```bash
flutter analyze
```

Expected: only the 2 existing info warnings in `navigation_panel.dart`. No new errors.

### Manual checks:
1. Navigate to the "Layout" tab (index 2) in the navigation rail.
2. Confirm the 3-panel layout appears with palette, canvas, and inspector.
3. Tap "Text" in the palette → a Text node should appear in the tree and on the canvas.
4. Click the Text node → inspector shows TextContent and FontSize controls.
5. Change FontSize → canvas re-renders the text with the new size.
6. Switch to the "Code" tab → generated Dart code reflects the current tree.
7. Click the "Copy" button → clipboard receives the code string.
8. Click "Reset Layout" → tree returns to the initial Column > Container > Text.

---

## File Summary

| Action | File Path |
|--------|-----------|
| `[NEW]` | `lib/features/layout_builder/bloc/layout_config_bloc.dart` |
| `[NEW]` | `lib/features/layout_builder/bloc/layout_config_event.dart` |
| `[NEW]` | `lib/features/layout_builder/bloc/layout_config_state.dart` |
| `[NEW]` | `lib/features/layout_builder/models/layout_node.dart` |
| `[NEW]` | `lib/features/layout_builder/views/layout_builder_view.dart` |
| `[NEW]` | `lib/features/layout_builder/widgets/layout_palette.dart` |
| `[NEW]` | `lib/features/layout_builder/widgets/layout_canvas.dart` |
| `[NEW]` | `lib/features/layout_builder/widgets/layout_tree_view.dart` |
| `[NEW]` | `lib/features/layout_builder/widgets/layout_inspector.dart` |
| `[NEW]` | `lib/features/layout_builder/widgets/layout_code_generator.dart` |
| `[NEW]` | `lib/features/layout_builder/widgets/canvas_renderer.dart` |
| `[MODIFY]` | `lib/features/catalog/catalog_shell.dart` |
| `[MODIFY]` | `lib/core/localization/app_localizations.dart` |
