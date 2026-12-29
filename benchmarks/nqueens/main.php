<?php
$N = (int)$argv[1];

function solve($row, $n, &$cols, &$d1, &$d2) {
    if ($row == $n) return 1;
    $count = 0;
    for ($c = 0; $c < $n; $c++) {
        $a = $row + $c;
        $b = $row - $c + $n - 1;
        if ($cols[$c] || $d1[$a] || $d2[$b]) continue;
        $cols[$c] = $d1[$a] = $d2[$b] = true;
        $count += solve($row + 1, $n, $cols, $d1, $d2);
        $cols[$c] = $d1[$a] = $d2[$b] = false;
    }
    return $count;
}

$cols = array_fill(0, $N, false);
$d1 = array_fill(0, 2 * $N, false);
$d2 = array_fill(0, 2 * $N, false);
echo solve(0, $N, $cols, $d1, $d2), "\n";
