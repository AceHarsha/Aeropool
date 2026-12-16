import 'package:serverpod/serverpod.dart';

import '../../generated/protocol.dart';

class ClockService {
  static Future<DateTime> getMockNow(Session session) async {
    final state = await DemoClockState.db.findFirstRow(
      session,
      where: (t) => t.singletonKey.equals('singleton'),
    );
    if (state != null) return state.mockNow.toUtc();
    final now = DateTime.now().toUtc();
    return DateTime.utc(now.year, now.month, now.day, now.hour, now.minute);
  }

  static Future<DateTime> setMockNow(
    Session session,
    DateTime newTime, {
    bool isAdvanced = true,
  }) async {
    final existing = await DemoClockState.db.findFirstRow(
      session,
      where: (t) => t.singletonKey.equals('singleton'),
    );
    final utcTime = newTime.toUtc();
    if (existing != null) {
      final updated = await DemoClockState.db.updateRow(
        session,
        existing.copyWith(
          mockNow: utcTime,
          isClockAdvanced: isAdvanced,
          updatedAt: DateTime.now().toUtc(),
        ),
      );
      return updated.mockNow;
    }

    final created = await DemoClockState.db.insertRow(
      session,
      DemoClockState(
        singletonKey: 'singleton',
        mockNow: utcTime,
        activeScenario: 'SUCCESSFUL_POOL',
        isClockAdvanced: isAdvanced,
      ),
    );
    return created.mockNow;
  }

  static Future<({DateTime previous, DateTime current})> advanceClock(
    Session session,
    int minutes,
  ) async {
    final previous = await getMockNow(session);
    final current = previous.add(Duration(minutes: minutes));
    await setMockNow(session, current, isAdvanced: true);
    return (previous: previous, current: current);
  }

  static Future<
    ({DateTime mockNow, String activeScenario, bool isClockAdvanced})
  >
  getState(Session session) async {
    final state = await DemoClockState.db.findFirstRow(
      session,
      where: (t) => t.singletonKey.equals('singleton'),
    );
    if (state != null) {
      return (
        mockNow: state.mockNow.toUtc(),
        activeScenario: state.activeScenario,
        isClockAdvanced: state.isClockAdvanced,
      );
    }
    return (
      mockNow: await getMockNow(session),
      activeScenario: 'SUCCESSFUL_POOL',
      isClockAdvanced: false,
    );
  }
}
