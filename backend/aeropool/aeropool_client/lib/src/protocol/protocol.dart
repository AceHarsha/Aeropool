/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'aero_user.dart' as _il9uwpoe;
import 'demo_clock_state.dart' as _i40pdo2l;
import 'fallback_offer.dart' as _iv514z2l;
import 'flight.dart' as _i9su9pj2;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'pool.dart' as _ihx99f9h;
import 'pool_member.dart' as _i2o4dm76;
import 'ride_booking.dart' as _i5e2i8jy;
import 'ride_driver.dart' as _ia5dmt8a;
import 'ride_location.dart' as _i2x6mhdc;
import 'ride_quote.dart' as _ihg7cs68;
import 'ride_status_event.dart' as _iqtvoodo;
import 'ride_vehicle.dart' as _iwvq2xhu;
import 'trip.dart' as _itnschwf;
export 'aero_user.dart';
export 'demo_clock_state.dart';
export 'fallback_offer.dart';
export 'flight.dart';
export 'greetings/greeting.dart';
export 'pool.dart';
export 'pool_member.dart';
export 'ride_booking.dart';
export 'ride_driver.dart';
export 'ride_location.dart';
export 'ride_quote.dart';
export 'ride_status_event.dart';
export 'ride_vehicle.dart';
export 'trip.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_il9uwpoe.AeroUser>,
          _isc.getType<_i40pdo2l.DemoClockState>,
          _isc.getType<_iv514z2l.FallbackOffer>,
          _isc.getType<_i9su9pj2.Flight>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_ihx99f9h.Pool>,
          _isc.getType<_i2o4dm76.PoolMember>,
          _isc.getType<_i5e2i8jy.RideBooking>,
          _isc.getType<_ia5dmt8a.RideDriver>,
          _isc.getType<_i2x6mhdc.RideLocation>,
          _isc.getType<_ihg7cs68.RideQuote>,
          _isc.getType<_iqtvoodo.RideStatusEvent>,
          _isc.getType<_iwvq2xhu.RideVehicle>,
          _isc.getType<_itnschwf.Trip>,
          _isc.getType<_il9uwpoe.AeroUser?>,
          _isc.getType<_i40pdo2l.DemoClockState?>,
          _isc.getType<_iv514z2l.FallbackOffer?>,
          _isc.getType<_i9su9pj2.Flight?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_ihx99f9h.Pool?>,
          _isc.getType<_i2o4dm76.PoolMember?>,
          _isc.getType<_i5e2i8jy.RideBooking?>,
          _isc.getType<_ia5dmt8a.RideDriver?>,
          _isc.getType<_i2x6mhdc.RideLocation?>,
          _isc.getType<_ihg7cs68.RideQuote?>,
          _isc.getType<_iqtvoodo.RideStatusEvent?>,
          _isc.getType<_iwvq2xhu.RideVehicle?>,
          _isc.getType<_itnschwf.Trip?>,
        ],
        modules: const [],
        classNames: const [
          'AeroUser',
          'DemoClockState',
          'FallbackOffer',
          'Flight',
          'Greeting',
          'Pool',
          'PoolMember',
          'RideBooking',
          'RideDriver',
          'RideLocation',
          'RideQuote',
          'RideStatusEvent',
          'RideVehicle',
          'Trip',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _il9uwpoe.AeroUser) {
      return _il9uwpoe.AeroUser.fromJson(data) as T;
    }
    if (t == _i40pdo2l.DemoClockState) {
      return _i40pdo2l.DemoClockState.fromJson(data) as T;
    }
    if (t == _iv514z2l.FallbackOffer) {
      return _iv514z2l.FallbackOffer.fromJson(data) as T;
    }
    if (t == _i9su9pj2.Flight) {
      return _i9su9pj2.Flight.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _ihx99f9h.Pool) {
      return _ihx99f9h.Pool.fromJson(data) as T;
    }
    if (t == _i2o4dm76.PoolMember) {
      return _i2o4dm76.PoolMember.fromJson(data) as T;
    }
    if (t == _i5e2i8jy.RideBooking) {
      return _i5e2i8jy.RideBooking.fromJson(data) as T;
    }
    if (t == _ia5dmt8a.RideDriver) {
      return _ia5dmt8a.RideDriver.fromJson(data) as T;
    }
    if (t == _i2x6mhdc.RideLocation) {
      return _i2x6mhdc.RideLocation.fromJson(data) as T;
    }
    if (t == _ihg7cs68.RideQuote) {
      return _ihg7cs68.RideQuote.fromJson(data) as T;
    }
    if (t == _iqtvoodo.RideStatusEvent) {
      return _iqtvoodo.RideStatusEvent.fromJson(data) as T;
    }
    if (t == _iwvq2xhu.RideVehicle) {
      return _iwvq2xhu.RideVehicle.fromJson(data) as T;
    }
    if (t == _itnschwf.Trip) {
      return _itnschwf.Trip.fromJson(data) as T;
    }
    if (t == _isc.getType<_il9uwpoe.AeroUser?>()) {
      return (data != null ? _il9uwpoe.AeroUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i40pdo2l.DemoClockState?>()) {
      return (data != null ? _i40pdo2l.DemoClockState.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iv514z2l.FallbackOffer?>()) {
      return (data != null ? _iv514z2l.FallbackOffer.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i9su9pj2.Flight?>()) {
      return (data != null ? _i9su9pj2.Flight.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihx99f9h.Pool?>()) {
      return (data != null ? _ihx99f9h.Pool.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2o4dm76.PoolMember?>()) {
      return (data != null ? _i2o4dm76.PoolMember.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i5e2i8jy.RideBooking?>()) {
      return (data != null ? _i5e2i8jy.RideBooking.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ia5dmt8a.RideDriver?>()) {
      return (data != null ? _ia5dmt8a.RideDriver.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2x6mhdc.RideLocation?>()) {
      return (data != null ? _i2x6mhdc.RideLocation.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ihg7cs68.RideQuote?>()) {
      return (data != null ? _ihg7cs68.RideQuote.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iqtvoodo.RideStatusEvent?>()) {
      return (data != null ? _iqtvoodo.RideStatusEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iwvq2xhu.RideVehicle?>()) {
      return (data != null ? _iwvq2xhu.RideVehicle.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_itnschwf.Trip?>()) {
      return (data != null ? _itnschwf.Trip.fromJson(data) : null) as T;
    }
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _il9uwpoe.AeroUser => 'AeroUser',
      _i40pdo2l.DemoClockState => 'DemoClockState',
      _iv514z2l.FallbackOffer => 'FallbackOffer',
      _i9su9pj2.Flight => 'Flight',
      _izw8z7ou.Greeting => 'Greeting',
      _ihx99f9h.Pool => 'Pool',
      _i2o4dm76.PoolMember => 'PoolMember',
      _i5e2i8jy.RideBooking => 'RideBooking',
      _ia5dmt8a.RideDriver => 'RideDriver',
      _i2x6mhdc.RideLocation => 'RideLocation',
      _ihg7cs68.RideQuote => 'RideQuote',
      _iqtvoodo.RideStatusEvent => 'RideStatusEvent',
      _iwvq2xhu.RideVehicle => 'RideVehicle',
      _itnschwf.Trip => 'Trip',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('aeropool.', '');
    }

    switch (data) {
      case _il9uwpoe.AeroUser():
        return 'AeroUser';
      case _i40pdo2l.DemoClockState():
        return 'DemoClockState';
      case _iv514z2l.FallbackOffer():
        return 'FallbackOffer';
      case _i9su9pj2.Flight():
        return 'Flight';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _ihx99f9h.Pool():
        return 'Pool';
      case _i2o4dm76.PoolMember():
        return 'PoolMember';
      case _i5e2i8jy.RideBooking():
        return 'RideBooking';
      case _ia5dmt8a.RideDriver():
        return 'RideDriver';
      case _i2x6mhdc.RideLocation():
        return 'RideLocation';
      case _ihg7cs68.RideQuote():
        return 'RideQuote';
      case _iqtvoodo.RideStatusEvent():
        return 'RideStatusEvent';
      case _iwvq2xhu.RideVehicle():
        return 'RideVehicle';
      case _itnschwf.Trip():
        return 'Trip';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AeroUser') {
      return deserialize<_il9uwpoe.AeroUser>(data['data']);
    }
    if (dataClassName == 'DemoClockState') {
      return deserialize<_i40pdo2l.DemoClockState>(data['data']);
    }
    if (dataClassName == 'FallbackOffer') {
      return deserialize<_iv514z2l.FallbackOffer>(data['data']);
    }
    if (dataClassName == 'Flight') {
      return deserialize<_i9su9pj2.Flight>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'Pool') {
      return deserialize<_ihx99f9h.Pool>(data['data']);
    }
    if (dataClassName == 'PoolMember') {
      return deserialize<_i2o4dm76.PoolMember>(data['data']);
    }
    if (dataClassName == 'RideBooking') {
      return deserialize<_i5e2i8jy.RideBooking>(data['data']);
    }
    if (dataClassName == 'RideDriver') {
      return deserialize<_ia5dmt8a.RideDriver>(data['data']);
    }
    if (dataClassName == 'RideLocation') {
      return deserialize<_i2x6mhdc.RideLocation>(data['data']);
    }
    if (dataClassName == 'RideQuote') {
      return deserialize<_ihg7cs68.RideQuote>(data['data']);
    }
    if (dataClassName == 'RideStatusEvent') {
      return deserialize<_iqtvoodo.RideStatusEvent>(data['data']);
    }
    if (dataClassName == 'RideVehicle') {
      return deserialize<_iwvq2xhu.RideVehicle>(data['data']);
    }
    if (dataClassName == 'Trip') {
      return deserialize<_itnschwf.Trip>(data['data']);
    }
    return super.deserializeByClassName(data);
  }

  @override
  String getModuleName() => 'aeropool';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
