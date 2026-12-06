
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import 'package:medicine_reminder/core/errors/failure.dart';

import 'package:medicine_reminder/features/add_medicine/data/models/medicine_model.dart';
import 'package:medicine_reminder/features/add_medicine/data/models/does_schedule_model.dart';
import 'package:medicine_reminder/features/add_medicine/data/models/daily_does_model.dart';

import 'package:medicine_reminder/features/home/data/models/home_medicines_model.dart';

import 'package:medicine_reminder/features/edit_medicine/domain/use_cases/update_medicine_use_case.dart';

part 'update_medicine_state.dart';

class UpdateMedicineCubit extends Cubit<UpdateMedicineState> {
  UpdateMedicineCubit({required this.updateMedicineUseCase})
      : super(UpdateMedicineInitial());

  final UpdateMedicineUseCase updateMedicineUseCase;

  HomeMedicineModel? _originalMedicine;

  // Medicine Information

  String? medicineName = '';
  String? foodInstruction;
  String notes = '';

  void updateMedicineName(String value) {
    medicineName = value;
  }

  void updateFoodInstruction(String? value) {
    foodInstruction = value;
  }

  void updateNotes(String value) {
    notes = value;
  }

  // Schedule Information

  String frequency = 'onceDaily';

  List<int> selectedDays = [];
  List<int> customSelectedDays = [];

  List<String> doseTimes = [];

  DateTime startDate = DateTime.now();
  DateTime? endDate;

  bool enableNotifications = true;

  int? scheduleId;

  void updateFrequency(String value) {
    frequency = value;
  }

  // Selected Days

  void updateSelectedDays(List<int> value) {
    selectedDays = List<int>.from(value);
    customSelectedDays = List<int>.from(value);

    emit(UpdateMedicineFormUpdated());
  }

  void selectEveryDay() {
    selectedDays = List.generate(7, (index) => index);

    emit(UpdateMedicineFormUpdated());
  }

  void restoreCustomSelectedDays() {
    selectedDays = List<int>.from(customSelectedDays);

    emit(UpdateMedicineFormUpdated());
  }

  // Dose Times

  void updateDoseTimes(List<String> value) {
    doseTimes = List<String>.from(value);
  }

  void updateDoseTime(int index, String value) {
    if (index < 0) return;

    while (doseTimes.length <= index) {
      doseTimes.add(_getNextDoseTime());
    }

    doseTimes[index] = value;
  }

  void resetDoseTimes(int count) {
    if (count < 0) return;

    if (count < doseTimes.length) {
      doseTimes = doseTimes.take(count).toList();
      return;
    }

    while (doseTimes.length < count) {
      doseTimes.add(_getNextDoseTime());
    }
  }

  void addDoseTime() {
    doseTimes.add(_getNextDoseTime());
  }

  void removeDoseTime(int index) {
    if (index < 0 || index >= doseTimes.length) return;
    if (doseTimes.length <= 1) return;

    doseTimes.removeAt(index);
  }

  bool areDoseTimesValid() {
    return doseTimes.isNotEmpty &&
        doseTimes.every((time) => time.trim().isNotEmpty);
  }

  bool hasDuplicateDoseTimes() {
    final normalizedTimes = doseTimes.map((time) => time.trim()).toList();

    return normalizedTimes.toSet().length != normalizedTimes.length;
  }

  String _getNextDoseTime() {
    final now = TimeOfDay.now();

    return '${now.hour.toString().padLeft(2, '0')}:'
        '${now.minute.toString().padLeft(2, '0')}';
  }

  // Dates

  void updateStartDate(DateTime value) {
    startDate = value;

    if (endDate != null &&
        DateUtils.dateOnly(endDate!).isBefore(DateUtils.dateOnly(value))) {
      endDate = null;
    }

    emit(UpdateMedicineFormUpdated());
  }

  void updateEndDate(DateTime? value) {
    endDate = value;
    emit(UpdateMedicineFormUpdated());
  }

  void updateEnableNotifications(bool value) {
    enableNotifications = value;
  }

  // Daily Doses

  Map<int, double> dosesByDay = {};

  bool sameDoseEveryDay = true;

  void initializeDailyDoses({
    required List<DailyDoesModel> dailyDoses,
  }) {
    dosesByDay = {
      for (final dose in dailyDoses)
        dose.dayOfWeek: dose.doseAmount,
    };

    final uniqueDoses = dosesByDay.values.toSet();

    sameDoseEveryDay = uniqueDoses.length <= 1;
  }

