import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:smart_medicine_reminder/controllers/auth_controller.dart';
import 'package:smart_medicine_reminder/utils/widgets/signup/signup_btn.dart';
import 'package:smart_medicine_reminder/utils/widgets/signup/signup_input_field.dart';

class SignupCard extends StatelessWidget {
  const SignupCard({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.authController,
  });

  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final AuthController authController;

  void _onCreateAccount() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    final confirm = confirmPasswordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty || confirm.isEmpty) {
      Get.snackbar("Error", "Please fill in all fields");
      return;
    }
    if (password != confirm) {
      Get.snackbar("Error", "Passwords do not match");
      return;
    }

    authController.signup(email, password, name);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDDE3EF), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 17),
          AuthTextField(controller: nameController, hintText: 'Full Name'),
          const SizedBox(height: 14),
          AuthTextField(
            controller: emailController,
            hintText: 'Email Address',
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 14),
          AuthTextField(
            controller: passwordController,
            hintText: 'Password',
            obscureText: true,
          ),
          const SizedBox(height: 14),
          AuthTextField(
            controller: confirmPasswordController,
            hintText: 'Confirm Password',
            obscureText: true,
          ),
          const SizedBox(height: 24),
          Obx(
            () => CreateAccountButton(
              isLoading: authController.isLoading.value,
              onPressed: _onCreateAccount,
            ),
          ),
        ],
      ),
    );
  }
}
