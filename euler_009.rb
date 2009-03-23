# A Pythagorean triplet is a set of three natural numbers, abc, for which,
# a² + b² = c²
# 
# For example, 3² + 4² = 9 + 16 = 25 = 5².
# 
# There exists exactly one Pythagorean triplet for which a + b + c = 1000.
# Find the product abc.

1.upto(1000) do |a|
  1.upto(1000) do |b|
    c = 1000 - (b + a)
    if (a**2 + b**2 == c**2)
      puts "#{a} * #{b} * #{c} = #{a*b*c}"
      exit
    end
  end
end