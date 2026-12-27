import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/dao/budget_dao.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/dao/category_dao.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/tables/budget.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/tables/categories.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/tables/transactions.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Transactions, Categories, Budgets],
  daos: [CategoryDao, BudgetDao],
)
class ExpenseAppDatabase extends _$ExpenseAppDatabase {
  ExpenseAppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
    },
    onUpgrade: (m, from, to) async {},
  );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();

    final file = File(p.join(dir.path, 'expensesqflite.db'));

    return NativeDatabase(file);
  });
}
