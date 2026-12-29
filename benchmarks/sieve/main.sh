sieve() {
    local n=$1 i j count=0
    local -a flags
    for ((i = 2; i <= n; i++)); do flags[i]=1; done
    for ((i = 2; i * i <= n; i++)); do
        if ((flags[i])); then
            for ((j = i * i; j <= n; j += i)); do flags[j]=0; done
        fi
    done
    for ((i = 2; i <= n; i++)); do ((count += flags[i])); done
    echo "$count"
}
sieve "$1"
