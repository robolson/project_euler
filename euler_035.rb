# The number, 197, is called a circular prime because all rotations of the digits: 197, 971, and 719, are themselves prime.
# 
# There are thirteen such primes below 100: 2, 3, 5, 7, 11, 13, 17, 31, 37, 71, 73, 79, and 97.
# 
# How many circular primes are there below one million?


# A number is prime if it is only divisible by 1 and itself
def is_prime?(n)
  @primes.include?(n)
end

def find_primes(up_to)
  prev = []
  (2..up_to).select do |x|
    max_p = Math.sqrt(x).truncate
    if !prev.find { |y| y <= max_p ? x % y == 0 : break }
      prev << x
    end
  end
end

solution = 0
c_primes = []
@primes = find_primes(1000000)

@primes.each do |p|
  circularly_prime = true
  ps = p.to_s
  
  (ps.length).times do
    ps = ps[ps.length-1,1] + ps[0...ps.length-1]
    circularly_prime &&= is_prime?(ps.to_i)
  end
  
  if circularly_prime
    solution += 1
    c_primes << p
  end
end

puts c_primes.inspect
puts solution
  
  