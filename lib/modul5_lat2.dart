import 'package:intl/intl.dart';

class Expense {
  String description;
  double amount;
  String category;
  DateTime? date; // opsional

  Expense({
    required this.description,
    required this.amount,
    required this.category,
    this.date,
  });

  // 🔹 Format jumlah ke dalam format mata uang (Rupiah)
  String getFormattedAmount() {
    final formatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp');
    return formatter.format(amount);
  }

  // ⿡ Mengembalikan jumlah yang dibulatkan ke dua angka desimal
  double getAmountRounded() {
    return amount.roundToDouble();
  }

  // ⿢ Mengembalikan rata-rata harian selama periode tertentu
  double getDailyAverage(int days) {
    if (days <= 0) return 0;
    return amount / days;
  }

  // ⿣ Menghitung total tahunan jika pengeluaran bulanan
  double projectedYearly() {
    return amount * 12;
  }
}

void main() {
  var subscription = Expense(
    description: 'Netflix',
    amount: 15.99,
    category: 'Hiburan',
  );

  print('Jumlah: ${subscription.getFormattedAmount()}');
  print('Dibulatkan: Rp${subscription.getAmountRounded().toStringAsFixed(2)}');
  print('Rata-rata harian (30 hari): Rp${subscription.getDailyAverage(30).toStringAsFixed(2)}');
  print('Proyeksi tahunan: Rp${subscription.projectedYearly().toStringAsFixed(2)}');
}
