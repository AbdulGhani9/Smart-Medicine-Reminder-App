
import 'package:flutter/material.dart';

class SignupHeader extends StatelessWidget {
  const SignupHeader({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Text(
      'Sign Up Screen',
      style: TextStyle(
        fontSize: 25,
        fontWeight: FontWeight.bold,
        color: const Color(0xFF1A5DC8).withValues(alpha:  0.7),
      ),
    );
  }
}