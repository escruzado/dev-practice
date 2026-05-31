import 'package:expense_tracker/models/expense.dart';
import 'package:expense_tracker/widgets/expenses_list/expense_item.dart';
import 'package:flutter/material.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({
    required this.expenses,
    required this.onDismiss,
    super.key,
  });
  final List<Expense> expenses;
  final void Function(Expense expense) onDismiss;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;
    return Expanded(
      child: ListView.builder(
        itemCount: expenses.length,
        itemBuilder: (ctx, index) {
          return Dismissible(
            background: Container(
              color: colorScheme.error.withValues(alpha: .75),
              margin: const EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 16,
              ),
            ),
            onDismissed: (direction) => onDismiss(expenses[index]),
            key: ValueKey(expenses[index].id),
            child: ExpenseItem(expense: expenses[index]),
          );
        },
      ),
    );
  }
}
