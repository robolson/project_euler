# The decimal number, 585 = 1001001001 (binary), is palindromic in both bases.
# 
# Find the sum of all numbers, less than one million, which are palindromic in base 10 and base 2.
# 
# (Please note that the palindromic number, in either base, may not include leading zeros.)

palindromics = []
1000000.times do |i|
  palindromics << i if i.to_s == i.to_s.reverse and sprintf("%b", i) == sprintf("%b", i).reverse
end

puts palindromics.inject(0) {|memo, num| memo += num}