import { _android, expect } from '@playwright/test';
import { execFileSync } from 'node:child_process';
import { writeFileSync } from 'node:fs';
const adb = `${process.env.HOME}/Library/Android/sdk/platform-tools/adb`;
const command = (...args) => execFileSync(adb, args, { encoding: 'utf8' }).trim();
async function connect() {
  const [device] = await _android.devices();
  const webview = await device.webView({ pkg: 'com.aeropool.app' });
  return { browser: { close: () => device.close() }, page: await webview.page() };
}
let { browser, page } = await connect();
console.log('Connected to actual Android WebView:', await page.title());
await expect(page.getByRole('link', { name: /Airport Pool.*Get Started/ })).toBeVisible();
// Validate default compiled LAN backend from Android before selecting isolated QA service.
expect(await page.evaluate(async () => (await (await fetch('http://10.16.200.224:4000/api/v1/rides/vehicle-types')).json()).success)).toBe(true);
await page.getByRole('link', { name: 'Profile', exact: true }).click();
await page.getByLabel('API address').fill('http://10.16.200.224:4100/api/v1');
await page.getByRole('button', { name: 'Test & save connection' }).click();
await expect(page.getByText('Connected. Backend address saved.')).toBeVisible();
await page.getByRole('link', { name: 'Home', exact: true }).click();
await page.getByRole('link', { name: /City Rides.*Choose your ride/ }).click();
await page.getByLabel('Pickup', { exact: true }).fill('Connaught Place');
await page.getByLabel('Destination', { exact: true }).fill('India Gate');
await page.getByRole('button', { name: 'Compare rides' }).click();
await page.getByRole('button', { name: /Auto Rickshaw/ }).click();
await page.getByRole('button', { name: /Book Now/ }).click();
await expect(page.getByRole('heading', { name: 'Driver assigned', exact: true })).toBeVisible({ timeout: 15000 });
for (const status of ['Driver arriving', 'Driver arrived', 'Ride started', 'Ride completed']) {
  await page.getByRole('button', { name: `Demo: ${status}`, exact: true }).click();
  await expect(page.getByRole('heading', { name: status, exact: true })).toBeVisible();
}
await page.getByRole('button', { name: 'Rate 4 stars' }).click();
await expect(page.getByText('Your rating: 4/5')).toBeVisible();
writeFileSync('dist/android/qa/android-completed.png', execFileSync(adb, ['exec-out', 'screencap', '-p']));
const token = await page.evaluate(() => localStorage.getItem('aeropool_token'));
await browser.close();
command('shell', 'am', 'force-stop', 'com.aeropool.app');
command('shell', 'am', 'start', '-W', '-n', 'com.aeropool.app/.MainActivity');
({ browser, page } = await connect());
await expect(page.getByRole('link', { name: 'My Rides', exact: true })).toBeVisible();
expect(await page.evaluate(() => localStorage.getItem('aeropool_token'))).toBe(token);
await page.getByRole('link', { name: 'My Rides', exact: true }).click();
await expect(page.getByText('Your rating: 4/5')).toBeVisible();
command('shell', 'input', 'keyevent', '4');
await expect(page.getByRole('link', { name: /Airport Pool.*Get Started/ })).toBeVisible();
console.log('PASS: APK default LAN connectivity; auto booking/completion/rating; process restart, saved session/history; Android hardware Back.');
console.log('Current URL:', page.url());
await browser.close();
