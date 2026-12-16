class FareShare {
  final String memberId;
  final int farePaise;

  const FareShare({required this.memberId, required this.farePaise});

  Map<String, dynamic> toJson() => {
    'member_id': memberId,
    'fare_paise': farePaise,
  };
}

class FareCalculationResult {
  final int totalFarePaise;
  final int individualFarePaise;
  final int savingsAmountPaise;
  final double savingsPercent;
  final List<FareShare> shares;

  const FareCalculationResult({
    required this.totalFarePaise,
    required this.individualFarePaise,
    required this.savingsAmountPaise,
    required this.savingsPercent,
    required this.shares,
  });
}

class FareEngine {
  /// For n = 1, total_fare = base_solo_fare.
  /// For n >= 2, total_fare = base_solo_fare + 50 * (n - 2).
  /// All calculations performed in integer paise (1 INR = 100 paise).
  static FareCalculationResult calculateFare(
    int baseSoloFareInr,
    int passengerCount, [
    List<String> memberIds = const [],
  ]) {
    final baseSoloFarePaise = baseSoloFareInr * 100;

    if (passengerCount <= 0) {
      return const FareCalculationResult(
        totalFarePaise: 0,
        individualFarePaise: 0,
        savingsAmountPaise: 0,
        savingsPercent: 0,
        shares: [],
      );
    }

    final int totalFarePaise;
    if (passengerCount == 1) {
      totalFarePaise = baseSoloFarePaise;
    } else {
      const additionalDetourChargePaise = 50 * 100;
      totalFarePaise =
          baseSoloFarePaise +
          additionalDetourChargePaise * (passengerCount - 2);
    }

    final baseShare = totalFarePaise ~/ passengerCount;
    final remainder = totalFarePaise % passengerCount;

    final sortedMemberIds = [...memberIds]..sort();
    final shares = <FareShare>[];
    for (var i = 0; i < passengerCount; i++) {
      final memberId = i < sortedMemberIds.length
          ? sortedMemberIds[i]
          : 'member-${i + 1}';
      final extraPaise = i < remainder ? 1 : 0;
      shares.add(
        FareShare(memberId: memberId, farePaise: baseShare + extraPaise),
      );
    }

    final individualFarePaise = (totalFarePaise / passengerCount).round();
    final savingsAmountPaise = (baseSoloFarePaise - individualFarePaise).clamp(
      0,
      baseSoloFarePaise,
    );
    final rawPercent = baseSoloFarePaise > 0
        ? (savingsAmountPaise / baseSoloFarePaise) * 100.0
        : 0.0;
    final savingsPercent = double.parse(rawPercent.toStringAsFixed(1));

    return FareCalculationResult(
      totalFarePaise: totalFarePaise,
      individualFarePaise: individualFarePaise,
      savingsAmountPaise: savingsAmountPaise,
      savingsPercent: savingsPercent,
      shares: shares,
    );
  }

  static Map<String, dynamic> getFareSplitDetails(
    String poolId,
    int baseSoloFareInr,
    int passengerCount,
    List<String> memberIds,
  ) {
    final result = calculateFare(baseSoloFareInr, passengerCount, memberIds);
    return {
      'pool_id': poolId,
      'passenger_count': passengerCount,
      'solo_fare_paise': baseSoloFareInr * 100,
      'pool_total_fare_paise': result.totalFarePaise,
      'fare_per_person_paise': result.individualFarePaise,
      'individual_shares': result.shares.map((s) => s.toJson()).toList(),
      'savings_amount_paise': result.savingsAmountPaise,
      'savings_percent': result.savingsPercent,
      'currency': 'INR',
      'is_estimate': true,
    };
  }
}
