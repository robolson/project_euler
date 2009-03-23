# Let d(n) be defined as the sum of proper divisors of n (numbers less than n which divide evenly into n).
# If d(a) = b and d(b) = a, where a != b, then a and b are an amicable pair and each of a and b are called amicable numbers.
# 
# For example, the proper divisors of 220 are 1, 2, 4, 5, 10, 11, 20, 22, 44, 55 and 110; therefore d(220) = 284. The proper divisors of 284 are 1, 2, 4, 71 and 142; so d(284) = 220.
# 
# Evaluate the sum of all the amicable numbers under 10000.

  
master_factors = Hash.new

1.upto(9999) do |n|
  # find all the factors of n
  sum = 0
  # factors = []

  1.upto(n-1) do |i|
    # factors << i if n % i == 0
    sum += i if n % i == 0
  end
  
  master_factors[n] = sum
end

an = Array.new
master_factors.each do |k, v|
  if k == master_factors[v] && v != master_factors[v]
    an << k
  end
end

sum = an.inject(0) {|memo, obj| memo += obj}
puts sum





  