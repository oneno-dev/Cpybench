<?php
$N = (int)$argv[1];

function run($n) {
    $d = [];
    for ($i = 0; $i < $n; $i++) {
        $k = $i * 7919 % 10007;
        $d[$k] = ($d[$k] ?? 0) + $i;
    }
    $hits = 0;
    for ($i = 0; $i < $n; $i++) if (isset($d[$i % 20011])) $hits++;
    $keys = array_keys($d);
    foreach ($keys as $k) if ($k % 2 == 0) unset($d[$k]);
    $total = 0;
    foreach ($d as $v) $total = ($total + $v) % 1000000007;
    return count($keys) . " $hits " . count($d) . " $total";
}

echo run($N), "\n";
