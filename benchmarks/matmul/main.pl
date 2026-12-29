use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    my (@a, @b, @c);
    for my $i (0 .. $n - 1) {
        for my $j (0 .. $n - 1) {
            $a[$i][$j] = ($i + $j) % 10;
            $b[$i][$j] = ($i * $j) % 10;
            $c[$i][$j] = 0;
        }
    }
    for my $i (0 .. $n - 1) {
        my ($ai, $ci) = ($a[$i], $c[$i]);
        for my $j (0 .. $n - 1) {
            my $s = 0;
            for my $k (0 .. $n - 1) { $s += $ai->[$k] * $b[$k][$j]; }
            $ci->[$j] = $s;
        }
    }
    my ($trace, $total) = (0, 0);
    for my $i (0 .. $n - 1) {
        $trace += $c[$i][$i];
        for my $j (0 .. $n - 1) { $total += $c[$i][$j]; }
    }
    return "$trace $total";
}

print run($N), "\n";
