import 'package:flutter/material.dart';

class TimePickerField extends StatelessWidget {
  const TimePickerField({
    super.key,
    required this.selectedTime,
    required this.onTap,
  });

  final TimeOfDay? selectedTime;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasTime = selectedTime != null;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: hasTime
                ? const Color(0xFFCCCCCC)
                : const Color(0xFFD32F2F),
            width: 1.0,
          ),
        ),
        child: Row(
          children: [
            Text(
              hasTime ? selectedTime!.format(context) : 'Select Time',
              style: TextStyle(
                fontSize: 14,
                color: hasTime
                    ? const Color(0xFF222222)
                    : const Color(0xFFAAAAAA),
              ),
            ),
            const Spacer(),
            const Icon(Icons.access_time,
                size: 18, color: Color(0xFFAAAAAA)),
          ],
        ),
      ),
    );
  }
}