class Student
    attr_reader :name,:student_id
    def initialize(name,student_id)
        @name=name
        @student_id=student_id
        @grade=[]
    end

    def addGrade(grade)
        @grade.push(grade)
    end

    def average
        total = 0
        @grade.each do|grade|
            total+=grade
        end
        (total /@grade.length.to_f).round(2)
    end

    def pass_or_fail
        if average >= 50
            "Pass"
        else
            "Fail"
        end
    end

    def highest_grade
        @grade.max
    end

    def lowest_grade
        @grade.min
    end
end

student = Student.new("Ali", "Cs-01")

student.addGrade(80)
student.addGrade(65)
student.addGrade(40)

puts "Name: #{student.name}"
puts "Student ID: #{student.student_id}"
puts "Average: #{student.average}"
puts "Result: #{student.pass_or_fail}"
puts "Highest Grade: #{student.highest_grade}"
puts "Lowest Grade: #{student.lowest_grade}"
