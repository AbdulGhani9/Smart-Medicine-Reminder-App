import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';
import 'package:smart_medicine_reminder/utils/widgets/add_medicine/add_medicine_header.dart';
import 'package:smart_medicine_reminder/utils/widgets/add_medicine/form_card.dart';
import '../../controllers/medicine_controller.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key});

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  final _medicineController = Get.find<MedicineController>();
  final _formKey = GlobalKey<FormState>();
  final _patientNameController = TextEditingController();
  final _medicineNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _ageController = TextEditingController();

  TimeOfDay _selectedTime = TimeOfDay.now();

  @override
  void dispose() {
    _patientNameController.dispose();
    _medicineNameController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _incrementHour() => setState(() {
        _selectedTime = TimeOfDay(
          hour: (_selectedTime.hour + 1) % 24,
          minute: _selectedTime.minute,
        );
      });

  void _decrementHour() => setState(() {
        _selectedTime = TimeOfDay(
          hour: (_selectedTime.hour - 1 + 24) % 24,
          minute: _selectedTime.minute,
        );
      });

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) => Theme(
        data: ThemeData.light().copyWith(
          colorScheme: const ColorScheme.light(primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  String _getTimeAsIso() {
    return DateTime(2000, 1, 1, _selectedTime.hour, _selectedTime.minute)
        .toIso8601String();
  }

  void _onSavePressed() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await _medicineController.addMedicine(
      patientName: _patientNameController.text.trim(),
      medicineName: _medicineNameController.text.trim(),
      cnic: int.parse(_phoneController.text),
      age: _ageController.text.trim(),
      time: _getTimeAsIso(), // ✅ fix
    );

    if (success) {
      Get.back();
    } else {
      Get.snackbar(
        "Already Exists",
        "'${_medicineNameController.text.trim()}' medicine already exists. Please use a different name.",
        backgroundColor: const Color(0xFFD32F2F),
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          AddMedicineHeader(),
          Expanded(
            child: FormCard(
              formKey: _formKey,
              phoneNumberController: _phoneController,
              patientNameController: _patientNameController,
              ageController: _ageController,
              medicineNameController: _medicineNameController,
              selectedTime: _selectedTime,
              onIncrementHour: _incrementHour,
              onDecrementHour: _decrementHour,
              onPickTime: _pickTime,
              onSave: _onSavePressed,
            ),
          ),
        ],
      ),
    );
  }
}