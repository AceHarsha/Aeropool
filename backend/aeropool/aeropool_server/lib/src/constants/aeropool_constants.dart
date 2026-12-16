import 'dart:math';

class AeroRules {
  static const int baggageBufferMinutes = 25;
  static const int arrivalMatchingWindowMinutes = 30;
  static const int guaranteeCutoffMinutesBeforeDeparture = 45;
  static const int minCompatibilityScore = 60;
  static const int maxPassengers = 4;
  static const int detourChargeInr = 50;
  static const int defaultLuggageCapacityUnits = 6;
}

const Map<String, int> luggageUnitsMap = {
  'SMALL': 1,
  'MEDIUM': 2,
  'LARGE': 3,
};

const Map<String, String> defaultVehicleConfig = {
  'type': 'Standard sedan',
  'passenger_capacity': '4',
  'luggage_capacity_units': '6',
};

class DestinationZoneConfig {
  final String airport;
  final String zoneId;
  final String name;
  final List<String> compatibleZoneIds;
  final int sampleSoloFareInr;

  const DestinationZoneConfig({
    required this.airport,
    required this.zoneId,
    required this.name,
    required this.compatibleZoneIds,
    required this.sampleSoloFareInr,
  });

  Map<String, dynamic> toJson() => {
    'airport': airport,
    'zone_id': zoneId,
    'name': name,
    'compatible_zone_ids': compatibleZoneIds,
    'sample_solo_fare_inr': sampleSoloFareInr,
  };
}

const List<DestinationZoneConfig> destinationZones = [
  DestinationZoneConfig(
    airport: 'DEL',
    zoneId: 'DEL_GUR_CYBER',
    name: 'Gurugram Cyber City',
    compatibleZoneIds: ['DEL_GUR_CYBER', 'DEL_GUR_DLF'],
    sampleSoloFareInr: 1000,
  ),
  DestinationZoneConfig(
    airport: 'DEL',
    zoneId: 'DEL_GUR_DLF',
    name: 'Gurugram DLF Phase 2',
    compatibleZoneIds: ['DEL_GUR_DLF', 'DEL_GUR_CYBER'],
    sampleSoloFareInr: 1000,
  ),
  DestinationZoneConfig(
    airport: 'DEL',
    zoneId: 'DEL_CP',
    name: 'Connaught Place',
    compatibleZoneIds: ['DEL_CP'],
    sampleSoloFareInr: 900,
  ),
  DestinationZoneConfig(
    airport: 'DEL',
    zoneId: 'DEL_NOIDA_18',
    name: 'Noida Sector 18',
    compatibleZoneIds: ['DEL_NOIDA_18'],
    sampleSoloFareInr: 1200,
  ),
];

class FallbackOptionConfig {
  final String type;
  final String title;
  final int estimatedPriceInr;
  final int exampleDiscountPercent;
  final int estimatedWaitMinutes;
  final String provider;

  const FallbackOptionConfig({
    required this.type,
    required this.title,
    required this.estimatedPriceInr,
    required this.exampleDiscountPercent,
    required this.estimatedWaitMinutes,
    required this.provider,
  });
}

const List<FallbackOptionConfig> fallbackOptions = [
  FallbackOptionConfig(
    type: 'DISCOUNTED_SOLO_CAB',
    title: 'Protected Solo Ride',
    estimatedPriceInr: 900,
    exampleDiscountPercent: 10,
    estimatedWaitMinutes: 10,
    provider: 'AeroPool Demo Transport',
  ),
  FallbackOptionConfig(
    type: 'SHARED_AIRPORT_SHUTTLE',
    title: 'Airport Shuttle',
    estimatedPriceInr: 450,
    exampleDiscountPercent: 55,
    estimatedWaitMinutes: 20,
    provider: 'AeroPool Demo Shuttle',
  ),
];

class CityVehicleConfig {
  final String id;
  final String name;
  final String description;
  final int capacity;
  final int baseFareInr;
  final int perKmInr;
  final int estimatedWaitMinutes;
  final String icon;