  void updateDoseForDay(int day, double dose) {
    dosesByDay[day] = dose;
  }

  void updateDoseForAllDays(double dose) {
    for (final day in selectedDays) {
      dosesByDay[day] = dose;
    }
  }

  bool hasAtLeastOneDose() {
    return selectedDays.any((day) {
      final dose = dosesByDay[day];

      return dose != null && dose.isFinite && dose > 0;
    });
  }

  bool validateDailyDoses() {
    if (selectedDays.isEmpty) return false;

    for (final day in selectedDays) {
      final dose = dosesByDay[day];

      if (dose == null || !dose.isFinite || dose <= 0) {
        return false;
      }
    }

    return true;
  }

  List<DailyDoesModel> getDailyDoses() {
    return selectedDays.map((day) {
      return DailyDoesModel(
        scheduleId: scheduleId ?? 0,
        dayOfWeek: day,
        doseAmount: dosesByDay[day]!,
      );
    }).toList();
  }

  // Initialize Existing Medicine Data

  void initializeMedicine(HomeMedicineModel data) {
    _originalMedicine = data;

    medicineName = data.medicine.name;
    foodInstruction = data.medicine.foodInstruction;
    notes = data.medicine.notes ?? '';

    final schedule = data.schedule;

    if (schedule != null) {
      scheduleId = schedule.id;

      frequency = schedule.frequency;

      selectedDays = List<int>.from(schedule.selectedDays);
      customSelectedDays = List<int>.from(selectedDays);

      doseTimes = List<String>.from(schedule.doseTimes);

      startDate = schedule.startDate;
      endDate = schedule.endDate;

      enableNotifications = schedule.enableNotifications;
    }

    initializeDailyDoses(dailyDoses: data.dailyDoses);

    emit(UpdateMedicineFormUpdated());
  }

  // Check If There Are Changes

  bool hasChanges() {
    final original = _originalMedicine;

    if (original == null) return false;

    final originalMedicine = original.medicine;
    final originalSchedule = original.schedule;

    if (medicineName != originalMedicine.name) return true;

    if (foodInstruction != originalMedicine.foodInstruction) {
      return true;
    }

    if (notes != (originalMedicine.notes ?? '')) return true;

    if (originalSchedule == null) return true;

    if (frequency != originalSchedule.frequency) return true;

    if (!_sameList(selectedDays, originalSchedule.selectedDays)) {
      return true;
    }

    if (!_sameList(doseTimes, originalSchedule.doseTimes)) {
      return true;
    }

    if (startDate != originalSchedule.startDate) return true;

    if (endDate != originalSchedule.endDate) return true;

    if (enableNotifications != originalSchedule.enableNotifications) {
      return true;
    }

    final originalDoses = {
      for (final dose in original.dailyDoses)
        dose.dayOfWeek: dose.doseAmount,
    };

    if (dosesByDay.length != originalDoses.length) return true;

    for (final entry in originalDoses.entries) {
      if (dosesByDay[entry.key] != entry.value) {
        return true;
      }
    }

    return false;
  }

  bool _sameList<T>(List<T> first, List<T> second) {
    if (first.length != second.length) return false;

    for (int i = 0; i < first.length; i++) {
      if (first[i] != second[i]) return false;
    }

    return true;
  }

  // Save Updated Medicine

  Future<void> updateMedicine({
    required int medicineId,
  }) async {
    if (isClosed) return;

    emit(UpdateMedicineLoading());

    try {
      final medicineModel = MedicineModel(
        id: medicineId,
        name: medicineName,
        foodInstruction: foodInstruction,
        notes: notes,
      );

      final scheduleModel = DoesScheduleModel(
        id: scheduleId,
        medicineId: medicineId,
        frequency: frequency,
        selectedDays: selectedDays,
        doseTimes: doseTimes,
        startDate: startDate,
        endDate: endDate,
        enableNotifications: enableNotifications,
      );

      final result = await updateMedicineUseCase(
        medicineId: medicineId,
        medicine: medicineModel,
        schedule: scheduleModel,
        dailyDoses: getDailyDoses(),
      );

      if (isClosed) return;

      result.fold(
        (failure) {
          emit(UpdateMedicineFailure(failure));
        },
        (_) {
          emit(UpdateMedicineSuccess());
        },
      );
    } catch (e) {
      if (isClosed) return;

      emit(
        UpdateMedicineFailure(
          Failure(errorMessage: e.toString()),
        ),
      );
    }
  }
}
