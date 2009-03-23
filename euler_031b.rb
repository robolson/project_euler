# only works for amounts 1..200
def possibilities(amount)
  possibles = 0

  possibles += 1 if amount == 200

  # check for highest coin and progress downwards
  0.step(amount, 100) do |oneh|
    oneh.step(amount, 50) do |fifty|
      fifty.step(amount, 20) do |twenty|
        twenty.step(amount, 10) do |ten|
          ten.step(amount, 5) do |five|
            five.step(amount, 2) do |two|
              possibles += 1
            end
          end
        end
      end
    end
  end
  return possibles
end

puts possibilities(200)
