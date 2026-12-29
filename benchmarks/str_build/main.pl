use strict;
use warnings;

my $N = $ARGV[0];

sub run {
    my ($n) = @_;
    my $s = "";
    my $total = 0;
    my @parts;
    for my $i (0 .. $n - 1) {
        $s .= "ab";
        if (length($s) >= 200) { $total += length($s); $s = ""; }
        push @parts, "$i";
    }
    my $joined = join(",", @parts);
    return join(" ", $total + length($s), length($joined), substr($joined, -6));
}

print run($N), "\n";
