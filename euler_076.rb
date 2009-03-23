# It is possible to write five as a sum in exactly six different ways:
# 
# 4 + 1
# 3 + 2
# 3 + 1 + 1
# 2 + 2 + 1
# 2 + 1 + 1 + 1
# 1 + 1 + 1 + 1 + 1
# 
# How many different ways can one hundred be written as a sum of at least two positive integers?
# 
# Note: This code was copied from problem31.rb. The algorithm is the same for this problem (when does recursively),
# the coins array is all that needs to be changed.

@coins = (1...100).to_a

def p(amount, high_coin=@coins.max+1)
  valid_coins = @coins.select {|c| c < high_coin and c <= amount}.sort
  pos = 0

  if amount == 0
    pos += 1
  else
    until valid_coins.size == 0
      n_coin = valid_coins.pop
      if n_coin == 1
        pos += 1
      elsif n_coin == 2   # speed optimization but not necessary to get right answer
        pos += amount/n_coin
      else
        (amount/n_coin).times do |t|
          pos += p(amount-n_coin*(t+1), n_coin)
        end
      end
    end
  end
  
  return pos
end

puts p(100)