import 'package:intl/intl.dart';

class Expense {
  String description;
  double amount;
  String category;
  DateTime date;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  // ⿡ Nomor minggu dalam tahun
  int getWeekNumber() {
    int dayOfYear = int.parse(DateFormat("D").format(date));
    return ((dayOfYear - date.weekday + 10) / 7).floor();
  }

  // ⿢ Kuartal (1-4)
  int getQuarter() {
    return ((date.month - 1) / 3).floor() + 1;
  }

  // ⿣ Apakah akhir pekan?
  bool isWeekend() {
    return date.weekday == DateTime.saturday || date.weekday == DateTime.sunday;
  }
}

void main() {
  var expense = Expense(
    description: 'Brunch akhir pekan',
    amount: 45.00,
    category: 'Makanan',
    date: DateTime(2025, 10, 11), // Sabtu
  );

  print('Nomor minggu: ${expense.getWeekNumber()}');
  print('Kuartal: ${expense.getQuarter()}');
  print('Akhir pekan? ${expense.isWeekend()}');
}