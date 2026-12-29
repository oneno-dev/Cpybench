N = ARGV[0].to_i

def mandel(n, limit)
  inside = 0
  total = 0
  n.times do |y|
    n.times do |x|
      cr = 2.0 * x / n - 1.5
      ci = 2.0 * y / n - 1.0
      zr = 0.0
      zi = 0.0
      k = 0
      while k < limit && zr * zr + zi * zi < 4.0
        t = zr * zr - zi * zi + cr
        zi = 2.0 * zr * zi + ci
        zr = t
        k += 1
      end
      total += k
      inside += 1 if k == limit
    end
  end
  "#{inside} #{total}"
end

puts mandel(N, 60)
