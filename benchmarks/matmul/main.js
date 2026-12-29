var N = +process.argv[2];

function run(n) {
  var a = [], b = [], c = [], i, j, k, trace = 0, total = 0;
  for (i = 0; i < n; i++) {
    a.push([]); b.push([]); c.push([]);
    for (j = 0; j < n; j++) { a[i].push((i + j) % 10); b[i].push((i * j) % 10); c[i].push(0); }
  }
  for (i = 0; i < n; i++) {
    var ai = a[i], ci = c[i];
    for (j = 0; j < n; j++) {
      var s = 0;
      for (k = 0; k < n; k++) s += ai[k] * b[k][j];
      ci[j] = s;
    }
  }
  for (i = 0; i < n; i++) {
    trace += c[i][i];
    for (j = 0; j < n; j++) total += c[i][j];
  }
  return trace + " " + total;
}

console.log(run(N));
