attempts = 0

loop do
  begin
    print "enter a integer: "
    input=gets.chomp
    number=Integer(input)

    puts "you entered: #{number}"
    break

  rescue ArgumentError
    attempts+=1
    puts "error: please enter a valid integer"

    if attempts == 3
      puts "too many failed attempts"
      break
    end
  end
end