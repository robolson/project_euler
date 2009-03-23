def find_primes(up_to)
  prev = []
  (2..up_to).select do |x|
    max_p = Math.sqrt(x).truncate
    if !prev.find { |y| y <= max_p ? x % y == 0 : break }
      prev << x
    end
  end
end

primes = find_primes(9999)
primes.reject! {|p| p < 1000}

# for each prime, calculate its digits hash and put it in a bucket
phash = Hash.new()

primes.each do |p|
  digits = p.to_s.split(//).sort.join
  phash[digits] = phash[digits].nil? ? [p] : phash[digits].push(p)
end

phash.reject! {|k,v| v.size < 3}

phash.each do |k, v|
  (v.size-1).times do |i|
    (i+1).upto(v.size-1) do |j|
      if v.include?(v[j] + (v[j] - v[i]).abs)
        puts "#{v[i]}#{v[j]}#{v[j] + (v[j] - v[i]).abs}"
      end
    end
  end
end