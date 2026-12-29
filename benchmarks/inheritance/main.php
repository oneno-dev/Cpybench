<?php
$N = (int)$argv[1];

class Base {
    public function __construct(public $k) {}
    public function value($i) { return $this->k + $i; }
}
class Mid extends Base {
    public function value($i) { return parent::value($i) * 2; }
}
class Leaf extends Mid {
    public function value($i) { return parent::value($i) + 1; }
}

function run($n) {
    $objs = [new Base(1), new Mid(2), new Leaf(3)];
    $t = 0;
    for ($i = 0; $i < $n; $i++) $t = ($t + $objs[$i % 3]->value($i)) % 1000000007;
    return $t;
}

echo run($N), "\n";
