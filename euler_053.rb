require 'helpers/math_helper'

matches = 0

1.upto(100) do |n|
  1.upto(n) do |r|
    if combinations(n, r) > 1000000
      matches += 1
    end
  end
end

puts matches
