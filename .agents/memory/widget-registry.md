# Widget Registry - Flutter Design

This file tracks all implemented widget documentation entries.
**Update this file every time a new widget is added.**

## Implemented Widgets

### Layout
| Widget | Route | Directory | Status |
|---|---|---|---|
| Container | `/widget/container` | `lib/features/container_docs/` | Done |
| Padding | `/widget/padding` | `lib/features/padding_docs/` | Done |
| Row | `/widget/row` | `lib/features/row_docs/` | Done |

### Input
| Widget | Route | Directory | Status |
|---|---|---|---|
| ElevatedButton | `/widget/button` | `lib/features/button_docs/` | Done |
| Switch | `/widget/switch` | `lib/features/switch_docs/` | Done |
| Slider | `/widget/slider` | `lib/features/slider_docs/` | Done |

### Display
| Widget | Route | Directory | Status |
|---|---|---|---|
| Text | `/widget/text` | `lib/features/text_docs/` | Done |
| Icon | `/widget/icon` | `lib/features/icon_docs/` | Done |
| Card | `/widget/card` | `lib/features/card_docs/` | Done |

### Navigation
_No widgets implemented yet._

### Feedback
_No widgets implemented yet._

## Planned Widgets (Backlog)
These widgets are candidates for future implementation via `/new-widget`:
- Layout: Column, Stack, Center, SizedBox, Wrap, Expanded, Flexible, GridView
- Input: TextField, Checkbox, DropdownButton, FloatingActionButton, Radio, DatePicker
- Display: Image, ListTile, Chip, Divider, CircleAvatar, Badge, Tooltip, DataTable
- Navigation: AppBar, BottomNavigationBar, Drawer, TabBar, NavigationRail, BottomAppBar
- Feedback: SnackBar, Dialog, CircularProgressIndicator, LinearProgressIndicator, AlertDialog

## E2E Test Coverage
- **Playwright Suite**: Each implemented widget has a corresponding Playwright test file at `test/e2e/<widget>.spec.js`.
  Run with: `cd test/e2e && npm install && npx playwright install chromium && npm test`
  (Requires Flutter dev server: `flutter run -d web-server --web-port 8080 --web-renderer html`)
- **Flutter Integration Suite**: Flow-based integration tests under the `integration_test/` directory.
  Run with: `flutter test integration_test/app_test.dart`
