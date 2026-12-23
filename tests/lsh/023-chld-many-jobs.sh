runs=0
trap 'runs=$((runs+1))' CHLD
for item in 1 2 3 4 5 6 7 8 9 10; do
    for job in 1 2 3 4 5 6 7 8; do (exit $job) & done
    wait
done
echo $runs
