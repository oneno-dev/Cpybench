use strict;
use warnings;

my $N = $ARGV[0];

sub mandel {
    my ($n, $limit) = @_;
    my ($inside, $total) = (0, 0);
    for my $y (0 .. $n - 1) {
        for my $x (0 .. $n - 1) {
            my ($cr, $ci) = (2.0 * $x / $n - 1.5, 2.0 * $y / $n - 1.0);
            my ($zr, $zi, $k) = (0.0, 0.0, 0);
            while ($k < $limit && $zr * $zr + $zi * $zi < 4.0) {
                my $t = $zr * $zr - $zi * $zi + $cr;
                $zi = 2.0 * $zr * $zi + $ci;
                $zr = $t;
                $k++;
            }
            $total += $k;
            $inside++ if $k == $limit;
        }
    }
    return "$inside $total";
}

print mandel($N, 60), "\n";
