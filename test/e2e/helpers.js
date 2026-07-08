// helpers.js — shared utilities for flutter-design E2E tests

/**
 * Navigate to a widget doc page and wait for Flutter to render.
 * @param {import('@playwright/test').Page} page
 * @param {string} widgetRoute - e.g. 'container', 'button', 'text'
 */
export async function navigateToWidget(page, widgetRoute) {
  await page.goto(`/widget/${widgetRoute}`);
  // Wait for Flutter app shell to render (app bar title visible)
  await page.waitForSelector('flt-semantics', { timeout: 10_000 });
  // Additional wait for animations to settle
  await page.waitForTimeout(500);
}

/**
 * Get the text content of the code panel area.
 * @param {import('@playwright/test').Page} page
 * @returns {Promise<string>}
 */
export async function getCodePanelText(page) {
  // The code viewer renders inside a SelectionArea with SelectableText.rich
  // Try to find the code content region
  const codeArea = page.locator('flt-semantics-container').filter({ hasText: 'Dart' }).first();
  return codeArea.textContent();
}

/**
 * Wait for Flutter animations to complete.
 * @param {import('@playwright/test').Page} page
 */
export async function waitForAnimation(page) {
  await page.waitForTimeout(300);
}

/**
 * Click a Flutter semantics element by its label text.
 * @param {import('@playwright/test').Page} page
 * @param {string} label
 */
export async function clickByLabel(page, label) {
  await page.getByLabel(label).click();
  await waitForAnimation(page);
}

/**
 * Take a screenshot for visual comparison.
 * @param {import('@playwright/test').Page} page
 * @param {string} name
 */
export async function screenshot(page, name) {
  await page.screenshot({ path: `test-results/screenshots/${name}.png` });
}
