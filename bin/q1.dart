void main(){
bankAccount acc=bankAccount(1000, 1);
acc.withdraw(1000);
acc.deposite(500);
print(acc.balance);
bankAccount acc2= bankAccount.zero();
acc2.withdraw(1000);
acc2.deposite(1500);
acc2.withdraw(1000);

}

class bankAccount{
  int accountID;
  double balance;
    bankAccount(this.balance,this.accountID);
    bankAccount.zero({this.accountID = 0 }):balance = 0;
    void deposite(double amount){
      if(amount>0){
        balance+=amount;
        print("Amount added successfully!");
      }
      else
        print("Amount must be positive");
    }
    void withdraw(double amount){
      if(amount>balance){
        print("Insufficient balance. your currently balance =$balance\$");
      }
      
      else{
        balance-=amount;
        print("$amount\$ withdraw successfully!");
      }
      
    }

}