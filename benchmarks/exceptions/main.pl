use strict;
use warnings;

my $N = $ARGV[0];

sub check {
    my ($i) = @_;
    die { value => $i } if $i % 3 == 0;
    return $i;
}

sub run {
    my ($n) = @_;
    my ($ok, $bad) = (0, 0);
    for my $i (0 .. $n - 1) {
        my $done = eval { $ok += check($i); 1 };
        $bad += $@->{value} unless $done;
    }
    return "$ok $bad";
}

print run($N), "\n";
