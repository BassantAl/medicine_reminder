
class WeeklyStatisticsModel {
  final int taken;
  final int missed;

  const WeeklyStatisticsModel({
    required this.taken,
    required this.missed,
  });

  double get adherencePercentage {
    final total = taken + missed;

    if (total == 0) return 0;

    return (taken / total) * 100;
  }
}
