# The product 7254 is unusual, as the identity, 39 x 186 = 7254, containing multiplicand, multiplier, and product is 1 through 9 pandigital.
# 
# Find the sum of all products whose multiplicand/multiplier/product identity can be written as a 1 through 9 pandigital.
# HINT: Some products can be obtained in more than one way so be sure to only include it once in your sum.


class Integer
  def factors
    factors = [1]
    2.upto(self/2.0) do |n|
      factors << n if self % n == 0
    end
    
    factors << self
    return factors
  end
end

def pandigital? str
  return false if str.length != 9
  str.split('').sort.each_with_index do |char, index|
    if char.to_i != index+1
      return false 
    end
  end
  return true   # if nothing has returned false yet then it is pandigital; return true
end

matches = []
10000.times do |i|
  factors = i.factors
  (factors.size/2).times do |f|
    a = factors[f]
    b = factors[factors.size-(f+1)]
    c = a * b
    if pandigital?(a.to_s + b.to_s + c.to_s)
      matches << c 
      puts c
      break   # only want to count each number once. break to avoid finding another match
    end
  end
end

puts matches.inspect
puts matches.inject {|memo, num| memo += num}
  