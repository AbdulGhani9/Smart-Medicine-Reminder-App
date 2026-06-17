import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_medicine_reminder/data/database/db_helper.dart';
import 'package:smart_medicine_reminder/services/notification_service.dart';
import '../data/models/medicine_model.dart';

class MedicineController extends GetxController {
  var isReady = false.obs;
  final DBHelper _dbHelper = DBHelper();

  NotificationService get _notificationService =>
      Get.find<NotificationService>();

  String get _userId => FirebaseAuth.instance.currentUser?.uid ?? '';

  var medicines = <Medicine>[].obs;
  var historyList = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _initData();
    startMissedChecker();
  }

  Future<void> _initData() async {
    await fetchMedicines();
    await ensureTodayHistory();
    await loadHistory();
    await checkMissed();
    await rescheduleAllNotifications();
    isReady.value = true;
  }

  Future<void> ensureTodayHistory() async {
    final allMedicinesMap = await _dbHelper.getMedicines(_userId);
    final allMedicines = allMedicinesMap
        .map((e) => Medicine.fromMap(e))
        .toList();

    final now = DateTime.now();
    final todayPrefix =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

    for (var med in allMedicines) {
      await _dbHelper.cleanDuplicateHistory(med.id!, todayPrefix);

      final existing = await _dbHelper.getTodayHistory(med.id!);
      if (existing != null) continue;

      final medTime = DateTime.parse(med.time);
      final todayScheduled = DateTime(
        now.year,
        now.month,
        now.day,
        medTime.hour,
        medTime.minute,
      );

      final dateStr =
          "${todayScheduled.year}-${todayScheduled.month.toString().padLeft(2, '0')}-${todayScheduled.day.toString().padLeft(2, '0')}"
          "T${todayScheduled.hour.toString().padLeft(2, '0')}:${todayScheduled.minute.toString().padLeft(2, '0')}:00";

      await _dbHelper.insertHistory({
        "userId": _userId,
        "medicineId": med.id,
        "patientName": med.patientName,
        "medicineName": med.medicineName,
        "cnic": med.cnic,
        "age": med.age,
        "scheduledTime": dateStr,
        "status": "PENDING",
      });
    }
  }

  Future<void> fetchMedicines() async {
    try {
      isLoading.value = true;
      final data = await _dbHelper.getMedicines(_userId);
      medicines.value = data.map((e) => Medicine.fromMap(e)).toList();
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch medicines");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadHistory() async {
    final data = await _dbHelper.getAllHistories(_userId);
    historyList.value = data;
  }

 Future<bool> addMedicine({
  required String patientName,
  required String medicineName,
  required int cnic,
  required String age,
  required String time,
}) async {
  try {
    
    final exists = await _dbHelper.isMedicineExists(_userId, medicineName);
    if (exists) {
      return false; 
    }

    final medicine = Medicine(
      userId: _userId,
      patientName: patientName,
      medicineName: medicineName,
      cnic: cnic,
      age: age,
      time: time,
    );

    final id = await _dbHelper.insertMedicine(medicine.toMap());

    final now = DateTime.now();
    final medTime = DateTime.parse(time);
    final todayScheduled = DateTime(
      now.year,
      now.month,
      now.day,
      medTime.hour,
      medTime.minute,
    );

    final scheduledTime = todayScheduled.isBefore(now)
        ? todayScheduled.add(const Duration(days: 1))
        : todayScheduled;

    final dateStr =
        "${todayScheduled.year}-${todayScheduled.month.toString().padLeft(2, '0')}-${todayScheduled.day.toString().padLeft(2, '0')}"
        "T${todayScheduled.hour.toString().padLeft(2, '0')}:${todayScheduled.minute.toString().padLeft(2, '0')}:00";

    await _dbHelper.insertHistory({
      "userId": _userId,
      "medicineId": id,
      "patientName": patientName,
      "medicineName": medicineName,
      "cnic": cnic,
      "age": age,
      "scheduledTime": dateStr,
      "status": "PENDING",
    });

    try {
      await _notificationService.scheduleNotification(
        id: id,
        title: "Medicine Reminder",
        body: "Time to take $medicineName",
        scheduledTime: scheduledTime,
      );
    } catch (notifError) {
      debugPrint("Notification scheduling failed: $notifError");
    }

    await loadHistory();
    await fetchMedicines();
    return true; 
  } catch (e) {
    Get.snackbar("Error", "Failed to add medicine");
    return false;
  }
}

  Future<void> updateMedicine({
    required int id,
    required String patientName,
    required String medicineName,
    required int cnic,
    required String age,
    required String time,
  }) async {
    try {
      await _dbHelper.updateMedicine(
        id,
        Medicine(
          id: id,
          userId: _userId,
          patientName: patientName,
          medicineName: medicineName,
          cnic: cnic,
          age: age,
          time: time,
        ).toMap(),
      );

      final now = DateTime.now();
      final medTime = DateTime.parse(time);
      final todayScheduled = DateTime(
        now.year,
        now.month,
        now.day,
        medTime.hour,
        medTime.minute,
      );

      final scheduledTime = todayScheduled.isBefore(now)
          ? todayScheduled.add(const Duration(days: 1))
          : todayScheduled;

      final dateStr =
          "${todayScheduled.year}-${todayScheduled.month.toString().padLeft(2, '0')}-${todayScheduled.day.toString().padLeft(2, '0')}"
          "T${todayScheduled.hour.toString().padLeft(2, '0')}:${todayScheduled.minute.toString().padLeft(2, '0')}:00";

      final todayPrefix =
          "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";
      await _dbHelper.deleteTodayHistory(id, todayPrefix);

      await _dbHelper.insertHistory({
        "userId": _userId,
        "medicineId": id,
        "patientName": patientName,
        "medicineName": medicineName,
        "cnic": cnic,
        "age": age,
        "scheduledTime": dateStr,
        "status": "PENDING",
      });

      await _notificationService.cancelNotification(id);

      try {
        await _notificationService.scheduleNotification(
          id: id,
          title: "Medicine Reminder",
          body: "Time to take $medicineName",
          scheduledTime: scheduledTime,
        );
      } catch (notifError) {
        debugPrint("Notification scheduling failed: $notifError");
      }

      await fetchMedicines();
      await loadHistory();
    } catch (e) {
      Get.snackbar("Error", "Failed to update medicine");
    }
  }

  Future<void> deleteMedicine(int id) async {
    try {
      await _dbHelper.deleteMedicine(id);
      await _notificationService.cancelNotification(id);
      await fetchMedicines();
      await loadHistory();
    } catch (e) {
      Get.snackbar("Error", "Failed to delete medicine");
    }
  }

  Future<void> markAsTaken(int historyId) async {
    try {
      final allHistory = await _dbHelper.getAllHistories(_userId);
      final record = allHistory.firstWhere((e) => e['id'] == historyId);

      final scheduledTime = DateTime.parse(record['scheduledTime']);
      final now = DateTime.now();

      if (now.isBefore(scheduledTime)) {
        final diff = scheduledTime.difference(now);
        final hours = diff.inHours;
        final minutes = diff.inMinutes % 60;

        String timeMsg;
        if (hours > 0 && minutes > 0) {
          timeMsg = "$hours hours $minutes minutes";
        } else if (hours > 0) {
          timeMsg = "$hours hour remaining";
        } else {
          timeMsg = "$minutes min remaining";
        }

        Get.snackbar(
          "Please Wait",
          timeMsg,
          backgroundColor: const Color(0xFF0883D8),
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
        );
        return;
      }

      await _dbHelper.updateHistoryStatus(historyId, "TAKEN");
      await loadHistory();
      await fetchMedicines();
    } catch (e) {
      Get.snackbar("Error", "Failed to mark as taken");
    }
  }

  Future<List<Map<String, dynamic>>> getLastMonthHistory() async {
    return await _dbHelper.getLastMonthHistories(_userId);
  }

  Future<void> checkMissed() async {
    final pending = await _dbHelper.getPendingHistories(_userId);
    bool updated = false;

    for (var item in pending) {
      final time = DateTime.parse(item['scheduledTime']);
      if (time.isBefore(DateTime.now().subtract(const Duration(minutes: 1)))) {
        await _dbHelper.updateHistoryStatus(item['id'], "MISSED");
        updated = true;
      }
    }

    if (updated) {
      await loadHistory();
    }
  }

  Future<void> startMissedChecker() async {
    Future.delayed(const Duration(minutes: 1), () async {
      await checkMissed();
      startMissedChecker();
    });
  }

  void clearData() {
    medicines.value = [];
    historyList.value = [];
    isReady.value = false;
  }

  Future<void> resetData() async {
    medicines.value = [];
    historyList.value = [];
    isReady.value = false;
    await _initData();
  }

  Future<void> rescheduleAllNotifications() async {
    final allMedicinesMap = await _dbHelper.getMedicines(_userId);
    final allMedicines =
        allMedicinesMap.map((e) => Medicine.fromMap(e)).toList();

    for (var med in allMedicines) {
      final medTime = DateTime.parse(med.time);
      final now = DateTime.now();

      final todayScheduled = DateTime(
        now.year,
        now.month,
        now.day,
        medTime.hour,
        medTime.minute,
      );

      final scheduledTime = todayScheduled.isBefore(now)
          ? todayScheduled.add(const Duration(days: 1))
          : todayScheduled;

      try {
        await _notificationService.scheduleNotification(
          id: med.id!,
          title: "Medicine Reminder",
          body: "Time to take ${med.medicineName}",
          scheduledTime: scheduledTime,
        );
      } catch (notifError) {
        debugPrint("Notification scheduling failed: $notifError");
      }
    }
  }
}