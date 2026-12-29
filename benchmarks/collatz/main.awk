function run(n,    k, x, steps, best, bestk) {
    for (k = 1; k < n; k++) {
        x = k
        steps = 0
        while (x != 1) {
            if (x % 2 == 0) x = x / 2
            else x = 3 * x + 1
            steps++
        }
        if (steps > best) { best = steps; bestk = k }
    }
    printf "%d %d\n", bestk, best
}
BEGIN { run(ARGV[1] + 0) }
