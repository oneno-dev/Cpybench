<?php
$N = (int)$argv[1];

function run($n) {
    $s = "";
    $total = 0;
    $parts = [];
    for ($i = 0; $i < $n; $i++) {
        $s .= "ab";
        if (strlen($s) >= 200) { $total += strlen($s); $s = ""; }
        $parts[] = (string)$i;
    }
    $joined = implode(",", $parts);
    return ($total + strlen($s)) . " " . strlen($joined) . " " . substr($joined, -6);
}

echo run($N), "\n";
