<?php
$N = (int)$argv[1];

function run($rounds) {
    $total = 0;
    $data = range(0, 999);
    for ($r = 0; $r < $rounds; $r++) {
        $squares = array_map(fn($x) => $x * $x + $r, $data);
        $evens = array_filter($squares, fn($x) => $x % 2 == 0);
        $halves = array_map(fn($x) => intdiv($x, 2), $evens);
        $total = ($total + array_sum($halves)) % 1000000007;
    }
    return $total;
}

echo run($N), "\n";
