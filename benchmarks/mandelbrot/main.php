<?php
$N = (int)$argv[1];

function mandel($n, $limit) {
    $inside = $total = 0;
    for ($y = 0; $y < $n; $y++) {
        for ($x = 0; $x < $n; $x++) {
            $cr = 2.0 * $x / $n - 1.5;
            $ci = 2.0 * $y / $n - 1.0;
            $zr = $zi = 0.0;
            $k = 0;
            while ($k < $limit && $zr * $zr + $zi * $zi < 4.0) {
                $t = $zr * $zr - $zi * $zi + $cr;
                $zi = 2.0 * $zr * $zi + $ci;
                $zr = $t;
                $k++;
            }
            $total += $k;
            if ($k == $limit) $inside++;
        }
    }
    return "$inside $total";
}

echo mandel($N, 60), "\n";
