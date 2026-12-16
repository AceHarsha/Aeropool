import '../pricing/fare_engine.dart';

int computePoolFarePerPersonPaise(int baseSoloFareInr, int passengerCount) {
  return FareEngine.calculateFare(
    baseSoloFareInr,
    passengerCount,
  ).individualFarePaise;
}
