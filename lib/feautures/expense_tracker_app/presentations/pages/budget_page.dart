import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/budget_provider.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/category_provider.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/expense_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BudgetPage extends ConsumerStatefulWidget {
  const BudgetPage({super.key});

  @override
  ConsumerState<BudgetPage> createState() => _BudgetPageState();
}

class _BudgetPageState extends ConsumerState<BudgetPage> {
  // Selected month
  int selectedMonth = DateTime.now().month;

  // Selected year
  int selectedYear = DateTime.now().year;

  // Previous month
  void previousMonth() {
    setState(() {
      if (selectedMonth == 1) {
        selectedMonth = 12;
        selectedYear--;
      } else {
        selectedMonth--;
      }
    });
  }

  // Next month
  void nextMonth() {
    setState(() {
      if (selectedMonth == 12) {
        selectedMonth = 1;
        selectedYear++;
      } else {
        selectedMonth++;
      }
    });
  }

  // Month name
  String get monthName {
    return [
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
    ][selectedMonth - 1];
  }

  @override
  Widget build(BuildContext context) {
    // Watch database providers
    final budgetState = ref.watch(budgetProvider);
    final categoryState = ref.watch(categoryProvider);
    final expenseState = ref.watch(expenseProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Budgets',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),

      body: budgetState.when(
        // Loading
        loading: () => const Center(child: CircularProgressIndicator()),

        // Error
        error: (error, stack) => Center(child: Text('Error: $error')),

        // Success
        data: (budgets) {
          return categoryState.when(
            loading: () => const Center(child: CircularProgressIndicator()),

            error: (error, stack) => Center(child: Text('Error: $error')),

            data: (categories) {
              return expenseState.when(
                loading: () => const Center(child: CircularProgressIndicator()),

                error: (error, stack) => Center(child: Text('Error: $error')),

                data: (transactions) {
                  // Filter budgets by selected month
                  final monthlyBudgets = budgets.where((budget) {
                    return budget.month == selectedMonth &&
                        budget.year == selectedYear;
                  }).toList();

                  // Filter expenses by selected month
                  final monthlyExpenses = transactions.where((expense) {
                    return expense.type == 'expense' &&
                        expense.date.month == selectedMonth &&
                        expense.date.year == selectedYear;
                  }).toList();

                  // Total budget
                  final totalBudget = monthlyBudgets.fold<int>(
                    0,
                    (total, budget) => total + budget.amount,
                  );

                  // Total expenses
                  final totalSpent = monthlyExpenses.fold<int>(
                    0,
                    (total, expense) => total + expense.amount,
                  );

                  // Remaining budget
                  final remaining = totalBudget - totalSpent;

                  // Overall percentage
                  final percentage = totalBudget > 0
                      ? totalSpent / totalBudget
                      : 0.0;

                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        // 1. MONTH SELECTOR
                        monthSelector(),

                        const SizedBox(height: 20),

                        // 2. TOTAL BUDGET CARD
                        totalBudgetCard(
                          totalBudget,
                          totalSpent,
                          remaining,
                          percentage,
                        ),

                        const SizedBox(height: 24),

                        // 3. CATEGORY TITLE
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Category Budgets',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              '${monthlyBudgets.length} Categories',
                              style: TextStyle(color: Colors.grey.shade600),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // 4. CATEGORY BUDGET LIST
                        if (monthlyBudgets.isEmpty)
                          const Center(
                            child: Padding(
                              padding: EdgeInsets.all(30),
                              child: Text('No budgets found for this month.'),
                            ),
                          )
                        else
                          ...monthlyBudgets.map((budget) {
                            // Find category
                            final category = categories
                                .where((c) => c.id == budget.categoryId)
                                .firstOrNull;

                            // Calculate category expenses
                            final categorySpent = monthlyExpenses
                                .where(
                                  (expense) =>
                                      expense.categoryId == budget.categoryId,
                                )
                                .fold<int>(
                                  0,
                                  (total, expense) => total + expense.amount,
                                );

                            // Remaining category budget
                            final categoryRemaining =
                                budget.amount - categorySpent;

                            // Category percentage
                            final categoryPercentage = budget.amount > 0
                                ? categorySpent / budget.amount
                                : 0.0;

                            // Status
                            String status;

                            Color statusColor;

                            if (categoryPercentage >= 1) {
                              status = 'Exceeded';
                              statusColor = Colors.red;
                            } else if (categoryPercentage >= 0.8) {
                              status = 'Almost Reached';
                              statusColor = Colors.orange;
                            } else {
                              status = 'On Track';
                              statusColor = Colors.green;
                            }

                            return categoryBudgetCard(
                              categoryName: category?.name ?? 'Unknown',
                              budgetAmount: budget.amount,
                              spentAmount: categorySpent,
                              remainingAmount: categoryRemaining,
                              percentage: categoryPercentage,
                              status: status,
                              statusColor: statusColor,
                            );
                          }),

                        const SizedBox(height: 24),

                        // 5. MONTHLY SUMMARY
                        monthlySummary(totalBudget, totalSpent, remaining),

                        const SizedBox(height: 30),
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  // =========================================
  // 1. MONTH SELECTOR
  // =========================================

  Widget monthSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: previousMonth,
          icon: const Icon(Icons.chevron_left),
        ),

        Text(
          '$monthName $selectedYear',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),

        IconButton(onPressed: nextMonth, icon: const Icon(Icons.chevron_right)),
      ],
    );
  }

  // =========================================
  // 2. TOTAL BUDGET CARD
  // =========================================

  Widget totalBudgetCard(
    int totalBudget,
    int totalSpent,
    int remaining,
    double percentage,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            'Total Monthly Budget',
            style: TextStyle(color: Colors.white70),
          ),

          const SizedBox(height: 8),

          Text(
            '₹$totalBudget',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Spent', style: TextStyle(color: Colors.white70)),

              Text('₹$totalSpent', style: const TextStyle(color: Colors.white)),
            ],
          ),

          const SizedBox(height: 8),

          LinearProgressIndicator(
            value: percentage.clamp(0.0, 1.0),
            minHeight: 10,
            backgroundColor: Colors.white30,
            valueColor: const AlwaysStoppedAnimation(Colors.white),
            borderRadius: BorderRadius.circular(10),
          ),

          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Remaining', style: TextStyle(color: Colors.white70)),

              Text(
                '₹$remaining',
                style: TextStyle(
                  color: remaining < 0 ? Colors.redAccent : Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =========================================
  // 3. CATEGORY BUDGET CARD
  // =========================================

  Widget categoryBudgetCard({
    required String categoryName,
    required int budgetAmount,
    required int spentAmount,
    required int remainingAmount,
    required double percentage,
    required String status,
    required Color statusColor,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Category name and status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    categoryName,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),

                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Text(
                    status,
                    style: TextStyle(
                      color: statusColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // Spent and budget amount
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '₹$spentAmount / ₹$budgetAmount',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),

                Text(
                  '${(percentage * 100).toStringAsFixed(0)}%',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Progress bar
            LinearProgressIndicator(
              value: percentage.clamp(0.0, 1.0),
              minHeight: 8,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation(statusColor),
              borderRadius: BorderRadius.circular(10),
            ),

            const SizedBox(height: 12),

            // Remaining amount
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Remaining',
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),

                Text(
                  remainingAmount < 0
                      ? '₹${remainingAmount.abs()} over budget'
                      : '₹$remainingAmount left',

                  style: TextStyle(
                    color: remainingAmount < 0 ? Colors.red : Colors.green,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // =========================================
  // 4. MONTHLY SUMMARY
  // =========================================

  Widget monthlySummary(int totalBudget, int totalSpent, int remaining) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest
            .withValues(alpha: 0.5),

        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            'Monthly Summary',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 16),

          summaryRow('Total Budget', totalBudget),

          const SizedBox(height: 12),

          summaryRow('Total Spent', totalSpent),

          const Divider(height: 25),

          summaryRow(
            remaining < 0 ? 'Over Budget' : 'Available Balance',
            remaining.abs(),
            valueColor: remaining < 0 ? Colors.red : Colors.green,
          ),
        ],
      ),
    );
  }

  // =========================================
  // 5. SUMMARY ROW
  // =========================================

  Widget summaryRow(String title, int amount, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Text(title, style: const TextStyle(color: Colors.grey)),

        Text(
          '₹$amount',
          style: TextStyle(fontWeight: FontWeight.bold, color: valueColor),
        ),
      ],
    );
  }
}
