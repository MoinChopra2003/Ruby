FILE_NAME="notes.txt"

print "enter a note: "
note = gets.chomp

File.open(FILE_NAME,"a") do |file|
  file.puts note
end

puts "written successfully"

puts "all notes:"
notes=File.readlines(FILE_NAME)

notes.each_with_index do |note, index|
  puts "#{index + 1}. #{note.chomp}"
end

print "enter a keyword to search: "
keyword=gets.chomp

found=false

notes.each_with_index do |note, index|
  if note.downcase.include?(keyword.downcase)
    puts "#{index + 1}. #{note.chomp}"
    found = true
  end
end

puts "not found" unless found

print "enter note number to delete: "
number = gets.chomp.to_i

if number>=1 && number<=notes.length
  notes.delete_at(number - 1)

  File.open(FILE_NAME, "w") do |file|
    notes.each do |note|
      file.puts note.chomp
    end
  end

  puts "deleted successfully"
else
  puts "invalid note number"
end
puts "remaining Notes:"

notes = File.readlines(FILE_NAME)

notes.each_with_index do |note, index|
  puts "#{index + 1}. #{note.chomp}"
end