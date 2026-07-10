a= rand(1..100)
count=0
#puts "#{a}"
puts "Guess number between 1-100"
loop do
    b=gets
    b=b.to_i
    count+=1
    if b>a
        puts "Too large. Guess again"
    elsif b<a
        puts "Too small. Guess again"
    else
        puts "Correct..!"
        break
    end
end
puts "You guess in #{count} attempts"