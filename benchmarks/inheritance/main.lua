local N = tonumber(arg[1])

local Base = {}
Base.__index = Base
function Base:value(i) return self.k + i end

local Mid = setmetatable({}, {__index = Base})
Mid.__index = Mid
function Mid:value(i) return Base.value(self, i) * 2 end

local Leaf = setmetatable({}, {__index = Mid})
Leaf.__index = Leaf
function Leaf:value(i) return Mid.value(self, i) + 1 end

local function run(n)
  local objs = {
    [0] = setmetatable({k = 1}, Base),
    setmetatable({k = 2}, Mid),
    setmetatable({k = 3}, Leaf),
  }
  local t = 0
  for i = 0, n - 1 do t = (t + objs[i % 3]:value(i)) % 1000000007 end
  return t
end

print(run(N))
