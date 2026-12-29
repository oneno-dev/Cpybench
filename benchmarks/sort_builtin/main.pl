use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    my $x = 1;
    my @a;
    for (1 .. $n) {
        $x = $x * 48271 % 2147483647;
        push @a, $x % 1000000;
    }
    @a = sort { $a <=> $b } @a;
    my $h = 0;
    for my $i (0 .. $n - 1) { $h = ($h + $i * $a[$i]) % 1000000007; }
    return "$a[0] $a[$n - 1] $h";
}

print run($N), "\n";
