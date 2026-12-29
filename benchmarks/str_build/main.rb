N = ARGV[0].to_i

def run(n)
  s = +""
  total = 0
  parts = []
  n.times do |i|
    s << "ab"
    if s.length >= 200
      total += s.length
      s = +""
    end
    parts << i.to_s
  end
  joined = parts.join(",")
  "#{total + s.length} #{joined.length} #{joined[-6..]}"
end

puts run(N)
