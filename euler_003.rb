def primes(up_to)
  prev = []
  (2..up_to).select do |x|
    max_p = Math.sqrt(x).truncate
    if !prev.find { |y| y <= max_p ? x % y == 0 : break }
      prev << x
    end
  end
end

n = 317584931803
factors = []
i = 1
while i*i < n       # for some reason i*i works here
  factors << i if n % i == 0
  i += 1
end

primes = primes(factors.last)
remaining = factors.select {|f| primes.include?(f)}
puts remaining.last
