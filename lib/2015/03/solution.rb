DIRECTIONS = { ?^ => [-1, 0], ?v => [1, 0], ?< => [0, -1], ?> => [0, 1] }

map = Set.new
x, y = 0, 0
map << [x, y]

input_raw.chomp.each_char do |direction|
  move_x, move_y = DIRECTIONS[direction]

  x += move_x
  y += move_y
  map << [x, y]
end

puts "Part I: %s" % map.size

map = Set.new
robot = [0, 0]
santa = [0, 0]

input_raw.chomp.each_char.each_slice(2) do |s, r|
  [santa, robot].zip([s, r]) do |a,c|
    move_x, move_y = DIRECTIONS[c]

    a[0] += move_x
    a[1] += move_y

    map << a.dup.freeze
  end
end

puts "Part II: %s" % map.size
