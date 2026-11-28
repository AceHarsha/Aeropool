export type VerificationMethod = 'MOCK_LINKEDIN' | 'MOCK_GOOGLE' | 'MOCK_CORPORATE_EMAIL';
export type VerificationStatus = 'VERIFIED' | 'UNVERIFIED' | 'PENDING';
export type Gender = 'MAN' | 'WOMAN' | 'NON_BINARY' | 'UNDISCLOSED';
export type GenderPreference = 'ANY' | 'SAME_GENDER' | 'WOMEN_ONLY';
export type LuggageSize = 'SMALL' | 'MEDIUM' | 'LARGE';

export type FlightStatus = 'SCHEDULED' | 'DELAYED' | 'LANDED';
export type PoolStatus = 'SEARCHING' | 'OPEN' | 'READY_TO_CONFIRM' | 'CONFIRMED' | 'CANCELLED' | 'EXPIRED';
export type MembershipStatus = 'RESERVED' | 'CONFIRMED' | 'LEFT' | 'CANCELLED';
export type GuaranteeStatus = 'PROTECTED' | 'POOL_CONFIRMED' | 'FALLBACK_OFFERED' | 'FALLBACK_ACCEPTED' | 'INELIGIBLE' | 'EXPIRED';
export type FallbackOfferType = 'DISCOUNTED_SOLO_CAB' | 'SHARED_AIRPORT_SHUTTLE';
export type FallbackStatus = 'NONE' | 'OFFERED' | 'ACCEPTED' | 'EXPIRED';
export type OfferStatus = 'OFFERED' | 'ACCEPTED' | 'DECLINED' | 'EXPIRED';
export type DemoScenario = 'SUCCESSFUL_POOL' | 'NO_MATCH_FALLBACK';

export interface UserDTO {
  id: string;
  fullName: string;
  displayName: string;
  email: string;
  verificationMethod: VerificationMethod;
  verificationStatus: VerificationStatus;
  verificationIsSimulated: boolean;
  corporateDomain?: string | null;
  linkedinProfileUrl?: string | null;
  gender: Gender;
  genderPreference: GenderPreference;
  luggageSize: LuggageSize;
  luggageUnits: number;
  destinationZoneId?: string | null;
  rating: number;
  ratingIsSimulated: boolean;
  completedRides: number;
  createdAt: string;
  updatedAt: string;
}

export interface PublicUserSummary {
  id: string;
  displayName: string;
  rating: number;
  ratingIsSimulated: boolean;
  verificationMethod: VerificationMethod;
  verificationStatus: VerificationStatus;
  verificationIsSimulated: boolean;
  luggageSize: LuggageSize;
  gender: Gender;
  genderPreference: GenderPreference;
  membershipStatus: MembershipStatus;
  joinedAt: string;
  flightNumber: string;
  estimatedArrivalAt: string;
}

export interface FlightDTO {
  id: string;
  flightNumber: string;
  airline: string;
  originAirportCode: string;
  destinationAirportCode: string;
  flightDate: string;
  scheduledDepartureAt: string;
  scheduledArrivalAt: string;
  estimatedArrivalAt: string;
  pickupReadyAt: string;
  arrivalTerminal: string;
  flightStatus: FlightStatus;
  dataSource: 'MOCK';
  isSimulated: boolean;
  createdAt: string;
}

export interface PoolMemberDTO {
  id: string;
  poolId: string;
  userId: string;
  flightId: string;
  membershipStatus: MembershipStatus;
  joinedAt: string;
  confirmedAt?: string | null;
  plannedAt: string;
  guaranteeCutoffAt: string;
  guaranteeEligible: boolean;
  guaranteeStatus: GuaranteeStatus;
  estimatedFarePaise: number;
  fallbackStatus: FallbackStatus;
  user?: PublicUserSummary;
  flight?: FlightDTO;
}

