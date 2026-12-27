import 'package:drift/drift.dart';
import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/models/expense_filter.dart';

import 'package:expense_tracker_app/feautures/expense_tracker_app/data/tables/transactions.dart';

part 'expense_dao.g.dart';

@DriftAccessor(tables: [Transactions])
class ExpenseDao extends DatabaseAccessor<ExpenseAppDatabase>
    with _$ExpenseDaoMixin {
  ExpenseDao(super.db);

  Future<List<Transaction>> fetchT({
    required int limit,
    required int offset,
    String query = '',
  }) async {
    final stml = select(transactions);

    if (query.isNotEmpty) {
      stml.where((tbl) => tbl.title.like('%$query%'));
    }

    stml
      ..limit(limit, offset: offset)
      ..orderBy([(t) => OrderingTerm.asc(t.createdAt)]);

    return stml.get();
  }

  Future<Transaction?> getIdBy(int id) {
    return (select(
      transactions,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<List<Transaction>> watchT({required ExpenseFilter filter}) {
    final stml = select(transactions);

    if (filter.search.isNotEmpty) {
      stml.where((t) => t.title.like('%${filter.search}%'));
    }

    if (filter.category != null && filter.category != 'All') {
      final categoryId = int.tryParse(filter.category!);
      if (categoryId != null) {
        stml.where((t) => t.categoryId.equals(categoryId));
      }

      if (filter.type == ExpenseType.income) {
        stml.where((t) => t.type.equals('income'));
      }

      if (filter.type == ExpenseType.expense) {
        stml.where((t) => t.type.equals('expense'));
      }
    }

    switch (filter.sort) {
      case ExpenseSortType.newest:
        stml.orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
        break;

      case ExpenseSortType.oldest:
        stml.orderBy([(t) => OrderingTerm.asc(t.createdAt)]);
        break;

      case ExpenseSortType.amountLow:
        stml.orderBy([(t) => OrderingTerm.asc(t.amount)]);
        break;

      case ExpenseSortType.amountHigh:
        stml.orderBy([(t) => OrderingTerm.desc(t.amount)]);
        break;
      case ExpenseSortType.title:
        stml.orderBy([(t) => OrderingTerm.asc(t.title)]);
        break;
    }
    return stml.watch();
  }

  Future<int> createT(TransactionsCompanion entry) async {
    return into(transactions).insert(entry);
  }

  Future<bool> updateT(TransactionsCompanion entry) {
    return update(transactions).replace(entry);
  }

  Future<int> deleteT(int id) {
    return (delete(transactions)..where((t) => t.id.equals(id))).go();
  }
}
