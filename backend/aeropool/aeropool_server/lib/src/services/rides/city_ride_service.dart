import 'package:serverpod/serverpod.dart';

import '../../constants/aeropool_constants.dart';
import '../../generated/protocol.dart';
import '../../models/api_exception.dart';

class CityRideService {
  static const List<List<double>> distancesMatrix = [
    [0, 4.2, 28, 30, 18, 12, 19, 6.1],
    [4.2, 0, 27, 29, 17, 10, 17, 2.8],
    [28, 27, 0, 2.6, 10, 19, 40, 25],
    [30, 29, 2.6, 0, 12, 21, 42, 27],
    [18, 17, 10, 12, 0, 12, 32, 16],
    [12, 10, 19, 21, 12, 0, 23, 8],
    [19, 17, 40, 42, 32, 23, 0, 18],
    [6.1, 2.8, 25, 27, 16, 8, 18, 0],
  ];

  static int locateIndex(String value) {
    final normalized = value.trim().toLowerCase();
    for (var i = 0; i < cityLocations.length; i++) {
      final loc = cityLocations[i];
      if (loc.id == value || loc.name.toLowerCase() == normalized) {
        return i;
      }
    }
    return -1;
  }

  static String normalizeLocation(String value) {
    final index = locateIndex(value);
    if (index < 0) {
      return value.trim().replaceAll(RegExp(r'\s+'), ' ');
    }
    return cityLocations[index].name;
  }

  static double calculateCityDistance(String pickup, String drop) {
    if (normalizeLocation(pickup).toLowerCase() ==
        normalizeLocation(drop).toLowerCase()) {
      throw const AeroApiException(
        400,
        'SAME_PICKUP_AND_DROP',
        'Pickup and destination must be different.',
      );
    }
    final a = locateIndex(pickup);
    final b = locateIndex(drop);
    if (a < 0 || b < 0) return 8.5;
    return distancesMatrix[a][b];
  }

  static String distanceSource(String pickup, String drop) {
    return (locateIndex(pickup) < 0 || locateIndex(drop) < 0)
        ? 'CUSTOM_DEMO_DISTANCE'
        : 'SEEDED_ROUTE_MATRIX';
  }

  static List<Map<String, dynamic>> getDefaultEstimates(double distanceKm) {
    return cityVehicleTypes.map((v) {
      final baseFarePaise = v.baseFareInr * 100;
      final distanceFarePaise = (v.perKmInr * 100 * distanceKm).round();
      final estimatedFarePaise = baseFarePaise + distanceFarePaise;
      return {
        'vehicleType': v.id,
        'name': v.name,
        'description': v.description,
        'capacity': v.capacity,
        'icon': v.icon,
        'estimatedFareInr': estimatedFarePaise / 100,
        'estimatedFarePaise': estimatedFarePaise,
        'estimatedWaitMinutes': v.estimatedWaitMinutes,
        'distanceKm': distanceKm,
        'baseFarePaise': baseFarePaise,
        'distanceFarePaise': distanceFarePaise,
        'platformFeePaise': 0,
      };
    }).toList();
  }

  static Future<List<Map<String, dynamic>>> estimatesFromDatabase(
    Session session,
    double distanceKm,
  ) async {
    final defaults = getDefaultEstimates(distanceKm);
    final vehicles = await RideVehicle.db.find(session);
    return defaults.map((item) {
      final v = vehicles
          .where((row) => row.code == item['vehicleType'])
          .firstOrNull;
      if (v == null) return item;
      final distanceFarePaise = (v.perKmPaise * distanceKm).round();
      final estimatedFarePaise =
          v.baseFarePaise + distanceFarePaise + v.platformFeePaise;
      return {
        ...item,
        'baseFarePaise': v.baseFarePaise,
        'distanceFarePaise': distanceFarePaise,
        'platformFeePaise': v.platformFeePaise,
        'estimatedFarePaise': estimatedFarePaise,
        'estimatedFareInr': estimatedFarePaise / 100,
        'estimatedWaitMinutes': v.waitMinutes,
      };
    }).toList();
  }

  static Future<void> seedCityData(Session session) async {
    for (final loc in cityLocations) {
      final existing = await RideLocation.db.findFirstRow(
        session,
        where: (t) => t.name.equals(loc.name),
      );
      if (existing == null) {
        await RideLocation.db.insertRow(
          session,
          RideLocation(
            externalId: generateUuidV4(),
            name: loc.name,
            address: loc.address,
            area: loc.area,
            city: loc.city,
            lat: loc.lat,
            lng: loc.lng,
            isPopular: loc.isPopular,
          ),
        );
      }
    }

    const driverNames = ['Rajesh', 'Aslam', 'Vikram', 'Amit', 'Gurpreet'];
    const driverModels = [
      'Demo Bike',
      'Demo Auto',
      'Demo Mini',
      'Demo Sedan',
      'Demo SUV',
    ];

    for (var i = 0; i < cityVehicleTypes.length; i++) {
      final v = cityVehicleTypes[i];
      final existingVehicle = await RideVehicle.db.findFirstRow(
        session,
        where: (t) => t.code.equals(v.id),
      );
      if (existingVehicle == null) {
        await RideVehicle.db.insertRow(
          session,
          RideVehicle(
            code: v.id,
            name: v.name,
            capacity: v.capacity,
            baseFarePaise: v.baseFareInr * 100,
            perKmPaise: v.perKmInr * 100,
            platformFeePaise: 0,
            waitMinutes: v.estimatedWaitMinutes,
          ),
        );
      }

      final existingDriver = await RideDriver.db.findFirstRow(
        session,
        where: (t) => t.vehicleType.equals(v.id),
      );
      if (existingDriver == null) {
        await RideDriver.db.insertRow(
          session,
          RideDriver(
            externalId: generateUuidV4(),
            name: driverNames[i],
            rating: 4.8,
            vehicleType: v.id,
            vehicleModel: driverModels[i],
            vehiclePlate: 'DEMO-${v.id}',
            phone: 'Simulated Driver',
            isAvailable: true,
            isSimulated: true,
          ),
        );
      }
    }
  }
}
