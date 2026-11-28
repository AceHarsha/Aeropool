import 'dotenv/config';
import { seedCityData } from '../src/services/rides/cityRideService.js';
import { prisma } from '../src/prisma.js';
seedCityData().finally(() => prisma.$disconnect());
