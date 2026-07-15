class BankAccount
    attr_reader :account_holder,:account_number,:balance

    def initialize(account_holder,account_number,balance=0)
        @account_holder=account_holder
        @account_number=account_number
        @balance=balance
        @history = []
    end

    def deposit(amount)
        if amount>0
            @balance+=amount
            @history.push("Deposited: #{amount}")
            puts "deposit successfull"
        else
            puts "deposit must pe positive"
        end
    end

    def withdraw(amount)
        if amount<=0
            puts "withdraw must be positive"
        elsif amount>@balance
            puts "insufficient balance"
        else
            @balance-=amount
            @history.push("Withdrawn: #{amount}")
            puts "withdraw successfull"
        end
    end

    def transactionHistory
        puts "Transaction History:"
        @history.each do |transaction|
            puts transaction
    end
  end
end

account = BankAccount.new("Ali", "123456789", 1000)

account.deposit(500)
account.withdraw(200)

puts "Current Balance: #{account.balance}"

account.transactionHistory