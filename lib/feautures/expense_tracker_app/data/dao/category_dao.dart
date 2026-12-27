import 'package:drift/drift.dart';
import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/tables/categories.dart';

part 'category_dao.g.dart';

@DriftAccessor(tables: [Categories])
class CategoryDao extends DatabaseAccessor<ExpenseAppDatabase>
    with _$CategoryDaoMixin {
  CategoryDao(super.db);

  Future<List<Category>> fetchC({
    required int offset,
    required int limit,
    String query = '',
  }) {
    final stml = select(categories);
    if (query.isNotEmpty) {
      stml.where((t) => t.name.like('%$query%'));
    }

    stml
      ..limit(limit, offset: offset)
      ..orderBy([(t) => OrderingTerm.asc(t.name)]);

    return stml.get();
  }

  Future<Category?> getidBy(int id) {
    return (select(
      categories,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Stream<List<Category>> watchC({String search = ''}) {
    final query = select(categories);

    if (search.isNotEmpty) {
      query.where((t) => t.name.like('%$search%'));
    }

    query.orderBy([(t) => OrderingTerm.asc(t.name)]);

    return query.watch();
  }

  Future<int> createC(CategoriesCompanion data) {
    return into(categories).insert(data);
  }

  Future<int> getOrCreateCategory(
    String name, {
    dynamic type = 'expense',
    int iconCode = 0xe574,
    int colorvalue = 0xFF9E9E9E,
  }) async {
    final trimmedName = name.trim();
    final result = await (select(
      categories,
    )..where((tbl) => tbl.name.equals(trimmedName))).getSingleOrNull();

    if (result != null) {
      return result.id;
    }

    return into(categories).insert(
      CategoriesCompanion.insert(
        name: trimmedName,
        type: type,
        iconCode: iconCode,
        colorvalue: colorvalue,
      ),
    );
  }

  Future<void> createDefaultCategories() async {
    final existing = await select(categories).get();

    if (existing.isNotEmpty) return;

    await batch((batch) {
      batch.insertAll(categories, [
        // Expense categories
        CategoriesCompanion.insert(
          name: 'Food',
          type: 'Expense',
          iconCode: 0xe574,
          colorvalue: 0xFFE53935,
        ),
        CategoriesCompanion.insert(
          name: 'Travel',
          type: 'Expense',
          iconCode: 0xe1d7,
          colorvalue: 0xFF2196F3,
        ),
        CategoriesCompanion.insert(
          name: 'Shopping',
          type: 'Expense',
          iconCode: 0xe59c,
          colorvalue: 0xFFFF9800,
        ),
        CategoriesCompanion.insert(
          name: 'Bills',
          type: 'Expense',
          iconCode: 0xe8b0,
          colorvalue: 0xFF9C27B0,
        ),

        // Income categories
        CategoriesCompanion.insert(
          name: 'Salary',
          type: 'Income',
          iconCode: 0xe8a1,
          colorvalue: 0xFF4CAF50,
        ),
        CategoriesCompanion.insert(
          name: 'Business',
          type: 'Income',
          iconCode: 0xe8d1,
          colorvalue: 0xFF009688,
        ),
      ]);
    });
  }

  Future<bool> updateC(CategoriesCompanion data) {
    return update(categories).replace(data);
  }

  Future<int> deleteC(int id) {
    return (delete(categories)..where((t) => t.id.equals(id))).go();
  }
}
