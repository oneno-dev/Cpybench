use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    my $t = 0;
    for my $i (0 .. $n - 1) { $t = ($t + $i * $i % 7 + $i) % 1000003; }
    return $t;
}

print run($N), "\n";
