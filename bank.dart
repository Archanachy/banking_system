// bank.dart
import 'bank_account.dart';
import 'interest_bearing.dart';

class Bank {
  List<BankAccount> accounts = [];

  void addAccount(BankAccount account) {
    accounts.add(account);
  }

  BankAccount? findAccount(String accountNumber) {
    return accounts.firstWhere(
      (acc) => acc.accountNumber == accountNumber,
      orElse: () => throw Exception("Account not found."),
    );
  }

  void transfer(String fromAcc, String toAcc, double amount) {
    try {
      var sender = findAccount(fromAcc)!;
      var receiver = findAccount(toAcc)!;

      sender.withdraw(amount);
      receiver.deposit(amount);

      sender.addTransaction("Transferred \$${amount.toStringAsFixed(2)} to ${receiver.accountHolderName}");
      receiver.addTransaction("Received \$${amount.toStringAsFixed(2)} from ${sender.accountHolderName}");
    } catch (e) {
      print("❌ Transfer failed: $e");
    }
  }

 void applyMonthlyInterest() {
  for (var acc in accounts) {
    if (acc is InterestBearing) {
      (acc as InterestBearing).calculateInterest();
    }
  }
}


  void showAllAccounts() {
    print("\n🏦 All Bank Accounts:");
    for (var acc in accounts) {
      acc.displayInfo();
    }
  }
}
