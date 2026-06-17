import 'package:flutter/material.dart';
import 'package:smart_medicine_reminder/controllers/auth_controller.dart';
import 'package:smart_medicine_reminder/utils/widgets/login/login_btn.dart';
import 'package:smart_medicine_reminder/utils/widgets/login/login_input.dart';
import 'package:smart_medicine_reminder/utils/widgets/login/signup_link.dart';


class LoginCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool passwordVisible;
  final VoidCallback onTogglePassword;
  final VoidCallback onLogin;
  final AuthController authController;

  const LoginCard({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.passwordVisible,
    required this.onTogglePassword,
    required this.onLogin,
    required this.authController,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: const Color(0xFF1565C0),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:  0.25),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Heading
            const Text(
              'Welcome Back',
              style: TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.3,
              ),
            ),
            const SizedBox(height: 28),

            // Email Field
            LoginInputField(
              controller: emailController,
              hint: 'Email Address',
         
              keyboardType: TextInputType.emailAddress,
              validator: (val) {
                if (val == null || val.isEmpty) return 'Email required';
                if (!val.contains('@')) return 'Enter valid email';
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Password Field
            LoginInputField(
              controller: passwordController,
              hint: 'Password',
        
              obscure: !passwordVisible,
              suffixIcon: IconButton(
                icon: Icon(
                  passwordVisible
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: Colors.white70,
                  size: 20,
                ),
                onPressed: onTogglePassword,
              ),
              validator: (val) {
                if (val == null || val.isEmpty) return 'Password required';
                if (val.length < 6) return 'Min 6 characters';
                return null;
              },
            ),
            const SizedBox(height: 28),

            // Login Button
            LoginButton(
              onPressed: onLogin,
              authController: authController,
            ),
            const SizedBox(height: 20),

            // Sign Up Link
            const LoginSignupLink(),
          ],
        ),
      ),
    );
  }
}