var N = +process.argv[2];

function run(n) {
  var best = 0, bestK = 0;
  for (var k = 1; k < n; k++) {
    var x = k, steps = 0;
    while (x !== 1) {
      if (x % 2 === 0) x = x / 2;
      else x = 3 * x + 1;
      steps++;
    }
    if (steps > best) { best = steps; bestK = k; }
  }
  return bestK + " " + best;
}

console.log(run(N));
