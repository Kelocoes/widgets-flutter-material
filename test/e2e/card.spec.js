// @ts-check
import { test, expect } from '@playwright/test';

const ROUTE = '/widget/card';

test.describe('Card Widget', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(ROUTE);
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.waitForTimeout(500);
  });

  test('CRD-01: page loads', async ({ page }) => {
    await expect(page).toHaveURL(/widget\/card/);
    await page.screenshot({ path: 'test-results/screenshots/crd-01-default.png' });
  });

  test('CRD-02: code panel shows Card(', async ({ page }) => {
    const code = await page.locator('flt-semantics').filter({ hasText: 'Card(' }).textContent();
    expect(code).toContain('Card(');
  });

  test('CRD-40: reset button works', async ({ page }) => {
    await page.getByText('Reset to Defaults').click();
    await page.waitForTimeout(300);
    await page.screenshot({ path: 'test-results/screenshots/crd-40-reset.png' });
  });
});
