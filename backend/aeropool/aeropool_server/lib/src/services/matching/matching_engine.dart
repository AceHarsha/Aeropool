import '../../constants/aeropool_constants.dart';
import 'fare_engine_bridge.dart';

class CandidateUser {
  final String id;
  final String displayName;
  final double rating;
  final bool ratingIsSimulated;
  final String verificationMethod;
  final String verificationStatus;
  final bool verificationIsSimulated;
  final String gender;
  final String genderPreference;
  final String luggageSize;
  final int luggageUnits;
  final String destinationZoneId;
  final String flightId;
  final String flightNumber;
  final String arrivalAirportCode;
  final DateTime estimatedArrivalAt;
  final DateTime pickupReadyAt;

  const CandidateUser({
    required this.id,
    required this.displayName,
    required this.rating,
    required this.ratingIsSimulated,
    required this.verificationMethod,
    required this.verificationStatus,
    required this.verificationIsSimulated,
    required this.gender,
    required this.genderPreference,
    required this.luggageSize,
    required this.luggageUnits,
    required this.destinationZoneId,
    required this.flightId,
    required this.flightNumber,
    required this.arrivalAirportCode,
    required this.estimatedArrivalAt,
    required this.pickupReadyAt,
  });
}

class CandidatePoolMember {
  final String id;
  final String userId;
  final String membershipStatus;
  final CandidateUser user;
  final String flightNumber;
  final DateTime estimatedArrivalAt;
  final DateTime pickupReadyAt;
  final DateTime joinedAt;

  const CandidatePoolMember({
    required this.id,
    required this.userId,
    required this.membershipStatus,
    required this.user,
    required this.flightNumber,
    required this.estimatedArrivalAt,
    required this.pickupReadyAt,
    required this.joinedAt,
  });
}

class CandidatePool {
  final String id;
  final String poolCode;
  final String airportCode;
  final String destinationZoneId;
  final String destinationZoneName;
  final String status;
  final int maxPassengers;
  final int luggageCapacityUnits;
  final int currentPassengers;
  final DateTime estimatedPickupAt;
  final int baseSoloFarePaise;
  final List<CandidatePoolMember> members;

  const CandidatePool({
    required this.id,
    required this.poolCode,
    required this.airportCode,
    required this.destinationZoneId,
    required this.destinationZoneName,
    required this.status,
    required this.maxPassengers,
    required this.luggageCapacityUnits,
    required this.currentPassengers,
    required this.estimatedPickupAt,
    required this.baseSoloFarePaise,
    required this.members,
  });
}

class HardConstraintResult {
  final bool eligible;
  final String? reason;

  const HardConstraintResult({required this.eligible, this.reason});
}

class CompatibilityEvaluation {
  final bool isEligible;
  final String? rejectionReason;
  final int score;
  final int arrivalScore;
  final int destinationScore;
  final int luggageScore;
  final int pickupScore;
  final int verificationScore;
  final List<String> reasons;

  const CompatibilityEvaluation({
    required this.isEligible,
    this.rejectionReason,
    required this.score,
    required this.arrivalScore,
    required this.destinationScore,
    required this.luggageScore,
    required this.pickupScore,
    required this.verificationScore,
    required this.reasons,
  });
}

