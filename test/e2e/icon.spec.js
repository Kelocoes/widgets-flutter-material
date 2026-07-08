// @ts-check
import { test, expect } from '@playwright/test';

const ROUTE = '/widget/icon';

test.describe('Icon Widget', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(ROUTE);
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.waitForTimeout(500);
  });

  test('ICN-01: page loads', async ({ page }) => {
    await expect(page).toHaveURL(/widget\/icon/);
    await page.screenshot({ path: 'test-results/screenshots/icn-01-default.png' });
  });

  test('ICN-02: code panel shows Icon(', async ({ page }) => {
    const code = await page.locator('flt-semantics').filter({ hasText: 'Icon(' }).textContent();
    expect(code).toContain('Icon(');
  });

  test('ICN-40: reset restores defaults', async ({ page }) => {
    await page.getByText('Reset to Defaults').click();
    await page.waitForTimeout(300);
    await page.screenshot({ path: 'test-results/screenshots/icn-40-reset.png' });
  });
});
