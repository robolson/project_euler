# The cube, 41063625 (345^3), can be permuted to produce two other cubes: 56623104 (384^3) and 66430125 (405^3). In fact, 41063625 is the smallest cube which has exactly three permutations of its digits which are also cube.
# 
# Find the smallest cube for which exactly five permutations of its digits are cube.

noc = 5   # noc = number of cubes
cubes_hash = Hash.new(0)

number_str = ""
1.upto(10000) do |i|      # random high number
  number_str = (i ** 3).to_s.split(//).sort.join
  cubes_hash[number_str] += 1
  break if cubes_hash[number_str] == noc
end

1.upto(10000) do |j|
  if number_str == (j ** 3).to_s.split(//).sort.join
    puts "#{j}**3 = #{j**3}"
    break
  end
end
  

