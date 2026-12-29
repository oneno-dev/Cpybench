<?php
$N = (int)$argv[1];

function makeAdder($k) { return fn($x) => $x + $k; }
function compose($f, $g) { return fn($x) => $f($g($x)); }

function run($n) {
    $t = 0;
    for ($i = 0; $i < $n; $i++) {
        $f = compose(makeAdder($i % 10), makeAdder(1));
        $t = ($t + $f($i)) % 1000000007;
    }
    return $t;
}

echo run($N), "\n";
