# By listing the first six prime numbers: 2, 3, 5, 7, 11, and 13, we can see that the 6th prime is 13.
# 
# What is the 10001st prime number?

# Simple but slow solution
# require 'mathn'
# p = Prime.new
# (10000).times { p.succ }
# puts p.succ   #10001st prime


# Fast solution ~1sec
def first_x_primes(primes_needed)
  prev = []
  x = 1
  while true
    x += 1
    max_p = Math.sqrt(x).truncate
    if !prev.find { |y| y <= max_p ? x % y == 0 : break }
      prev << x
      break(prev) if prev.length == primes_needed
    end
  end
end

puts first_x_primes(10001).last

