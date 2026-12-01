
input = input_raw.strip

def look_and_say(string)
  string.gsub(/(.)\1*/) { |match| "#{match.length}#{match[0]}" }
end

40.times { input = look_and_say(input) }
puts "Part 1 (Length after 40): #{input.length}"

10.times { input = look_and_say(input) }
puts "Part 2 (Length after 50): #{input.length}"
