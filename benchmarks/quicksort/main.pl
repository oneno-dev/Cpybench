use strict;
use warnings;

my $N = $ARGV[0];

sub quicksort {
    my ($a, $lo, $hi) = @_;
    while ($lo < $hi) {
        my $p = $a->[($lo + $hi) >> 1];
        my ($i, $j) = ($lo, $hi);
        while ($i <= $j) {
            $i++ while $a->[$i] < $p;
            $j-- while $a->[$j] > $p;
            if ($i <= $j) {
                @$a[$i, $j] = @$a[$j, $i];
                $i++;
                $j--;
            }
        }
        quicksort($a, $lo, $j);
        $lo = $i;
    }
}

sub run {
    my ($n) = @_;
    my $x = 1;
    my @a;
    for (1 .. $n) {
        $x = $x * 48271 % 2147483647;
        push @a, $x % 1000000;
    }
    quicksort(\@a, 0, $n - 1);
    my $h = 0;
    for my $i (0 .. $n - 1) { $h = ($h + $i * $a[$i]) % 1000000007; }
    return "$a[0] $a[$n - 1] $h";
}

print run($N), "\n";
