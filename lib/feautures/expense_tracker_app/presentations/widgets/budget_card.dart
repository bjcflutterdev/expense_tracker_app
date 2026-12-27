import 'package:flutter/material.dart';

Widget budgetCard() {
  return Card(
    child: ListTile(
      leading: const Icon(Icons.account_balance_wallet),
      title: const Text('Monthly Budget'),
      subtitle: const Text('Set your monthly budget'),
      trailing: const Icon(Icons.arrow_forward_ios),
    ),
  );
}
