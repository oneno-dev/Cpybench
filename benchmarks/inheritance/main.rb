N = ARGV[0].to_i

class Base
  def initialize(k)
    @k = k
  end

  def value(i)
    @k + i
  end
end

class Mid < Base
  def value(i)
    super * 2
  end
end

class Leaf < Mid
  def value(i)
    super + 1
  end
end

def run(n)
  objs = [Base.new(1), Mid.new(2), Leaf.new(3)]
  t = 0
  n.times { |i| t = (t + objs[i % 3].value(i)) % 1000000007 }
  t
end

puts run(N)
