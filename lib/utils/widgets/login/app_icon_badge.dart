import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';

class AppIconBadge extends StatelessWidget {
  const AppIconBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Center(
        child: FaIcon(
          FontAwesomeIcons.pills,
          size: 36,
          color: AppColors.primary,
        ),
      ),
    );
  }
}