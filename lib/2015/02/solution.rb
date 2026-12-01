
Present = Struct.new(:l, :w, :h) do
  def surface = (2 * l * w) + (2 * w * h) + (2 * h * l)
  def slack = [l, w, h].sort[0..1].inject(&:*)
  def paper = surface + slack

  def ribbon_1
    a, b = [h,l,w].sort[0..1]
    a + a + b + b
  end

  def ribbon_2
    h * l * w
  end

  def ribbon
    ribbon_1 + ribbon_2
  end
end

input
  .map { Present.new(*it.split('x').map(&:to_i)) }
  .map(&:paper)
  .sum
  .tap { puts "Part I: %d" % it }

input
  .map { Present.new(*it.split('x').map(&:to_i)) }
  .map(&:ribbon)
  .sum
  .tap { puts "Part II: %d" % it }
