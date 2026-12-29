local N = tonumber(arg[1])

local function run(n)
  local t = 0
  for i = 0, n - 1 do t = (t + i * i % 7 + i) % 1000003 end
  return t
end

print(run(N))
