# towers of hanoi with arrays passed by name reference
declare -a A=(4 3 2 1) B=() C=()
moves=0

move_disk() {
    local -n from=$1 to=$2
    local disk=${from[-1]}
    if (( ${#to[@]} && to[-1] < disk )); then
        echo "illegal move"
        exit 1
    fi
    unset 'from[-1]'
    to+=("$disk")
    ((++moves))
    echo "$moves: $disk $1->$2"
}

hanoi() {
    local n=$1 src=$2 dst=$3 via=$4
    ((n == 0)) && return
    hanoi $((n-1)) $src $via $dst
    move_disk $src $dst
    hanoi $((n-1)) $via $dst $src
}

state() {
    echo "A=(${A[*]}) B=(${B[*]}) C=(${C[*]})"
}

state
hanoi ${#A[@]} A C B
state
echo "moves=$moves expected=$(( (1 << ${#C[@]}) - 1 ))"
