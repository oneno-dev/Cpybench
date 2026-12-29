N = ARGV[0].to_i

def run(n)
  s = nil
  100.times do
    f = 1
    (2..n).each { |i| f *= i }
    s = f.to_s
  end
  "#{s.length} #{s.each_char.sum(0) { |c| c.to_i }}"
end

puts run(N)
