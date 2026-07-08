# TASK.md — Flutter Design: Refactoring & E2E Testing Plan

> **Generated:** 2026-07-08 | **Project:** flutter-design (Flutter Web)
> **Workspace root:** `lib/` of the `flutter-design` Flutter project

---

## 1. PROMPT FOR AUTONOMOUS AI EXECUTION

```
You are an AI coding agent working on the `flutter-design` Flutter Web project.
Your mission is to execute two parallel workstreams:

**WORKSTREAM A — Code Refactoring (modularity & reuse)**
Eliminate all identified code duplication patterns in the Dart codebase.
Extract shared utilities, create reusable sub-components, and improve
componentisation following the existing architecture conventions defined in
`.agents/memory/conventions.md` and `.agents/memory/project-context.md`.
Do NOT break any existing functionality. After every file change, run
`flutter analyze` to ensure zero lint errors.

**WORKSTREAM B — E2E Testing with Playwright**
Using Playwright (Node.js), create one test file per implemented widget
under the directory `test/e2e/`. Each test file must validate:
- Default state renders correctly in the phone mockup
- Every property control modifies the preview widget visually (DOM attribute
  or screenshot diff)
- Edge-case inputs (empty text, slider extremes, color reset)
- Reset button restores all defaults
- The generated Dart code panel updates when properties change
- Navigation between widgets works and the URL changes accordingly

The app is served locally at `http://localhost:8080` (Flutter Web).
Start the app with `flutter run -d web-server --web-port 8080` before running
tests.

Read all memory files in `.agents/memory/` before starting.
Read `TASK.md` (this file) for the full specification.
Commit all changes locally after each workstream completes using:
  git add . && git commit -m "<brief message>"
Never run `git push`.
```

---

## 2. CODE ANALYSIS — IDENTIFIED ISSUES & REQUIRED IMPROVEMENTS

### 2.1 Critical: Duplicated `_colorToString()` Helper

**Severity:** HIGH — copy-paste present in 5 files, zero single source of truth.

| File | Lines | Status |
|---|---|---|
| `lib/features/container_docs/container_code.dart` | 52–65 | DUPLICATE |
| `lib/features/button_docs/button_code.dart` | 72–85 | DUPLICATE |
| `lib/features/card_docs/card_code.dart` | 44–57 | DUPLICATE |
| `lib/features/icon_docs/icon_code.dart` | 33–46 | DUPLICATE |
| `lib/features/text_docs/text_code.dart` | 55–68 | DUPLICATE |

**Fix:** Extract into a shared utility class `lib/shared/utils/code_gen_utils.dart`:
```dart
/// Shared utility for all code generators.
class CodeGenUtils {
  /// Converts a Flutter [Color] to its Dart source representation.
  /// Checks well-known named constants first; falls back to hex format.
  static String colorToString(Color color) {
    if (color == Colors.blue) return 'Colors.blue';
    if (color == Colors.red) return 'Colors.red';
    if (color == Colors.green) return 'Colors.green';
    if (color == Colors.yellow) return 'Colors.yellow';
    if (color == Colors.orange) return 'Colors.orange';
    if (color == Colors.purple) return 'Colors.purple';
    if (color == Colors.pink) return 'Colors.pink';
    if (color == Colors.teal) return 'Colors.teal';
    if (color == Colors.white) return 'Colors.white';
    if (color == Colors.black) return 'Colors.black';
    if (color == Colors.transparent) return 'Colors.transparent';
    return 'Color(0xFF${color.toARGB32().toRadixString(16).substring(2).toUpperCase()})';
  }

  /// Converts an [Alignment] to its Dart source representation.
  static String alignmentToString(Alignment alignment) { ... }

  /// Converts a [TextAlign] to its Dart source representation.
  static String textAlignToString(TextAlign align) { ... }
}
```

Each `*_code.dart` must then call `CodeGenUtils.colorToString(...)` instead of
its own private method.

---

### 2.2 Critical: Repeated `buildProvider` Lambda in `widget_catalog.dart`

**Severity:** HIGH — every `WidgetEntry` in `widget_catalog.dart` has an
identical boilerplate `buildProvider` lambda that only differs in its generic
type parameter:

```dart
// Repeated 9 times:
buildProvider: (bloc, child) => BlocProvider<XxxConfigBloc>.value(
  value: bloc as XxxConfigBloc,
  child: child,
),
```

**Fix A — Generic helper in `WidgetEntry`:**
Add a static factory to `WidgetEntry` model:
```dart
static Widget Function(Bloc, Widget) providerFor<B extends Bloc>(B Function(Bloc) cast) =>
  (bloc, child) => BlocProvider<B>.value(value: cast(bloc), child: child);
