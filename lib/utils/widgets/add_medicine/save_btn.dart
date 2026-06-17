// ── Circle +/- button ─────────────────────────────────────────────────────────
import 'package:flutter/material.dart';

class CircleBtn extends StatelessWidget {
  const CircleBtn({ super.key,required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: const BoxDecoration(
          color: Color(0xFF0883D8),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }
}