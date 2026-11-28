import { chromium } from '@playwright/test';
import fs from 'fs';
import path from 'path';

const outDir = path.resolve('public/redesign-screenshots');
if (!fs.existsSync(outDir)) {
  fs.mkdirSync(outDir, { recursive: true });
}

const viewports = [
  { name: '1920x1080', width: 1920, height: 1080 },
  { name: '1440x900', width: 1440, height: 900 },
  { name: '1280x720', width: 1280, height: 720 },
  { name: '768x1024', width: 768, height: 1024 },
  { name: '390x844', width: 390, height: 844 },
];

const routes = [
  { path: '/', name: 'home' },
  { path: '/login', name: 'login' },
  { path: '/city', name: 'city' },
  { path: '/demo', name: 'demo' },
  { path: '/trip/new', name: 'trip_new' },
];

async function capture() {
  const browser = await chromium.launch({ channel: 'chrome', headless: true });
  
  for (const vp of viewports) {
    const context = await browser.newContext({ viewport: { width: vp.width, height: vp.height } });
    const page = await context.newPage();

    for (const r of routes) {
      console.log(`Capturing ${r.name} @ ${vp.name}...`);
      await page.goto(`http://localhost:3000${r.path}`, { waitUntil: 'networkidle' });
      await page.waitForTimeout(500);
      const filename = `${r.name}_${vp.name}.png`;
      await page.screenshot({ path: path.join(outDir, filename), fullPage: false });
    }
    await context.close();
  }

  await browser.close();
  console.log('Screenshots captured in', outDir);
}

capture().catch(console.error);
