N = ARGV[0].to_i

DAYS = 365.24
SM = 4 * Math::PI * Math::PI
DATA = [
  [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0],
  [4.84143144246472090230, -1.16032004402742838620, -0.10362204447112311960,
   0.00166007664274403694, 0.00769901118419740425, -0.00006904600169720630, 0.00095479193824242],
  [8.34336671824457987, 4.12479856412430479, -0.4035234171146023,
   -0.00276742510726862411, 0.00499852801234917238, 0.0000230417297573763929, 0.00028588598066613],
  [12.894369562139131, -15.111151401698631, -0.22330757889265573,
   0.00296460137564761618, 0.00237847173959480950, -0.0000296589568540237561, 0.000043662440433515],
  [15.379697114850917, -25.919314609987964, 0.17925877295037118,
   0.00268067772490389322, 0.00162824170038242295, -0.000095159225451971587, 0.00005151389020466],
]

def setup
  bodies = DATA.map { |b| [b[0], b[1], b[2], b[3] * DAYS, b[4] * DAYS, b[5] * DAYS, b[6] * SM] }
  px = py = pz = 0.0
  bodies.each do |b|
    px += b[3] * b[6]
    py += b[4] * b[6]
    pz += b[5] * b[6]
  end
  bodies[0][3] = -px / SM
  bodies[0][4] = -py / SM
  bodies[0][5] = -pz / SM
  bodies
end

def energy(bodies)
  e = 0.0
  n = bodies.length
  n.times do |i|
    b = bodies[i]
    e += 0.5 * b[6] * (b[3] * b[3] + b[4] * b[4] + b[5] * b[5])
    (i + 1...n).each do |j|
      c = bodies[j]
      dx = b[0] - c[0]
      dy = b[1] - c[1]
      dz = b[2] - c[2]
      e -= b[6] * c[6] / Math.sqrt(dx * dx + dy * dy + dz * dz)
    end
  end
  e
end

def advance(bodies, dt, steps)
  n = bodies.length
  steps.times do
    i = 0
    while i < n
      b = bodies[i]
      j = i + 1
      while j < n
        c = bodies[j]
        dx = b[0] - c[0]
        dy = b[1] - c[1]
        dz = b[2] - c[2]
        d2 = dx * dx + dy * dy + dz * dz
        mag = dt / (d2 * Math.sqrt(d2))
        bm = b[6] * mag
        cm = c[6] * mag
        b[3] -= dx * cm
        b[4] -= dy * cm
        b[5] -= dz * cm
        c[3] += dx * bm
        c[4] += dy * bm
        c[5] += dz * bm
        j += 1
      end
      i += 1
    end
    bodies.each do |p|
      p[0] += dt * p[3]
      p[1] += dt * p[4]
      p[2] += dt * p[5]
    end
  end
end

bodies = setup
puts format("%.9f", energy(bodies))
advance(bodies, 0.01, N)
puts format("%.9f", energy(bodies))
