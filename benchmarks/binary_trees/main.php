<?php
$N = (int)$argv[1];

function make($depth) {
    if ($depth == 0) return [null, null];
    return [make($depth - 1), make($depth - 1)];
}

function check($node) {
    if ($node[0] === null) return 1;
    return 1 + check($node[0]) + check($node[1]);
}

function run($n) {
    $longLived = make($n);
    $out = [];
    for ($d = 4; $d <= $n; $d += 2) {
        $iters = 1 << ($n - $d + 4);
        $total = 0;
        for ($i = 0; $i < $iters; $i++) $total += check(make($d));
        $out[] = "$iters $d $total";
    }
    $out[] = "long " . check($longLived);
    return implode("\n", $out);
}

echo run($N), "\n";
