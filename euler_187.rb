require 'mathn'

total = 0
1.upto(10**8) do |n|
	pd = n.prime_division
	if((pd.size == 2 && pd[0][1] == 1 && pd[1][1] == 1) || (pd.size == 1 && pd[0][1] == 2))
		total += 1
	end
end

puts total	
