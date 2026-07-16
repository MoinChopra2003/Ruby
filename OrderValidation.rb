class EmptyOrderError < StandardError
end

class InvalidQuantityError < StandardError
end

class MissingPriceError < StandardError
end

class InvalidDiscountError < StandardError
end

def process_order(order,discount)
  raise EmptyOrderError,"order cannot be empty" if order.empty?

  raise InvalidQuantityError,"quantity cannot be negative" if order[:quantity] < 0

  raise MissingPriceError, "product price is missing" if order[:price].nil?

  raise InvalidDiscountError, "discount must be between 0 and 100" unless discount.between?(0, 100)

  total = order[:price] * order[:quantity]
  total -= total * (discount / 100.0)

  puts "Order processed successfully."
  puts "Total: #{total}"
end

begin
  order = {name: "laptop",quantity: 2,price: 80000}
  process_order(order,10)
  
  order={}
  process_order(order,20)

  order={name:"mouse",quantity:-1,price:4000}
  process_order(order,15)


rescue EmptyOrderError,InvalidQuantityError,MissingPriceError,InvalidDiscountError => e
  puts e.message
end