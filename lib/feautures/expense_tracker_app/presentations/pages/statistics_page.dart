import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fl_chart/fl_chart.dart';

import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/expense_provider.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/category_provider.dart';

class StatisticsPage extends ConsumerWidget {
  const StatisticsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expenseState = ref.watch(expenseProvider);
    final categoryState = ref.watch(categoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Statistics',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),

      body: expenseState.when(
        // Loading
        loading: () => const Center(child: CircularProgressIndicator()),

        // Error
        error: (error, stack) => Center(child: Text('Expense Error: $error')),

        // Data
        data: (transactions) {
          return categoryState.when(
            // Category loading
            loading: () => const Center(child: CircularProgressIndicator()),

            // Category error
            error: (error, stack) =>
                Center(child: Text('Category Error: $error')),

            // Category data
            data: (categories) {
              final now = DateTime.now();

              // Current month transactions
              final monthlyTransactions = transactions.where((t) {
                return t.createdAt.year == now.year &&
                    t.createdAt.month == now.month;
              }).toList();

              // Total income
              final income = monthlyTransactions
                  .where((t) => t.type.toLowerCase() == 'income')
                  .fold<int>(0, (sum, t) => sum + t.amount);

              // Total expenses
              final expenses = monthlyTransactions
                  .where((t) => t.type.toLowerCase() == 'expense')
                  .fold<int>(0, (sum, t) => sum + t.amount);

              // Net savings
              final savings = income - expenses;

              // Group expenses by category
              final Map<int, int> categoryExpenses = {};

              for (final transaction in monthlyTransactions) {
                if (transaction.type.toLowerCase() == 'expense') {
                  categoryExpenses.update(
                    transaction.categoryId,
                    (value) => value + transaction.amount,
                    ifAbsent: () => transaction.amount,
                  );
                }
              }

              // Only expense categories
              final expenseCategories = categories
                  .where((category) => category.type.toLowerCase() == 'expense')
                  .toList();

              // Categories with transactions
              final usedCategories =
                  expenseCategories
                      .where(
                        (category) => (categoryExpenses[category.id] ?? 0) > 0,
                      )
                      .toList()
                    ..sort(
                      (a, b) => (categoryExpenses[b.id] ?? 0).compareTo(
                        categoryExpenses[a.id] ?? 0,
                      ),
                    );

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // 1. Month heading
                    Text(
                      '${_monthName(now.month)} ${now.year}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // 2. Income and Expense cards
                    Row(
                      children: [
                        Expanded(
                          child: _summaryCard(
                            title: 'Income',
                            amount: income,
                            icon: Icons.trending_up,
                            color: Colors.green,
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: _summaryCard(
                            title: 'Expenses',
                            amount: expenses,
                            icon: Icons.trending_down,
                            color: Colors.red,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // 3. Savings card
                    _savingsCard(savings),

                    const SizedBox(height: 28),

                    // 4. Income vs Expense
                    const Text(
                      'Income vs Expenses',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    _incomeExpenseChart(income: income, expenses: expenses),

                    const SizedBox(height: 28),

                    // 5. Expense by category
                    const Text(
                      'Expenses by Category',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    if (usedCategories.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(25),
                          child: Text(
                            'No expense data available',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      )
                    else ...[
                      // Donut chart
                      _categoryPieChart(
                        categories: usedCategories,
                        categoryExpenses: categoryExpenses,
                      ),

                      const SizedBox(height: 24),

                      // Category details
                      ...usedCategories.map((category) {
                        final amount = categoryExpenses[category.id] ?? 0;

                        return _categoryItem(
                          category: category,
                          amount: amount,
                          total: expenses,
                        );
                      }),
                    ],

                    const SizedBox(height: 25),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ---------------------------------
  // 1. SUMMARY CARD
  // ---------------------------------

  Widget _summaryCard({
    required String title,
    required int amount,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),

          const SizedBox(height: 12),

          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14)),

          const SizedBox(height: 6),

          FittedBox(
            child: Text(
              '₹$amount',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------
  // 2. SAVINGS CARD
  // ---------------------------------

  Widget _savingsCard(int savings) {
    final color = savings >= 0 ? Colors.blue : Colors.red;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Net Savings',
            style: TextStyle(fontSize: 15, color: Colors.grey),
          ),

          const SizedBox(height: 8),

          Text(
            '₹$savings',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            savings >= 0
                ? 'You saved money this month'
                : 'Your expenses exceeded your income',
            style: TextStyle(fontSize: 12, color: color),
          ),
        ],
      ),
    );
  }

  // ---------------------------------
  // 3. INCOME VS EXPENSE BAR CHART
  // ---------------------------------

  Widget _incomeExpenseChart({required int income, required int expenses}) {
    final maxValue = [
      income,
      expenses,
      100,
    ].reduce((a, b) => a > b ? a : b).toDouble();

    return Container(
      height: 260,
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
      ),

      child: BarChart(
        BarChartData(
          maxY: maxValue * 1.25,

          borderData: FlBorderData(show: false),

          gridData: FlGridData(drawVerticalLine: false),

          titlesData: FlTitlesData(
            topTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),

            rightTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),

            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: true, reservedSize: 45),
            ),

            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,

                getTitlesWidget: (value, meta) {
                  String title = '';

                  if (value.toInt() == 0) {
                    title = 'Income';
                  } else if (value.toInt() == 1) {
                    title = 'Expense';
                  }

                  return SideTitleWidget(
                    meta: meta,
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          barGroups: [
            _barGroup(0, income.toDouble(), Colors.green),

            _barGroup(1, expenses.toDouble(), Colors.red),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _barGroup(int x, double amount, Color color) {
    return BarChartGroupData(
      x: x,

      barRods: [
        BarChartRodData(
          toY: amount,
          color: color,
          width: 35,
          borderRadius: BorderRadius.circular(6),
        ),
      ],
    );
  }

  // ---------------------------------
  // 4. CATEGORY DONUT CHART
  // ---------------------------------

  Widget _categoryPieChart({
    required List<Category> categories,
    required Map<int, int> categoryExpenses,
  }) {
    final total = categoryExpenses.values.fold<int>(
      0,
      (sum, amount) => sum + amount,
    );

    return Container(
      height: 240,
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(16),
      ),

      child: PieChart(
        PieChartData(
          centerSpaceRadius: 55,
          sectionsSpace: 3,

          sections: categories.map((category) {
            final amount = categoryExpenses[category.id] ?? 0;

            return PieChartSectionData(
              value: amount.toDouble(),
              color: Color(category.colorvalue),
              radius: 55,
              title: total == 0
                  ? ''
                  : '${(amount / total * 100).toStringAsFixed(0)}%',
              titleStyle: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  // ---------------------------------
  // 5. CATEGORY DETAILS
  // ---------------------------------

  Widget _categoryItem({
    required Category category,
    required int amount,
    required int total,
  }) {
    final percentage = total == 0 ? 0.0 : amount / total;

    final categoryColor = Color(category.colorvalue);

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),

      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,

                backgroundColor: categoryColor,

                child: const Icon(Icons.category, color: Colors.white),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      '${(percentage * 100).toStringAsFixed(1)}%',
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),

              Text(
                '₹$amount',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          LinearProgressIndicator(
            value: percentage.clamp(0.0, 1.0),
            minHeight: 7,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: Colors.grey.shade200,
            color: categoryColor,
          ),
        ],
      ),
    );
  }

  // ---------------------------------
  // 6. MONTH NAME
  // ---------------------------------

  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return months[month - 1];
  }
}
