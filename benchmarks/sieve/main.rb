N = ARGV[0].to_i

def sieve(n)
  flags = Array.new(n + 1, true)
  flags[0] = flags[1] = false
  i = 2
  while i * i <= n
    if flags[i]
      j = i * i
      while j <= n
        flags[j] = false
        j += i
      end
    end
    i += 1
  end
  count = 0
  flags.each { |x| count += 1 if x }
  count
end

puts sieve(N)
