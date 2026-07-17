FILE_NAME = "log.txt"

info_count=0
warning_count=0
error_count=0
errors=[]

print "enter a search term: "
search=gets.chomp.downcase

puts "matching Lines:"

File.readlines(FILE_NAME).each do |line|
  line=line.chomp

  info_count +=1 if line.start_with?("INFO")
  warning_count +=1 if line.start_with?("WARNING")

  if line.start_with?("ERROR")
    error_count+= 1
    errors << line.sub("ERROR ", "")
  end

  puts line if line.downcase.include?(search)
end

puts "number of info entries: #{info_count}"
puts "number of warning entries: #{warning_count}"
puts "number of error entries: #{error_count}"

if errors.empty?
  puts "most common error: none"
else
  counts = Hash.new(0)

  errors.each do |error|
    counts[error]+=1
  end

  most_common=counts.max_by { |_, count| count }

  puts "most common error: #{most_common[0]}"
end