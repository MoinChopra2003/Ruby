customers = [
  {
    name: "ali",
    orders: [
      { product: "Laptop", price: 80000 },
      { product: "Mouse", price: 2000 }
    ]
  },
  {
    name: "sara",
    orders: [
      { product: "Phone", price: 60000 },
      { product: "Headphones", price: 5000 }
    ]
  }
]

print "Enter customer name: "
customer_name = gets.chomp

customer = customers.find { |c| c[:name]== customer_name }

puts "Orders of #{customer[:name]}:"
customer[:orders].each do |order|
  puts "#{order[:product]} - Rs.#{order[:price]}"
end

puts "Total Amount Spent by Each Customer"

customers.each do |customer|
  total = customer[:orders].sum { |order| order[:price] }
  puts "#{customer[:name]}: Rs.#{total}"
end

highest_customer = customers.max_by do |customer|
  customer[:orders].sum { |order| order[:price] }
end

highest_total = highest_customer[:orders].sum { |order| order[:price] }

puts "Highest Spending Customer"
puts "#{highest_customer[:name]} spent #{highest_total}"

print "Enter customer name to see purchased products: "
customer_name = gets.chomp

customer = customers.find { |c| c[:name] == customer_name}

puts "Products purchased by #{customer[:name]}:"
customer[:orders].each do |order|
  puts order[:product]
end