import 'package:drift/drift.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/tables/categories.dart';

class Budgets extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get categoryId => integer().references(Categories, #id)();
  IntColumn get amount => integer()();
  IntColumn get month => integer()();
  IntColumn get year => integer()();

  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}
