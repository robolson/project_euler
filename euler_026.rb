# Find the value of d  1000 for which 1/d contains the longest recurring cycle in its decimal fraction part.

# Alternative solution
#
# max,num=0,0
# 1.upto(999) do |i|
# len=/(\w+?)\1/.match(((10**2000)/i).to_s)[1].length
# max,num=len,i if len > max
# end
# puts num
# puts max


maxn = 0
maxlen = 0
2.upto(1000) do |n|
  rest = 1
  n.times do |i|
    rest = (rest*10) % n
  end
  r0 = rest
  len = 0
  begin
    rest = (rest*10)%n
    len += 1
  end while (rest != r0)
  if len > maxlen
    maxn = n
    maxlen = len
  end
end
puts "#{maxn} with a repeating sequence of #{maxlen} digits"
  