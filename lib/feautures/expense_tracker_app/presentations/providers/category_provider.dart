import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/all_provider.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoryNotifier extends StreamNotifier<List<Category>> {
  @override
  Stream<List<Category>> build() async* {
    final repo = ref.watch(categoryRepositoryProvider);

    await repo.createDefaultCategories();
    yield* repo.watchC();
  }

  Future<void> addCategory(CategoriesCompanion category) async {
    final repo = ref.watch(categoryRepositoryProvider);

    await repo.createC(category);
  }

  Future<void> updateCategory(CategoriesCompanion category) async {
    final repo = ref.watch(categoryRepositoryProvider);

    await repo.updateC(category);
  }

  Future<void> deleteCategory(int id) async {
    final repo = ref.watch(categoryRepositoryProvider);

    await repo.deleteC(id);
  }
}

final categoryProvider =
    StreamNotifierProvider<CategoryNotifier, List<Category>>(
      CategoryNotifier.new,
    );
