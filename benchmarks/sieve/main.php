<?php
$N = (int)$argv[1];

function sieve($n) {
    $flags = array_fill(0, $n + 1, true);
    $flags[0] = $flags[1] = false;
    for ($i = 2; $i * $i <= $n; $i++) {
        if ($flags[$i]) for ($j = $i * $i; $j <= $n; $j += $i) $flags[$j] = false;
    }
    $count = 0;
    foreach ($flags as $x) if ($x) $count++;
    return $count;
}

echo sieve($N), "\n";
