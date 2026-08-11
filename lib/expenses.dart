import 'package:expense_tracker/models/expense.dart';
import 'package:flutter/material.dart';

class Expenses extends StatefulWidget {
  const Expenses({super.key});

  @override
  State<Expenses> createState() => _ExpensesState();
}

class _ExpensesState extends State<Expenses> {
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
      body: Column(children: [Text('The chart'), Text('Expenses')]),
    );
  }
}
