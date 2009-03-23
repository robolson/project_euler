triangle = []
File.new("67input.txt").each do |line|  
  triangle << line.split(' ').map {|n| n.to_i}    # puts each line in an nested array and convert to int value
end

(triangle.length-2).downto(0) do |row|
  triangle[row].each_with_index do |val, i|
    triangle[row][i] += [triangle[row+1][i], triangle[row+1][i+1]].max
  end
end

puts triangle[0][0]
exit
