import 'package:flutter/material.dart';
import 'package:smart_medicine_reminder/utils/widgets/history/history_status_badge.dart';


class HistoryCard extends StatelessWidget {
  const HistoryCard({
    super.key,
    required this.item,
    required this.formattedTime,
    required this.formattedDate,
  });

  final Map<String, dynamic> item;
  final String formattedTime;
  final String formattedDate;

  @override
  Widget build(BuildContext context) {
    final status       = item['status']       ?? 'PENDING';
    final medicineName = item['medicineName'] ?? '';
    final patientName  = item['patientName']  ?? '';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
            child: Text(
              medicineName,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),

          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),

          
          _InfoRow(label: 'Patient', value: patientName),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),

          
          _InfoRow(label: 'Date', value: formattedDate),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),

          
          _InfoRow(label: 'Time', value: formattedTime, isBold: true),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),

          
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                const Text(
                  'Status:  ',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF666666),
                  ),
                ),
                HistoryStatusBadge(status: status),
              ],
            ),
          ),
        ],
      ),
    );
  }
}



class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  final String label;
  final String value;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Text(
            '$label:  ',
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF666666),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
              color: const Color(0xFF1A1A1A),
            ),
          ),
        ],
      ),
    );
  }
}