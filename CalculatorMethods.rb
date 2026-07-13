def addition(a,b)
    sum=a+b
    puts "Sum of numbers: #{sum}"
end
addition(10,2)

def subtraction(a,b)
    sub=a-b
    puts "Subtraction of numbers: #{sub}"
end
subtraction(15,9)

def multiplication(a,b)
    mul=a*b
    puts "Multiplication of numbers: #{mul}"
end
multiplication(12,4)

def division(a,b)
    if b==0
        return
    else
        div=a.to_f/b
    end
    puts"Division of numbers: #{div}"
end

division(11,4)