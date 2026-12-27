import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/pages/expense_edit_page.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/category_provider.dart';

import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/expense_provider.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/amount_card.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/balance_dart.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/budget_card.dart';

import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_show_diolog.dart';

import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/transaction_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    final expenseAsync = ref.watch(expenseProvider);
    final categoriesAsync = ref.watch(categoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My Finance')),

      body: expenseAsync.when(
        data: (transactions) {
          // Calculate income
          final income = transactions
              .where((e) => e.type == 'income')
              .fold<int>(0, (sum, e) => sum + e.amount);

          // Calculate expenses
          final expenses = transactions
              .where((e) => e.type == 'expense')
              .fold<int>(0, (sum, e) => sum + e.amount);

          // Calculate balance
          final balance = income - expenses;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Balance
              balanceCard(balance),

              const SizedBox(height: 15),

              // Income and expense
              Row(
                children: [
                  Expanded(child: amountCard('Income', income)),
                  const SizedBox(width: 10),
                  Expanded(child: amountCard('Expense', expenses)),
                ],
              ),

              const SizedBox(height: 20),

              // Budget
              budgetCard(),

              const SizedBox(height: 20),

              // Recent transactions
              const Text(
                'Recent Transactions',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              ...transactions.take(5).map((e) {
                return transactionCard(
                  e.title,
                  e.amount,
                  e.type,
                  () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ExpenseEditPage(
                          categories: categoriesAsync.value ?? [],
                          transaction: e,
                        ),
                      ),
                    );
                  },
                  () async {
                    final confirm = await showDeleteDiolog(context);

                    if (confirm == true && context.mounted) {
                      await ref
                          .read(expenseProvider.notifier)
                          .deleteExpense(e.id);
                    }
                  },
                );
              }),
            ],
          );
        },

        loading: () => const Center(child: CircularProgressIndicator()),

        error: (error, stack) => Center(
          child: TextButton(
            onPressed: () => ref.invalidate(expenseProvider),
            child: const Text('Retry'),
          ),
        ),
      ),

      floatingActionButton: categoriesAsync.when(
        data: (categories) => FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ExpenseEditPage(categories: categories),
              ),
            );
          },
          child: const Icon(Icons.add),
        ),

        loading: () => const SizedBox.shrink(),

        error: (error, stack) => const SizedBox.shrink(),
      ),
    );
  }
}
