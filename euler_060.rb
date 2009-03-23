# The primes 3, 7, 109, and 673, are quite remarkable. By taking any two primes and concatenating them in any order the result will always be prime. For example, taking 7 and 109, both 7109 and 1097 are prime. The sum of these four primes, 792, represents the lowest sum for a set of four primes with this property.
# 
# Find the lowest sum for a set of five primes for which any two primes concatenate to produce another prime.

require 'helpers/prime_helper'

def concat int1, int2
  (int1.to_s + int2.to_s).to_i
end

primes_list = gen_primes(10000)

4.upto(primes_list.size-1) do |i|     # 121 is the array index of 673, the first 4 sequence prime for which this works
  puts "i=#{i}"
  a = primes_list[i]
  3.upto(i-1) do |j|
    b = primes_list[j]
    if concat(a, b).prime? and concat(b, a).prime?
      2.upto(j-1) do |k|
        c = primes_list[k]
        if concat(a, c).prime? and concat(c, a).prime? and concat(b, c).prime? and concat(c, b).prime?
          1.upto(k-1) do |l|
            d = primes_list[l]
            if concat(a, d).prime? and concat(d, a).prime? and concat(b, d).prime? and concat(d, b).prime? and concat(c, d).prime? and concat(d, c).prime?
              0.upto(l-1) do |m|
                e = primes_list[m]
                if concat(a, e).prime? and concat(e, a).prime? and concat(b, e).prime? and concat(e, b).prime? and concat(c, e).prime? and concat(e, c).prime? and concat(d, e).prime? and concat(e, d).prime?
                  puts "Winner!"
                  puts "#{a}, #{b}, #{c}, #{d}, #{e}"
                  puts (a + b + c + d + e)
                  exit
                end
              end
            end
          end
        end
      end
    end
  end
end
          