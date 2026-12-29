N = ARGV[0].to_i

def run(n)
  pattern = /user(\d+)@host(\d+)\.com id=(\d+)/
  lines = Array.new(n) do |i|
    i % 4 == 0 ? "nothing to see on line #{i}" : "log: user#{i % 97}@host#{i % 13}.com id=#{i} status=ok"
  end
  hits = 0
  total = 0
  lines.each do |line|
    m = pattern.match(line)
    next unless m
    hits += 1
    total += m[1].to_i + m[2].to_i + m[3].to_i
  end
  "#{hits} #{total}"
end

puts run(N)
