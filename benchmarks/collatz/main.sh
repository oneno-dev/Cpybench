run() {
    local n=$1 k x steps best=0 best_k=0
    for ((k = 1; k < n; k++)); do
        x=$k; steps=0
        while ((x != 1)); do
            if ((x % 2 == 0)); then ((x /= 2)); else ((x = 3 * x + 1)); fi
            ((steps += 1))
        done
        if ((steps > best)); then best=$steps; best_k=$k; fi
    done
    echo "$best_k $best"
}
run "$1"
