import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/data/local_ds/category_local_ds.dart';

class CategoryRepository {
  final CategoryLocalDs categoryLocalDs;

  CategoryRepository(this.categoryLocalDs);

  Future<List<Category>> fetchC({
    int limit = 20,
    int offset = 0,
    String query = '',
  }) {
    return categoryLocalDs.fetchC(limit: limit, offset: offset, query: query);
  }

  Future<Category?> getidBy(int id) {
    return categoryLocalDs.getidBy(id);
  }

  Stream<List<Category>> watchC({String search = ''}) {
    return categoryLocalDs.watchT(search: search);
  }

  Future<int> createC(CategoriesCompanion entry) {
    return categoryLocalDs.createC(entry);
  }

  Future<void> createDefaultCategories() {
    return categoryLocalDs.createDefaultCategories();
  }

  Future<bool> updateC(CategoriesCompanion entry) {
    return categoryLocalDs.updateC(entry);
  }

  Future<int> deleteC(int id) {
    return categoryLocalDs.deleteC(id);
  }
}
