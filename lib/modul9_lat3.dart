class User {
  String username;
  String password;
  String fullName;
  List<Expense> expenses = [];

  User({
    required this.username,
    required this.password,
    required this.fullName,
  });

  void addExpense(Expense expense) {
    expenses.add(expense);
  }

  void printProfile() {
    print("👤 Profil User");
    print("Nama: $fullName");
    print("Username: $username");
    print("Total Pengeluaran: ${expenses.length}");
  }
}

class Expense {
  String description;
  double amount;
  String category;

  Expense({
    required this.description,
    required this.amount,
    required this.category,
  });

  void printExpense() {
    print("- $description | Rp$amount | $category");
  }
}

class UserManager {
  final List<User> _users = [];
  User? _loggedInUser;

  /// Daftar akun baru
  void register(String username, String password, String name) {
    if (_users.any((u) => u.username == username)) {
      print("❌ Username sudah digunakan!");
      return;
    }

    _users.add(User(username: username, password: password, fullName: name));
    print("✔ Registrasi berhasil untuk $username");
  }

  /// Login user
  void login(String username, String password) {
    try {
      var user = _users.firstWhere((u) =>
          u.username == username && u.password == password);

      _loggedInUser = user;
      print("✔ Login berhasil! Selamat datang, ${user.fullName}");
    } catch (e) {
      print("❌ Username atau password salah!");
    }
  }

  /// Logout user
  void logout() {
    if (_loggedInUser == null) {
      print("❌ Belum login!");
      return;
    }

    print("👋 ${_loggedInUser!.fullName} berhasil logout.");
    _loggedInUser = null;
  }

  /// Tambah expense user yang sedang login
  void addExpenseToCurrentUser(Expense expense) {
    if (_loggedInUser == null) {
      print("❌ Anda harus login terlebih dahulu!");
      return;
    }

    _loggedInUser!.addExpense(expense);
    print("➕ Pengeluaran ditambahkan untuk ${_loggedInUser!.username}");
  }

  /// Tampilkan semua pengeluaran user
  void showCurrentUserExpenses() {
    if (_loggedInUser == null) {
      print("❌ Belum login!");
      return;
    }

    print("\n💰 Pengeluaran ${_loggedInUser!.fullName}:");
    if (_loggedInUser!.expenses.isEmpty) {
      print("Belum ada pengeluaran.");
      return;
    }

    for (var e in _loggedInUser!.expenses) {
      e.printExpense();
    }
  }

  /// Tampilkan profil user
  void showProfile() {
    if (_loggedInUser == null) {
      print("❌ Belum login!");
      return;
    }
    _loggedInUser!.printProfile();
  }
}

void main() {
  var manager = UserManager();

  // Register user baru
  manager.register("budi123", "12345", "Budi Santoso");
  manager.register("siti99", "password", "Siti Aulia");

  // Login sebagai Budi
  manager.login("budi123", "12345");

  // Tambahkan pengeluaran Budi
  manager.addExpenseToCurrentUser(
    Expense(description: "Makan siang", amount: 25000, category: "Makanan"),
  );
  manager.addExpenseToCurrentUser(
    Expense(description: "Bensin", amount: 50000, category: "Transport"),
  );

  manager.showCurrentUserExpenses();
  manager.showProfile();

  manager.logout();

  // Login sebagai Siti
  manager.login("siti99", "password");

  manager.addExpenseToCurrentUser(
    Expense(description: "Kopi", amount: 15000, category: "Minuman"),
  );
  manager.showCurrentUserExpenses();
}