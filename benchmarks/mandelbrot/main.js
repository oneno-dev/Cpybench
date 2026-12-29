var N = +process.argv[2];

function mandel(n, limit) {
  var inside = 0, total = 0;
  for (var y = 0; y < n; y++) {
    for (var x = 0; x < n; x++) {
      var cr = 2.0 * x / n - 1.5, ci = 2.0 * y / n - 1.0, zr = 0.0, zi = 0.0, k = 0;
      while (k < limit && zr * zr + zi * zi < 4.0) {
        var t = zr * zr - zi * zi + cr;
        zi = 2.0 * zr * zi + ci;
        zr = t;
        k++;
      }
      total += k;
      if (k === limit) inside++;
    }
  }
  return inside + " " + total;
}

console.log(mandel(N, 60));
