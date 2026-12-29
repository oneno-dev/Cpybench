local N = tonumber(arg[1])

local function run(n)
  local s, total, parts = "", 0, {}
  for i = 0, n - 1 do
    s = s .. "ab"
    if #s >= 200 then total, s = total + #s, "" end
    parts[#parts + 1] = tostring(i)
  end
  local joined = table.concat(parts, ",")
  return string.format("%d %d %s", total + #s, #joined, joined:sub(-6))
end

print(run(N))
