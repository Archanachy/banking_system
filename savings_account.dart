// savings_account.dart
import 'bank_account.dart';
import 'interest_bearing.dart';

class SavingsAccount extends BankAccount implements InterestBearing {
  int withdrawalCount = 0;

  SavingsAccount(String number, String name, double balance)
      : super(number, name, balance);

  @override
  void deposit(double amount) {
    balance += amount;
    addTransaction("Deposited \$${amount.toStringAsFixed(2)}");
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < 500) {
      print("❌ Cannot withdraw. Minimum balance of \$500 required.");
    } else if (withdrawalCount >= 3) {
      print("❌ Withdrawal limit reached (3 per month).");
    } else {
      balance -= amount;
      withdrawalCount++;
      addTransaction("Withdrew \$${amount.toStringAsFixed(2)}");
    }
  }

  @override
  void calculateInterest() {
    double interest = balance * 0.02;
    balance += interest;
    addTransaction("Interest added: \$${interest.toStringAsFixed(2)}");
  }
}
