local N = tonumber(arg[1])

local function make(depth)
  if depth == 0 then return {} end
  return {make(depth - 1), make(depth - 1)}
end

local function check(node)
  if node[1] == nil then return 1 end
  return 1 + check(node[1]) + check(node[2])
end

local function run(n)
  local long_lived, out = make(n), {}
  for d = 4, n, 2 do
    local iters, total = 1
    for _ = 1, n - d + 4 do iters = iters * 2 end
    total = 0
    for _ = 1, iters do total = total + check(make(d)) end
    out[#out + 1] = string.format("%d %d %d", iters, d, total)
  end
  out[#out + 1] = string.format("long %d", check(long_lived))
  return table.concat(out, "\n")
end

print(run(N))
