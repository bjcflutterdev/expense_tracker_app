// Database Provider
import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/dao/budget_dao.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/dao/category_dao.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/dao/expense_dao.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/local_ds/budget_local_ds.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/local_ds/category_local_ds.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/local_ds/expanse_local_ds.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/repository/budget_repository.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/repository/category_repository.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/repository/expense_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final expenseAppDatabaseProvider = Provider((ref) {
  return ExpenseAppDatabase();
});

// DAO Providers
final expenseDaoProvider = Provider((ref) {
  return ExpenseDao(ref.read(expenseAppDatabaseProvider));
});

final categoryDaoProvider = Provider((ref) {
  return CategoryDao(ref.read(expenseAppDatabaseProvider));
});

final budgetDaoProvider = Provider((ref) {
  return BudgetDao(ref.read(expenseAppDatabaseProvider));
});

// Local DataSource Providers
final expenseLocalDsProvider = Provider((ref) {
  return ExpenseLocalDs(ref.read(expenseDaoProvider));
});

final categoryLocalDsProvider = Provider((ref) {
  return CategoryLocalDs(ref.read(categoryDaoProvider));
});

final budgetLocalDsProvider = Provider((ref) {
  return BudgetLocalDs(ref.read(budgetDaoProvider));
});

// Repository Providers
final expenseRepositoryProvider = Provider((ref) {
  return ExpenseRepository(ref.read(expenseLocalDsProvider));
});

final categoryRepositoryProvider = Provider((ref) {
  return CategoryRepository(ref.read(categoryLocalDsProvider));
});

final budgetRepositoryProvider = Provider((ref) {
  return BudgetRepository(ref.read(budgetLocalDsProvider));
});
