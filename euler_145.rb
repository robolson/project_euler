# Some positive integers n have the property that the sum [ n + reverse(n) ] consists entirely of odd (decimal) digits. For instance, 36 + 63 = 99 and 409 + 904 = 1313. We will call such numbers reversible; so 36, 63, 409, and 904 are reversible. Leading zeroes are not allowed in either n or reverse(n).
# 
# There are 120 reversible numbers below one-thousand.
# 
# How many reversible numbers are there below one-billion (10^9)?

# OBSERVATION: No 5 digit or 9 digit numbers are reversable so those can be safely skipped

Upper_Bound = 1000
total = 0

1.upto(Upper_Bound) do |i|
  next if i % 10 == 0
  # s1 = i.to_s
  # s2 = i.to_s.reverse
  # next if s2.match(/^0/)
  
  sum = i + i.to_s.reverse.to_i
  sum_s = sum.to_s
  if sum_s.match(/[0,2,4,6,8]/).nil?
    total += 1
  end
end

puts total  