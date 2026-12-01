def evaluate(wire, wires, cache: {})
  return wire.to_i if wire.match?(/^\d+$/)
  return cache[wire] if cache.key?(wire)

  tokens = wires[wire]

  result = case tokens.size
  when 1
    evaluate(tokens[0], wires, cache)
  when 2
    ~evaluate(tokens[1], wires, cache)
  when 3
    left = evaluate(tokens[0], wires, cache)
    right = evaluate(tokens[2], wires, cache)

    case tokens[1]
    when "AND"    then left & right
    when "OR"     then left | right
    when "LSHIFT" then left << right
    when "RSHIFT" then left >> right
    end
  end

  cache[wire] = result & 0xFFFF
end

wires = {}

input
  .each do |line|
    expression, target = line.split(" -> ")
    wires[target] = expression.split(" ")
  end

signal_a = evaluate("a", wires)
puts "Part 1 (wire a): #{signal_a}"

new_signal_a = evaluate("a", wires, cache: { "b" => signal_a })
puts "Part 2 (wire a): #{new_signal_a}"
