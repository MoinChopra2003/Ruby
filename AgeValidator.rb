class InvalidAgeError < StandardError
end

class UnrealisticAgeError < StandardError
end
def validate_age(age)
  raise InvalidAgeError, "Age must be an integer." unless age.is_a?(Integer)
  raise InvalidAgeError, "Age cannot be negative." if age < 0
  raise UnrealisticAgeError, "Age cannot exceed 130." if age > 130

  puts "Valid age: #{age}"
end

begin
  validate_age(25)
  validate_age(-5)
  validate_age(150)
  validate_age("20")

rescue InvalidAgeError, UnrealisticAgeError => e
  puts e.message
end