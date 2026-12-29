N = ARGV[0].to_i

def fannkuch(n)
  perm1 = (0...n).to_a
  count = Array.new(n, 0)
  r = n
  checksum = 0
  max_flips = 0
  index = 0
  loop do
    while r != 1
      count[r - 1] = r
      r -= 1
    end
    perm = perm1.dup
    flips = 0
    k = perm[0]
    while k != 0
      i = 0
      j = k
      while i < j
        perm[i], perm[j] = perm[j], perm[i]
        i += 1
        j -= 1
      end
      flips += 1
      k = perm[0]
    end
    max_flips = flips if flips > max_flips
    checksum += index.even? ? flips : -flips
    loop do
      return [checksum, max_flips] if r == n
      first = perm1[0]
      i = 0
      while i < r
        perm1[i] = perm1[i + 1]
        i += 1
      end
      perm1[r] = first
      count[r] -= 1
      break if count[r] > 0
      r += 1
    end
    index += 1
  end
end

puts fannkuch(N).join(" ")
