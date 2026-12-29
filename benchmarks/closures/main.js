var N = +process.argv[2];

function makeAdder(k) { return function (x) { return x + k; }; }
function compose(f, g) { return function (x) { return f(g(x)); }; }

function run(n) {
  var t = 0;
  for (var i = 0; i < n; i++) {
    var f = compose(makeAdder(i % 10), makeAdder(1));
    t = (t + f(i)) % 1000000007;
  }
  return t;
}

console.log(run(N));
