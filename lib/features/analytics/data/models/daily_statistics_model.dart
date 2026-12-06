
class DailyStatisticsModel {
  final DateTime date;
  final int taken;
  final int missed;

  const DailyStatisticsModel({
    required this.date,
    required this.taken,
    required this.missed,
  });

  factory DailyStatisticsModel.fromRows({
    required DateTime date,
    required List<Map<String, dynamic>> rows,
  }) {
    int taken = 0;
    int missed = 0;

    for (final row in rows) {
      final status = row['status'] as String;
      final total = (row['total'] as num).toInt();

      if (status == 'taken') {
        taken = total;
      } else if (status == 'missed') {
        missed = total;
      }
    }

    return DailyStatisticsModel(
      date: date,
      taken: taken,
      missed: missed,
    );
  }
}
