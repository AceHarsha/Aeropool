import { chromium } from '@playwright/test';

async function deepAudit() {
  const browser = await chromium.launch({ channel: 'chrome', headless: true });
  const page = await browser.newPage();
  const logs = [];

  page.on('console', msg => {
    if (msg.type() === 'error') console.log('PAGE ERROR:', msg.text());
  });

  console.log('\n=== 1. Testing Neha & Riya Logins ===');
  await page.goto('http://localhost:3000/login');
  
  // Test Neha
  const nehaBtn = page.locator('button:has-text("Neha Kapoor")');
  await nehaBtn.click();
  await page.waitForTimeout(1000);
  console.log('After Neha click URL:', page.url());
  const nehaUser = await page.evaluate(() => localStorage.getItem('aeropool_user'));
  console.log('Neha user in localStorage:', JSON.parse(nehaUser || '{}').displayName);

  // Test Logout
  await page.goto('http://localhost:3000/profile');
  const signOutBtn = page.locator('button:has-text("Sign out")');
  if (await signOutBtn.count() > 0) {
    await signOutBtn.click();
    console.log('Signed out successfully');
  }

  // Test Riya
  await page.goto('http://localhost:3000/login');
  const riyaBtn = page.locator('button:has-text("Riya Mehta")');
  await riyaBtn.click();
  await page.waitForTimeout(1000);
  console.log('After Riya click URL:', page.url());
  const riyaUser = await page.evaluate(() => localStorage.getItem('aeropool_user'));
  console.log('Riya user in localStorage:', JSON.parse(riyaUser || '{}').displayName);

  // Test Work Email with personal email (e.g. gmail)
  await page.goto('http://localhost:3000/login');
  const emailInput = page.locator('input[type="email"]');
  const submitBtn = page.locator('button:has-text("Continue with Work Email")');
  await emailInput.fill('user@gmail.com');
  await submitBtn.click();
  await page.waitForTimeout(1000);
  console.log('After personal email submit URL:', page.url());
  // Does it warn that personal domains are not corporate emails?
  // Let's check:
  const isPersonalAccepted = page.url().includes('/trip/new');
  console.log('Was personal domain accepted without corporate domain check?', isPersonalAccepted);

  console.log('\n=== 2. Testing /city vehicle selection & quote ===');
  await page.goto('http://localhost:3000/city');
  const pickupInput = page.locator('input[placeholder*="Search or enter"]');
  const estimateBtn = page.locator('button:has-text("See estimates"), button:has-text("Get Estimate")');
  console.log('Pickup input count:', await pickupInput.count());
  console.log('Estimate button count:', await estimateBtn.count());

  console.log('\n=== 3. Testing Airport Pool Booking Flow (Aarav) ===');
  await page.goto('http://localhost:3000/login');
  await page.locator('button:has-text("Aarav Sharma")').click();
  await page.waitForTimeout(1000);

  // On /trip/new
  const findRidesBtn = page.locator('button:has-text("Find Compatible Pools"), button[type="submit"]');
  console.log('Find pools button count:', await findRidesBtn.count());
  if (await findRidesBtn.count() > 0) {
    await findRidesBtn.first().click();
    await page.waitForTimeout(1000);
    console.log('After trip/new submit URL:', page.url());
    
    // On /trip/flight
    const proceedBtn = page.locator('button:has-text("Find Matching Pools"), a:has-text("Find Matching Pools")');
    if (await proceedBtn.count() > 0) {
      await proceedBtn.click();
      await page.waitForTimeout(1000);
      console.log('After flight submit URL:', page.url());
    }
  }

  console.log('\n=== 4. Testing Demo Control Center Toggles ===');
  await page.goto('http://localhost:3000/demo');
  const clockAdvBtn = page.locator('button:has-text("+15m")');
  if (await clockAdvBtn.count() > 0) {
    await clockAdvBtn.click();
    await page.waitForTimeout(1000);
    const msg = await page.locator('.bg-emerald-50').innerText().catch(() => '');
    console.log('Advance clock message:', msg);
  }

  await browser.close();
}

deepAudit().catch(console.error);
