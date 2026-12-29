local N = tonumber(arg[1])

local function check(i)
  if i % 3 == 0 then error({value = i}) end
  return i
end

local function run(n)
  local ok, bad = 0, 0
  for i = 0, n - 1 do
    local good, r = pcall(check, i)
    if good then ok = ok + r else bad = bad + r.value end
  end
  return string.format("%d %d", ok, bad)
end

print(run(N))
