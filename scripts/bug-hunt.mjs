import { chromium } from '@playwright/test';
import fs from 'fs';
import path from 'path';

const SCREENSHOT_DIR = path.resolve('public/audit-screenshots');
if (!fs.existsSync(SCREENSHOT_DIR)) {
  fs.mkdirSync(SCREENSHOT_DIR, { recursive: true });
}

const VIEWPORTS = [
  { name: 'desktop-1440', width: 1440, height: 900 },
  { name: 'desktop-1280', width: 1280, height: 720 },
  { name: 'tablet-768', width: 768, height: 1024 },
  { name: 'mobile-390', width: 390, height: 844 },
];

const bugLog = [];

function recordBug(id, severity, route, steps, expected, actual, rootCause, screenshot = '') {
  bugLog.push({ id, severity, route, steps, expected, actual, rootCause, screenshot });
  console.log(`[BUG DETECTED] ${id} (${severity}) on ${route}: ${actual}`);
}

async function runBugHunt() {
  console.log('🚀 Starting Phase 1 Comprehensive Bug Hunt...');
  const browser = await chromium.launch({ channel: 'chrome', headless: true });

  for (const vp of VIEWPORTS) {
    console.log(`\n--- Testing Viewport: ${vp.name} (${vp.width}x${vp.height}) ---`);
    const context = await browser.newContext({
      viewport: { width: vp.width, height: vp.height },
      userAgent: 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36',
    });
    const page = await context.newPage();

    const consoleErrors = [];
    const failedRequests = [];
    page.on('console', msg => {
      if (msg.type() === 'error') consoleErrors.push(msg.text());
    });
    page.on('requestfailed', req => {
      failedRequests.push({ url: req.url(), error: req.failure()?.errorText });
    });

    // 1. Audit Home Page & IST Clock
    console.log(`Checking Home Page & Clock at ${vp.name}...`);
    await page.goto('http://localhost:3000/', { waitUntil: 'networkidle' });
    const clockText = await page.locator('header, .bg-navy-900').innerText().catch(() => '');
    const clockMatches = clockText.match(/\b\d{1,2}:\d{2}(:\d{2})?\s*(AM|PM)?\s*IST\b/i) || clockText.includes('--:--');
    
    // Check if clock ticks
    const initialClockEl = page.locator('span:has-text("IST")');
    let clockTicks = false;
    if (await initialClockEl.count() > 0) {
      const t1 = await initialClockEl.first().innerText();
      await page.waitForTimeout(2100);
      const t2 = await initialClockEl.first().innerText();
      if (t1 !== t2) clockTicks = true;
      console.log(`Clock read: "${t1}" -> after 2s: "${t2}" (ticks: ${clockTicks})`);
      if (t1.includes('--:--') || !clockTicks) {
        const ss = `clock-${vp.name}.png`;
        await page.screenshot({ path: path.join(SCREENSHOT_DIR, ss) });
        recordBug(
          'BUG-CLOCK-01',
          'Medium',
          '/',
          'Load home page and observe top IST clock over 2 seconds',
          'Clock should display live IST time and tick every second',
          `Clock text is "${t1}" and does not advance by seconds`,
          'DemoTopBar only formats mockNow without a 1-second active ticker interval',
          ss
        );
      }
    }

    // 2. Audit Desktop Layout (Check for artificial mobile column on desktop)
    if (vp.width >= 1200) {
      const mainEl = page.locator('main');
      const box = await mainEl.boundingBox();
      if (box && box.width <= 500) {
        const ss = `layout-${vp.name}.png`;
        await page.screenshot({ path: path.join(SCREENSHOT_DIR, ss) });
        recordBug(
          'BUG-LAYOUT-01',
          'High',
          '/',
          `Load application at ${vp.width}x${vp.height} desktop viewport`,
          'App should expand to a full-width/centered responsive container (max-w-7xl) with multi-column layout and top desktop navigation',
          `App is constrained inside a narrow mobile column (max-w-md: ${Math.round(box.width)}px) with a mobile bottom tab bar`,
          'Layout uses hardcoded max-w-md and fixed bottom-nav without responsive desktop breakpoints',
          ss
        );
      }
    }

    // 3. Audit /city Route
    console.log(`Checking /city at ${vp.name}...`);
    await page.goto('http://localhost:3000/city', { waitUntil: 'networkidle' });
    const cityText = await page.locator('main').innerText().catch(() => '');
    if (cityText.includes('Loading City Rides…') || cityText.includes('Loading City Rides...')) {
      const ss = `city-stuck-${vp.name}.png`;
      await page.screenshot({ path: path.join(SCREENSHOT_DIR, ss) });
      recordBug(
        'BUG-CITY-01',
        'High',
        '/city',
        'Navigate to /city',
        'City Rides interface should render promptly with vehicle selection and pickup/drop inputs',
        'Page is stuck on "Loading City Rides…"',
        'Suspense boundary fallback without client-side hydration recovery or missing local fallback data',
        ss
      );
    }

    // 4. Audit Login Page
    console.log(`Checking /login at ${vp.name}...`);
    await page.goto('http://localhost:3000/login', { waitUntil: 'networkidle' });

    // Test Seeded Profile 1: Aarav
    const aaravBtn = page.locator('button:has-text("Aarav Sharma")');
    if (await aaravBtn.count() > 0) {
      await aaravBtn.click();
      await page.waitForTimeout(1500);
      const urlAfterAarav = page.url();
      const userStored = await page.evaluate(() => localStorage.getItem('aeropool_user'));
      console.log(`Aarav click url: ${urlAfterAarav}, userStored: ${!!userStored}`);
      if (!urlAfterAarav.includes('/trip/new') && !urlAfterAarav.includes('/pools')) {
        const ss = `login-aarav-${vp.name}.png`;
        await page.screenshot({ path: path.join(SCREENSHOT_DIR, ss) });
        recordBug(
          'BUG-AUTH-01',
          'Critical',
          '/login',
          'Click Aarav Sharma seeded profile card',
          'Should authenticate as Aarav Sharma and redirect to /trip/new',
          `Did not redirect, stayed on ${urlAfterAarav}`,
          'Auth handler or navigation failure',
          ss
        );
      }
    }

    // Return to login and test Corporate Email validation
    await page.goto('http://localhost:3000/login', { waitUntil: 'networkidle' });
    const emailInput = page.locator('input[type="email"]');
    const submitBtn = page.locator('button:has-text("Continue with Work Email")');

    // Test invalid personal email
    if (await emailInput.count() > 0) {
      await emailInput.fill('aarav@gmail.com');
      // If personal email allowed or rejected, check behavior
      await emailInput.fill('');
      const isSubmitDisabled = await submitBtn.isDisabled();
      if (!isSubmitDisabled) {
        recordBug(
          'BUG-AUTH-02',
          'Low',
          '/login',
          'Leave email empty',
          'Submit button should be disabled when email is empty',
          'Submit button was enabled',
          'Missing disabled attribute check'
        );
      }
    }

    // 5. Test Neha Kapoor Fallback Scenario
    console.log(`Checking Neha Fallback Flow at ${vp.name}...`);
    await page.goto('http://localhost:3000/demo', { waitUntil: 'networkidle' });
    const nehaScenarioBtn = page.locator('button:has-text("Scenario B"), div:has-text("Scenario B")');
    if (await nehaScenarioBtn.count() > 0) {
      await nehaScenarioBtn.first().click();
      await page.waitForTimeout(1500);
      console.log(`Scenario B clicked, URL: ${page.url()}`);
    }

    await context.close();
  }

  await browser.close();

  // Save report
  fs.writeFileSync('BUG_REPORT.json', JSON.stringify(bugLog, null, 2));
  console.log(`\n✅ Bug hunt completed. Found ${bugLog.length} unique issues.`);
}

runBugHunt().catch(err => {
  console.error('Bug hunt failed with error:', err);
  process.exit(1);
});
