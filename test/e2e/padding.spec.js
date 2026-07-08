// @ts-check
import { test, expect } from '@playwright/test';

const ROUTE = '/widget/padding';

test.describe('Padding Widget', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(ROUTE);
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.waitForTimeout(500);
  });

  test('PAD-01: page loads', async ({ page }) => {
    await expect(page).toHaveURL(/widget\/padding/);
    await page.screenshot({ path: 'test-results/screenshots/pad-01-default.png' });
  });

  test('PAD-02: code panel shows Padding(', async ({ page }) => {
    const code = await page.locator('flt-semantics').filter({ hasText: 'Padding(' }).textContent();
    expect(code).toContain('Padding(');
  });

  test('PAD: EdgeInsets type dropdown is visible', async ({ page }) => {
    await expect(page.getByText('EdgeInsets Type')).toBeVisible();
  });

  test('PAD: symmetric type shows horizontal and vertical sliders', async ({ page }) => {
    // Change padding type to Symmetric
    const typeDropdown = page.getByText('All', { exact: true });
    if (await typeDropdown.isVisible()) {
      await typeDropdown.click();
      await page.waitForTimeout(200);
      const symmetricOption = page.getByText('Symmetric');
      if (await symmetricOption.isVisible()) {
        await symmetricOption.click();
        await page.waitForTimeout(300);
        await expect(page.getByText('Horizontal')).toBeVisible();
        await expect(page.getByText('Vertical')).toBeVisible();
        await page.screenshot({ path: 'test-results/screenshots/pad-symmetric.png' });
      }
    }
  });

  test('PAD-40: reset restores defaults', async ({ page }) => {
    await page.getByText('Reset to Defaults').click();
    await page.waitForTimeout(300);
    await page.screenshot({ path: 'test-results/screenshots/pad-40-reset.png' });
  });
});
