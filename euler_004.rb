# A palindromic number reads the same both ways. The largest palindrome made from the product of two 2-digit numbers is 9009 = 91  99.
# 
# Find the largest palindrome made from the product of two 3-digit numbers.

nums = (1...1000).to_a
nums.reverse!
largest = 0

nums.each do |a|
  nums.each do |b|
    prod = (a * b).to_s
    largest = prod.to_i if prod.to_i > largest && prod == prod.reverse
  end
end
puts largest