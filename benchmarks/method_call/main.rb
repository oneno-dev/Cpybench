N = ARGV[0].to_i

class Vec
  attr_reader :x, :y

  def initialize(x, y)
    @x = x
    @y = y
  end

  def add(o)
    Vec.new(@x + o.x, @y + o.y)
  end

  def dot(o)
    @x * o.x + @y * o.y
  end
end

def run(n)
  a = Vec.new(1, 2)
  acc = Vec.new(0, 0)
  t = 0
  n.times do
    acc = acc.add(a)
    t += acc.dot(a) % 7
  end
  "#{acc.x} #{acc.y} #{t}"
end

puts run(N)
