# Finds the last_x_chars of a**b
# Runs in O(log n)
# If you want to find all the digits I recommend using
# Ruby's built in power method which is more effective
def Power(a, b, last_x_chars)
  if b < 0
    raise "B must be a positive integer or zero"
  end
  
  return 1 if b == 0
  return 0 if a == 0
  
  if (b%2 == 0)
    return Power(a*a, b/2, last_x_chars) % 10**last_x_chars
  elsif (b%2 == 1)
    return a*Power(a*a, b/2, last_x_chars) % 10**last_x_chars
  end
  
  return 0
end

class Fixnum
  def factorial
    (1..self).inject(1) { |product, i| product * i }
  end
end

def factorial y
  result = 1
  y.downto(1) do |x|
    result *= x
  end
  
  return result
end

def combinations(n, r)
  return (factorial(n))/(factorial(r)*factorial(n-r)).to_f
end

# Permutations without repetitions
# When the order matters and each object can be chosen only once
def permutations(n, r)
  factorial(n)/(factorial(n-r)).to_f
end