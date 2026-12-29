var N = +process.argv[2];

function quicksort(a, lo, hi) {
  while (lo < hi) {
    var p = a[Math.floor((lo + hi) / 2)], i = lo, j = hi;
    while (i <= j) {
      while (a[i] < p) i++;
      while (a[j] > p) j--;
      if (i <= j) { var t = a[i]; a[i] = a[j]; a[j] = t; i++; j--; }
    }
    quicksort(a, lo, j);
    lo = i;
  }
}

function run(n) {
  var x = 1, a = [], i, h = 0;
  for (i = 0; i < n; i++) { x = x * 48271 % 2147483647; a.push(x % 1000000); }
  quicksort(a, 0, n - 1);
  for (i = 0; i < n; i++) h = (h + i * a[i]) % 1000000007;
  return a[0] + " " + a[n - 1] + " " + h;
}

console.log(run(N));
