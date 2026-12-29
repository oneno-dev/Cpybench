var N = +process.argv[2];

function run(n) {
  var s = "", total = 0, parts = [];
  for (var i = 0; i < n; i++) {
    s += "ab";
    if (s.length >= 200) { total += s.length; s = ""; }
    parts.push(String(i));
  }
  var joined = parts.join(",");
  return (total + s.length) + " " + joined.length + " " + joined.slice(-6);
}

console.log(run(N));