```

**Fix B (simpler) — Move provider building inside `WidgetEntry` using generics:**
Replace the `buildProvider` field with typed casting logic centralized in
`WidgetEntry` or in `catalog_shell.dart`.

---

### 2.3 High: `catalog_shell.dart` — Inline Sub-Widgets Should Be Extracted

**Severity:** HIGH — `catalog_shell.dart` currently contains:
- Inline `buildRightPanel()` local function (L71–L122): a full widget tree
- Inline documentation drawer (L154–L208): complex Drawer widget tree
- Error state UI (L38–L58): renders a navigation + error message

These should be extracted as private `StatelessWidget` classes or dedicated
files to improve readability, testability, and single-responsibility:

| Inline block | Lines | Extract to |
|---|---|---|
| `buildRightPanel()` local function | 71–122 | `lib/shared/widgets/right_panel.dart` (new `RightPanel` widget) |
| Documentation drawer content | 154–208 | `lib/shared/widgets/docs_drawer.dart` (new `DocsDrawer` widget) |
| "Widget not found" error page | 38–58 | `lib/shared/widgets/widget_not_found.dart` (new `WidgetNotFoundPage`) |

**RightPanel** signature proposal:
```dart
class RightPanel extends StatelessWidget {
  final WidgetEntry entry;
  final Bloc activeBloc;
  const RightPanel({super.key, required this.entry, required this.activeBloc});
}
```

**DocsDrawer** signature proposal:
```dart
class DocsDrawer extends StatelessWidget {
  final String documentation; // asset path or inline markdown string
  const DocsDrawer({super.key, required this.documentation});
}
```

---

### 2.4 Medium: Panel Section Header Repetition inside `catalog_shell.dart`

**Severity:** MEDIUM — The "Properties" and "Generated Code" section headers
inside `buildRightPanel()` are constructed with an identical 4-widget structure
(Container + Text + Divider + Expanded child). This pattern is also referenced
implicitly in the properties panel of every widget.

**Fix:** Create a shared `PanelSection` widget:
```dart
class PanelSection extends StatelessWidget {
  final String title;
  final Widget child;
  const PanelSection({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    final headerStyle = Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold);
    return Expanded(
      child: Container(
        color: Theme.of(context).colorScheme.surfaceContainerLowest,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              child: Text(title, style: headerStyle),
            ),
            const Divider(height: 1),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}
```

---

### 2.5 Medium: Section Header Pattern Inside Properties Panels

**Severity:** MEDIUM — Every `*_properties.dart` renders section headers using
the same inline pattern:
```dart
Text('Section Name', style: Theme.of(context).textTheme.titleSmall),
const SizedBox(height: 8),
```

**Fix:** Extract a reusable `PropertySectionHeader` widget:
```dart
class PropertySectionHeader extends StatelessWidget {
  final String title;
  const PropertySectionHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(title, style: Theme.of(context).textTheme.titleSmall),
    );
  }
}
```

This affects:
- `container_properties.dart` (4 section headers)
- `button_properties.dart` (3 section headers)
- `text_properties.dart` (multiple section headers)
- `switch_properties.dart` (2 section headers)
- `row_properties.dart` (multiple section headers)

---

### 2.6 Medium: Reset Button Repetition in All Properties Panels

**Severity:** MEDIUM — The reset button at the bottom of every properties panel
is always:
```dart
const Divider(height: 32),
OutlinedButton.icon(
  onPressed: () => bloc.add(const Reset<WidgetName>Config()),
  icon: const Icon(Icons.refresh),
  label: const Text('Reset to Defaults'),
),
```

**Fix:** Extract a `ResetButton` widget:
```dart
class ResetButton extends StatelessWidget {
  final VoidCallback onReset;
  const ResetButton({super.key, required this.onReset});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Divider(height: 32),
        OutlinedButton.icon(
          onPressed: onReset,
          icon: const Icon(Icons.refresh),
          label: const Text('Reset to Defaults'),
        ),
      ],
    );
  }
}
```

---

### 2.7 Low: `WidgetNotFoundPage` Dead Code in `catalog_shell.dart`

At the bottom of `catalog_shell.dart` (L240–L248) there is a `WidgetDocPage`
class that returns `SizedBox.shrink()` and is never referenced anywhere. It
should be deleted.

---

### 2.8 Low: Markdown Style Sheet Duplicated in `DocsDrawer`

Both branches of the documentation loader (FutureBuilder + inline Markdown)
construct the same `MarkdownStyleSheet` inline. Extract to a method or local
constant before the branching:
```dart
final markdownStyle = MarkdownStyleSheet.fromTheme(Theme.of(context)).copyWith(
  p: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4),
);
```

---

### 2.9 Low: `widget_catalog.dart` — Prefer Explicit `Type` Function in `generateCode`

The current cast pattern `(bloc as XxxConfigBloc).state` is repeated 9 times.
A helper extension or typed adapter on `WidgetEntry` would remove the explicit
cast from the catalog definition.

---

## 3. FILE-BY-FILE CHANGE PLAN

### FILES TO CREATE (NEW)

| File | Purpose |
|---|---|
| `lib/shared/utils/code_gen_utils.dart` | Shared `colorToString`, `alignmentToString`, `textAlignToString` utilities |
| `lib/shared/widgets/right_panel.dart` | `RightPanel` widget extracted from `catalog_shell.dart` |
| `lib/shared/widgets/docs_drawer.dart` | `DocsDrawer` widget extracted from `catalog_shell.dart` |
| `lib/shared/widgets/widget_not_found.dart` | `WidgetNotFoundPage` extracted from `catalog_shell.dart` |
| `lib/shared/widgets/panel_section.dart` | Reusable `PanelSection` (title + Expanded child panel area) |
| `lib/shared/widgets/property_controls/property_section_header.dart` | `PropertySectionHeader` widget |
| `lib/shared/widgets/property_controls/reset_button.dart` | `ResetButton` widget |
| `test/e2e/package.json` | Node project for Playwright tests |
| `test/e2e/playwright.config.js` | Playwright configuration |
| `test/e2e/container.spec.js` | Container widget E2E tests |
| `test/e2e/button.spec.js` | Button widget E2E tests |
| `test/e2e/text.spec.js` | Text widget E2E tests |
| `test/e2e/icon.spec.js` | Icon widget E2E tests |
| `test/e2e/card.spec.js` | Card widget E2E tests |
| `test/e2e/switch.spec.js` | Switch widget E2E tests |
| `test/e2e/slider.spec.js` | Slider widget E2E tests |
| `test/e2e/padding.spec.js` | Padding widget E2E tests |
| `test/e2e/row.spec.js` | Row widget E2E tests |
| `test/e2e/navigation.spec.js` | Navigation / global shell E2E tests |

### FILES TO MODIFY (EXISTING)

| File | Change Summary |
|---|---|
| `lib/features/container_docs/container_code.dart` | Replace `_colorToString` + `_alignmentToString` with `CodeGenUtils.*` |
| `lib/features/button_docs/button_code.dart` | Replace `_colorToString` with `CodeGenUtils.colorToString` |
| `lib/features/card_docs/card_code.dart` | Replace `_colorToString` with `CodeGenUtils.colorToString` |
| `lib/features/icon_docs/icon_code.dart` | Replace `_colorToString` with `CodeGenUtils.colorToString` |
| `lib/features/text_docs/text_code.dart` | Replace `_colorToString` with `CodeGenUtils.colorToString` |
| `lib/features/container_docs/container_properties.dart` | Use `PropertySectionHeader` + `ResetButton` |
| `lib/features/button_docs/button_properties.dart` | Use `PropertySectionHeader` + `ResetButton` |
| `lib/features/text_docs/text_properties.dart` | Use `PropertySectionHeader` + `ResetButton` |
| `lib/features/switch_docs/switch_properties.dart` | Use `PropertySectionHeader` + `ResetButton` |
| `lib/features/row_docs/row_properties.dart` | Use `PropertySectionHeader` + `ResetButton` |
| `lib/features/icon_docs/icon_properties.dart` | Use `PropertySectionHeader` + `ResetButton` |
| `lib/features/card_docs/card_properties.dart` | Use `PropertySectionHeader` + `ResetButton` |
| `lib/features/padding_docs/padding_properties.dart` | Use `PropertySectionHeader` + `ResetButton` |
| `lib/features/slider_docs/slider_properties.dart` | Use `PropertySectionHeader` + `ResetButton` |
| `lib/features/catalog/catalog_shell.dart` | Use `RightPanel`, `DocsDrawer`, `WidgetNotFoundPage`; remove dead `WidgetDocPage` class |
| `lib/features/catalog/widget_catalog.dart` | Simplify `buildProvider` lambdas using a shared helper or typed factory |

### FILES TO DELETE

| File | Reason |
|---|---|
| _(None — dead code is inline, not a separate file)_ | |

---

## 4. E2E TESTING SPECIFICATION (PER WIDGET)

### Setup & Infrastructure

**Technology:** Playwright (Node.js + `@playwright/test`)
**Target URL:** `http://localhost:8080` (Flutter Web dev server)
**Browser:** Chromium (headless)
**Config file:** `test/e2e/playwright.config.js`

