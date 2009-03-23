# BBBWW
# 
# (bbbww), (b,bbww), (b,b,bww), (b,b,b,ww), (b,b,b,w,w), (bb,b,w,w), (bbb,w,w), (bbbw,w), (b,b,bw,w), (b,bbw,w), (bb,bww), 

# NOT FINISHED!

@mutations = []

def combinations(s)
  1.upto(s.size-1) do |i|
    s1 = s.clone.insert(i, ",")
    unless @mutations.include? s1
      @mutations << s1
      # combinations(s1)
    end
  end
end

s = "bbbw"
combinations(s)

puts @mutations.inspect
