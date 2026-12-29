use strict;
use warnings;

my $N = $ARGV[0];

sub solve {
    my ($row, $n, $cols, $d1, $d2) = @_;
    return 1 if $row == $n;
    my $count = 0;
    for my $c (0 .. $n - 1) {
        my ($a, $b) = ($row + $c, $row - $c + $n - 1);
        next if $cols->[$c] || $d1->[$a] || $d2->[$b];
        $cols->[$c] = $d1->[$a] = $d2->[$b] = 1;
        $count += solve($row + 1, $n, $cols, $d1, $d2);
        $cols->[$c] = $d1->[$a] = $d2->[$b] = 0;
    }
    return $count;
}

print solve(0, $N, [(0) x $N], [(0) x (2 * $N)], [(0) x (2 * $N)]), "\n";
