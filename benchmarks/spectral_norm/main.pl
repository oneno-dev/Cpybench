use strict;
use warnings;

my $N = $ARGV[0];

sub a {
    my ($i, $j) = @_;
    my $ij = $i + $j;
    return 1.0 / (int($ij * ($ij + 1) / 2) + $i + 1);
}

sub mul_av {
    my ($n, $v) = @_;
    my @out;
    for my $i (0 .. $n - 1) {
        my $s = 0.0;
        for my $j (0 .. $n - 1) { $s += a($i, $j) * $v->[$j]; }
        push @out, $s;
    }
    return \@out;
}

sub mul_atv {
    my ($n, $v) = @_;
    my @out;
    for my $i (0 .. $n - 1) {
        my $s = 0.0;
        for my $j (0 .. $n - 1) { $s += a($j, $i) * $v->[$j]; }
        push @out, $s;
    }
    return \@out;
}

sub run {
    my ($n) = @_;
    my $u = [(1.0) x $n];
    my $v = $u;
    for (1 .. 10) {
        $v = mul_atv($n, mul_av($n, $u));
        $u = mul_atv($n, mul_av($n, $v));
    }
    my ($vbv, $vv) = (0.0, 0.0);
    for my $i (0 .. $n - 1) {
        $vbv += $u->[$i] * $v->[$i];
        $vv += $v->[$i] * $v->[$i];
    }
    return sqrt($vbv / $vv);
}

printf "%.9f\n", run($N);
