# The prime 41, can be written as the sum of six consecutive primes:
# 41 = 2 + 3 + 5 + 7 + 11 + 13
# 
# This is the longest sum of consecutive primes that adds to a prime below one-hundred.
# 
# The longest sum of consecutive primes below one-thousand that adds to a prime, contains 21 terms, and is equal to 953.
# 
# Which prime, below one-million, can be written as the sum of the most consecutive primes?

require 'helpers/prime_helper'

Upper_bound = 1000000

primes = gen_primes(Upper_bound)
largest_prime = 0

10.times do |i|   # 10 times is enough
  prime_sums = Hash.new
  sum = 0
  while sum < 1000000
    sum += primes[i]
    prime_sums[i] = sum
    i += 1
  end
  
  prime_sums.values.sort.reverse.each do |v|
    if primes.include?(v)
      largest_prime = v if v > largest_prime
      break if largest_prime >= v
    end
  end
end

puts largest_prime