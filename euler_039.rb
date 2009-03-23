#!/usr/bin/ruby

# Euler Problem 39
#
# To find the angles of a triangle if one knows the three sides
# This works as long as C is always the longest side
# angle = arccos((a**2 + b**2 - c**2)/2ab)

require 'mathn'


def lawOfCosines a, b, c
	Math.acos((a**2 + b**2 - c**2)/(2*a*b))
end

def convertToDegrees rad
	rad*(180/Math::PI)
end


UpperBound = 999 
rightAngle = Math::PI/2.0
#rightAngle = 90.0
solutionsCount = Hash.new(0)	# counts start at 0

# Go through all possible right angle combinations for perimeter < 1000
10.upto(UpperBound) do |p|
	1.upto(p-2) do |a|
		a.upto(p-1) do |b|
			c = p - (a + b)
			next if c**2 != (a**2 + b**2)
			angle = lawOfCosines(a, b, c)
			#angle = convertToDegrees(lawOfCosines(a, b, c))
			if angle == rightAngle
				solutionsCount[p] += 1
			end
		end
	end
	puts "#{p}: #{solutionsCount[p]}"
end

# print which p had the max number of solutions
puts solutionsCount.inspect
puts solutionsCount.sort {|a,b| b[1] <=> a[1]}.shift.inspect
