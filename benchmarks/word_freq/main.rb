N = ARGV[0].to_i

def run(n)
  x = 1
  words = []
  n.times do
    x = x * 48271 % 2147483647
    words << "w" + (x % 1000).to_s
  end
  text = words.join(" ")
  freq = {}
  text.split(" ").each { |w| freq[w] = freq.fetch(w, 0) + 1 }
  best = ""
  top = 0
  freq.each do |w, c|
    if c > top || (c == top && w < best)
      best = w
      top = c
    end
  end
  "#{text.length} #{freq.length} #{best} #{top}"
end

puts run(N)
