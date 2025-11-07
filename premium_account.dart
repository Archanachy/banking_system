// premium_account.dart
import 'bank_account.dart';
import 'interest_bearing.dart';

class PremiumAccount extends BankAccount implements InterestBearing {
  PremiumAccount(String number, String name, double balance)
      : super(number, name, balance);

  @override
  void deposit(double amount) {
    balance += amount;
    addTransaction("Deposited \$${amount.toStringAsFixed(2)}");
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < 10000) {
      print("❌ Minimum balance of \$10,000 required.");
    } else {
      balance -= amount;
      addTransaction("Withdrew \$${amount.toStringAsFixed(2)}");
    }
  }

  @override
  void calculateInterest() {
    double interest = balance * 0.05;
    balance += interest;
    addTransaction("Interest added: \$${interest.toStringAsFixed(2)}");
  }
}
