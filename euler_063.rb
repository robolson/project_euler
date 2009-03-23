# The 5-digit number, 16807=7^5, is also a fifth power. Similarly, the 9-digit number, 134217728=8^9, is a ninth power.
# 
# How many n-digit positive integers exist which are also an nth power?

# matches = []
count = 0
1.upto(50) do |num|
  1.upto(50) do |exp|
    a = num ** exp
    if a.to_s.length == exp
      # matches << [num, exp]
      count += 1
    end
  end
end

# puts matches.inspect
puts count
  