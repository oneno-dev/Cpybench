local N = tonumber(arg[1])

local function run(n)
  local d, size = {}, 0
  for i = 0, n - 1 do
    local k = i * 7919 % 10007
    local old = d[k]
    if old == nil then size = size + 1; old = 0 end
    d[k] = old + i
  end
  local hits = 0
  for i = 0, n - 1 do
    if d[i % 20011] ~= nil then hits = hits + 1 end
  end
  local keys = {}
  for k in pairs(d) do keys[#keys + 1] = k end
  local left = size
  for _, k in ipairs(keys) do
    if k % 2 == 0 then
      d[k] = nil
      left = left - 1
    end
  end
  local total = 0
  for _, v in pairs(d) do total = (total + v) % 1000000007 end
  return string.format("%d %d %d %d", size, hits, left, total)
end

print(run(N))
