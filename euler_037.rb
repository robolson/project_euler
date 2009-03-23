# The number 3797 has an interesting property. Being prime itself, it is possible to continuously remove digits from left to right, and remain prime at each stage: 3797, 797, 97, and 7. Similarly we can work from right to left: 3797, 379, 37, and 3.
# 
# Find the sum of the only eleven primes that are both truncatable from left to right and right to left.
# 
# NOTE: 2, 3, 5, and 7 are not considered to be truncatable primes.


# A number is prime if it is only divisible by 1 and itself
def is_prime?(n)
  # This is a slow way to find if a number is prime. It works well for smallish numbers and badly for large numbers
  # return false if n == 1
  #   (2..n/2).each do |i|
  #     return false if n % i == 0 
  #   end
  #   true
  
  # If we have a list of primes already it is much quicker to just check if the number is in the list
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

truncatable_primes = []
@primes = find_primes(1000000)
@primes.each do |p|
  is_tp = true  # assume true
  ps = p.to_s

  (ps.length-1).times do |i|
    is_tp &= is_prime?(ps[0..i].to_i)
    is_tp &= is_prime?(ps[i+1..ps.length].to_i)
  end
  
  truncatable_primes << p if is_tp
  break if truncatable_primes.size == 15
end

[2,3,5,7].each {|x| truncatable_primes.delete(x)}
puts truncatable_primes.inject(0) {|memo, num| memo += num}