  const CityVehicleConfig({
    required this.id,
    required this.name,
    required this.description,
    required this.capacity,
    required this.baseFareInr,
    required this.perKmInr,
    required this.estimatedWaitMinutes,
    required this.icon,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'description': description,
    'capacity': capacity,
    'base_fare_inr': baseFareInr,
    'per_km_inr': perKmInr,
    'estimated_wait_minutes': estimatedWaitMinutes,
    'icon': icon,
  };
}

const List<CityVehicleConfig> cityVehicleTypes = [
  CityVehicleConfig(
    id: 'BIKE',
    name: 'Bike',
    description: 'Affordable two-wheeler transport for a single passenger.',
    capacity: 1,
    baseFareInr: 25,
    perKmInr: 9,
    estimatedWaitMinutes: 4,
    icon: 'bike',
  ),
  CityVehicleConfig(
    id: 'AUTO',
    name: 'Auto Rickshaw',
    description: 'Affordable auto-rickshaw booking for everyday journeys.',
    capacity: 3,
    baseFareInr: 35,
    perKmInr: 14,
    estimatedWaitMinutes: 5,
    icon: 'car-front',
  ),
  CityVehicleConfig(
    id: 'CAB_MINI',
    name: 'Mini Cab',
    description: 'Budget-friendly car for short city journeys.',
    capacity: 4,
    baseFareInr: 55,
    perKmInr: 16,
    estimatedWaitMinutes: 6,
    icon: 'car',
  ),
  CityVehicleConfig(
    id: 'CAB_SEDAN',
    name: 'Sedan',
    description: 'Comfortable private cab for everyday travel.',
    capacity: 4,
    baseFareInr: 80,
    perKmInr: 19,
    estimatedWaitMinutes: 7,
    icon: 'car',
  ),
  CityVehicleConfig(
    id: 'CAB_SUV',
    name: 'SUV',
    description: 'Spacious car for groups or additional luggage.',
    capacity: 6,
    baseFareInr: 120,
    perKmInr: 25,
    estimatedWaitMinutes: 9,
    icon: 'car-front',
  ),
];

class CityLocationConfig {
  final String id;
  final String name;
  final String address;
  final String area;
  final String city;
  final double lat;
  final double lng;
  final bool isPopular;

  const CityLocationConfig({
    required this.id,
    required this.name,
    required this.address,
    required this.area,
    required this.city,
    required this.lat,
    required this.lng,
    required this.isPopular,
  });
}

const List<CityLocationConfig> cityLocations = [
  CityLocationConfig(
    id: 'loc_cp',
    name: 'Connaught Place',
    address: 'Connaught Place, Inner Circle',
    area: 'Central Delhi',
    city: 'New Delhi',
    lat: 28.6315,
    lng: 77.2167,
    isPopular: true,
  ),
  CityLocationConfig(
    id: 'loc_ig',
    name: 'India Gate',
    address: 'Kartavya Path, India Gate',
    area: 'Central Delhi',
    city: 'New Delhi',
    lat: 28.6129,
    lng: 77.2295,
    isPopular: true,
  ),
  CityLocationConfig(
    id: 'loc_cyber',
    name: 'Gurugram Cyber City',
    address: 'DLF Cyber City, Sector 24',
    area: 'Cyber City',
    city: 'Gurugram',
    lat: 28.4952,
    lng: 77.0895,
    isPopular: true,
  ),
  CityLocationConfig(
    id: 'loc_dlf2',
    name: 'DLF Phase 2',
    address: 'DLF Phase 2, MG Road',
    area: 'DLF',
    city: 'Gurugram',
    lat: 28.4831,
    lng: 77.0847,
    isPopular: true,
  ),
  CityLocationConfig(
    id: 'loc_aerocity',
    name: 'Aerocity Hospitality District',
    address: 'Worldmark, Aerocity',
    area: 'IGI Airport Corridor',
    city: 'New Delhi',
    lat: 28.5492,
    lng: 77.1215,
    isPopular: true,
  ),
  CityLocationConfig(
    id: 'loc_hauz_khas',
    name: 'Hauz Khas Village',
    address: 'Deer Park, Hauz Khas Village',
    area: 'South Delhi',
    city: 'New Delhi',
    lat: 28.5535,
    lng: 77.1943,
    isPopular: true,
  ),
  CityLocationConfig(
    id: 'loc_noida_18',
    name: 'Noida Sector 18',
    address: 'Atta Market, Sector 18',
    area: 'Sector 18',
    city: 'Noida',
    lat: 28.5708,
    lng: 77.3261,
    isPopular: true,
  ),
  CityLocationConfig(
    id: 'loc_khan_market',
    name: 'Khan Market',
    address: 'Rabindra Nagar, Khan Market',
    area: 'South Central Delhi',
    city: 'New Delhi',
    lat: 28.6003,
    lng: 77.2273,
    isPopular: true,
  ),
];

final Random _secureRandom = Random.secure();

String generateUuidV4() {
  final bytes = List<int>.generate(16, (_) => _secureRandom.nextInt(256));
  bytes[6] = (bytes[6] & 0x0f) | 0x40;
  bytes[8] = (bytes[8] & 0x3f) | 0x80;
  final hex = bytes.map((b) => b.toRadixString(16).padLeft(2, '0')).join();
  return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-${hex.substring(12, 16)}-${hex.substring(16, 20)}-${hex.substring(20, 32)}';
}