class MatchingEngine {
  static HardConstraintResult evaluateHardConstraints(
    CandidateUser user,
    CandidatePool pool,
  ) {
    // 1. Same arrival airport
    if (user.arrivalAirportCode != pool.airportCode) {
      return const HardConstraintResult(
        eligible: false,
        reason: 'Different arrival airport',
      );
    }

    // 2. User verification status
    if (user.verificationStatus != 'VERIFIED') {
      return const HardConstraintResult(
        eligible: false,
        reason: 'Traveller verification required',
      );
    }

    // 3. Active members and duplicate membership check
    final activeMembers = pool.members
        .where(
          (m) =>
              m.membershipStatus == 'RESERVED' ||
              m.membershipStatus == 'CONFIRMED',
        )
        .toList();

    if (activeMembers.any((m) => m.userId == user.id)) {
      return const HardConstraintResult(
        eligible: false,
        reason: 'Already a member of this pool',
      );
    }

    // 4. Pool open status
    if (pool.status == 'CANCELLED' ||
        pool.status == 'EXPIRED' ||
        pool.status == 'CONFIRMED') {
      if (pool.status == 'CANCELLED' || pool.status == 'EXPIRED') {
        return const HardConstraintResult(
          eligible: false,
          reason: 'Pool is not active',
        );
      }
    }

    // 5. Available passenger seat
    if (activeMembers.length >= pool.maxPassengers) {
      return const HardConstraintResult(
        eligible: false,
        reason: 'Pool is full',
      );
    }

    // 6. Arrival time window <= 30 minutes
    if (activeMembers.isNotEmpty) {
      final totalArrMs = activeMembers.fold<int>(
        0,
        (sum, m) => sum + m.estimatedArrivalAt.millisecondsSinceEpoch,
      );
      final avgMemberArrivalMs = totalArrMs / activeMembers.length;
      final diffMinutes =
          (user.estimatedArrivalAt.millisecondsSinceEpoch - avgMemberArrivalMs)
              .abs() /
          (60 * 1000);
      if (diffMinutes > AeroRules.arrivalMatchingWindowMinutes) {
        return HardConstraintResult(
          eligible: false,
          reason:
              'Arrival time difference (${diffMinutes.round()}m) exceeds 30-minute window',
        );
      }
    }

    // 7. Destination zone compatibility
    final zoneConfig = destinationZones
        .where((z) => z.zoneId == pool.destinationZoneId)
        .firstOrNull;
    final isSameZone = user.destinationZoneId == pool.destinationZoneId;
    final isCompatibleZone =
        zoneConfig?.compatibleZoneIds.contains(user.destinationZoneId) ?? false;
    if (!isSameZone && !isCompatibleZone) {
      return const HardConstraintResult(
        eligible: false,
        reason: 'Destination zone is incompatible',
      );
    }

    // 8. Luggage capacity
    final currentLuggageUnits = activeMembers.fold<int>(
      0,
      (sum, m) => sum + (luggageUnitsMap[m.user.luggageSize] ?? 2),
    );
    final userLuggageUnits = luggageUnitsMap[user.luggageSize] ?? 2;
    if (currentLuggageUnits + userLuggageUnits > pool.luggageCapacityUnits) {
      return const HardConstraintResult(
        eligible: false,
        reason: 'Luggage exceeds vehicle capacity',
      );
    }

    // 9. Reciprocal gender preferences (authoritative stored profiles only)
    for (final m in activeMembers) {
      final member = m.user;
      if (user.genderPreference == 'WOMEN_ONLY' && member.gender != 'WOMAN') {
        return const HardConstraintResult(
          eligible: false,
          reason: 'Gender preference conflict (requires women-only)',
        );
      }
      if (user.genderPreference == 'SAME_GENDER' &&
          (user.gender == 'UNDISCLOSED' ||
              member.gender == 'UNDISCLOSED' ||
              user.gender != member.gender)) {
        return const HardConstraintResult(
          eligible: false,
          reason: 'Gender preference conflict (requires same gender)',
        );
      }
      if (member.genderPreference == 'WOMEN_ONLY' && user.gender != 'WOMAN') {
        return const HardConstraintResult(
          eligible: false,
          reason: 'Pool member requires women-only',
        );
      }
      if (member.genderPreference == 'SAME_GENDER' &&
          (user.gender == 'UNDISCLOSED' ||
              member.gender == 'UNDISCLOSED' ||
              member.gender != user.gender)) {
        return const HardConstraintResult(
          eligible: false,
          reason: 'Pool member requires same gender',
        );
      }
    }

    return const HardConstraintResult(eligible: true);
  }