```js
// playwright.config.js
import { defineConfig } from '@playwright/test';
export default defineConfig({
  testDir: '.',
  timeout: 30_000,
  use: {
    baseURL: 'http://localhost:8080',
    headless: true,
    screenshot: 'only-on-failure',
    video: 'retain-on-failure',
  },
});
```

> **Important:** Flutter Web renders via `<canvas>` or DOM depending on renderer.
> Use `--web-renderer html` when running `flutter run` to get real DOM elements
> that Playwright can query.
> Run with: `flutter run -d web-server --web-port 8080 --web-renderer html`

---

### 4.0 Navigation Tests (`navigation.spec.js`)

| Test ID | Description | Steps | Expected |
|---|---|---|---|
| NAV-01 | Default route redirects to Container | Navigate to `/` | URL becomes `/widget/container`, AppBar title is "Container" |
| NAV-02 | Sidebar lists all widget categories | Open app | Sidebar shows categories: Layout, Input, Display |
| NAV-03 | Click widget in sidebar updates URL | Click "Text" in sidebar | URL becomes `/widget/text`, AppBar updates to "Text" |
| NAV-04 | Sidebar collapse toggle works | Click hamburger button | Sidebar hidden, center panel expands |
| NAV-05 | Sidebar re-expand works | Click hamburger again | Sidebar re-appears |
| NAV-06 | Direct URL navigation works | Navigate to `/widget/card` | Card widget loaded, sidebar selection highlighted |
| NAV-07 | Unknown route shows error state | Navigate to `/widget/unknown-xyz` | "Widget not found" message displayed |
| NAV-08 | Documentation drawer opens | Click info icon in AppBar | Documentation drawer slides in from right |
| NAV-09 | Documentation drawer closes | Click close button in drawer | Drawer closes |

