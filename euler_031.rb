# In England the currency is made up of pound, £, and pence, p, and there are eight coins in general circulation:
# 
#     1p, 2p, 5p, 10p, 20p, 50p, £1 (100p) and £2 (200p).
# 
# It is possible to make £2 in the following way:
# 
#     1x£1 + 1x50p + 2x20p + 1x5p + 1x2p + 3x1p
# 
# How many different ways can £2 be made using any number of coins?
# 
# NOTE: I also wrote an non-recursive version of this program in problem31b.rb

@coins = [1, 2, 5, 10, 20, 50, 100, 200]
# @coins = [1, 5, 10, 25, 50]   # US Currency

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
          #puts "p(#{amount-n_coin*(t+1)}, #{n_coin})"
        end
      end
    end
  end
  
  return pos
end

puts p(200)
