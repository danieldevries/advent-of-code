# frozen_string_literal: true
# input = '[.##.] (3) (1,3) (2) (2,3) (0,2) (0,1) {3,5,4,7}
# [...#.] (0,2,3,4) (2,3) (0,4) (0,1,2) (1,2,3,4) {7,5,12,7,2}
# [.###.#] (0,1,2,3,4) (0,3,4) (0,1,2,4,5) (1,2) {10,11,11,5,10,5}'
#   .split("\n")

def solve_part_1(machine)
  (1..machine[:len]).each do |n|
    machine[:buttons].combination(n).each do |buttons|
      return n if machine[:light] == buttons.reduce(0) { |a, b| a ^ b }
    end
  end
end

def solve_part_2(machine)
  (1..machine[:len]).each_with_index do |n, index|
    machine[:buttons].repeated_permutation(n).each_with_index do |button_sets, index_2|
      warn "Calculating #{index}:#{index_2}" if index_2 % 10_000 == 0
      currs = [0] * machine[:joltages].size
      is_over = false
      button_sets.each do |buttons|
        buttons.each do |b|
          currs[b] += 1
          if currs[b] > machine[:joltages][b]
            is_over = true
            break
          end
        end

        break if is_over
      end

      return n if machine[:joltages] == currs
    end
  end
end

input
  .map do |line|
    els = line.split(' ')
    light_str = els.shift
    joltage_str = els.pop
    {
      len: light_str[1...-1].size,
      light: light_str[1...-1].tr('.#', '01').reverse.to_i(2),
      buttons: els.map do |b|
        b[1...-1].split(',').reduce(0) { |a, s| a ^ (1 << s.to_i) }
      end,
      joltages: joltage_str[1...-1].split(',').map(&:to_i)
    }
  end
    .tap { p it.map { |line| solve_part_1(line) }.sum }

input
  .map do |line|
    els = line.split(' ')
    light_str = els.shift
    joltages = els.pop[1...-1].split(',').map(&:to_i)
    {
      len: joltages.sum,
      light: light_str[1...-1].tr('.#', '01').reverse.to_i(2),
      buttons: els.map { |b| b[1...-1].split(',').map(&:to_i) },
      joltages: joltages
    }
  end
    .tap { p it.sum { |line| solve_part_2(line) } }
