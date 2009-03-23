# Problem 15

size = 20
grid = Array.new

(size+1).times {|i| grid << []}

# fill in 1's for the edges
(size).times {|r| grid[r][grid.size-1] = 1 }
(size+1).times {|c| grid[size] << 1 }

(grid.size).times do |c|
	(grid[c].size).times do |r|
		next if grid[size-c][size-r] == 1

		grid[size-c][size-r] = grid[size-c+1][size-r] + grid[size-c][size-r+1]
	end
end

#puts grid.inspect
puts grid[0][0]
