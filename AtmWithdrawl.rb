class InvalidAmountError < StandardError
end

class InsufficientFundsError < StandardError
end

class DailyLimitExceededError < StandardError
end

def withdraw(balance,amount,daily_limit)
  raise InvalidAmountError,"Amount must be a number" unless amount.is_a?(Numeric)
  raise InvalidAmountError,"Amount cannot be negative or zero" if amount <=0
  raise InsufficientFundsError,"Insufficient funds" if amount>balance
  raise DailyLimitExceededError,"Daily withdrawal limit exceeded" if amount>daily_limit

  balance -= amount

rescue InvalidAmountError,
       InsufficientFundsError,
       DailyLimitExceededError => e
  puts "Error: #{e.message}"

rescue StandardError => e
  puts "Unexpected error: #{e.message}"
end

withdraw(1000, 200, 500)
withdraw(1000, -50, 500)
withdraw(1000, 1500, 500)
withdraw(1000, 700, 500)
withdraw(1000, "200", 500)