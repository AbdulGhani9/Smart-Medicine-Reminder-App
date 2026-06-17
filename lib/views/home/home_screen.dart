import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:smart_medicine_reminder/controllers/medicine_controller.dart';
import 'package:smart_medicine_reminder/utils/widgets/dashboard/add_medicine.dart';
import 'package:smart_medicine_reminder/utils/widgets/dashboard/header.dart';
import 'package:smart_medicine_reminder/utils/widgets/dashboard/medicine_list.dart';
import 'package:smart_medicine_reminder/views/medicine/add_medicine_screen.dart';
import 'package:smart_medicine_reminder/views/medicine/edit_medicine_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  final _medicineController = Get.find<MedicineController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _waitUntilReady();
      await _refreshData();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        await _refreshData();
      });
    }
  }

  Future<void> _waitUntilReady() async {
    if (_medicineController.isReady.value) return;
    await Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 100));
      return !_medicineController.isReady.value;
    });
  }

  Future<void> _refreshData() async {
    await _medicineController.fetchMedicines();
    await _medicineController.ensureTodayHistory();
    await _medicineController.loadHistory();
    await _medicineController.checkMissed();
  }

  String _formatTime(String time) {
    try {
      return DateFormat('h:mm a').format(DateTime.parse(time));
    } catch (_) {
      return time;
    }
  }

  // Match each medicine with its today's history record
  List<Map<String, dynamic>> _buildMedicineRows() {
    final now = DateTime.now();
    final todayPrefix =
        "${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}";

    return _medicineController.medicines.map((med) {
      // Find today's history for this medicine
      final historyRecord = _medicineController.historyList.firstWhereOrNull(
        (h) =>
            h['medicineId'] == med.id &&
            (h['scheduledTime'] as String).startsWith(todayPrefix),
      );

      return {
        'medicineName': med.medicineName,
        'time': _formatTime(med.time),
        'status': historyRecord?['status'] ?? 'PENDING',
        'historyId': historyRecord?['id'],
      };
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      body: Column(
        children: [
          const HomeHeader(),
          Expanded(child: Obx(() => _buildBody())),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_medicineController.isLoading.value) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF0883D8)),
      );
    }

    if (_medicineController.medicines.isEmpty) {
      return Column(
        children: [
          const Spacer(),
          const Icon(Icons.medication_outlined, size: 64, color: Colors.grey),
          const SizedBox(height: 12),
          const Text(
            'No medicines added yet',
            style: TextStyle(fontSize: 15, color: Colors.grey),
          ),
          const Spacer(),
          AddMedicineButton(
            onPressed: () => Get.to(() => const AddMedicineScreen()),
          ),
          const SizedBox(height: 16),
        ],
      );
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          MedicineListCard(
            medicines: _buildMedicineRows(),
            onTapMedicine: (index) {
              final med = _medicineController.medicines[index];
              Get.to(() => EditMedicineScreen(medicine: med));
            },
            onMarkTaken: (historyId) {
              _medicineController.markAsTaken(historyId);
            },
          ),
          AddMedicineButton(
            onPressed: () => Get.to(() => const AddMedicineScreen()),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}