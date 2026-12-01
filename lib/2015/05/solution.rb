input
  .count { it.match(/^(?!.*(?:ab|cd|pq|xy))(?=.*(?:[aeiou].*){3})(?=.*([a-z])\1).*$/) }
  .tap { puts "Part I: %s" % it }

input
  .count { it.match(/^(?=.*([a-z]{2}).*\1)(?=.*([a-z])[a-z]\2).*$/) }
  .tap { puts "Part II: %s" % it }

