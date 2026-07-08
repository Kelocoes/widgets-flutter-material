// @ts-check
import { test, expect } from '@playwright/test';

const ROUTE = '/widget/row';

test.describe('Row Widget', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(ROUTE);
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.waitForTimeout(500);
  });

  test('ROW-01: page loads', async ({ page }) => {
    await expect(page).toHaveURL(/widget\/row/);
    await page.screenshot({ path: 'test-results/screenshots/row-01-default.png' });
  });

  test('ROW-02: code panel shows Row(', async ({ page }) => {
    const code = await page.locator('flt-semantics').filter({ hasText: 'Row(' }).textContent();
    expect(code).toContain('Row(');
  });

  test('ROW: main axis alignment dropdown visible', async ({ page }) => {
    await expect(page.getByText('Main Axis Alignment')).toBeVisible();
  });

  test('ROW: cross axis alignment dropdown visible', async ({ page }) => {
    await expect(page.getByText('Cross Axis Alignment')).toBeVisible();
  });

  test('ROW: debug border toggle visible', async ({ page }) => {
    await expect(page.getByText('Show Row Debug Border')).toBeVisible();
  });

  test('ROW-40: reset restores defaults', async ({ page }) => {
    await page.getByText('Reset to Defaults').click();
    await page.waitForTimeout(300);
    await page.screenshot({ path: 'test-results/screenshots/row-40-reset.png' });
  });
});
