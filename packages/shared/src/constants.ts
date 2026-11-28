export const AIRPORTS = [
  {
    code: 'DEL',
    name: 'Indira Gandhi International Airport, Delhi',
    city: 'Delhi',
    isPrimary: true,
  },
  {
    code: 'BOM',
    name: 'Chhatrapati Shivaji Maharaj International Airport, Mumbai',
    city: 'Mumbai',
    isPrimary: false,
  },
  {
    code: 'BLR',
    name: 'Kempegowda International Airport, Bengaluru',
    city: 'Bengaluru',
    isPrimary: false,
  },
] as const;

export interface DestinationZone {
  airport: string;
  zone_id: string;
  name: string;
  compatible_zone_ids: string[];
  sample_solo_fare_inr: number;
}

export const DESTINATION_ZONES: DestinationZone[] = [
  {
    airport: 'DEL',
    zone_id: 'DEL_GUR_CYBER',
    name: 'Gurugram Cyber City',
    compatible_zone_ids: ['DEL_GUR_CYBER', 'DEL_GUR_DLF'],
    sample_solo_fare_inr: 1000,
  },
  {
    airport: 'DEL',
    zone_id: 'DEL_GUR_DLF',
    name: 'Gurugram DLF Phase 2',
    compatible_zone_ids: ['DEL_GUR_DLF', 'DEL_GUR_CYBER'],
    sample_solo_fare_inr: 1000,
  },
  {
    airport: 'DEL',
    zone_id: 'DEL_CP',
    name: 'Connaught Place',
    compatible_zone_ids: ['DEL_CP'],
    sample_solo_fare_inr: 900,
  },
  {
    airport: 'DEL',
    zone_id: 'DEL_NOIDA_18',
    name: 'Noida Sector 18',
    compatible_zone_ids: ['DEL_NOIDA_18'],
    sample_solo_fare_inr: 1200,
  },
];

export const LUGGAGE_UNITS = {
  SMALL: 1,
  MEDIUM: 2,
  LARGE: 3,
} as const;

export const DEFAULT_VEHICLE = {
  type: 'Standard sedan',
  passenger_capacity: 4,
  luggage_capacity_units: 6,
} as const;

export const RULES = {
  BAGGAGE_BUFFER_MINUTES: 25,
  ARRIVAL_MATCHING_WINDOW_MINUTES: 30,
  GUARANTEE_CUTOFF_MINUTES_BEFORE_DEPARTURE: 45,
  MIN_COMPATIBILITY_SCORE: 60,
  MAX_PASSENGERS: 4,
  DETOUR_CHARGE_INR: 50,
} as const;

export const FALLBACK_OPTIONS = [
  {
    type: 'DISCOUNTED_SOLO_CAB' as const,
    title: 'Protected Solo Ride',
    estimated_price_inr: 900,
    example_discount_percent: 10,
    estimated_wait_minutes: 10,
    provider: 'AeroPool Demo Transport',
    availability: 'SIMULATED' as const,
  },
  {
    type: 'SHARED_AIRPORT_SHUTTLE' as const,
    title: 'Airport Shuttle',
    estimated_price_inr: 450,
    example_discount_percent: 55,
    estimated_wait_minutes: 20,
    provider: 'AeroPool Demo Shuttle',
    availability: 'SIMULATED' as const,
  },
] as const;

export interface CityVehicleType {
  id: 'BIKE' | 'AUTO' | 'CAB_MINI' | 'CAB_SEDAN' | 'CAB_SUV';
  name: string;
  description: string;
  capacity: number;
  base_fare_inr: number;
  per_km_inr: number;
  estimated_wait_minutes: number;
  icon: string;
}

export const CITY_VEHICLE_TYPES: CityVehicleType[] = [
  {
    id: 'BIKE',
    name: 'Bike',
    description: 'Affordable two-wheeler transport for a single passenger.',
    capacity: 1,
    base_fare_inr: 25,
    per_km_inr: 9,
    estimated_wait_minutes: 4,
    icon: 'bike',
  },
  {
    id: 'AUTO',
    name: 'Auto Rickshaw',
    description: 'Affordable auto-rickshaw booking for everyday journeys.',
    capacity: 3,
    base_fare_inr: 35,
    per_km_inr: 14,
    estimated_wait_minutes: 5,
    icon: 'car-front',
  },
  {
    id: 'CAB_MINI',
    name: 'Mini Cab',
    description: 'Budget-friendly car for short city journeys.',
    capacity: 4,
    base_fare_inr: 55,
    per_km_inr: 16,
    estimated_wait_minutes: 6,
    icon: 'car',
  },
  {
    id: 'CAB_SEDAN',
    name: 'Sedan',
    description: 'Comfortable private cab for everyday travel.',
    capacity: 4,
    base_fare_inr: 80,
    per_km_inr: 19,
    estimated_wait_minutes: 7,
    icon: 'car',
  },
  {
    id: 'CAB_SUV',
    name: 'SUV',
    description: 'Spacious car for groups or additional luggage.',
    capacity: 6,
    base_fare_inr: 120,
    per_km_inr: 25,
    estimated_wait_minutes: 9,
    icon: 'car-front',
  },
];

export interface CityLocation {
  id: string;
  name: string;
  address: string;
  area: string;
  city: string;
  lat: number;
  lng: number;
  isPopular: boolean;
}

export const CITY_LOCATIONS: CityLocation[] = [
  {
    id: 'loc_cp',
    name: 'Connaught Place',
    address: 'Connaught Place, Inner Circle',
    area: 'Central Delhi',
    city: 'New Delhi',
    lat: 28.6315,
    lng: 77.2167,
    isPopular: true,
  },
  {
    id: 'loc_ig',
    name: 'India Gate',
    address: 'Kartavya Path, India Gate',
    area: 'Central Delhi',
    city: 'New Delhi',
    lat: 28.6129,
    lng: 77.2295,
    isPopular: true,
  },
  {
    id: 'loc_cyber',
    name: 'Gurugram Cyber City',
    address: 'DLF Cyber City, Sector 24',
    area: 'Cyber City',
    city: 'Gurugram',
    lat: 28.4952,
    lng: 77.0895,
    isPopular: true,
  },
  {
    id: 'loc_dlf2',
    name: 'DLF Phase 2',
    address: 'DLF Phase 2, MG Road',
    area: 'DLF',
    city: 'Gurugram',
    lat: 28.4831,
    lng: 77.0847,
    isPopular: true,
  },
  {
    id: 'loc_aerocity',
    name: 'Aerocity Hospitality District',
    address: 'Worldmark, Aerocity',
    area: 'IGI Airport Corridor',
    city: 'New Delhi',
    lat: 28.5492,
    lng: 77.1215,
    isPopular: true,
  },
  {
    id: 'loc_hauz_khas',
    name: 'Hauz Khas Village',
    address: 'Deer Park, Hauz Khas Village',
    area: 'South Delhi',
    city: 'New Delhi',
    lat: 28.5535,
    lng: 77.1943,
    isPopular: true,
  },
  {
    id: 'loc_noida_18',
    name: 'Noida Sector 18',
    address: 'Atta Market, Sector 18',
    area: 'Sector 18',
    city: 'Noida',
    lat: 28.5708,
    lng: 77.3261,
    isPopular: true,
  },
  {
    id: 'loc_khan_market',
    name: 'Khan Market',
    address: 'Rabindra Nagar, Khan Market',
    area: 'South Central Delhi',
    city: 'New Delhi',
    lat: 28.6003,
    lng: 77.2273,
    isPopular: true,
  },
];
