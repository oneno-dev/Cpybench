var N = +process.argv[2];

function run(n) {
  var d = {}, i, k, hits = 0, total = 0;
  for (i = 0; i < n; i++) {
    k = i * 7919 % 10007;
    d[k] = (d[k] || 0) + i;
  }
  for (i = 0; i < n; i++) if (d[i % 20011] !== undefined) hits++;
  var keys = Object.keys(d), size = keys.length, left = keys.length;
  for (i = 0; i < size; i++) {
    if (+keys[i] % 2 === 0) { delete d[keys[i]]; left--; }
  }
  var rest = Object.keys(d);
  for (i = 0; i < rest.length; i++) total = (total + d[rest[i]]) % 1000000007;
  return size + " " + hits + " " + left + " " + total;
}

console.log(run(N));
