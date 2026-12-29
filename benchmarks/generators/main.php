<?php
$N = (int)$argv[1];

function counter($n) { for ($i = 0; $i < $n; $i++) yield $i; }
function thirds($src) { foreach ($src as $x) if ($x % 3 == 0) yield $x; }
function doubled($src) { foreach ($src as $x) yield $x * 2; }

function run($n) {
    $t = 0;
    foreach (doubled(thirds(counter($n))) as $x) $t = ($t + $x) % 1000000007;
    return $t;
}

echo run($N), "\n";
