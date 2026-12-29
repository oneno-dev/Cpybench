<?php
$N = (int)$argv[1];

const DAYS = 365.24;
define('SM', 4 * M_PI * M_PI);
const DATA = [
    [0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1.0],
    [4.84143144246472090230, -1.16032004402742838620, -0.10362204447112311960,
     0.00166007664274403694, 0.00769901118419740425, -0.00006904600169720630, 0.00095479193824242],
    [8.34336671824457987, 4.12479856412430479, -0.4035234171146023,
     -0.00276742510726862411, 0.00499852801234917238, 0.0000230417297573763929, 0.00028588598066613],
    [12.894369562139131, -15.111151401698631, -0.22330757889265573,
     0.00296460137564761618, 0.00237847173959480950, -0.0000296589568540237561, 0.000043662440433515],
    [15.379697114850917, -25.919314609987964, 0.17925877295037118,
     0.00268067772490389322, 0.00162824170038242295, -0.000095159225451971587, 0.00005151389020466],
];

function setup() {
    $bodies = [];
    $px = $py = $pz = 0.0;
    foreach (DATA as $b) {
        $c = [$b[0], $b[1], $b[2], $b[3] * DAYS, $b[4] * DAYS, $b[5] * DAYS, $b[6] * SM];
        $px += $c[3] * $c[6];
        $py += $c[4] * $c[6];
        $pz += $c[5] * $c[6];
        $bodies[] = $c;
    }
    $bodies[0][3] = -$px / SM;
    $bodies[0][4] = -$py / SM;
    $bodies[0][5] = -$pz / SM;
    return $bodies;
}

function energy($bodies) {
    $e = 0.0;
    $n = count($bodies);
    for ($i = 0; $i < $n; $i++) {
        $b = $bodies[$i];
        $e += 0.5 * $b[6] * ($b[3] * $b[3] + $b[4] * $b[4] + $b[5] * $b[5]);
        for ($j = $i + 1; $j < $n; $j++) {
            $c = $bodies[$j];
            $dx = $b[0] - $c[0];
            $dy = $b[1] - $c[1];
            $dz = $b[2] - $c[2];
            $e -= $b[6] * $c[6] / sqrt($dx * $dx + $dy * $dy + $dz * $dz);
        }
    }
    return $e;
}

function advance(&$bodies, $dt, $steps) {
    $n = count($bodies);
    for ($s = 0; $s < $steps; $s++) {
        for ($i = 0; $i < $n; $i++) {
            for ($j = $i + 1; $j < $n; $j++) {
                $dx = $bodies[$i][0] - $bodies[$j][0];
                $dy = $bodies[$i][1] - $bodies[$j][1];
                $dz = $bodies[$i][2] - $bodies[$j][2];
                $d2 = $dx * $dx + $dy * $dy + $dz * $dz;
                $mag = $dt / ($d2 * sqrt($d2));
                $bm = $bodies[$i][6] * $mag;
                $cm = $bodies[$j][6] * $mag;
                $bodies[$i][3] -= $dx * $cm;
                $bodies[$i][4] -= $dy * $cm;
                $bodies[$i][5] -= $dz * $cm;
                $bodies[$j][3] += $dx * $bm;
                $bodies[$j][4] += $dy * $bm;
                $bodies[$j][5] += $dz * $bm;
            }
        }
        for ($k = 0; $k < $n; $k++) {
            $bodies[$k][0] += $dt * $bodies[$k][3];
            $bodies[$k][1] += $dt * $bodies[$k][4];
            $bodies[$k][2] += $dt * $bodies[$k][5];
        }
    }
}

$bodies = setup();
printf("%.9f\n", energy($bodies));
advance($bodies, 0.01, $N);
printf("%.9f\n", energy($bodies));