  static CompatibilityEvaluation calculateCompatibilityScore(
    CandidateUser user,
    CandidatePool pool,
  ) {
    final hardCheck = evaluateHardConstraints(user, pool);
    if (!hardCheck.eligible) {
      return CompatibilityEvaluation(
        isEligible: false,
        rejectionReason: hardCheck.reason,
        score: 0,
        arrivalScore: 0,
        destinationScore: 0,
        luggageScore: 0,
        pickupScore: 0,
        verificationScore: 0,
        reasons: const [],
      );
    }

    final activeMembers = pool.members
        .where(
          (m) =>
              m.membershipStatus == 'RESERVED' ||
              m.membershipStatus == 'CONFIRMED',
        )
        .toList();

    // 1. Arrival score (max 30)
    var arrivalDiffMinutes = 0.0;
    if (activeMembers.isNotEmpty) {
      final totalArrMs = activeMembers.fold<int>(
        0,
        (sum, m) => sum + m.estimatedArrivalAt.millisecondsSinceEpoch,
      );
      final avgArrivalMs = totalArrMs / activeMembers.length;
      arrivalDiffMinutes =
          (user.estimatedArrivalAt.millisecondsSinceEpoch - avgArrivalMs)
              .abs() /
          (60 * 1000);
    }
    final arrivalScore =
        (30 * (1 - arrivalDiffMinutes / AeroRules.arrivalMatchingWindowMinutes))
            .clamp(0.0, 30.0);

    // 2. Destination score (max 30)
    final isSameZone = user.destinationZoneId == pool.destinationZoneId;
    final destinationScore = isSameZone ? 30 : 22;

    // 3. Luggage score (max 20)
    final currentLuggage = activeMembers.fold<int>(
      0,
      (sum, m) => sum + (luggageUnitsMap[m.user.luggageSize] ?? 2),
    );
    final userLuggage = luggageUnitsMap[user.luggageSize] ?? 2;
    final remainingAfterUser =
        pool.luggageCapacityUnits - (currentLuggage + userLuggage);
    final luggageScore = remainingAfterUser >= 1 ? 20 : 12;

    // 4. Pickup readiness alignment (max 10)
    var pickupDiffMinutes = 0.0;
    if (activeMembers.isNotEmpty) {
      final totalPickupMs = activeMembers.fold<int>(
        0,
        (sum, m) => sum + m.pickupReadyAt.millisecondsSinceEpoch,
      );
      final avgPickupMs = totalPickupMs / activeMembers.length;
      pickupDiffMinutes =
          (user.pickupReadyAt.millisecondsSinceEpoch - avgPickupMs).abs() /
          (60 * 1000);
    }
    final cappedPickupDiff = pickupDiffMinutes > 30 ? 30.0 : pickupDiffMinutes;
    final pickupScore = (10 * (1 - cappedPickupDiff / 30)).clamp(0.0, 10.0);

    // 5. Verification quality (max 10)
    final allMembersVerified = activeMembers.every(
      (m) => m.user.verificationStatus == 'VERIFIED',
    );
    final verificationScore =
        (user.verificationStatus == 'VERIFIED' && allMembersVerified) ? 10 : 0;

    final totalScore =
        (arrivalScore +
                destinationScore +
                luggageScore +
                pickupScore +
                verificationScore)
            .round();

    final reasons = <String>[
      isSameZone ? 'Exact destination match' : 'Compatible destination route',
      arrivalDiffMinutes <= 15
          ? 'Close landing times (within ${arrivalDiffMinutes.round()} min)'
          : 'Compatible landing window (${arrivalDiffMinutes.round()} min diff)',
      luggageScore == 20
          ? 'Luggage fits comfortably with spare capacity'
          : 'Luggage fits standard sedan capacity',
      if (allMembersVerified) 'All co-travellers identity-verified',
    ];

    return CompatibilityEvaluation(
      isEligible: totalScore >= AeroRules.minCompatibilityScore,
      score: totalScore,
      arrivalScore: arrivalScore.round(),
      destinationScore: destinationScore,
      luggageScore: luggageScore,
      pickupScore: pickupScore.round(),
      verificationScore: verificationScore,
      reasons: reasons,
    );
  }

