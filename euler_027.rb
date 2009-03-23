# Find the product of the coefficients, a and b, for the quadratic expression that produces the maximum number of primes for consecutive values of n, starting with n = 0.

# Formula is: n^2 + a*n + b

require 'mathn'


class Fixnum
	def prime?
		max = Math.sqrt(self).ceil
		max -= 1 if max % 2 == 0
		pgen = Prime.new
		pgen.each do |factor|
			return false if self % factor == 0
			return true if factor > max
		end
	end
end

amax = 1000
bmax = 1000
answer = {:a => 0, :b => 0, :n => 0}

-999.upto(999) do |a|
  -999.upto(999) do |b|
    n = -1  # the first number should be 0 so start at -1
    begin
      n += 1
      r = n ** 2 + a * n + b
    end while r.abs.prime?
    
    if n > answer[:n]
      answer[:a] = a
      answer[:b] = b
      answer[:n] = n
    end
  end
end

puts answer.inspect
puts answer[:a] * answer[:b]