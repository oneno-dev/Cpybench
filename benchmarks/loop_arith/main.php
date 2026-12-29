<?php
$N = (int)$argv[1];

function run($n) {
    $t = 0;
    for ($i = 0; $i < $n; $i++) $t = ($t + $i * $i % 7 + $i) % 1000003;
    return $t;
}

echo run($N), "\n";
