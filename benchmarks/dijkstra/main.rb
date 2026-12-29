N = ARGV[0].to_i

def push(heap, item)
  heap << item
  i = heap.length - 1
  while i > 0
    p = (i - 1) / 2
    break if heap[p] <= item
    heap[i] = heap[p]
    i = p
  end
  heap[i] = item
end

def pop(heap)
  top = heap[0]
  last = heap.pop
  size = heap.length
  return top if size == 0
  i = 0
  loop do
    c = 2 * i + 1
    break if c >= size
    c += 1 if c + 1 < size && heap[c + 1] < heap[c]
    break if heap[c] >= last
    heap[i] = heap[c]
    i = c
  end
  heap[i] = last
  top
end

def run(n)
  cells = n * n
  x = 1
  weight = []
  cells.times do
    x = x * 48271 % 2147483647
    weight << x % 100 + 1
  end
  dist = Array.new(cells, 1_000_000_000)
  dist[0] = weight[0]
  heap = [weight[0] * cells]
  until heap.empty?
    item = pop(heap)
    d = item / cells
    u = item % cells
    next if d > dist[u]
    r = u / n
    c = u % n
    [r > 0 ? u - n : -1, r < n - 1 ? u + n : -1, c > 0 ? u - 1 : -1, c < n - 1 ? u + 1 : -1].each do |v|
      next if v < 0
      nd = d + weight[v]
      if nd < dist[v]
        dist[v] = nd
        push(heap, nd * cells + v)
      end
    end
  end
  "#{dist[cells - 1]} #{dist.sum}"
end

puts run(N)
