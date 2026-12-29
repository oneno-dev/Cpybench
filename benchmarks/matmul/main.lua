local N = tonumber(arg[1])

local function run(n)
  local a, b, c = {}, {}, {}
  for i = 0, n - 1 do
    a[i], b[i], c[i] = {}, {}, {}
    for j = 0, n - 1 do
      a[i][j], b[i][j], c[i][j] = (i + j) % 10, (i * j) % 10, 0
    end
  end
  for i = 0, n - 1 do
    local ai, ci = a[i], c[i]
    for j = 0, n - 1 do
      local s = 0
      for k = 0, n - 1 do s = s + ai[k] * b[k][j] end
      ci[j] = s
    end
  end
  local trace, total = 0, 0
  for i = 0, n - 1 do
    trace = trace + c[i][i]
    for j = 0, n - 1 do total = total + c[i][j] end
  end
  return string.format("%d %d", trace, total)
end

print(run(N))
