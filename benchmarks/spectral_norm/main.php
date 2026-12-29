<?php
$N = (int)$argv[1];

function a($i, $j) {
    $ij = $i + $j;
    return 1.0 / (intdiv($ij * ($ij + 1), 2) + $i + 1);
}

function mulAv($n, $v) {
    $out = [];
    for ($i = 0; $i < $n; $i++) {
        $s = 0.0;
        for ($j = 0; $j < $n; $j++) $s += a($i, $j) * $v[$j];
        $out[] = $s;
    }
    return $out;
}

function mulAtv($n, $v) {
    $out = [];
    for ($i = 0; $i < $n; $i++) {
        $s = 0.0;
        for ($j = 0; $j < $n; $j++) $s += a($j, $i) * $v[$j];
        $out[] = $s;
    }
    return $out;
}

function run($n) {
    $u = array_fill(0, $n, 1.0);
    $v = $u;
    for ($k = 0; $k < 10; $k++) {
        $v = mulAtv($n, mulAv($n, $u));
        $u = mulAtv($n, mulAv($n, $v));
    }
    $vbv = $vv = 0.0;
    for ($i = 0; $i < $n; $i++) {
        $vbv += $u[$i] * $v[$i];
        $vv += $v[$i] * $v[$i];
    }
    return sqrt($vbv / $vv);
}

printf("%.9f\n", run($N));
