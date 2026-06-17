import 'package:flutter/material.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';


class UpdateButton extends StatelessWidget {
  const UpdateButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: AppDimens.buttonHeightSm,
      child: ElevatedButton(
        onPressed: onPressed,
        style: AppButtonStyles.primarySquare,
        child: const Text(
          AppStrings.update,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}