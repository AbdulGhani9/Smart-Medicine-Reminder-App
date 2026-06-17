import 'package:flutter/material.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';


class TimePickerRow extends StatelessWidget {
  const TimePickerRow({
    super.key,
    required this.selectedTime,
    required this.onIncrement,
    required this.onDecrement,
    required this.onTap,
  });

  final TimeOfDay selectedTime;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final timeFormatted = selectedTime.format(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: AppDecorations.fieldContainer,
      child: Row(
        children: [
          const Icon(Icons.access_time_rounded,
              color: AppColors.iconMuted, size: AppDimens.iconSm),
          const SizedBox(width: 10),
          const Text(
            AppStrings.timeLabel,
            style: TextStyle(fontSize: 15, color: AppColors.iconMuted),
          ),
          const Spacer(),
          Column(
            children: [
              GestureDetector(
                onTap: onIncrement,
                child: const Icon(Icons.keyboard_arrow_up,
                    color: AppColors.iconMuted, size: 22),
              ),
              GestureDetector(
                onTap: onTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: AppDecorations.timeChip,
                  child: Text(
                    timeFormatted,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: onDecrement,
                child: const Icon(Icons.keyboard_arrow_down,
                    color: AppColors.iconMuted, size: 22),
              ),
            ],
          ),
        ],
      ),
    );
  }
}