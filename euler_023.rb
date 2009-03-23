# A perfect number is a number for which the sum of its proper divisors is exactly equal to the number. For example, the sum of the proper divisors of 28 would be 1 + 2 + 4 + 7 + 14 = 28, which means that 28 is a perfect number.
# 
# A number whose proper divisors are less than the number is called deficient and a number whose proper divisors exceed the number is called abundant.
# 
# As 12 is the smallest abundant number, 1 + 2 + 3 + 4 + 6 = 16, the smallest number that can be written as the sum of two abundant numbers is 24. By mathematical analysis, it can be shown that all integers greater than 28123 can be written as the sum of two abundant numbers. However, this upper limit cannot be reduced any further by analysis even though it is known that the greatest number that cannot be expressed as the sum of two abundant numbers is less than this limit.
# 
# Find the sum of all the positive integers which cannot be written as the sum of two abundant numbers.

# every integer greater than 20161 can be written as the sum of two abundant numbers. (true?)

# require 'mathn'

MAX = 20161
i = 1
Signal.trap(18) { puts i }

class Integer
  def sum_factors
    # sum = 0
    # pf = Hash[*self.prime_division.flatten]
    # pf.each_value {|v| sum += v + 1}
    sum = 1
    
    2.upto(self/2) do |i|
      if self % i == 0
        sum += i
      end
    end
    # 
    # 2.upto(Math.sqrt(self).floor) do |i|
    #   if self % i == 0
    #     sum += (i + (self / i))
    #   end
    # end
    sum
  end
  
  def abundant?
    self.sum_factors > self
  end
end

def find_all_abundents
  abns = []
  1.upto(MAX) {|i| abns << i if i.abundant? }
  abns
end

abundents = find_all_abundents
total = 0

1.upto(MAX) do |i|
  sum_of_abundents = false
  
  abundents.each do |a|
    break if a > i  # abundent is larger than number; give up at this point and go on to next number
    
    if abundents.include?(i-a)
      sum_of_abundents = true
      break
    end
  end

  total += i if not sum_of_abundents
end
    
puts total    
    