---

### 4.1 Container Widget Tests (`container.spec.js`)

**Route:** `/widget/container`

#### Default State
| Test ID | Description | Expected |
|---|---|---|
| CNT-01 | Phone mockup renders a Container | Mockup area contains a visible colored box |
| CNT-02 | Initial Dart code is generated | Code panel shows `Container(` |
| CNT-03 | Properties panel shows all sections | "Dimensions", "Appearance", "Spacing", "Alignment & Child" sections visible |

#### Property Controls — Nominal Cases
| Test ID | Property | Action | Expected |
|---|---|---|---|
| CNT-10 | Width slider | Drag from center to max | Container visually wider; code shows `width:` |
| CNT-11 | Height slider | Drag to min | Container visually shorter; code shows `height:` |
| CNT-12 | Color picker | Open dialog, select red | Container color changes to red; code shows `color: Colors.red` |
| CNT-13 | Border Radius slider | Drag to ~50 | Container corners become rounded; code shows `borderRadius:` |
| CNT-14 | Padding slider | Set to 20 | Inner spacing increases; code shows `padding:` |
| CNT-15 | Margin slider | Set to 10 | Outer spacing increases; code shows `margin:` |
| CNT-16 | Alignment dropdown | Select "Top Left" | Container shifts to top-left; code shows `alignment: Alignment.topLeft` |
| CNT-17 | Show Child Text toggle | Toggle off | Text "Content" disappears from Container |
| CNT-18 | Debug Spacing Borders toggle | Toggle on | Colored debug border lines appear around Container |

#### Edge Cases
| Test ID | Description | Expected |
|---|---|---|
| CNT-20 | Width slider at minimum (50) | Container is minimal width; no overflow |
| CNT-21 | Width slider at maximum (300) | Container fills most of mockup width |
| CNT-22 | Border Radius at maximum (100) | Container becomes circular/pill shape |
| CNT-23 | Padding + margin both at max | No visual crash, layout still contained within mockup |
| CNT-24 | All 9 alignment options | Each changes position without errors |

#### Code Generation
| Test ID | Description | Expected |
|---|---|---|
| CNT-30 | Default state code | Code contains ONLY `Container()` with no extra params (defaults omitted) |
| CNT-31 | Non-default state code | Code includes only modified properties |
| CNT-32 | Copy button works | Click copy icon; button shows checkmark; clipboard populated |

#### Reset
| Test ID | Description | Expected |
|---|---|---|
| CNT-40 | Reset button | After modifying width + color, click reset; all controls return to defaults |

---

### 4.2 Button Widget Tests (`button.spec.js`)

**Route:** `/widget/button`

