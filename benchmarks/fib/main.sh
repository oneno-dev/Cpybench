# results come back in the global r: a subshell per call would measure fork, not calls
fib() {
    local n=$1 a
    if (( n < 2 )); then r=$n; return; fi
    fib $((n - 1)); a=$r
    fib $((n - 2)); r=$((a + r))
}
fib "$1"
echo "$r"
