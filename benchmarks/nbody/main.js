var N = +process.argv[2];

var DAYS = 365.24;
var SM = 4 * Math.PI * Math.PI;
var DATA = [
  [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0],
  [4.84143144246472090230, -1.16032004402742838620, -0.10362204447112311960,
   0.00166007664274403694, 0.00769901118419740425, -0.00006904600169720630, 0.00095479193824242],
  [8.34336671824457987, 4.12479856412430479, -0.4035234171146023,
   -0.00276742510726862411, 0.00499852801234917238, 0.0000230417297573763929, 0.00028588598066613],
  [12.894369562139131, -15.111151401698631, -0.22330757889265573,
   0.00296460137564761618, 0.00237847173959480950, -0.0000296589568540237561, 0.000043662440433515],
  [15.379697114850917, -25.919314609987964, 0.17925877295037118,
   0.00268067772490389322, 0.00162824170038242295, -0.000095159225451971587, 0.00005151389020466]
];

function setup() {
  var bodies = DATA.map(function (b) {
    return [b[0], b[1], b[2], b[3] * DAYS, b[4] * DAYS, b[5] * DAYS, b[6] * SM];
  });
  var px = 0, py = 0, pz = 0;
  bodies.forEach(function (b) { px += b[3] * b[6]; py += b[4] * b[6]; pz += b[5] * b[6]; });
  bodies[0][3] = -px / SM;
  bodies[0][4] = -py / SM;
  bodies[0][5] = -pz / SM;
  return bodies;
}

function energy(bodies) {
  var e = 0, n = bodies.length;
  for (var i = 0; i < n; i++) {
    var b = bodies[i];
    e += 0.5 * b[6] * (b[3] * b[3] + b[4] * b[4] + b[5] * b[5]);
    for (var j = i + 1; j < n; j++) {
      var c = bodies[j], dx = b[0] - c[0], dy = b[1] - c[1], dz = b[2] - c[2];
      e -= b[6] * c[6] / Math.sqrt(dx * dx + dy * dy + dz * dz);
    }
  }
  return e;
}

function advance(bodies, dt, steps) {
  var n = bodies.length;
  for (var s = 0; s < steps; s++) {
    for (var i = 0; i < n; i++) {
      var b = bodies[i];
      for (var j = i + 1; j < n; j++) {
        var c = bodies[j], dx = b[0] - c[0], dy = b[1] - c[1], dz = b[2] - c[2];
        var d2 = dx * dx + dy * dy + dz * dz;
        var mag = dt / (d2 * Math.sqrt(d2));
        var bm = b[6] * mag, cm = c[6] * mag;
        b[3] -= dx * cm; b[4] -= dy * cm; b[5] -= dz * cm;
        c[3] += dx * bm; c[4] += dy * bm; c[5] += dz * bm;
      }
    }
    for (var k = 0; k < n; k++) {
      var p = bodies[k];
      p[0] += dt * p[3]; p[1] += dt * p[4]; p[2] += dt * p[5];
    }
  }
}

var bodies = setup();
console.log(energy(bodies).toFixed(9));
advance(bodies, 0.01, N);
console.log(energy(bodies).toFixed(9));
