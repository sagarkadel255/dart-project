import 'dart:io';

void main() {
  List<double> expenses = [];
  double total = 0;

  print('Enter number of expenses:');
  int count = int.parse(stdin.readLineSync()!);

  for (int i = 1; i <= count; i++) {
    stdout.write('Enter expense $i: ');
    double amount = double.parse(stdin.readLineSync()!);
    expenses.add(amount);
  }

  // Calculate total
  for (double expense in expenses) {
    total += expense;
  }

  print('\nYour expenses: $expenses');
  print('Total expenses: \$${total.toStringAsFixed(2)}');
}
