N = ARGV[0].to_i

def a(i, j)
  ij = i + j
  1.0 / (ij * (ij + 1) / 2 + i + 1)
end

def mul_av(n, v)
  Array.new(n) do |i|
    s = 0.0
    j = 0
    while j < n
      s += a(i, j) * v[j]
      j += 1
    end
    s
  end
end

def mul_atv(n, v)
  Array.new(n) do |i|
    s = 0.0
    j = 0
    while j < n
      s += a(j, i) * v[j]
      j += 1
    end
    s
  end
end

def run(n)
  u = Array.new(n, 1.0)
  v = u
  10.times do
    v = mul_atv(n, mul_av(n, u))
    u = mul_atv(n, mul_av(n, v))
  end
  vbv = 0.0
  vv = 0.0
  n.times do |i|
    vbv += u[i] * v[i]
    vv += v[i] * v[i]
  end
  Math.sqrt(vbv / vv)
end

puts format("%.9f", run(N))
