var N = +process.argv[2];

function make(depth) {
  if (depth === 0) return [null, null];
  return [make(depth - 1), make(depth - 1)];
}

function check(node) {
  if (node[0] === null) return 1;
  return 1 + check(node[0]) + check(node[1]);
}

function run(n) {
  var longLived = make(n), out = [];
  for (var d = 4; d <= n; d += 2) {
    var iters = 1 << (n - d + 4), total = 0;
    for (var i = 0; i < iters; i++) total += check(make(d));
    out.push(iters + " " + d + " " + total);
  }
  out.push("long " + check(longLived));
  return out.join("\n");
}

console.log(run(N));
