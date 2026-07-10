print "Enter an integer: "
int=gets

int=int.to_i

if int%2==0
    puts "Number is even"
else
    puts "Number is odd"
end

if int>0
    puts "number is positive"
elsif int<0
    puts "number is negative"
else
    puts "number is zero"
end