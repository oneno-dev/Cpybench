var N = +process.argv[2];

function run(n) {
  var pattern = /user(\d+)@host(\d+)\.com id=(\d+)/, lines = [], i, hits = 0, total = 0;
  for (i = 0; i < n; i++) {
    if (i % 4 === 0) lines.push("nothing to see on line " + i);
    else lines.push("log: user" + (i % 97) + "@host" + (i % 13) + ".com id=" + i + " status=ok");
  }
  for (i = 0; i < lines.length; i++) {
    var m = pattern.exec(lines[i]);
    if (m) { hits++; total += +m[1] + +m[2] + +m[3]; }
  }
  return hits + " " + total;
}

console.log(run(N));
