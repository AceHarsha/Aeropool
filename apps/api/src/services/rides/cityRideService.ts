import { CITY_LOCATIONS, CITY_VEHICLE_TYPES, RideEstimateItem } from '@aeropool/shared';
import { prisma } from '../../prisma.js';
import { randomUUID } from 'node:crypto';

// Symmetric seeded demo road-distance matrix; never presented as live routing.
const distances = [
  [0, 4.2, 28, 30, 18, 12, 19, 6.1], [4.2, 0, 27, 29, 17, 10, 17, 2.8],
  [28, 27, 0, 2.6, 10, 19, 40, 25], [30, 29, 2.6, 0, 12, 21, 42, 27],
  [18, 17, 10, 12, 0, 12, 32, 16], [12, 10, 19, 21, 12, 0, 23, 8],
  [19, 17, 40, 42, 32, 23, 0, 18], [6.1, 2.8, 25, 27, 16, 8, 18, 0],
];
const locate = (value: string) => CITY_LOCATIONS.findIndex(l => l.id === value || l.name.toLowerCase() === value.trim().toLowerCase());
export function normalizeLocation(value: string) {
  const index = locate(value);
  return index < 0 ? value.trim().replace(/\s+/g, ' ') : CITY_LOCATIONS[index].name;
}
export function calculateCityDistance(pickup: string, drop: string) {
  if (normalizeLocation(pickup).toLowerCase() === normalizeLocation(drop).toLowerCase()) {
    throw Object.assign(new Error('Pickup and destination must be different.'), { status: 400 });
  }
  const a = locate(pickup), b = locate(drop);
  return a < 0 || b < 0 ? 8.5 : distances[a][b];
}
export function distanceSource(pickup: string, drop: string) {
  return locate(pickup) < 0 || locate(drop) < 0 ? 'CUSTOM_DEMO_DISTANCE' : 'SEEDED_ROUTE_MATRIX';
}
export function getEstimatesForDistance(distanceKm: number): RideEstimateItem[] {
  return CITY_VEHICLE_TYPES.map(v => {
    const baseFarePaise = v.base_fare_inr * 100;
    const distanceFarePaise = Math.round(v.per_km_inr * 100 * distanceKm);
    const estimatedFarePaise = baseFarePaise + distanceFarePaise;
    return { vehicleType: v.id, name: v.name, description: v.description, capacity: v.capacity, icon: v.icon,
      estimatedFareInr: estimatedFarePaise / 100, estimatedFarePaise, estimatedWaitMinutes: v.estimated_wait_minutes,
      distanceKm, baseFarePaise, distanceFarePaise, platformFeePaise: 0 };
  });
}
export async function seedCityData() {
  for (const l of CITY_LOCATIONS) {
    const { id, ...data } = l;
    await prisma.rideLocation.upsert({ where: { name: l.name }, update: {}, create: { ...data, id: randomUUID() } });
  }
  for (const [index, v] of CITY_VEHICLE_TYPES.entries()) {
    await prisma.rideVehicle.upsert({ where: { id: v.id }, update: {}, create: {
      id: v.id, name: v.name, capacity: v.capacity, baseFarePaise: v.base_fare_inr * 100,
      perKmPaise: v.per_km_inr * 100, waitMinutes: v.estimated_wait_minutes,
    }});
    if (!await prisma.rideDriver.findFirst({ where: { vehicleType: v.id } })) {
      await prisma.rideDriver.create({ data: { name: ['Rajesh', 'Aslam', 'Vikram', 'Amit', 'Gurpreet'][index],
        vehicleType: v.id, vehicleModel: ['Demo Bike', 'Demo Auto', 'Demo Mini', 'Demo Sedan', 'Demo SUV'][index],
        vehiclePlate: `DEMO-${v.id}`, phone: 'Not available (simulation)', rating: 4.8, isSimulated: true } });
    }
  }
}
export async function estimatesFromDatabase(distance: number) {
  const defaults = getEstimatesForDistance(distance);
  const vehicles = await prisma.rideVehicle.findMany();
  return defaults.map(item => {
    const v = vehicles.find(v => v.id === item.vehicleType);
    if (!v) return item;
    const distanceFarePaise = Math.round(v.perKmPaise * distance);
    const estimatedFarePaise = v.baseFarePaise + distanceFarePaise + v.platformFeePaise;
    return { ...item, baseFarePaise: v.baseFarePaise, distanceFarePaise, platformFeePaise: v.platformFeePaise,
      estimatedFarePaise, estimatedFareInr: estimatedFarePaise / 100, estimatedWaitMinutes: v.waitMinutes };
  });
}
