N = ARGV[0].to_i

def run(n)
  t = 0
  i = 0
  while i < n
    t = (t + i * i % 7 + i) % 1000003
    i += 1
  end
  t
end

puts run(N)
