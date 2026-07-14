cart = []

def add_product(cart, name, price, quantity)
  cart.push({
    name: name,
    price: price,
    quantity: quantity
  })
end

def remove_product(cart, name)
  cart.reject! {|product| product[:name]==name }
end

def update_quantity(cart, name, new_quantity)
  product = cart.find {|item| item[:name]==name }
    product[:quantity] = new_quantity
end

def calculate_subtotal(cart)
  cart.sum do |product|
    product[:price]* product[:quantity]
  end
end

def apply_discount(subtotal, percentage)
  subtotal * percentage / 100.0
end

def final_total(cart, discount_percentage)
  subtotal =calculate_subtotal(cart)
  discount =apply_discount(subtotal, discount_percentage)
  total = subtotal - discount

  cart.each do |product|
    puts "Product : #{product[:name]}"
    puts "Price   : #{product[:price]}"
    puts "Quantity: #{product[:quantity]}"
    puts "Total   : #{product[:price] * product[:quantity]}"
    puts
  end

  puts "Subtotal : #{subtotal}"
  puts "Discount : #{discount}"
  puts "Final Total : #{total}"
end

add_product(cart, "Apple", 100, 2)
add_product(cart, "Milk", 250, 1)

puts "Removing product milk"
remove_product(cart, "Milk")

puts "Updating product Apple quantity to 5"
update_quantity(cart, "Apple", 5)

puts "\nApplying 10% Discount"
final_total(cart, 10)