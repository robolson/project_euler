# If the numbers 1 to 5 are written out in words: one, two, three, four, five; there are 3 + 3 + 5 + 4 + 4 = 19 letters used in total.
# 
# If all the numbers from 1 to 1000 (one thousand) inclusive were written out in words, how many letters would be used?
# NOTE: Do not count spaces or hyphens. For example, 342 (three hundred and forty-two) contains 23 letters and 115 (one hundred and fifteen) contains 20 letters.

@singles = {0 => "", 1 => "one", 2 => "two", 3 => "three", 4 => "four", 5 => "five", 6 => "six", 7 => "seven", 8 => "eight", 9 => "nine", 10 => "ten", 11 => "eleven", 12 => "twelve", 13 => "thirteen", 14 => "fourteen", 15 => "fifteen", 16 => "sixteen", 17 => "seventeen", 18 => "eighteen", 19 => "nineteen", 20 => "twenty"}
@tens = {0 => "", 1 => "ten", 2 => "twenty", 3 => "thirty", 4 => "forty", 5 => "fifty", 6 => "sixty", 7 => "seventy", 8 => "eighty", 9 => "ninety"}

# if less than twenty grab from singles hash
# if between 20 and 99 grab first word from tens hash and add the second digit from the singles
# if greater than or equal to 100 grab first letter from singles, add "hundred and" then do the second two digits same way as < 100
# if equal to 1000 use. "one thousand"

def less_than_20 num
  @singles[num]
end

def between_20_and_99 num
  s = num.to_s
  if num < 20
    less_than_20(num)
  else
    @tens[s[0,1].to_i] + less_than_20(s[1,1].to_i)
  end
end

def between_100_and_1000 num
  s = num.to_s
  if num == 100
    "onehundred"
  elsif num == 1000
    "onethousand"
  elsif num % 100 == 0
    @singles[s[0,1].to_i] + "hundred"
  else
    @singles[s[0,1].to_i] + "hundredand" + between_20_and_99(s[1,2].to_i)
  end
end

def get_word_representation num
  if num < 20
    less_than_20(num)
  elsif num < 100
    between_20_and_99(num)
  else
    between_100_and_1000(num)
  end
end

result = ""
1.upto(1000) {|x| result += get_word_representation(x)}
puts result.length
