local N = tonumber(arg[1])

local function quicksort(a, lo, hi)
  while lo < hi do
    local p = a[math.floor((lo + hi) / 2)]
    local i, j = lo, hi
    while i <= j do
      while a[i] < p do i = i + 1 end
      while a[j] > p do j = j - 1 end
      if i <= j then
        a[i], a[j] = a[j], a[i]
        i, j = i + 1, j - 1
      end
    end
    quicksort(a, lo, j)
    lo = i
  end
end

local function run(n)
  local x, a = 1, {}
  for i = 0, n - 1 do
    x = x * 48271 % 2147483647
    a[i] = x % 1000000
  end
  quicksort(a, 0, n - 1)
  local h = 0
  for i = 0, n - 1 do h = (h + i * a[i]) % 1000000007 end
  return string.format("%d %d %d", a[0], a[n - 1], h)
end

print(run(N))
