enum ExpenseSortType { newest, oldest, amountHigh, amountLow, title }

enum ExpenseType { all, income, expense }

class ExpenseFilter {
  final String search;
  final String? category;
  final ExpenseSortType sort;
  final ExpenseType type;

  const ExpenseFilter({
    this.search = '',
    this.category = 'All',
    this.sort = ExpenseSortType.newest,
    this.type = ExpenseType.all,
  });

  ExpenseFilter copyWith({
    String? search,
    String? category,
    ExpenseSortType? sort,
    ExpenseType? type,
    bool clearcategory = false,
  }) {
    return ExpenseFilter(
      search: search ?? this.search,
      category: category ?? this.category,
      sort: sort ?? this.sort,
      type: type ?? this.type,
    );
  }
}
