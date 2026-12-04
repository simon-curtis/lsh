# load files with mapfile and process by index
printf 'id name score\n3 carol 77\n1 alice 91\n2 bob 68\n4 dan 91\n' > scores.txt
mapfile -t rows < scores.txt
header=${rows[0]}
unset 'rows[0]'
echo "header: $header; rows: ${#rows[@]}"
for i in "${!rows[@]}"; do
    echo "$i) ${rows[i]}"
done
mapfile -t sorted <<< "$(printf '%s\n' "${rows[@]}" | sort -k3,3nr -k2,2)"
rank=0 prev=
for i in "${!sorted[@]}"; do
    read -r id name score <<< "${sorted[i]}"
    [[ $score != "$prev" ]] && rank=$((i+1))
    prev=$score
    echo "#$rank $name ($score)"
done
mapfile -t -n 2 first < scores.txt
echo "first two: ${first[*]}"
mapfile -t -s 3 tail_rows < scores.txt
echo "from line 4: ${tail_rows[0]}"
mapfile raw < scores.txt
printf '%s' "${raw[@]}" | wc -l | tr -d ' '
echo "len with newline: ${#raw[0]}"
readarray -t -d : parts <<< "a:b:c"
echo "${#parts[@]} [${parts[0]}][${parts[1]}]"
cut -d' ' -f2 scores.txt | tail -n +2 | sort | paste -sd, -
