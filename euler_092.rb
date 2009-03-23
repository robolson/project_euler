# A number chain is created by continuously adding the square of the digits in a number to form a new number until it has been seen before.
# 
# For example,
# 
# 44 -> 32 -> 13 -> 10 -> 1 -> 1
# 85 -> 89 -> 145 -> 42 -> 20 -> 4 -> 16 -> 37 -> 58 -> 89
# 
# Therefore any chain that arrives at 1 or 89 will become stuck in an endless loop. What is most amazing is that EVERY starting number will eventually arrive at 1 or 89.
# 
# How many starting numbers below ten million will arrive at 89?

require 'rubygems'
require 'activesupport'

class Fixnum
  def square_of_digits
    sum = 0
    self.to_s.each_char {|c| sum += c.to_i**2}
    sum
  end
end

count = 0

1.upto(10_000_000) do |n|
  last = n
  while last != 1 and last != 89
    last = last.square_of_digits
  end
  count += 1 if last == 89
end

puts count