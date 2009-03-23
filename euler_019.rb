require 'date'    # for some reason it needs this line on osx

# The way I did it initially.
# d = Date.new(1901, 1, 6)  # start on a sunday
# endday = Date.new(2000, 12, 31)
# count = 0
# while d <= endday
#   d += 7
#   count += 1 if d.mday == 1 
# end
# puts count


# The faster way
count = 0
1901.upto(2000) do |y|
  1.upto(12) do |m|
    count += 1 if Date.new(y, m, 1).wday == 0
  end
end
puts count