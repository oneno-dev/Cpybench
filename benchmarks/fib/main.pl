use strict;
use warnings;

my $N = $ARGV[0];

sub fib {
    my ($n) = @_;
    return $n if $n < 2;
    return fib($n - 1) + fib($n - 2);
}

print fib($N), "\n";
