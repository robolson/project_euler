# n! means n x (n - 1)  ...  3 x 2 x 1
# 
# Find the sum of the digits in the number 100!

# ---------------------------------------#
### How a normal person would solve it ###
# product = (1..100).inject {|memo1, i| memo1 *= i}
# 
# s_array = product.to_s.split('')
# digits_sum = s_array.inject(0) {|memo, obj| memo += obj.to_i}
# puts digits_sum
# ---------------------------------------#

### The Amazing 1 Liner! ###
puts (1..100).inject{|memo1, i| memo1 *= i}.to_s.split('').inject(0) {|memo2, j| memo2 += j.to_i}


