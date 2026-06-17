import 'package:flutter/material.dart';

class HistoryEmptyState extends StatelessWidget {
  const HistoryEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'No history found',
        style: TextStyle(fontSize: 15, color: Colors.grey),
      ),
    );
  }
}