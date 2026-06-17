import 'package:flutter/material.dart';
import 'package:smart_medicine_reminder/utils/widgets/dashboard/medicine_row.dart';

class MedicineListCard extends StatelessWidget {
  const MedicineListCard({
    super.key,
    required this.medicines,
    this.onTapMedicine,
    this.onMarkTaken,
  });

  final List<Map<String, dynamic>> medicines;
  final Function(int index)? onTapMedicine;
  final Function(int historyId)? onMarkTaken;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Text(
              "Today's Medicines",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
          ...List.generate(medicines.length, (index) {
            final med = medicines[index];
            return MedicineRowItem(
              medicineName: med['medicineName'] ?? '',
              time: med['time'] ?? '',
              status: med['status'] ?? 'PENDING',
              isLast: index == medicines.length - 1,
              onTap: () => onTapMedicine?.call(index),
              onMarkTaken: med['historyId'] != null
                  ? () => onMarkTaken?.call(med['historyId'])
                  : null,
            );
          }),
        ],
      ),
    );
  }
}