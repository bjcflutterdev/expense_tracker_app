import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/local_ds/budget_local_ds.dart';

class BudgetRepository {
  final BudgetLocalDs budgetLocalDs;

  BudgetRepository(this.budgetLocalDs);

  Future<List<Budget>> fetchBudget({
    int limit = 20,
    int offset = 0,
    int? categoryId,
  }) {
    return budgetLocalDs.fetchBudget(
      limit: limit,
      offset: offset,
      categoryId: categoryId,
    );
  }

  Future<Budget?> getidBy(int id) {
    return budgetLocalDs.getidBy(id);
  }

  Stream<List<Budget>> watchBudget({int? categoryId}) {
    return budgetLocalDs.watchBudget(categoryId: categoryId);
  }

  Future<int> createBudget(BudgetsCompanion data) {
    return budgetLocalDs.createBudget(data);
  }

  Future<bool> updateBudget(BudgetsCompanion data) {
    return budgetLocalDs.updateBudget(data);
  }

  Future<int> deleteBudget(int id) {
    return budgetLocalDs.deleteBudget(id);
  }
}
