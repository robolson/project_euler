# An irrational decimal fraction is created by concatenating the positive integers:
# 
# 0.123456789101112131415161718192021...
# 
# It can be seen that the 12th digit of the fractional part is 1.
# 
# If d(n) represents the nth digit of the fractional part, find the value of the following expression.
# 
# d(1) x d(10) x d(100) x d(1000) x d(10000) x d(100000) x d(1000000)


irrational = ""
dig = 0
irrational << (dig += 1).to_s while irrational.size < 1_000_000

pows_of_ten = (0..6).map {|d| 10**d}

product = pows_of_ten.inject(1) do |p, i|
  p * irrational[i-1,1].to_i
end

puts product