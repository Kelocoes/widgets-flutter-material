# Flutter Design — E2E Tests (Playwright)

## Prerequisites

1. Flutter Web dev server must be running:
   ```bash
   flutter run -d web-server --web-port 8080 --web-renderer html
   ```

2. Install dependencies:
   ```bash
   cd test/e2e
   npm install
   npx playwright install chromium
   ```

## Running Tests

```bash
# Run all tests
npm test

# Run a specific test file
npx playwright test navigation.spec.js

# Run in headed mode (see browser)
npm run test:headed

# View HTML report
npm run report
```

## Test Coverage

| File | Widget | Tests |
|---|---|---|
| `navigation.spec.js` | App shell + routing | 9 |
| `container.spec.js` | Container | 7 |
| `button.spec.js` | Button | 5 |
| `text.spec.js` | Text | 5 |
| `icon.spec.js` | Icon | 3 |
| `card.spec.js` | Card | 3 |
| `switch.spec.js` | Switch | 5 |
| `slider.spec.js` | Slider | 4 |
| `padding.spec.js` | Padding | 5 |
| `row.spec.js` | Row | 6 |

## Notes

- Tests use Flutter Semantics selectors (`flt-semantics`) which are only
  available with `--web-renderer html`.
- Screenshots are saved to `test-results/screenshots/` on failure.
- All tests wait 300-500ms after interactions for Flutter animations.
