#!/usr/bin/ruby

# Find the pair of pentagonal numbers, P(j) and P(k), for which their sum and difference is pentagonal and D = |P(k) - P(j)| is minimised; what is the value of D?
#
# Formula for finding pentagonal numbers is P(n) = n(3n-1)/2.

require 'mathn'

class Pentagonal
	def initialize
		@curr = 0
	end

	def next
		@curr = @curr.next
		
		return (@curr*(3*@curr-1))/2
	end
end

class Fixnum
	def pentagonal?
		(Math.sqrt(1/36 + (2/3)*self) + 1/6).integer?
	end
end


def gen_pentagonals(this_many)
	pent = Pentagonal.new
	pents = Array.new
	this_many.times do |i|
		pents << pent.next 
	end
	return pents
end


pent = Pentagonal.new
pentagonals = Array.new

while true
	p = pent.next

	pentagonals.each do |n|
		if (p-n).pentagonal? and (p+n).pentagonal?
			puts "pk: #{p}"
			puts "pj: #{n}"
			puts "D: #{(p-n).abs}"
			exit
		end
	end

	pentagonals << p
end
