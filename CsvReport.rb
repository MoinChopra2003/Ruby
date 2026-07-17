require "csv"

CSV.open("result.csv", "w") do |output|
  output << ["Name", "Average", "Grade", "Result"]

  CSV.foreach("students.csv", headers: true) do |row|
    name = row["Name"]

    math = row["Math"].to_i
    english = row["English"].to_i
    science = row["Science"].to_i

    average = (math + english + science) / 3.0

    if average >= 80
      grade = "A"
    elsif average >= 70
      grade = "B"
    elsif average >= 60
      grade = "C"
    elsif average >= 50
      grade = "D"
    else
      grade = "F"
    end

    result = average >= 50 ? "Pass" : "Fail"

    output << [name, average.round(2), grade, result]
  end
end

puts "Result file created successfully."