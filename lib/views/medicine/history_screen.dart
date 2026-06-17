import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:smart_medicine_reminder/controllers/medicine_controller.dart';
import 'package:smart_medicine_reminder/utils/widgets/history/history%20_app_bar.dart';
import 'package:smart_medicine_reminder/utils/widgets/history/history_card.dart';
import 'package:smart_medicine_reminder/utils/widgets/history/history_empty_state.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final _medicineController = Get.find<MedicineController>();

  List<Map<String, dynamic>> _historyData = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    setState(() => _isLoading = true);
    final data = await _medicineController.getLastMonthHistory();
    setState(() {
      _historyData = data;
      _isLoading   = false;
    });
  }

  static String _formatTime(String dateStr) {
    try {
      return DateFormat('hh:mm a').format(DateTime.parse(dateStr));
    } catch (_) {
      return dateStr;
    }
  }

  static String _formatDate(String dateStr) {
    try {
      return DateFormat('dd MMM yyyy').format(DateTime.parse(dateStr));
    } catch (_) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: const HistoryAppBar(),
      body: _isLoading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF0883D8)),
            )
          : _historyData.isEmpty
              ? const HistoryEmptyState()
              : ListView.builder(
                  padding: const EdgeInsets.only(top: 14, bottom: 24),
                  itemCount: _historyData.length,
                  itemBuilder: (_, i) {
                    final item = _historyData[i];
                    return HistoryCard(
                      item: item,
                      formattedTime: _formatTime(item['scheduledTime'] ?? ''),
                      formattedDate: _formatDate(item['scheduledTime'] ?? ''),
                    );
                  },
                ),
    );
  }
}