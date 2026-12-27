import 'package:expense_tracker_app/feautures/expense_tracker_app/data/models/expense_filter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExpenseFilterNotifier extends Notifier<ExpenseFilter> {
  @override
  ExpenseFilter build() {
    return const ExpenseFilter();
  }

  void search(String value) {
    state = state.copyWith(search: value);
  }

  void category(String? value) {
    state = state.copyWith(category: value);
  }

  void sort(ExpenseSortType value) {
    state = state.copyWith(sort: value);
  }

  void type(ExpenseType value) {
    state = state.copyWith(type: value);
  }

  void clearFilter() {
    state = const ExpenseFilter();
  }
}

final expenseFilterProvider =
    NotifierProvider<ExpenseFilterNotifier, ExpenseFilter>(
      ExpenseFilterNotifier.new,
    );
