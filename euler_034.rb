# 145 is a curious number, as 1! + 4! + 5! = 1 + 24 + 120 = 145.
# 
# Find the sum of all numbers which are equal to the sum of the factorial of their digits.
# 
# Note: as 1! = 1 and 2! = 2 are not sums they are not included.

n = 0
Signal.trap(18) { puts n }

def factorial(n)
  f = 1
  n.downto(2) { |x| f *= x }
  f
end

factorials = Hash.new
10.times do |x|
  factorials[x] = factorial(x)
end

puts factorials.inspect
matches = []

3.upto(50000) do |n|
  sum = 0
  n.to_s.split('').each {|d| sum += factorials[d.to_i]}
  matches << n if sum == n
end

puts matches.inspect
puts matches.inject {|memo, num| memo += num}