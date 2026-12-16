/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class DemoClockState
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoClockState._({
    this.id,
    required this.singletonKey,
    required this.mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  }) : activeScenario = activeScenario ?? 'SUCCESSFUL_POOL',
       isClockAdvanced = isClockAdvanced ?? false,
       updatedAt = updatedAt ?? DateTime.now();

  factory DemoClockState({
    int? id,
    required String singletonKey,
    required DateTime mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  }) = _DemoClockStateImpl;

  factory DemoClockState.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoClockState(
      id: jsonSerialization['id'] as int?,
      singletonKey: jsonSerialization['singletonKey'] as String,
      mockNow: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['mockNow'],
      ),
      activeScenario: jsonSerialization['activeScenario'] as String?,
      isClockAdvanced: jsonSerialization['isClockAdvanced'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(
              jsonSerialization['isClockAdvanced'],
            ),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String singletonKey;

  DateTime mockNow;

  String activeScenario;

  bool isClockAdvanced;

  DateTime updatedAt;

  /// Returns a shallow copy of this [DemoClockState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoClockState copyWith({
    int? id,
    String? singletonKey,
    DateTime? mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoClockState',
      if (id != null) 'id': id,
      'singletonKey': singletonKey,
      'mockNow': mockNow.toJson(),
      'activeScenario': activeScenario,
      'isClockAdvanced': isClockAdvanced,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoClockState',
      if (id != null) 'id': id,
      'singletonKey': singletonKey,
      'mockNow': mockNow.toJson(),
      'activeScenario': activeScenario,
      'isClockAdvanced': isClockAdvanced,
      'updatedAt': updatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _DemoClockStateImpl extends DemoClockState {
  _DemoClockStateImpl({
    int? id,
    required String singletonKey,
    required DateTime mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  }) : super._(
         id: id,
         singletonKey: singletonKey,
         mockNow: mockNow,
         activeScenario: activeScenario,
         isClockAdvanced: isClockAdvanced,
         updatedAt: updatedAt,
       );

  /// Returns a shallow copy of this [DemoClockState]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoClockState copyWith({
    Object? id = _Undefined,
    String? singletonKey,
    DateTime? mockNow,
    String? activeScenario,
    bool? isClockAdvanced,
    DateTime? updatedAt,
  }) {
    return DemoClockState(
      id: id is int? ? id : this.id,
      singletonKey: singletonKey ?? this.singletonKey,
      mockNow: mockNow ?? this.mockNow,
      activeScenario: activeScenario ?? this.activeScenario,
      isClockAdvanced: isClockAdvanced ?? this.isClockAdvanced,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
