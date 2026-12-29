local N = tonumber(arg[1])

local function run(n)
  local x, words = 1, {}
  for i = 1, n do
    x = x * 48271 % 2147483647
    words[i] = "w" .. (x % 1000)
  end
  local text = table.concat(words, " ")
  local freq, size = {}, 0
  for w in string.gmatch(text, "[^ ]+") do
    local c = freq[w]
    if c == nil then size = size + 1; c = 0 end
    freq[w] = c + 1
  end
  local best, top = "", 0
  for w, c in pairs(freq) do
    if c > top or (c == top and w < best) then best, top = w, c end
  end
  return string.format("%d %d %s %d", #text, size, best, top)
end

print(run(N))
