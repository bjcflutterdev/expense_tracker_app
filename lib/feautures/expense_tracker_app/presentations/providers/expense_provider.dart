import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/all_provider.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/expense_filter_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExpenseNotifier extends StreamNotifier<List<Transaction>> {
  @override
  Stream<List<Transaction>> build() {
    final filter = ref.watch(expenseFilterProvider);

    final repo = ref.watch(expenseRepositoryProvider);

    return repo.watchT(filter);
  }

  Future<void> addExpense(TransactionsCompanion entry) async {
    final repo = ref.read(expenseRepositoryProvider);

    await repo.createT(entry);
  }

  Future<void> updateExpense(TransactionsCompanion entry) async {
    final repo = ref.read(expenseRepositoryProvider);

    await repo.updateT(entry);
  }

  Future<void> deleteExpense(int id) async {
    final repo = ref.read(expenseRepositoryProvider);

    await repo.deleteT(id);
  }
}

final expenseProvider =
    StreamNotifierProvider<ExpenseNotifier, List<Transaction>>(
      ExpenseNotifier.new,
    );
