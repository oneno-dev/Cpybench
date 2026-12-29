<?php
$N = (int)$argv[1];

class Vec {
    public function __construct(public $x, public $y) {}
    public function add($o) { return new Vec($this->x + $o->x, $this->y + $o->y); }
    public function dot($o) { return $this->x * $o->x + $this->y * $o->y; }
}

function run($n) {
    $a = new Vec(1, 2);
    $acc = new Vec(0, 0);
    $t = 0;
    for ($i = 0; $i < $n; $i++) {
        $acc = $acc->add($a);
        $t += $acc->dot($a) % 7;
    }
    return "{$acc->x} {$acc->y} $t";
}

echo run($N), "\n";
