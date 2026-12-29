use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    my $text = "the quick brown fox jumps over the lazy dog " x $n;
    my $out;
    for (1 .. 5) {
        my $up = uc $text;
        (my $rep = $up) =~ s/THE/A/g;
        my @words = split(' ', $rep);
        my $count = 0;
        my $pos = index($up, "FOX");
        while ($pos >= 0) {
            $count++;
            $pos = index($up, "FOX", $pos + 3);
        }
        $out = join(" ", length($rep), scalar(@words), $count);
    }
    return $out;
}

print run($N), "\n";
