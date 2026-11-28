import { chromium } from '@playwright/test';
import path from 'path';

async function testAeroBot() {
  const browser = await chromium.launch({ channel: 'chrome', headless: true });

  // 1. Desktop Test
  console.log('Testing AeroBot on Desktop (1440x900)...');
  const desktopCtx = await browser.newContext({ viewport: { width: 1440, height: 900 } });
  const desktopPage = await desktopCtx.newPage();
  await desktopPage.goto('http://localhost:3000/', { waitUntil: 'networkidle' });

  // Find floating button and open
  const launcher = desktopPage.locator('button[aria-label="Open AeroBot AI Assistant"]');
  await launcher.click();
  await desktopPage.waitForTimeout(500);

  // Send a message
  const input = desktopPage.locator('input[placeholder*="Ask AeroBot"]');
  await input.fill('Find pool for AP101');
  await desktopPage.keyboard.press('Enter');
  await desktopPage.waitForTimeout(1000);

  // Take screenshot with pool match card
  await desktopPage.screenshot({
    path: path.resolve('public/redesign-screenshots/aerobot_desktop_pool.png'),
  });
  console.log('Saved aerobot_desktop_pool.png');

  // Click Quick Reply "Explain T-45 guarantee"
  const t45Chip = desktopPage.locator('button:has-text("What is T-45?"), button:has-text("Explain T-45 guarantee")').first();
  if (await t45Chip.count() > 0) {
    await t45Chip.click();
    await desktopPage.waitForTimeout(1000);
    await desktopPage.screenshot({
      path: path.resolve('public/redesign-screenshots/aerobot_desktop_t45.png'),
    });
    console.log('Saved aerobot_desktop_t45.png');
  }

  // 2. Mobile Test (390x844)
  console.log('Testing AeroBot on Mobile (390x844)...');
  const mobileCtx = await browser.newContext({ viewport: { width: 390, height: 844 } });
  const mobilePage = await mobileCtx.newPage();
  await mobilePage.goto('http://localhost:3000/', { waitUntil: 'networkidle' });

  const mobileLauncher = mobilePage.locator('button[aria-label="Open AeroBot AI Assistant"]');
  await mobileLauncher.click();
  await mobilePage.waitForTimeout(500);

  await mobilePage.screenshot({
    path: path.resolve('public/redesign-screenshots/aerobot_mobile_open.png'),
  });
  console.log('Saved aerobot_mobile_open.png');

  await browser.close();
  console.log('AeroBot browser verification complete!');
}

testAeroBot().catch(console.error);
