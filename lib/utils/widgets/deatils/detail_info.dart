import 'package:flutter/material.dart';
import 'package:smart_medicine_reminder/utils/widgets/deatils/detail_info_row.dart';

class DetailInfoCard extends StatelessWidget {
  const DetailInfoCard({
    super.key,
    required this.cnic,
    required this.patientName,
    required this.age,
    required this.time,
  });

  final String cnic;
  final String patientName;
  final String age;
  final String time;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
          DetailInfoRow(label: 'CNIC', value: cnic),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
          DetailInfoRow(label: 'Patient', value: patientName),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
          DetailInfoRow(label: 'Age', value: '$age years'),
          const Divider(height: 1, thickness: 1, color: Color(0xFFEEEEEE)),
          DetailInfoRow(label: 'Time', value: time),
        ],
      ),
    );
  }
}