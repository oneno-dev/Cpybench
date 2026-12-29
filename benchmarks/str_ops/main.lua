local N = tonumber(arg[1])

local function run(n)
  local text = string.rep("the quick brown fox jumps over the lazy dog ", n)
  local out
  for _ = 1, 5 do
    local up = text:upper()
    local rep = up:gsub("THE", "A")
    local words = 0
    for _ in rep:gmatch("%S+") do words = words + 1 end
    local count = 0
    local pos = up:find("FOX", 1, true)
    while pos do
      count = count + 1
      pos = up:find("FOX", pos + 3, true)
    end
    out = string.format("%d %d %d", #rep, words, count)
  end
  return out
end

print(run(N))
