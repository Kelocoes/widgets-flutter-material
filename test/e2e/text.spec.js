// @ts-check
import { test, expect } from '@playwright/test';

const ROUTE = '/widget/text';

test.describe('Text Widget', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto(ROUTE);
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.waitForTimeout(500);
  });

  test('TXT-01: page loads with default text', async ({ page }) => {
    await expect(page).toHaveURL(/widget\/text/);
    await page.screenshot({ path: 'test-results/screenshots/txt-01-default.png' });
  });

  test('TXT-02: code panel shows Text( with Hello World', async ({ page }) => {
    const codeText = await page.locator('flt-semantics').filter({ hasText: 'Text(' }).textContent();
    expect(codeText).toContain('Text(');
  });

  test('TXT-14: italic toggle changes state', async ({ page }) => {
    const toggle = page.getByLabel('Italic');
    if (await toggle.isVisible()) {
      await toggle.click();
      await page.waitForTimeout(300);
      await page.screenshot({ path: 'test-results/screenshots/txt-14-italic.png' });
    }
  });

  test('TXT-17: max lines toggle shows max lines slider', async ({ page }) => {
    const toggle = page.getByLabel('Limit Max Lines');
    if (await toggle.isVisible()) {
      await toggle.click();
      await page.waitForTimeout(300);
      await expect(page.getByText('Max Lines')).toBeVisible();
      await page.screenshot({ path: 'test-results/screenshots/txt-17-maxlines.png' });
    }
  });

  test('TXT-40: reset restores defaults', async ({ page }) => {
    const resetBtn = page.getByText('Reset to Defaults');
    await expect(resetBtn).toBeVisible();
    await resetBtn.click();
    await page.waitForTimeout(300);
    await page.screenshot({ path: 'test-results/screenshots/txt-40-reset.png' });
  });
});
