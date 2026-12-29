<?php
$N = (int)$argv[1];

function run($n) {
    $x = 1;
    $words = [];
    for ($i = 0; $i < $n; $i++) {
        $x = $x * 48271 % 2147483647;
        $words[] = "w" . ($x % 1000);
    }
    $text = implode(" ", $words);
    $freq = [];
    foreach (explode(" ", $text) as $w) $freq[$w] = ($freq[$w] ?? 0) + 1;
    $best = "";
    $top = 0;
    foreach ($freq as $w => $c) {
        if ($c > $top || ($c == $top && strcmp($w, $best) < 0)) { $best = $w; $top = $c; }
    }
    return strlen($text) . " " . count($freq) . " $best $top";
}

echo run($N), "\n";
