import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:smart_medicine_reminder/controllers/medicine_controller.dart';
import 'package:smart_medicine_reminder/data/models/medicine_model.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';
import 'package:smart_medicine_reminder/utils/validators.dart';
import 'package:smart_medicine_reminder/utils/widgets/edit_medicine/edit_medicine_appbar.dart';
import 'package:smart_medicine_reminder/utils/widgets/edit_medicine/medicine_form_field.dart';
import 'package:smart_medicine_reminder/utils/widgets/edit_medicine/time_picker_field.dart';
import 'package:smart_medicine_reminder/utils/widgets/edit_medicine/update_btn.dart';
import 'package:smart_medicine_reminder/utils/widgets/edit_medicine/delete_btn.dart';

class EditMedicineScreen extends StatefulWidget {
  const EditMedicineScreen({super.key, required this.medicine});

  final Medicine medicine;

  @override
  State<EditMedicineScreen> createState() => _EditMedicineScreenState();
}

class _EditMedicineScreenState extends State<EditMedicineScreen> {
  final _medicineController = Get.find<MedicineController>();
  final _formKey = GlobalKey<FormState>();
  final _patientNameController = TextEditingController();
  final _medicineNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _ageController = TextEditingController();

  TimeOfDay? _selectedTime;

  @override
  void initState() {
    super.initState();
    _prefillFields();
  }

  @override
  void dispose() {
    _patientNameController.dispose();
    _medicineNameController.dispose();
    _phoneController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _prefillFields() {
    final med = widget.medicine;
    _patientNameController.text = med.patientName;
    _medicineNameController.text = med.medicineName;
    _phoneController.text = med.cnic.toString();
    _ageController.text = med.age;
    try {
      final dt = DateTime.parse(med.time);
      _selectedTime = TimeOfDay(hour: dt.hour, minute: dt.minute);
    } catch (_) {
      _selectedTime = null;
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(primary: Color(0xFF0883D8)),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedTime = picked);
  }

  DateTime _getDateTime() {
    final now = DateTime.now();
    return DateTime(
      now.year,
      now.month,
      now.day,
      _selectedTime!.hour,
      _selectedTime!.minute,
    );
  }

  void _onUpdatePressed() {
    if (_selectedTime == null) {
      setState(() {});
      return;
    }
    if (!_formKey.currentState!.validate()) return;

    _medicineController.updateMedicine(
      id: widget.medicine.id!,
      patientName: _patientNameController.text.trim(),
      medicineName: _medicineNameController.text.trim(),
      cnic: int.parse(_phoneController.text),
      age: _ageController.text.trim(),
      time: _getDateTime().toIso8601String(),
    );
    Get.back();
  }

  void _onDeletePressed() {
    Get.defaultDialog(
      title: AppStrings.deleteTitle,
      middleText: AppStrings.deleteMsg,
      textConfirm: AppStrings.deleteConfirm,
      textCancel: AppStrings.cancel,
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () {
        _medicineController.deleteMedicine(widget.medicine.id!);
        Get.back();
        Get.back();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F4F7),
      appBar: const EditMedicineAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.medicine.medicineName,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1A1A1A),
                ),
              ),

              const SizedBox(height: 16),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    MedicineFormField(
                      ctrl: _phoneController,
                      hint: AppStrings.phoneHint,
                      validator: AppValidator.validatePhoneNumber,
                      keyboardType: TextInputType.number,
                      formatters: [
                        FilteringTextInputFormatter.allow(RegExp(r'[0-9+]')),
                        LengthLimitingTextInputFormatter(
                          13,
                        ), 
                      ],
                    ),
                    const SizedBox(height: 12),
                    MedicineFormField(
                      ctrl: _patientNameController,
                      hint: AppStrings.patientHint,
                      validator: AppValidator.validateName,
                    ),
                    const SizedBox(height: 12),
                    MedicineFormField(
                      ctrl: _ageController,
                      hint: AppStrings.ageHint,
                      validator: AppValidator.validateAge,
                      keyboardType: TextInputType.number,
                      formatters: [FilteringTextInputFormatter.digitsOnly],
                    ),
                    const SizedBox(height: 12),
                    MedicineFormField(
                      ctrl: _medicineNameController,
                      hint: AppStrings.medicineHint,
                      validator: AppValidator.validateMedicineName,
                      inputAction: TextInputAction.done,
                    ),
                    const SizedBox(height: 12),
                    TimePickerField(
                      selectedTime: _selectedTime,
                      onTap: _pickTime,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(child: UpdateButton(onPressed: _onUpdatePressed)),
                  const SizedBox(width: 12),
                  Expanded(child: DeleteButton(onPressed: _onDeletePressed)),
                ],
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
