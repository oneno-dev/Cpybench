function run(n,    x, i, text, m, parts, freq, w, size, best, top) {
    x = 1
    for (i = 0; i < n; i++) {
        x = (x * 48271) % 2147483647
        parts[i] = "w" (x % 1000)
    }
    # join in blocks: appending one word at a time is quadratic in awk
    text = join(parts, 0, n - 1)
    m = split(text, parts, " ")
    for (i = 1; i <= m; i++) freq[parts[i]]++
    for (w in freq) {
        size++
        if (freq[w] > top || (freq[w] == top && w < best)) { best = w; top = freq[w] }
    }
    printf "%d %d %s %d\n", length(text), size, best, top
}
function join(a, lo, hi,    mid) {
    if (lo == hi) return a[lo]
    mid = int((lo + hi) / 2)
    return join(a, lo, mid) " " join(a, mid + 1, hi)
}
BEGIN { run(ARGV[1] + 0) }
