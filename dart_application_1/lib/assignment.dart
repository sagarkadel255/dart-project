// Banking System in Dart demonstrating all 4 OOP principles
import 'dart:collection';

// Interface for interest-bearing accounts
abstract class InterestBearing {
  void calculateInterest();
}

// Abstract base class demonstrating Abstraction and Encapsulation
abstract class BankAccount {
  // Private fields (Encapsulation)
  final String _accountNumber;
  final String _accountHolderName;
  double balance;
  final List<String> _transactionHistory = [];

  BankAccount(this._accountNumber, this._accountHolderName, this.balance);

  // Getters
  String get accountNumber => _accountNumber;
  String get accountHolderName => _accountHolderName;
  UnmodifiableListView<String> get transactionHistory =>
      UnmodifiableListView(_transactionHistory);

  // Abstract methods (Abstraction)
  void withdraw(double amount);
  void deposit(double amount);

  // Common method for all accounts
  void displayInfo() {
    print(
        'Account: $_accountNumber | Holder: $_accountHolderName | Balance: \$${balance.toStringAsFixed(2)}');
  }

  void addTransaction(String message) {
    _transactionHistory.add(message);
  }
}

// Savings Account (Inheritance + Polymorphism)
class SavingsAccount extends BankAccount implements InterestBearing {
  static const double minBalance = 500.0;
  static const double interestRate = 0.02;
  int _withdrawalCount = 0;

  SavingsAccount(super.number, super.holder, super.balance);

  @override
  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit amount must be positive.');
      return;
    }
    balance += amount;
    addTransaction('Deposited \$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    if (_withdrawalCount >= 3) {
      print('Withdrawal limit reached for this month.');
      return;
    }
    if (balance - amount < minBalance) {
      print('Cannot withdraw: Minimum balance requirement of \$500.');
      return;
    }
    balance -= amount;
    _withdrawalCount++;
    addTransaction('Withdrew \$${amount.toStringAsFixed(2)}');
  }

  @override
  void calculateInterest() {
    double interest = balance * interestRate;
    balance += interest;
    addTransaction('Interest added: \$${interest.toStringAsFixed(2)}');
  }
}

// Checking Account
class CheckingAccount extends BankAccount {
  static const double overdraftFee = 35.0;

  CheckingAccount(super.number, super.holder, super.balance);

  @override
  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit amount must be positive.');
      return;
    }
    balance += amount;
    addTransaction('Deposited \$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    if (amount <= 0) {
      print('Withdrawal amount must be positive.');
      return;
    }
    balance -= amount;
    addTransaction('Withdrew \$${amount.toStringAsFixed(2)}');
    if (balance < 0) {
      balance -= overdraftFee;
      addTransaction('Overdraft fee applied: \$${overdraftFee.toStringAsFixed(2)}');
    }
  }
}

// Premium Account
class PremiumAccount extends BankAccount implements InterestBearing {
  static const double minBalance = 10000.0;
  static const double interestRate = 0.05;

  PremiumAccount(super.number, super.holder, super.balance);

  @override
  void deposit(double amount) {
    if (amount <= 0) {
      print('Deposit amount must be positive.');
      return;
    }
    balance += amount;
    addTransaction('Deposited \$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    if (balance - amount < minBalance) {
      print('Cannot withdraw: Minimum balance requirement of \$10,000.');
      return;
    }
    balance -= amount;
    addTransaction('Withdrew \$${amount.toStringAsFixed(2)}');
  }

  @override
  void calculateInterest() {
    double interest = balance * interestRate;
    balance += interest;
    addTransaction('Interest added: \$${interest.toStringAsFixed(2)}');
  }
}

// New: Student Account (Extension)
class StudentAccount extends BankAccount {
  static const double maxBalance = 5000.0;

  StudentAccount(super.number, super.holder, super.balance);

  @override
  void deposit(double amount) {
    if (balance + amount > maxBalance) {
      print('Deposit exceeds maximum balance of \$5000.');
      return;
    }
    balance += amount;
    addTransaction('Deposited \$${amount.toStringAsFixed(2)}');
  }

  @override
  void withdraw(double amount) {
    if (amount > balance) {
      print('Insufficient balance.');
      return;
    }
    balance -= amount;
    addTransaction('Withdrew \$${amount.toStringAsFixed(2)}');
  }
}

// Bank class for managing accounts
class Bank {
  final Map<String, BankAccount> _accounts = {};

  void createAccount(BankAccount account) {
    _accounts[account.accountNumber] = account;
    print('Account created for ${account.accountHolderName}');
  }

  BankAccount? findAccount(String accountNumber) => _accounts[accountNumber];

  void transfer(String fromAcc, String toAcc, double amount) {
    var from = findAccount(fromAcc);
    var to = findAccount(toAcc);

    if (from == null || to == null) {
      print('Invalid account number(s).');
      return;
    }

    if (amount <= 0) {
      print('Transfer amount must be positive.');
      return;
    }

    from.withdraw(amount);
    to.deposit(amount);
    print('Transferred \$${amount.toStringAsFixed(2)} from $fromAcc to $toAcc');
  }

  void applyMonthlyInterest() {
    for (var acc in _accounts.values) {
      if (acc is InterestBearing) {
        (acc as InterestBearing).calculateInterest();
      }
    }
    print('Monthly interest applied to all interest-bearing accounts.');
  }

  void generateReport() {
    print('\n---- Bank Accounts Report ----');
    for (var acc in _accounts.values) {
      acc.displayInfo();
    }
  }
}

// Demo
void main() {
  var bank = Bank();

  var acc1 = SavingsAccount('001', 'Alice', 1000);
  var acc2 = CheckingAccount('002', 'Bob', 200);
  var acc3 = PremiumAccount('003', 'Charlie', 20000);
  var acc4 = StudentAccount('004', 'Dave', 3000);

  bank.createAccount(acc1);
  bank.createAccount(acc2);
  bank.createAccount(acc3);
  bank.createAccount(acc4);

  acc1.deposit(200);
  acc2.withdraw(250);
  acc3.withdraw(5000);
  acc4.deposit(2500);
  acc4.withdraw(500);

  bank.transfer('001', '002', 100);
  bank.applyMonthlyInterest();
  bank.generateReport();

  print('\nTransaction History for Alice:');
  for (var t in acc1.transactionHistory) {
    print('- $t');
  }
}