  static List<Map<String, dynamic>> rankPoolsForUser(
    CandidateUser user,
    List<CandidatePool> pools,
  ) {
    final ranked = <Map<String, dynamic>>[];

    for (final pool in pools) {
      final evalResult = calculateCompatibilityScore(user, pool);
      if (!evalResult.isEligible) continue;

      final activeMembers = pool.members
          .where(
            (m) =>
                m.membershipStatus == 'RESERVED' ||
                m.membershipStatus == 'CONFIRMED',
          )
          .toList();
      final newPassengerCount = activeMembers.length + 1;
      final baseSoloInr = pool.baseSoloFarePaise ~/ 100;
      final individualFarePaise = computePoolFarePerPersonPaise(
        baseSoloInr,
        newPassengerCount,
      );

      final avgPickupMs = activeMembers.isNotEmpty
          ? activeMembers.fold<int>(
                  0,
                  (sum, m) => sum + m.pickupReadyAt.millisecondsSinceEpoch,
                ) /
                activeMembers.length
          : pool.estimatedPickupAt.millisecondsSinceEpoch.toDouble();

      final pickupDiff =
          (user.pickupReadyAt.millisecondsSinceEpoch - avgPickupMs).abs();

      final membersPreview = activeMembers
          .map(
            (m) => {
              'id': m.user.id,
              'displayName': m.user.displayName,
              'rating': m.user.rating,
              'ratingIsSimulated': m.user.ratingIsSimulated,
              'verificationMethod': m.user.verificationMethod,
              'verificationStatus': m.user.verificationStatus,
              'verificationIsSimulated': m.user.verificationIsSimulated,
              'luggageSize': m.user.luggageSize,
              'gender': m.user.gender,
              'genderPreference': m.user.genderPreference,
              'membershipStatus': m.membershipStatus,
              'joinedAt': m.joinedAt.toUtc().toIso8601String(),
              'flightNumber': m.flightNumber,
              'estimatedArrivalAt': m.estimatedArrivalAt
                  .toUtc()
                  .toIso8601String(),
            },
          )
          .toList();

      final avgRating = activeMembers.isNotEmpty
          ? double.parse(
              (activeMembers.fold<double>(0.0, (s, m) => s + m.user.rating) /
                      activeMembers.length)
                  .toStringAsFixed(1),
            )
          : 5.0;

      final pickupReadyMs =
          user.pickupReadyAt.millisecondsSinceEpoch > avgPickupMs.round()
          ? user.pickupReadyAt.millisecondsSinceEpoch
          : avgPickupMs.round();

      ranked.add({
        'pool_id': pool.id,
        'pool_code': pool.poolCode,
        'compatibility_score': evalResult.score,
        'member_count': activeMembers.length,
        'available_seats': pool.maxPassengers - activeMembers.length,
        'estimated_fare_paise': individualFarePaise,
        'pickup_ready_at': DateTime.fromMillisecondsSinceEpoch(
          pickupReadyMs,
          isUtc: true,
        ).toIso8601String(),
        'trust_summary': {
          'verified_members_count': activeMembers
              .where((m) => m.user.verificationStatus == 'VERIFIED')
              .length,
          'average_rating': avgRating,
          'gender_compatibility': true,
          'luggage_fit': true,
        },
        'match_reasons': evalResult.reasons,
        'members_preview': membersPreview,
        '_pickupDiff': pickupDiff,
      });
    }

    ranked.sort((a, b) {
      final scoreCmp = (b['compatibility_score'] as int).compareTo(
        a['compatibility_score'] as int,
      );
      if (scoreCmp != 0) return scoreCmp;
      final fareCmp = (a['estimated_fare_paise'] as int).compareTo(
        b['estimated_fare_paise'] as int,
      );
      if (fareCmp != 0) return fareCmp;
      final diffCmp = (a['_pickupDiff'] as double).compareTo(
        b['_pickupDiff'] as double,
      );
      if (diffCmp != 0) return diffCmp;
      return (a['pool_id'] as String).compareTo(b['pool_id'] as String);
    });

    for (final item in ranked) {
      item.remove('_pickupDiff');
    }

    return ranked;
  }
}
