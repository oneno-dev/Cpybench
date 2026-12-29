var N = +process.argv[2];

function run(n) {
  var items = [], i, total = 0;
  for (i = 0; i < n; i++) {
    items.push({id: i, name: "item" + i, tags: ["a", "b", String(i % 7)], score: i * 37 % 101, ok: i % 3 === 0});
  }
  for (var r = 0; r < 5; r++) {
    var back = JSON.parse(JSON.stringify(items));
    for (i = 0; i < back.length; i++) {
      var it = back[i];
      total += it.id + it.score + it.tags.length + (it.ok ? 1 : 0) + it.name.length;
    }
  }
  return total;
}

console.log(run(N));
