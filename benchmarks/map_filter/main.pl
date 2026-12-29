use strict;
use warnings;

my $N = $ARGV[0];

use List::Util qw(sum0);

sub run {
    my ($rounds) = @_;
    my $total = 0;
    my @data = (0 .. 999);
    for my $r (0 .. $rounds - 1) {
        my @squares = map { $_ * $_ + $r } @data;
        my @evens = grep { $_ % 2 == 0 } @squares;
        my @halves = map { int($_ / 2) } @evens;
        $total = ($total + sum0(@halves)) % 1000000007;
    }
    return $total;
}

print run($N), "\n";
