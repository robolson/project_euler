# The first two consecutive numbers to have two distinct prime factors are:
# 
# 14 = 2 x 7
# 15 = 3 x 5
# 
# The first three consecutive numbers to have three distinct prime factors are:
# 
# 644 = 2² x 7 x 23
# 645 = 3 x 5 x 43
# 646 = 2 x 17 x 19.
# 
# Find the first four consecutive integers to have four distinct primes factors. What is the first of these numbers?

# prime_factorization.flatten.unique must equal the size

require 'mathn'

i = 600
Signal.trap(18) { puts i }

num_dp = 4
matching_nums = []
while true
  if i.prime_division.size == num_dp
    matching_nums << i
    break if matching_nums.size == 4
  else
    matching_nums = []
  end
  
  i += 1
end

puts matching_nums.inspect
puts matching_nums[0]