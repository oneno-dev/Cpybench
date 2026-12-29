var N = +process.argv[2];

function fannkuch(n) {
  var perm1 = [], count = [], i, j, t, r = n, checksum = 0, maxFlips = 0, index = 0;
  for (i = 0; i < n; i++) { perm1.push(i); count.push(0); }
  for (;;) {
    while (r !== 1) { count[r - 1] = r; r--; }
    var perm = perm1.slice(), flips = 0, k = perm[0];
    while (k !== 0) {
      for (i = 0, j = k; i < j; i++, j--) { t = perm[i]; perm[i] = perm[j]; perm[j] = t; }
      flips++;
      k = perm[0];
    }
    if (flips > maxFlips) maxFlips = flips;
    checksum += index % 2 === 0 ? flips : -flips;
    for (;;) {
      if (r === n) return checksum + " " + maxFlips;
      var first = perm1[0];
      for (i = 0; i < r; i++) perm1[i] = perm1[i + 1];
      perm1[r] = first;
      count[r]--;
      if (count[r] > 0) break;
      r++;
    }
    index++;
  }
}

console.log(fannkuch(N));
