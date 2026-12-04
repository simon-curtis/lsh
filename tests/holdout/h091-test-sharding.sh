# split a test list into shards in round-robin order
for i in $(seq -w 1 11); do echo "test_$i"; done > tests.txt
shards=${SHARDS:-3}
n=0
while read -r t; do
    echo "$t" >> "shard.$(( n % shards ))"
    n=$((n+1))
done < tests.txt

for ((s=0; s<shards; s++)); do
    printf 'shard %d (%d): %s\n' $s "$(grep -c . shard.$s)" "$(paste -sd' ' shard.$s)"
done
cat shard.* | sort | diff - tests.txt >/dev/null && echo "no tests lost"

run_shard() {
    local file=$1 t failed=0
    while read -r t; do
        case ${t#test_} in
            03|08) echo "  $t FAIL"; failed=$((failed+1)) ;;
        esac
    done < "$file"
    return $failed
}
total=0
for f in shard.?; do
    run_shard "$f"
    rc=$?
    echo "$f failures=$rc"
    ((total += rc))
done
seq 5 -1 1 | paste -sd' ' -
seq 2 3 14 | paste -sd' ' -
seq -s, 4
exit $total
