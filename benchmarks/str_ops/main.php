<?php
$N = (int)$argv[1];

function run($n) {
    $text = str_repeat("the quick brown fox jumps over the lazy dog ", $n);
    $out = "";
    for ($r = 0; $r < 5; $r++) {
        $up = strtoupper($text);
        $rep = str_replace("THE", "A", $up);
        $words = preg_split('/\s+/', $rep, -1, PREG_SPLIT_NO_EMPTY);
        $count = 0;
        $pos = strpos($up, "FOX");
        while ($pos !== false) {
            $count++;
            $pos = strpos($up, "FOX", $pos + 3);
        }
        $out = strlen($rep) . " " . count($words) . " $count";
    }
    return $out;
}

echo run($N), "\n";
