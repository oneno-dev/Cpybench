var N = +process.argv[2];

function run(n) {
  var f, s, total = 0;
  for (var r = 0; r < 100; r++) {
    f = BigInt(1);
    for (var i = 2; i <= n; i++) f *= BigInt(i);
    s = f.toString();
  }
  for (var k = 0; k < s.length; k++) total += s.charCodeAt(k) - 48;
  return s.length + " " + total;
}

console.log(run(N));
