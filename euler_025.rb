# The 12th term, Fsub(12), is the first term to contain three digits.
# 
# What is the first term in the Fibonacci sequence to contain 1000 digits?

i, j = 0, 1

2.upto(100000) do |counter|
  i, j = j, i + j
  
  if j.to_s.length >= 1000
    puts counter
    break
  end
end

