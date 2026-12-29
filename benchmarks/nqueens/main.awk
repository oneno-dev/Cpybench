function solve(row, n,    c, a, b, count) {
    if (row == n) return 1
    for (c = 0; c < n; c++) {
        a = row + c
        b = row - c + n - 1
        if (cols[c] || d1[a] || d2[b]) continue
        cols[c] = d1[a] = d2[b] = 1
        count += solve(row + 1, n)
        cols[c] = d1[a] = d2[b] = 0
    }
    return count
}
BEGIN { print solve(0, ARGV[1] + 0) }
