require 'rubygems'
require 'permutation'

perm = Permutation.for("0123456789")
mutations = perm.collect { |p| p.project }
# mutations = ["1406357289"]

sum = 0

mutations.each do |m|
  if (m[1,3].to_i % 2 == 0) && (m[2,3].to_i % 3 == 0) && (m[3,3].to_i % 5 == 0) && (m[4,3].to_i % 7 == 0) && (m[5,3].to_i % 11 == 0) && (m[6,3].to_i % 13 == 0) && (m[7,3].to_i % 17 == 0)
    puts m
    sum += m.to_i
  end
end

puts "Sum is..."
puts sum