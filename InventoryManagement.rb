def inventoryManagement(products)
    puts "Total inventory value"
    total=products.sum{|p| p[:price]*p[:quantity]}
    puts total
    puts "Out of stock products"
    puts products.select{|p| p[:quantity]<=0}
    puts "Most expensive product"
    puts products.max_by{|p| p[:price]}
    puts "Products with prize more than 30"
    puts products.select{|p| p[:price]>30}
end

products = [
  { name: "Keyboard", price: 50, quantity: 4 },
  { name: "Mouse", price: 20, quantity: 0 },
  { name: "Monitor", price: 200, quantity: 2 }
]
inventoryManagement(products)