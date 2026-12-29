var N = +process.argv[2];

function Vec(x, y) { this.x = x; this.y = y; }
Vec.prototype.add = function (o) { return new Vec(this.x + o.x, this.y + o.y); };
Vec.prototype.dot = function (o) { return this.x * o.x + this.y * o.y; };

function run(n) {
  var a = new Vec(1, 2), acc = new Vec(0, 0), t = 0;
  for (var i = 0; i < n; i++) {
    acc = acc.add(a);
    t += acc.dot(a) % 7;
  }
  return acc.x + " " + acc.y + " " + t;
}

console.log(run(N));
