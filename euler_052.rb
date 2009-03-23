# It can be seen that the number, 125874, and its double, 251748, contain exactly the same digits, but in a different order.
# 
# Find the smallest positive integer, x, such that 2x, 3x, 4x, 5x, and 6x, contain the same digits.

class Fixnum
  def digit_hash
    self.to_s.split(//).sort.join
  end
end

multiplicants = (2..6).to_a
pow = 1
i = 1

loop do  
  h1 = i.digit_hash
  if multiplicants.all? { |m| (i*m).digit_hash == h1 }
    puts i
    break
  end
  
  # Any numbers greater than 10**nextpow/6 will not work so we can safely skip them.
  if (10**pow)/6 < i
    i = 10**pow
    pow += 1
  end
  
  i += 1
end
