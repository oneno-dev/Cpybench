use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    open(my $out, ">", "data.txt") or die "open: $!";
    for my $i (0 .. $n - 1) { print $out "$i,", $i % 100, "\n"; }
    close($out);
    my ($total, $count) = (0, 0);
    open(my $in, "<", "data.txt") or die "open: $!";
    while (my $line = <$in>) {
        my ($a, $b) = split(/,/, $line);
        $total += $a + $b;
        $count++;
    }
    close($in);
    my $size = -s "data.txt";
    unlink "data.txt";
    return "$count $total $size";
}

print run($N), "\n";