#### Default State
| Test ID | Description | Expected |
|---|---|---|
| BTN-01 | Phone mockup shows an ElevatedButton | A button element is visible |
| BTN-02 | Default label is "Button" | Button text reads "Button" |
| BTN-03 | Default code shows `ElevatedButton(` | Code panel starts with `ElevatedButton(` |

#### Property Controls — Nominal Cases
| Test ID | Property | Action | Expected |
|---|---|---|---|
| BTN-10 | Button type dropdown | Select "Outlined" | Button style changes; code shows `OutlinedButton(` |
| BTN-11 | Button type dropdown | Select "Text" | Flat button; code shows `TextButton(` |
| BTN-12 | Label text field | Type "Submit" | Button text updates to "Submit"; code shows `'Submit'` |
| BTN-13 | Enabled toggle | Toggle off | Button appears disabled; code shows `onPressed: null` |
| BTN-14 | Has Icon toggle | Toggle on | Icon appears next to label; code shows `ElevatedButton.icon(` |
| BTN-15 | Icon dropdown (with Has Icon on) | Select "favorite" | Heart icon shown; code shows `Icons.favorite` |
| BTN-16 | Background color picker | Pick blue | Button background is blue; code shows `backgroundColor:` |
| BTN-17 | Text/icon color picker | Pick white | Label color changes |
| BTN-18 | Elevation slider (Elevated type) | Drag to 10 | Deeper shadow; code shows `elevation: 10` |
| BTN-19 | Border Radius slider | Drag to 0 | Button has square corners; code shows `borderRadius:` |

#### Edge Cases
| Test ID | Description | Expected |
|---|---|---|
| BTN-20 | Empty label text field | Clear label text to "" | Button still renders (empty); no crash |
| BTN-21 | Very long label text | Type 80-char string | Button truncates or wraps; no layout crash |
| BTN-22 | Elevation slider not shown for Outlined type | Switch to Outlined | Elevation control disappears |
| BTN-23 | Icon dropdown only visible when Has Icon is on | Toggle Has Icon off | Icon dropdown hides |

#### Reset
| Test ID | Description | Expected |
|---|---|---|
| BTN-40 | Reset | Change type to Outlined + change label + add icon; click reset | Returns to ElevatedButton with "Button" label |

---

### 4.3 Text Widget Tests (`text.spec.js`)

**Route:** `/widget/text`

#### Default State
| Test ID | Description | Expected |
|---|---|---|
| TXT-01 | Phone mockup shows "Hello World" text | Text element visible with default content |
| TXT-02 | Default code shows `Text('Hello World',` | Code panel starts correctly |

#### Property Controls — Nominal Cases
| Test ID | Property | Action | Expected |
|---|---|---|---|
| TXT-10 | Text content field | Change to "Flutter" | Preview text changes to "Flutter"; code shows `'Flutter'` |
| TXT-11 | Font size slider | Drag to 48 | Text becomes larger; code shows `fontSize: 48` |
| TXT-12 | Font weight dropdown | Select "Bold (w700)" | Text becomes bold; code shows `FontWeight.w700` |
| TXT-13 | Color picker | Pick red | Text turns red; code shows `color: Colors.red` |
| TXT-14 | Italic toggle | Toggle on | Text becomes italic; code shows `FontStyle.italic` |
| TXT-15 | Text align dropdown | Select "Center" | Text centered; code shows `TextAlign.center` |
| TXT-16 | Overflow dropdown | Select "Ellipsis" | Overflow set; code shows `TextOverflow.ellipsis` |
| TXT-17 | Max lines toggle | Toggle on | Max lines control appears |
| TXT-18 | Letter spacing slider | Drag to 5 | Character spacing increases; code shows `letterSpacing:` |
| TXT-19 | Text decoration dropdown | Select "Underline" | Underline appears; code shows `TextDecoration.underline` |

#### Edge Cases
| Test ID | Description | Expected |
|---|---|---|
| TXT-20 | Empty text field | Clear text to "" | Preview renders empty; code shows `Text('',` |
| TXT-21 | Text with single quotes | Enter "it's fine" | Code escapes to `it\'s fine`; no syntax error in generated code |
| TXT-22 | Font size minimum (8) | Drag to 8 | Text very small but visible; no crash |
| TXT-23 | Font size maximum (72) | Drag to 72 | Text very large; mockup clips it normally |
| TXT-24 | All font weights | Try each dropdown value | Code updates, no crash |

#### Reset
| Test ID | Description | Expected |
|---|---|---|
| TXT-40 | Reset | Modify text + size + color; click reset | All return to "Hello World", size 14, default color |

---

### 4.4 Icon Widget Tests (`icon.spec.js`)

**Route:** `/widget/icon`

