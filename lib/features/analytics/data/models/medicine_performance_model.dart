
class MedicinePerformanceModel {
  final int medicineId;
  final String medicineName;
  final int taken;
  final int missed;

  const MedicinePerformanceModel({
    required this.medicineId,
    required this.medicineName,
    required this.taken,
    required this.missed,
  });

  double get adherencePercentage {
    final total = taken + missed;

    if (total == 0) return 0;

    return (taken / total) * 100;
  }

  factory MedicinePerformanceModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return MedicinePerformanceModel(
      medicineId: (map['medicineId'] as num).toInt(),
      medicineName: map['medicineName'] as String,
      taken: (map['taken'] as num).toInt(),
      missed: (map['missed'] as num).toInt(),
    );
  }
}
