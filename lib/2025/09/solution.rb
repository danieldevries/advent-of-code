# input = '7,1
# 11,1
# 11,7
# 9,7
# 9,5
# 2,5
# 2,3
# 7,3'.split("\n")

def area(a, b)
  x = [a[0], b[0]].sort.reverse.inject(:-) + 1
  y = [a[1], b[1]].sort.reverse.inject(:-) + 1
  x * y
end

input
  .map { it.split(',').map(&:to_i) }
  .combination(2)
  .map { area(_1, _2) }
  .max
  .tap { puts "Part I: %d" % it }

def valid_rectangle?(min_x, min_y, max_x, max_y)
  @edges.each do |edge|
    start_x, start_y = edge[0]
    end_x, end_y = edge[1]

    if start_x == end_x # vertical edge
      next if start_x <= min_x || start_x >= max_x
      next if start_y >= max_y && end_y >= max_y
      next if start_y <= min_y && end_y <= min_y
      return false if start_y > min_y && start_y < max_y
      return false if end_y > min_y && end_y < max_y
      return false if start_y <= min_y && end_y >= max_y
      return false if end_y <= min_y && start_y >= max_y
    else
      next if start_y <= min_y || start_y >= max_y
      next if start_x >= max_x && end_x >= max_x
      next if start_x <= min_x && end_x <= min_x
      return false if start_x > min_x && start_x < max_x
      return false if end_x > min_x && end_x < max_x
      return false if start_x <= min_x && end_x >= max_x
      return false if end_x <= min_x && start_x >= max_x
    end
  end

  true
end

@edges = []
@coords = input.map { it.split(',').map(&:to_i) }
@coords.each_with_index do |coord, i|
  next_coord = @coords[(i + 1) % @coords.length]
  @edges << [coord, next_coord]
end

@candidate_rectangles = []
@coords.each_with_index do |coord1, i|
  @coords[(i + 1)..].each do |coord2|
    min_x, max_x = [coord1[0], coord2[0]].minmax
    min_y, max_y = [coord1[1], coord2[1]].minmax

    @candidate_rectangles << [area(coord1, coord2), min_x, min_y, max_x, max_y]
  end
end
@candidate_rectangles.sort_by! { |area, *_| -area }
@candidate_rectangles.each_with_index.filter_map do |(area, min_x, min_y, max_x, max_y), i|
  warn "Checking box #{i}: area=#{area}" if (i % 10_000).zero?
  area if valid_rectangle?(min_x, min_y, max_x, max_y)
end.tap { puts "Part II: %d" % it.max }