#### Default State
| Test ID | Description | Expected |
|---|---|---|
| ICN-01 | Phone mockup shows an icon | An icon element visible in mockup |
| ICN-02 | Default code starts with `Icon(` | Code panel starts with `Icon(` |

#### Property Controls — Nominal Cases
| Test ID | Property | Action | Expected |
|---|---|---|---|
| ICN-10 | Icon dropdown | Select "home" | Home icon appears; code shows `Icons.home` |
| ICN-11 | Size slider | Drag to 96 | Icon becomes larger; code shows `size: 96` |
| ICN-12 | Color picker | Pick red | Icon turns red; code shows `color: Colors.red` |

#### Edge Cases
| Test ID | Description | Expected |
|---|---|---|
| ICN-20 | Size at minimum | Drag to minimum | Icon still visible; no crash |
| ICN-21 | Size at maximum | Drag to maximum | Icon large; no overflow crash |
| ICN-22 | All icon options in dropdown | Cycle through all | Each renders without errors |

#### Reset
| Test ID | Description | Expected |
|---|---|---|
| ICN-40 | Reset | Change icon + size + color; click reset | Returns to default star icon, default size, blue |

---

### 4.5 Card Widget Tests (`card.spec.js`)

**Route:** `/widget/card`

#### Default State
| Test ID | Description | Expected |
|---|---|---|
| CRD-01 | Phone mockup shows a Card | Card container visible with shadow |
| CRD-02 | Default code starts with `Card(` | Code panel renders correctly |

#### Property Controls — Nominal Cases
| Test ID | Property | Action | Expected |
|---|---|---|---|
| CRD-10 | Elevation slider | Drag to 12 | Deeper shadow visible; code shows `elevation:` |
| CRD-11 | Shadow color picker | Pick blue | Shadow tinted blue; code shows `shadowColor:` |
| CRD-12 | Card color picker | Pick yellow | Card background turns yellow; code shows `color:` |
| CRD-13 | Border Radius slider | Drag to 0 | Card has sharp corners; code shows `shape:` |
| CRD-14 | Margin slider | Drag to max | Card margins increase; code shows `margin:` |

#### Edge Cases
| Test ID | Description | Expected |
|---|---|---|
| CRD-20 | Elevation at 0 | Drag elevation to 0 | Card has no shadow; no crash |
| CRD-21 | Elevation at maximum | Drag to max | Large shadow; no visual crash |

#### Reset
| Test ID | Description | Expected |
|---|---|---|
| CRD-40 | Reset | Modify elevation + color; click reset | Returns to defaults |

---

### 4.6 Switch Widget Tests (`switch.spec.js`)

**Route:** `/widget/switch`

#### Default State
| Test ID | Description | Expected |
|---|---|---|
| SWT-01 | Phone mockup shows a Switch | Switch element visible |
| SWT-02 | Default code starts with `Switch(` | Code panel renders correctly |

#### Property Controls — Nominal Cases
| Test ID | Property | Action | Expected |
|---|---|---|---|
| SWT-10 | Current Value toggle | Toggle off | Switch moves to off position; code reflects `value: false` |
| SWT-11 | Enabled toggle | Toggle off | Switch appears disabled; code shows `onChanged: null` |
| SWT-12 | Customize Active Color toggle | Toggle on | Active color picker appears |
| SWT-13 | Active Color picker | Select purple | Active track color changes; code shows `activeColor:` |
| SWT-14 | Customize Active Track Color | Toggle on + pick color | Track color changes; code shows `activeTrackColor:` |
| SWT-15 | Customize Inactive Thumb Color | Toggle on + pick gray | Inactive thumb updated; code shows `inactiveThumbColor:` |
| SWT-16 | Customize Inactive Track Color | Toggle on + pick color | Inactive track updated; code shows `inactiveTrackColor:` |

#### Edge Cases
| Test ID | Description | Expected |
|---|---|---|
| SWT-20 | Disable then enable switch | Toggle enabled off then on | State transitions cleanly |
| SWT-21 | Toggle all color customizations at once | Enable all 4 color pickers | No UI crash, code shows all 4 properties |

#### Reset
| Test ID | Description | Expected |
|---|---|---|
| SWT-40 | Reset | Change value + enable colors; click reset | All return to default (value: true, no custom colors) |

---

### 4.7 Slider Widget Tests (`slider.spec.js`)

**Route:** `/widget/slider`

#### Default State
| Test ID | Description | Expected |
|---|---|---|
| SLD-01 | Phone mockup shows a Slider widget | Slider track and thumb visible |
| SLD-02 | Default code starts with `Slider(` | Code panel renders correctly |

