def results(students)
    puts "Passed students"
    puts students.select {|s| s[:score]>=60}
    puts "Failed students"
    puts students.select{|s| s[:score]<=60}
    puts "Highest scoring student"
    puts students.max_by{|s| s[:score]}
    puts "Average score"
    a=students.map{|s| s[:score]}
    avg=(a.sum/students.size).to_f.round(2)
    puts avg
    puts "Sorted students"
    puts students.sort_by{|s| s[:score]}
        
end
students = [
     { name: "Ali", score: 75 },
     { name: "Sara", score: 92 },
     { name: "John", score: 58 }
    ]
results(students)