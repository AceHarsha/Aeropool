import 'package:serverpod/serverpod.dart';

import '../../constants/aeropool_constants.dart';
import '../../generated/protocol.dart';
import '../flights/flight_service.dart';

class GuaranteeEvaluationResult {
  final String guaranteeStatus;
  final bool guaranteeEligible;
  final DateTime cutoffAt;
  final int timeRemainingSeconds;
  final bool fallbackRequired;
  final List<Map<String, dynamic>> offers;

  const GuaranteeEvaluationResult({
    required this.guaranteeStatus,
    required this.guaranteeEligible,
    required this.cutoffAt,
    required this.timeRemainingSeconds,
    required this.fallbackRequired,
    required this.offers,
  });
}

class GuaranteeEngine {
  static Map<String, dynamic> serializeOffer(FallbackOffer o) => {
    'id': o.externalId,
    'userId': o.userId,
    'poolMemberId': o.poolMemberId,
    'offerType': o.offerType,
    'providerName': o.providerName,
    'estimatedPricePaise': o.estimatedPricePaise,
    'estimatedWaitMinutes': o.estimatedWaitMinutes,
    'status': o.status,
    'isSimulated': o.isSimulated,
    'offeredAt': o.offeredAt.toUtc().toIso8601String(),
    'acceptedAt': o.acceptedAt?.toUtc().toIso8601String(),
    'reservationReference': o.reservationReference,
  };

  static Future<GuaranteeEvaluationResult> evaluateUserGuarantee(
    Session session, {
    required AeroUser user,
    required DateTime flightDepartureAt,
    required DateTime tripPlannedAt,
    required DateTime mockNow,
    PoolMember? poolMember,
    String? tripId,
  }) async {
    final cutoffAt = FlightService.calculateGuaranteeCutoffTime(
      flightDepartureAt,
    );
    final guaranteeEligible =
        tripPlannedAt.millisecondsSinceEpoch <= cutoffAt.millisecondsSinceEpoch;
    final rawRemaining =
        (cutoffAt.millisecondsSinceEpoch - mockNow.millisecondsSinceEpoch) ~/
        1000;
    final timeRemainingSeconds = rawRemaining < 0 ? 0 : rawRemaining;

    if (!guaranteeEligible) {
      return GuaranteeEvaluationResult(
        guaranteeStatus: 'INELIGIBLE',
        guaranteeEligible: false,
        cutoffAt: cutoffAt,
        timeRemainingSeconds: 0,
        fallbackRequired: false,
        offers: const [],
      );
    }

    final existingOffers = await FallbackOffer.db.find(
      session,
      where: (t) => t.userId.equals(user.externalId),
      orderBy: (t) => t.id,
    );

    if (existingOffers.any((o) => o.status == 'ACCEPTED')) {
      return GuaranteeEvaluationResult(
        guaranteeStatus: 'FALLBACK_ACCEPTED',
        guaranteeEligible: true,
        cutoffAt: cutoffAt,
        timeRemainingSeconds: timeRemainingSeconds,
        fallbackRequired: false,
        offers: existingOffers.map(serializeOffer).toList(),
      );
    }

    // Check confirmed membership inside confirmed pool
    final userMemberships = await PoolMember.db.find(
      session,
      where: (t) =>
          t.userId.equals(user.externalId) &
          t.membershipStatus.equals('CONFIRMED'),
    );
    for (final membership in userMemberships) {
      final pool = await Pool.db.findFirstRow(
        session,
        where: (t) =>
            t.externalId.equals(membership.poolId) &
            t.status.equals('CONFIRMED'),
      );
      if (pool != null) {
        return GuaranteeEvaluationResult(
          guaranteeStatus: 'POOL_CONFIRMED',
          guaranteeEligible: true,
          cutoffAt: cutoffAt,
          timeRemainingSeconds: timeRemainingSeconds,
          fallbackRequired: false,
          offers: const [],
        );
      }
    }

    if (mockNow.millisecondsSinceEpoch < cutoffAt.millisecondsSinceEpoch) {
      return GuaranteeEvaluationResult(
        guaranteeStatus: 'PROTECTED',
        guaranteeEligible: true,
        cutoffAt: cutoffAt,
        timeRemainingSeconds: timeRemainingSeconds,
        fallbackRequired: false,
        offers: const [],
      );
    }

    // Cutoff passed without confirmed pool -> generate idempotent offers in transaction
    var currentOffers = existingOffers;
    if (currentOffers.isEmpty) {
      currentOffers = await session.db.transaction((tx) async {
        // Re-check inside transaction with user row lock to prevent duplicate fallback creation
        await AeroUser.db.findById(
          session,
          user.id!,
          lockMode: LockMode.forUpdate,
          transaction: tx,
        );
        final lockedOffers = await FallbackOffer.db.find(
          session,
          where: (t) => t.userId.equals(user.externalId),
          transaction: tx,
          orderBy: (t) => t.id,
        );
        if (lockedOffers.isNotEmpty) return lockedOffers;

        final created = <FallbackOffer>[];
        for (final opt in fallbackOptions) {
          final inserted = await FallbackOffer.db.insertRow(
            session,
            FallbackOffer(
              externalId: generateUuidV4(),
              userRowId: user.id!,
              poolMemberRowId: poolMember?.id,
              userId: user.externalId,
              poolMemberId: poolMember?.externalId,
              tripId: tripId,
              offerType: opt.type,
              providerName: opt.provider,
              estimatedPricePaise: opt.estimatedPriceInr * 100,
              estimatedWaitMinutes: opt.estimatedWaitMinutes,
              status: 'OFFERED',
              isSimulated: true,
              offeredAt: mockNow.toUtc(),
            ),
            transaction: tx,
          );
          created.add(inserted);
        }
        return created;
      });
    }

    if (poolMember != null) {
      await PoolMember.db.updateRow(
        session,
        poolMember.copyWith(
          guaranteeStatus: 'FALLBACK_OFFERED',
          fallbackStatus: 'OFFERED',
        ),
      );
    }

    return GuaranteeEvaluationResult(
      guaranteeStatus: 'FALLBACK_OFFERED',
      guaranteeEligible: true,
      cutoffAt: cutoffAt,
      timeRemainingSeconds: 0,
      fallbackRequired: true,
      offers: currentOffers.map(serializeOffer).toList(),
    );
  }
}
