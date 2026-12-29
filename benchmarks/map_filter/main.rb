N = ARGV[0].to_i

def run(rounds)
  total = 0
  data = (0...1000).to_a
  rounds.times do |r|
    squares = data.map { |x| x * x + r }
    evens = squares.select { |x| x % 2 == 0 }
    halves = evens.map { |x| x / 2 }
    total = (total + halves.sum) % 1000000007
  end
  total
end

puts run(N)