#### Property Controls — Nominal Cases
| Test ID | Property | Action | Expected |
|---|---|---|---|
| SLD-10 | Value slider | Drag to 75 | Preview slider thumb moves; code shows `value: 75` |
| SLD-11 | Min slider | Set min to 20 | Min boundary changes |
| SLD-12 | Max slider | Set max to 200 | Max boundary changes |
| SLD-13 | Active color | Pick red | Slider active track turns red; code shows `activeColor:` |
| SLD-14 | Inactive color | Pick grey | Slider inactive track changes; code shows `inactiveColor:` |
| SLD-15 | Divisions toggle | Enable | Discrete ticks appear; code shows `divisions:` |
| SLD-16 | Show label toggle | Enable | Popup label appears on drag |

#### Edge Cases
| Test ID | Description | Expected |
|---|---|---|
| SLD-20 | Value at min boundary | Drag slider to leftmost | Value equals min; no underflow |
| SLD-21 | Value at max boundary | Drag slider to rightmost | Value equals max; no overflow |

#### Reset
| Test ID | Description | Expected |
|---|---|---|
| SLD-40 | Reset | Modify value + colors; click reset | Returns to defaults |

---

### 4.8 Padding Widget Tests (`padding.spec.js`)

**Route:** `/widget/padding`

#### Default State
| Test ID | Description | Expected |
|---|---|---|
| PAD-01 | Phone mockup shows Padding demo | Padding visualization visible |
| PAD-02 | Default code starts with `Padding(` | Code panel renders correctly |

#### Property Controls — Nominal Cases
| Test ID | Property | Action | Expected |
|---|---|---|---|
| PAD-10 | Padding All slider | Drag to 40 | Visual padding space increases; code shows `EdgeInsets.all(40)` |
| PAD-11 | Per-side padding controls (if available) | Set top/left independently | Code shows `EdgeInsets.only(...)` |

#### Edge Cases
| Test ID | Description | Expected |
|---|---|---|
| PAD-20 | Padding at 0 | Drag to 0 | No space around child; no crash |
| PAD-21 | Padding at maximum | Drag to max | Large padding; child may clip but no crash |

#### Reset
| Test ID | Description | Expected |
|---|---|---|
| PAD-40 | Reset | Modify padding; click reset | Returns to default values |

---

### 4.9 Row Widget Tests (`row.spec.js`)

**Route:** `/widget/row`

#### Default State
| Test ID | Description | Expected |
|---|---|---|
| ROW-01 | Phone mockup shows 3 colored boxes in a row | Horizontal arrangement visible |
| ROW-02 | Default code starts with `Row(` | Code panel renders correctly |

#### Property Controls — Nominal Cases
| Test ID | Property | Action | Expected |
|---|---|---|---|
| ROW-10 | Main axis alignment dropdown | Select "Center" | Boxes center horizontally; code shows `mainAxisAlignment: MainAxisAlignment.center` |
| ROW-11 | Cross axis alignment dropdown | Select "Start" | Boxes align to top; code shows `crossAxisAlignment: CrossAxisAlignment.start` |
| ROW-12 | Main axis size dropdown | Select "Min" | Row shrinks to content; code shows `mainAxisSize: MainAxisSize.min` |
| ROW-13 | Spacing slider | Drag to 20 | Space between boxes increases; code shows `SizedBox(width: 20)` |
| ROW-14 | Item 1 Height slider | Drag to 80 | First box taller; code shows `height: 80` |
| ROW-15 | Item 2 Height slider | Drag to 30 | Second box shorter |
| ROW-16 | Item 3 Height slider | Drag to 60 | Third box updates |

#### Edge Cases
| Test ID | Description | Expected |
|---|---|---|
| ROW-20 | Spacing at 0 | Drag to 0 | Boxes touch; no gap code generated |
| ROW-21 | All items at max height | Max all 3 heights | Row overflows gracefully (Scrollable or clips) |
| ROW-22 | All main axis alignment options | Cycle through dropdown | Each renders without crash |

#### Reset
| Test ID | Description | Expected |
|---|---|---|
| ROW-40 | Reset | Change alignments + spacing; click reset | Returns to MainAxisAlignment.start, no spacing |

---

## 5. REFACTORING EXECUTION ORDER

Agents should execute in this order to prevent merge conflicts and dependency issues:

