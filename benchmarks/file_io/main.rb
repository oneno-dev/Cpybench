N = ARGV[0].to_i

def run(n)
  File.open("data.txt", "w") do |f|
    n.times { |i| f.write("#{i},#{i % 100}\n") }
  end
  total = 0
  count = 0
  File.foreach("data.txt") do |line|
    a, b = line.split(",")
    total += a.to_i + b.to_i
    count += 1
  end
  size = File.size("data.txt")
  File.delete("data.txt")
  "#{count} #{total} #{size}"
end

puts run(N)
