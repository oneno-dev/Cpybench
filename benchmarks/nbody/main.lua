local N = tonumber(arg[1])

local sqrt = math.sqrt
local DAYS = 365.24
local SM = 4 * math.pi * math.pi
local DATA = {
  {0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0},
  {4.84143144246472090230, -1.16032004402742838620, -0.10362204447112311960,
   0.00166007664274403694, 0.00769901118419740425, -0.00006904600169720630, 0.00095479193824242},
  {8.34336671824457987, 4.12479856412430479, -0.4035234171146023,
   -0.00276742510726862411, 0.00499852801234917238, 0.0000230417297573763929, 0.00028588598066613},
  {12.894369562139131, -15.111151401698631, -0.22330757889265573,
   0.00296460137564761618, 0.00237847173959480950, -0.0000296589568540237561, 0.000043662440433515},
  {15.379697114850917, -25.919314609987964, 0.17925877295037118,
   0.00268067772490389322, 0.00162824170038242295, -0.000095159225451971587, 0.00005151389020466},
}

local function setup()
  local bodies = {}
  local px, py, pz = 0.0, 0.0, 0.0
  for i, b in ipairs(DATA) do
    local c = {b[1], b[2], b[3], b[4] * DAYS, b[5] * DAYS, b[6] * DAYS, b[7] * SM}
    bodies[i] = c
    px, py, pz = px + c[4] * c[7], py + c[5] * c[7], pz + c[6] * c[7]
  end
  bodies[1][4], bodies[1][5], bodies[1][6] = -px / SM, -py / SM, -pz / SM
  return bodies
end

local function energy(bodies)
  local e, n = 0.0, #bodies
  for i = 1, n do
    local b = bodies[i]
    e = e + 0.5 * b[7] * (b[4] * b[4] + b[5] * b[5] + b[6] * b[6])
    for j = i + 1, n do
      local c = bodies[j]
      local dx, dy, dz = b[1] - c[1], b[2] - c[2], b[3] - c[3]
      e = e - b[7] * c[7] / sqrt(dx * dx + dy * dy + dz * dz)
    end
  end
  return e
end

local function advance(bodies, dt, steps)
  local n = #bodies
  for _ = 1, steps do
    for i = 1, n do
      local b = bodies[i]
      for j = i + 1, n do
        local c = bodies[j]
        local dx, dy, dz = b[1] - c[1], b[2] - c[2], b[3] - c[3]
        local d2 = dx * dx + dy * dy + dz * dz
        local mag = dt / (d2 * sqrt(d2))
        local bm, cm = b[7] * mag, c[7] * mag
        b[4], b[5], b[6] = b[4] - dx * cm, b[5] - dy * cm, b[6] - dz * cm
        c[4], c[5], c[6] = c[4] + dx * bm, c[5] + dy * bm, c[6] + dz * bm
      end
    end
    for k = 1, n do
      local p = bodies[k]
      p[1], p[2], p[3] = p[1] + dt * p[4], p[2] + dt * p[5], p[3] + dt * p[6]
    end
  end
end

local bodies = setup()
print(string.format("%.9f", energy(bodies)))
advance(bodies, 0.01, N)
print(string.format("%.9f", energy(bodies)))
