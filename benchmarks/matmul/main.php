<?php
$N = (int)$argv[1];

function run($n) {
    $a = $b = $c = [];
    for ($i = 0; $i < $n; $i++) {
        for ($j = 0; $j < $n; $j++) {
            $a[$i][$j] = ($i + $j) % 10;
            $b[$i][$j] = ($i * $j) % 10;
            $c[$i][$j] = 0;
        }
    }
    for ($i = 0; $i < $n; $i++) {
        $ai = $a[$i];
        for ($j = 0; $j < $n; $j++) {
            $s = 0;
            for ($k = 0; $k < $n; $k++) $s += $ai[$k] * $b[$k][$j];
            $c[$i][$j] = $s;
        }
    }
    $trace = $total = 0;
    for ($i = 0; $i < $n; $i++) {
        $trace += $c[$i][$i];
        for ($j = 0; $j < $n; $j++) $total += $c[$i][$j];
    }
    return "$trace $total";
}

echo run($N), "\n";
