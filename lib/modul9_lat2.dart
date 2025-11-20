class Budget {
  String category;
  double monthlyLimit;
  double spent = 0;

  Budget({
    required this.category,
    required this.monthlyLimit,
  });

  /// Tambah pengeluaran
  void addExpense(double amount) {
    spent += amount;
  }

  /// Sisa budget
  double get remaining => monthlyLimit - spent;

  /// Persentase penggunaan
  double get usagePercent => (spent / monthlyLimit) * 100;

  /// Warning saat hampir limit
  bool isNearLimit() => usagePercent >= 80 && usagePercent < 100;

  /// Budget terlampaui
  bool isExceeded() => spent > monthlyLimit;

  /// Laporan ringkas
  void printReport() {
    print('📊 Budget: $category');
    print('Limit: Rp${monthlyLimit.toStringAsFixed(0)}');
    print('Pengeluaran: Rp${spent.toStringAsFixed(0)}');
    print('Sisa: Rp${remaining.toStringAsFixed(0)}');

    if (isExceeded()) {
      print('❌ Melebihi budget!');
    } else if (isNearLimit()) {
      print('⚠ Hampir mencapai limit!');
    } else {
      print('✅ Aman');
    }

    print('');
  }
}

class BudgetManager {
  final List<Budget> _budgets = [];

  void setBudget(String category, double limit) {
    var existing = _budgets.where((b) => b.category == category);

    if (existing.isNotEmpty) {
      existing.first.monthlyLimit = limit;
      print('✔ Budget kategori "$category" diperbarui.');
    } else {
      _budgets.add(Budget(category: category, monthlyLimit: limit));
      print('✔ Budget kategori "$category" ditambahkan.');
    }
  }

  void addExpense(String category, double amount) {
    try {
      var budget = _budgets.firstWhere((b) => b.category == category);
      budget.addExpense(amount);

      print('➕ Pengeluaran Rp$amount ditambahkan ke "$category"');

      if (budget.isNearLimit()) {
        print('⚠ Warning: Budget kategori "$category" hampir habis!');
      }

      if (budget.isExceeded()) {
        print('❌ Kategori "$category" melebihi limit!');
      }
    } catch (e) {
      print('❌ Kategori "$category" belum memiliki budget!');
    }
  }

  void generateReport() {
    print('\n===== 🧾 LAPORAN BUDGET BULANAN =====\n');
    for (var b in _budgets) {
      b.printReport();
    }
    print('=====================================\n');
  }
}

void main() {
  var manager = BudgetManager();

  // 1. Set budget
  manager.setBudget("Makanan", 2000000);
  manager.setBudget("Transportasi", 500000);
  manager.setBudget("Hiburan", 300000);

  // 2. Tambah pengeluaran
  manager.addExpense("Makanan", 1500000);
  manager.addExpense("Makanan", 300000);
  manager.addExpense("Transportasi", 450000);
  manager.addExpense("Hiburan", 100000);

  // 3. Tampilkan laporan
  manager.generateReport();
}