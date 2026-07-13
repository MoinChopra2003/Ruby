def validatePassword(password)
    if password.length>8 && password.is_a?(String) && password.match?(/[A-Z]/) && password.match?(/[a-z]/) && password.match?(/\d/)
        return true
    end
    return false
end

puts (validatePassword("Abcdef123"))