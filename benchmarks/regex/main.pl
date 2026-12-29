use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    my @lines;
    for my $i (0 .. $n - 1) {
        if ($i % 4 == 0) { push @lines, "nothing to see on line $i"; }
        else {
            push @lines, "log: user" . ($i % 97) . "\@host" . ($i % 13) . ".com id=$i status=ok";
        }
    }
    my ($hits, $total) = (0, 0);
    for my $line (@lines) {
        if ($line =~ /user(\d+)\@host(\d+)\.com id=(\d+)/) {
            $hits++;
            $total += $1 + $2 + $3;
        }
    }
    return "$hits $total";
}

print run($N), "\n";
