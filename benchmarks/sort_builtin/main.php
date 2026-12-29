<?php
$N = (int)$argv[1];

function run($n) {
    $x = 1;
    $a = [];
    for ($i = 0; $i < $n; $i++) {
        $x = $x * 48271 % 2147483647;
        $a[] = $x % 1000000;
    }
    sort($a);
    $h = 0;
    for ($i = 0; $i < $n; $i++) $h = ($h + $i * $a[$i]) % 1000000007;
    return "{$a[0]} {$a[$n - 1]} $h";
}

echo run($N), "\n";
