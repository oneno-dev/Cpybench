use strict;
use warnings;

my $N = $ARGV[0];

sub tak {
    my ($x, $y, $z) = @_;
    return $z if $y >= $x;
    return tak(tak($x - 1, $y, $z), tak($y - 1, $z, $x), tak($z - 1, $x, $y));
}

print tak($N, int($N * 2 / 3), int($N / 3)), "\n";
