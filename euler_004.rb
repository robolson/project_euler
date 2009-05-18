# A palindromic number reads the same both ways. The largest palindrome made from the product of two 2-digit numbers is 9009 = 91  99.
# 
# Find the largest palindrome made from the product of two 3-digit numbers.

largest = 0

999.downto(100) do |a|
  999.downto(a) do |b|
    prod = a * b
    if prod <= largest
      break
    elsif prod.to_s == prod.to_s.reverse
      largest = prod
    end
  end
end
puts largest