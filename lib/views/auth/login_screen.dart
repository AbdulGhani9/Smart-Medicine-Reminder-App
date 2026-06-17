import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_medicine_reminder/controllers/auth_controller.dart';
import 'package:smart_medicine_reminder/utils/validators.dart';
import 'package:smart_medicine_reminder/utils/widgets/login/login_btn.dart';
import 'package:smart_medicine_reminder/utils/widgets/login/login_input.dart';
import 'package:smart_medicine_reminder/utils/widgets/login/signup_link.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _authController = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _passwordVisible = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();

    super.dispose();
  }

  void _onLoginPressed() {
    if (!_formKey.currentState!.validate()) return;
    _authController.login(
      _emailController.text.trim(),
      _passwordController.text.trim(),
    );
  }

  void _togglePasswordVisibility() {
    setState(() => _passwordVisible = !_passwordVisible);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A72C7),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [


                  Text(
                    'Welcome Back',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 32),

                  LoginInputField(
                    controller: _emailController,
                    hint: 'Email Address',
                    keyboardType: TextInputType.emailAddress,
                    validator: AppValidator.validateEmail,
                  ),

                  const SizedBox(height: 16),

                  LoginInputField(
                    controller: _passwordController,
                    hint: 'Password',
                    obscure: !_passwordVisible,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _passwordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.black45,
                        size: 20,
                      ),
                      onPressed: _togglePasswordVisibility,
                    ),
                    validator: AppValidator.validatePassword,
                  ),

                  const SizedBox(height: 24),

                  LoginButton(
                    onPressed: _onLoginPressed,
                    authController: _authController,
                  ),

                  const SizedBox(height: 20),

                  const LoginSignupLink(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
