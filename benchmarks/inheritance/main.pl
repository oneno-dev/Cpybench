use strict;
use warnings;

my $N = $ARGV[0];

package Base {
    sub new { my ($class, $k) = @_; return bless { k => $k }, $class; }
    sub value { my ($s, $i) = @_; return $s->{k} + $i; }
}
package Mid {
    our @ISA = ('Base');
    sub value { my ($s, $i) = @_; return $s->SUPER::value($i) * 2; }
}
package Leaf {
    our @ISA = ('Mid');
    sub value { my ($s, $i) = @_; return $s->SUPER::value($i) + 1; }
}

sub run {
    my ($n) = @_;
    my @objs = (Base->new(1), Mid->new(2), Leaf->new(3));
    my $t = 0;
    for my $i (0 .. $n - 1) { $t = ($t + $objs[$i % 3]->value($i)) % 1000000007; }
    return $t;
}

print run($N), "\n";
