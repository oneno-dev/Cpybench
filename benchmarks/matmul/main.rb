N = ARGV[0].to_i

def run(n)
  a = Array.new(n) { |i| Array.new(n) { |j| (i + j) % 10 } }
  b = Array.new(n) { |i| Array.new(n) { |j| (i * j) % 10 } }
  c = Array.new(n) { Array.new(n, 0) }
  n.times do |i|
    ai = a[i]
    ci = c[i]
    n.times do |j|
      s = 0
      k = 0
      while k < n
        s += ai[k] * b[k][j]
        k += 1
      end
      ci[j] = s
    end
  end
  trace = 0
  total = 0
  n.times do |i|
    trace += c[i][i]
    total += c[i].sum
  end
  "#{trace} #{total}"
end

puts run(N)
