import 'package:expense_tracker/expenses_list.dart';
import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
  // `final` keeps this variable pointing to the same List object. The list's
  // contents can still change later (for example, with `_registeredExpenes.add`).
  final List<Expense> _registeredExpenes = [
    Expense(
      tilte: 'flutter course',
      amount: 39.99,
      date: DateTime.now(),
      category: Category.work,
    ),
    Expense(
      tilte: 'Netflix Subscribtion',
      amount: 9.99,
      date: DateTime.now(),
      category: Category.leisure,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Text('The chart'),
          // A ListView needs a bounded height. Inside a Column it would otherwise
          // receive unbounded vertical space, because both widgets lay out their
          // children vertically. Expanded gives it all remaining screen space
          // after the chart, allowing the list to render and scroll correctly.
          //
          // This cannot be `const`: it depends on the runtime list of expenses,
          // whose contents may change when this state is updated.
          Expanded(child: ExpensesList(expenses: _registeredExpenes)),
        ],
      ),
    );
  }
}
