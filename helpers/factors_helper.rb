require 'mathn'

class Fixnum
  def count_factors
    self.prime_division.inject(1) {|memo, obj| memo *= obj[1] + 1 }
  end
end