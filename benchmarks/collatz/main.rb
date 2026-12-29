N = ARGV[0].to_i

def run(n)
  best = 0
  best_k = 0
  (1...n).each do |k|
    x = k
    steps = 0
    while x != 1
      x = x.even? ? x / 2 : 3 * x + 1
      steps += 1
    end
    if steps > best
      best = steps
      best_k = k
    end
  end
  [best_k, best]
end

puts run(N).join(" ")
