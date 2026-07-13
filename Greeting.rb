def greet(name,greeting:"Hello",punctuation:"!")
    puts "#{greeting}, #{name}#{punctuation}"
end

greet("Sara")
greet("Sara", greeting: "Welcome", punctuation: ".")