N = ARGV[0].to_i

def run(n)
  d = {}
  n.times do |i|
    k = i * 7919 % 10007
    d[k] = d.fetch(k, 0) + i
  end
  hits = 0
  n.times { |i| hits += 1 if d.key?(i % 20011) }
  keys = d.keys
  keys.each { |k| d.delete(k) if k.even? }
  total = 0
  d.each_value { |v| total = (total + v) % 1000000007 }
  "#{keys.length} #{hits} #{d.length} #{total}"
end

puts run(N)
