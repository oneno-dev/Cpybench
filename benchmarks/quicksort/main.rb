N = ARGV[0].to_i

def quicksort(a, lo, hi)
  while lo < hi
    p = a[(lo + hi) / 2]
    i = lo
    j = hi
    while i <= j
      i += 1 while a[i] < p
      j -= 1 while a[j] > p
      if i <= j
        a[i], a[j] = a[j], a[i]
        i += 1
        j -= 1
      end
    end
    quicksort(a, lo, j)
    lo = i
  end
end

def run(n)
  x = 1
  a = []
  n.times do
    x = x * 48271 % 2147483647
    a << x % 1000000
  end
  quicksort(a, 0, n - 1)
  h = 0
  n.times { |i| h = (h + i * a[i]) % 1000000007 }
  "#{a[0]} #{a[n - 1]} #{h}"
end

puts run(N)
