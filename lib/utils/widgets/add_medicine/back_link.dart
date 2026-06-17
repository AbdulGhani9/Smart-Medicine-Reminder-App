import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';


class BackLink extends StatelessWidget {
  const BackLink({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: GestureDetector(
        onTap: () => Get.back(),
        child: const Text(
          AppStrings.backToMeds,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.textMuted,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    );
  }
}