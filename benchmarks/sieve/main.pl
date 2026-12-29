use strict;
use warnings;

my $N = $ARGV[0];

sub sieve {
    my ($n) = @_;
    my @flags = (1) x ($n + 1);
    $flags[0] = $flags[1] = 0;
    for (my $i = 2; $i * $i <= $n; $i++) {
        next unless $flags[$i];
        for (my $j = $i * $i; $j <= $n; $j += $i) { $flags[$j] = 0; }
    }
    my $count = 0;
    for my $x (@flags) { $count++ if $x; }
    return $count;
}

print sieve($N), "\n";
