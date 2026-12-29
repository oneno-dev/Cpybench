use strict;
use warnings;

my $N = $ARGV[0];

sub make_adder { my ($k) = @_; return sub { return $_[0] + $k; }; }
sub compose { my ($f, $g) = @_; return sub { return $f->($g->($_[0])); }; }

sub run {
    my ($n) = @_;
    my $t = 0;
    for my $i (0 .. $n - 1) {
        my $f = compose(make_adder($i % 10), make_adder(1));
        $t = ($t + $f->($i)) % 1000000007;
    }
    return $t;
}

print run($N), "\n";
