import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/dao/expense_dao.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/models/expense_filter.dart';

class ExpenseLocalDs {
  final ExpenseDao expenseDao;

  ExpenseLocalDs(this.expenseDao);

  Future<List<Transaction>> fetchT({
    int limit = 20,
    int offset = 0,
    String query = '',
  }) {
    return expenseDao.fetchT(limit: limit, offset: offset, query: query);
  }

  Future<Transaction?> getidBy(int id) {
    return expenseDao.getIdBy(id);
  }

  Stream<List<Transaction>> watchT(ExpenseFilter filter) {
    return expenseDao.watchT(filter: filter);
  }

  Future<int> createT(TransactionsCompanion entry) {
    return expenseDao.createT(entry);
  }

  Future<bool> updateT(TransactionsCompanion entry) {
    return expenseDao.updateT(entry);
  }

  Future<int> deleteT(int id) {
    return expenseDao.deleteT(id);
  }
}
