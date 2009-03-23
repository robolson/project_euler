require 'helpers/factors_helper'

@@counter = 0
@@current_triangle = 0
def next_triange
  @@current_triangle += (@@counter += 1)
end

puts @@counter until next_triange.count_factors > 500
  
puts @@current_triangle

