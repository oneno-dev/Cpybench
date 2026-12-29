function mandel(n, limit,    x, y, cr, ci, zr, zi, k, t, inside, total) {
    for (y = 0; y < n; y++)
        for (x = 0; x < n; x++) {
            cr = 2.0 * x / n - 1.5
            ci = 2.0 * y / n - 1.0
            zr = 0; zi = 0; k = 0
            while (k < limit && zr * zr + zi * zi < 4.0) {
                t = zr * zr - zi * zi + cr
                zi = 2.0 * zr * zi + ci
                zr = t
                k++
            }
            total += k
            if (k == limit) inside++
        }
    printf "%d %d\n", inside, total
}
BEGIN { mandel(ARGV[1] + 0, 60) }
