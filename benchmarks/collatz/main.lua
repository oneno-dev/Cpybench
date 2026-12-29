local N = tonumber(arg[1])

local function run(n)
  local best, bestk = 0, 0
  for k = 1, n - 1 do
    local x, steps = k, 0
    while x ~= 1 do
      if x % 2 == 0 then x = math.floor(x / 2) else x = 3 * x + 1 end
      steps = steps + 1
    end
    if steps > best then best, bestk = steps, k end
  end
  return bestk, best
end

local k, steps = run(N)
print(string.format("%d %d", k, steps))
