use strict;
use warnings;

my $N = $ARGV[0];

use Math::BigInt;

sub run {
    my ($n) = @_;
    my $s;
    for (1 .. 100) {
        my $f = Math::BigInt->new(1);
        for my $i (2 .. $n) { $f->bmul($i); }
        $s = $f->bstr();
    }
    my $total = 0;
    $total += $_ for split(//, $s);
    return length($s) . " $total";
}

print run($N), "\n";
