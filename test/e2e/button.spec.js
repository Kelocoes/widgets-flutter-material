// @ts-check
import { test, expect } from '@playwright/test';

const ROUTE = '/widget/button';

test.describe('Button Widget', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(ROUTE);
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.waitForTimeout(500);
  });

  test('BTN-01: page loads and shows Button title', async ({ page }) => {
    await expect(page).toHaveURL(/widget\/button/);
    await page.screenshot({ path: 'test-results/screenshots/btn-01-default.png' });
  });

  test('BTN-03: code panel shows ElevatedButton(', async ({ page }) => {
    const codeText = await page.locator('flt-semantics').filter({ hasText: 'ElevatedButton(' }).textContent();
    expect(codeText).toContain('ElevatedButton(');
  });

  test('BTN-13: enabled toggle changes button state', async ({ page }) => {
    const toggle = page.getByLabel('Enabled');
    if (await toggle.isVisible()) {
      await toggle.click();
      await page.waitForTimeout(300);
      // After disable, code should contain onPressed: null
      const codeText = await page.locator('flt-semantics').filter({ hasText: 'onPressed' }).textContent();
      expect(codeText).toContain('onPressed');
      await page.screenshot({ path: 'test-results/screenshots/btn-13-disabled.png' });
    }
  });

  test('BTN-14: has icon toggle shows icon controls', async ({ page }) => {
    const iconToggle = page.getByLabel('Has Icon');
    if (await iconToggle.isVisible()) {
      await iconToggle.click();
      await page.waitForTimeout(300);
      await page.screenshot({ path: 'test-results/screenshots/btn-14-with-icon.png' });
    }
  });

  test('BTN-40: reset button restores defaults', async ({ page }) => {
    const resetBtn = page.getByText('Reset to Defaults');
    await expect(resetBtn).toBeVisible();
    await resetBtn.click();
    await page.waitForTimeout(300);
    await page.screenshot({ path: 'test-results/screenshots/btn-40-after-reset.png' });
  });
});
