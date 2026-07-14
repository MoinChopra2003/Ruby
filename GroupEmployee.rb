def groupEmployee(employees)
    puts employees.group_by{|e| e[:department]}
end

employees=[
  { name: "Aisha", department: "Engineering" },
  { name: "Usman", department: "Sales" },
  { name: "Hamza", department: "Engineering" }
]
groupEmployee(employees)