import 'package:flutter/material.dart';

class HistoryStatusBadge extends StatelessWidget {
  const HistoryStatusBadge({super.key, required this.status});

  final String status;

  static Color _color(String s) {
    switch (s) {
      case 'TAKEN':   return const Color(0xFF2E7D32);
      case 'MISSED':  return const Color(0xFFD32F2F);
      default:        return const Color(0xFFE65100);
    }
  }

  static String _label(String s) {
    switch (s) {
      case 'TAKEN':   return 'Taken';
      case 'MISSED':  return 'Missed';
      default:        return 'Pending';
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _color(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _label(status),
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}