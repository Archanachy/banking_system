// main.dart
import 'bank.dart';
import 'savings_account.dart';
import 'checking_account.dart';
import 'premium_account.dart';
import 'student_account.dart';

void main() {
  var bank = Bank();

  var acc1 = SavingsAccount("A001", "Alice", 1000);
  var acc2 = CheckingAccount("A002", "Bob", 200);
  var acc3 = PremiumAccount("A003", "Charlie", 15000);
  var acc4 = StudentAccount("A004", "David", 1000);

  bank.addAccount(acc1);
  bank.addAccount(acc2);
  bank.addAccount(acc3);
  bank.addAccount(acc4);

  acc1.withdraw(200);
  acc2.withdraw(250);
  acc3.deposit(500);
  acc4.deposit(4000);

  bank.transfer("A001", "A004", 100);
  bank.applyMonthlyInterest();
  bank.showAllAccounts();

  acc1.showTransactionHistory();
}

