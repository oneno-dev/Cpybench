var N = +process.argv[2];

function sieve(n) {
  var flags = [], i, j, count = 0;
  for (i = 0; i <= n; i++) flags.push(true);
  flags[0] = flags[1] = false;
  for (i = 2; i * i <= n; i++) {
    if (flags[i]) for (j = i * i; j <= n; j += i) flags[j] = false;
  }
  for (i = 0; i <= n; i++) if (flags[i]) count++;
  return count;
}

console.log(sieve(N));
