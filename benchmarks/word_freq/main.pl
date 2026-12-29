use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    my $x = 1;
    my @words;
    for (1 .. $n) {
        $x = $x * 48271 % 2147483647;
        push @words, "w" . ($x % 1000);
    }
    my $text = join(" ", @words);
    my %freq;
    $freq{$_}++ for split(/ /, $text);
    my ($best, $top) = ("", 0);
    while (my ($w, $c) = each %freq) {
        if ($c > $top || ($c == $top && $w lt $best)) { ($best, $top) = ($w, $c); }
    }
    return join(" ", length($text), scalar(keys %freq), $best, $top);
}

print run($N), "\n";
