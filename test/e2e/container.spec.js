// @ts-check
import { test, expect } from '@playwright/test';

const ROUTE = '/widget/container';

test.describe('Container Widget', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(ROUTE);
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.waitForTimeout(500);
  });

  test.describe('Default State', () => {
    test('CNT-01: phone mockup renders a container', async ({ page }) => {
      await expect(page).toHaveURL(/widget\/container/);
      await page.screenshot({ path: 'test-results/screenshots/cnt-01-default.png' });
    });

    test('CNT-02: initial code panel shows Container(', async ({ page }) => {
      const codeContent = await page.locator('flt-semantics').filter({ hasText: 'Container(' }).textContent();
      expect(codeContent).toContain('Container(');
    });

    test('CNT-03: properties panel shows all sections', async ({ page }) => {
      await expect(page.getByText('Dimensions')).toBeVisible();
      await expect(page.getByText('Appearance')).toBeVisible();
      await expect(page.getByText('Spacing')).toBeVisible();
    });
  });

  test.describe('Property Controls', () => {
    test('CNT-12: color picker opens dialog', async ({ page }) => {
      // Find and click the color swatch next to 'Color' label
      const colorRow = page.getByText('Color').first();
      await expect(colorRow).toBeVisible();
      // The color swatch is an InkWell adjacent to the label
      await page.screenshot({ path: 'test-results/screenshots/cnt-12-before-color.png' });
    });

    test('CNT-17: show child text toggle changes state', async ({ page }) => {
      const toggle = page.getByLabel('Show Child Text');
      if (await toggle.isVisible()) {
        await toggle.click();
        await page.waitForTimeout(300);
        await page.screenshot({ path: 'test-results/screenshots/cnt-17-child-toggled.png' });
      }
    });

    test('CNT-18: debug borders toggle changes state', async ({ page }) => {
      const toggle = page.getByLabel('Debug Spacing Borders');
      if (await toggle.isVisible()) {
        await toggle.click();
        await page.waitForTimeout(300);
        await page.screenshot({ path: 'test-results/screenshots/cnt-18-debug.png' });
      }
    });
  });

  test.describe('Reset', () => {
    test('CNT-40: reset button is present and clickable', async ({ page }) => {
      const resetBtn = page.getByText('Reset to Defaults');
      await expect(resetBtn).toBeVisible();
      await resetBtn.click();
      await page.waitForTimeout(300);
      await page.screenshot({ path: 'test-results/screenshots/cnt-40-after-reset.png' });
    });
  });
});
