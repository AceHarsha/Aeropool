import { Request, Response, NextFunction } from 'express';
import { randomUUID } from 'node:crypto';
import { prisma } from '../prisma.js';
import { CITY_VEHICLE_TYPES, RideEstimateSchema, BookRideSchema, CancelRideSchema, RateRideSchema, AdvanceRideSchema } from '@aeropool/shared';
import { AuthenticatedRequest } from '../middleware/authMiddleware.js';
import { calculateCityDistance, normalizeLocation, distanceSource, estimatesFromDatabase } from '../services/rides/cityRideService.js';

const fail = (message: string, status = 400): never => { throw Object.assign(new Error(message), { status }); };
const include = { driver: true, events: { orderBy: { createdAt: 'asc' as const } } };
function dto(b: any) {
  return { ...b, booking_reference: b.bookingReference, pickup_location: b.pickupLocationName, drop_location: b.dropLocationName,
    vehicle_type: b.vehicleType, vehicle_name: b.vehicleName, distance_km: b.distanceKm, estimated_fare_paise: b.estimatedFarePaise,
    estimated_fare_inr: b.estimatedFarePaise / 100, estimated_wait_minutes: b.estimatedWaitMinutes,
    payment_method: b.paymentMethod, is_simulated: true, created_at: b.createdAt, user_rating: b.userRating,
    driver: b.driver ? { name: b.driver.name.split(' ')[0], rating: b.driver.rating,
      vehicle_model: b.driver.vehicleModel, vehicle_plate: b.driver.vehiclePlate, is_simulated: true } : null };
}
async function owned(req: AuthenticatedRequest, db: any = prisma) {
  const booking = await db.rideBooking.findFirst({ where: { id: req.params.id, userId: req.user!.id }, include });
  return booking || fail('Ride not found.', 404);
}
export async function getVehicleTypes(req: Request, res: Response) {
  res.json({ success: true, data: { vehicle_types: CITY_VEHICLE_TYPES } });
}
export async function getLocations(req: Request, res: Response, next: NextFunction) {
  try {
    const q = String(req.query.q || '').trim();
    const locations = await prisma.rideLocation.findMany({ where: q ? { OR: [{ name: { contains: q } }, { area: { contains: q } }] } : {}, orderBy: { isPopular: 'desc' } });
    res.json({ success: true, data: { locations } });
  } catch (e) { next(e); }
}
export async function estimateRide(req: Request, res: Response, next: NextFunction) {
  try {
    const input = RideEstimateSchema.parse(req.body);
    const pickup = normalizeLocation(input.pickup_location), drop = normalizeLocation(input.drop_location);
    const distance = calculateCityDistance(pickup, drop), estimates = await estimatesFromDatabase(distance);
    const quote = await prisma.rideQuote.create({ data: { pickupLocationName: pickup, dropLocationName: drop,
      distanceKm: distance, estimatesJson: JSON.stringify(estimates), expiresAt: new Date(Date.now() + 10 * 60000) } });
    res.json({ success: true, data: { quote_id: quote.id, expires_at: quote.expiresAt, pickup_location: pickup,
      drop_location: drop, distance_km: distance, distance_source: distanceSource(pickup, drop), estimates } });
  } catch (e) { next(e); }
}
export async function bookRide(req: AuthenticatedRequest, res: Response, next: NextFunction) {
  try {
    const input = BookRideSchema.parse(req.body), userId = req.user!.id;
    const key = input.idempotency_key || req.get('Idempotency-Key');
    if (!key || key.length < 8 || key.length > 100) fail('A valid Idempotency-Key is required.');
    const pickup = normalizeLocation(input.pickup_location), drop = normalizeLocation(input.drop_location);
    const result = await prisma.$transaction(async tx => {
      const existing = await tx.rideBooking.findFirst({ where: { userId, idempotencyKey: key }, include });
      if (existing) {
        if (existing.pickupLocationName !== pickup || existing.dropLocationName !== drop || existing.vehicleType !== input.vehicle_type || existing.paymentMethod !== input.payment_method || (existing.scheduledAt?.toISOString() || undefined) !== input.scheduled_at) fail('This submission key belongs to a different ride.', 409);
        return existing;
      }
      const distance = calculateCityDistance(pickup, drop);
      if (input.scheduled_at && new Date(input.scheduled_at).getTime() < Date.now() + 60000) fail('Schedule at least one minute in the future.');
      const config = await tx.rideVehicle.findUniqueOrThrow({ where: { id: input.vehicle_type } });
      let fare = config.baseFarePaise + Math.round(config.perKmPaise * distance) + config.platformFeePaise;
      if (input.quote_id) {
        const quote = await tx.rideQuote.findUnique({ where: { id: input.quote_id } });
        if (!quote || quote.expiresAt < new Date() || quote.pickupLocationName !== pickup || quote.dropLocationName !== drop) fail('Quote expired or changed. Please request a new estimate.', 409);
        fare = JSON.parse(quote!.estimatesJson).find((x: any) => x.vehicleType === input.vehicle_type).estimatedFarePaise;
      }
      const locations = await tx.rideLocation.findMany({ where: { name: { in: [pickup, drop] } } });
      return tx.rideBooking.create({ data: { userId, idempotencyKey: key, bookingReference: `CITY-${randomUUID().slice(0, 12).toUpperCase()}`,
        pickupLocationName: pickup, dropLocationName: drop, pickupLocationId: locations.find(x => x.name === pickup)?.id,
        dropLocationId: locations.find(x => x.name === drop)?.id, vehicleType: input.vehicle_type, vehicleName: config.name,
        distanceKm: distance, estimatedFarePaise: fare, estimatedWaitMinutes: config.waitMinutes, paymentMethod: input.payment_method,
        scheduledAt: input.scheduled_at ? new Date(input.scheduled_at) : null, quoteId: input.quote_id,
        status: 'REQUESTED', isSimulated: true, events: { create: { status: 'REQUESTED' } } }, include });
    });
    res.status(201).json({ success: true, data: { booking: dto(result) } });
  } catch (e) { next(e); }
}
export async function getBookingById(req: AuthenticatedRequest, res: Response, next: NextFunction) {
  try { res.json({ success: true, data: { booking: dto(await owned(req)) } }); } catch (e) { next(e); }
}
export async function getRideHistory(req: AuthenticatedRequest, res: Response, next: NextFunction) {
  try {
    const rides = await prisma.rideBooking.findMany({ where: { userId: req.user!.id }, include, orderBy: { createdAt: 'desc' } });
    const airport = await prisma.poolMember.findMany({ where: { userId: req.user!.id }, include: { pool: true } });
    const fallbacks = await prisma.fallbackOffer.findMany({ where: { userId: req.user!.id, status: 'ACCEPTED' } });
    res.json({ success: true, data: { rides: rides.map(dto), airport, fallbacks } });
  } catch (e) { next(e); }
}
export async function cancelRide(req: AuthenticatedRequest, res: Response, next: NextFunction) {
  try {
    const { reason } = CancelRideSchema.parse(req.body);
    const booking = await prisma.$transaction(async tx => {
      const b = await owned(req, tx);
      if (b.status === 'COMPLETED') fail('Completed rides cannot be cancelled.', 409);
      if (b.status === 'CANCELLED') return b;
      if (b.driverId) await tx.rideDriver.update({ where: { id: b.driverId }, data: { isAvailable: true } });
      return tx.rideBooking.update({ where: { id: b.id }, data: { status: 'CANCELLED', cancelledAt: new Date(),
        cancellationReason: reason || 'Cancelled by passenger', events: { create: { status: 'CANCELLED' } } }, include });
    });
    res.json({ success: true, message: 'Simulated ride cancelled. No payment was taken.', data: { booking: dto(booking) } });
  } catch (e) { next(e); }
}
export async function rateRide(req: AuthenticatedRequest, res: Response, next: NextFunction) {
  try {
    const { rating } = RateRideSchema.parse(req.body), b = await owned(req);
    if (b.status !== 'COMPLETED') fail('Only completed rides can be rated.', 409);
    const booking = await prisma.rideBooking.update({ where: { id: b.id }, data: { userRating: rating }, include });
    res.json({ success: true, data: { booking: dto(booking) } });
  } catch (e) { next(e); }
}
export async function advanceRide(req: AuthenticatedRequest, res: Response, next: NextFunction) {
  try {
    if (process.env.DEMO_MODE !== 'true') fail('Demo controls are disabled.', 403);
    const input = AdvanceRideSchema.parse(req.body);
    const booking = await prisma.$transaction(async tx => {
      const b = await owned(req, tx);
      const stages = ['REQUESTED', 'DRIVER_ASSIGNED', 'ARRIVING', 'ARRIVED', 'STARTED', 'COMPLETED'];
      const nextStatus = stages[stages.indexOf(b.status) + 1];
      if (!stages.includes(b.status) || !nextStatus) fail('This ride has ended.', 409);
      if (input.next_status && input.next_status !== nextStatus) fail('Ride stages must advance in order.', 409);
      if (b.scheduledAt && b.scheduledAt > new Date()) fail('This scheduled ride is not due yet.', 409);
      let driver;
      if (nextStatus === 'DRIVER_ASSIGNED') {
        driver = await tx.rideDriver.findFirst({ where: { vehicleType: b.vehicleType, isAvailable: true, isSimulated: true } });
        if (!driver) fail('No simulated driver is available. Try again after an active ride ends.', 409);
        await tx.rideDriver.update({ where: { id: driver!.id }, data: { isAvailable: false } });
      }
      if (nextStatus === 'COMPLETED' && b.driverId) await tx.rideDriver.update({ where: { id: b.driverId }, data: { isAvailable: true } });
      return tx.rideBooking.update({ where: { id: b.id }, data: { status: nextStatus,
        ...(driver ? { driverId: driver.id, driverName: driver.name, driverRating: driver.rating, vehicleModel: driver.vehicleModel, vehiclePlate: driver.vehiclePlate } : {}),
        events: { create: { status: nextStatus } } }, include });
    });
    res.json({ success: true, data: { booking: dto(booking) } });
  } catch (e) { next(e); }
}
