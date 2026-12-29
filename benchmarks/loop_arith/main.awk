function run(n,    i, t) {
    for (i = 0; i < n; i++) t = (t + i * i % 7 + i) % 1000003
    return t
}
BEGIN { printf "%d\n", run(ARGV[1] + 0) }
