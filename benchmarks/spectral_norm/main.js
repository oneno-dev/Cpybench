var N = +process.argv[2];

function a(i, j) {
  var ij = i + j;
  return 1.0 / (Math.floor(ij * (ij + 1) / 2) + i + 1);
}

function mulAv(n, v) {
  var out = [];
  for (var i = 0; i < n; i++) {
    var s = 0;
    for (var j = 0; j < n; j++) s += a(i, j) * v[j];
    out.push(s);
  }
  return out;
}

function mulAtv(n, v) {
  var out = [];
  for (var i = 0; i < n; i++) {
    var s = 0;
    for (var j = 0; j < n; j++) s += a(j, i) * v[j];
    out.push(s);
  }
  return out;
}

function run(n) {
  var u = [], v, i, vbv = 0, vv = 0;
  for (i = 0; i < n; i++) u.push(1.0);
  for (i = 0; i < 10; i++) {
    v = mulAtv(n, mulAv(n, u));
    u = mulAtv(n, mulAv(n, v));
  }
  for (i = 0; i < n; i++) { vbv += u[i] * v[i]; vv += v[i] * v[i]; }
  return Math.sqrt(vbv / vv);
}

console.log(run(N).toFixed(9));
