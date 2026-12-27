import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/local_ds/expanse_local_ds.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/models/expense_filter.dart';

class ExpenseRepository {
  final ExpenseLocalDs expenseLocalDs;

  ExpenseRepository(this.expenseLocalDs);

  Future<List<Transaction>> fetchT({
    int limit = 20,
    int offset = 0,
    String query = '',
  }) {
    return expenseLocalDs.fetchT(limit: limit, offset: offset, query: query);
  }

  Future<Transaction?> getidBy(int id) {
    return expenseLocalDs.getidBy(id);
  }

  Stream<List<Transaction>> watchT(ExpenseFilter filter) {
    return expenseLocalDs.watchT(filter);
  }

  Future<void> createT(TransactionsCompanion data) {
    return expenseLocalDs.createT(data);
  }

  Future<bool> updateT(TransactionsCompanion data) {
    return expenseLocalDs.updateT(data);
  }

  Future<int> deleteT(int id) {
    return expenseLocalDs.deleteT(id);
  }
}
