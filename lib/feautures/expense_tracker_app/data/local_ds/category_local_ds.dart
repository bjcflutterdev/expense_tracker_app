import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/dao/category_dao.dart';

class CategoryLocalDs {
  final CategoryDao categorylocalds;

  CategoryLocalDs(this.categorylocalds);

  Future<List<Category>> fetchC({
    int limit = 20,
    int offset = 0,
    String query = '',
  }) {
    return categorylocalds.fetchC(offset: offset, limit: limit, query: query);
  }

  Future<Category?> getidBy(int id) {
    return categorylocalds.getidBy(id);
  }

  Stream<List<Category>> watchT({String search = ''}) {
    return categorylocalds.watchC(search: search);
  }

  Future<int> createC(CategoriesCompanion entry) {
    return categorylocalds.createC(entry);
  }

  Future<void> createDefaultCategories() {
    return categorylocalds.createDefaultCategories();
  }

  Future<bool> updateC(CategoriesCompanion entry) {
    return categorylocalds.updateC(entry);
  }

  Future<int> deleteC(int id) {
    return categorylocalds.deleteC(id);
  }
}
