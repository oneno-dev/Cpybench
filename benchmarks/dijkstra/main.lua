local N = tonumber(arg[1])

local floor = math.floor

local function push(heap, item)
  local i = #heap + 1
  while i > 1 do
    local p = floor(i / 2)
    if heap[p] <= item then break end
    heap[i] = heap[p]
    i = p
  end
  heap[i] = item
end

local function pop(heap)
  local top, size = heap[1], #heap
  local last = heap[size]
  heap[size] = nil
  size = size - 1
  if size == 0 then return top end
  local i = 1
  while true do
    local c = 2 * i
    if c > size then break end
    if c + 1 <= size and heap[c + 1] < heap[c] then c = c + 1 end
    if heap[c] >= last then break end
    heap[i] = heap[c]
    i = c
  end
  heap[i] = last
  return top
end

local function run(n)
  local cells, x = n * n, 1
  local weight, dist = {}, {}
  for i = 0, cells - 1 do
    x = x * 48271 % 2147483647
    weight[i] = x % 100 + 1
    dist[i] = 1000000000
  end
  dist[0] = weight[0]
  local heap = {weight[0] * cells}
  while #heap > 0 do
    local item = pop(heap)
    local d, u = floor(item / cells), item % cells
    if d <= dist[u] then
      local r, c = floor(u / n), u % n
      local near = {r > 0 and u - n or -1, r < n - 1 and u + n or -1,
                    c > 0 and u - 1 or -1, c < n - 1 and u + 1 or -1}
      for i = 1, 4 do
        local v = near[i]
        if v >= 0 then
          local nd = d + weight[v]
          if nd < dist[v] then
            dist[v] = nd
            push(heap, nd * cells + v)
          end
        end
      end
    end
  end
  local total = 0
  for i = 0, cells - 1 do total = total + dist[i] end
  return string.format("%d %d", dist[cells - 1], total)
end

print(run(N))
