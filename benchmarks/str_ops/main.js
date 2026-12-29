var N = +process.argv[2];

function run(n) {
  var i, text = "", unit = "the quick brown fox jumps over the lazy dog ", out;
  text = new Array(n + 1).join(unit);
  for (var r = 0; r < 5; r++) {
    var up = text.toUpperCase();
    var rep = up.split("THE").join("A");
    var words = rep.split(" ").filter(function (w) { return w.length > 0; });
    var count = 0, pos = up.indexOf("FOX");
    while (pos >= 0) { count++; pos = up.indexOf("FOX", pos + 3); }
    out = rep.length + " " + words.length + " " + count;
  }
  return out;
}

console.log(run(N));
