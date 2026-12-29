local N = tonumber(arg[1])

local Vec = {}
Vec.__index = Vec

local function new(x, y)
  return setmetatable({x = x, y = y}, Vec)
end

function Vec:add(o)
  return new(self.x + o.x, self.y + o.y)
end

function Vec:dot(o)
  return self.x * o.x + self.y * o.y
end

local function run(n)
  local a, acc, t = new(1, 2), new(0, 0), 0
  for _ = 1, n do
    acc = acc:add(a)
    t = t + acc:dot(a) % 7
  end
  return string.format("%d %d %d", acc.x, acc.y, t)
end

print(run(N))
