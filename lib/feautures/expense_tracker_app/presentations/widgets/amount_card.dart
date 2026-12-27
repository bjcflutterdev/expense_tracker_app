import 'package:flutter/material.dart';

Widget amountCard(String title, int amount) {
  final isIncome = title == 'Income';

  return Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(title),
          const SizedBox(height: 8),
          Text(
            '₹ $amount',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isIncome ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    ),
  );
}
