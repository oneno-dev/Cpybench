function sieve(n,    flags, i, j, count) {
    for (i = 2; i <= n; i++) flags[i] = 1
    for (i = 2; i * i <= n; i++)
        if (flags[i]) for (j = i * i; j <= n; j += i) flags[j] = 0
    for (i = 2; i <= n; i++) if (flags[i]) count++
    return count
}
BEGIN { print sieve(ARGV[1] + 0) }
