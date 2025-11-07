// bank_account.dart
abstract class BankAccount {
  // Private fields (encapsulation)
  String _accountNumber;
  String _accountHolderName;
  double _balance;
  List<String> _transactions = [];

  BankAccount(this._accountNumber, this._accountHolderName, this._balance);

  // Getters and setters
  String get accountNumber => _accountNumber;
  String get accountHolderName => _accountHolderName;
  double get balance => _balance;

  set balance(double value) {
    if (value < 0) {
      print("⚠️ Balance cannot be negative.");
    } else {
      _balance = value;
    }
  }

  // Abstract methods (abstraction)
  void deposit(double amount);
  void withdraw(double amount);

  // Method to display account information
  void displayInfo() {
    print("\nAccount Number: $_accountNumber");
    print("Account Holder: $_accountHolderName");
    print("Balance: \$${_balance.toStringAsFixed(2)}");
  }

  // Transaction history
  void addTransaction(String transaction) {
    _transactions.add(transaction);
  }

  void showTransactionHistory() {
    print("Transaction History for $_accountHolderName:");
    for (var t in _transactions) {
      print("- $t");
    }
  }
}
