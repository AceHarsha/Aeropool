import { z } from 'zod';

export const MockLoginSchema = z.object({
  email: z.string().email(),
  full_name: z.string().optional(),
  verification_method: z.enum(['MOCK_LINKEDIN', 'MOCK_GOOGLE', 'MOCK_CORPORATE_EMAIL']),
  demo_user_id: z.string().optional(),
});

export const UserPreferencesSchema = z.object({
  gender: z.enum(['MAN', 'WOMAN', 'NON_BINARY', 'UNDISCLOSED']).optional(),
  gender_preference: z.enum(['ANY', 'SAME_GENDER', 'WOMEN_ONLY']).optional(),
  luggage_size: z.enum(['SMALL', 'MEDIUM', 'LARGE']).optional(),
  destination_zone_id: z.string().optional(),
});

export const FlightSyncSchema = z.object({
  flight_number: z.string().min(2),
  flight_date: z.string().regex(/^\d{4}-\d{2}-\d{2}$/, 'Must be YYYY-MM-DD'),
});

export const TripPlanSchema = z.object({
  flight_id: z.string().min(1),
  destination_zone_id: z.string().min(1),
  luggage_size: z.enum(['SMALL', 'MEDIUM', 'LARGE']).optional(),
  gender_preference: z.enum(['ANY', 'SAME_GENDER', 'WOMEN_ONLY']).optional(),
});

export const CreatePoolSchema = z.object({
  trip_id: z.string().min(1),
  flight_id: z.string().min(1),
  destination_zone_id: z.string().min(1),
  max_passengers: z.number().int().min(2).max(4).optional().default(4),
  vehicle_type: z.string().optional().default('Standard sedan'),
});

export const JoinPoolSchema = z.object({
  trip_id: z.string().min(1),
  flight_id: z.string().min(1),
});

export const ConfirmSeatSchema = z.object({
  accept_terms: z.literal(true),
  acknowledge_demo: z.literal(true),
});

export const LeavePoolSchema = z.object({
  reason: z.string().optional(),
});

export const AcceptFallbackSchema = z.object({
  acknowledge_simulation: z.literal(true),
});

export const DemoScenarioSchema = z.object({
  scenario: z.enum(['SUCCESSFUL_POOL', 'NO_MATCH_FALLBACK']),
});

export const AdvanceClockSchema = z.object({
  minutes_forward: z.number().int().min(0).max(300),
});

export const ResetDemoSchema = z.object({
  confirm_reset: z.literal(true).optional(),
});

export const RideEstimateSchema = z.object({
  pickup_location: z.string().trim().min(2).max(200),
  drop_location: z.string().trim().min(2).max(200),
});

export const BookRideSchema = z.object({
  pickup_location: z.string().trim().min(2).max(200),
  drop_location: z.string().trim().min(2).max(200),
  vehicle_type: z.enum(['BIKE', 'AUTO', 'CAB_MINI', 'CAB_SEDAN', 'CAB_SUV']),
  idempotency_key: z.string().min(8).max(100).optional(),
  quote_id: z.string().optional(),
  scheduled_at: z.string().datetime().optional(),
  payment_method: z.enum(['CASH', 'MOCK_UPI']).optional().default('CASH'),
});

export const CancelRideSchema = z.object({
  reason: z.string().optional(),
});

export const RateRideSchema = z.object({
  rating: z.number().int().min(1).max(5),
  feedback: z.string().optional(),
});

export const AdvanceRideSchema = z.object({
  next_status: z
    .enum(['REQUESTED', 'DRIVER_ASSIGNED', 'ARRIVING', 'ARRIVED', 'STARTED', 'COMPLETED', 'CANCELLED'])
    .optional(),
});
