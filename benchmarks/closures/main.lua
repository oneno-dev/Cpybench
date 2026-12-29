local N = tonumber(arg[1])

local function make_adder(k)
  return function(x) return x + k end
end

local function compose(f, g)
  return function(x) return f(g(x)) end
end

local function run(n)
  local t = 0
  for i = 0, n - 1 do
    local f = compose(make_adder(i % 10), make_adder(1))
    t = (t + f(i)) % 1000000007
  end
  return t
end

print(run(N))
