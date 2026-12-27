import 'package:drift/drift.dart';
import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/tables/budget.dart';

part 'budget_dao.g.dart';

@DriftAccessor(tables: [Budgets])
class BudgetDao extends DatabaseAccessor<ExpenseAppDatabase>
    with _$BudgetDaoMixin {
  BudgetDao(super.db);

  Future<List<Budget>> fetchBudget({
    required int offset,
    required int limit,
    int? categoryId,
  }) {
    final stml = select(budgets);

    if (categoryId != null) {
      stml.where((t) => t.categoryId.equals(categoryId));
    }

    stml
      ..limit(limit, offset: offset)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);

    return stml.get();
  }

  Future<Budget?> getIdBy(int id) {
    return (select(budgets)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<List<Budget>> watch({int? categoryId}) {
    final stml = select(budgets);

    if (categoryId != null) {
      stml.where((t) => t.categoryId.equals(categoryId));
    }

    stml.orderBy([(t) => OrderingTerm.desc(t.amount)]);

    return stml.watch();
  }

  Future<int> createBudget(BudgetsCompanion data) {
    return into(budgets).insert(data);
  }

  Future<bool> updateBudget(BudgetsCompanion data) {
    return update(budgets).replace(data);
  }

  Future<int> deleteBudget(int id) {
    return (delete(budgets)..where((t) => t.id.equals(id))).go();
  }
}
