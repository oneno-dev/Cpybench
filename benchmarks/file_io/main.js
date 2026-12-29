var N = +process.argv[2];

var fs = require("fs");

// node and bun have no line iterator that is synchronous, so the file is read whole and split
function run(n) {
  var fd = fs.openSync("data.txt", "w");
  for (var i = 0; i < n; i++) fs.writeSync(fd, i + "," + (i % 100) + "\n");
  fs.closeSync(fd);
  var lines = fs.readFileSync("data.txt", "utf8").split("\n"), total = 0, count = 0;
  for (var k = 0; k < lines.length; k++) {
    if (lines[k] === "") continue;
    var p = lines[k].split(",");
    total += +p[0] + +p[1];
    count++;
  }
  var size = fs.statSync("data.txt").size;
  fs.unlinkSync("data.txt");
  return count + " " + total + " " + size;
}

console.log(run(N));
