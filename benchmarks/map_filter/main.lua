local N = tonumber(arg[1])

-- Lua has no map/filter, so these are the usual helper functions
local function map(f, t)
  local out = {}
  for i = 1, #t do out[i] = f(t[i]) end
  return out
end

local function filter(f, t)
  local out = {}
  for i = 1, #t do
    if f(t[i]) then out[#out + 1] = t[i] end
  end
  return out
end

local function run(rounds)
  local total, data = 0, {}
  for i = 0, 999 do data[#data + 1] = i end
  for r = 0, rounds - 1 do
    local squares = map(function(x) return x * x + r end, data)
    local evens = filter(function(x) return x % 2 == 0 end, squares)
    local halves = map(function(x) return math.floor(x / 2) end, evens)
    local s = 0
    for i = 1, #halves do s = s + halves[i] end
    total = (total + s) % 1000000007
  end
  return total
end

print(run(N))
