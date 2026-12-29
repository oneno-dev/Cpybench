var N = +process.argv[2];

function check(i) {
  if (i % 3 === 0) {
    var e = new Error("odd");
    e.value = i;
    throw e;
  }
  return i;
}

function run(n) {
  var ok = 0, bad = 0;
  for (var i = 0; i < n; i++) {
    try { ok += check(i); } catch (e) { bad += e.value; }
  }
  return ok + " " + bad;
}

console.log(run(N));
