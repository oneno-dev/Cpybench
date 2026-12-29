use strict;
use warnings;

my $N = $ARGV[0];

use List::Util qw(sum);

sub push_item {
    my ($heap, $item) = @_;
    push @$heap, $item;
    my $i = $#$heap;
    while ($i > 0) {
        my $p = ($i - 1) >> 1;
        last if $heap->[$p] <= $item;
        $heap->[$i] = $heap->[$p];
        $i = $p;
    }
    $heap->[$i] = $item;
}

sub pop_item {
    my ($heap) = @_;
    my $top = $heap->[0];
    my $last = pop @$heap;
    my $size = @$heap;
    return $top if $size == 0;
    my $i = 0;
    while (1) {
        my $c = 2 * $i + 1;
        last if $c >= $size;
        $c++ if $c + 1 < $size && $heap->[$c + 1] < $heap->[$c];
        last if $heap->[$c] >= $last;
        $heap->[$i] = $heap->[$c];
        $i = $c;
    }
    $heap->[$i] = $last;
    return $top;
}

sub run {
    my ($n) = @_;
    my $cells = $n * $n;
    my $x = 1;
    my @weight;
    for (1 .. $cells) {
        $x = $x * 48271 % 2147483647;
        push @weight, $x % 100 + 1;
    }
    my @dist = (1000000000) x $cells;
    $dist[0] = $weight[0];
    my @heap = ($weight[0] * $cells);
    while (@heap) {
        my $item = pop_item(\@heap);
        my $d = int($item / $cells);
        my $u = $item % $cells;
        next if $d > $dist[$u];
        my ($r, $c) = (int($u / $n), $u % $n);
        for my $v ($r > 0 ? $u - $n : -1, $r < $n - 1 ? $u + $n : -1, $c > 0 ? $u - 1 : -1, $c < $n - 1 ? $u + 1 : -1) {
            next if $v < 0;
            my $nd = $d + $weight[$v];
            if ($nd < $dist[$v]) {
                $dist[$v] = $nd;
                push_item(\@heap, $nd * $cells + $v);
            }
        }
    }
    return join(" ", $dist[$cells - 1], sum(@dist));
}

print run($N), "\n";
