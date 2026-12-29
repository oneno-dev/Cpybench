local N = tonumber(arg[1])

local function mandel(n, limit)
  local inside, total = 0, 0
  for y = 0, n - 1 do
    for x = 0, n - 1 do
      local cr, ci = 2.0 * x / n - 1.5, 2.0 * y / n - 1.0
      local zr, zi, k = 0.0, 0.0, 0
      while k < limit and zr * zr + zi * zi < 4.0 do
        local t = zr * zr - zi * zi + cr
        zi = 2.0 * zr * zi + ci
        zr = t
        k = k + 1
      end
      total = total + k
      if k == limit then inside = inside + 1 end
    end
  end
  return inside, total
end

local a, b = mandel(N, 60)
print(string.format("%d %d", a, b))
