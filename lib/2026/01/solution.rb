input
  .map(&:to_i)
  .tally
  .sort_by(&:last)
  .map(&:first)
  .tap { puts "Part I: %s" % it.last(3).inject(:*) }
  .tap { puts "Part II: %s" % it.first(3).inject(:*) }
