import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:expense_tracker/main.dart';

void main() {
  testWidgets('Adds an expense and updates total', (WidgetTester tester) async {
    // Build the Expense Tracker app and trigger a frame.
    await tester.pumpWidget(const ExpenseTrackerApp());

    // Verify initial state shows 0.00 total and empty message.
    expect(find.text('₹ 0.00'), findsOneWidget);
    expect(find.text('No expenses yet. Tap + to add one!'), findsOneWidget);

    // Tap the '+' button to open the bottom sheet.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Enter title and amount, then save.
    await tester.enterText(
      find.widgetWithText(TextField, 'Title (e.g., Lunch, Bus Ticket)'),
      'Tea',
    );
    await tester.enterText(
      find.widgetWithText(TextField, 'Amount (₹)'),
      '25',
    );
    await tester.tap(find.text('Save Expense'));
    await tester.pumpAndSettle();

    // Verify the new expense and updated total appear.
    expect(find.text('Tea'), findsOneWidget);
    expect(find.text('₹ 25.00'), findsWidgets);
  });
}