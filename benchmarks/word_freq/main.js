var N = +process.argv[2];

function run(n) {
  var x = 1, words = [], i;
  for (i = 0; i < n; i++) { x = x * 48271 % 2147483647; words.push("w" + (x % 1000)); }
  var text = words.join(" "), parts = text.split(" "), freq = {};
  for (i = 0; i < parts.length; i++) freq[parts[i]] = (freq[parts[i]] || 0) + 1;
  var keys = Object.keys(freq), best = "", top = 0;
  for (i = 0; i < keys.length; i++) {
    var w = keys[i], c = freq[w];
    if (c > top || (c === top && w < best)) { best = w; top = c; }
  }
  return text.length + " " + keys.length + " " + best + " " + top;
}

console.log(run(N));
