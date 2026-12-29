local N = tonumber(arg[1])

local function solve(row, n, cols, d1, d2)
  if row == n then return 1 end
  local count = 0
  for c = 0, n - 1 do
    local a, b = row + c, row - c + n - 1
    if not (cols[c] or d1[a] or d2[b]) then
      cols[c], d1[a], d2[b] = true, true, true
      count = count + solve(row + 1, n, cols, d1, d2)
      cols[c], d1[a], d2[b] = false, false, false
    end
  end
  return count
end

print(solve(0, N, {}, {}, {}))
