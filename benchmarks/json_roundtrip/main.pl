use strict;
use warnings;

my $N = $ARGV[0];

use JSON::PP ();

sub run {
    my ($n) = @_;
    my $json = JSON::PP->new;
    my @items = map {
        { id => $_, name => "item$_", tags => ["a", "b", "" . ($_ % 7)], score => $_ * 37 % 101,
          ok => $_ % 3 == 0 ? JSON::PP::true() : JSON::PP::false() }
    } (0 .. $n - 1);
    my $total = 0;
    for (1 .. 5) {
        my $back = $json->decode($json->encode(\@items));
        for my $it (@$back) {
            $total += $it->{id} + $it->{score} + @{ $it->{tags} } + ($it->{ok} ? 1 : 0) + length($it->{name});
        }
    }
    return $total;
}

print run($N), "\n";
