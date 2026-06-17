import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_medicine_reminder/controllers/auth_controller.dart';

class LoginButton extends StatelessWidget {
  final VoidCallback onPressed;
  final AuthController authController;

  const LoginButton({
    super.key,
    required this.onPressed,
    required this.authController,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() => SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: authController.isLoading.value ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              foregroundColor: Colors.white,
              disabledBackgroundColor:
                  const Color(0xFF4CAF50).withOpacity(0.6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              elevation: 2,
            ),
            child: authController.isLoading.value
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : const Text(
                    'Login',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
          ),
        ));
  }
}