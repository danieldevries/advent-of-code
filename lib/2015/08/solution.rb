input
  .sum { it.length - it[1..-2].gsub(/\\(\\|"|x[0-9a-fA-F]{2})/, ".").length }
  .tap { puts "Part I: %s" % it }

input
  .sum { it.inspect.length - it.length }
  .tap { puts "Part II: %s" % it }
