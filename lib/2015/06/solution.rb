grid = Array.new(1000) { Array.new(1000, false) }

input
  .map { it.match(/(turn on|turn off|toggle) (\d+),(\d+) through (\d+),(\d+)/) }
  .map { [it[1], *it[2..5].map(&:to_i)] }
  .each do |action, x1, y1, x2, y2|
    (x1..x2).each do |x|
      (y1..y2).each do |y|
        case action
        when "turn on"
          grid[x][y] = true
        when "turn off"
          grid[x][y] = false
        when "toggle"
          grid[x][y] = !grid[x][y]
        end
      end
    end
  end

puts "Part I: %s" % grid.sum { |row| row.count(true) }

grid = Array.new(1000) { Array.new(1000, 0) }

input
  .map { it.match(/(turn on|turn off|toggle) (\d+),(\d+) through (\d+),(\d+)/) }
  .map { [it[1], *it[2..5].map(&:to_i)] }
  .each do |action, x1, y1, x2, y2|
    (x1..x2).each do |x|
      (y1..y2).each do |y|
        case action
        when "turn on"
          grid[x][y] += 1
        when "turn off"
          grid[x][y] = [grid[x][y] - 1, 0].max
        when "toggle"
          grid[x][y] += 2
        end
      end
    end
  end

puts "Part II: %s" % grid.sum(&:sum)
