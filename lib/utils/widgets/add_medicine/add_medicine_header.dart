import 'package:flutter/material.dart';

class AddMedicineHeader extends StatelessWidget {
  const AddMedicineHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 52, bottom: 36),
      decoration: const BoxDecoration(color: Color(0xFF0883D8)),
      child: const Center(
        child: Text(
          'Add Medicine',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 0.3,
          ),
        ),
      ),
    );
  }
}