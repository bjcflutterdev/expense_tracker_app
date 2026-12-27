import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/all_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BudgetNotifier extends AsyncNotifier<List<Budget>> {
  @override
  Future<List<Budget>> build() async {
    final repo = ref.watch(budgetRepositoryProvider);

    return repo.fetchBudget(limit: 20, offset: 0);
  }

  Future<void> addBudget(BudgetsCompanion budget) async {
    final repo = ref.watch(budgetRepositoryProvider);

    await repo.createBudget(budget);
    ref.invalidateSelf();
  }

  Future<void> updateBudget(BudgetsCompanion budget) async {
    final repo = ref.watch(budgetRepositoryProvider);

    await repo.updateBudget(budget);
    ref.invalidateSelf();
  }

  Future<void> deleteBudget(int id) async {
    final repo = ref.watch(budgetRepositoryProvider);

    await repo.deleteBudget(id);
    ref.invalidateSelf();
  }
}

final budgetProvider = AsyncNotifierProvider<BudgetNotifier, List<Budget>>(
  BudgetNotifier.new,
);
