local N = tonumber(arg[1])

local function run(n)
  local f = assert(io.open("data.txt", "w"))
  for i = 0, n - 1 do f:write(i, ",", i % 100, "\n") end
  f:close()
  local total, count = 0, 0
  for line in io.lines("data.txt") do
    local a, b = line:match("(%d+),(%d+)")
    total = total + tonumber(a) + tonumber(b)
    count = count + 1
  end
  f = assert(io.open("data.txt", "r"))
  local size = f:seek("end")
  f:close()
  os.remove("data.txt")
  return string.format("%d %d %d", count, total, size)
end

print(run(N))
