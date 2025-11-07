// student_account.dart
import 'bank_account.dart';

class StudentAccount extends BankAccount {
  StudentAccount(String number, String name, double balance)
      : super(number, name, balance);

  @override
  void deposit(double amount) {
    if (balance + amount > 5000) {
      print("❌ Cannot deposit. Max balance is \$5,000.");
    } else {
      balance += amount;
      addTransaction("Deposited \$${amount.toStringAsFixed(2)}");
    }
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < 0) {
      print("❌ Insufficient funds.");
    } else {
      balance -= amount;
      addTransaction("Withdrew \$${amount.toStringAsFixed(2)}");
    }
  }
}
