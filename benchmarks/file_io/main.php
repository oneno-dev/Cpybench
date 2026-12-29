<?php
$N = (int)$argv[1];

function run($n) {
    $f = fopen("data.txt", "w");
    for ($i = 0; $i < $n; $i++) fwrite($f, $i . "," . ($i % 100) . "\n");
    fclose($f);
    $total = $count = 0;
    $f = fopen("data.txt", "r");
    while (($line = fgets($f)) !== false) {
        [$a, $b] = explode(",", $line);
        $total += (int)$a + (int)$b;
        $count++;
    }
    fclose($f);
    $size = filesize("data.txt");
    unlink("data.txt");
    return "$count $total $size";
}

echo run($N), "\n";
