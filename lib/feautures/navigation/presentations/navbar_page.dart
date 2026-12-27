import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/pages/budget_page.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/pages/home_page.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/pages/profile_page.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/pages/statistics_page.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/navigator_provider.dart';

import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/pages/transactions_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NavbarPage extends ConsumerWidget {
  const NavbarPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigatorProvider);
    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: [
          HomePage(),
          TransactionPage(),
          StatisticsPage(),
          BudgetPage(),
          ProfilePage(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currentIndex,
        onTap: (value) {
          ref.read(navigatorProvider.notifier).currentIndex(value);
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.sync_alt),
            label: 'Transactions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Statistics',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.wallet), label: 'Budget'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
