run() {
    local n=$1 i t=0
    for ((i = 0; i < n; i++)); do (( t = (t + i * i % 7 + i) % 1000003 )); done
    echo "$t"
}
run "$1"
