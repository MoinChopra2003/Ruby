class CreditCardPayment
  def process(amount)
    puts "Credit Card payment of #{amount} processed."
  end
end

class PayPalPayment
  def process(amount)
    puts "PayPal payment of #{amount} processed."
  end
end

class BankTransferPayment
  def process(amount)
    puts "Bank transfer payment of #{amount} processed."
  end
end

class CheckoutService

  def checkout(payment, amount)
    payment.process(amount)
  end

end

checkout=CheckoutService.new
credit_card=CreditCardPayment.new
paypal=PayPalPayment.new
bank=BankTransferPayment.new
checkout.checkout(credit_card,5000)
checkout.checkout(paypal,3000)
checkout.checkout(bank,7000)