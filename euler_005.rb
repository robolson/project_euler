# 2520 is the smallest number that can be divided by each of the numbers from 1 to 10 without any remainder.
# 
# What is the smallest number that is evenly divisible by all of the numbers from 1 to 20?

# divisors = (11..20).to_a
# i = 21
# 
# until divisors.all? {|d| i % d == 0}
#   i += 1
# end
# puts i

require 'mathn'
num = (1..20).inject(1) { |result, n| result.lcm n }
puts "Smallest evenly divisible number is #{ num }."