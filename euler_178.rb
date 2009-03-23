# Consider the number 45656.
# It can be seen that each pair of consecutive digits of 45656 has a difference of one.
# A number for which every pair of consecutive digits has a difference of one is called a step number.
# A pandigital number contains every decimal digit from 0 to 9 at least once.
# How many pandigital step numbers less than 10^40 are there?
 
# 10^9:  2? 1 because zero can't start the number
# 10^10: 
 
class String
  @@digits = (0..9).map {|d| d.to_s}
  
  def big_pandigital?
    @@digits.all? { |d| self.include?(d) }
  end
end

# def step_numbers_parent num_str
#   @count = 0
#   step_numbers(num_str)
#   puts "#{num_str}: #{@count}\n"
# end

def step_numbers num_str
  return if num_str.length == @limit  # 10**40 has 41 digits
  
  if num_str.big_pandigital?
    @count += 1
  end
  
  last_d = num_str[-1,1].to_i
  
  # add lower
  if last_d != 0
    step_numbers(num_str + (last_d - 1).to_s)
  end
  # add upper
  if last_d != 9
    step_numbers(num_str + (last_d + 1).to_s)
  end
end

@limit = (10**40).to_s.length
starting_digits = (1..9).map {|d| d.to_s}
@count = 0

thread1 = Thread.new do
  while !starting_digits.empty?
    sd = starting_digits.shift
    step_numbers(sd)
    # p1 = fork { step_numbers_parent(sd) }
    # Process.wait(p1)
    puts "Finished #{sd}'s from thread 1\n"
  end
end

thread2 = Thread.new do
  while !starting_digits.empty?
    sd = starting_digits.shift
    step_numbers(sd)
    # p2 = fork { step_numbers_parent(sd) }
    # Process.wait(p2)
    puts "Finished #{sd}'s from thread 2\n"
  end
end

# don't exit until the threads finish
thread1.join
thread2.join

puts @count