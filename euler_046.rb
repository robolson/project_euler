# It was proposed by Christian Goldbach that every odd composite number can be written as the sum of a prime and twice a square.
# 
# 9 = 7 + 212
# 15 = 7 + 222
# 21 = 3 + 232
# 25 = 7 + 232
# 27 = 19 + 222
# 33 = 31 + 212
# 
# It turns out that the conjecture was false.
# 
# What is the smallest odd composite that cannot be written as the sum of a prime and twice a square?

require 'mathn'

class Integer
  def composite?
    pd = self.prime_division
    if self == 1
      false
    else
      pd.size > 1 or !pd[0].include?(1)
    end
  end
  
  def odd?
    self % 2 == 1
  end
end

def primes(up_to, prev=[])
  start = prev.empty? ? 2 : prev.last
  (start..up_to).select do |x|
    max_p = Math.sqrt(x).truncate
    if !prev.find { |y| y <= max_p ? x % y == 0 : break }
      prev << x
    end
  end
  prev
end


twice_squares = []
1.upto(100) do |i|    # 100 gives me up to 20,000
  twice_squares << 2*i**2
end


# Algorithm: 
# 1. Find the next composite number
# 2. Get all the primes up to the composite number being tested
# 3. Test if a prime (starting at the greatest) plus twice of a square equals the composite
# 4. If it does then move on to the next composite.
# 5. If if it doesn't (after trying all combinations) then we've found our answer

primes = Array.new
c = 5

loop do
  c += 2    # increment by 2 because we only want to check odds
  
  if c.composite? and c.odd?
    match = false
    primes = primes(c, primes)

    primes.reverse_each do |p|
      twice_squares.each do |s|
        if (p+s) > c
          break   # not going to find it for this prime; contine to the next
        elsif (p+s) == c    # found a match
          match = true
          break
        end
      end
      
      break if match  # already found a match so we don't need to test the rest of the primes
    end
    
    # if we did not find a match after testing all the primes then we've found the solution to the problem
    if !match
      puts c
      break
    end   
  end
end

