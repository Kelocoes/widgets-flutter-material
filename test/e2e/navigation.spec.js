// @ts-check
import { test, expect } from '@playwright/test';

test.describe('Navigation', () => {
  test('NAV-01: default route redirects to /widget/container', async ({ page }) => {
    await page.goto('/');
    await page.waitForURL('**/widget/container', { timeout: 10_000 });
    await expect(page).toHaveURL(/widget\/container/);
  });

  test('NAV-02: sidebar is visible on initial load', async ({ page }) => {
    await page.goto('/widget/container');
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    // Sidebar should contain widget category names
    await expect(page.getByText('Flutter Design')).toBeVisible({ timeout: 8_000 });
  });

  test('NAV-03: clicking Text in sidebar updates URL', async ({ page }) => {
    await page.goto('/widget/container');
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.getByText('Text', { exact: true }).first().click();
    await page.waitForURL('**/widget/text', { timeout: 8_000 });
    await expect(page).toHaveURL(/widget\/text/);
  });

  test('NAV-04: sidebar collapse toggle hides sidebar', async ({ page }) => {
    await page.goto('/widget/container');
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    // Click the menu/hamburger button (tooltip: 'Collapse Sidebar')
    const menuBtn = page.getByLabel('Collapse Sidebar');
    await menuBtn.click();
    await page.waitForTimeout(400);
    // After collapse, 'Flutter Design' text should not be visible
    await expect(page.getByText('Flutter Design')).not.toBeVisible();
  });

  test('NAV-05: sidebar re-expand restores sidebar', async ({ page }) => {
    await page.goto('/widget/container');
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.getByLabel('Collapse Sidebar').click();
    await page.waitForTimeout(300);
    await page.getByLabel('Expand Sidebar').click();
    await page.waitForTimeout(400);
    await expect(page.getByText('Flutter Design')).toBeVisible();
  });

  test('NAV-06: direct URL navigation loads correct widget', async ({ page }) => {
    await page.goto('/widget/card');
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await expect(page).toHaveURL(/widget\/card/);
  });

  test('NAV-07: unknown route shows error state', async ({ page }) => {
    await page.goto('/widget/unknown-widget-xyz-999');
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await expect(page.getByText('Widget not found')).toBeVisible({ timeout: 8_000 });
  });

  test('NAV-08: documentation drawer opens on icon click', async ({ page }) => {
    await page.goto('/widget/container');
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.getByLabel('View Documentation Sheet').click();
    await page.waitForTimeout(500);
    await expect(page.getByText('Documentation')).toBeVisible({ timeout: 6_000 });
  });

  test('NAV-09: documentation drawer closes on close button', async ({ page }) => {
    await page.goto('/widget/container');
    await page.waitForSelector('flt-semantics', { timeout: 10_000 });
    await page.getByLabel('View Documentation Sheet').click();
    await page.waitForTimeout(400);
    await page.getByLabel('close').click();
    await page.waitForTimeout(400);
    // Documentation title should no longer be visible
    await expect(page.getByText('Documentation')).not.toBeVisible();
  });
});
