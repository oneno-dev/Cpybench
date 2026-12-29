<?php
$N = (int)$argv[1];

function run($n) {
    $best = 0;
    $bestK = 0;
    for ($k = 1; $k < $n; $k++) {
        $x = $k;
        $steps = 0;
        while ($x != 1) {
            if ($x % 2 == 0) $x = intdiv($x, 2);
            else $x = 3 * $x + 1;
            $steps++;
        }
        if ($steps > $best) { $best = $steps; $bestK = $k; }
    }
    return "$bestK $best";
}

echo run($N), "\n";
