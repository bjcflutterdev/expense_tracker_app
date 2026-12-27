import 'package:drift/drift.dart';
import 'package:expense_tracker_app/core/database/app_database.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/category_provider.dart';

import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/providers/expense_provider.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_dropdown_button.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_text.dart';
import 'package:expense_tracker_app/feautures/expense_tracker_app/presentations/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ExpenseEditPage extends ConsumerStatefulWidget {
  const ExpenseEditPage({super.key, this.transaction, this.categories});

  final Transaction? transaction;

  final List<Category>? categories;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ExpenseEditPageState();
}

class _ExpenseEditPageState extends ConsumerState<ExpenseEditPage> {
  final _formkey = GlobalKey<FormState>();

  late final TextEditingController titleCtrl;
  late final TextEditingController amountCtrl;
  late final TextEditingController descriptionCtrl;

  late String selectedType;
  late DateTime selectedDate;
  int? selectedcategoryId;

  bool isLoading = false;
  bool get isEditing => widget.transaction != null;

  @override
  void initState() {
    final expense = widget.transaction;

    titleCtrl = TextEditingController(text: expense?.title ?? '');
    amountCtrl = TextEditingController(text: expense?.amount.toString() ?? '');
    descriptionCtrl = TextEditingController(text: expense?.description ?? '');

    selectedType = expense?.type ?? 'expense';
    selectedDate = expense?.date ?? DateTime.now();
    selectedcategoryId = expense?.categoryId;

    super.initState();
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    amountCtrl.dispose();
    descriptionCtrl.dispose();

    super.dispose();
  }

  List<Category> get filtercategories {
    return (widget.categories ?? const <Category>[]).where((category) {
      return category.type.toLowerCase() == selectedType.toLowerCase();
    }).toList();
  }

  Future<void> pickDate() async {
    final pickdate = await showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (pickdate != null) {
      setState(() {
        selectedDate = pickdate;
      });
    }
  }

  Future<void> saveExpense() async {
    debugPrint('Selected category ID: $selectedcategoryId');

    debugPrint('Selected type: $selectedType');

    if (!(_formkey.currentState?.validate() ?? false)) {
      return;
    }

    final categoryId = selectedcategoryId;
    if (categoryId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Please select a category')));
      return;
    }

    final amount = int.tryParse(amountCtrl.text.trim());

    if (amount == null || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid amount')),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      if (isEditing) {
        final updatedTransaction = TransactionsCompanion(
          id: Value(widget.transaction!.id),
          title: Value(titleCtrl.text.trim()),
          description: Value(
            descriptionCtrl.text.trim().isEmpty
                ? null
                : descriptionCtrl.text.trim(),
          ),
          amount: Value(int.parse(amountCtrl.text.trim())),
          type: Value(selectedType),
          categoryId: Value(selectedcategoryId!),
          date: Value(selectedDate),
        );

        await ref
            .read(expenseProvider.notifier)
            .updateExpense(updatedTransaction);
      } else {
        final newTransaction = TransactionsCompanion.insert(
          title: titleCtrl.text.trim(),
          description: Value(
            descriptionCtrl.text.trim().isEmpty
                ? null
                : descriptionCtrl.text.trim(),
          ),
          amount: amount,
          type: selectedType,
          categoryId: categoryId,
          date: selectedDate,
        );

        await ref.read(expenseProvider.notifier).addExpense(newTransaction);
      }

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: CustomText(
            text: isEditing
                ? 'Transaction updated successfully'
                : 'Transaction added successfully',
          ),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: CustomText(text: 'failed to updated transaction:$e')),
      );
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoriesAsync = ref.watch(categoryProvider);
    return Scaffold(
      appBar: AppBar(
        title: CustomText(text: isEditing ? 'Edit Expense' : 'Add Expense'),
      ),
      body: categoriesAsync.when(
        // 3. Categories loaded successfully
        data: (categories) {
          // 4. Filter categories according to transaction type
          final filtercateries = categories.where((category) {
            return category.type.toLowerCase() == selectedType.toLowerCase();
          }).toList();

          // 5. Display your existing form
          return SafeArea(
            child: Form(
              key: _formkey,
              child: ListView(
                children: [
                  CustomTextFormField(
                    controller: titleCtrl,
                    labelText: 'Enter Title',
                    prefixIcon: const Icon(Icons.title),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter title';
                      }
                      return null;
                    },
                  ),

                  CustomTextFormField(
                    maxLine: 5,
                    controller: descriptionCtrl,
                    labelText: 'Description',
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter description';
                      }
                      return null;
                    },
                  ),

                  CustomTextFormField(
                    controller: amountCtrl,
                    labelText: 'Amount',
                    validator: (value) {
                      final amount = double.tryParse(value?.trim() ?? '');

                      if (amount == null || amount <= 0) {
                        return 'Please enter a valid amount';
                      }
                      return null;
                    },
                  ),

                  ListTile(
                    leading: const Icon(Icons.calendar_month),
                    title: const Text('Transaction Date'),
                    subtitle: Text(
                      '${selectedDate.day}/'
                      '${selectedDate.month}/'
                      '${selectedDate.year}',
                    ),
                    trailing: const Icon(Icons.edit_calendar),
                    onTap: pickDate,
                  ),

                  CustomText(text: 'Transaction Type'),

                  CustomDropdownButton<String>(
                    value: selectedType,
                    items: [
                      DropdownMenuItem(
                        value: 'income',
                        child: CustomText(text: 'Income'),
                      ),
                      DropdownMenuItem(
                        value: 'expense',
                        child: CustomText(text: 'Expense'),
                      ),
                    ],
                    onchange: (value) {
                      if (value == null) return;

                      setState(() {
                        selectedType = value;
                        selectedcategoryId = null;
                      });
                    },
                    isExpanded: true,
                  ),
                  const SizedBox(height: 20),

                  CustomText(text: 'Select Category'),

                  const SizedBox(height: 8),
                  Text('Categories found: ${categories.length}'),

                  DropdownButtonFormField<int>(
                    decoration: const InputDecoration(
                      labelText: 'Select Category',
                      border: OutlineInputBorder(),
                    ),

                    initialValue:
                        categories.any(
                          (category) => category.id == selectedcategoryId,
                        )
                        ? selectedcategoryId
                        : null,

                    items: filtercateries.map((category) {
                      return DropdownMenuItem<int>(
                        value: category.id,
                        child: Text('${category.name} (${category.type})'),
                      );
                    }).toList(),

                    onChanged: (value) {
                      setState(() {
                        selectedcategoryId = value;
                      });
                    },
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: isLoading ? null : saveExpense,
                      child: isLoading
                          ? const CircularProgressIndicator.adaptive()
                          : CustomText(
                              text: isEditing
                                  ? 'Update Transaction'
                                  : 'Save Transaction',
                            ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },

        // 6. Categories are loading
        loading: () {
          return const Center(child: CircularProgressIndicator());
        },

        // 7. Provider returned an error
        error: (error, stackTrace) {
          return Center(child: Text('Error loading categories: $error'));
        },
      ),
    );
  }
}
