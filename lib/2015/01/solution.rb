floor = 0
basement = nil

input_raw.each_char.with_index do |char, index|
  case char
  when ?)
    floor -= 1
  when ?(
    floor += 1
  end

  basement = index + 1 if basement.nil? && floor == -1
end

puts "Part I: %d" % floor
puts "Part II: %d" % basement
