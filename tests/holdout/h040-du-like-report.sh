# report line counts per extension across a tree
mkdir -p proj/src proj/test proj/doc
seq 12 > proj/src/main.go
seq 7 > proj/src/util.go
seq 3 > proj/test/main_test.go
seq 20 > proj/doc/guide.md
seq 2 > proj/README.md
echo x > proj/Makefile
seq 5 > "proj/doc/release notes.txt"

declare -A lines count
find proj -type f -print0 | xargs -0 wc -l | grep -v ' total$' > counts
while read -r n f; do
    base=${f##*/}
    ext=none
    [[ $base == *.* ]] && ext=${base##*.}
    lines[$ext]=$(( ${lines[$ext]:-0} + n ))
    count[$ext]=$(( ${count[$ext]:-0} + 1 ))
done < counts

for e in "${!lines[@]}"; do
    echo "${lines[$e]} ${count[$e]} $e"
done | sort -k1,1nr -k3 | while read -r l c e; do
    printf '%4d lines %d file(s) .%s\n' "$l" "$c" "$e"
done
sort -k1,1nr -k2 counts | head -n 1 | sed 's/^ *//'
