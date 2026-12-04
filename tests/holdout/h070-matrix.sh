# matrix multiply and transpose with flat arrays
A=(1 2 3 4 5 6)      # 2x3
B=(7 8 9 10 11 12)   # 3x2

print_matrix() {
    local -n m=$1
    local rows=$2 cols=$3 r c line
    for ((r=0; r<rows; r++)); do
        line=
        for ((c=0; c<cols; c++)); do
            line+=$(printf '%4d' "${m[r*cols+c]}")
        done
        echo "$line"
    done
}

C=()
for ((i=0; i<2; i++)); do
    for ((j=0; j<2; j++)); do
        s=0
        for ((k=0; k<3; k++)); do
            (( s += A[i*3+k] * B[k*2+j] ))
        done
        C[i*2+j]=$s
    done
done
print_matrix C 2 2

T=()
for i in "${!A[@]}"; do
    r=$((i / 3)) c=$((i % 3))
    T[c*2+r]=${A[i]}
done
print_matrix T 3 2

declare -A grid
for x in {0..3}; do
    for y in {0..3}; do
        grid[$x,$y]=$(( (x + y) % 2 ))
    done
done
for x in {0..3}; do
    for y in {0..3}; do
        if ((grid[$x,$y])); then printf '#'; else printf '.'; fi
    done
    echo
done
echo "cells=${#grid[@]}"
