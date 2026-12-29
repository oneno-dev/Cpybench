N = ARGV[0].to_i

def run(n)
  text = "the quick brown fox jumps over the lazy dog " * n
  out = nil
  5.times do
    up = text.upcase
    rep = up.gsub("THE", "A")
    words = rep.split
    count = 0
    pos = up.index("FOX")
    while pos
      count += 1
      pos = up.index("FOX", pos + 3)
    end
    out = "#{rep.length} #{words.length} #{count}"
  end
  out
end

puts run(N)
