# TOO SLOW: Never found the solution

def remove_tailing_zeros(num)
  while (num % 10 == 0)
    num /= 10
  end
  num
end

def custom_factorial y
  result = 1
  n = 0
  while (n != y)
    n += 1
    result *= n
    result = remove_tailing_zeros(result)
  end
  result
end

TARGET = 1_000_000_000_000
fact_str = custom_factorial(TARGET).to_s
# c = -1
# while (fact_str[c, 1] == '0')
#   c -= 1
# end

# puts fact_str[c-4, 5]
puts fact_str[-5, 5]
