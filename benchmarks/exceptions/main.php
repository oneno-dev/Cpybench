<?php
$N = (int)$argv[1];

class Odd extends Exception {
    public function __construct(public $value) { parent::__construct("odd"); }
}

function check($i) {
    if ($i % 3 == 0) throw new Odd($i);
    return $i;
}

function run($n) {
    $ok = $bad = 0;
    for ($i = 0; $i < $n; $i++) {
        try {
            $ok += check($i);
        } catch (Odd $e) {
            $bad += $e->value;
        }
    }
    return "$ok $bad";
}

echo run($N), "\n";
