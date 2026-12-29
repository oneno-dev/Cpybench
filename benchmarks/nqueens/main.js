var N = +process.argv[2];

function solve(row, n, cols, d1, d2) {
  if (row === n) return 1;
  var count = 0;
  for (var c = 0; c < n; c++) {
    if (!(cols[c] || d1[row + c] || d2[row - c + n - 1])) {
      cols[c] = d1[row + c] = d2[row - c + n - 1] = true;
      count += solve(row + 1, n, cols, d1, d2);
      cols[c] = d1[row + c] = d2[row - c + n - 1] = false;
    }
  }
  return count;
}

function flags(k) {
  var a = [];
  for (var i = 0; i < k; i++) a.push(false);
  return a;
}

console.log(solve(0, N, flags(N), flags(2 * N), flags(2 * N)));
