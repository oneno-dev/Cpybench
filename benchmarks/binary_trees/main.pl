use strict;
use warnings;

my $N = $ARGV[0];

sub make {
    my ($depth) = @_;
    return [undef, undef] if $depth == 0;
    return [make($depth - 1), make($depth - 1)];
}

sub check {
    my ($node) = @_;
    return 1 unless defined $node->[0];
    return 1 + check($node->[0]) + check($node->[1]);
}

sub run {
    my ($n) = @_;
    my $long_lived = make($n);
    my @out;
    for (my $d = 4; $d <= $n; $d += 2) {
        my $iters = 1 << ($n - $d + 4);
        my $total = 0;
        $total += check(make($d)) for 1 .. $iters;
        push @out, "$iters $d $total";
    }
    push @out, "long " . check($long_lived);
    return join("\n", @out);
}

print run($N), "\n";
