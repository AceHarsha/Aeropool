import { PrismaClient } from '@prisma/client';
import { seedDatabase } from '../src/services/seed/seedService.js';

const prisma = new PrismaClient();

if (process.argv[1]?.endsWith('seed.ts')) {
  seedDatabase('SUCCESSFUL_POOL', prisma)
    .catch((e) => {
      console.error(e);
      process.exit(1);
    })
    .finally(async () => {
      await prisma.$disconnect();
    });
}

export { seedDatabase };
