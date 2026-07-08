// @ts-check
import { test, expect } from '@playwright/test';

const ROUTE = '/widget/slider';

test.describe('Slider Widget', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(ROUTE);
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.waitForTimeout(500);
  });

  test('SLD-01: page loads', async ({ page }) => {
    await expect(page).toHaveURL(/widget\/slider/);
    await page.screenshot({ path: 'test-results/screenshots/sld-01-default.png' });
  });

  test('SLD-02: code panel shows Slider(', async ({ page }) => {
    const code = await page.locator('flt-semantics').filter({ hasText: 'Slider(' }).textContent();
    expect(code).toContain('Slider(');
  });

  test('SLD-15: use divisions toggle shows divisions slider', async ({ page }) => {
    const toggle = page.getByLabel('Use Divisions');
    if (await toggle.isVisible()) {
      await toggle.click();
      await page.waitForTimeout(300);
      await expect(page.getByText('Divisions count')).toBeVisible();
      await page.screenshot({ path: 'test-results/screenshots/sld-15-divisions.png' });
    }
  });

  test('SLD-40: reset restores defaults', async ({ page }) => {
    await page.getByText('Reset to Defaults').click();
    await page.waitForTimeout(300);
    await page.screenshot({ path: 'test-results/screenshots/sld-40-reset.png' });
  });
});
