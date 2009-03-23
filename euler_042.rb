# The nth term of the sequence of triangle numbers is given by, tn = ½n(n+1); so the first ten triangle numbers are:
# 
# 1, 3, 6, 10, 15, 21, 28, 36, 45, 55, ...
# 
# By converting each letter in a word to a number corresponding to its alphabetical position and adding these values we form a word value. For example, the word value for SKY is 19 + 11 + 25 = 55 = tsub10. If the word value is a triangle number then we shall call the word a triangle word.
# 
# Using words.txt, a 16K text file containing nearly two-thousand common English words, how many are triangle words?

def word_value word
  return (word.sum - (64 * word.size))
end

def triangle_word? word
  wv = word_value(word)
  (1..20).each do |i|
    wv -= i
    if wv == 0
      return true
    elsif wv < 0
      return false
    end
  end
  return false # should catch the negative first but this is here just in case
end

words_array = File.new("42input.txt").gets.gsub('"', '').split(',')

count = 0
words_array.each do |w|
  count += 1 if triangle_word?(w)
end
puts count 