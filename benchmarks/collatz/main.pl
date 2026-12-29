use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    my ($best, $best_k) = (0, 0);
    for my $k (1 .. $n - 1) {
        my ($x, $steps) = ($k, 0);
        while ($x != 1) {
            if ($x % 2 == 0) { $x = $x >> 1; }
            else { $x = 3 * $x + 1; }
            $steps++;
        }
        if ($steps > $best) { ($best, $best_k) = ($steps, $k); }
    }
    return ($best_k, $best);
}

print join(" ", run($N)), "\n";
