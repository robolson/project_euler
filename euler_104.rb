# The Fibonacci sequence is defined by the recurrence relation:
# 
#     Fsub(n) = Fsub(n-1) + Fsub(n-2), where Fsub(1) = 1 and Fsub(2) = 1.
# 
# It turns out that Fsub(541), which contains 113 digits, is the first Fibonacci number for which the last nine digits are 1-9 pandigital (contain all the digits 1 to 9, but not necessarily in order). And Fsub(2749), which contains 575 digits, is the first Fibonacci number for which the first nine digits are 1-9 pandigital.
# 
# Given that Fsub(k) is the first Fibonacci number for which the first nine digits AND the last nine digits are 1-9 pandigital, find k.

class String
  def pandigital?
    chars = self.split('').sort
    self.length.times do |i|
      if chars[i].to_i != (i+1)
        return false
      end
    end
    return true   # if nothing has returned false yet then it is pandigital; return true
  end
end

@counter = 1    # starting at 2
@i = 0
@j = 1

def nextFib
  @i, @j = @j, @i + @j
  @counter += 1
  
  return @j
end

f = 0

1000000.times do |i|
  f = nextFib.to_s
  next if i < 200
  if f[0,9].pandigital? and f[-9,9].pandigital?
    puts @counter, f
    break
  end
end
