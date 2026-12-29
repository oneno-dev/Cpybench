local N = tonumber(arg[1])

local wrap, yield = coroutine.wrap, coroutine.yield

local function count(n)
  return wrap(function()
    for i = 0, n - 1 do yield(i) end
  end)
end

local function thirds(src)
  return wrap(function()
    for x in src do
      if x % 3 == 0 then yield(x) end
    end
  end)
end

local function doubled(src)
  return wrap(function()
    for x in src do yield(x * 2) end
  end)
end

local function run(n)
  local t = 0
  for x in doubled(thirds(count(n))) do t = (t + x) % 1000000007 end
  return t
end

print(run(N))
