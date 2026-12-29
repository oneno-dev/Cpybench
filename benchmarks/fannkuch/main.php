<?php
$N = (int)$argv[1];

function fannkuch($n) {
    $perm1 = range(0, $n - 1);
    $count = array_fill(0, $n, 0);
    $r = $n;
    $checksum = 0;
    $maxFlips = 0;
    $index = 0;
    while (true) {
        while ($r != 1) { $count[$r - 1] = $r; $r--; }
        $perm = $perm1;
        $flips = 0;
        $k = $perm[0];
        while ($k != 0) {
            for ($i = 0, $j = $k; $i < $j; $i++, $j--) { $t = $perm[$i]; $perm[$i] = $perm[$j]; $perm[$j] = $t; }
            $flips++;
            $k = $perm[0];
        }
        if ($flips > $maxFlips) $maxFlips = $flips;
        $checksum += $index % 2 == 0 ? $flips : -$flips;
        while (true) {
            if ($r == $n) return "$checksum $maxFlips";
            $first = $perm1[0];
            for ($i = 0; $i < $r; $i++) $perm1[$i] = $perm1[$i + 1];
            $perm1[$r] = $first;
            $count[$r]--;
            if ($count[$r] > 0) break;
            $r++;
        }
        $index++;
    }
}

echo fannkuch($N), "\n";
