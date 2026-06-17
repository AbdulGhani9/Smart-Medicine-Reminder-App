import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_medicine_reminder/utils/widgets/signup/signup_card.dart';
import 'package:smart_medicine_reminder/utils/widgets/signup/signup_header.dart';
import '../../controllers/auth_controller.dart';
 
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});
 
  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find<AuthController>();
 
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    final confirmPasswordController = TextEditingController();
 
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SignupHeader(),
                const SizedBox(height: 35),
                SignupCard(
                  nameController: nameController,
                  emailController: emailController,
                  passwordController: passwordController,
                  confirmPasswordController: confirmPasswordController,
                  authController: authController,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}