var N = +process.argv[2];

function Base(k) { this.k = k; }
Base.prototype.value = function (i) { return this.k + i; };

function Mid(k) { Base.call(this, k); }
Mid.prototype = Object.create(Base.prototype);
Mid.prototype.value = function (i) { return Base.prototype.value.call(this, i) * 2; };

function Leaf(k) { Mid.call(this, k); }
Leaf.prototype = Object.create(Mid.prototype);
Leaf.prototype.value = function (i) { return Mid.prototype.value.call(this, i) + 1; };

function run(n) {
  var objs = [new Base(1), new Mid(2), new Leaf(3)], t = 0;
  for (var i = 0; i < n; i++) t = (t + objs[i % 3].value(i)) % 1000000007;
  return t;
}

console.log(run(N));
