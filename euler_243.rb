#!/usr/bin/env ruby
# INCOMPLETE: Program runs for hours without finding a solution
require 'mathn'

def resilience denominator
  deno1 = (denominator-1).to_f

  res = (1...denominator).inject do |count, n|
    if denominator.gcd(n) == 1
      count += 1
      break count if (count/deno1) > @goal
    end
    count
  end

  return(res/deno1) rescue 1
end

@goal = 15499/94744.0
i = 94744
until resilience(i) < @goal || i == 1
  i -= 1
  puts i if i % 5000 == 0
end
  
puts "Found Answer!: #{i}"
