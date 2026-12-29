var N = +process.argv[2];

function run(rounds) {
  var total = 0, data = [], i;
  for (i = 0; i < 1000; i++) data.push(i);
  for (var r = 0; r < rounds; r++) {
    var squares = data.map(function (x) { return x * x + r; });
    var evens = squares.filter(function (x) { return x % 2 === 0; });
    var halves = evens.map(function (x) { return Math.floor(x / 2); });
    total = (total + halves.reduce(function (a, b) { return a + b; }, 0)) % 1000000007;
  }
  return total;
}

console.log(run(N));
