var N = +process.argv[2];

function* count(n) { for (var i = 0; i < n; i++) yield i; }
function* thirds(src) { for (var x of src) if (x % 3 === 0) yield x; }
function* doubled(src) { for (var x of src) yield x * 2; }

function run(n) {
  var t = 0;
  for (var x of doubled(thirds(count(n)))) t = (t + x) % 1000000007;
  return t;
}

console.log(run(N));
