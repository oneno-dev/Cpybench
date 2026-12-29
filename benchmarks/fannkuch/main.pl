use strict;
use warnings;

my $N = $ARGV[0];

sub fannkuch {
    my ($n) = @_;
    my @perm1 = (0 .. $n - 1);
    my @count = (0) x $n;
    my ($r, $checksum, $max_flips, $index) = ($n, 0, 0, 0);
    while (1) {
        while ($r != 1) { $count[$r - 1] = $r; $r--; }
        my @perm = @perm1;
        my $flips = 0;
        my $k = $perm[0];
        while ($k != 0) {
            for (my ($i, $j) = (0, $k); $i < $j; $i++, $j--) { @perm[$i, $j] = @perm[$j, $i]; }
            $flips++;
            $k = $perm[0];
        }
        $max_flips = $flips if $flips > $max_flips;
        $checksum += $index % 2 == 0 ? $flips : -$flips;
        while (1) {
            return ($checksum, $max_flips) if $r == $n;
            my $first = $perm1[0];
            for my $i (0 .. $r - 1) { $perm1[$i] = $perm1[$i + 1]; }
            $perm1[$r] = $first;
            $count[$r]--;
            last if $count[$r] > 0;
            $r++;
        }
        $index++;
    }
}

print join(" ", fannkuch($N)), "\n";
