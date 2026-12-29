var N = +process.argv[2];

function push(heap, item) {
  heap.push(item);
  var i = heap.length - 1;
  while (i > 0) {
    var p = (i - 1) >> 1;
    if (heap[p] <= item) break;
    heap[i] = heap[p];
    i = p;
  }
  heap[i] = item;
}

function pop(heap) {
  var top = heap[0], last = heap.pop(), size = heap.length;
  if (size === 0) return top;
  var i = 0;
  for (;;) {
    var c = 2 * i + 1;
    if (c >= size) break;
    if (c + 1 < size && heap[c + 1] < heap[c]) c++;
    if (heap[c] >= last) break;
    heap[i] = heap[c];
    i = c;
  }
  heap[i] = last;
  return top;
}

function run(n) {
  var cells = n * n, x = 1, weight = [], dist = [], i, total = 0;
  for (i = 0; i < cells; i++) {
    x = x * 48271 % 2147483647;
    weight.push(x % 100 + 1);
    dist.push(1000000000);
  }
  dist[0] = weight[0];
  var heap = [weight[0] * cells];
  while (heap.length > 0) {
    var item = pop(heap), d = Math.floor(item / cells), u = item % cells;
    if (d > dist[u]) continue;
    var r = Math.floor(u / n), c = u % n;
    var near = [r > 0 ? u - n : -1, r < n - 1 ? u + n : -1, c > 0 ? u - 1 : -1, c < n - 1 ? u + 1 : -1];
    for (i = 0; i < 4; i++) {
      var v = near[i];
      if (v >= 0) {
        var nd = d + weight[v];
        if (nd < dist[v]) { dist[v] = nd; push(heap, nd * cells + v); }
      }
    }
  }
  for (i = 0; i < cells; i++) total += dist[i];
  return dist[cells - 1] + " " + total;
}

console.log(run(N));
