import { mkdtempSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { resolve } from 'node:path';
import { execFileSync } from 'node:child_process';
const dir = mkdtempSync(resolve(tmpdir(), 'aeropool-tests-'));
writeFileSync(resolve(dir, 'test.db'), '');
const env = { ...process.env, DATABASE_URL: `file:${dir}/test.db`, DEMO_MODE: 'true' };
try {
  execFileSync('npm', ['run', 'build', '--workspace=packages/shared'], { stdio: 'inherit', env });
  execFileSync('npx', ['prisma', 'db', 'push', '--schema', 'apps/api/prisma/schema.prisma'], { stdio: 'inherit', env });
  execFileSync('npx', ['vitest', 'run', '--no-file-parallelism'], { stdio: 'inherit', env });
} finally { rmSync(dir, { recursive: true, force: true }); }
