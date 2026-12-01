
distances = Hash.new { |h, k| h[k] = {} }
locations = Set.new

input
  .each do
    city_1, _, city_2, _, distance = it.split(" ")
    distance = distance.to_i

    distances[city_1][city_2] = distance
    distances[city_2][city_1] = distance
    locations.add(city_1)
    locations.add(city_2)
  end

route_lengths = locations.to_a.permutation.map do |route|
  route.each_cons(2).sum { |a, b| distances[a][b] }
end

puts "Part 1 (Shortest route): #{route_lengths.min}"
puts "Part 2 (Longest route): #{route_lengths.max}"

