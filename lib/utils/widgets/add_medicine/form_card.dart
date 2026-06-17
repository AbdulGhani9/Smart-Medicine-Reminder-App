import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:smart_medicine_reminder/utils/validators.dart';
import 'package:smart_medicine_reminder/utils/widgets/add_medicine/add_medicine_field.dart';
import 'package:smart_medicine_reminder/utils/widgets/add_medicine/save_btn.dart';

class FormCard extends StatelessWidget {
  const FormCard({
    super.key,
    required this.formKey,
    required this.phoneNumberController,
    required this.patientNameController,
    required this.ageController,
    required this.medicineNameController,
    required this.selectedTime,
    required this.onIncrementHour,
    required this.onDecrementHour,
    required this.onPickTime,
    required this.onSave,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController phoneNumberController;
  final TextEditingController patientNameController;
  final TextEditingController ageController;
  final TextEditingController medicineNameController;
  final TimeOfDay selectedTime;
  final VoidCallback onIncrementHour;
  final VoidCallback onDecrementHour;
  final VoidCallback onPickTime;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF0F4F8),
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
          children: [
            _FieldCard(
              label: 'PATIENT NAME',
              child: StyledField(
                controller: patientNameController,
                hint: 'Enter patient name',
                validator: AppValidator.validateName,
              ),
            ),
            const SizedBox(height: 12),

            _FieldCard(
              label: 'MEDICINE NAME',
              child: StyledField(
                controller: medicineNameController,
                hint: 'Enter medicine name',
                validator: AppValidator.validateMedicineName,
              ),
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: _FieldCard(
                    label: 'Phone Number ',
                    child: StyledField(
                      controller: phoneNumberController,
                      hint: '0000000000000',
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: AppValidator.validatePhoneNumber,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _FieldCard(
                    label: 'AGE',
                    child: StyledField(
                      controller: ageController,
                      hint: 'Enter age',
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      validator: AppValidator.validateAge,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            _FieldCard(
              label: 'REMINDER TIME',
              child: GestureDetector(
                onTap: onPickTime,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CircleBtn(icon: Icons.remove, onTap: onDecrementHour),
                    Text(
                      selectedTime.format(context),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A1A2E),
                        letterSpacing: 1,
                      ),
                    ),
                    CircleBtn(icon: Icons.add, onTap: onIncrementHour),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0883D8),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Save Reminder',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FieldCard extends StatelessWidget {
  const _FieldCard({required this.label, required this.child});
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0883D8).withValues(alpha: 0.07),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFF0883D8),
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6),
          child,
        ],
      ),
    );
  }
}
