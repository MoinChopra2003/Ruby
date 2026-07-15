class Product
  attr_reader :name,:price

  def initialize(name,price)
    @name=name
    @price= price
  end
end

class OrderItem
  attr_reader :product,:quantity

  def initialize(product, quantity)
    @product =product
    @quantity =quantity
  end

  def total
    @product.price*@quantity
  end
end

class Customer
  attr_reader :name

  def initialize(name)
    @name =name
  end
end

class Discount
  def initialize(percent)
    @percent =percent
  end

  def calculate(amount)
    amount*@percent/100
  end
end

class Order
  attr_reader :status

  def initialize(customer,discount)
    @customer =customer
    @discount =discount
    @items= []
    @status= "Pending"
  end

  def add_item(item)
    @items.push(item)
  end

  def subtotal
    total = 0

    @items.each do |item|
      total += item.total
    end

    total
  end

  def final_total
    total = subtotal
    total = total - @discount.calculate(total)
    tax = total * 0.10
    total + tax
  end

  def change_status(new_status)
    @status = new_status
  end
end

customer = Customer.new("Ali")

product1 = Product.new("Laptop", 80000)
product2 = Product.new("Mouse", 2000)
item1 = OrderItem.new(product1, 1)
item2 = OrderItem.new(product2, 2)
discount = Discount.new(10)
order = Order.new(customer, discount)

order.add_item(item1)
order.add_item(item2)

puts "Subtotal: #{order.subtotal}"
puts "Final Total: #{order.final_total}"
puts "Status: #{order.status}"
order.change_status("Paid")

puts "New Status: #{order.status}"