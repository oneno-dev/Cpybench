use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    my %d;
    for my $i (0 .. $n - 1) { $d{ $i * 7919 % 10007 } += $i; }
    my $hits = 0;
    for my $i (0 .. $n - 1) { $hits++ if exists $d{ $i % 20011 }; }
    my @keys = keys %d;
    for my $k (@keys) { delete $d{$k} if $k % 2 == 0; }
    my $total = 0;
    for my $v (values %d) { $total = ($total + $v) % 1000000007; }
    return join(" ", scalar(@keys), $hits, scalar(keys %d), $total);
}

print run($N), "\n";
