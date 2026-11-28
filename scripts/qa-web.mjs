import { chromium, expect } from '@playwright/test';
import { mkdirSync } from 'node:fs';
mkdirSync('dist/android/qa', { recursive: true });
const browser = await chromium.launch({ executablePath: '/Applications/Google Chrome.app/Contents/MacOS/Google Chrome', headless: true });
const context = await browser.newContext({ viewport: { width: 390, height: 844 } });
await context.addInitScript(() => localStorage.setItem('aeropool_api_url', 'http://localhost:4100/api/v1'));
const page = await context.newPage();
const errors = []; page.on('pageerror', e => errors.push(e.message));
await page.goto('http://localhost:4173');
await page.getByRole('link', { name: /City Rides.*Choose your ride/ }).click();
await page.getByLabel('Pickup', { exact: true }).fill('Connaught Place');
await page.getByLabel('Destination', { exact: true }).fill('India Gate');
await page.getByRole('button', { name: 'Compare rides' }).click();
await expect(page.getByRole('heading', { name: 'Choose your ride' })).toBeVisible();
await page.getByRole('button', { name: /Sedan.*159.8/ }).click();
await expect(page.getByRole('button', { name: /Book Now/ })).toContainText('159.8');
await page.screenshot({ path: 'dist/android/qa/city-390.png', fullPage: true });
await page.getByRole('button', { name: /Book Now/ }).click();
await expect(page.getByRole('heading', { name: 'Driver assigned', exact: true })).toBeVisible({ timeout: 15000 });
for (const name of ['Driver arriving', 'Driver arrived', 'Ride started', 'Ride completed']) {
  await page.getByRole('button', { name: `Demo: ${name}`, exact: true }).click();
  await expect(page.getByRole('heading', { name, exact: true })).toBeVisible();
}
await page.getByRole('button', { name: 'Rate 5 stars' }).click();
await expect(page.getByText('Your rating: 5/5')).toBeVisible();
await page.reload(); await expect(page.getByText('Your rating: 5/5')).toBeVisible();
await page.getByRole('link', { name: 'Ride again' }).click();
await expect(page.getByLabel('Pickup', { exact: true })).toHaveValue('Connaught Place');
await page.getByRole('button', { name: 'Compare rides' }).click();
await page.getByRole('button', { name: /Book Now/ }).click();
await expect(page.getByRole('heading', { name: 'Driver assigned', exact: true })).toBeVisible();
await page.getByRole('button', { name: 'Cancel ride', exact: true }).click();
await page.getByRole('button', { name: 'Confirm cancellation' }).click();
await expect(page.getByRole('heading', { name: 'Ride cancelled', exact: true })).toBeVisible();
for (const width of [360, 390, 430]) {
  await page.setViewportSize({ width, height: 844 });
  for (const route of ['/', '/city/', '/rides/', '/profile/']) {
    await page.goto(`http://localhost:4173${route}`);
    expect(await page.evaluate(() => document.documentElement.scrollWidth <= innerWidth)).toBe(true);
  }
}
await page.route('**/api/v1/rides/estimate', r => r.abort());
await page.goto('http://localhost:4173/city/');
await page.getByLabel('Pickup', { exact: true }).fill('Connaught Place');
await page.getByLabel('Destination', { exact: true }).fill('India Gate');
await page.getByRole('button', { name: 'Compare rides' }).click();
await expect(page.locator('.notice.error')).toContainText('Cannot reach AeroPool');
await page.unroute('**/api/v1/rides/estimate');
console.log('PASS: City sedan completion, rating, reload persistence, ride again, bike cancellation, 360/390/430px overflow, network failure.');
console.log('Browser runtime errors:', errors);
expect(errors).toEqual([]);
await browser.close();
