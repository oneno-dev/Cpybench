N = ARGV[0].to_i

def solve(row, n, cols, d1, d2)
  return 1 if row == n
  count = 0
  c = 0
  while c < n
    a = row + c
    b = row - c + n - 1
    unless cols[c] || d1[a] || d2[b]
      cols[c] = d1[a] = d2[b] = true
      count += solve(row + 1, n, cols, d1, d2)
      cols[c] = d1[a] = d2[b] = false
    end
    c += 1
  end
  count
end

puts solve(0, N, Array.new(N, false), Array.new(2 * N, false), Array.new(2 * N, false))
