N = ARGV[0].to_i

def tak(x, y, z)
  return z if y >= x
  tak(tak(x - 1, y, z), tak(y - 1, z, x), tak(z - 1, x, y))
end

puts tak(N, N * 2 / 3, N / 3)
