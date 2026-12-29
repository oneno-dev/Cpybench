N = ARGV[0].to_i

def run(n)
  x = 1
  a = []
  n.times do
    x = x * 48271 % 2147483647
    a << x % 1000000
  end
  a.sort!
  h = 0
  n.times { |i| h = (h + i * a[i]) % 1000000007 }
  "#{a[0]} #{a[n - 1]} #{h}"
end

puts run(N)
