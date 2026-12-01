input
  .map(&:to_i)
  .tally
  .to_a
  .sort_by { -it.last }
  .first(3)
  .map(&:first)
  .inject(&:*)
  .tap { puts "Part I: %s" % it }

input
  .map(&:to_i)
  .tally
  .to_a
  .sort_by { -it.last }
  .last(3)
  .map(&:first)
  .inject(&:*)
  .tap { puts "Part II: %s" % it }
