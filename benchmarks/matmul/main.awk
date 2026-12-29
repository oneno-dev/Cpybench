function run(n,    a, b, c, i, j, k, s, trace, total) {
    for (i = 0; i < n; i++)
        for (j = 0; j < n; j++) { a[i, j] = (i + j) % 10; b[i, j] = (i * j) % 10 }
    for (i = 0; i < n; i++)
        for (j = 0; j < n; j++) {
            s = 0
            for (k = 0; k < n; k++) s += a[i, k] * b[k, j]
            c[i, j] = s
        }
    for (i = 0; i < n; i++) {
        trace += c[i, i]
        for (j = 0; j < n; j++) total += c[i, j]
    }
    printf "%d %d\n", trace, total
}
BEGIN { run(ARGV[1] + 0) }
