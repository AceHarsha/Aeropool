import { cpSync, mkdirSync, rmSync, writeFileSync } from 'node:fs';
import { resolve } from 'node:path';
import { execFileSync } from 'node:child_process';
const root = resolve(import.meta.dirname, '..'), source = resolve(root, 'apps/web'), target = resolve(root, '.mobile/web');
const backend = process.env.NEXT_PUBLIC_API_BASE_URL;
if (!backend || ['localhost', '127.0.0.1', '::1'].includes(new URL(backend).hostname)) throw new Error('Set NEXT_PUBLIC_API_BASE_URL to a phone-reachable API URL ending in /api/v1.');
if (!new URL(backend).pathname.endsWith('/api/v1')) throw new Error('API URL must end in /api/v1.');
rmSync(target, { recursive: true, force: true }); mkdirSync(target, { recursive: true });
for (const name of ['src', 'tsconfig.json', 'next-env.d.ts', 'tailwind.config.js', 'postcss.config.js']) cpSync(resolve(source, name), resolve(target, name), { recursive: true });
// Preserve dynamic website URLs in apps/web; Android uses the equivalent static query screens.
rmSync(resolve(target, 'src/app/pools/[id]'), { recursive: true });
writeFileSync(resolve(target, 'next.config.mjs'), `export default { output: 'export', trailingSlash: true, images: { unoptimized: true }, transpilePackages: ['@aeropool/shared'] };\n`);
execFileSync(resolve(root, 'node_modules/.bin/next'), ['build', target], { cwd: root, stdio: 'inherit', env: process.env });
rmSync(resolve(source, 'out'), { recursive: true, force: true });
cpSync(resolve(target, 'out'), resolve(source, 'out'), { recursive: true });
