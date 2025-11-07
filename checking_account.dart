// checking_account.dart
import 'bank_account.dart';

class CheckingAccount extends BankAccount {
  CheckingAccount(String number, String name, double balance)
      : super(number, name, balance);

  @override
  void deposit(double amount) {
    balance += amount;
    addTransaction("Deposited \$${amount.toStringAsFixed(2)}");
  }

  @override
  void withdraw(double amount) {
    balance -= amount;
    if (balance < 0) {
      balance -= 35; // overdraft fee
      addTransaction("Overdraft fee of \$35 applied");
      print("⚠️ Overdraft fee applied.");
    }
    addTransaction("Withdrew \$${amount.toStringAsFixed(2)}");
  }
}
