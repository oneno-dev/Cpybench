local N = tonumber(arg[1])

-- Lua patterns are not regular expressions, but cover this case
local function run(n)
  local lines = {}
  for i = 0, n - 1 do
    if i % 4 == 0 then
      lines[#lines + 1] = "nothing to see on line " .. i
    else
      lines[#lines + 1] = "log: user" .. (i % 97) .. "@host" .. (i % 13) .. ".com id=" .. i .. " status=ok"
    end
  end
  local hits, total = 0, 0
  for _, line in ipairs(lines) do
    local a, b, c = line:match("user(%d+)@host(%d+)%.com id=(%d+)")
    if a then
      hits = hits + 1
      total = total + tonumber(a) + tonumber(b) + tonumber(c)
    end
  end
  return string.format("%d %d", hits, total)
end

print(run(N))
