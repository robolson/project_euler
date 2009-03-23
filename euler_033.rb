# The fraction 49/98 is a curious fraction, as an inexperienced mathematician in attempting to simplify it may incorrectly believe that 49/98 = 4/8, which is correct, is obtained by cancelling the 9s.
# 
# We shall consider fractions like, 30/50 = 3/5, to be trivial examples.
# 
# There are exactly four non-trivial examples of this type of fraction, less than one in value, and containing two digits in the numerator and denominator.
# 
# If the product of these four fractions is given in its lowest common terms, find the value of the denominator.

# I solved this problem by looking at output but never went back and fixed the code to just prime the four fractions
# Answer: 16/64  19/95  49/98  26/65

require 'mathn'

# first generate all the fractions
10.upto(99) do |d|
  10.upto(d) do |n|
    expected = n.to_s[0,1].to_i/d.to_s[1,1].to_i
    actual = n/d
    # if d.to_s[0,1] == n.to_s[1,1] and n.gcdlcm(d) == [n, d] and n/d != 1
    #   puts "#{n}/#{d}:\t #{n/d}"
    # end
    # 
    
    # if d.to_s[0,1] == n.to_s[1,1] and n.lcm(d) > d and n/d != 1 and (n/d).to_s != "#{n}/#{d}"
    #   puts "#{n}/#{d}:\t #{n/d}"
    # end
    
    # next if d % 10 == 0
    # expected = "#{n.to_s[0,1]}/#{d.to_s[1,1]}"
    # actual = (n.to_s[0,1].to_i/d.to_s[1,1].to_i).to_s
    # 
    # if n.to_s[1,1] == d.to_s[0,1] and expected != actual
    #   puts "#{n}/#{d}:\t #{n/d}"
    # end
    
    
    # if n.lcm(d) == d and n.gcd(d) == n and n/d != 1 and (n.to_s[1,1] == d.to_s[0,1] || n.to_s[0,1] == d.to_s[1,1])
    #   puts "#{n}/#{d}:\t #{n/d}"
    # end
  end
end