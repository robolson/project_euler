# A functional solution to Euler 004 in Ruby
puts (100..999).collect { |x| (100..999).map {|y| x*y}.find_all {|p| p.to_s == p.to_s.reverse }.max }.compact.max