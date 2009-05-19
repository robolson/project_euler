# The proper divisors of a number are all the divisors excluding the number itself. For example, the proper divisors of 28 are 1, 2, 4, 7, and 14. As the sum of these divisors is equal to 28, we call it a perfect number.
# 
# Interestingly the sum of the proper divisors of 220 is 284 and the sum of the proper divisors of 284 is 220, forming a chain of two numbers. For this reason, 220 and 284 are called an amicable pair.
# 
# Perhaps less well known are longer chains. For example, starting with 12496, we form an amicable chain of five numbers:
# 
# 12496 => 14288 => 15472 => 14536 => 14264 => (=> 12496 => ...)
# 
# Find the smallest member of the longest amicable chain with no element exceeding one million.

# Calculate the sum of the proper divisors for each number and store in a hash

require 'rubygems'
require 'inline'

HIGHEST_NUM = 1000000


# def get_factor_sums(upperbound)
#   factorsums = Hash.new
#   
#   1.upto(upperbound) do |n|
#     sum = 1
# 
#     # sum all the factors of n
#     2.upto(Math.sqrt(n).floor) do |i|
#       if n % i == 0
#         sum += (i + (n / i))
#       end
#     end
#   
#     factorsums[n] = sum
#   end
#   factorsums
# end


class << self
  inline do |builder|
    builder.c "
      int process_magic(int i) {

        int j,k,l = 1;

        for (j = i / 2, k = 0 ; j > 1; j--)
          if (! (i % j)) l += j;
            return l;
      }
      "
  end
end

# Uses the C code
def get_factor_sums(upperbound)
  factorsums = Hash.new
  
  1.upto(upperbound) do |n|
    factorsums[n] = process_magic(n)
  end
  factorsums
end

@master_factors = get_factor_sums(HIGHEST_NUM)
largest_chain = []

@master_factors.each do |k, v|
  chain = [k]
  
  # For every number attempt to follow its chain
  while true
    if v > HIGHEST_NUM || k == 1  # Test for invalid chains
      chain = []  # blank the chain so it does not get considered for longest chain
      break
    end
    
    if chain.include?(v) 
      chain << v
      break
    end
    
    k = v
    v = @master_factors[k]
    chain << k
  end
  
  if chain.size > largest_chain.size && chain[0] == chain.last
    largest_chain = chain
  end
end

puts largest_chain.inspect
largest_chain.sort!
puts "Smallest number is #{largest_chain[0]}"
