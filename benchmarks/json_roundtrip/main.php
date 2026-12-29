<?php
$N = (int)$argv[1];

function run($n) {
    $items = [];
    for ($i = 0; $i < $n; $i++) {
        $items[] = ["id" => $i, "name" => "item" . $i, "tags" => ["a", "b", (string)($i % 7)],
                    "score" => $i * 37 % 101, "ok" => $i % 3 == 0];
    }
    $total = 0;
    for ($r = 0; $r < 5; $r++) {
        foreach (json_decode(json_encode($items), true) as $it) {
            $total += $it["id"] + $it["score"] + count($it["tags"]) + ($it["ok"] ? 1 : 0) + strlen($it["name"]);
        }
    }
    return $total;
}

echo run($N), "\n";
