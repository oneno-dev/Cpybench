N = ARGV[0].to_i

def make_adder(k)
  ->(x) { x + k }
end

def compose(f, g)
  ->(x) { f.call(g.call(x)) }
end

def run(n)
  t = 0
  n.times do |i|
    f = compose(make_adder(i % 10), make_adder(1))
    t = (t + f.call(i)) % 1000000007
  end
  t
end

puts run(N)
