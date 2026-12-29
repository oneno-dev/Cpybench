N = ARGV[0].to_i

# internal iteration, the idiomatic Ruby form (no fiber switching)
def count(n)
  Enumerator.new { |y| n.times { |i| y << i } }
end

def thirds(src)
  Enumerator.new { |y| src.each { |x| y << x if x % 3 == 0 } }
end

def doubled(src)
  Enumerator.new { |y| src.each { |x| y << x * 2 } }
end

def run(n)
  t = 0
  doubled(thirds(count(n))).each { |x| t = (t + x) % 1000000007 }
  t
end

puts run(N)
