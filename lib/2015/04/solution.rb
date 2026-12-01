require 'digest/md5'

input = input_raw

puts "Part I: %s" % (1..Float::INFINITY).find { |n| Digest::MD5.hexdigest("#{input}#{n}").start_with?('0' * 5) }
puts "Part II: %s" % (1..Float::INFINITY).find { |n| Digest::MD5.hexdigest("#{input}#{n}").start_with?('0' * 6) }
