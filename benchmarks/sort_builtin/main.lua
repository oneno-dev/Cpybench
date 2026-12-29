local N = tonumber(arg[1])

local function run(n)
  local x, a = 1, {}
  for i = 1, n do
    x = x * 48271 % 2147483647
    a[i] = x % 1000000
  end
  table.sort(a)
  local h = 0
  for i = 1, n do h = (h + (i - 1) * a[i]) % 1000000007 end
  return string.format("%d %d %d", a[1], a[n], h)
end

print(run(N))
