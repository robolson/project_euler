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

def gen_primes(up_to)
  prev = []
  (2..up_to).select do |x|
    max_p = Math.sqrt(x).truncate
    if !prev.find { |y| y <= max_p ? x % y == 0 : break }
      prev << x
    end
  end
end