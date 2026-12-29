N = ARGV[0].to_i

class Odd < StandardError
  attr_reader :value

  def initialize(value)
    super("odd")
    @value = value
  end
end

def check(i)
  raise Odd.new(i) if i % 3 == 0
  i
end

def run(n)
  ok = 0
  bad = 0
  n.times do |i|
    begin
      ok += check(i)
    rescue Odd => e
      bad += e.value
    end
  end
  "#{ok} #{bad}"
end

puts run(N)
