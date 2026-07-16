def safeDivision(a,b)
    raise ArgumentError,"inputs must be numbers" unless a.is_a?(Numeric) && b.is_a?(Numeric)
    raise ZeroDivisionError,"cannot divide number by 0" if b==0
    a/b
end

begin
    puts safeDivision(10, 2)
    puts safeDivision(10, 0)
    puts safeDivision("10", 2)

rescue ArgumentError,ZeroDivisionError => e
    puts e
end