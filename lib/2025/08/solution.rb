# input = '162,817,812
# 57,618,57
# 906,360,560
# 592,479,940
# 352,342,300
# 466,668,158
# 542,29,236
# 431,825,988
# 739,650,466
# 52,470,668
# 216,146,977
# 819,987,18
# 117,168,530
# 805,96,715
# 346,949,466
# 970,615,88
# 941,993,340
# 862,61,35
# 984,92,344
# 425,690,689'.split("\n")

Box = Struct.new(:x, :y, :z)

def distance(a, b)
  Math.sqrt(
    (a.x - b.x) ** 2 +
    (a.y - b.y) ** 2 +
    (a.z - b.z) ** 2
  )
end

max_connections = 1_000
#max_connections = 10
connects = 0

boxes = input.map { Box.new(*it.split(',').map(&:to_i)) }
distances = boxes.combination(2).map { |a,b| [distance(a, b), a, b] }.sort_by(&:first)
circuits = boxes.map { [it] }

distances.map do |(_d, a, b)|
  break if (connects += 1) > max_connections

  ca = circuits.find { it.include?(a) }

  next if ca.include?(b)

  ca.concat(circuits.delete_at(circuits.find_index { it.include?(b) }))
end
  .tap { puts "Part I: %d" % circuits.map(&:size).sort.reverse[...3].inject(&:*) }

circuits = boxes.map { |b| [b] }
distances.map do |(_, a, b)|
  ca = circuits.find { it.include?(a) }

  next if ca.include?(b)

  ca.concat(circuits.delete_at(circuits.find_index { it.include?(b) }))

  next unless circuits.size == 1

  break [a, b]
end
  .tap { puts "Part II: %d" % (it.first.first * it.last.first) }

