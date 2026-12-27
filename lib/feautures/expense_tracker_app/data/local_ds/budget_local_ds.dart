import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/dao/budget_dao.dart';

class BudgetLocalDs {
  final BudgetDao budgetDao;

  BudgetLocalDs(this.budgetDao);

  Future<List<Budget>> fetchBudget({
    int limit = 20,
    int offset = 0,
    int? categoryId,
  }) {
    return budgetDao.fetchBudget(
      offset: offset,
      limit: limit,
      categoryId: categoryId,
    );
  }

  Future<Budget?> getidBy(int id) {
    return budgetDao.getIdBy(id);
  }

  Stream<List<Budget>> watchBudget({int? categoryId}) {
    return budgetDao.watch(categoryId: categoryId);
  }

  Future<int> createBudget(BudgetsCompanion data) {
    return budgetDao.createBudget(data);
  }

  Future<bool> updateBudget(BudgetsCompanion data) {
    return budgetDao.updateBudget(data);
  }

  Future<int> deleteBudget(int id) {
    return budgetDao.deleteBudget(id);
  }
}
