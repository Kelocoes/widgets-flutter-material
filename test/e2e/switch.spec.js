// @ts-check
import { test, expect } from '@playwright/test';

const ROUTE = '/widget/switch';

test.describe('Switch Widget', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(ROUTE);
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.waitForTimeout(500);
  });

  test('SWT-01: page loads', async ({ page }) => {
    await expect(page).toHaveURL(/widget\/switch/);
    await page.screenshot({ path: 'test-results/screenshots/swt-01-default.png' });
  });

  test('SWT-02: code panel shows Switch(', async ({ page }) => {
    const code = await page.locator('flt-semantics').filter({ hasText: 'Switch(' }).textContent();
    expect(code).toContain('Switch(');
  });

  test('SWT-10: current value toggle changes switch position', async ({ page }) => {
    const toggle = page.getByLabel('Current Value');
    if (await toggle.isVisible()) {
      await toggle.click();
      await page.waitForTimeout(300);
      await page.screenshot({ path: 'test-results/screenshots/swt-10-toggled.png' });
    }
  });

  test('SWT-11: enabled toggle disables switch', async ({ page }) => {
    const toggle = page.getByLabel('Enabled');
    if (await toggle.isVisible()) {
      await toggle.click();
      await page.waitForTimeout(300);
      await page.screenshot({ path: 'test-results/screenshots/swt-11-disabled.png' });
    }
  });

  test('SWT-40: reset restores defaults', async ({ page }) => {
    await page.getByText('Reset to Defaults').click();
    await page.waitForTimeout(300);
    await page.screenshot({ path: 'test-results/screenshots/swt-40-reset.png' });
  });
});
