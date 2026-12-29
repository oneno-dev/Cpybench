<?php
$N = (int)$argv[1];

function quicksort(&$a, $lo, $hi) {
    while ($lo < $hi) {
        $p = $a[intdiv($lo + $hi, 2)];
        $i = $lo;
        $j = $hi;
        while ($i <= $j) {
            while ($a[$i] < $p) $i++;
            while ($a[$j] > $p) $j--;
            if ($i <= $j) {
                $t = $a[$i]; $a[$i] = $a[$j]; $a[$j] = $t;
                $i++;
                $j--;
            }
        }
        quicksort($a, $lo, $j);
        $lo = $i;
    }
}

function run($n) {
    $x = 1;
    $a = [];
    for ($i = 0; $i < $n; $i++) {
        $x = $x * 48271 % 2147483647;
        $a[] = $x % 1000000;
    }
    quicksort($a, 0, $n - 1);
    $h = 0;
    for ($i = 0; $i < $n; $i++) $h = ($h + $i * $a[$i]) % 1000000007;
    return "{$a[0]} {$a[$n - 1]} $h";
}

echo run($N), "\n";
