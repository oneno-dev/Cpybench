var N = +process.argv[2];

function run(n) {
  var t = 0;
  for (var i = 0; i < n; i++) t = (t + i * i % 7 + i) % 1000003;
  return t;
}

console.log(run(N));
