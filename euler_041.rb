# We shall say that an n-digit number is pandigital if it makes use of all the digits 1 to n exactly once. For example, 2143 is a 4-digit pandigital and is also prime.
# 
# What is the largest n-digit pandigital prime that exists?

# Terribly innefficient solution. I solved this by generating all the primes up to 10**9 which really sucked.
# A better way would have been to realize that only 4 digit and 7 digit numbers can be prime. Thus check
# all the 7 digit permutations of the numbers 1-7 to see if they are prime.

class String
  def pandigital?
    chars = self.split('').sort
    self.length.times do |i|
      if chars[i] != i+1
        return false
      end
    end
    return true   # if nothing has returned false yet then it is pandigital; return true
  end
end

def primes(up_to)
  prev = []
  (2..up_to).select do |x|
    max_p = Math.sqrt(x).truncate
    if !prev.find { |y| y <= max_p ? x % y == 0 : break }
      prev << x
    end
  end
end


plist = primes(987654321)
plist.reverse!

plist.each do |p|
  if p.to_s.pandigital?
    puts p
    break
  end
end
