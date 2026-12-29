<?php
$N = (int)$argv[1];

function run($n) {
    $lines = [];
    for ($i = 0; $i < $n; $i++) {
        if ($i % 4 == 0) $lines[] = "nothing to see on line $i";
        else $lines[] = "log: user" . ($i % 97) . "@host" . ($i % 13) . ".com id=$i status=ok";
    }
    $hits = $total = 0;
    foreach ($lines as $line) {
        if (preg_match('/user(\d+)@host(\d+)\.com id=(\d+)/', $line, $m)) {
            $hits++;
            $total += $m[1] + $m[2] + $m[3];
        }
    }
    return "$hits $total";
}

echo run($N), "\n";
