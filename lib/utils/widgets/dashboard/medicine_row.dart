import 'package:flutter/material.dart';

class MedicineRowItem extends StatelessWidget {
  const MedicineRowItem({
    super.key,
    required this.medicineName,
    required this.time,
    required this.isLast,
    required this.status,
    this.onTap,
    this.onMarkTaken,
  });

  final String medicineName;
  final String time;
  final bool isLast;
  final String status; // PENDING, TAKEN, MISSED
  final VoidCallback? onTap;
  final VoidCallback? onMarkTaken;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: Row(
              children: [
                // Status indicator dot
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _statusColor(),
                  ),
                ),

                // Medicine name + time
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        medicineName,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF222222),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        time,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF888888),
                        ),
                      ),
                    ],
                  ),
                ),

                // Mark as Done button — only show when PENDING
                if (status == 'PENDING')
                  GestureDetector(
                    onTap: onMarkTaken,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0883D8),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        'Mark Done',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),

                // TAKEN badge
                if (status == 'TAKEN')
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4CAF50).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Taken',
                      style: TextStyle(
                        color: Color(0xFF4CAF50),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                // MISSED badge
                if (status == 'MISSED')
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.10),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text(
                      'Missed',
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (!isLast)
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
      ],
    );
  }

  Color _statusColor() {
    switch (status) {
      case 'TAKEN':
        return const Color(0xFF4CAF50);
      case 'MISSED':
        return Colors.red;
      default:
        return const Color(0xFFFFA726); // orange for PENDING
    }
  }
}