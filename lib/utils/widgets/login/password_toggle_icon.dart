import 'package:flutter/material.dart';
import 'package:smart_medicine_reminder/utils/constants.dart';

class PasswordToggleIcon extends StatelessWidget {
  const PasswordToggleIcon({
    super.key,
    required this.isVisible,
    required this.onTap,
  });

  final bool isVisible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        isVisible
            ? Icons.visibility_outlined
            : Icons.visibility_off_outlined,
        color: AppColors.iconMuted,
      ),
    );
  }
}