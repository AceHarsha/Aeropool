import * as city from '../controllers/cityRideController.js';
import { Router } from 'express';
import { authMiddleware } from '../middleware/authMiddleware.js';
import { mockLogin, getMe, guestLogin } from '../controllers/authController.js';
import { updatePreferences } from '../controllers/userController.js';
import { getDestinations, syncFlight } from '../controllers/flightController.js';
import { planTrip } from '../controllers/tripController.js';
import {
  getAvailablePools,
  createPool,
  getPoolById,
  joinPool,
  getFareSplit,
  getGuaranteeStatus,
  confirmSeat,
  leavePool,
} from '../controllers/poolController.js';
import { acceptFallback } from '../controllers/fallbackController.js';
import {
  selectScenario,
  advanceClock,
  resetDemo,
  getDemoStatus,
} from '../controllers/demoController.js';

export const apiRouter = Router();

// Auth Endpoints
apiRouter.post('/auth/mock-login', mockLogin);
apiRouter.get('/auth/me', authMiddleware, getMe);

// User Preferences
apiRouter.patch('/users/me/preferences', authMiddleware, updatePreferences);

// Flight & Destinations
apiRouter.get('/destinations', authMiddleware, getDestinations);
apiRouter.post('/flights/sync', authMiddleware, syncFlight);

// Trip Planning
apiRouter.post('/trips/plan', authMiddleware, planTrip);

// Pool Endpoints
apiRouter.get('/pools/available', authMiddleware, getAvailablePools);
apiRouter.post('/pools/create', authMiddleware, createPool);
apiRouter.get('/pools/:id', authMiddleware, getPoolById);
apiRouter.post('/pools/:id/join', authMiddleware, joinPool);
apiRouter.get('/pools/:id/fare-split', authMiddleware, getFareSplit);
apiRouter.get('/pools/:id/guarantee-status', authMiddleware, getGuaranteeStatus);
apiRouter.post('/pools/:id/confirm', authMiddleware, confirmSeat);
apiRouter.post('/pools/:id/leave', authMiddleware, leavePool);

// Fallback Offer Acceptance
apiRouter.post('/fallback/:offer_id/accept', authMiddleware, acceptFallback);

// Demo Control Center Endpoints
apiRouter.post('/demo/scenario', selectScenario);
apiRouter.post('/demo/advance-clock', advanceClock);
apiRouter.post('/demo/reset', resetDemo);
apiRouter.get('/demo/status', getDemoStatus);

// Graftcode Energy Calculation Endpoint
apiRouter.get('/energy/monthly-bill', async (req, res, next) => {
  try {
    const { BillingLogic, GraftConfig } = await import('@graft/nuget-energypriceservice');
    GraftConfig.host = 'wss://g-d-ca-polc-demo-ecbe-01.nicedesert-fa74799d.polandcentral.azurecontainerapps.io/ws';
    const consumption = Number(req.query.consumption) || 88.4;
    const tariff = Number(req.query.tariff) || 1.4;
    const days = Number(req.query.days) || 23;
    const bill = await BillingLogic.calculateMonthlyBill(consumption, tariff, days);
    res.json({
      success: true,
      data: {
        consumption,
        tariff,
        days,
        monthly_bill: bill,
        formatted_bill: Number(bill.toFixed(2)),
        host: GraftConfig.host,
      },
    });
  } catch (err) {
    next(err);
  }
});

apiRouter.post('/auth/guest', guestLogin);
apiRouter.get('/rides/vehicle-types', city.getVehicleTypes);
apiRouter.get('/rides/locations', city.getLocations);
apiRouter.post('/rides/estimate', city.estimateRide);
apiRouter.post('/rides/book', authMiddleware, city.bookRide);
apiRouter.get('/rides/history', authMiddleware, city.getRideHistory);
apiRouter.get('/rides/:id', authMiddleware, city.getBookingById);
apiRouter.post('/rides/:id/cancel', authMiddleware, city.cancelRide);
apiRouter.post('/rides/:id/rate', authMiddleware, city.rateRide);
apiRouter.post('/demo/rides/:id/advance', authMiddleware, city.advanceRide);