export interface PoolDTO {
  id: string;
  poolCode: string;
  createdByUserId: string;
  airportCode: string;
  destinationZoneId: string;
  destinationZoneName: string;
  status: PoolStatus;
  vehicleType: string;
  maxPassengers: number;
  luggageCapacityUnits: number;
  currentPassengers: number;
  estimatedPickupAt: string;
  estimatedTotalFarePaise: number;
  estimatedIndividualFarePaise: number;
  baseSoloFarePaise: number;
  pickupZone: string;
  createdAt: string;
  updatedAt: string;
  members?: PoolMemberDTO[];
}

export interface FallbackOfferDTO {
  id: string;
  userId: string;
  poolMemberId?: string | null;
  offerType: FallbackOfferType;
  providerName: string;
  estimatedPricePaise: number;
  estimatedWaitMinutes: number;
  status: OfferStatus;
  isSimulated: boolean;
  offeredAt: string;
  acceptedAt?: string | null;
  reservationReference?: string | null;
}

export interface TrustChecklist {
  identityVerified: { status: 'PASS' | 'WARN' | 'FAIL'; label: string };
  flightAssociated: { status: 'PASS' | 'WARN' | 'FAIL'; label: string };
  destinationCompatible: { status: 'PASS' | 'WARN' | 'FAIL'; label: string };
  luggageCapacity: { status: 'PASS' | 'WARN' | 'FAIL'; label: string };
  genderPreference: { status: 'PASS' | 'WARN' | 'FAIL'; label: string };
  pickupLocation: { status: 'PASS' | 'WARN' | 'FAIL'; label: string };
}

export interface PoolMatchResult {
  pool_id: string;
  pool_code: string;
  compatibility_score: number;
  member_count: number;
  available_seats: number;
  estimated_fare_paise: number;
  pickup_ready_at: string;
  trust_summary: {
    verified_members_count: number;
    average_rating: number;
    gender_compatibility: boolean;
    luggage_fit: boolean;
  };
  match_reasons: string[];
  members_preview: PublicUserSummary[];
}

export interface FareSplitDetails {
  pool_id: string;
  passenger_count: number;
  solo_fare_paise: number;
  pool_total_fare_paise: number;
  fare_per_person_paise: number;
  individual_shares: Array<{
    member_id: string;
    fare_paise: number;
  }>;
  savings_amount_paise: number;
  savings_percent: number;
  currency: 'INR';
  is_estimate: boolean;
}

export interface ApiResponse<T> {
  success: boolean;
  data?: T;
  message?: string;
  error?: {
    code: string;
    message: string;
    details?: any;
  };
}

export type CityVehicleTypeId = 'BIKE' | 'AUTO' | 'CAB_MINI' | 'CAB_SEDAN' | 'CAB_SUV';

export type RideStatus =
  | 'REQUESTED'
  | 'DRIVER_ASSIGNED'
  | 'ARRIVING'
  | 'ARRIVED'
  | 'STARTED'
  | 'COMPLETED'
  | 'CANCELLED';

export type RidePaymentMethod = 'CASH' | 'MOCK_UPI';

export interface RideEstimateItem {
  vehicleType: CityVehicleTypeId;
  name: string;
  description: string;
  capacity: number;
  icon: string;
  estimatedFareInr: number;
  estimatedFarePaise: number;
  estimatedWaitMinutes: number;
  distanceKm: number;
  baseFarePaise: number;
  distanceFarePaise: number;
  platformFeePaise: number;
}

export interface RideBookingDTO {
  id: string;
  bookingReference: string;
  userId: string;
  pickupLocationName: string;
  dropLocationName: string;
  vehicleType: CityVehicleTypeId;
  vehicleName: string;
  distanceKm: number;
  estimatedFareInr: number;
  estimatedFarePaise: number;
  estimatedWaitMinutes: number;
  paymentMethod: RidePaymentMethod;
  status: RideStatus;
  driverId?: string | null;
  driverName?: string | null;
  driverRating?: number | null;
  vehicleModel?: string | null;
  vehiclePlate?: string | null;
  userRating?: number | null;
  cancelledAt?: string | null;
  cancellationReason?: string | null;
  isSimulated: boolean;
  createdAt: string;
  updatedAt: string;
}
