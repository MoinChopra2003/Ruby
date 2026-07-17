print "enter first number: "
result = gets.chomp.to_f

loop do
  print "enter operator (+, -, *, /, =): "
  operator = gets.chomp

  break if operator == "="

  print "Enter next number: "
  number = gets.chomp.to_f

  case operator
  when "+"
    result += number
  when "-"
    result -= number
  when "*"
    result *= number
  when "/"
    if number == 0
      puts "cannot divide by zero."
      next
    end
    result /= number
  else
    puts "Invalid operator."
  end
end

puts "final result: #{result}"