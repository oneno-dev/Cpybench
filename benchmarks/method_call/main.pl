use strict;
use warnings;

my $N = $ARGV[0];

package Vec {
    sub new { my ($class, $x, $y) = @_; return bless { x => $x, y => $y }, $class; }
    sub add { my ($s, $o) = @_; return Vec->new($s->{x} + $o->{x}, $s->{y} + $o->{y}); }
    sub dot { my ($s, $o) = @_; return $s->{x} * $o->{x} + $s->{y} * $o->{y}; }
}

sub run {
    my ($n) = @_;
    my $a = Vec->new(1, 2);
    my $acc = Vec->new(0, 0);
    my $t = 0;
    for (1 .. $n) {
        $acc = $acc->add($a);
        $t += $acc->dot($a) % 7;
    }
    return "$acc->{x} $acc->{y} $t";
}

print run($N), "\n";