```
Phase 1 — Create shared utilities (no existing file changes):
  1. Create lib/shared/utils/code_gen_utils.dart
  2. Create lib/shared/widgets/panel_section.dart
  3. Create lib/shared/widgets/property_controls/property_section_header.dart
  4. Create lib/shared/widgets/property_controls/reset_button.dart

Phase 2 — Update code generators (no UI impact):
  5. Update container_code.dart
  6. Update button_code.dart
  7. Update card_code.dart
  8. Update icon_code.dart
  9. Update text_code.dart
  10. Run: flutter analyze

Phase 3 — Update properties panels:
  11. Update container_properties.dart
  12. Update button_properties.dart
  13. Update text_properties.dart
  14. Update switch_properties.dart
  15. Update row_properties.dart
  16. Update icon_properties.dart
  17. Update card_properties.dart
  18. Update padding_properties.dart
  19. Update slider_properties.dart
  20. Run: flutter analyze

Phase 4 — Refactor catalog_shell.dart:
  21. Create lib/shared/widgets/right_panel.dart
  22. Create lib/shared/widgets/docs_drawer.dart
  23. Create lib/shared/widgets/widget_not_found.dart
  24. Update catalog_shell.dart to use new widgets
  25. Delete dead WidgetDocPage class from catalog_shell.dart
  26. Run: flutter analyze

Phase 5 — Simplify widget_catalog.dart:
  27. Add shared provider helper or simplify buildProvider lambdas
  28. Run: flutter analyze

Phase 6 — E2E test setup:
  29. Create test/e2e/package.json + playwright.config.js
  30. npm install in test/e2e/
  31. Create all test spec files (one per widget)

Phase 7 — Verify:
  32. Run flutter build web to confirm production build succeeds
  33. Start dev server: flutter run -d web-server --web-port 8080 --web-renderer html
  34. Run: npx playwright test (from test/e2e/)
  35. Fix any failing tests
```

---

## 6. AGENT DEPLOYMENT INSTRUCTIONS

This task is designed to be executed by **multiple specialized agents in parallel**
after Phase 1 is complete (since it has no dependencies):

| Agent | Workstream | Files |
|---|---|---|
| Agent A | Phase 2+3: Code generator refactoring | `*_code.dart` files |
| Agent B | Phase 3: Properties panels refactoring | `*_properties.dart` files |
| Agent C | Phase 4+5: Shell refactoring | `catalog_shell.dart`, `widget_catalog.dart` |
| Agent D | Phase 6 (parallel): E2E test authoring | `test/e2e/*.spec.js` files |

**Synchronization points:**
- All agents must wait for Phase 1 (shared utilities) before modifying feature files
- Phase 7 verification should only run after ALL agents have completed their workstream
- Each agent runs `flutter analyze` after every file modification

---

## 7. VERIFICATION CRITERIA

A task is considered DONE when ALL of the following are true:

### Refactoring
- [ ] `flutter analyze` returns 0 errors and 0 warnings
- [ ] `flutter build web --release` succeeds
- [ ] No `_colorToString` private method exists in any `*_code.dart` file
- [ ] `CodeGenUtils.colorToString` is used in all 5 code generator files
- [ ] `PropertySectionHeader` is used in all properties panels
- [ ] `ResetButton` is used in all properties panels
- [ ] `RightPanel`, `DocsDrawer`, `WidgetNotFoundPage` are extracted from `catalog_shell.dart`
- [ ] `WidgetDocPage` dead class is deleted
- [ ] All existing app behavior is preserved (manually verified)

### E2E Testing
- [ ] All test files exist under `test/e2e/`
- [ ] `npx playwright test` runs without configuration errors
- [ ] At minimum 80% of defined test cases pass
- [ ] Screenshots saved for any failing tests
- [ ] Navigation tests (NAV-01 through NAV-09) all pass

---

## 8. NOTES FOR AGENTS

1. **Flutter Web DOM access:** Use `--web-renderer html` for Playwright to access
   real DOM elements. Flutter's default renderer uses canvas which is opaque to
   Playwright's standard queries.

2. **Wait strategies:** After triggering a property control, wait for network
   idle or use `page.waitForTimeout(300)` before asserting UI changes, since
   Flutter animations take ~200ms.

3. **Slider interaction:** Playwright's `page.dragTo()` or `page.mouse.move()`
   with precise coordinates may be needed for Flutter sliders. Calculate x-pos
   as `sliderBounds.x + (sliderBounds.width * fraction)`.

4. **Color picker:** The color dialog is a Flutter AlertDialog. Wait for it to
   appear with `page.waitForSelector('[aria-label="Pick a color"]')` or similar
   accessibility selector.

5. **Code panel assertions:** Assert that the code panel's text content contains
   expected Dart snippets using `page.locator('.code-panel').textContent()` or
   screenshot comparison.

6. **No emojis** in any UI text added during refactoring.

7. **Material 3 dark theme** must be preserved throughout.

8. **Commit after each phase** using the git workflow: `git add . && git commit -m "refactor: <description>"`.
