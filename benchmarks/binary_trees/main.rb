N = ARGV[0].to_i

def make(depth)
  return [nil, nil] if depth == 0
  [make(depth - 1), make(depth - 1)]
end

def check(node)
  left, right = node
  return 1 if left.nil?
  1 + check(left) + check(right)
end

def run(n)
  long_lived = make(n)
  out = []
  4.step(n, 2) do |d|
    iters = 1 << (n - d + 4)
    total = 0
    iters.times { total += check(make(d)) }
    out << "#{iters} #{d} #{total}"
  end
  out << "long #{check(long_lived)}"
  out.join("\n")
end

puts run(N)
