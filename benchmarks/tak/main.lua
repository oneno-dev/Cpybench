local N = tonumber(arg[1])

local function tak(x, y, z)
  if y >= x then return z end
  return tak(tak(x - 1, y, z), tak(y - 1, z, x), tak(z - 1, x, y))
end

print(tak(N, math.floor(N * 2 / 3), math.floor(N / 3)))
