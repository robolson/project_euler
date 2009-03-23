# The following iterative sequence is defined for the set of positive integers:
# 
# n => n/2 (n is even)
# n => 3n + 1 (n is odd)
# 
# Using the rule above and starting with 13, we generate the following sequence:
# 13 => 40 => 20 => 10 => 5 => 16 => 8 => 4 => 2 => 1
# 
# It can be seen that this sequence (starting at 13 and finishing at 1) contains 10 terms. Although it has not been proved yet (Collatz Problem), it is thought that all starting numbers finish at 1.
# 
# Which starting number, under one million, produces the longest chain?
# 
# NOTE: Once the chain starts the terms are allowed to go above one million.

def even? num
  num % 2 == 0
end

winner = 0
largest_chain = 0

2.upto(999999) do |x|
  cur = x
  chain_count = 0
  until cur == 1
    if even?(cur)
      cur /= 2
    else
      cur = (3 * cur) + 1
    end
    chain_count += 1
  end
  
  if chain_count > largest_chain
    largest_chain = chain_count
    winner = x
  end
end

puts "Answer: #{winner} with a chain count of #{largest_chain}"