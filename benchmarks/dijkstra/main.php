<?php
$N = (int)$argv[1];

function push_item(&$heap, $item) {
    $heap[] = $item;
    $i = count($heap) - 1;
    while ($i > 0) {
        $p = ($i - 1) >> 1;
        if ($heap[$p] <= $item) break;
        $heap[$i] = $heap[$p];
        $i = $p;
    }
    $heap[$i] = $item;
}

function pop_item(&$heap) {
    $top = $heap[0];
    $last = array_pop($heap);
    $size = count($heap);
    if ($size == 0) return $top;
    $i = 0;
    while (true) {
        $c = 2 * $i + 1;
        if ($c >= $size) break;
        if ($c + 1 < $size && $heap[$c + 1] < $heap[$c]) $c++;
        if ($heap[$c] >= $last) break;
        $heap[$i] = $heap[$c];
        $i = $c;
    }
    $heap[$i] = $last;
    return $top;
}

function run($n) {
    $cells = $n * $n;
    $x = 1;
    $weight = [];
    for ($i = 0; $i < $cells; $i++) {
        $x = $x * 48271 % 2147483647;
        $weight[] = $x % 100 + 1;
    }
    $dist = array_fill(0, $cells, 1000000000);
    $dist[0] = $weight[0];
    $heap = [$weight[0] * $cells];
    while ($heap) {
        $item = pop_item($heap);
        $d = intdiv($item, $cells);
        $u = $item % $cells;
        if ($d > $dist[$u]) continue;
        $r = intdiv($u, $n);
        $c = $u % $n;
        foreach ([$r > 0 ? $u - $n : -1, $r < $n - 1 ? $u + $n : -1, $c > 0 ? $u - 1 : -1, $c < $n - 1 ? $u + 1 : -1] as $v) {
            if ($v < 0) continue;
            $nd = $d + $weight[$v];
            if ($nd < $dist[$v]) {
                $dist[$v] = $nd;
                push_item($heap, $nd * $cells + $v);
            }
        }
    }
    return $dist[$cells - 1] . " " . array_sum($dist);
}

echo run($N), "\n";
