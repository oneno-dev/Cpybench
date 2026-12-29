var N = +process.argv[2];

function run(n) {
  var x = 1, a = [], i, h = 0;
  for (i = 0; i < n; i++) { x = x * 48271 % 2147483647; a.push(x % 1000000); }
  a.sort(function (p, q) { return p - q; });
  for (i = 0; i < n; i++) h = (h + i * a[i]) % 1000000007;
  return a[0] + " " + a[n - 1] + " " + h;
}

console.log(run(N));
