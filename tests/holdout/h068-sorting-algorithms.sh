# bubble sort and quicksort on integer arrays
bubble() {
    local -a a=("$@")
    local i j t swapped
    for ((i = ${#a[@]} - 1; i > 0; i--)); do
        swapped=
        for ((j = 0; j < i; j++)); do
            if ((a[j] > a[j+1])); then
                t=${a[j]}; a[j]=${a[j+1]}; a[j+1]=$t
                swapped=1
            fi
        done
        [[ $swapped ]] || break
    done
    echo "${a[*]}"
}

quicksort() {
    (($# <= 1)) && { QS=("$@"); return; }
    local pivot=$1 x
    shift
    local -a lo=() hi=() left
    for x; do
        if ((x < pivot)); then lo+=("$x"); else hi+=("$x"); fi
    done
    quicksort "${lo[@]}"
    left=("${QS[@]}")
    quicksort "${hi[@]}"
    QS=("${left[@]}" "$pivot" "${QS[@]}")
}

data=(42 -7 13 0 99 13 5 -100 8)
bubble "${data[@]}"
quicksort "${data[@]}"
echo "${QS[*]}"
printf '%s\n' "${data[@]}" | sort -n | paste -sd' ' -
printf '%s\n' "${data[@]}" | sort -rn | head -n 3 | paste -sd' ' -
printf '%s\n' "${data[@]}" | sort | paste -sd' ' -
printf '%s\n' "${data[@]}" | sort -nu | wc -l | tr -d ' '
echo "original: ${data[*]}"
