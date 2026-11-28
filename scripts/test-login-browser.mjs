import { chromium } from '@playwright/test';

async function main() {
  const browser = await chromium.launch({ channel: 'chrome', headless: true });
  const page = await browser.newPage();

  page.on('console', msg => console.log('BROWSER LOG:', msg.type(), msg.text()));
  page.on('pageerror', err => console.error('BROWSER ERROR:', err));
  page.on('requestfailed', req => console.error('REQ FAILED:', req.url(), req.failure()?.errorText));
  page.on('response', res => {
    if (res.url().includes('/api/')) {
      console.log('API RESPONSE:', res.status(), res.url());
    }
  });

  console.log('Navigating to http://localhost:3000/login ...');
  await page.goto('http://localhost:3000/login', { waitUntil: 'networkidle' });

  console.log('Finding Aarav profile button...');
  const aaravBtn = page.locator('button:has-text("Aarav Sharma")');
  console.log('Button found count:', await aaravBtn.count());

  await aaravBtn.click();
  console.log('Clicked Aarav Sharma button. Waiting 2 seconds...');
  await page.waitForTimeout(2000);

  console.log('Current URL after click:', page.url());
  const errorBox = page.locator('.bg-red-50');
  if (await errorBox.count() > 0) {
    console.log('Error displayed on screen:', await errorBox.innerText());
  }

  // Now test corporate email
  console.log('Testing corporate email form...');
  const emailInput = page.locator('input[type="email"]');
  await emailInput.fill('test@company.com');
  const submitBtn = page.locator('button[type="submit"]:has-text("Continue with Work Email")');
  await submitBtn.click();
  await page.waitForTimeout(2000);
  console.log('Current URL after corporate email submit:', page.url());
  if (await errorBox.count() > 0) {
    console.log('Error displayed on screen:', await errorBox.innerText());
  }

  await browser.close();
}

main().catch(err => {
  console.error('Script failed:', err);
  process.exit(1);
});
