class BankAccount {
  String _accountNumber;
  double _balance = 0;

  BankAccount(this._accountNumber);

  double get balance {
    return _balance;
  }

  set balance(double amount) {
    if (amount >= 0) {
      _balance = amount;
    } else {
      print("Balance can't be negative!");
    }
  }

  void deposit(double amount) {
    _balance = _balance + amount;
    print("Deposited: $amount");
  }

  void withdraw(double amount) {
    if (amount <= _balance) {
      _balance = _balance - amount;
      print("Withdrew: $amount");
    } else {
      print("Not enough money in account!");
    }
  }
}

void main() {
  BankAccount acc = BankAccount("12345");

  acc.deposit(500);
  acc.withdraw(200);
  acc.deposit(100);

  print("Final Balance: ${acc.balance}");
}
