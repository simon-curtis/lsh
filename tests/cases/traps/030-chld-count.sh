runs=0
trap 'runs=$((runs+1))' CHLD
for item in $(seq 200); do
    (exit 1)
    word=$(echo a)
    echo b | cat > /dev/null
    sleep 0
done
echo $runs
