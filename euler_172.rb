# This is the brute force solution. This will effectively never ever finish
# start       = 100000000000
# upperbound  = 999999999999
# winners = Array.new
# x = 0
# 
# Signal.trap(18) { puts x }
# 
# start.upto(upperbound) do |x|
#   s = x.to_s
#   
#   next if s.count("0") > 3 || s.count("1") > 3 || s.count("2") > 3 || s.count("3") > 3 || s.count("4") > 3 || s.count("5") > 3 || s.count("6") > 3 || s.count("7") > 3 || s.count("8") > 3 || s.count("9") > 3
#   
#   winners << x
# end
# 
# puts winners.size




# How many 18-digit numbers n (without leading zeros) are there such that no digit occurs more than three times in n?

def factorial(n)
  f = 1
  n.downto(2) { |x| f *= x }
  f
end

# C(n,r) = n!/(r!(n-r)!)
def c(n, r)
  factorial(n) / (factorial(r) * factorial(n-r))
end

result = 0
result += c(10, 6) / (factorial(3)**6).to_f
result += c(10, 5) * c(5, 1) * c(4, 1) / (factorial(3)**5 * (2**1)).to_f
result += c(10, 5) * c(5, 3) / (factorial(3)**5).to_f
result += c(10, 4) * c(6, 3) / (factorial(3)**4 * (2**3)).to_f
result += c(10, 4) * c(6, 2) * c(4, 2) / (factorial(3)**4 * (2**2)).to_f
result += c(10, 4) * c(6, 1) * c(5, 4) / (factorial(3)**4 * (2**1)).to_f
result += c(10, 4) * c(6, 6) / (factorial(3)**4).to_f
result += c(10, 3) * c(7, 4) * c(3, 1) / (factorial(3)**3 * (2**4)).to_f
result += c(10, 3) * c(7, 3) * c(4, 3) / (factorial(3)**3 * (2**3)).to_f
result += c(10, 3) * c(7, 2) * c(5, 5) / (factorial(3)**3 * (2**2)).to_f
result += c(10, 2) * c(8, 6) / (factorial(3)**2 * (2**6)).to_f
result += c(10, 2) * c(8, 5) * c(3, 2) / (factorial(3)**2 * (2**5)).to_f
result += c(10, 2) * c(8, 4) * c(4, 4) / (factorial(3)**2 * (2**4)).to_f
result += c(10, 1) * c(9, 7) * c(2, 1) / (factorial(3)**1 * (2**7)).to_f
result += c(10, 1) * c(9, 6) * c(3, 3) / (factorial(3)**1 * (2**6)).to_f
result += c(10, 8) * c(2, 2) / (2**8).to_f
result += c(10, 9) / (2**9).to_f

result *= factorial(18)  # 18 digits
result *= 0.9 # do not count the ones with leading 0's
result = result.to_i  # get rid of scientific notation

puts result





