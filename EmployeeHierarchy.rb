class Employee
  attr_reader :name,:id

  def initialize(name,id)
    @name=name
    @id=id
  end

  def salary
    0
  end
end

class FullTimeEmployee < Employee

  def initialize(name,id,monthly_salary)
    super(name, id)
    @monthly_salary =monthly_salary
  end

  def salary
    @monthly_salary
  end
end

class PartTimeEmployee < Employee

  def initialize(name,id,hours,hourly_rate)
    super(name, id)
    @hours= hours
    @hourly_rate= hourly_rate
  end

  def salary
    @hours*@hourly_rate
  end

end

employee1=FullTimeEmployee.new("Ali","Cs-01",50000)
employee2=PartTimeEmployee.new("Sara","se-01",80,500)
puts "#{employee1.name} salary: #{employee1.salary}"
puts "#{employee2.name} salary: #{employee2.salary}"