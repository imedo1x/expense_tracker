import 'package:flutter/material.dart';
import 'models/expense.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({super.key, required this.expenses});

  final List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    // A Column builds every child immediately and does not scroll on its own.
    // That is fine for a short, fixed set of widgets, but becomes inefficient
    // (and can overflow the screen) when the expense list grows.
    //
    // ListView provides scrolling. Its `.builder` constructor creates only the
    // items currently visible on screen, plus a small buffer, then reuses them
    // as the user scrolls. This keeps long lists performant and memory-friendly.
    return ListView.builder(
      // Lets ListView know exactly how many expense rows it can request.
      itemCount: expenses.length,
      // `index` identifies the expense row ListView needs to display right now.
      itemBuilder: (ctx, index) => Text(expenses[index].tilte),
    );
  }
}
