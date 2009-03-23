# We shall define a square lamina to be a square outline with a square "hole" so that the shape possesses vertical and horizontal symmetry. For example, using exactly thirty-two square tiles we can form two different square laminae:
# 
# With one-hundred tiles, and not necessarily using all of the tiles at one time, it is possible to form forty-one different square laminae.
# 
# Using up to one million tiles how many different square laminae can be formed?
square_laminae = 0

tiles = 10 ** 5
x = (tiles / 4) + 1

3.upto(x) do |y|
  pow_y = y**2
  start = (y % 2 == 0) ? 2 : 1
  
  start.step(y-1, 2) do |z|
    num = pow_y - z*z
    if num <= tiles
      square_laminae += 1
    end
  end
end

puts square_laminae
